"""Read frame 8161 into a self-describing directory with qrenderdoc --python.

Set SLIME_RDC_REFERENCE_CAPTURE and SLIME_RDC_REFERENCE_OUTPUT to override
the capture and output paths. This script opens and shuts down its own replay.
"""

import hashlib
import json
import os
import struct
import traceback
from pathlib import Path

import renderdoc as rd


PROJECT = Path(__file__).resolve().parents[2] if "__file__" in globals() else Path.cwd()
CAPTURE = Path(os.environ.get(
    "SLIME_RDC_REFERENCE_CAPTURE", r"E:\RenderDoc截帧文件\战双角色1.rdc"))
OUTPUT = Path(os.environ.get(
    "SLIME_RDC_REFERENCE_OUTPUT", str(PROJECT / "Logs" / "RenderDocReferenceCapture")))
CHARACTER_DRAWS = (447, 454, 461, 468, 475, 481, 487, 493, 498,
                   505, 512, 523, 529, 542, 553, 565, 587, 637)
SCENE_DRAWS = (576, 597, 602, 606, 610, 614, 618, 622, 626)
MAX_U32 = (1 << 32) - 1


def label(value):
    return str(value).rsplit(".", 1)[-1]


def obj_fields(value, keys):
    return {key: json_value(getattr(value, key)) for key in keys if hasattr(value, key)}


def json_value(value):
    if type(value) in (int, float, bool, str):
        return value
    if isinstance(value, (tuple, list)):
        return [json_value(item) for item in value]
    return label(value)


def output_file(name, data):
    (OUTPUT / name).write_bytes(data)
    return name


def output_json(name, data):
    path = OUTPUT / name
    partial = path.with_suffix(".tmp")
    partial.write_text(json.dumps(data, indent=2, ensure_ascii=False), encoding="utf-8")
    partial.replace(path)


def signature(items, packed=False):
    result = []
    offset = 0
    for item in items:
        count = item.compCount
        system = label(item.systemValue)
        sig = {
            "name": item.varName,
            "location": item.regIndex if system == "Undefined" else -1,
            "system": system,
            "component": (item.regChannelMask & -item.regChannelMask).bit_length() - 1,
            "count": count,
            "type": label(item.varType),
        }
        if packed:
            # RenderDoc's Vulkan mesh-fetch buffer follows std430 member
            # alignment with a minimum 32-bit scalar and a 16-byte stride.
            size = 8 if item.varType == rd.VarType.Double else 4
            alignment = size * (4 if count >= 3 else count)
            offset = (offset + alignment - 1) // alignment * alignment
            sig["offset"] = offset
            offset += count * size
        result.append(sig)
    return result, (offset + 15) // 16 * 16


def mesh(replay, eid, reflection):
    data = replay.GetPostVSData(0, 0, rd.MeshDataStage.VSOut)
    outputs, stride = signature(reflection.outputSignature, packed=True)
    if data.vertexByteStride != stride or data.topology != rd.Topology.TriangleList:
        raise ValueError("Unexpected mesh layout at EID {}: stride {} vs {}, topology {}"
                         .format(eid, data.vertexByteStride, stride, data.topology))
    if not data.unproject or not outputs or outputs[0]["system"] != "Position":
        raise ValueError("Expected clip position at byte 0 for EID {}".format(eid))
    index_format = {1: "B", 2: "H", 4: "I"}[data.indexByteStride]
    input_indices = bytes(replay.GetBufferData(
        data.indexResourceId, data.indexByteOffset, data.numIndices * data.indexByteStride))
    if len(input_indices) != data.numIndices * data.indexByteStride:
        raise ValueError("Incomplete index readback at EID {}".format(eid))
    indices = [item[0] + data.baseVertex for item in struct.iter_unpack("<" + index_format, input_indices)]
    unique = sorted(set(indices))
    vertices = bytes(replay.GetBufferData(data.vertexResourceId, data.vertexByteOffset, 0))
    if not indices or unique[0] < 0 or (unique[-1] + 1) * stride > len(vertices):
        raise ValueError("Mesh index outside vertex buffer at EID {}".format(eid))
    compact = {old: new for new, old in enumerate(unique)}
    packed_indices = struct.pack("<{}I".format(len(indices)), *(compact[index] for index in indices))
    packed_vertices = b"".join(vertices[i * stride:(i + 1) * stride] for i in unique)
    stem = "eid_{:04d}".format(eid)
    return {
        "vertexStride": stride,
        "vertexCount": len(unique),
        "indexCount": len(indices),
        "vertices": output_file(stem + ".vertices", packed_vertices),
        "indices": output_file(stem + ".indices", packed_indices),
        "vsOutputs": outputs,
        "topology": label(data.topology),
        "estimatedNearPlane": data.nearPlane,
        "estimatedFarPlane": data.farPlane,
        "flipY": data.flipY,
    }


def shader(replay, pipe, eid, stage, state):
    refl = pipe.GetShaderReflection(stage)
    shader_id = int(pipe.GetShader(stage))
    ext = "ps" if stage == rd.ShaderStage.Pixel else "vs"
    raw = bytes(refl.rawBytes)
    if raw[:4] != b"\x03\x02#\x07":
        raise ValueError("Expected SPIR-V for EID {} {}".format(eid, ext))
    shader_file = "{}_{}.spv".format(ext, shader_id)
    if not (OUTPUT / shader_file).exists() or (OUTPUT / shader_file).read_bytes() != raw:
        output_file(shader_file, raw)
    record = {
        "id": shader_id,
        "entry": refl.entryPoint,
        "file": shader_file,
        "sha256": hashlib.sha256(raw).hexdigest(),
    }
    specialization_ids = state.specializationIds
    specialization_data = bytes(state.specializationData)
    record["specializationIds"] = list(specialization_ids)
    record["specializationData"] = list(specialization_data)
    record["specialization"] = []
    buffers = []
    for binding in pipe.GetConstantBlocks(stage, False):
        index = binding.access.index
        if index >= len(refl.constantBlocks):
            continue
        declaration = refl.constantBlocks[index]
        descriptor = binding.descriptor
        block = {
            "set": declaration.fixedBindSetOrSpace,
            "binding": declaration.fixedBindNumber,
            "name": declaration.name,
            "arrayElement": binding.access.arrayElement,
            "resource": int(descriptor.resource),
            "offset": descriptor.byteOffset,
            "size": descriptor.byteSize,
            "declaredSize": declaration.byteSize,
            "compileConstants": declaration.compileConstants,
        }
        if declaration.compileConstants:
            for spec_id, var in zip(specialization_ids, declaration.variables):
                width = {
                    "Bool": 1, "SByte": 1, "UByte": 1,
                    "Half": 2, "SShort": 2, "UShort": 2,
                    "Float": 4, "SInt": 4, "UInt": 4,
                    "Double": 8, "SLong": 8, "ULong": 8,
                }[label(var.type.baseType)]
                offset = var.byteOffset
                value = specialization_data[offset:offset + width]
                if len(value) != width:
                    raise ValueError("Incomplete specialization data at EID {} SpecId {}"
                                     .format(eid, spec_id))
                record["specialization"].append({
                    "id": spec_id,
                    "name": var.name,
                    "type": label(var.type.baseType),
                    "offset": offset,
                    "valueBits": int.from_bytes(value, "little"),
                })
        if declaration.bufferBacked and int(descriptor.resource):
            size = declaration.byteSize if descriptor.byteSize > MAX_U32 else descriptor.byteSize
            if size:
                contents = bytes(replay.GetBufferData(descriptor.resource, descriptor.byteOffset, size))
                if len(contents) != size:
                    raise ValueError("Incomplete constant buffer readback for EID {} {} {}"
                                     .format(eid, ext, declaration.name))
                block["file"] = output_file(
                    "eid_{:04d}_{}_s{}_b{}.uniforms".format(eid, ext, block["set"], block["binding"]), contents)
                block["variables"] = [obj_fields(var, ("name", "byteOffset", "bitFieldOffset",
                                                       "bitFieldSize")) for var in declaration.variables]
        buffers.append(block)
    return record, buffers


def read_format(fmt):
    details = obj_fields(fmt, ("type", "compByteWidth", "compCount", "compType",
                              "flags", "bgraOrder"))
    details["name"] = fmt.Name()
    details["sRGB"] = details["name"].endswith("_SRGB")
    return details


def texture_record(texture):
    record = obj_fields(texture, ("type", "width", "height", "depth", "arraysize",
                                 "mips", "cubemap", "dimension", "msSamp"))
    record["resource"] = int(texture.resourceId)
    record["format"] = read_format(texture.format)
    return record


def raw_texture(replay, resource, mip, array_slice):
    sub = rd.Subresource(mip, array_slice, 0)
    return bytes(replay.GetTextureData(resource, sub))


def texture_bindings(replay, pipe, reflections, all_textures, exported):
    shader_stage = rd.ShaderStage.Pixel
    bindings = []
    for used in pipe.GetReadOnlyResources(shader_stage, False):
        access = used.access
        if access.index >= len(reflections.readOnlyResources):
            continue
        descriptor = used.descriptor
        resource = int(descriptor.resource)
        declaration = reflections.readOnlyResources[access.index]
        binding = {
            "name": declaration.name,
            "set": declaration.fixedBindSetOrSpace,
            "binding": declaration.fixedBindNumber,
            "resource": resource,
            "view": int(descriptor.view),
            "viewFormat": read_format(descriptor.format),
            "swizzle": [label(getattr(descriptor.swizzle, k)) for k in ("red", "green", "blue", "alpha")],
            "sampler": sampler_record(used.sampler),
            "staticallyUnused": access.staticallyUnused,
        }
        binding.update(obj_fields(descriptor, ("firstMip", "numMips", "firstSlice", "numSlices",
                                               "textureType", "minLODClamp")))
        if resource in all_textures and resource not in exported:
            description = all_textures[resource]
            record = texture_record(description)
            record["subresources"] = []
            for array_slice in range(description.arraysize):
                for mip in range(description.mips):
                    raw = raw_texture(replay, descriptor.resource, mip, array_slice)
                    if not raw:
                        raise ValueError("Empty texture data: R{} mip {} slice {}".format(resource, mip, array_slice))
                    filename = "r{}_a{}_m{}.texels".format(resource, array_slice, mip)
                    record["subresources"].append({
                        "slice": array_slice,
                        "mip": mip,
                        "size": len(raw),
                        "file": output_file(filename, raw),
                    })
            exported[resource] = record
        bindings.append(binding)
    return bindings


def sampler_record(sampler):
    result = obj_fields(sampler, ("addressU", "addressV", "addressW", "compareFunction",
                                  "minLOD", "maxLOD", "mipBias", "maxAnisotropy",
                                  "unnormalized", "seamlessCubeMap", "borderColorType"))
    result["resource"] = int(sampler.object)
    result["filter"] = obj_fields(sampler.filter, ("minify", "magnify", "mip", "filter"))
    return result


def state_record(pipe, vulkan):
    raster = vulkan.rasterizer
    depth_stencil = vulkan.depthStencil
    front_back_keys = ("function", "failOperation", "depthFailOperation", "passOperation",
                       "reference", "compareMask", "writeMask")
    depth = obj_fields(depth_stencil, ("depthFunction", "depthTestEnable", "depthWriteEnable",
                                       "depthBoundsEnable", "minDepthBounds", "maxDepthBounds"))
    depth["negativeOneToOne"] = vulkan.viewportScissor.depthNegativeOneToOne
    stencil = {
        "enable": depth_stencil.stencilTestEnable,
        "front": obj_fields(depth_stencil.frontFace, front_back_keys),
        "back": obj_fields(depth_stencil.backFace, front_back_keys),
    }
    blend_state = vulkan.colorBlend
    blend = obj_fields(blend_state, ("alphaToCoverageEnable", "alphaToOneEnable", "blendFactor"))
    blend["targets"] = []
    for target in blend_state.blends:
        record = obj_fields(target, ("enabled", "logicOperationEnabled", "logicOperation", "writeMask"))
        record["color"] = obj_fields(target.colorBlend, ("source", "destination", "operation"))
        record["alpha"] = obj_fields(target.alphaBlend, ("source", "destination", "operation"))
        blend["targets"].append(record)
    return {
        "raster": obj_fields(raster, ("cullMode", "depthBias", "depthBiasClamp", "depthBiasEnable",
                                     "depthClampEnable", "depthClipEnable", "fillMode", "frontCCW",
                                     "provokingVertexFirst", "slopeScaledDepthBias")),
        "depth": depth,
        "stencil": stencil,
        "blend": blend,
        "viewport": obj_fields(pipe.GetViewport(0), ("x", "y", "width", "height", "minDepth", "maxDepth")),
        "scissor": obj_fields(pipe.GetScissor(0), ("x", "y", "width", "height", "enabled")),
        "multisample": obj_fields(vulkan.multisample, ("rasterSamples", "sampleShadingEnable",
                                                     "minSampleShading", "sampleMask", "sampleLocations")),
    }


def snapshot(replay, all_textures, eid, resources):
    replay.SetFrameEvent(eid, True)
    result = {"eid": eid}
    for kind, resource in resources.items():
        texture = all_textures[resource]
        raw = raw_texture(replay, texture.resourceId, 0, 0)
        entry = texture_record(texture)
        entry.update({"size": len(raw),
                      "file": output_file("eid_{:04d}_{}.texels".format(eid, kind), raw)})
        result[kind] = entry
    return result


def capture_actor_baseline(result):
    """Verify clear depth and stencil at every source character pixel."""
    snapshots = {snapshot["eid"]: snapshot for snapshot in result["snapshots"]}
    before = (OUTPUT / snapshots[427]["depthStencil"]["file"]).read_bytes()
    actor = (OUTPUT / snapshots[565]["depthStencil"]["file"]).read_bytes()
    pixel_width = 8
    total_pixels = len(before) // pixel_width
    clear_depth = 1.0
    clear_stencil = 0
    actor_count = 0
    for offset in range(0, len(actor), pixel_width):
        if actor[offset + 4] not in (6, 7):
            continue
        actor_count += 1
        if struct.unpack_from("<fB", before, offset) != (clear_depth, clear_stencil):
            raise ValueError("A background draw changed depth/stencil in the character region")
    if not actor_count or len(before) != len(actor):
        raise ValueError("Missing actor depth/stencil samples")
    result["actorBaseline"] = {
        "sourceEid": 427,
        "maskEid": 565,
        "maskStencilValues": [6, 7],
        "pixelCount": actor_count,
        "texturePixelCount": total_pixels,
        "clearDepth": clear_depth,
        "clearStencil": clear_stencil,
    }


def capture_draws(replay, result):
    all_textures = {int(texture.resourceId): texture for texture in replay.GetTextures()}
    exported = result["textures"]
    for eid in CHARACTER_DRAWS:
        replay.SetFrameEvent(eid, True)
        pipe = replay.GetPipelineState()
        vulkan = replay.GetVulkanPipelineState()
        vertex_reflection = pipe.GetShaderReflection(rd.ShaderStage.Vertex)
        pixel_reflection = pipe.GetShaderReflection(rd.ShaderStage.Pixel)
        draw = {"eid": eid}
        draw.update(mesh(replay, eid, vertex_reflection))
        draw["psInputs"], _ = signature(pixel_reflection.inputSignature)
        draw["psOutputs"], _ = signature(pixel_reflection.outputSignature)
        draw["shader"], draw["buffers"] = shader(replay, pipe, eid, rd.ShaderStage.Pixel, vulkan.fragmentShader)
        draw["vertexShader"], draw["vertexBuffers"] = shader(
            replay, pipe, eid, rd.ShaderStage.Vertex, vulkan.vertexShader)
        if eid == 468:
            uniforms = next(block for block in draw["vertexBuffers"]
                            if (block["set"], block["binding"]) == (1, 0))
            contents = (OUTPUT / uniforms["file"]).read_bytes()
            result["camera"] = {
                "sourceEid": eid,
                "sourceSet": uniforms["set"],
                "sourceBinding": uniforms["binding"],
                "worldPosition": list(struct.unpack_from("<3f", contents, 0)),
                "worldToClipColumns": [list(struct.unpack_from("<4f", contents, 144 + 16 * column))
                                       for column in range(4)],
            }
        draw["textures"] = texture_bindings(replay, pipe, pixel_reflection, all_textures, exported)
        draw["samplers"] = [
            sampler_record(used.sampler) for used in pipe.GetSamplers(rd.ShaderStage.Pixel, False)
        ]
        draw.update(state_record(pipe, vulkan))
        result["draws"].append(draw)
        output_json("manifest.json", result)

    resources = {"color": 24434, "depthStencil": 11508}
    for eid in (427, 565, 587, 638):
        result["snapshots"].append(snapshot(replay, all_textures, eid, resources))
    capture_actor_baseline(result)


def main():
    OUTPUT.mkdir(parents=True, exist_ok=True)
    result = {
        "capture": str(CAPTURE),
        "captureFrame": 8161,
        "excludedSceneDraws": list(SCENE_DRAWS),
        "draws": [],
        "textures": {},
        "snapshots": [],
    }
    capture = rd.OpenCaptureFile()
    replay = None
    try:
        status = capture.OpenFile(str(CAPTURE), "", None)
        if status != rd.ResultCode.Succeeded:
            raise RuntimeError(str(status))
        status, replay = capture.OpenCapture(rd.ReplayOptions(), None)
        if status != rd.ResultCode.Succeeded:
            raise RuntimeError(str(status))
        capture_draws(replay, result)
    except Exception:
        result["error"] = traceback.format_exc()
    finally:
        if replay is not None:
            replay.Shutdown()
        capture.Shutdown()
        output_json("manifest.json", result)


main()
