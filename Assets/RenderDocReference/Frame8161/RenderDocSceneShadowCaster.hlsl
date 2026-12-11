#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Shadows.hlsl"

float3 _LightDirection;
float3 _LightPosition;

struct RDShadowInput
{
    float3 positionOS : POSITION;
#if defined(RD_SHADOW_NORMAL_TEXCOORD)
    float3 normalOS : RD_SHADOW_NORMAL_TEXCOORD;
#else
    float4 basisX : TEXCOORD1;
    float4 basisY : TEXCOORD2;
    float4 basisZ : TEXCOORD3;
#endif
};

float4 RDShadowVertex(RDShadowInput input) : SV_POSITION
{
#if defined(RD_SHADOW_NORMAL_TEXCOORD)
    float3 normalOS = input.normalOS;
#else
    float3 normalOS = float3(input.basisX.z, input.basisY.z, input.basisZ.z);
#endif
    float3 positionWS = TransformObjectToWorld(input.positionOS);
    float3 normalWS = TransformObjectToWorldNormal(normalOS);
#if defined(_CASTING_PUNCTUAL_LIGHT_SHADOW)
    float3 lightDirection = SafeNormalize(_LightPosition - positionWS);
#else
    float3 lightDirection = _LightDirection;
#endif
    float4 positionCS = TransformWorldToHClip(ApplyShadowBias(positionWS, normalWS, lightDirection));
    return ApplyShadowClamping(positionCS);
}

half4 RDShadowFragment() : SV_TARGET
{
    return 0;
}
