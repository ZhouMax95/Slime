# RenderDoc 角色资产与 Slime 场景差异

抓帧是 `战双角色1.rdc` 的 **frame 8161**。画面显示露西亚·黎明的「泛用式·改」涂装。EID 447–637 包含角色几何和地面投影的绘制，主颜色目标为 `ResourceId::24434`（1920×1080）。EID 427 的目标只有背景，EID 638 结束 Pass 时已包含完整人物。早期的 frame 14861 对应「泛用式·终」，其中 EID 153 写入 512×512 的离屏目标，两份抓帧适用的服装网格数据不同。

Unity MCP 已确认项目根目录为 `E:/UnityProjects/Slime`，编辑器为 Unity 6000.2.10f1，项目色彩空间为 Linear。当前场景 [Charecter.unity](../Assets/Scenes/Charecter.unity) 已有 `R2LuxiyaMd010031`。以下比较以这个实例的有效网格和材质为准。

## 网格与场景绑定

| 部位 | frame 8161 的代表 EID | 抓帧中引用顶点 / 索引 | Slime 场景网格顶点 / 索引 | 核对结果 |
| --- | --- | ---: | ---: | --- |
| 服装主体、靴子和部分头饰 | 468 | 14,715 / 40,386 | 16,172 / 44,016 | 索引数相差 3,630。先按不同服装网格比较 |
| 颈部和腿部露出的皮肤 | 475 | 591 / 2,307 | 604 / 2,355 | 两边索引数不同 |
| 腰胯服装 | 461 | 866 / 2,736 | 866 / 2,736 | 数量相符 |
| 面部 | 505 | 1,596 / 6,702 | 1,766 / 6,702 | 源 FBX 有 1,596 个控制点，场景引用烘焙后的网格 |
| 眼部 | 512 | 316 / 1,296 | 316 / 1,296 | 数量相符 |
| 头发 | 542、553 | 2,124 / 8,679 | 2,072 / 8,679 | 源 FBX 有 2,124 个控制点，场景引用烘焙后的网格 |
| 脸颊附近小网格 | 587、637 | 55 / 180 | 55 / 180 | 数量相符，Slime 实例上的 Cheek 当前停用 |
| 武器 | 454 | 895 / 2,307 | 四个渲染器分别有 768、792、732、732 个索引，腰部武器有 6,252 个 | 现有场景的网格拆分不同 |

抓帧列的顶点数来自当前 Draw 引用的唯一索引。Unity 列是当前 Mesh 的顶点数，FBX 控制点是另一种计数。数量相符只能作为对应部位的线索。要校验拓扑和 UV，还需比较三角形排列、UV 接缝、顶点法线和切线。

场景覆盖了 Body、Face、Cloth 和 Hair 的共享网格，使用 `SmoothOutlineHemiOct` 烘焙结果。[场景覆盖位置](../Assets/Scenes/Charecter.unity#L731) · [描边烘焙源码](../Assets/Editor/SmoothOutlineNormalBakerHemiOct.cs#L137)

烘焙器用顶点色 RG 存切线空间平滑法线的半八面体编码，清空 B 并保留输入 A。这个顶点色流应独立于材质贴图的 RGBA 解释。[Unity 描边解码](../Assets/Shaders/PunishingShader/PunishingOutline.hlsl#L151)

## 当前材质与抓帧的主要区别

| 部位 | Slime 当前行为 | 对照抓帧时要核对的点 |
| --- | --- | --- |
| 服装 | `PunishingCloth` 将 PBR.R 用作金属度，`1−PBR.G` 用作感知粗糙度，B 用作遮蔽，A 权衡 NPR/PBR 两路颜色。ClothAO.G 影响阴影，ClothAO.R 用于本地风格化高光 | EID 468 中 packed map 的 **G** 进入金属度式混合，**R** 进入粗糙度式高光计算。A 进入照明项，当前证据不支持把它解释成 NPR/PBR 混合。详见[通道证据](RenderDoc-角色贴图通道.md) |
| 身体 | `PunishingBody` 用 Base.RGB、AO.G、法线贴图和材质模式决定的 Ramp；当前 Body 高光强度为 0。PBR 只串到禁用的调试槽 | EID 475 使用 RGB 法线和线性 packed map。复查时应记录当前分支、光照常量、共享阴影输入 |
| 腰胯 | `PunishingBody` 材质启用 `_DEBUG_TEXTURE`，使用脸颊贴图 A 的灰度预览；主 AO、正常法线槽和 Ramp 均为空 | EID 461 走正常着色，有独立的 Base、法线、packed map 和线性 AO 贴图 |
| 面部 | 主 Pass 采样 AO 后未用其值。现有材质将 FaceAO 绑定到鼻部遮罩，R 乘强度后直接加进漫反射。源码中另算了方向高光，该量未进入最终颜色 | EID 505 主颜色与 EID 523 的脸部模板写入分别执行。检查 mask R 的位置时应同时核对管线状态 |
| 眼睛 | `PunishingEye` 用 AO.G 调高光，GUI 标签显示 AO.R。主 Pass 一起写颜色和模板 | 抓帧的颜色绘制 EID 512 与模板绘制 EID 529 分开，两个事件各有不同的贴图 |
| 头发 | 当前 `HairHEAO.R` 乘 Blinn–Phong 高光，第二遍的 alpha 来自材质常量 `_BaseColor.a`。两个通道均用模板 Ref 1 且 Pass Keep | EID 542 和 553 按模板值 7 分流。EID 553 绑定额外的 64×64 sRGB RGBA 贴图，其 A 在此帧影响 RGB 混合 |
| 武器 | `SkillSword` 使用现有 Cloth Shader，PBR 槽为空 | EID 454 的 albedo 为 1024×1024，有单独的 512×512 线性 packed map 和 128×128 立方体采样 |

源码锚点：[服装通道](../Assets/Shaders/PunishingShader/PunishingCloth.shader#L271) · [身体通道](../Assets/Shaders/PunishingShader/PunishingBody.shader#L237) · [腰胯材质](../Assets/Arts/R2LuxiyaMd010031/Materials/R2Luxiya01001Crotch.mat#L14) · [面部高光](../Assets/Shaders/PunishingShader/PunishingFace.shader#L308) · [眼睛 AO](../Assets/Shaders/PunishingShader/PunishingEye.shader#L190) · [头发第二遍](../Assets/Shaders/PunishingShader/PunishingHair.shader#L314) · [武器 PBR 槽](../Assets/Arts/R2LuxiyaMd010031/Materials/SkillSword.mat#L77)

## 贴图导入与后续对照

基础色按 Vulkan 视图的 sRGB 格式核对。此帧的 FaceAO、EyeAO 和 HairHEAO 对应的遮罩视图均是线性 UNORM。Slime 当前同部位的三个 PNG 则都启用了 sRGB 导入。比较遮罩时先把导入选项与纹理实际像素内容分开检查。Vulkan 对 sRGB RGB 分量执行解码，A 仍为线性分量。[Vulkan 采样规则](https://github.khronos.org/Vulkan-Site/spec/latest/chapters/textures.html)

将抓帧中绑定资源的 mip 0 与 Slime 源 PNG 解码为 RGBA8，在内存里比较。两种行顺序都参与比较，下表采用误差较小的一种。误差以单通道 8 位值 0–255 为单位。这个过程比较的是源像素和抓帧视图数据，Unity 的平台压缩、法线导入和 sRGB 解码仍需另行核对。

| 抓帧资源 | Slime 文件 | 像素对照 |
| --- | --- | --- |
| `74848`、`74878`、`74891` | `ClothNM`、`BodyNM`、`HairNM` | 翻转行顺序后，RGBA 逐字节一致 |
| `74897` | `HairHEAO` | 翻转行顺序后，256×256 的 RGBA 逐字节一致。两边照明差异可以继续从取样色彩空间、通道和 Pass 查起 |
| `74811` | `PBR` | 都是 512×512。RGBA 平均绝对误差分别为 3.085、2.639、2.885、0.211，布局和数值接近 |
| `74861` | `ClothAO` | 都是 512×512。RGBA 平均绝对误差分别为 0.782、1.213、0.263、0 |
| `74932` | `FaceAO` | 都是 512×512。R/G/A 平均绝对误差为 0.025、1.212、0，B 则为 253.987，B 不能用当前 PNG 直接替代 |
| `74851` | `EyeAO` | 都是 64×64。RGBA 平均绝对误差分别为 0.024、1.214、0.024、0 |
| `74843` | `Hair` | EID 553 的 sRGB 贴图是 64×64，现有 Hair Base 是 512×512，尺寸无法直接对齐 |
| `75071` | `SkillSword` | 抓帧 1024×1024，Slime 512×512 |

像素匹配可以确认某些输入的对应关系。比如 HairHEAO 的源像素完全一致，仍需使用抓帧的线性采样方式才能对齐它的 RGB 数值。原始纹理文件位于 [Slime 的 Textures 目录](../Assets/Arts/R2LuxiyaMd010031/Textures)，完整的 25 对比较保存在 [逐通道统计](../Logs/RenderDocChannelReview/existing_texture_comparison.json)。

检查角色材质时，对照 EID 565 的角色颜色目标。EID 957 还会读取场景颜色和其他后处理资源，上屏颜色会继续变化。

## frame 8161 导出与覆盖验证

读取 11 份 EID manifest 中的 65 个纹理绑定，按资源编号、mip 和 slice 与 RenderDoc 回放的原始 texel 数据比较。清单引用 55 个物理文件、35 个资源。52 个 PNG 解码后的 mip 0 RGBA8 逐字节匹配，行顺序与回放数据相同。3 个 DDS 采用 DXGI `R8G8B8A8_UNORM_SRGB`，六面合计 102 个面与 mip 的组合，全部逐字节匹配。`75078`、`74905` 和 `74921` 分别有 8、1、8 层 mip。武器 `75082` 的 PNG 只存 mip 0，抓帧资源共有 10 层 mip。复用这些文件时仍要按绑定恢复视图、色彩空间和 sampler。[EID 导出清单](../Assets/Arts/MyCharacter/角色1_EID_Assets/Export_Report.json)

EID 454、461、468、475、505、542 和 553 的 `.rdmesh` 三角形索引与回放中的 Post-VS 索引一一对应。按每个 Draw 拟合导出的物体空间位置到齐次裁剪坐标，所有坐标分量的最大绝对误差小于 `2e-6`。原清单中，EID 512 和 587 的切线导出因输入分量数不匹配失败，523 和 529 的法线导出也有同类错误。直接读取回放能取得这四个事件的 Post-VS 顶点与索引，数量依次为 `316 / 1,296`、`55 / 180`、`1,596 / 6,702`、`316 / 1,296`。描边事件 447、481、487、493、498、565 以及 Alpha 专用事件 637 也有独立的 Post-VS 数据。

角色 Draw 的 viewport 和 scissor 都覆盖完整的 1920×1080，单采样，深度范围为 `0–1`，Vulkan 的裁剪深度模式为 `−1–1`。颜色目标 `24434` 为线性 HDR `R16G16B16A16_FLOAT`，深度模板 `11508` 为 `D32S8`。直接比较原始半精度颜色时，EID 427 的舞台底图与 EID 565 的最后一道可见角色描边之间有 **124,924** 个 RGBA 像素发生变化。这些像素与 EID 565 的模板覆盖逐点重合，其中 124,799 个为 Stencil 6，125 个为 Stencil 7。原始坐标包围盒为 `x=705–1061`、`y=69–926`。EID 427 已有 639,141 个非零 Alpha 像素，因此角色覆盖从模板取得。显示原始目标时按行翻转，头部位于画面上方。

角色颜色对照取 EID 565。EID 576 的变化集中在脚下，597–626 重用各部位网格的索引规模并将几何投射到地面。两组绘制只改目标 RGB。EID 587 与 637 在各自前后比较中没有可测的原始 RGBA 变化。EID 637 的写掩码为 A，因此仍需要单独记录其管线状态。EID 638 的目标颜色包含场景投影，EID 1385 的上屏画面还包含 UI 和后处理。

## Slime 中的参考实现

场景 `Charecter` 内的 `RenderDoc Character - Frame 8161` 有 18 个 EID 子对象。Scene View 和 Game View 中的角色使用当前 URP 相机及场景光照。选中根节点后，**Open captured view** 可以使用原始抓帧机位、光照、分辨率和绘制顺序，且可停在任意角色事件。两种视图的网格姿势都来自 frame 8161。[场景](../Assets/Scenes/Charecter.unity) · [独立参考资产](../Assets/RenderDocReference/Frame8161)

参考 Shader 使用从抓帧 SPIR‑V 转换的 HLSL。材质的贴图采样、明暗分界、材质通道、高光形状、纹理视图分量映射和模板顺序都有对应的抓帧依据。抓帧预览上传原始常量缓冲区，采样原始阴影纹理和立方体，并写入独立 RGBA16F 和 D32S8 目标。原有 Punishing Shader、网格、材质与贴图仍可作为同场景对照。[逐 Draw Shader](../Assets/RenderDocReference/Frame8161/Shaders) · [常量绑定和回放](../Assets/RenderDocReference/RenderDocCharacterReference.cs)

### 在场景中调光

- 调整场景 `Directional Light` 的方向、颜色和强度。主光方向进入抓帧 Shader 的漫反射和半角高光计算，主光颜色进入原照明合成位置。移动相机时，视角高光、反射和描边随相机变动。六个描边 Draw 使用从原始顶点流导出的基准位置、平滑方向和厚度权重，在当前相机的视空间重新扩张。
- Scene Pass 使用 URP 的主光阴影衰减驱动 Toon 明暗边界。实体 EID 为项目投影。URP 的天空或探针 SH 提供环境漫反射，服装、腰胯和武器按原有反射方向和粗糙度采样场景反射探针。动态点光、聚光及其他额外灯采用 URP 的距离和阴影衰减，在材质照明合成处添加漫反射。
- 环境 SH、场景反射和额外灯的计算依赖当前 Unity 项目，属于场景适配。抓帧预览继续提供原始照明确认值。网格仍是抓帧的固定姿势，可以在场景里移动、旋转和改光。[URP 场景光照接入](../Assets/RenderDocReference/Frame8161/RenderDocSceneLighting.hlsl) · [按 EID 的采样和色彩接入点](../Tools/RenderDoc/character_scene_lighting.py)

在 Slime 的 URP 960×540 相机回读中，单独改变主光颜色、旋转主光、关闭主光阴影分别有 28,156、14,797、4,834 个重合覆盖像素的 RGB 变化超过 `1/255`。关闭主光强度后加入一个点光，27,281 个像素达到同一阈值。绕角色移动 25° 也检查了视角与描边的变化。随后恢复场景灯光并重测抓帧预览，EID 565 的覆盖和 RGBA 统计与下节一致。[场景光照回读](../Logs/RenderDocDynamic/lighting_comparison.json)

### GPU 回读结果

Unity 6000.2.10f1、Direct3D 12。用 EID 565 的原始模板 6/7 标识 RenderDoc 角色覆盖，与 Unity 的 1920×1080 角色目标比较。两侧覆盖均为 **124,924** 像素，位置完全一致。**123,771** 像素的半精度 RGBA 位模式一致，占 **99.08%**。**124,900** 像素的 RGB 每分量绝对误差均不超过 `1/255`。线性 RGB 平均绝对误差依次为 `2.39e-5`、`1.42e-5`、`1.33e-5`。

24 个超出 `1/255` 的像素中，9 个来自几乎同深度的三角形在不同 API 下的深度比较结果，包含颜色差异最大的描边像素。其余 15 个位于武器或头发主 Pass，两侧 Alpha 一致。这里的数值是独立回放目标的结果，Scene View 画面还有 URP 场景相机自身的显示与投影条件。[回读统计](../Logs/RenderDocReferenceCapture/unity_comparison.json) · [差异像素明细](../Logs/RenderDocReferenceCapture/compare_outliers.json)

### 复核与再生成

- 在 Unity 执行 **Tools → RenderDoc → Write frame 8161 validation readback**，将 EID 565 回读写到 `Logs/RenderDocReferenceCapture/unity_0565.raw`。从项目根目录运行 `python -B Tools/RenderDoc/verify_character_reference.py`，生成两张角色裁剪预览和逐像素报告。
- 如需从抓帧重新生成，在项目根目录分别使用 qrenderdoc 的 `--python Tools/RenderDoc/export_character_reference.py` 和 `--python Tools/RenderDoc/export_character_outline.py` 导出原始资源及描边顶点数据。可通过 `SLIME_RDC_REFERENCE_CAPTURE` 指向本机同一份抓帧。再运行 `python -B Tools/RenderDoc/prepare_character_reference.py --dll "<Unity Editor>/Data/Tools/spirv-cross-c-shared.dll"`，最后在 Unity 执行 **Tools → RenderDoc → Install frame 8161 character in active scene**。已安装的场景参考及其 Unity 资产可直接查看。[导出工具](../Tools/RenderDoc/export_character_reference.py) · [描边数据导出](../Tools/RenderDoc/export_character_outline.py) · [Unity 生成工具](../Tools/RenderDoc/prepare_character_reference.py) · [读回对比工具](../Tools/RenderDoc/verify_character_reference.py)
