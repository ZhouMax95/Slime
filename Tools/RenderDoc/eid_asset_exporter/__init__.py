import os

import qrenderdoc as qrd

from .exporter import export_batch


TITLE = "EID Asset Exporter"
MAX_FIELDS = 64
MAX_EID = (1 << 32) - 1
_field_count = 20
_exporting = False


def register(version, ctx):
    ctx.Extensions().RegisterWindowMenu(qrd.WindowMenu.Tools, [TITLE], open_exporter)


def unregister():
    pass


def parse_fields(values):
    ids = []
    for position, text in enumerate(values, 1):
        value = text.strip()
        if not value:
            continue
        if not value.isascii() or not value.isdecimal() or not 1 <= int(value) <= MAX_EID:
            raise ValueError("第 {} 个输入框需要填写有效的正整数 EID。".format(position))
        eid = int(value)
        if eid not in ids:
            ids.append(eid)
    if not ids:
        raise ValueError("请至少填写一个 EID。")
    return ids


def request_export(extensions, selected):
    global _field_count
    qt = extensions.GetMiniQtHelper()
    dialog = qt.CreateToplevelWidget(TITLE)
    qt.SetLayoutMargins(dialog, 12, 8)
    qt.SetLayoutSpacing(dialog, 6)

    def label(text):
        widget = qt.CreateLabel()
        qt.SetWidgetText(widget, text)
        return widget

    def button(text, callback):
        widget = qt.CreateButton(callback)
        qt.SetWidgetText(widget, text)
        return widget

    header = qt.CreateHorizontalContainer()
    qt.AddWidget(header, label("输入框数量（1–64）"))
    count_field = qt.CreateTextBox(True)
    qt.SetWidgetText(count_field, str(_field_count))
    qt.AddWidget(header, count_field)
    qt.AddWidget(dialog, header)
    qt.AddWidget(dialog, label("每框填写一个 EID。空框跳过，重复 EID 导出一次。"))

    grid = qt.CreateGridContainer()
    entries = []
    for i in range(MAX_FIELDS):
        field = qt.CreateTextBox(True)
        qt.AddGridWidget(grid, i // 4, i % 4, field, 1, 1)
        qt.SetWidgetVisible(field, i < _field_count)
        entries.append(field)
    if selected:
        qt.SetWidgetText(entries[0], str(selected))
    qt.AddWidget(dialog, grid)

    def apply_count(ctx, widget, text):
        global _field_count
        try:
            count = int(qt.GetWidgetText(count_field))
            if not 1 <= count <= MAX_FIELDS:
                raise ValueError
        except ValueError:
            extensions.ErrorDialog("输入框数量应在 1 到 64 之间。", TITLE)
            return
        if any(qt.GetWidgetText(field).strip() for field in entries[count:]):
            extensions.ErrorDialog("被隐藏的输入框中还有 EID。请先清空它们。", TITLE)
            return
        _field_count = count
        for i, field in enumerate(entries):
            qt.SetWidgetVisible(field, i < count)

    qt.AddWidget(header, button("应用数量", apply_count))
    qt.AddWidget(dialog, label("顶点属性可选覆盖。填名称或从 0 开始的列索引，留空自动识别。"))
    selectors = qt.CreateHorizontalContainer()
    fields = {}
    for role, text in (("position", "位置"), ("normal", "法线"), ("tangent", "切线"), ("uv", "UV0")):
        qt.AddWidget(selectors, label(text))
        fields[role] = qt.CreateTextBox(True)
        qt.AddWidget(selectors, fields[role])
    qt.AddWidget(dialog, selectors)
    values = {}

    def accept(ctx, widget, text):
        try:
            values["events"] = parse_fields(qt.GetWidgetText(field) for field in entries)
            values["overrides"] = {role: qt.GetWidgetText(field).strip() for role, field in fields.items()}
        except ValueError as exc:
            extensions.ErrorDialog(str(exc), TITLE)
            return
        qt.CloseCurrentDialog(True)

    footer = qt.CreateHorizontalContainer()
    qt.AddWidget(footer, button("选择目录并导出", accept))
    qt.AddWidget(footer, button("取消", lambda ctx, widget, text: qt.CloseCurrentDialog(False)))
    qt.AddWidget(dialog, footer)
    return values if qt.ShowWidgetAsDialog(dialog) else None


def open_exporter(ctx, callback_data):
    global _exporting
    extensions = ctx.Extensions()
    if _exporting:
        extensions.MessageDialog("上一批导出仍在进行。", TITLE)
        return
    if not ctx.IsCaptureLoaded():
        extensions.MessageDialog("请先打开一份抓帧。", TITLE)
        return

    settings = request_export(extensions, ctx.CurEvent())
    if settings is None:
        return
    capture = ctx.GetCaptureFilename()
    root = extensions.OpenDirectoryName("选择导出目录", os.path.dirname(capture))
    if not root:
        return
    event = ctx.CurEvent()
    _exporting = True

    def completed(report, error):
        global _exporting
        _exporting = False
        if error:
            extensions.ErrorDialog(error, TITLE)
            return
        events = report["events"]
        meshes = sum(row["mesh"] is not None for row in events)
        textures = sum(len({t["file"] for t in row["textures"] if "file" in t}) for row in events)
        incomplete = [str(row["eid"]) for row in events
                      if row["errors"] or any("error" in binding for binding in row["textures"])]
        message = "网格 {} 个，纹理 {} 个。\n{}".format(meshes, textures, report["directory"])
        if incomplete:
            message += "\n以下 EID 的导出不完整，请查看 Export_Report.json。\n" + ", ".join(incomplete)
        extensions.MessageDialog(message, TITLE)

    def run(controller):
        report, error = None, None
        try:
            report = export_batch(controller, capture, settings["events"], root, settings["overrides"], event)
        except Exception as exc:
            error = str(exc)
        qt = extensions.GetMiniQtHelper()
        qt.InvokeOntoUIThread(lambda: completed(report, error))

    try:
        ctx.Replay().AsyncInvoke(run)
    except Exception as exc:
        completed(None, str(exc))
