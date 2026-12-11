Shader "Slime/RenderDoc Frame 8161/EID 0565"
{
    Properties
    {
    }
    SubShader
    {
        Tags { "RenderPipeline"="UniversalPipeline" "Queue"="Geometry+65" "DisableBatching"="True" }
        Pass
        {
            Name "Scene"
            Tags { "LightMode"="UniversalForwardOnly" }
            Cull Front
            ZTest LEqual
            ZWrite On
            ColorMask RGBA
            Stencil
            {
                Ref 6
                ReadMask 255
                WriteMask 255
                CompFront Always
                PassFront Keep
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
            #define RD_SCENE_OUTLINE 1
            #include "../RenderDocSceneOutline.hlsl"
            #define RD_FULL_VIEWPORT 1
            #define RD_Viewport float4(0, 0, 1920, 1080)
            #define RD_Depth float4(0, 1, 1, 0)
            #define RD_TargetSize float4(1920, 1080, 0, 0)
            #include "EID_0565.hlsl"
            ENDHLSL
        }
        Pass
        {
            Name "Capture"
            Tags { "LightMode"="RenderDocCapture" }
            Cull Front
            ZTest LEqual
            ZWrite On
            ColorMask RGBA
            Stencil
            {
                Ref 6
                ReadMask 255
                WriteMask 255
                CompFront Always
                PassFront Keep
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
            #include "EID_0565.hlsl"
            ENDHLSL
        }
    }
    FallBack Off
}
