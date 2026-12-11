// Frame 8161, EID 505, fragment resource 24895. Generated from captured SPIR-V.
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

struct _117
{
    float _m0;
    float _m1;
    float _m2;
    float _m3;
};

static const float _2584[4] = { -0.01171875f, 0.00390625f, 0.01171875f, -0.00390625f };

cbuffer RD_Buffer_S1_B1
{
    float3 RD_Buffer_S1_B1_Data_m0 : packoffset(c0);
    float4 RD_Buffer_S1_B1_Data_m1[4] : packoffset(c1);
    float RD_Buffer_S1_B1_Data_m2 : packoffset(c5);
    float3 RD_Buffer_S1_B1_Data_m3 : packoffset(c6);
    float RD_Buffer_S1_B1_Data_m4 : packoffset(c6.w);
    float3 RD_Buffer_S1_B1_Data_m5 : packoffset(c7);
    float3 RD_Buffer_S1_B1_Data_m6 : packoffset(c8);
    float3 RD_Buffer_S1_B1_Data_m7 : packoffset(c9);
    float3 RD_Buffer_S1_B1_Data_m8 : packoffset(c10);
    float RD_Buffer_S1_B1_Data_m9 : packoffset(c10.w);
    float3 RD_Buffer_S1_B1_Data_m10 : packoffset(c11);
    float3 RD_Buffer_S1_B1_Data_m11 : packoffset(c12);
    float3 RD_Buffer_S1_B1_Data_m12 : packoffset(c13);
    float3 RD_Buffer_S1_B1_Data_m13 : packoffset(c14);
    float RD_Buffer_S1_B1_Data_m14 : packoffset(c14.w);
    float3 RD_Buffer_S1_B1_Data_m15 : packoffset(c15);
    float3 RD_Buffer_S1_B1_Data_m16 : packoffset(c16);
    float3 RD_Buffer_S1_B1_Data_m17 : packoffset(c17);
    float RD_Buffer_S1_B1_Data_m18 : packoffset(c17.w);
    float3 RD_Buffer_S1_B1_Data_m19 : packoffset(c18);
    float RD_Buffer_S1_B1_Data_m20 : packoffset(c18.w);
    float RD_Buffer_S1_B1_Data_m21 : packoffset(c19);
    float RD_Buffer_S1_B1_Data_m22 : packoffset(c19.y);
    float4 RD_Buffer_S1_B1_Data_m23 : packoffset(c20);
    float RD_Buffer_S1_B1_Data_m24 : packoffset(c21);
    float4 RD_Buffer_S1_B1_Data_m25[3] : packoffset(c22);
    float4 RD_Buffer_S1_B1_Data_m26[3] : packoffset(c25);
    float4 RD_Buffer_S1_B1_Data_m27[3] : packoffset(c28);
    float4 RD_Buffer_S1_B1_Data_m28[3] : packoffset(c31);
    float4 RD_Buffer_S1_B1_Data_m29[3] : packoffset(c34);
    float4 RD_Buffer_S1_B1_Data_m30[3] : packoffset(c37);
    float4 RD_Buffer_S1_B1_Data_m31[3] : packoffset(c40);
    float4 RD_Buffer_S1_B1_Data_m32[3] : packoffset(c43);
    float RD_Buffer_S1_B1_Data_m33 : packoffset(c46);
    float RD_Buffer_S1_B1_Data_m34 : packoffset(c46.y);
    float RD_Buffer_S1_B1_Data_m35 : packoffset(c46.z);
    float3 RD_Buffer_S1_B1_Data_m36 : packoffset(c47);
    float4 RD_Buffer_S1_B1_Data_m37 : packoffset(c48);
    float RD_Buffer_S1_B1_Data_m38 : packoffset(c49);
    float4 RD_Buffer_S1_B1_Data_m39 : packoffset(c50);
    float RD_Buffer_S1_B1_Data_m40 : packoffset(c51);
    float RD_Buffer_S1_B1_Data_m41 : packoffset(c51.y);
    float4 RD_Buffer_S1_B1_Data_m42[4] : packoffset(c52);
    float RD_Buffer_S1_B1_Data_m43 : packoffset(c56);
    float RD_Buffer_S1_B1_Data_m44 : packoffset(c56.y);
    float RD_Buffer_S1_B1_Data_m45 : packoffset(c56.z);
    float RD_Buffer_S1_B1_Data_m46 : packoffset(c56.w);
    float RD_Buffer_S1_B1_Data_m47 : packoffset(c57);
    float RD_Buffer_S1_B1_Data_m48 : packoffset(c57.y);
    float RD_Buffer_S1_B1_Data_m49 : packoffset(c57.z);
    float RD_Buffer_S1_B1_Data_m50 : packoffset(c57.w);
    float RD_Buffer_S1_B1_Data_m51 : packoffset(c58);
    float RD_Buffer_S1_B1_Data_m52 : packoffset(c58.y);
    float RD_Buffer_S1_B1_Data_m53 : packoffset(c58.z);
    float4 RD_Buffer_S1_B1_Data_m54 : packoffset(c59);
    float RD_Buffer_S1_B1_Data_m55 : packoffset(c60);
    float RD_Buffer_S1_B1_Data_m56 : packoffset(c60.y);
    float RD_Buffer_S1_B1_Data_m57 : packoffset(c60.z);
    float3 RD_Buffer_S1_B1_Data_m58 : packoffset(c61);
    float4 RD_Buffer_S1_B1_Data_m59 : packoffset(c62);
    float4 RD_Buffer_S1_B1_Data_m60 : packoffset(c63);
    float4 RD_Buffer_S1_B1_Data_m61 : packoffset(c64);
    float RD_Buffer_S1_B1_Data_m62 : packoffset(c65);
    float RD_Buffer_S1_B1_Data_m63 : packoffset(c65.y);
    float RD_Buffer_S1_B1_Data_m64 : packoffset(c65.z);
    float3 RD_Buffer_S1_B1_Data_m65 : packoffset(c66);
    float3 RD_Buffer_S1_B1_Data_m66 : packoffset(c67);
    float3 RD_Buffer_S1_B1_Data_m67 : packoffset(c68);
    float RD_Buffer_S1_B1_Data_m68 : packoffset(c68.w);
    float RD_Buffer_S1_B1_Data_m69 : packoffset(c69);
    float RD_Buffer_S1_B1_Data_m70 : packoffset(c69.y);
    float RD_Buffer_S1_B1_Data_m71 : packoffset(c69.z);
    float3 RD_Buffer_S1_B1_Data_m72 : packoffset(c70);
    float RD_Buffer_S1_B1_Data_m73 : packoffset(c70.w);
    float RD_Buffer_S1_B1_Data_m74 : packoffset(c71);
    float RD_Buffer_S1_B1_Data_m75 : packoffset(c71.y);
    float RD_Buffer_S1_B1_Data_m76 : packoffset(c71.z);
    float3 RD_Buffer_S1_B1_Data_m77 : packoffset(c72);
    float RD_Buffer_S1_B1_Data_m78 : packoffset(c72.w);
    float RD_Buffer_S1_B1_Data_m79 : packoffset(c73);
    float RD_Buffer_S1_B1_Data_m80 : packoffset(c73.y);
    float3 RD_Buffer_S1_B1_Data_m81 : packoffset(c74);
    float RD_Buffer_S1_B1_Data_m82 : packoffset(c74.w);
    float RD_Buffer_S1_B1_Data_m83 : packoffset(c75);
    float RD_Buffer_S1_B1_Data_m84 : packoffset(c75.y);
    float4 RD_Buffer_S1_B1_Data_m85 : packoffset(c76);
    float RD_Buffer_S1_B1_Data_m86 : packoffset(c77);
    float RD_Buffer_S1_B1_Data_m87 : packoffset(c77.y);
    float RD_Buffer_S1_B1_Data_m88 : packoffset(c77.z);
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
    _117 RD_Buffer_S0_B0_Data_m7 : packoffset(c4);
};

Texture2D<float4> _RD_Tex_S2_B0;
SamplerState sampler_RD_Tex_S2_B0;
Texture2D<float4> _RD_Tex_S2_B1;
SamplerState sampler_RD_Tex_S2_B1;
Texture2D<float4> _RD_Tex_S2_B2;
SamplerState sampler_RD_Tex_S2_B2;
Texture2D<float4> _RD_Tex_S2_B3;
SamplerState sampler_RD_Tex_S2_B3;
Texture2D<float4> _RD_Tex_S2_B4;
SamplerState sampler_RD_Tex_S2_B4;
Texture2D<float4> _RD_Tex_S2_B5;
SamplerComparisonState sampler_RD_Tex_S2_B5;

static float4 gl_FragCoord;
static bool gl_FrontFacing;
static float4 _18;
static float3 _21;
static float _23;
static float4 _24;
static float4 _25;
static float4 _26;
static float4 _28;

struct SPIRV_Cross_Input
{
#if defined(RD_SCENE_LIGHTING)
    float3 rdPositionWS : TEXCOORD14;
#endif
    float4 _18 : TEXCOORD0;
    float4 _24 : TEXCOORD1;
    float4 _25 : TEXCOORD2;
    float4 _26 : TEXCOORD3;
    float3 _21 : TEXCOORD4;
    float _23 : TEXCOORD5;

    float4 rdOriginalClip : TEXCOORD15;    float4 gl_FragCoord : SV_Position;
    bool gl_FrontFacing : SV_IsFrontFace;
};

struct SPIRV_Cross_Output
{
    float4 _28 : SV_Target0;
};
#if defined(RD_SCENE_LIGHTING)
#define RD_Buffer_S1_B1_Data_m0 (RDSceneCameraPosition())
#define RD_Buffer_S1_B1_Data_m15 (RDSceneMainColor())
#define RD_Buffer_S1_B1_Data_m16 (RDSceneMainDirection())
#define RD_Buffer_S1_B1_Data_m58 (RDSceneMainDirection())
#endif
static float3 _30;
static float4 _32;
static float3 _33;
static float4 _34;
static float3 _35;
static float _37;
static bool2 _41;
static float3 _42;
static float4 _43;
static float3 _44;
static float4 _45;
static float2 _48;
static float4 _49;
static float3 _50;
static float _51;
static float4 _52;
static bool4 _55;
static float3 _56;
static float3 _57;
static float3 _58;
static bool2 _59;
static float3 _60;
static float3 _61;
static float3 _62;
static float3 _63;
static float3 _64;
static float3 _65;
static float3 _66;
static float3 _67;
static float3 _68;
static int _71;
static bool3 _74;
static float2 _75;
static float _76;
static bool2 _77;
static float _78;
static float _79;
static float3 _80;
static float _81;
static float3 _82;
static float3 _83;
static float _84;
static int _85;
static bool _87;
static float _88;
static float _89;
static bool2 _90;
static float _91;
static float _92;
static float _93;
static int _94;
static bool _95;
static float _96;
static bool _97;
static float _98;
static bool _99;
static float _100;
static float _101;
static float _102;
static float _103;
static float _104;
static float _105;
static float _106;
static float _107;
static float _2601;
static uint _2605;
static float3 _2609 = 255.0f.xxx;

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

int _123(int _124)
{
    return (-_124) - 1;
}

void _132()
{
    int _1870 = 0;
    _30.x = dot(_21, _21);
    _30.x = rsqrt(_30.x);
    _30 = _30.xxx * _21;
    _33 = (RD_Buffer_S1_B1_Data_m2.xxx * (-RD_Buffer_S1_B1_Data_m0)) + RD_Buffer_S1_B1_Data_m0;
    _35 = _33 + (-_24.xyz);
    _93 = dot(_35, _35);
    _93 = rsqrt(_93);
    _42 = _93.xxx * _35;
    _97 = 0.5f < RD_Buffer_S1_B1_Data_m41;
    if (_97)
    {
        _44 = RD_Buffer_S1_B1_Data_m15 * RD_Buffer_S1_B1_Data_m39.xyz;
        float3 _202 = ((-RD_Buffer_S1_B1_Data_m15) * RD_Buffer_S1_B1_Data_m39.xyz) + RD_Buffer_S1_B1_Data_m15;
        _45 = float4(_202.x, _202.y, _202.z, _45.w);
        _44 = (_24.xxx * _45.xyz) + _44;
    }
    else
    {
        _44 = RD_Buffer_S1_B1_Data_m15;
    }
    _48 = (_18.xy * RD_Buffer_S1_B1_Data_m59.xy) + RD_Buffer_S1_B1_Data_m59.zw;
    _45 = _RD_Tex_S2_B0.Sample(sampler_RD_Tex_S2_B0, _48);
    _100 = (-_45.w) + 1.0f;
    _100 = (RD_Buffer_S1_B1_Data_m53 * _100) + _45.w;
    _49 = RD_Buffer_S1_B1_Data_m54 * RD_Buffer_S1_B1_Data_m55.xxxx;
    _50 = _45.xyz * _49.xyz;
#if defined(RD_SCENE_LIGHTING)
    float3 rdSceneDiffuseColor = _50;
    float rdSceneOcclusion = 1.0;
#endif

    _100 *= _49.w;
    _96 = dot(_30, RD_Buffer_S1_B1_Data_m16);
#if defined(RD_SCENE_LIGHTING)
    float3 rdSceneNormal = _30;
#endif

    _98 = dot(_30, _42);
    _101 = _98;
    _101 = clamp(_101, 0.0f, 1.0f);
    _35 = (_35 * _93.xxx) + RD_Buffer_S1_B1_Data_m16;
    _93 = dot(_35, _35);
    _93 = rsqrt(_93);
    _35 = _93.xxx * _35;
    _93 = dot(_30, _35);
    _93 = clamp(_93, 0.0f, 1.0f);
    float4 _301 = float4(RD_Buffer_S1_B1_Data_m43, RD_Buffer_S1_B1_Data_m44, RD_Buffer_S1_B1_Data_m43, RD_Buffer_S1_B1_Data_m43);
    _41 = bool4(_301.x < float4(0.5f, 0.5f, 0.0f, 0.0f).x, _301.y < float4(0.5f, 0.5f, 0.0f, 0.0f).y, _301.z < float4(0.5f, 0.5f, 0.0f, 0.0f).z, _301.w < float4(0.5f, 0.5f, 0.0f, 0.0f).w).xy;
    _41.x = _41.y || _41.x;
    if (_41.x)
    {
        _51 = 1.0f;
    }
    if (!_41.x)
    {
        _35.x = RD_Buffer_S1_B1_Data_m1[0u].z * 0.00999999977648258209228515625f;
        _35.y = RD_Buffer_S1_B1_Data_m1[1u].z * 0.00999999977648258209228515625f;
        _35.z = RD_Buffer_S1_B1_Data_m1[2u].z * 0.00999999977648258209228515625f;
        _35 += _24.xyz;
        _42 = _35.yyy * RD_Buffer_S1_B1_Data_m42[1u].xyz;
        _42 = (RD_Buffer_S1_B1_Data_m42[0u].xyz * _35.xxx) + _42;
        _42 = (RD_Buffer_S1_B1_Data_m42[2u].xyz * _35.zzz) + _42;
        _42 += RD_Buffer_S1_B1_Data_m42[3u].xyz;
        bool2 _370 = bool4(_42.xyxx.x < 0.0f.xxxx.x, _42.xyxx.y < 0.0f.xxxx.y, _42.xyxx.z < 0.0f.xxxx.z, _42.xyxx.w < 0.0f.xxxx.w).xy;
        _55 = bool4(_370.x, _370.y, _55.z, _55.w);
        _90 = bool4(1.0f.xxxx.x < _42.xyxy.x, 1.0f.xxxx.y < _42.xyxy.y, 1.0f.xxxx.z < _42.xyxy.z, 1.0f.xxxx.w < _42.xyxy.w).xy;
        _99 = _90.x || _55.x;
        _99 = _55.y || _99;
        _99 = _90.y || _99;
        if (_99)
        {
            _80.x = 1.0f;
        }
        if (!_99)
        {
            _88 = max(_42.z, 9.9999997473787516355514526367188e-06f);
            uint _407_dummy_parameter;
            _52.x = float2(int2(spvTextureSize(_RD_Tex_S2_B4, uint(0), _407_dummy_parameter))).x;
            uint _413_dummy_parameter;
            _52.y = float2(int2(spvTextureSize(_RD_Tex_S2_B4, uint(0), _413_dummy_parameter))).y;
            float2 _421 = 3.0f.xx / _52.xy;
            _52 = float4(_421.x, _421.y, _52.z, _52.w);
            float2 _428 = _35.yz + _35.xy;
            _35 = float3(_428.x, _428.y, _35.z);
            _35.x = dot(_35.xy, float2(12.98980045318603515625f, 78.233001708984375f));
            _35.x = sin(_35.x);
            _35.x *= 43758.546875f;
            _35.x = frac(_35.x);
            _35.x *= 6.283185482025146484375f;
            _56.x = cos(_35.x);
            _35.x = sin(_35.x);
            _58.x = -_35.x;
            _58.y = _56.x;
            _56.x = dot(_58.yx, float2(-0.94201624393463134765625f, -0.39906215667724609375f));
            _58.z = _35.x;
            _56.y = dot(_58.zy, float2(-0.94201624393463134765625f, -0.39906215667724609375f));
            float2 _492 = (_56.xy * _52.xy) + _42.xy;
            _35 = float3(_492.x, _492.y, _35.z);
            float3 _502 = float3(_35.xy, _88);
            _37 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _502.xy, _502.z);
            _56.x = dot(_58.yx, float2(0.94558608531951904296875f, -0.768907248973846435546875f));
            _56.y = dot(_58.zy, float2(0.94558608531951904296875f, -0.768907248973846435546875f));
            _75 = (_56.xy * _52.xy) + _42.xy;
            float3 _531 = float3(_75, _88);
            _76 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _531.xy, _531.z);
            _35.x = _76 + _37;
            _56.x = dot(_58.yx, float2(-0.094184100627899169921875f, -0.929388701915740966796875f));
            _56.y = dot(_58.zy, float2(-0.094184100627899169921875f, -0.929388701915740966796875f));
            _75 = (_56.xy * _52.xy) + _42.xy;
            float3 _564 = float3(_75, _88);
            _76 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _564.xy, _564.z);
            _35.x = _76 + _35.x;
            _56.x = dot(_58.yx, float2(0.34495937824249267578125f, 0.29387760162353515625f));
            _56.y = dot(_58.zy, float2(0.34495937824249267578125f, 0.29387760162353515625f));
            _75 = (_56.xy * _52.xy) + _42.xy;
            float3 _598 = float3(_75, _88);
            _76 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _598.xy, _598.z);
            _35.x = _76 + _35.x;
            _56.x = dot(_58.yx, float2(-0.91588580608367919921875f, 0.4577143192291259765625f));
            _56.y = dot(_58.zy, float2(-0.91588580608367919921875f, 0.4577143192291259765625f));
            _75 = (_56.xy * _52.xy) + _42.xy;
            float3 _632 = float3(_75, _88);
            _76 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _632.xy, _632.z);
            _35.x = _76 + _35.x;
            _56.x = dot(_58.yx, float2(-0.8154423236846923828125f, -0.87912464141845703125f));
            _56.y = dot(_58.zy, float2(-0.8154423236846923828125f, -0.87912464141845703125f));
            _75 = (_56.xy * _52.xy) + _42.xy;
            float3 _666 = float3(_75, _88);
            _76 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _666.xy, _666.z);
            _35.x = _76 + _35.x;
            _56.x = dot(_58.yx, float2(-0.38277542591094970703125f, 0.2767684459686279296875f));
            _56.y = dot(_58.zy, float2(-0.38277542591094970703125f, 0.2767684459686279296875f));
            _75 = (_56.xy * _52.xy) + _42.xy;
            float3 _700 = float3(_75, _88);
            _76 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _700.xy, _700.z);
            _35.x = _76 + _35.x;
            _56.x = dot(_58.yx, float2(0.9748439788818359375f, 0.7564837932586669921875f));
            _56.y = dot(_58.zy, float2(0.9748439788818359375f, 0.7564837932586669921875f));
            _75 = (_56.xy * _52.xy) + _42.xy;
            float3 _734 = float3(_75, _88);
            _76 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _734.xy, _734.z);
            _35.x = _76 + _35.x;
            _56.x = dot(_58.yx, float2(0.4432332515716552734375f, -0.9751155376434326171875f));
            _56.y = dot(_58.zy, float2(0.4432332515716552734375f, -0.9751155376434326171875f));
            _75 = (_56.xy * _52.xy) + _42.xy;
            float3 _768 = float3(_75, _88);
            _76 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _768.xy, _768.z);
            _35.x = _76 + _35.x;
            _56.x = dot(_58.yx, float2(0.5374298095703125f, -0.473734200000762939453125f));
            _56.y = dot(_58.zy, float2(0.5374298095703125f, -0.473734200000762939453125f));
            _75 = (_56.xy * _52.xy) + _42.xy;
            float3 _802 = float3(_75, _88);
            _76 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _802.xy, _802.z);
            _35.x = _76 + _35.x;
            _56.x = dot(_58.yx, float2(-0.2649691104888916015625f, -0.418930232524871826171875f));
            _56.y = dot(_58.zy, float2(-0.2649691104888916015625f, -0.418930232524871826171875f));
            _75 = (_56.xy * _52.xy) + _42.xy;
            float3 _836 = float3(_75, _88);
            _76 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _836.xy, _836.z);
            _35.x = _76 + _35.x;
            _56.x = dot(_58.yx, float2(0.79197514057159423828125f, 0.19090187549591064453125f));
            _56.y = dot(_58.zy, float2(0.79197514057159423828125f, 0.19090187549591064453125f));
            _75 = (_56.xy * _52.xy) + _42.xy;
            float3 _870 = float3(_75, _88);
            _76 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _870.xy, _870.z);
            _35.x = _76 + _35.x;
            _56.x = dot(_58.yx, float2(-0.24188840389251708984375f, 0.997065067291259765625f));
            _56.y = dot(_58.zy, float2(-0.24188840389251708984375f, 0.997065067291259765625f));
            _75 = (_56.xy * _52.xy) + _42.xy;
            float3 _904 = float3(_75, _88);
            _76 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _904.xy, _904.z);
            _35.x = _76 + _35.x;
            _56.x = dot(_58.yx, float2(-0.8140995502471923828125f, 0.91437590122222900390625f));
            _56.y = dot(_58.zy, float2(-0.8140995502471923828125f, 0.91437590122222900390625f));
            _75 = (_56.xy * _52.xy) + _42.xy;
            float3 _938 = float3(_75, _88);
            _76 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _938.xy, _938.z);
            _35.x = _76 + _35.x;
            _56.x = dot(_58.yx, float2(0.1998412609100341796875f, 0.786413669586181640625f));
            _56.y = dot(_58.zy, float2(0.1998412609100341796875f, 0.786413669586181640625f));
            _75 = (_56.xy * _52.xy) + _42.xy;
            float3 _972 = float3(_75, _88);
            _76 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _972.xy, _972.z);
            _35.x = _76 + _35.x;
            _56.x = dot(_58.yx, float2(0.14383161067962646484375f, -0.141007900238037109375f));
            _56.y = dot(_58.zy, float2(0.14383161067962646484375f, -0.141007900238037109375f));
            _75 = (_56.xy * _52.xy) + _42.xy;
            float3 _1006 = float3(_75, _88);
            _76 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _1006.xy, _1006.z);
            _35.x = _76 + _35.x;
            _80.x = _35.x * 0.0625f;
        }
        _89 = (-_80.x) + 1.0f;
        _51 = (RD_Buffer_S1_B1_Data_m40 * _89) + _80.x;
    }
    _96 *= _51;
    _35.x = (_96 * 0.5f) + 0.5f;
    float2 _1050 = (_18.xy * RD_Buffer_S1_B1_Data_m60.xy) + RD_Buffer_S1_B1_Data_m60.zw;
    _42 = float3(_1050.x, _1050.y, _42.z);
    _43 = _RD_Tex_S2_B1.Sample(sampler_RD_Tex_S2_B1, _42.xy);
    _51 = (-_43.y) + _45.w;
    _51 = (RD_Buffer_S1_B1_Data_m53 * _51) + _43.y;
    float4 _1083 = float4(RD_Buffer_S1_B1_Data_m49, RD_Buffer_S1_B1_Data_m50, RD_Buffer_S1_B1_Data_m47, RD_Buffer_S1_B1_Data_m49);
    bool3 _1085 = bool4(float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).x < _1083.x, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).y < _1083.y, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).z < _1083.z, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).w < _1083.w).xyz;
    _55 = bool4(_1085.x, _1085.y, _1085.z, _55.w);
    if (_55.x)
    {
        _35.y = 0.5f;
        _57 = _RD_Tex_S2_B2.Sample(sampler_RD_Tex_S2_B2, _35.xy).xyz;
        _80 = _50 * _57;
        _60 = RD_Buffer_S1_B1_Data_m75.xxx * RD_Buffer_S1_B1_Data_m77;
        _80 = (_80 * _60) + (-_50);
        _80 = (float3(RD_Buffer_S1_B1_Data_m76, RD_Buffer_S1_B1_Data_m76, RD_Buffer_S1_B1_Data_m76) * _80) + _50;
    }
    else
    {
        _80 = _50;
    }
    _60 = _80 * RD_Buffer_S1_B1_Data_m67;
    _61 = _80 * RD_Buffer_S1_B1_Data_m65;
    _62 = _80 * RD_Buffer_S1_B1_Data_m66;
    _102 = _55.y ? RD_Buffer_S1_B1_Data_m14 : RD_Buffer_S1_B1_Data_m9;
    bool3 _1155 = _55.y.xxx;
    _63 = float3(_1155.x ? RD_Buffer_S1_B1_Data_m10.x : RD_Buffer_S1_B1_Data_m5.x, _1155.y ? RD_Buffer_S1_B1_Data_m10.y : RD_Buffer_S1_B1_Data_m5.y, _1155.z ? RD_Buffer_S1_B1_Data_m10.z : RD_Buffer_S1_B1_Data_m5.z);
    _60 *= _63;
    bool3 _1168 = _55.y.xxx;
    _63 = float3(_1168.x ? RD_Buffer_S1_B1_Data_m11.x : RD_Buffer_S1_B1_Data_m6.x, _1168.y ? RD_Buffer_S1_B1_Data_m11.y : RD_Buffer_S1_B1_Data_m6.y, _1168.z ? RD_Buffer_S1_B1_Data_m11.z : RD_Buffer_S1_B1_Data_m6.z);
    _64 = _61 * _63;
    bool3 _1181 = _55.y.xxx;
    _65 = float3(_1181.x ? RD_Buffer_S1_B1_Data_m12.x : RD_Buffer_S1_B1_Data_m7.x, _1181.y ? RD_Buffer_S1_B1_Data_m12.y : RD_Buffer_S1_B1_Data_m7.y, _1181.z ? RD_Buffer_S1_B1_Data_m12.z : RD_Buffer_S1_B1_Data_m7.z);
    _103 = (-_51) + 1.5f;
    _103 = floor(_103);
    _103 = (-_103) + 1.0f;
    _104 = _51 * 0.5f;
    float2 _1209 = (_51.xx * float2(1.2000000476837158203125f, 1.25f)) + float2(-0.100000001490116119384765625f, -0.119999997317790985107421875f);
    _66 = float3(_1209.x, _1209.y, _66.z);
    _105 = (-_66.y) + _66.x;
    _103 = (_103 * _105) + _66.y;
    _103 = _35.x + _103;
    _103 = (_103 * 0.5f) + 1.0f;
    _103 += (-RD_Buffer_S1_B1_Data_m63);
    float4 _1248 = float4(RD_Buffer_S1_B1_Data_m51, RD_Buffer_S1_B1_Data_m52, RD_Buffer_S1_B1_Data_m51, RD_Buffer_S1_B1_Data_m51);
    _77 = bool4(float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).x < _1248.x, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).y < _1248.y, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).z < _1248.z, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).w < _1248.w).xy;
    _105 = _103 + (-1.0f);
    _105 = max(_105, -RD_Buffer_S1_B1_Data_m74);
    _105 = min(_105, RD_Buffer_S1_B1_Data_m74);
    _105 += RD_Buffer_S1_B1_Data_m74;
    _106 = RD_Buffer_S1_B1_Data_m74 + RD_Buffer_S1_B1_Data_m74;
    _105 /= _106;
    _105 = (-_105) + 1.0f;
    _103 = floor(_103);
    _103 = (-_103) + 1.0f;
    _103 = _77.x ? _105 : _103;
    _56 = _26.xyz / _26.www;
    _56 = (_56 * 0.5f.xxx) + 0.5f.xxx;
    bool2 _1302 = bool4(_56.xxxy.x >= float4(0.100000001490116119384765625f, 0.0f, 0.0f, 0.100000001490116119384765625f).x, _56.xxxy.y >= float4(0.100000001490116119384765625f, 0.0f, 0.0f, 0.100000001490116119384765625f).y, _56.xxxy.z >= float4(0.100000001490116119384765625f, 0.0f, 0.0f, 0.100000001490116119384765625f).z, _56.xxxy.w >= float4(0.100000001490116119384765625f, 0.0f, 0.0f, 0.100000001490116119384765625f).w).xw;
    _55 = bool4(_1302.x, _55.y, _55.z, _1302.y);
    _52.x = float(_55.x);
    _52.w = float(_55.w);
    _59 = bool4(float4(0.89999997615814208984375f, 0.89999997615814208984375f, 0.0f, 0.0f).x >= _56.xyxx.x, float4(0.89999997615814208984375f, 0.89999997615814208984375f, 0.0f, 0.0f).y >= _56.xyxx.y, float4(0.89999997615814208984375f, 0.89999997615814208984375f, 0.0f, 0.0f).z >= _56.xyxx.z, float4(0.89999997615814208984375f, 0.89999997615814208984375f, 0.0f, 0.0f).w >= _56.xyxx.w).xy;
    _58.x = float(_59.x);
    _58.y = float(_59.y);
    _96 = _52.x * _58.x;
    _96 = _52.w * _96;
    _75.x = dot(_30, RD_Buffer_S1_B1_Data_m36);
    _75.x = ((-_75.x) * _75.x) + 1.0f;
    _75.x = sqrt(_75.x);
    _75.x = (RD_Buffer_S1_B1_Data_m35 * _75.x) + RD_Buffer_S1_B1_Data_m34;
    _75.x = (-_75.x) + _56.z;
    _75.x = min(_75.x, 0.99800002574920654296875f);
    _45 = _RD_Tex_S2_B3.Sample(sampler_RD_Tex_S2_B3, _56.xy);
    _78 = dot(_45, float4(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f, 6.0308629201699659461155533790588e-08f));
    _77.x = _78 >= _75.x;
    _96 = ((-_96) * _58.y) + 1.0f;
#if defined(RD_SCENE_LIGHTING)
    _96 = RDSceneMainShadow();
#else
    _96 = _77.x ? 1.0f : _96;
#endif
    _103 += (-1.0f);
    _103 = (_96 * _103) + 1.0f;
    _105 = _102 * _103;
    _106 = _105;
    _106 = clamp(_106, 0.0f, 1.0f);
    _106 = (_106 * (-RD_Buffer_S1_B1_Data_m4)) + RD_Buffer_S1_B1_Data_m4;
    _61 = (_61 * _63) + (-_60);
    _61 = (_105.xxx * _61) + _60;
    _63.x = _35.x + _51;
    _63.x = (_63.x * 0.5f) + 1.0f;
    _63.x += (-RD_Buffer_S1_B1_Data_m64);
    _63.x = floor(_63.x);
    _63.x = (-_63.x) + 1.0f;
    _63.x = _102 * _63.x;
    _62 = (_62 * _65) + (-_64);
    _62 = (_63.xxx * _62) + _64;
    _63.x = _51 + 0.89999997615814208984375f;
    _63.x = floor(_63.x);
    _63.x = (-_63.x) + 1.0f;
    _83.x = _102 * _63.x;
    _62 = (-_61) + _62;
    _61 = (_83.xxx * _62) + _61;
    _93 = max(_93, 9.9999997473787516355514526367188e-05f);
    _62.x = (_93 * (-2.0f)) + 1.0f;
    _62.x = (RD_Buffer_S1_B1_Data_m46 * _62.x) + _93;
    _62.x = log2(_62.x);
    _62.x *= RD_Buffer_S1_B1_Data_m70;
    _62.x = exp2(_62.x);
    _62.x = _43.x + _62.x;
    _81 = RD_Buffer_S1_B1_Data_m73 + 1.0f;
    _62.x = (-_81) + _62.x;
    _62.x /= RD_Buffer_S1_B1_Data_m73;
    _62.x = clamp(_62.x, 0.0f, 1.0f);
    _95 = 0.100000001490116119384765625f < RD_Buffer_S1_B1_Data_m45;
    _81 = log2(_101);
    _81 *= RD_Buffer_S1_B1_Data_m68;
    _81 = exp2(_81);
    _91 = 1.0f / RD_Buffer_S1_B1_Data_m69;
    _81 = _91 * _81;
    _81 = clamp(_81, 0.0f, 1.0f);
    _91 = (_81 * (-2.0f)) + 3.0f;
    _81 *= _81;
    _81 *= _91;
    _81 = min(_81, 1.0f);
    _81 *= _62.x;
    _62.x = _95 ? _81 : _62.x;
    _81 = _43.z * RD_Buffer_S1_B1_Data_m71;
    _80 *= _81.xxx;
    _80 *= RD_Buffer_S1_B1_Data_m72;
    _102 = (_103 * _102) + _83.x;
    _95 = _102 >= 9.9999997473787516355514526367188e-05f;
    _102 = float(_95);
    _103 = (_62.x * RD_Buffer_S1_B1_Data_m56) + (-_62.x);
    _102 = (_102 * _103) + _62.x;
    _102 = _77.y ? _102 : _62.x;
    _80 *= _102.xxx;
    _61 = (_80 * RD_Buffer_S1_B1_Data_m3) + _61;
    if (_55.z)
    {
        _93 = dot(_30, RD_Buffer_S1_B1_Data_m58);
        _93 = clamp(_93, 0.0f, 1.0f);
        _102 = (-_101) + 1.0f;
        _102 += (-RD_Buffer_S1_B1_Data_m79);
        _103 = RD_Buffer_S1_B1_Data_m78 + (-RD_Buffer_S1_B1_Data_m79);
        _103 = 1.0f / _103;
        _102 *= _103;
        _102 = clamp(_102, 0.0f, 1.0f);
        _103 = _102 * _102;
        _102 = (_102 * (-2.0f)) + 3.0f;
        _102 *= _103;
        _103 = _98 + RD_Buffer_S1_B1_Data_m82;
        _97 = _103 >= 0.0f;
        _35.x = _102 * RD_Buffer_S1_B1_Data_m80;
        _35 = _35.xxx * RD_Buffer_S1_B1_Data_m81;
        bool3 _1726 = _97.xxx;
        _62 = float3(_1726.x ? _35.x : 0.0f.xxx.x, _1726.y ? _35.y : 0.0f.xxx.y, _1726.z ? _35.z : 0.0f.xxx.z);
        bool3 _1732 = _55.y.xxx;
        _83 = float3(_1732.x ? RD_Buffer_S1_B1_Data_m13.x : RD_Buffer_S1_B1_Data_m8.x, _1732.y ? RD_Buffer_S1_B1_Data_m13.y : RD_Buffer_S1_B1_Data_m8.y, _1732.z ? RD_Buffer_S1_B1_Data_m13.z : RD_Buffer_S1_B1_Data_m8.z);
        _62 *= _83;
        _62 *= _25.www;
        _33 = (-_33) + _24.xyz;
        _33.x = dot(_33, _33);
        _67.x = (-RD_Buffer_S1_B1_Data_m83) + RD_Buffer_S1_B1_Data_m84;
        _33.x += (-RD_Buffer_S1_B1_Data_m83);
        _67.x = 1.0f / _67.x;
        _33.x = _67.x * _33.x;
        _33.x = clamp(_33.x, 0.0f, 1.0f);
        _67.x = (_33.x * (-2.0f)) + 3.0f;
        _33.x *= _33.x;
        _33.x *= _67.x;
        _33.x = (RD_Buffer_S1_B1_Data_m57 * (-_33.x)) + 1.0f;
        _67.x = (-_33.x) + 1.0f;
        _33.x = (RD_Buffer_S1_B1_Data_m48 * _67.x) + _33.x;
        _93 *= _33.x;
        _33 = (_93.xxx * _62) + _61;
        bool3 _1843 = ((gl_FrontFacing ? 4294967295u : 0u) != 0u).xxx;
        _61 = float3(_1843.x ? _33.x : _61.x, _1843.y ? _33.y : _61.y, _1843.z ? _33.z : _61.z);
    }
    _62 = _44 * _61;
    _80 = (_80 * RD_Buffer_S1_B1_Data_m3) + _60;
#if defined(RD_SCENE_LIGHTING)
    _93 = 0.0;
#else
    _93 = min(RD_Buffer_S1_B1_Data_m33, 3.0f);
#endif
    _94 = int(_93);
    _101 = (-_101) + 1.0f;
    _101 = log2(_101);
    _60.x = 0.0f;
    _60.y = 0.0f;
    _60.z = 0.0f;
    for (; _1870 < _94; _1870++)
    {
        _74.x = 0.100000001490116119384765625f < RD_Buffer_S1_B1_Data_m27[_1870].w;
        if (_74.x)
        {
            _74 = bool4(0.0f.xxxx.x == RD_Buffer_S1_B1_Data_m25[_1870].xyzz.x, 0.0f.xxxx.y == RD_Buffer_S1_B1_Data_m25[_1870].xyzz.y, 0.0f.xxxx.z == RD_Buffer_S1_B1_Data_m25[_1870].xyzz.z, 0.0f.xxxx.w == RD_Buffer_S1_B1_Data_m25[_1870].xyzz.w).xyz;
            _74.x = _74.y && _74.x;
            _74.x = _74.z && _74.x;
            int _1915 = int(_74.x) * (-1);
            _85 = _123(_1915);
            _97 = 0.0f < RD_Buffer_S1_B1_Data_m29[_1870].w;
            _85 = int((uint(_97) * 4294967295u) | uint(_85));
            if (_85 != 0)
            {
                _35 = (RD_Buffer_S1_B1_Data_m2.xxx * (-RD_Buffer_S1_B1_Data_m0)) + RD_Buffer_S1_B1_Data_m26[_1870].xyz;
                float4 _1952 = RD_Buffer_S1_B1_Data_m30[_1870].w.xxxx;
                _87 = any(bool4(0.0f.xxxx.x != _1952.x, 0.0f.xxxx.y != _1952.y, 0.0f.xxxx.z != _1952.z, 0.0f.xxxx.w != _1952.w));
                _35 += (-_24.xyz);
                _102 = dot(_35, _35);
                _103 = sqrt(_102);
                _83.x = max(9.9999997473787516355514526367188e-06f, RD_Buffer_S1_B1_Data_m26[_1870].w);
                _103 /= _83.x;
                _103 = min(_103, 1.0f);
                _103 = (-_103) + 1.0f;
                _102 = rsqrt(_102);
                _83 = _35 * _102.xxx;
                _41.x = 0.5f < RD_Buffer_S1_B1_Data_m31[_1870].w;
                if (_41.x)
                {
                    _102 = dot(RD_Buffer_S1_B1_Data_m31[_1870].xyz, _83);
                    _41.x = _102 >= RD_Buffer_S1_B1_Data_m32[_1870].x;
                    if (_41.x)
                    {
                        _64.x = 1.0f;
                    }
                    else
                    {
                        _41.x = RD_Buffer_S1_B1_Data_m32[_1870].y >= _102;
                        _102 += (-RD_Buffer_S1_B1_Data_m32[_1870].y);
                        _64.y = (-RD_Buffer_S1_B1_Data_m32[_1870].y) + RD_Buffer_S1_B1_Data_m32[_1870].x;
                        _102 /= _64.y;
                        _102 *= _102;
                        _64.x = _41.x ? 0.0f : _102;
                    }
                }
                else
                {
                    _64.x = 1.0f;
                }
                _102 = _103 * _64.x;
                _35.x = dot(_83, _30);
                _35.x = clamp(_35.x, 0.0f, 1.0f);
                if (_87)
                {
                    _87 = _35.x >= 0.0500000007450580596923828125f;
                    _103 = float(_87);
                }
                else
                {
                    _103 = 1.0f;
                }
                _37 = _35.x;
            }
            else
            {
                _102 = 0.0f;
                _103 = 1.0f;
                _37 = 1.0f;
            }
            if (!_74.x)
            {
                _83.x = _37 + (-RD_Buffer_S1_B1_Data_m28[_1870].x);
                _92 = 1.0f / RD_Buffer_S1_B1_Data_m28[_1870].y;
                _83.x = _92 * _83.x;
                _83.x = clamp(_83.x, 0.0f, 1.0f);
                _92 = (_83.x * (-2.0f)) + 3.0f;
                _83.x *= _83.x;
                _83.x = (_92 * _83.x) + _104;
                _83.x = clamp(_83.x, 0.0f, 1.0f);
                _64 = RD_Buffer_S1_B1_Data_m25[_1870].xyz + (-RD_Buffer_S1_B1_Data_m27[_1870].xyz);
                _83 = (_83.xxx * _64) + RD_Buffer_S1_B1_Data_m27[_1870].xyz;
                _64 = (-_83) + RD_Buffer_S1_B1_Data_m27[_1870].xyz;
                _83 = (_63.xxx * _64) + _83;
                _83 = _80 * _83;
                _82 = _83;
            }
            else
            {
                _82.x = 0.0f;
                _82.y = 0.0f;
                _82.z = 0.0f;
            }
            _71 = _97 ? int(gl_FrontFacing ? 4294967295u : 0u) : 0;
            if (_71 != 0)
            {
                _64.x = max(1.0f, RD_Buffer_S1_B1_Data_m28[_1870].z);
                _64.x = _101 * _64.x;
                _64.x = exp2(_64.x);
                _64.x += (-0.5f);
                _84 = 1.0f / RD_Buffer_S1_B1_Data_m28[_1870].w;
                _64.x = _84 * _64.x;
                _64.x = clamp(_64.x, 0.0f, 1.0f);
                _84 = (_64.x * (-2.0f)) + 3.0f;
                _64.x *= _64.x;
                _64.x *= _84;
                _64 = _64.xxx * RD_Buffer_S1_B1_Data_m29[_1870].xyz;
                _64 *= RD_Buffer_S1_B1_Data_m29[_1870].www;
                _64 = _103.xxx * _64;
                _82 = (_64 * _51.xxx) + _82;
            }
            _67 = _102.xxx * _82;
            _68 = _67;
        }
        else
        {
            _42 = (RD_Buffer_S1_B1_Data_m2.xxx * (-RD_Buffer_S1_B1_Data_m0)) + RD_Buffer_S1_B1_Data_m26[_1870].xyz;
            bool3 _2261 = bool4(0.0f.xxxx.x == RD_Buffer_S1_B1_Data_m25[_1870].xyzx.x, 0.0f.xxxx.y == RD_Buffer_S1_B1_Data_m25[_1870].xyzx.y, 0.0f.xxxx.z == RD_Buffer_S1_B1_Data_m25[_1870].xyzx.z, 0.0f.xxxx.w == RD_Buffer_S1_B1_Data_m25[_1870].xyzx.w).xyz;
            _55 = bool4(_2261.x, _2261.y, _2261.z, _55.w);
            _55.x = _55.y && _55.x;
            _55.x = _55.z && _55.x;
            if (_55.x)
            {
                _64.x = 0.0f;
                _64.y = 0.0f;
                _64.z = 0.0f;
            }
            _42 += (-_24.xyz);
            _102 = dot(_42, _42);
            _103 = sqrt(_102);
            _102 = rsqrt(_102);
            _65 = _42 * _102.xxx;
            _107 = _103 + 1.0f;
            _107 += (-RD_Buffer_S1_B1_Data_m25[_1870].w);
            _107 = max(_107, 9.9999997473787516355514526367188e-06f);
            _107 = 1.0f / _107;
            _107 = min(_107, 1.0f);
            _66.x = max(9.9999997473787516355514526367188e-06f, RD_Buffer_S1_B1_Data_m26[_1870].w);
            _103 /= _66.x;
            _103 = min(_103, 1.0f);
            _103 = (-_103) + 1.0f;
            _66 = (_42 * _102.xxx) + (-_30);
            _66 = (_107.xxx * _66) + _30;
            _102 = dot(_65, _66);
            _102 = clamp(_102, 0.0f, 1.0f);
            _102 = _103 * _102;
            _65 = _102.xxx * RD_Buffer_S1_B1_Data_m25[_1870].xyz;
            bool3 _2357 = _55.x.xxx;
            _64 = float3(_2357.x ? _64.x : _65.x, _2357.y ? _64.y : _65.y, _2357.z ? _64.z : _65.z);
            _68 = _62 * _64;
        }
        _60 = _68 + _60;
    }
    float3 _2373 = (_61 * _44) + _60;
#if defined(RD_SCENE_LIGHTING)
    _2373 += RDSceneDiffuse(rdSceneNormal, rdSceneDiffuseColor, rdSceneOcclusion);
#endif

    _32 = float4(_2373.x, _2373.y, _2373.z, _32.w);
    _44.x = _106 + 1.0f;
    _44.x *= _100;
    _32.w = _44.x * RD_Buffer_S1_B1_Data_m20;
    _44 = _50 * RD_Buffer_S1_B1_Data_m18.xxx;
    _44 *= float3(RD_Buffer_S1_B1_Data_m19.x, RD_Buffer_S1_B1_Data_m19.y, RD_Buffer_S1_B1_Data_m19.z);
    float3 _2410 = _43.www * _44;
    _34 = float4(_2410.x, _2410.y, _2410.z, _34.w);
    _44.x = (-RD_Buffer_S1_B1_Data_m20) + RD_Buffer_S1_B1_Data_m21;
    _34.w = (_44.x * _43.w) + RD_Buffer_S1_B1_Data_m20;
    _32 += _34;
    _44.x = (-abs(_98)) + 1.0f;
    _44.x = max(_44.x, 0.001000000047497451305389404296875f);
    _44.x = log2(_44.x);
    _44.x *= RD_Buffer_S1_B1_Data_m86;
    _44.x = exp2(_44.x);
    _44 = _44.xxx * RD_Buffer_S1_B1_Data_m85.xyz;
    _44 = (float3(RD_Buffer_S1_B1_Data_m87, RD_Buffer_S1_B1_Data_m87, RD_Buffer_S1_B1_Data_m87) * _44) + _32.xyz;
    _50 = RD_Buffer_S1_B1_Data_m17 * RD_Buffer_S1_B1_Data_m61.xyz;
    _44 *= _50;
    _32.w = max(_32.w, 0.0f);
    _50 = _44 * RD_Buffer_S1_B1_Data_m23.xyz;
    _50 = (_50 * RD_Buffer_S1_B1_Data_m24.xxx) + (-_44);
    _44 = (float3(RD_Buffer_S1_B1_Data_m22, RD_Buffer_S1_B1_Data_m22, RD_Buffer_S1_B1_Data_m22) * _50) + _44;
    _100 = RD_Buffer_S1_B1_Data_m88;
    _100 = clamp(_100, 0.0f, 1.0f);
    _50.x = dot(_44, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f));
    _50 = (-_44) + _50.xxx;
    float3 _2542 = (_100.xxx * _50) + _44;
    _32 = float4(_2542.x, _2542.y, _2542.z, _32.w);
    _44.x = RD_Buffer_S1_B1_Data_m38 * RD_Buffer_S1_B1_Data_m62;
    _79 = (-_23) + 1.0f;
    _44.x = _79 * _44.x;
    _34 = (-_32) + RD_Buffer_S1_B1_Data_m37;
    _28 = (_44.xxxx * _34) + _32;
}

void frag_main()
{
    float3 _2606 = 0.0f.xxx;
    _132();
    if (_2 != 0u)
    {
        _2601 = _2584[((uint(gl_FragCoord.x) & 1u) << 1u) | (uint(gl_FragCoord.y) & 1u)];
        _2605 = (_2 >> 0u) & 3u;
        switch (_2605)
        {
            case 1u:
            {
                _2606 = (_2601 * 2.0f).xxx;
                _2609 = 15.0f.xxx;
                break;
            }
            case 2u:
            {
                _2606 = _2601.xxx;
                _2609 = 31.0f.xxx;
                break;
            }
            case 3u:
            {
                _2606 = float3(_2601, _2601 * 0.5f, _2601);
                _2609 = float3(31.0f, 63.0f, 31.0f);
                break;
            }
        }
        float3 _2635 = _28.xyz + _2606;
        _28 = float4(_2635.x, _2635.y, _2635.z, _28.w);
        float3 _2644 = round(_28.xyz * _2609) / _2609;
        _28 = float4(_2644.x, _2644.y, _2644.z, _28.w);
    }
}

SPIRV_Cross_Output RDFragment(SPIRV_Cross_Input stage_input)
{
#if defined(RD_SCENE_LIGHTING)
    RDInitializeSceneLighting(stage_input.rdPositionWS, stage_input.gl_FragCoord);
#endif
    gl_FragCoord = RDCaptureFragCoord(stage_input.gl_FragCoord, stage_input.rdOriginalClip);
    gl_FrontFacing = stage_input.gl_FrontFacing;
#if defined(RD_FRONT_INVERTED)
    gl_FrontFacing = !gl_FrontFacing;
#endif
    _18 = stage_input._18;
    _21 = stage_input._21;
    _23 = stage_input._23;
    _24 = stage_input._24;
    _25 = stage_input._25;
    _26 = stage_input._26;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output._28 = _28;
    return stage_output;
}

struct RDVertexInput
{
    float3 positionOS : POSITION;
    float4 captureClip : TEXCOORD7;
    float4 source0 : TEXCOORD0;
    float4 source1 : TEXCOORD1;
    float4 source2 : TEXCOORD2;
    float4 source3 : TEXCOORD3;
    float4 source4 : TEXCOORD4;
    float4 source5 : TEXCOORD5;
};

struct RDVertexOutput
{
#if defined(RD_SCENE_LIGHTING)
    float3 rdPositionWS : TEXCOORD14;
#endif
    float4 _18 : TEXCOORD0;
    float4 _24 : TEXCOORD1;
    float4 _25 : TEXCOORD2;
    float4 _26 : TEXCOORD3;
    float3 _21 : TEXCOORD4;
    float _23 : TEXCOORD5;
    float4 rdOriginalClip : TEXCOORD15;
    float4 positionCS : SV_Position;
};

RDVertexOutput RDVertex(RDVertexInput input)
{
    RDVertexOutput output;
#if defined(RD_SCENE_LIGHTING)
    output.rdPositionWS = TransformObjectToWorld(input.positionOS);
#endif

    output._18 = input.source0.xyzw;
    output._24 = input.source1.xyzw;
    output._25 = input.source2.xyzw;
    output._26 = input.source3.xyzw;
    output._21 = input.source4.xyz;
    output._23 = input.source5.x;
    output.rdOriginalClip = input.captureClip;
#if defined(RD_CAPTURE)
    output.positionCS = RDCapturePosition(input.captureClip);
#else
    output.positionCS = TransformObjectToHClip(input.positionOS);
#endif
    return output;
}
