"""Export frame 8161 outline vertex inputs with qrenderdoc --python from Slime.

Run export_character_reference.py first to produce the matching post-VS data.
Uses SLIME_RDC_REFERENCE_CAPTURE and SLIME_RDC_REFERENCE_OUTPUT when set.
"""

import json
import math
import os
import struct
import sys
import traceback
from pathlib import Path

import renderdoc as rd


PROJECT = Path(__file__).resolve().parents[2] if "__file__" in globals() else Path.cwd()
CAPTURE = Path(os.environ.get(
    "SLIME_RDC_REFERENCE_CAPTURE", r"E:\RenderDoc截帧文件\战双角色1.rdc"))
OUTPUT = Path(os.environ.get(
    "SLIME_RDC_REFERENCE_OUTPUT", str(PROJECT / "Logs" / "RenderDocReferenceCapture")))

sys.path.insert(0, str(PROJECT / "Tools" / "RenderDoc" / "eid_asset_exporter"))
from mesh import read_attribute, read_indices


# This is the location of the encoded outline direction in each original
# Vulkan vertex shader. See VS IDs 24614 (body), 70242 (weapon), 24609 (face/hair).
OUTLINE_DIRECTION_LOCATION = {447: 3, 481: 1, 487: 4, 493: 3, 498: 3, 565: 4}
THICKNESS_FROM_VERTEX = (487, 565)
TARGET_EXTENT = (1920, 1080)
OUTLINE_SCALE = 0.015
RADIAL_BIAS = 0.0015


def add(a, b):
    return tuple(x + y for x, y in zip(a, b))


def scale(v, factor):
    return tuple(x * factor for x in v)


def cross(a, b):
    return (a[1] * b[2] - a[2] * b[1],
            a[2] * b[0] - a[0] * b[2],
            a[0] * b[1] - a[1] * b[0])


def mul(columns, v):
    return tuple(sum(component * coefficient for component, coefficient in zip(row, v))
                 for row in zip(*columns))


def normalize(v):
    return scale(v, 1 / math.sqrt(sum(x * x for x in v)))


def index_actions(actions, result):
    for action in actions:
        result[action.eventId] = action
        index_actions(action.children, result)


def read_source_vertices(replay, pipe, draw, post_vs):
    original, restart = read_indices(replay, pipe, draw)
    if restart in original:
        raise ValueError("Unexpected primitive restart")
    original = [index + draw.baseVertex for index in original]
    unique = sorted(set(original))
    remap = {index: compact for compact, index in enumerate(unique)}
    captured = struct.iter_unpack("<I", (OUTPUT / post_vs["indices"]).read_bytes())
    if [index[0] for index in captured] != [remap[index] for index in original]:
        raise ValueError("Vertex order differs from the captured post-VS mesh")

    reflection = pipe.GetShaderReflection(rd.ShaderStage.Vertex)
    attributes = {attr.name: attr for attr in pipe.GetVertexInputs()}
    buffers = pipe.GetVBuffers()
    locations = [0, OUTLINE_DIRECTION_LOCATION[draw.eventId]]
    if draw.eventId != 481:
        locations += [1, 2]
    if draw.eventId in THICKNESS_FROM_VERTEX:
        locations += [3]
    result = {}
    for signature in reflection.inputSignature:
        if signature.regIndex not in locations or signature.systemValue != rd.ShaderBuiltin.Undefined:
            continue
        attr = attributes[signature.varName]
        if attr.perInstance or attr.genericEnabled:
            raise ValueError("Unexpected outline vertex input layout")
        result[signature.regIndex] = read_attribute(replay, buffers, attr, unique)
    if set(result) != set(locations) or len(unique) != post_vs["vertexCount"]:
        raise ValueError("Missing outline vertex input")
    return result


def make_vertices(eid, inputs, model, pass_scale):
    encoded_directions = inputs[OUTLINE_DIRECTION_LOCATION[eid]]
    for index, position in enumerate(inputs[0]):
        encoded = encoded_directions[index]
        decoded = tuple(2 * component - 1 for component in encoded[:3])
        if eid != 481:
            normal = inputs[1][index][:3]
            tangent = inputs[2][index]
            bitangent = scale(cross(normal, tangent), tangent[3])
            decoded = add(add(scale(tangent[:3], decoded[0]), scale(bitangent, decoded[1])),
                          scale(normal, decoded[2]))
        base_position = mul(model, position[:3] + (1,))
        direction = mul(model, decoded + (0,))[:3]
        weight = inputs[3][index][2] if eid in THICKNESS_FROM_VERTEX else 1
        yield base_position + direction + (weight * pass_scale,)


def verify_projection(records, post_vs, view, projection, width_terms):
    # Re-evaluate the captured formula to validate stream order, matrix order,
    # and direction decoding independently from the Unity scene camera.
    source = (OUTPUT / post_vs["vertices"]).read_bytes()
    stride = post_vs["vertexStride"]
    depth_offset, projection_y = width_terms
    max_error_pixels = 0
    for i, record in enumerate(records):
        center = mul(view, record[:4])[:3]
        direction = mul(view, record[4:7] + (0,))
        screen_direction = normalize(direction[:2] + (0.001,))[:2]
        width = math.sqrt(-center[2] / projection_y / OUTLINE_SCALE)
        width *= OUTLINE_SCALE * 0.018 * record[7]
        position = add(center, scale(normalize(center), RADIAL_BIAS))
        expanded = add(position[:2], scale(screen_direction, width))
        clip = mul(projection, expanded + (position[2] + depth_offset, 1))
        captured = struct.unpack_from("<4f", source, stride * i)
        for component, extent in enumerate(TARGET_EXTENT):
            delta = abs(clip[component] / clip[3] - captured[component] / captured[3])
            max_error_pixels = max(max_error_pixels, delta * extent / 2)
    return max_error_pixels


def export(replay):
    manifest = json.loads((OUTPUT / "manifest.json").read_text(encoding="utf-8"))
    draws = {draw["eid"]: draw for draw in manifest["draws"]}
    actions = {}
    index_actions(replay.GetRootActions(), actions)
    results = []
    for eid in OUTLINE_DIRECTION_LOCATION:
        draw = draws[eid]
        replay.SetFrameEvent(eid, True)
        pipe = replay.GetPipelineState()
        if int(pipe.GetShader(rd.ShaderStage.Vertex)) != draw["vertexShader"]["id"]:
            raise ValueError("Vertex shader differs from the frame 8161 manifest")
        source_buffer = next(block for block in draw["vertexBuffers"]
                             if (block["set"], block["binding"]) == (1, 0))
        constants = list(struct.iter_unpack("<4f", (OUTPUT / source_buffer["file"]).read_bytes()))
        model = constants[5:9]
        projection = constants[9:13]
        view = constants[13:17]
        relative_camera, depth_offset, pass_scale, object_scale = constants[17]
        if relative_camera != 0 or (eid != 481 and abs(object_scale - OUTLINE_SCALE) > 1e-6):
            raise ValueError("Unexpected camera-relative mode or outline scale")
        inputs = read_source_vertices(replay, pipe, actions[eid], draw)
        packed = b"".join(struct.pack("<8f", *record)
                          for record in make_vertices(eid, inputs, model, pass_scale))
        max_error_pixels = verify_projection(struct.iter_unpack("<8f", packed), draw, view, projection,
                                             (depth_offset, constants[2][1]))
        if max_error_pixels > 0.01:
            raise ValueError("EID {} validation error {:.6g} px".format(eid, max_error_pixels))
        name = "eid_{:04d}.outline".format(eid)
        destination = OUTPUT / name
        temporary = destination.with_suffix(".outline.partial")
        temporary.write_bytes(packed)
        temporary.replace(destination)
        results.append({"eid": eid, "file": name, "vertexCount": draw["vertexCount"], "vertexStride": 32,
                        "maxErrorPixels": max_error_pixels})
    return {"draws": results}


def main():
    capture = rd.OpenCaptureFile()
    replay = None
    try:
        status = capture.OpenFile(str(CAPTURE), "", None)
        if status != rd.ResultCode.Succeeded:
            raise RuntimeError(str(status))
        status, replay = capture.OpenCapture(rd.ReplayOptions(), None)
        if status != rd.ResultCode.Succeeded:
            raise RuntimeError(str(status))
        result = export(replay)
    except Exception:
        result = {"error": traceback.format_exc()}
    finally:
        if replay is not None:
            replay.Shutdown()
        capture.Shutdown()
        (OUTPUT / "outline_manifest.json").write_text(json.dumps(result, indent=2), encoding="utf-8")


main()
