# EID Asset Exporter

RenderDoc 1.47 的批量导出扩展，适用于分析和归档你自己制作的内容。每个 EID 对应一个 Draw，将其 VS Input 网格和 Shader 绑定的只读纹理整理在同一目录。

## 使用

1. 将 `eid_asset_exporter` 文件夹放到 `%APPDATA%\qrenderdoc\extensions`，在 **Tools → Manage Extensions** 加载 **EID Asset Exporter**。 [RenderDoc 扩展安装说明](https://github.com/baldurk/renderdoc/blob/v1.47/docs/how/how_python_extension.rst)
2. 打开自己的抓帧，在 **Tools → EID Asset Exporter** 填写 EID。默认 20 个框。调整到 1–64 个后点 **应用数量**。每框填写一个 EID，空框跳过，重复 EID 只处理一次。
3. 点 **选择目录并导出**。在选定位置下生成新的批次目录，之前的批次保留。

## 文件和查找方式

```text
MyCapture_EID_Assets/
  Export_Report.json
  EID_0012/
    EID_0012_Mesh.obj
    EID_0012_Mesh.rdmesh
    EID_0012_PS_s00_b00_R40.png
    EID_0012_Manifest.json
```

贴图名包含 EID、阶段、绑定和 ResourceId。例如 `EID_0012_PS_s00_b00_R40.png` 对应 EID 12 的片元阶段 set 0、binding 0、ResourceId 40。同一 EID 内相同资源视图的绑定共享一份文件，每条绑定仍有独立的清单记录。

- **网格**使用 OBJ，保留 VS Input 的位置、可识别的法线和 UV0。支持索引或非索引的三角形列表、条带和扇形。位置、法线、切线和 UV0 的覆盖框可填名称或从 0 开始的列索引，位置之外的属性可填 `-` 跳过。识别到四分量切线时，额外生成 `EID_0012_Mesh.rdmesh`，记录切线 XYZ 和 W。OBJ 适合静态几何检查，骨骼、动画、额外 UV 和世界变换需要其他资产格式。
- **在 Unity 保留切线**时使用 `.rdmesh`。Slime 的 [RenderDocMeshImporter](../../../Assets/Editor/RenderDocMeshImporter.cs) 会把它导入为原生 Mesh，对应文件记录在单 EID 清单的 `unity_mesh_file`。可把这个 Mesh 分配给 MeshFilter。切线框留空时识别 `TANGENT` 等常见属性名，通用名如 `_input2` 则按该 Draw 的 VS Input 填写。
- **纹理**通常用 PNG 保存绑定的起始 mip，保留 Alpha。立方体、数组、体积及高精度纹理使用 DDS 保存底层资源和子资源。在 Unity 配置数据贴图时，参照清单里的 `view_format` 判定 sRGB 或线性，并按实际用途设置法线导入。
- **失败记录**在 `Export_Report.json` 和单 EID 清单中。无效 EID、无法解析的顶点输入及纹理保存错误会分别记录，批次继续处理后续条目。

网格位置保留捕获时的 VS Input 坐标。纹理清单还记录格式、尺寸、mip 和层范围，便于在 Unity 中手工绑定自己的材质。 [RenderDoc Mesh Viewer](https://github.com/baldurk/renderdoc/blob/v1.47/docs/window/mesh_viewer.rst) · [RenderDoc Texture Viewer](https://github.com/baldurk/renderdoc/blob/v1.47/docs/window/texture_viewer.rst)
