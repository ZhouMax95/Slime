Shader "CartoonShading/PunishingEye"
{
    Properties
    {
        // ==================== 纹理输入 ====================
        // 各贴图分别保留独立的缩放与偏移，通道用途在片元函数中处理。
        [MainTexture] _BaseMap("基础色贴图 (Base Color)", 2D) = "white" {}
        _AOMap("高光遮罩 (AO Map.R)", 2D) = "white" {}

        // ==================== 眼部二分阴影 ====================
        _ShadowColor("暗部颜色", Color) = (0.5, 0.5, 0.65, 1)
        // 当前输入为半兰伯特值，分界越大，暗部覆盖范围越大。
        _ShadowThreshold("明暗分界阈值", Range(-1, 1)) = 0
        // 阈值两侧的过渡半宽，越接近 0，二分边界越硬。
        _ShadowSoftness("明暗过渡半宽", Range(0, 1)) = 0.05
        // 缩放 fwidth(NdotL) 提供的抗锯齿宽度，默认沿用原来的 0.5 倍。
        _ShadowAAFactor("阴影边缘抗锯齿倍率", Range(0, 2)) = 0.5

        // 在明暗交界处叠加色带，强度为 0 时关闭。
        _ShadowEdgeColor("阴影交界颜色", Color) = (0.3, 0, 0, 1)
        _ShadowEdgeStrength("阴影交界强度", Range(0, 2)) = 0

        // ==================== Blinn-Phong 高光 ====================
        // 标准 Blinn-Phong：半角向量与法线夹角的指数次幂，高光颜色固定为白色。
        // 强度：0 关闭高光，1 为标准亮度，可继续叠加以便观察。
        _SpecularIntensity("Blinn-Phong 高光强度", Range(0, 4)) = 1
        // 标准指数为 32；数值越大高光越集中，越小越铺开。
        _SpecularExponent("Blinn-Phong 高光范围（指数）", Range(1, 256)) = 32
        // 半角高光值超过该阈值才可见，阈值越高亮斑越小。
        _SpecularThreshold("高光阈值", Range(0, 1)) = 0.02
        // 阈值两侧的过渡半宽：越小边缘越硬，越大高光越软。
        _SpecularSoftness("高光软硬（过渡半宽）", Range(0, 0.5)) = 0.08

        // ==================== 描边渲染 ====================
        // 0：世界空间；1：屏幕空间；2：观察空间。保留已有材质的 0/1 含义。
        // ShaderGUI 将此参数与屏幕算法参数合成五种对比选项。
        [Enum(vertWSOutline, 0, vertCSOutline, 1, vertVSOutline, 2)] _OutlineMode("描边外扩模式", Float) = 1
        _OutlineColor("描边颜色", Color) = (0, 0, 0, 1)
        // 与烘焙窗口一致：0 RGB，1 八面体，2 半八面体；默认保留当前的半八面体解码。
        [Enum(RGB, 0, Oct, 1, HemiOct, 2)] _OutlineNormalEncoding("描边法线编码", Float) = 2
        // 保留原先的裁剪空间 z 偏移，只在透视校正描边模式中使用。
        _OutlineZOffset("描边 Z 偏移（裁剪空间）", Float) = 0.0008
        // 三种原版和观察空间版沿用原有宽度参数，保留各自公式中的系数。
        _OutlineWidth("原版描边宽度", Range(0, 6)) = 0.01
        _OutlineWidthPixels("透视校正宽度（像素）", Range(0, 10)) = 2
        // 仅供透视校正模式使用。关闭保持固定像素宽度，开启后选择变化方式。
        [ToggleUI] _OutlineDepthScaling("根据深度缩放宽度", Float) = 0
        [Enum(CameraDepth, 0, BoundsScreenRatio, 1, HeightRatio, 2)] _OutlineWidthScalingMode("线宽变化方式", Float) = 0
        // 仅用于人物高度占比估算；按世界空间高度填写，默认沿用原来的 1.6。
        _OutlineCharacterHeight("人物高度（世界单位）", Float) = 1.6
        // BoundsSetOutlineWidth 沿用原脚本，直接向上方 _OutlineWidth 写入像素线宽。
        // 保留旧值：0 原版像素，1 透视校正；新增 2 原版屏幕比例。
        [Enum(OriginalPixels, 0, PerspectiveCorrect, 1, OriginalRatio, 2)] _OutlineProjectionMode("屏幕描边计算方式", Float) = 1

        // ==================== 贴图 / 顶点色通道调试 ====================
        // 沿用原有关键字开关；关闭时整个调试分支不参与正常渲染。
        [Toggle(_DEBUG_TEXTURE)] _DebugTextureEnabled("启用通道调试", Float) = 0
        // Texture 查看下方贴图，VertexColor 查看从模型 COLOR 属性传入的顶点色。
        [Enum(Texture, 0, VertexColor, 1)] _DebugSource("调试来源 (Texture 贴图 / VertexColor 顶点色)", Float) = 0
        _DebugMap("调试贴图", 2D) = "white" {}
        // RGB 显示采样颜色；单通道复制到 RGB 显示灰度，输出始终不透明。
        [Enum(RGB, 0, R, 1, G, 2, B, 3, A, 4)] _PreviewChannel("调试显示通道", Float) = 0
    }

    SubShader
    {
        Tags { "RenderType" = "Opaque" "RenderPipeline" = "UniversalPipeline" }

        // 所有 Pass 共用同一份材质常量，保持 UnityPerMaterial 布局一致。
        HLSLINCLUDE
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            // ==================== 材质常量 ====================
            // 材质参数集中在同一个常量缓冲区，以兼容 SRP Batcher。
            CBUFFER_START(UnityPerMaterial)
                // 各贴图的缩放与偏移。
                float4 _BaseMap_ST;
                float4 _AOMap_ST;
                float4 _DebugMap_ST;
                // 眼部二分阴影和交界色带。
                half4 _ShadowColor;
                half4 _ShadowEdgeColor;
                float _ShadowThreshold;
                float _ShadowSoftness;
                float _ShadowAAFactor;
                float _ShadowEdgeStrength;
                // 标准 Blinn-Phong 高光的整体强度、指数范围与边缘软硬。
                float _SpecularIntensity;
                float _SpecularExponent;
                float _SpecularThreshold;
                float _SpecularSoftness;
                // 调试来源和显示通道。
                float _DebugSource;
                float _PreviewChannel;
                // 描边 Pass 使用的材质参数。
                half4 _OutlineColor;
                float _OutlineNormalEncoding;
                float _OutlineZOffset;
                float _OutlineWidth;
                float _OutlineMode;
                float _OutlineWidthPixels;
                float _OutlineProjectionMode;
                float _OutlineDepthScaling;
                float _OutlineWidthScalingMode;
                float _OutlineCharacterHeight;
            CBUFFER_END
        ENDHLSL

        Pass
        {
            Tags { "LightMode" = "UniversalForward" }
            
            stencil
            {
                Ref 1
                Comp Always
                Pass Replace
            }

            HLSLPROGRAM

            #pragma vertex vert
            #pragma fragment frag
            // 将调试采样限制在开启关键字的片元变体中。
            #pragma shader_feature_local_fragment _DEBUG_TEXTURE

            // ==================== 管线依赖 ====================
            // Core 已在共用 HLSLINCLUDE 中引入；Lighting 提供 URP 的光照计算。
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

            // ==================== 顶点输入与插值数据 ====================
            struct Attributes
            {
                float4 positionOS : POSITION;
                float3 normalOS : NORMAL;
                float2 uv : TEXCOORD0;
                float4 vertexColor : COLOR;
            };

            struct Varyings
            {
                float4 positionHCS : SV_POSITION;
                float2 uv : TEXCOORD0;
                float4 vertexColor : TEXCOORD1;
                float3 normalWS : TEXCOORD2;
                float3 positionWS : TEXCOORD3;
            };

            // ==================== 纹理与采样器 ====================
            TEXTURE2D(_BaseMap);
            SAMPLER(sampler_BaseMap);
            TEXTURE2D(_AOMap);
            SAMPLER(sampler_AOMap);
            TEXTURE2D(_DebugMap);
            SAMPLER(sampler_DebugMap);

            // ==================== 顶点阶段 ====================
            Varyings vert(Attributes IN)
            {
                Varyings OUT;
                // 转换顶点位置，传递原始 UV 与顶点色，供片元阶段采样和扩展。
                VertexPositionInputs positionInputs = GetVertexPositionInputs(IN.positionOS.xyz);
                OUT.positionHCS = positionInputs.positionCS;
                OUT.positionWS = positionInputs.positionWS;
                OUT.uv = IN.uv;
                OUT.vertexColor = IN.vertexColor;
                OUT.normalWS = TransformObjectToWorldNormal(IN.normalOS);
                return OUT;
            }

            // ==================== 片元阶段 ====================
            half4 frag(Varyings IN) : SV_Target
            {
                // ---------- 调试输出：查看贴图或模型顶点色 ----------
                // 提前返回，直接显示所选通道。
                #if defined(_DEBUG_TEXTURE)
                    // 顶点色已由顶点阶段传入并在三角形内部插值，可直接读取。
                    half4 debugValue = IN.vertexColor;
                    if (_DebugSource < 0.5)
                        debugValue = SAMPLE_TEXTURE2D(_DebugMap, sampler_DebugMap, TRANSFORM_TEX(half2(IN.uv.x,IN.uv.y), _DebugMap));

                    // 两种来源共用同一组通道选项；Alpha 也以不透明灰度显示。
                    if (_PreviewChannel == 1) return half4(debugValue.rrr, 1);
                    if (_PreviewChannel == 2) return half4(debugValue.ggg, 1);
                    if (_PreviewChannel == 3) return half4(debugValue.bbb, 1);
                    if (_PreviewChannel == 4) return half4(debugValue.aaa, 1);
                    return half4(debugValue.rgb, 1);
                #endif

                half3 baseColor = SAMPLE_TEXTURE2D(_BaseMap, sampler_BaseMap, TRANSFORM_TEX(IN.uv, _BaseMap)).rgb;
                half specularMask = SAMPLE_TEXTURE2D(_AOMap, sampler_AOMap, TRANSFORM_TEX(IN.uv, _AOMap)).g;

                float3 normalWS = normalize(IN.normalWS);

                // 二分阴影和明暗交界色带。
                Light mainLight = GetMainLight();
                float rawNdotL = dot(normalWS, mainLight.direction);
                float NdotL = rawNdotL * 0.5 + 0.5;
                float aaWidth = fwidth(NdotL) * _ShadowAAFactor;
                float softness = max(0.0001, max(_ShadowSoftness, aaWidth));
                float lightBand = smoothstep(_ShadowThreshold - softness, _ShadowThreshold + softness, NdotL);
                half3 toonDiffuseTint = lerp(_ShadowColor.rgb, half3(1, 1, 1), lightBand);
                float edgeCenter = 0.35;
                float shadowEdgeMask = smoothstep(0.0, edgeCenter, lightBand)
                    * (1.0 - smoothstep(edgeCenter, 1.0, lightBand));
                half3 toonTint = lerp(toonDiffuseTint, toonDiffuseTint * _ShadowEdgeColor.rgb,
                    saturate(shadowEdgeMask * _ShadowEdgeStrength));

                half3 toonDiffuse = baseColor * toonTint;
                toonDiffuse *= mainLight.color.rgb * mainLight.distanceAttenuation;

                // Blinn-Phong 高光，使用 AO Map 的 R 通道作为遮罩。
                float3 viewDirectionWS = GetWorldSpaceNormalizeViewDir(IN.positionWS);
                float3 halfDirectionWS = SafeNormalize(mainLight.direction + viewDirectionWS);
                float NdotH = saturate(dot(normalWS, halfDirectionWS));
                // 指数控制高光范围，钳制到 1 以免 pow 出现退化的常数值。
                float specularTerm = pow(NdotH, max(_SpecularExponent, 1.0));
                // 用阈值 + 半宽把连续高光整理成可软可硬的亮斑，半宽为 0 时仍是硬边。
                float specularSoftness = max(_SpecularSoftness, 0.0001);
                float specularBand = smoothstep(_SpecularThreshold - specularSoftness,
                    _SpecularThreshold + specularSoftness, specularTerm);
                // 背光面没有高光，余弦项平滑过渡到暗部；光照颜色与衰减沿用主光。
                half3 specular = _SpecularIntensity * specularBand
                    * mainLight.color.rgb * mainLight.distanceAttenuation
                    * saturate(rawNdotL);
                
                specular *= (float)specularMask;
                half3 finalColor = toonDiffuse + specular;
                return half4(toonDiffuse + specular, 1);
            }
            ENDHLSL
        }

        // 当前主 Pass 是不透明材质，因此深度 Pass 不生成透明裁剪变体。
        // 直接复用共用常量，不能再引入会重复声明 UnityPerMaterial 的 LitInput。
        Pass
        {
            Name "DepthOnly"
            Tags
            {
                "LightMode" = "DepthOnly"
            }

            // -------------------------------------
            // Render State Commands
            ZWrite On
            ColorMask R
            Cull Back

            HLSLPROGRAM
            #pragma target 2.0

            // -------------------------------------
            // Shader Stages
            #pragma vertex DepthOnlyVertex
            #pragma fragment DepthOnlyFragment

            // -------------------------------------
            // Unity defined keywords
            #pragma multi_compile _ LOD_FADE_CROSSFADE

            //--------------------------------------
            // GPU Instancing
            #pragma multi_compile_instancing
            #include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"

            // -------------------------------------
            // Includes
            #include "Packages/com.unity.render-pipelines.universal/Shaders/DepthOnlyPass.hlsl"
            ENDHLSL
        }

        // 向相机法线纹理输出几何法线，供 SSAO 等功能使用。
        Pass
        {
            Name "DepthNormals"
            Tags
            {
                "LightMode" = "DepthNormals"
            }

            // -------------------------------------
            // Render State Commands
            ZWrite On
            Cull Back

            HLSLPROGRAM
            #pragma target 2.0

            // -------------------------------------
            // Shader Stages
            #pragma vertex DepthNormalsVertex
            #pragma fragment DepthNormalsFragment

            // -------------------------------------
            // Unity defined keywords
            #pragma multi_compile _ LOD_FADE_CROSSFADE
            #pragma multi_compile_fragment _ _GBUFFER_NORMALS_OCT

            // -------------------------------------
            // Universal Pipeline keywords
            #include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/RenderingLayers.hlsl"

            //--------------------------------------
            // GPU Instancing
            #pragma multi_compile_instancing
            #include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"

            // -------------------------------------
            // Includes
            #include "Packages/com.unity.render-pipelines.universal/Shaders/DepthNormalsPass.hlsl"
            ENDHLSL
        }

        Pass
        {
            Name "ToonOutline"
            Tags { "LightMode" = "ToonOutline" }

            ZWrite Off
            ZTest LEqual
            Cull Front

            HLSLPROGRAM
            #pragma vertex vertOutline
            #pragma fragment frag

            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include "PunishingOutline.hlsl"
            ENDHLSL
        }
    }
    CustomEditor "PunishingClothShaderGUI"
}
