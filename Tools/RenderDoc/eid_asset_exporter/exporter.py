import json
import os
import re
from pathlib import Path

import renderdoc as rd

from .mesh import write_mesh


STAGES = (
    ("VS", rd.ShaderStage.Vertex),
    ("HS", rd.ShaderStage.Hull),
    ("DS", rd.ShaderStage.Domain),
    ("GS", rd.ShaderStage.Geometry),
    ("TS", rd.ShaderStage.Task),
    ("MS", rd.ShaderStage.Mesh),
    ("PS", rd.ShaderStage.Pixel),
)


def find_actions(roots, event_ids):
    remaining = list(roots)
    wanted = set(event_ids)
    found = {}
    while remaining and wanted:
        action = remaining.pop()
        remaining.extend(action.children)
        if action.eventId in wanted:
            found[action.eventId] = action
            wanted.remove(action.eventId)
    return found


def unique_directory(parent, name):
    root = Path(parent)
    index = 1
    while True:
        suffix = "" if index == 1 else "_{:03d}".format(index)
        folder = root / (name + suffix)
        try:
            folder.mkdir()
            return folder
        except FileExistsError:
            index += 1


def enumerate_bindings(pipe, textures):
    for label, stage in STAGES:
        shader = pipe.GetShaderReflection(stage)
        if not shader:
            continue
        resources = shader.readOnlyResources
        for used in pipe.GetReadOnlyResources(stage, True):
            descriptor, access = used.descriptor, used.access
            resource_id = int(descriptor.resource)
            if resource_id not in textures:
                continue
            if access.index < len(resources):
                resource = resources[access.index]
                name = "s{:02d}_b{:02d}".format(resource.fixedBindSetOrSpace, resource.fixedBindNumber)
                shader_name = resource.name
            else:
                name = "store{}_o{}".format(int(access.descriptorStore), access.byteOffset)
                shader_name = ""
            if access.arrayElement:
                name += "_a{:02d}".format(access.arrayElement)
            yield label, name, shader_name, descriptor, textures[resource_id]


def save_texture(controller, folder, stem, descriptor, texture):
    fmt = descriptor.format.Name()
    linear_or_srgb_byte = (
        texture.format.compByteWidth == 1 and str(texture.format.compType).split(".")[-1] in ("UNorm", "UNormSRGB")
    )
    compressed_color = fmt.upper().startswith(("BC1", "BC2", "BC3", "BC4", "BC5", "BC7")) and "SNORM" not in fmt.upper()
    simple_2d = texture.arraysize == 1 and texture.depth == 1 and not texture.cubemap
    is_png = simple_2d and (linear_or_srgb_byte or compressed_color)
    save = rd.TextureSave()
    save.resourceId = descriptor.resource
    save.typeCast = descriptor.format.compType
    save.destType = rd.FileType.PNG if is_png else rd.FileType.DDS
    save.alpha = rd.AlphaMapping.Preserve
    save.mip = descriptor.firstMip if is_png else -1
    save.slice.sliceIndex = descriptor.firstSlice if is_png else -1
    if texture.msSamp > 1:
        save.sample.mapToArray = False
        save.sample.sampleIndex = 0
    path = folder / (stem + (".png" if is_png else ".dds"))
    try:
        result = controller.SaveTexture(save, str(path))
        if result != rd.ResultCode.Succeeded or not path.is_file() or not path.stat().st_size:
            raise ValueError(str(result))
    except Exception:
        if path.is_file():
            path.unlink()
        raise
    return path.name


def export_textures(controller, pipe, folder, stem, textures):
    rows = []
    by_view = {}
    for stage, binding, shader_name, descriptor, texture in enumerate_bindings(pipe, textures):
        rid = int(descriptor.resource)
        fmt = descriptor.format.Name()
        key = (rid, fmt, descriptor.firstMip, descriptor.numMips,
               descriptor.firstSlice, descriptor.numSlices)
        label = "{}_{}_{}_R{}".format(stem, stage, binding, rid)
        result = by_view.get(key)
        if result is None:
            try:
                result = {"file": save_texture(controller, folder, label, descriptor, texture)}
            except Exception as exc:
                result = {"error": str(exc)}
            by_view[key] = result
        rows.append(dict(result, label=label, stage=stage, binding=binding, shader_name=shader_name,
                         resource_id=rid, view_format=fmt, format=texture.format.Name(),
                         width=texture.width, height=texture.height, depth=texture.depth,
                         mip=descriptor.firstMip, mip_count=descriptor.numMips,
                         first_slice=descriptor.firstSlice, slice_count=descriptor.numSlices,
                         resource_mips=texture.mips, resource_slices=texture.arraysize,
                         msaa_samples=texture.msSamp))
    return rows


def write_json(path, data):
    temporary = path.with_suffix(".partial")
    try:
        with temporary.open("w", encoding="utf-8", newline="\n") as stream:
            json.dump(data, stream, indent=2, ensure_ascii=False)
            stream.write("\n")
        os.replace(temporary, path)
    finally:
        if temporary.exists():
            temporary.unlink()


def export_batch(controller, capture, event_ids, parent, overrides, restore_event=None):
    capture_stem = re.sub(r"[^\w.-]+", "_", Path(capture).stem).strip(".") or "capture"
    folder = unique_directory(parent, capture_stem[:80] + "_EID_Assets")
    actions = find_actions(controller.GetRootActions(), event_ids)
    textures = {int(texture.resourceId): texture for texture in controller.GetTextures()}
    structured = controller.GetStructuredFile()
    report = {"capture": Path(capture).name, "directory": str(folder), "events": []}
    try:
        for eid in event_ids:
            stem = "EID_{:04d}".format(eid)
            action = actions.get(eid)
            record = {"eid": eid, "mesh": None, "textures": [], "errors": []}
            report["events"].append(record)
            if action is None or not action.flags & rd.ActionFlags.Drawcall:
                record["errors"].append("This EID is not a draw call in the current capture.")
                continue

            record["draw"] = action.GetName(structured)
            output = folder / stem
            output.mkdir()
            record["directory"] = stem
            try:
                controller.SetFrameEvent(eid, True)
                pipe = controller.GetPipelineState()
                mesh_path = output / (stem + "_Mesh.obj")
                try:
                    mesh = write_mesh(controller, pipe, action, mesh_path, stem + "_Mesh", overrides)
                    record["mesh"] = dict(mesh, file=mesh_path.name)
                except Exception as exc:
                    for path in (mesh_path, mesh_path.with_suffix(".rdmesh")):
                        if path.is_file():
                            path.unlink()
                    record["errors"].append("Mesh: " + str(exc))
                record["textures"] = export_textures(controller, pipe, output, stem, textures)
            except Exception as exc:
                record["errors"].append(str(exc))
            write_json(output / (stem + "_Manifest.json"), record)
    finally:
        try:
            if restore_event is not None:
                controller.SetFrameEvent(restore_event, True)
        finally:
            write_json(folder / "Export_Report.json", report)
    return report
