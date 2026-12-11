#ifndef SLIME_RENDERDOC_SCENE_LIGHTING_INCLUDED
#define SLIME_RENDERDOC_SCENE_LIGHTING_INCLUDED

#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

static float3 rdScenePositionWS;
static float2 rdSceneScreenUV;
static Light rdSceneMainLight;

float3 RDSceneLightColor(Light light)
{
#if defined(_LIGHT_LAYERS)
    if (!IsMatchingLightLayer(light.layerMask, GetMeshRenderingLayer()))
        return 0.0;
#endif
    return light.color * light.distanceAttenuation;
}

void RDInitializeSceneLighting(float3 positionWS, float4 positionCS)
{
    rdScenePositionWS = positionWS;
    rdSceneScreenUV = GetNormalizedScreenSpaceUV(positionCS);
    rdSceneMainLight = GetMainLight(TransformWorldToShadowCoord(positionWS), positionWS, 1.0.xxxx);
}

float3 RDSceneCameraPosition()
{
    float3 camera = GetCameraPositionWS();
    if (!IsPerspectiveProjection())
        camera = rdScenePositionWS + GetWorldSpaceViewDir(rdScenePositionWS) * distance(camera, rdScenePositionWS);
    return TransformWorldToObject(camera);
}

float3 RDSceneMainDirection()
{
    return SafeNormalize(TransformWorldToObjectDir(rdSceneMainLight.direction, false));
}

float3 RDSceneMainColor()
{
    return RDSceneLightColor(rdSceneMainLight);
}

float RDSceneMainShadow()
{
    return rdSceneMainLight.shadowAttenuation;
}

float3 RDSceneReflection(float3 directionOS, float perceptualRoughness)
{
    float3 directionWS = TransformObjectToWorldDir(directionOS);
    return GlossyEnvironmentReflection(directionWS, rdScenePositionWS, saturate(perceptualRoughness), 1, rdSceneScreenUV);
}

float3 RDSceneDiffuse(float3 normalOS, float3 diffuseColor, float occlusion)
{
    float3 normalWS = TransformObjectToWorldNormal(normalOS);
    float3 light = SampleSH(normalWS) * occlusion;
#if defined(_ADDITIONAL_LIGHTS)
    InputData inputData = (InputData)0;
    inputData.positionWS = rdScenePositionWS;
    inputData.normalizedScreenSpaceUV = rdSceneScreenUV;
    uint count = GetAdditionalLightsCount();
#if USE_CLUSTER_LIGHT_LOOP
    [loop] for (uint lightIndex = 0; lightIndex < min(URP_FP_DIRECTIONAL_LIGHTS_COUNT, MAX_VISIBLE_LIGHTS); ++lightIndex)
    {
        CLUSTER_LIGHT_LOOP_SUBTRACTIVE_LIGHT_CHECK
        Light additional = GetAdditionalLight(lightIndex, rdScenePositionWS, 1.0.xxxx);
        light += LightingLambert(RDSceneLightColor(additional) * additional.shadowAttenuation, additional.direction, normalWS);
    }
#endif
    LIGHT_LOOP_BEGIN(count)
        Light additional = GetAdditionalLight(lightIndex, rdScenePositionWS, 1.0.xxxx);
        light += LightingLambert(RDSceneLightColor(additional) * additional.shadowAttenuation, additional.direction, normalWS);
    LIGHT_LOOP_END
#endif
    return diffuseColor * light;
}

#endif
