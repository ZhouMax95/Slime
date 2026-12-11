Shader "Slime/RenderDoc Frame 8161/EID 0461"
{
    Properties
    {
        [NoScaleOffset] _RD_Tex_S2_B0 ("Resource 74805", 2D) = "" {}
        [NoScaleOffset] _RD_Tex_S2_B1 ("Resource 74856", 2D) = "" {}
        [NoScaleOffset] _RD_Tex_S2_B2 ("Resource 74881", 2D) = "" {}
        [NoScaleOffset] _RD_Tex_S2_B3 ("Resource 74821", 2D) = "" {}
        [NoScaleOffset] _RD_Tex_S2_B4 ("Resource 74900", 2D) = "" {}
        [NoScaleOffset] _RD_Tex_S2_B5 ("Resource 24838", 2D) = "" {}
        [NoScaleOffset] _RD_Tex_S2_B6 ("Resource 4051", 2D) = "" {}
        [NoScaleOffset] _RD_Tex_S2_B7 ("Resource 4051", 2D) = "" {}
        [NoScaleOffset] _RD_Tex_S2_B8 ("Resource 74905", Cube) = "" {}
    }
    SubShader
    {
        Tags { "RenderPipeline"="UniversalPipeline" "Queue"="Geometry+52" "DisableBatching"="True" }
        Pass
        {
            Name "Scene"
            Tags { "LightMode"="UniversalForwardOnly" }
            Cull Off
            ZTest LEqual
            ZWrite On
            ColorMask RGBA
            Stencil
            {
                Ref 6
                ReadMask 255
                WriteMask 255
                CompFront Always
                PassFront Replace
                FailFront Keep
                ZFailFront Keep
                CompBack Always
                PassBack Replace
                FailBack Keep
                ZFailBack Keep
            }
            HLSLPROGRAM
            #pragma target 5.0
            #pragma vertex RDVertex
            #pragma fragment RDFragment
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #pragma multi_compile_fragment _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN
            #pragma multi_compile_fragment _ _ADDITIONAL_LIGHTS
            #pragma multi_compile_fragment _ _ADDITIONAL_LIGHT_SHADOWS
            #pragma multi_compile_fragment _ _CLUSTER_LIGHT_LOOP
            #pragma multi_compile_fragment _ _SHADOWS_SOFT _SHADOWS_SOFT_LOW _SHADOWS_SOFT_MEDIUM _SHADOWS_SOFT_HIGH
            #pragma multi_compile_fragment _ _LIGHT_COOKIES
            #pragma multi_compile_fragment _ _LIGHT_LAYERS
            #pragma multi_compile_fragment _ _REFLECTION_PROBE_BLENDING
            #pragma multi_compile_fragment _ _REFLECTION_PROBE_BOX_PROJECTION
            #pragma multi_compile_fragment _ _REFLECTION_PROBE_ATLAS
            #define RD_SCENE_LIGHTING 1
            #include "../RenderDocSceneLighting.hlsl"
            #define RD_FULL_VIEWPORT 1
            #define RD_Viewport float4(0, 0, 1920, 1080)
            #define RD_Depth float4(0, 1, 1, 0)
            #define RD_TargetSize float4(1920, 1080, 0, 0)
            #include "EID_0461.hlsl"
            ENDHLSL
        }
        Pass
        {
            Name "Capture"
            Tags { "LightMode"="RenderDocCapture" }
            Cull Off
            ZTest LEqual
            ZWrite On
            ColorMask RGBA
            Stencil
            {
                Ref 6
                ReadMask 255
                WriteMask 255
                CompFront Always
                PassFront Replace
                FailFront Keep
                ZFailFront Keep
                CompBack Always
                PassBack Replace
                FailBack Keep
                ZFailBack Keep
            }
            HLSLPROGRAM
            #pragma target 5.0
            #pragma vertex RDVertex
            #pragma fragment RDFragment
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #define RD_CAPTURE 1
            #define RD_FULL_VIEWPORT 1
            #define RD_Viewport float4(0, 0, 1920, 1080)
            #define RD_Depth float4(0, 1, 1, 0)
            #define RD_TargetSize float4(1920, 1080, 0, 0)
            #include "EID_0461.hlsl"
            ENDHLSL
        }
        Pass
        {
            Name "ShadowCaster"
            Tags { "LightMode"="ShadowCaster" }
            Cull Off
            ZTest LEqual
            ZWrite On
            ColorMask 0
            HLSLPROGRAM
            #pragma target 4.5
            #pragma vertex RDShadowVertex
            #pragma fragment RDShadowFragment
            #pragma multi_compile_vertex _ _CASTING_PUNCTUAL_LIGHT_SHADOW
            #include "../RenderDocSceneShadowCaster.hlsl"
            ENDHLSL
        }
    }
    FallBack Off
}
