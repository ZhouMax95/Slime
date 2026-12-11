import csv
import json
import os
import tempfile

import qrenderdoc as qrd
import renderdoc as rd


TITLE = "EID Resource Index"
MAX_EVENT = (1 << 32) - 1
NO_REFLECTION_INDEX = (1 << 32) - 1
STAGES = (
    ("VS", rd.ShaderStage.Vertex),
    ("HS", rd.ShaderStage.Hull),
    ("DS", rd.ShaderStage.Domain),
    ("GS", rd.ShaderStage.Geometry),
    ("TS", rd.ShaderStage.Task),
    ("MS", rd.ShaderStage.Mesh),
    ("PS", rd.ShaderStage.Pixel),
)


def register(version, ctx):
    ctx.Extensions().RegisterWindowMenu(qrd.WindowMenu.Tools, [TITLE], open_index)


def unregister():
    pass


def parse_range(first, last):
    start, end = int(first), int(last)
    if not 1 <= start <= end <= MAX_EVENT:
        raise ValueError("输入有效的 EID 范围，且起点不能大于终点。")
    return start, end


def request_range(extensions, current_event):
    qt = extensions.GetMiniQtHelper()
    dialog = qt.CreateToplevelWidget(TITLE)
    qt.SetLayoutMargins(dialog, 12, 8)
    qt.SetLayoutSpacing(dialog, 6)

    fields = []
    for label_text in ("起始 EID", "结束 EID"):
        row = qt.CreateHorizontalContainer()
        label = qt.CreateLabel()
        qt.SetWidgetText(label, label_text)
        entry = qt.CreateTextBox(True)
        qt.SetWidgetText(entry, str(max(1, current_event)))
        qt.AddWidget(row, label)
        qt.AddWidget(row, entry)
        qt.AddWidget(dialog, row)
        fields.append(entry)

    selected = []

    def accept(ctx, widget, text):
        try:
            selected.extend(parse_range(*(qt.GetWidgetText(field) for field in fields)))
        except ValueError:
            extensions.ErrorDialog("请输入有效的起止 EID，例如 428 和 638。", TITLE)
            return
        qt.CloseCurrentDialog(True)

    buttons = qt.CreateHorizontalContainer()
    scan = qt.CreateButton(accept)
    qt.SetWidgetText(scan, "生成索引")
    cancel = qt.CreateButton(lambda ctx, widget, text: qt.CloseCurrentDialog(False))
    qt.SetWidgetText(cancel, "取消")
    qt.AddWidget(buttons, scan)
    qt.AddWidget(buttons, cancel)
    qt.AddWidget(dialog, buttons)
    return tuple(selected) if qt.ShowWidgetAsDialog(dialog) else None


def draw_actions(roots, start, end):
    pending = list(roots)
    draws = []
    while pending:
        action = pending.pop()
        pending.extend(action.children)
        if start <= action.eventId <= end and action.flags & rd.ActionFlags.Drawcall:
            draws.append(action)
    return sorted(draws, key=lambda action: action.eventId)


def buffer_metadata(binding):
    if binding.resourceId == rd.ResourceId.Null():
        return None
    return {
        "resource_id": int(binding.resourceId),
        "byte_offset": binding.byteOffset,
        "byte_stride": binding.byteStride,
    }


def sampled_textures(pipe, descriptions, names, eid_name, shared_names):
    result = []
    for stage_label, stage in STAGES:
        if pipe.GetShader(stage) == rd.ResourceId.Null():
            continue
        reflection = pipe.GetShaderReflection(stage)
        if not reflection:
            continue
        for usage in pipe.GetReadOnlyResources(stage, True):
            descriptor, access = usage.descriptor, usage.access
            rid = int(descriptor.resource)
            if rid not in descriptions:
                continue

            binding_set, binding_number, shader_name = None, None, ""
            if access.index != NO_REFLECTION_INDEX and access.index < len(reflection.readOnlyResources):
                resource = reflection.readOnlyResources[access.index]
                binding_set = resource.fixedBindSetOrSpace
                binding_number = resource.fixedBindNumber
                shader_name = resource.name
                binding_name = "s{:02d}_b{:02d}".format(binding_set, binding_number)
            else:
                binding_name = "store{}_o{}".format(int(access.descriptorStore), access.byteOffset)
            label = "{}_{}_{}".format(eid_name, stage_label, binding_name)
            if access.arrayElement:
                label += "_a{:02d}".format(access.arrayElement)

            tex = descriptions[rid]
            view_format = descriptor.format.Name()
            view_key = (
                rid, view_format, descriptor.firstMip, descriptor.numMips,
                descriptor.firstSlice, descriptor.numSlices,
            )
            result.append({
                "label": label,
                "shared_label": shared_names.setdefault(view_key, label),
                "resource_id": rid,
                "resource_name": names.get(rid, ""),
                "stage": stage_label,
                "set_or_space": binding_set,
                "binding": binding_number,
                "array_element": access.arrayElement,
                "shader_name": shader_name,
                "view_format": view_format,
                "resource_format": tex.format.Name(),
                "dimension": str(tex.type),
                "width": tex.width,
                "height": tex.height,
                "depth": tex.depth,
                "first_mip": descriptor.firstMip,
                "mip_count": descriptor.numMips,
                "first_slice": descriptor.firstSlice,
                "slice_count": descriptor.numSlices,
            })
    return result


def build_index(controller, capture_name, start, end, restore_event=None):
    descriptions = {int(tex.resourceId): tex for tex in controller.GetTextures()}
    names = {int(resource.resourceId): resource.name for resource in controller.GetResources()}
    structured = controller.GetStructuredFile()
    actions = draw_actions(controller.GetRootActions(), start, end)
    shared_names = {}
    draws = []
    try:
        for action in actions:
            eid = action.eventId
            eid_name = "EID_{:04d}".format(eid)
            controller.SetFrameEvent(eid, False)
            pipe = controller.GetPipelineState()
            indexed = bool(action.flags & rd.ActionFlags.Indexed)
            draws.append({
                "eid": eid,
                "event": action.GetName(structured),
                "mesh_label": eid_name + "_Mesh",
                "indexed": indexed,
                "index_or_vertex_count": action.numIndices,
                "instances": action.numInstances,
                "index_offset": action.indexOffset,
                "base_vertex": action.baseVertex,
                "vertex_offset": action.vertexOffset,
                "instance_offset": action.instanceOffset,
                "topology": str(pipe.GetPrimitiveTopology()),
                "index_buffer": buffer_metadata(pipe.GetIBuffer()) if indexed else None,
                "vertex_buffers": [
                    dict(buffer_metadata(binding), slot=slot)
                    for slot, binding in enumerate(pipe.GetVBuffers())
                    if binding.resourceId != rd.ResourceId.Null()
                ],
                "color_targets": [int(rid) for rid in action.outputs if rid != rd.ResourceId.Null()],
                "depth_target": int(action.depthOut) or None,
                "textures": sampled_textures(pipe, descriptions, names, eid_name, shared_names),
            })
    finally:
        if actions and restore_event is not None:
            controller.SetFrameEvent(restore_event, True)

    return {
        "schema_version": 1,
        "capture": capture_name,
        "api": str(controller.GetAPIProperties().pipelineType),
        "first_eid": start,
        "last_eid": end,
        "draws": draws,
    }


def write_csv(stream, index):
    columns = (
        "capture", "eid", "event", "mesh_label", "indexed", "index_or_vertex_count",
        "instances", "label", "shared_label", "stage", "set_or_space", "binding",
        "array_element", "resource_id", "resource_name", "shader_name", "view_format",
        "resource_format", "dimension", "width", "height", "depth", "first_mip",
        "mip_count", "first_slice", "slice_count",
    )
    writer = csv.DictWriter(stream, columns)
    writer.writeheader()
    for draw in index["draws"]:
        base = {column: draw[column] for column in columns if column in draw}
        base["capture"] = index["capture"]
        for texture in draw["textures"] or [{}]:
            row = dict(base, **texture)
            # Capture-provided names are plain text when opened in a spreadsheet.
            for key, value in row.items():
                if isinstance(value, str) and value.lstrip().startswith(("=", "+", "-", "@")):
                    row[key] = "'" + value
            writer.writerow(row)


def save_index(path, index):
    is_csv = path.lower().endswith(".csv")
    encoding = "utf-8-sig" if is_csv else "utf-8"
    directory = os.path.dirname(os.path.abspath(path))
    temp_path = None
    try:
        with tempfile.NamedTemporaryFile(
            mode="w", encoding=encoding, newline="", dir=directory, delete=False,
        ) as stream:
            temp_path = stream.name
            if is_csv:
                write_csv(stream, index)
            else:
                json.dump(index, stream, indent=2, ensure_ascii=False)
                stream.write("\n")
        os.replace(temp_path, path)
        temp_path = None
    finally:
        if temp_path is not None:
            os.unlink(temp_path)


def open_index(ctx, data):
    extensions = ctx.Extensions()
    if not ctx.IsCaptureLoaded():
        extensions.MessageDialog("请先打开一份抓帧。", TITLE)
        return
    selected = request_range(extensions, ctx.CurSelectedEvent())
    if selected is None:
        return
    start, end = selected
    capture = ctx.GetCaptureFilename()
    original_event = ctx.CurEvent()
    result = {}

    def scan(controller):
        try:
            result["index"] = build_index(
                controller, os.path.basename(capture), start, end, original_event,
            )
        except Exception as exc:
            result["error"] = str(exc)

    ctx.Replay().BlockInvoke(scan)
    if "error" in result:
        extensions.ErrorDialog(result["error"], TITLE)
        return
    index = result.get("index")
    if not index or not index["draws"]:
        extensions.MessageDialog("该 EID 范围内没有 Draw。", TITLE)
        return
    guessed_name = "EID_{:04d}-{:04d}_Index.json".format(start, end)
    initial = os.path.join(os.path.dirname(capture), guessed_name)
    filename = extensions.SaveFileName("保存 EID 索引", initial, "JSON (*.json);;CSV (*.csv)")
    if filename:
        if not filename.lower().endswith((".json", ".csv")):
            filename += ".json"
        try:
            save_index(filename, index)
        except OSError as exc:
            extensions.ErrorDialog(str(exc), TITLE)
            return
        extensions.MessageDialog("已记录 {} 笔 Draw。\n{}".format(len(index["draws"]), filename), TITLE)
