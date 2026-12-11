// Frame 8161, EID 565, fragment resource 24610. Generated from captured SPIR-V.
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

struct _29
{
    float _m0;
    float _m1;
    float _m2;
    float _m3;
};

static const float _144[4] = { -0.01171875f, 0.00390625f, 0.01171875f, -0.00390625f };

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
    _29 RD_Buffer_S0_B0_Data_m7 : packoffset(c4);
};


static float4 gl_FragCoord;
static float _5;
static float4 _8;
static float4 _10;

struct SPIRV_Cross_Input
{
    float4 _8 : TEXCOORD0;
    float _5 : TEXCOORD1;

    float4 rdOriginalClip : TEXCOORD15;    float4 gl_FragCoord : SV_Position;
};

struct SPIRV_Cross_Output
{
    float4 _10 : SV_Target0;
};

static float3 _13;
static bool _16;
static float4 _18;
static float _20;
static float4 _21;
static float3 _22;
static float _161;
static uint _165;
static float3 _171 = 255.0f.xxx;

void _35()
{
    _13.x = _8.z + (-0.100000001490116119384765625f);
    _16 = _13.x < 0.0f;
    if (_16)
    {
        discard;
    }
    _13.x = max(_5, 0.0f);
    _13.x = (_13.x * RD_Buffer_S1_B1_Data_m1.x) + RD_Buffer_S1_B1_Data_m1.y;
    _13.x = clamp(_13.x, 0.0f, 1.0f);
    _20 = (-_13.x) + 1.0f;
    _20 *= RD_Buffer_S1_B1_Data_m2;
    _13 = RD_Buffer_S1_B1_Data_m5.xyz * RD_Buffer_S1_B1_Data_m6.xxx;
    _22 = _13 * RD_Buffer_S1_B1_Data_m3;
    float3 _96 = -_22;
    _21 = float4(_96.x, _96.y, _96.z, _21.w);
    _21.w = -RD_Buffer_S1_B1_Data_m4;
    _21 += RD_Buffer_S1_B1_Data_m0;
    float3 _112 = _20.xxx * _21.xyz;
    _21 = float4(_112.x, _112.y, _112.z, _21.w);
    _18.w = (_20 * _21.w) + RD_Buffer_S1_B1_Data_m4;
    float3 _129 = (_13 * RD_Buffer_S1_B1_Data_m3) + _21.xyz;
    _18 = float4(_129.x, _129.y, _129.z, _18.w);
    _10 = _18;
}

void frag_main()
{
    float3 _168 = 0.0f.xxx;
    _35();
    if (_2 != 0u)
    {
        _161 = _144[((uint(gl_FragCoord.x) & 1u) << 1u) | (uint(gl_FragCoord.y) & 1u)];
        _165 = (_2 >> 0u) & 3u;
        switch (_165)
        {
            case 1u:
            {
                _168 = (_161 * 2.0f).xxx;
                _171 = 15.0f.xxx;
                break;
            }
            case 2u:
            {
                _168 = _161.xxx;
                _171 = 31.0f.xxx;
                break;
            }
            case 3u:
            {
                _168 = float3(_161, _161 * 0.5f, _161);
                _171 = float3(31.0f, 63.0f, 31.0f);
                break;
            }
        }
        float3 _198 = _10.xyz + _168;
        _10 = float4(_198.x, _198.y, _198.z, _10.w);
        float3 _207 = round(_10.xyz * _171) / _171;
        _10 = float4(_207.x, _207.y, _207.z, _10.w);
    }
}

SPIRV_Cross_Output RDFragment(SPIRV_Cross_Input stage_input)
{
    gl_FragCoord = RDCaptureFragCoord(stage_input.gl_FragCoord, stage_input.rdOriginalClip);
    _5 = stage_input._5;
    _8 = stage_input._8;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output._10 = _10;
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
    float4 source1 : TEXCOORD1;
};

struct RDVertexOutput
{
    float4 _8 : TEXCOORD0;
    float _5 : TEXCOORD1;
    float4 rdOriginalClip : TEXCOORD15;
    float4 positionCS : SV_Position;
};

RDVertexOutput RDVertex(RDVertexInput input)
{
    RDVertexOutput output;
    output._8 = input.source0.xyzw;
    output._5 = input.source1.x;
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
