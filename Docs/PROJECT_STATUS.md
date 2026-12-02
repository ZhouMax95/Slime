# Slime 项目现状

记录日期：2026-12-02。

本记录以当前工作区的源码、材质和场景序列化配置为准。项目包含两条学习方向：CPU 软体史莱姆，以及《战双帕弥什》V1 角色的 URP 卡通渲染还原。近期角色工作集中在衣服、身体皮肤、描边和检视工具；尚未完成整套角色渲染的原版匹配。

本次只整理文档，没有修改代码、材质或场景，也没有重新运行 Unity、捕获画面或执行构建。因此，下文的“已实现”表示源码中存在该功能，不等于本次完成了运行验证。

## 1. 环境与入口

| 项目 | 当前状态 |
| --- | --- |
| Unity | `6000.2.10f1` |
| URP | `17.2.0` |
| Input System | `1.14.2`，项目使用新输入系统 |
| 色彩空间 | Linear |
| 角色场景 | [Assets/Scenes/Charecter.unity](../Assets/Scenes/Charecter.unity)，沿用现有拼写 |
| 史莱姆场景 | [Assets/SlimeDemo/Scenes/SlimeDemo.unity](../Assets/SlimeDemo/Scenes/SlimeDemo.unity) |
| Build Settings | 目前只包含史莱姆场景；角色场景尚未列入构建列表 |
| 默认管线资产 | [PC_RPAsset.asset](../Assets/Settings/PC_RPAsset.asset)，质量等级另有管线覆盖配置 |
| PC Renderer | [PC_Renderer.asset](../Assets/Settings/PC_Renderer.asset)，已配置描边 Feature 和 SSAO |

根目录 [README](../README.md) 主要介绍史莱姆学习路线；[旧衣服记录](PunishingCloth/README.md) 是 2026-11-07 的阶段快照，其中“尚无描边、深度 Pass、皮肤实现”等描述已不代表当前状态。查看现状时以本文件和源码为准。

## 2. 角色渲染的主要文件

| 文件 | 职责 |
| --- | --- |
| [PunishingCloth.shader](../Assets/Arts/R2LuxiyaMd010031/Shaders/PunishingCloth.shader) | 衣服的 NPR / PBR 混合与调试 |
| [PunishingClothSpecular.hlsl](../Assets/Arts/R2LuxiyaMd010031/Shaders/PunishingClothSpecular.hlsl) | 可替换的 GGX D 项风格化高光 |
| [PunishingBody.shader](../Assets/Arts/R2LuxiyaMd010031/Shaders/PunishingBody.shader) | 身体皮肤的三种漫反射方式和风格化高光 |
| [PunishingOutline.hlsl](../Assets/Arts/R2LuxiyaMd010031/Shaders/PunishingOutline.hlsl) | 两个 Shader 共用的描边法线解码与顶点外扩 |
| [PunishingClothShaderGUI.cs](../Assets/Editor/PunishingClothShaderGUI.cs) | Cloth / Body 共用材质面板，按模式显示参数 |
| [ToonOutlineRendererFeature.cs](../Assets/Rendering/ToonOutlineRendererFeature.cs) | 调度 `ToonOutline` Pass 的 Render Graph 绘制 |
| [SmoothOutlineNormalBakerWindow.cs](../Assets/Editor/SmoothOutlineNormalBakerWindow.cs) | 三种平滑法线编码的统一烘焙窗口 |
| [CharacterInspectionCamera.cs](../Assets/Rendering/CharacterInspectionCamera.cs) | 带阻尼的角色检视相机 |
| [BoundsSetOutlineWidth.cs](../Assets/Scripts/BoundsSetOutlineWidth.cs) | 根据 Renderer Bounds 的屏幕占比，向材质写入线宽 |

角色材质位于 [Materials](../Assets/Arts/R2LuxiyaMd010031/Materials)，贴图位于 [Textures](../Assets/Arts/R2LuxiyaMd010031/Textures)。当前自定义角色主体 Shader 主要是 Cloth 和 Body，尚未形成脸、头发、眼睛等部位各自的完整专用渲染方案。

## 3. 衣服 Shader

Shader 名称为 `CartoonShading/PunishingCloth`。

- 采样 BaseColor、AOMap、NormalMap 和 PBRMap；贴图支持独立 Tiling / Offset。
- 在顶点阶段准备 TBN，在片元阶段转换并归一化贴图法线。
- NPR 漫反射使用有软过渡的二分阴影，并通过 AOMap.g 的黑白点重映射限制亮部。
- PBR 支持金属度、粗糙度倍率与偏移；直接漫反射可切换标准 Lambert 或共用二分阴影。
- 直接高光可使用 URP 原版 `DirectBRDFSpecular`，或独立 HLSL 中的两层 GGX D 项风格化方法。
- PBR 间接漫反射来自球谐，间接镜面反射来自环境 / 反射探针；最终按 PBRMap.a 混合 NPR 与 PBR。
- 独立 NPR 高光的参数仍保留，但计算代码已注释，不参与最终输出。

当前通道约定：

| 贴图 | 实际用途 |
| --- | --- |
| BaseMap | RGB 为基础色，当前没有 Alpha Clip 或透明输出 |
| AOMap.R | 风格化 GGX D 项的形状遮罩 |
| AOMap.G | 固有阴影，先做黑白点重映射，再影响二分权重 |
| NormalMap | 切线空间法线 |
| PBRMap.R / G | 金属度 / 光滑度；G 转成感知粗糙度后再调节 |
| PBRMap.B | NPR 的乘色 AO，以及 PBR 间接光的 AO |
| PBRMap.A | NPR / PBR 最终混合权重 |

AOMap.G 与 PBRMap.B 是两条不同的控制路径。Cloth 的固有阴影倾向于把亮部推向设定的阴影颜色，而不是直接将该通道乘到基础色上。

## 4. 身体皮肤 Shader

Shader 名称为 `CartoonShading/PunishingBody`。使用 BaseMap、AOMap、NormalMap 和 `_BodySkinRampMap`，没有沿用衣服的 PBR 材质计算。

### 三种漫反射方式

`_SkinShadingMode` 的数值为 `0 / 1 / 2`，面板显示以下选项：

| 模式 | 当前片元计算 |
| --- | --- |
| 连续 Ramp | 用半兰伯特采样 Ramp，混合染色强度后直接乘 AO |
| 二分 Ramp + 阴影色 | 用 `lightBand` 采样 Ramp，再乘二分阴影颜色和 AO |
| 二分阴影 + 假 SSS | 不采样 Ramp，在二分过渡内使用交界色乘色插值，再乘 AO |

当前 Body 的 `NdotL` 变量实际存放半兰伯特：`rawNdotL * 0.5 + 0.5`。衣服中的同名变量保留原始余弦值，两个 Shader 的阈值数值不宜直接照搬。

固有阴影共用以下路径，三种模式都参与：

```hlsl
remappedAO = smoothstep(黑点, 白点, AOMap.g);
shadowAO = saturate(lerp(1, remappedAO, 固有阴影强度));
```

Body 的 AO 最终直接乘漫反射乘色，因此 AO 为 0 时可以把漫反射压黑；它与 Cloth 的固有阴影用法不同。

### 假 SSS 当前是乘色插值

当前源码保留了旧乘积遮罩的注释，但实际执行的是：

```hlsl
edgeCenter = 0.35;
mask = smoothstep(0, edgeCenter, lightBand)
     * (1 - smoothstep(edgeCenter, 1, lightBand));
toonTint = lerp(toonDiffuseTint,
                toonDiffuseTint * ShadowEdgeColor,
                saturate(mask * ShadowEdgeStrength));
```

这是一条位于明暗过渡内、峰值偏向暗侧的染色色带。它没有厚度、曲率或透射计算，属于美术近似。当前实现已不是早期的直接加法色带，源码中的部分“加色”注释尚未同步。

### 高光与抗锯齿

- 高光以 Blinn-Phong 的 `pow(NdotH, exponent)` 为输入，再做阈值和平滑半宽处理，因此最终是风格化亮斑，不是未经处理的标准 Blinn-Phong 输出。
- 高光乘主光颜色、距离衰减及 `saturate(rawNdotL)`，不乘固有阴影 AO；没有独立高光颜色参数。
- `_ShadowAAFactor` 缩放 `fwidth(NdotL)`，为二分过渡提供屏幕导数下限；代码还保留 `0.0001` 的零宽度保护。

### 需要同步的参数

**`_RampSoftness` 当前未参与片元计算。** Properties、CBUFFER 和 GUI 都保留了“Ramp 过渡半宽”，材质也保存了值，但当前二分 Ramp 又改回直接使用 `lightBand` 采样，没有读取 `_RampSoftness`。此前尝试过的“Ramp 半宽与阴影半宽分离”目前没有完整保留。

若继续这条方向，需要在二分 Ramp 分支恢复独立的 `rampSoftness` 和 Ramp 采样权重；本次只记录现状，不修复代码。

## 5. 深度、描边和烘焙工具

Cloth / Body 均包含 `UniversalForward`、`DepthOnly`、`DepthNormals` 和 `ToonOutline` 四个 Pass。材质常量集中在共用 `UnityPerMaterial` 中，深度 Pass 不再引入会重复声明 `_BaseMap_ST` 的 `LitInput.hlsl`。当前深度法线输出以几何法线为主。

描边 Feature 使用 Unity 6 Render Graph，在透明物体之前绘制不透明队列中带 `LightMode = ToonOutline` 的 Pass，支持 Game 和 Scene 相机。PC Renderer 中该 Feature 已启用，LayerMask 为全部层；Mobile Renderer 当前没有配置该 Feature。

材质面板保留五种外扩方式供对比：世界空间、原版屏幕比例、原版像素宽度、透视校正像素宽度、观察空间。观察空间当前实际只偏移 `positionVS.xy`，不是完整 XYZ 外扩，相关旧注释需以实际代码为准。

透视校正模式还支持：

- 固定像素宽度。
- 按相机深度限幅缩放。
- 接收 C# 根据 Bounds 屏幕占比写入的 `_OutlineWidth`。
- Shader 根据人物高度与深度估算屏幕占比；高度由 `_OutlineCharacterHeight` 控制。
- 通过 `_OutlineZOffset` 调节裁剪空间深度偏移。

平滑法线窗口入口为 `Tools > 描边 > 平滑法线烘焙窗口`，支持 RGB、八面体、半八面体三种编码；原三个独立烘焙工具仍保留。统一窗口克隆 Mesh 并写入顶点色，生成独立 `.asset`，不自动替换 Renderer Mesh 或修改材质。

使用时先烘焙，再手动把 Mesh 拖入 Renderer，最后令材质的 `_OutlineNormalEncoding` 与烘焙编码一致。克隆保留 Mesh 的其他数据，包括蒙皮相关数据；动画中的描边连续性仍需实际检查。当前已保存衣服的多种编码 Mesh，以及身体的半八面体 Mesh。

`BoundsSetOutlineWidth` 当前通过 Bounds 八个角的视口高度估算占比，并用 `render.material` 写入线宽。它需要正确指定相机，任一角落落在近裁剪面以内时会直接跳过本帧更新；目前没有自动覆盖所有子材质。

## 6. 调试、展示和当前材质状态

- 两个 Shader 共用材质 GUI，按皮肤模式和描边方式显示相关参数，支持原生材质编辑与撤销。
- `_DEBUG_TEXTURE` 开启后可直接查看调试贴图或顶点色的 RGB / R / G / B / A，绕过正常光照；关闭时不执行该调试采样路径。
- 检视相机已在角色场景中挂载并指定目标：右键旋转、中键上下左右平移、滚轮缩放，运动有阻尼，使用新 Input System。
- 角色场景保存了内置天空环境、环境光强度 `1`、环境反射强度 `0.5`。衣服会使用环境照明，Body 当前没有同等的间接光计算。
- [Character Volume](../Assets/Rendering/Character.asset) 的 Bloom 已启用，保存的阈值为 `0.9`、强度为 `2.23`。分析边缘范围或高光时，要区分 Shader 的直接输出与后处理扩散。
- PC Renderer 配置了 SSAO，但自定义 Forward 代码未显式采样 SSAO，不应仅凭 Feature 启用就认定它完整参与了当前主体着色。

Body 材质保存值是实验快照，不是原版标准参数，也不一定等于 Shader 默认值：

| 参数 | 当前保存值 / 含义 |
| --- | --- |
| `_SkinShadingMode` | `1`，二分 Ramp + 阴影色 |
| `_RampTintStrength` | `0.427` |
| `_RampSoftness` | `1`，但当前未接入计算 |
| `_ShadowThreshold` / `_ShadowSoftness` | `0.282` / `1`，明暗过渡较宽 |
| `_ShadowAAFactor` | `0.5` |
| `_ShadowAOStrength` | `0`，当前保存状态下忽略固有阴影 |
| `_SpecularIntensity` / `_SpecularExponent` | `0` / `1`，当前保存状态下关闭皮肤高光 |
| `_OutlineNormalEncoding` | `2`，半八面体 |

当前身体 Ramp 资源名为 `R2Luxiya01001SkinBody.png`，材质的 `_BodySkinRampMap` 指向它。不要根据早期记录继续寻找已更名的 `SkinBodyRamp.png`。该颜色纹理为 sRGB、Clamp；Body / Cloth 的 AOMap 和衣服 PBRMap 当前关闭 sRGB。

## 7. 史莱姆学习分支

史莱姆分成完整参考版本与手动复现版本，不能把两者功能混为一谈。

| 版本 | 已有内容 | 当前边界 |
| --- | --- | --- |
| [SlimeDemo](../Assets/SlimeDemo/README.md)，类型使用 `Origin` 前缀 | CPU 质点弹簧、子步积分、近似形状保持、地面与普通 Collider 碰撞、Metaball 密度场、Marching Cubes 表面、移动跳跃和相机跟随 | 属于可读性优先的参考原型，尚未在本次记录中重新验证运行和性能 |
| [SlimeDemoByMySelf](../Assets/SlimeDemoByMySelf/Scripts/Physics) | `SlimeParticle`、`SlimeSpring`、`SlimeSoftBody`；体积质点生成、弹簧力和阻尼、形状恢复、半隐式欧拉积分、水平地面碰撞及 Gizmos | 普通 Collider 碰撞、玩家控制、密度场和动态表面尚未接入该版本 |

当前史莱姆场景序列化状态为：`OriginSlimeSoftBody` 禁用，手动复现的 `Slime.SlimeSoftBody` 启用。因此直接运行当前场景时，不应默认完整参考版本正在执行，也不能默认 WASD 和最终动态表面属于当前启用版本。

手动复现版本的物理子步为：外力 → 弹簧力 → 可选形状保持 → 积分 → 地面碰撞。所谓体积保持目前是相对质心的形状恢复力，不是严格体积约束。

## 8. 后续优先事项

1. 同步 `_RampSoftness` 的源码与 GUI，先决定是否继续保留独立 Ramp 过渡；同时更新假 SSS、观察空间描边的过时注释。
2. 整理 Body 的高光参数：当前四个参数已接入，但材质强度为 0，需要分别对照连续高光与阈值亮斑。
3. 在固定相机、主光和后处理条件下，对照皮肤三种模式，分别校准 Ramp、阴影乘色和 AO，避免一次同时改变多个因素。
4. 继续验证描边接缝、不同距离的线宽，以及烘焙 Mesh 在动画中的表现。
5. 当前角色 Shader 使用无参 `GetMainLight()`，没有显式接入主光实时阴影采样，也没有专用 ShadowCaster Pass；额外灯光、Lightmap / APV 等仍非完整接入状态。
6. 若需要打包展示角色，将角色场景加入构建列表，并验证目标质量等级使用的 Renderer 包含描边 Feature。
7. 史莱姆手动复现分支继续按普通 Collider 碰撞、移动与跳跃、密度场、动态 Mesh 的顺序推进，保留与参考版本的对照。

本次核对了源码、包版本、场景配置和材质引用；未将过去的编译结果当作当前版本的运行验证。后续修改应继续保留按功能分块的中文注释，参数声明、计算用途与 GUI 显示保持同步。
