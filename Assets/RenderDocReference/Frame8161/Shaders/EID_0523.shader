Shader "Slime/RenderDoc Frame 8161/EID 0523"
{
    Properties
    {
        [NoScaleOffset] _RD_Tex_S2_B0 ("Resource 24144", 2D) = "" {}
    }
    SubShader
    {
        Tags { "RenderPipeline"="UniversalPipeline" "Queue"="Geometry+61" "DisableBatching"="True" }
        Pass
        {
            Name "Scene"
            Tags { "LightMode"="UniversalForwardOnly" }
            Cull Off
            ZTest LEqual
            ZWrite Off
            ColorMask 0
            Stencil
            {
                Ref 7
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
            #define RD_FULL_VIEWPORT 1
            #define RD_Viewport float4(0, 0, 1920, 1080)
            #define RD_Depth float4(0, 1, 1, 0)
            #define RD_TargetSize float4(1920, 1080, 0, 0)
            #include "EID_0523.hlsl"
            ENDHLSL
        }
        Pass
        {
            Name "Capture"
            Tags { "LightMode"="RenderDocCapture" }
            Cull Off
            ZTest LEqual
            ZWrite Off
            ColorMask 0
            Stencil
            {
                Ref 7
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
            #include "EID_0523.hlsl"
            ENDHLSL
        }
    }
    FallBack Off
}
