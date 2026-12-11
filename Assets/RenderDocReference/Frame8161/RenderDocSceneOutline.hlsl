#ifndef SLIME_RENDERDOC_SCENE_OUTLINE_INCLUDED
#define SLIME_RENDERDOC_SCENE_OUTLINE_INCLUDED

float4 RDSceneOutlineClip(float3 basePositionOS, float4 directionAndWeight)
{
    const float objectScale = 0.015;
    const float radialBias = 0.0015;
    const float widthScale = 0.018;

    float3 positionVS = TransformWorldToView(TransformObjectToWorld(basePositionOS));
    float3 directionWS = TransformObjectToWorldDir(directionAndWeight.xyz, false);
    float3 directionVS = mul((float3x3)GetWorldToViewMatrix(), directionWS);
    float2 screenDirection = normalize(float3(directionVS.xy, 0.001)).xy;

    float4x4 projection = GetViewToHClipMatrix();
    float projectionY = abs(projection._m11);
    float distanceScale = sqrt(max(0.0, -positionVS.z / projectionY / objectScale));
    float thickness = distanceScale * objectScale * widthScale * directionAndWeight.w;
    positionVS += SafeNormalize(positionVS) * radialBias;
    positionVS.xy += screenDirection * thickness;
    return mul(projection, float4(positionVS, 1.0));
}

#endif
