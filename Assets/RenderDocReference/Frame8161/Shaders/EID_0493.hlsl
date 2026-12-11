// Frame 8161, EID 493, fragment resource 24615. Generated from captured SPIR-V.
#define SPIRV_CROSS_CONSTANT_ID_4 0u


#ifndef RD_Viewport
float4 RD_Viewport;
#endif
#ifndef RD_Depth
float4 RD_Depth;
#endif
#ifndef RD_TargetSize
float4 RD_TargetSize;
#endif

float RDViewportDepth(float clipZ, float clipW)
{
    float depth = lerp(clipZ, (clipZ + clipW) * 0.5, RD_Depth.z);
    return RD_Depth.x * clipW + (RD_Depth.y - RD_Depth.x) * depth;
}

float4 RDCapturePosition(float4 clip)
{
#if defined(RD_FULL_VIEWPORT)
    float2 targetClip = clip.xy;
#else
    float2 viewportCenter = RD_Viewport.xy + RD_Viewport.zw * 0.5;
    float2 pixel = viewportCenter * clip.w + RD_Viewport.zw * clip.xy * 0.5;
    float2 targetClip = pixel * (2.0 / RD_TargetSize.xy) - clip.w;
#endif
#if UNITY_UV_STARTS_AT_TOP
    targetClip.y = -targetClip.y;
#endif
    float depth = RDViewportDepth(clip.z, clip.w);
#if UNITY_REVERSED_Z
    depth = clip.w - depth;
#else
    depth = lerp(UNITY_NEAR_CLIP_VALUE * clip.w, clip.w, depth / clip.w);
#endif
    return float4(targetClip, depth, clip.w);
}

float4 RDCaptureFragCoord(float4 position, float4 clip)
{
#if defined(RD_CAPTURE)
    float3 fragCoord = position.xyz;
#if UNITY_REVERSED_Z
    fragCoord.z = 1.0 - fragCoord.z;
#endif
#else
    float2 ndc = clip.xy / clip.w;
    float3 fragCoord = float3(
        RD_Viewport.xy + RD_Viewport.zw * (ndc * 0.5 + 0.5),
        RDViewportDepth(clip.z, clip.w) / clip.w);
#endif
    return float4(fragCoord, rcp(clip.w));
}

#ifndef SPIRV_CROSS_CONSTANT_ID_4
#define SPIRV_CROSS_CONSTANT_ID_4 0u
#endif
static const uint _2 = SPIRV_CROSS_CONSTANT_ID_4;

struct _24
{
    float _m0;
    float _m1;
    float _m2;
    float _m3;
};

static const float _129[4] = { -0.01171875f, 0.00390625f, 0.01171875f, -0.00390625f };

cbuffer RD_Buffer_S1_B1
{
    float4 RD_Buffer_S1_B1_Data_m0 : packoffset(c0);
    float4 RD_Buffer_S1_B1_Data_m1 : packoffset(c1);
    float RD_Buffer_S1_B1_Data_m2 : packoffset(c2);
    float3 RD_Buffer_S1_B1_Data_m3 : packoffset(c3);
    float RD_Buffer_S1_B1_Data_m4 : packoffset(c3.w);
    float4 RD_Buffer_S1_B1_Data_m5 : packoffset(c4);
    float RD_Buffer_S1_B1_Data_m6 : packoffset(c5);
};

cbuffer RD_Buffer_S0_B0
{
    float4 RD_Buffer_S0_B0_Data_m0 : packoffset(c0);
    uint RD_Buffer_S0_B0_Data_m1 : packoffset(c1);
    uint RD_Buffer_S0_B0_Data_m2 : packoffset(c1.y);
    int RD_Buffer_S0_B0_Data_m3 : packoffset(c1.z);
    int RD_Buffer_S0_B0_Data_m4 : packoffset(c1.w);
    int4 RD_Buffer_S0_B0_Data_m5 : packoffset(c2);
    uint4 RD_Buffer_S0_B0_Data_m6 : packoffset(c3);
    _24 RD_Buffer_S0_B0_Data_m7 : packoffset(c4);
};


static float4 gl_FragCoord;
static float _5;
static float4 _8;

struct SPIRV_Cross_Input
{
    float _5 : TEXCOORD0;

    float4 rdOriginalClip : TEXCOORD15;    float4 gl_FragCoord : SV_Position;
};

struct SPIRV_Cross_Output
{
    float4 _8 : SV_Target0;
};

static float3 _11;
static float4 _13;
static float _15;
static float4 _16;
static float3 _17;
static float _147;
static uint _151;
static float3 _157 = 255.0f.xxx;

void _30()
{
    _11.x = max(_5, 0.0f);
    _11.x = (_11.x * RD_Buffer_S1_B1_Data_m1.x) + RD_Buffer_S1_B1_Data_m1.y;
    _11.x = clamp(_11.x, 0.0f, 1.0f);
    _15 = (-_11.x) + 1.0f;
    _15 *= RD_Buffer_S1_B1_Data_m2;
    _11 = RD_Buffer_S1_B1_Data_m5.xyz * RD_Buffer_S1_B1_Data_m6.xxx;
    _17 = _11 * RD_Buffer_S1_B1_Data_m3;
    float3 _80 = -_17;
    _16 = float4(_80.x, _80.y, _80.z, _16.w);
    _16.w = -RD_Buffer_S1_B1_Data_m4;
    _16 += RD_Buffer_S1_B1_Data_m0;
    float3 _96 = _15.xxx * _16.xyz;
    _16 = float4(_96.x, _96.y, _96.z, _16.w);
    _13.w = (_15 * _16.w) + RD_Buffer_S1_B1_Data_m4;
    float3 _113 = (_11 * RD_Buffer_S1_B1_Data_m3) + _16.xyz;
    _13 = float4(_113.x, _113.y, _113.z, _13.w);
    _8 = _13;
}

void frag_main()
{
    float3 _154 = 0.0f.xxx;
    _30();
    if (_2 != 0u)
    {
        _147 = _129[((uint(gl_FragCoord.x) & 1u) << 1u) | (uint(gl_FragCoord.y) & 1u)];
        _151 = (_2 >> 0u) & 3u;
        switch (_151)
        {
            case 1u:
            {
                _154 = (_147 * 2.0f).xxx;
                _157 = 15.0f.xxx;
                break;
            }
            case 2u:
            {
                _154 = _147.xxx;
                _157 = 31.0f.xxx;
                break;
            }
            case 3u:
            {
                _154 = float3(_147, _147 * 0.5f, _147);
                _157 = float3(31.0f, 63.0f, 31.0f);
                break;
            }
        }
        float3 _184 = _8.xyz + _154;
        _8 = float4(_184.x, _184.y, _184.z, _8.w);
        float3 _193 = round(_8.xyz * _157) / _157;
        _8 = float4(_193.x, _193.y, _193.z, _8.w);
    }
}

SPIRV_Cross_Output RDFragment(SPIRV_Cross_Input stage_input)
{
    gl_FragCoord = RDCaptureFragCoord(stage_input.gl_FragCoord, stage_input.rdOriginalClip);
    _5 = stage_input._5;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output._8 = _8;
    return stage_output;
}

struct RDVertexInput
{
#if defined(RD_SCENE_OUTLINE)
    float4 rdOutlinePosition : TEXCOORD5;
    float4 rdOutlineDirection : TEXCOORD6;
#endif
    float3 positionOS : POSITION;
    float4 captureClip : TEXCOORD7;
    float4 source0 : TEXCOORD0;
};

struct RDVertexOutput
{
    float _5 : TEXCOORD0;
    float4 rdOriginalClip : TEXCOORD15;
    float4 positionCS : SV_Position;
};

RDVertexOutput RDVertex(RDVertexInput input)
{
    RDVertexOutput output;
    output._5 = input.source0.x;
    output.rdOriginalClip = input.captureClip;
#if defined(RD_CAPTURE)
    output.positionCS = RDCapturePosition(input.captureClip);
#elif defined(RD_SCENE_OUTLINE)
    output.positionCS = RDSceneOutlineClip(input.rdOutlinePosition.xyz, input.rdOutlineDirection);
#else
    output.positionCS = TransformObjectToHClip(input.positionOS);
#endif
    return output;
}
