// Frame 8161, EID 475, fragment resource 75212. Generated from captured SPIR-V.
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

struct _116
{
    float _m0;
    float _m1;
    float _m2;
    float _m3;
};

static const float _2693[4] = { -0.01171875f, 0.00390625f, 0.01171875f, -0.00390625f };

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
    float4 RD_Buffer_S1_B1_Data_m35 : packoffset(c47);
    float RD_Buffer_S1_B1_Data_m36 : packoffset(c48);
    float RD_Buffer_S1_B1_Data_m37 : packoffset(c48.y);
    float3 RD_Buffer_S1_B1_Data_m38 : packoffset(c49);
    float4 RD_Buffer_S1_B1_Data_m39 : packoffset(c50);
    float RD_Buffer_S1_B1_Data_m40 : packoffset(c51);
    float4 RD_Buffer_S1_B1_Data_m41 : packoffset(c52);
    float RD_Buffer_S1_B1_Data_m42 : packoffset(c53);
    float RD_Buffer_S1_B1_Data_m43 : packoffset(c53.y);
    float4 RD_Buffer_S1_B1_Data_m44[4] : packoffset(c54);
    float RD_Buffer_S1_B1_Data_m45 : packoffset(c58);
    float RD_Buffer_S1_B1_Data_m46 : packoffset(c58.y);
    float RD_Buffer_S1_B1_Data_m47 : packoffset(c58.z);
    float RD_Buffer_S1_B1_Data_m48 : packoffset(c58.w);
    float RD_Buffer_S1_B1_Data_m49 : packoffset(c59);
    float RD_Buffer_S1_B1_Data_m50 : packoffset(c59.y);
    float RD_Buffer_S1_B1_Data_m51 : packoffset(c59.z);
    float RD_Buffer_S1_B1_Data_m52 : packoffset(c59.w);
    float RD_Buffer_S1_B1_Data_m53 : packoffset(c60);
    float RD_Buffer_S1_B1_Data_m54 : packoffset(c60.y);
    float RD_Buffer_S1_B1_Data_m55 : packoffset(c60.z);
    float4 RD_Buffer_S1_B1_Data_m56 : packoffset(c61);
    float RD_Buffer_S1_B1_Data_m57 : packoffset(c62);
    float RD_Buffer_S1_B1_Data_m58 : packoffset(c62.y);
    float RD_Buffer_S1_B1_Data_m59 : packoffset(c62.z);
    float3 RD_Buffer_S1_B1_Data_m60 : packoffset(c63);
    float4 RD_Buffer_S1_B1_Data_m61 : packoffset(c64);
    float4 RD_Buffer_S1_B1_Data_m62 : packoffset(c65);
    float4 RD_Buffer_S1_B1_Data_m63 : packoffset(c66);
    float RD_Buffer_S1_B1_Data_m64 : packoffset(c67);
    float RD_Buffer_S1_B1_Data_m65 : packoffset(c67.y);
    float RD_Buffer_S1_B1_Data_m66 : packoffset(c67.z);
    float3 RD_Buffer_S1_B1_Data_m67 : packoffset(c68);
    float3 RD_Buffer_S1_B1_Data_m68 : packoffset(c69);
    float3 RD_Buffer_S1_B1_Data_m69 : packoffset(c70);
    float RD_Buffer_S1_B1_Data_m70 : packoffset(c70.w);
    float RD_Buffer_S1_B1_Data_m71 : packoffset(c71);
    float RD_Buffer_S1_B1_Data_m72 : packoffset(c71.y);
    float RD_Buffer_S1_B1_Data_m73 : packoffset(c71.z);
    float3 RD_Buffer_S1_B1_Data_m74 : packoffset(c72);
    float RD_Buffer_S1_B1_Data_m75 : packoffset(c72.w);
    float RD_Buffer_S1_B1_Data_m76 : packoffset(c73);
    float RD_Buffer_S1_B1_Data_m77 : packoffset(c73.y);
    float RD_Buffer_S1_B1_Data_m78 : packoffset(c73.z);
    float3 RD_Buffer_S1_B1_Data_m79 : packoffset(c74);
    float RD_Buffer_S1_B1_Data_m80 : packoffset(c74.w);
    float RD_Buffer_S1_B1_Data_m81 : packoffset(c75);
    float RD_Buffer_S1_B1_Data_m82 : packoffset(c75.y);
    float3 RD_Buffer_S1_B1_Data_m83 : packoffset(c76);
    float RD_Buffer_S1_B1_Data_m84 : packoffset(c76.w);
    float RD_Buffer_S1_B1_Data_m85 : packoffset(c77);
    float RD_Buffer_S1_B1_Data_m86 : packoffset(c77.y);
    float4 RD_Buffer_S1_B1_Data_m87 : packoffset(c78);
    float RD_Buffer_S1_B1_Data_m88 : packoffset(c79);
    float RD_Buffer_S1_B1_Data_m89 : packoffset(c79.y);
    float RD_Buffer_S1_B1_Data_m90 : packoffset(c79.z);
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
    _116 RD_Buffer_S0_B0_Data_m7 : packoffset(c4);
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
SamplerState sampler_RD_Tex_S2_B5;
Texture2D<float4> _RD_Tex_S2_B6;
SamplerComparisonState sampler_RD_Tex_S2_B6;

static float4 gl_FragCoord;
static bool gl_FrontFacing;
static float4 _19;
static float4 _20;
static float4 _21;
static float4 _22;
static float _24;
static float4 _25;
static float4 _27;

struct SPIRV_Cross_Input
{
#if defined(RD_SCENE_LIGHTING)
    float3 rdPositionWS : TEXCOORD14;
#endif
    float4 _19 : TEXCOORD0;
    float4 _20 : TEXCOORD1;
    float4 _21 : TEXCOORD2;
    float4 _22 : TEXCOORD3;
    float4 _25 : TEXCOORD4;
    float _24 : TEXCOORD5;

    float4 rdOriginalClip : TEXCOORD15;    float4 gl_FragCoord : SV_Position;
    bool gl_FrontFacing : SV_IsFrontFace;
};

struct SPIRV_Cross_Output
{
    float4 _27 : SV_Target0;
};
#if defined(RD_SCENE_LIGHTING)
#define RD_Buffer_S1_B1_Data_m0 (RDSceneCameraPosition())
#define RD_Buffer_S1_B1_Data_m15 (RDSceneMainColor())
#define RD_Buffer_S1_B1_Data_m16 (RDSceneMainDirection())
#define RD_Buffer_S1_B1_Data_m60 (RDSceneMainDirection())
#endif
static float3 _30;
static float4 _32;
static float3 _33;
static float4 _34;
static float3 _35;
static float3 _36;
static float _38;
static bool2 _42;
static float3 _43;
static float4 _44;
static float3 _45;
static float4 _46;
static float2 _49;
static float4 _50;
static float3 _51;
static float _52;
static float4 _53;
static bool4 _56;
static float3 _57;
static float3 _58;
static float3 _59;
static float3 _60;
static float3 _61;
static float3 _62;
static float3 _63;
static float3 _64;
static float3 _65;
static float3 _66;
static int _69;
static bool3 _72;
static float3 _73;
static float3 _74;
static bool3 _75;
static float _76;
static float3 _77;
static float _78;
static float3 _79;
static float3 _80;
static float _81;
static int _82;
static bool _84;
static float2 _85;
static float2 _86;
static float _87;
static bool2 _88;
static float _89;
static float _90;
static float _91;
static int _92;
static bool _93;
static float _94;
static bool _95;
static float _96;
static float _97;
static bool _98;
static float _99;
static float _100;
static float _101;
static float _102;
static float _103;
static float _104;
static float _105;
static float _106;
static float _2710;
static uint _2714;
static float3 _2718 = 255.0f.xxx;

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

int _122(int _123)
{
    return (-_123) - 1;
}

void _131()
{
    int _1981 = 0;
    float2 _144 = (_19.xy * RD_Buffer_S1_B1_Data_m35.xy) + RD_Buffer_S1_B1_Data_m35.zw;
    _30 = float3(_144.x, _144.y, _30.z);
    float3 _151 = _RD_Tex_S2_B0.Sample(sampler_RD_Tex_S2_B0, _30.xy).xyz;
    _32 = float4(_151.x, _151.y, _151.z, _32.w);
    _30 = (_32.xyz * 2.0f.xxx) + (-1.0f).xxx;
    float2 _171 = _30.xy * float2(RD_Buffer_S1_B1_Data_m34, RD_Buffer_S1_B1_Data_m34);
    _30 = float3(_171.x, _171.y, _30.z);
    _33.x = dot(_20.xyz, _30);
    _33.y = dot(_21.xyz, _30);
    _33.z = dot(_22.xyz, _30);
    _30.x = dot(_33, _33);
    _30.x = rsqrt(_30.x);
    _30 = _30.xxx * _33;
    _33 = (RD_Buffer_S1_B1_Data_m2.xxx * (-RD_Buffer_S1_B1_Data_m0)) + RD_Buffer_S1_B1_Data_m0;
    _35.x = _20.w;
    _35.y = _21.w;
    _35.z = _22.w;
    _36 = _33 + (-_35);
    _91 = dot(_36, _36);
    _91 = rsqrt(_91);
    _43 = _91.xxx * _36;
    _95 = 0.5f < RD_Buffer_S1_B1_Data_m43;
    if (_95)
    {
        _45 = RD_Buffer_S1_B1_Data_m15 * RD_Buffer_S1_B1_Data_m41.xyz;
        float3 _264 = ((-RD_Buffer_S1_B1_Data_m15) * RD_Buffer_S1_B1_Data_m41.xyz) + RD_Buffer_S1_B1_Data_m15;
        _46 = float4(_264.x, _264.y, _264.z, _46.w);
        _45 = (_20.www * _46.xyz) + _45;
    }
    else
    {
        _45 = RD_Buffer_S1_B1_Data_m15;
    }
    _49 = (_19.xy * RD_Buffer_S1_B1_Data_m61.xy) + RD_Buffer_S1_B1_Data_m61.zw;
    _46 = _RD_Tex_S2_B1.Sample(sampler_RD_Tex_S2_B1, _49);
    _99 = (-_46.w) + 1.0f;
    _99 = (RD_Buffer_S1_B1_Data_m55 * _99) + _46.w;
    _50 = RD_Buffer_S1_B1_Data_m56 * RD_Buffer_S1_B1_Data_m57.xxxx;
    _51 = _46.xyz * _50.xyz;
#if defined(RD_SCENE_LIGHTING)
    float3 rdSceneDiffuseColor = _51;
    float rdSceneOcclusion = 1.0;
#endif

    _99 *= _50.w;
    _94 = dot(_30, RD_Buffer_S1_B1_Data_m16);
#if defined(RD_SCENE_LIGHTING)
    float3 rdSceneNormal = _30;
#endif

    _96 = dot(_30, _43);
    _100 = _96;
    _100 = clamp(_100, 0.0f, 1.0f);
    _36 = (_36 * _91.xxx) + RD_Buffer_S1_B1_Data_m16;
    _91 = dot(_36, _36);
    _91 = rsqrt(_91);
    _36 = _91.xxx * _36;
    _91 = dot(_30, _36);
    _91 = clamp(_91, 0.0f, 1.0f);
    float4 _363 = float4(RD_Buffer_S1_B1_Data_m45, RD_Buffer_S1_B1_Data_m46, RD_Buffer_S1_B1_Data_m45, RD_Buffer_S1_B1_Data_m45);
    _42 = bool4(_363.x < float4(0.5f, 0.5f, 0.0f, 0.0f).x, _363.y < float4(0.5f, 0.5f, 0.0f, 0.0f).y, _363.z < float4(0.5f, 0.5f, 0.0f, 0.0f).z, _363.w < float4(0.5f, 0.5f, 0.0f, 0.0f).w).xy;
    _42.x = _42.y || _42.x;
    if (_42.x)
    {
        _52 = 1.0f;
    }
    if (!_42.x)
    {
        _36.x = RD_Buffer_S1_B1_Data_m1[0u].z * 0.00999999977648258209228515625f;
        _36.y = RD_Buffer_S1_B1_Data_m1[1u].z * 0.00999999977648258209228515625f;
        _36.z = RD_Buffer_S1_B1_Data_m1[2u].z * 0.00999999977648258209228515625f;
        _36 = _35 + _36;
        _43 = _36.yyy * RD_Buffer_S1_B1_Data_m44[1u].xyz;
        _43 = (RD_Buffer_S1_B1_Data_m44[0u].xyz * _36.xxx) + _43;
        _43 = (RD_Buffer_S1_B1_Data_m44[2u].xyz * _36.zzz) + _43;
        _43 += RD_Buffer_S1_B1_Data_m44[3u].xyz;
        bool2 _430 = bool4(_43.xyxx.x < 0.0f.xxxx.x, _43.xyxx.y < 0.0f.xxxx.y, _43.xyxx.z < 0.0f.xxxx.z, _43.xyxx.w < 0.0f.xxxx.w).xy;
        _56 = bool4(_430.x, _430.y, _56.z, _56.w);
        _88 = bool4(1.0f.xxxx.x < _43.xyxy.x, 1.0f.xxxx.y < _43.xyxy.y, 1.0f.xxxx.z < _43.xyxy.z, 1.0f.xxxx.w < _43.xyxy.w).xy;
        _98 = _88.x || _56.x;
        _98 = _56.y || _98;
        _98 = _88.y || _98;
        if (_98)
        {
            _77.x = 1.0f;
        }
        if (!_98)
        {
            _97 = max(_43.z, 9.9999997473787516355514526367188e-06f);
            uint _467_dummy_parameter;
            _86.x = float2(int2(spvTextureSize(_RD_Tex_S2_B5, uint(0), _467_dummy_parameter))).x;
            uint _473_dummy_parameter;
            _86.y = float2(int2(spvTextureSize(_RD_Tex_S2_B5, uint(0), _473_dummy_parameter))).y;
            _86 = 3.0f.xx / _86;
            float2 _485 = _36.yz + _36.xy;
            _36 = float3(_485.x, _485.y, _36.z);
            _36.x = dot(_36.xy, float2(12.98980045318603515625f, 78.233001708984375f));
            _36.x = sin(_36.x);
            _36.x *= 43758.546875f;
            _36.x = frac(_36.x);
            _36.x *= 6.283185482025146484375f;
            _53.x = cos(_36.x);
            _36.x = sin(_36.x);
            _57.x = -_36.x;
            _57.y = _53.x;
            _53.x = dot(_57.yx, float2(-0.94201624393463134765625f, -0.39906215667724609375f));
            _57.z = _36.x;
            _53.y = dot(_57.zy, float2(-0.94201624393463134765625f, -0.39906215667724609375f));
            float2 _548 = (_53.xy * _86) + _43.xy;
            _36 = float3(_548.x, _548.y, _36.z);
            float3 _558 = float3(_36.xy, _97);
            _38 = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _558.xy, _558.z);
            _53.x = dot(_57.yx, float2(0.94558608531951904296875f, -0.768907248973846435546875f));
            _53.y = dot(_57.zy, float2(0.94558608531951904296875f, -0.768907248973846435546875f));
            float2 _580 = (_53.xy * _86) + _43.xy;
            _73 = float3(_580.x, _580.y, _73.z);
            float3 _589 = float3(_73.xy, _97);
            _74.x = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _589.xy, _589.z);
            _36.x = _74.x + _38;
            _53.x = dot(_57.yx, float2(-0.094184100627899169921875f, -0.929388701915740966796875f));
            _53.y = dot(_57.zy, float2(-0.094184100627899169921875f, -0.929388701915740966796875f));
            float2 _617 = (_53.xy * _86) + _43.xy;
            _73 = float3(_617.x, _617.y, _73.z);
            float3 _626 = float3(_73.xy, _97);
            _74.x = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _626.xy, _626.z);
            _36.x = _74.x + _36.x;
            _53.x = dot(_57.yx, float2(0.34495937824249267578125f, 0.29387760162353515625f));
            _53.y = dot(_57.zy, float2(0.34495937824249267578125f, 0.29387760162353515625f));
            float2 _655 = (_53.xy * _86) + _43.xy;
            _73 = float3(_655.x, _655.y, _73.z);
            float3 _664 = float3(_73.xy, _97);
            _74.x = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _664.xy, _664.z);
            _36.x = _74.x + _36.x;
            _53.x = dot(_57.yx, float2(-0.91588580608367919921875f, 0.4577143192291259765625f));
            _53.y = dot(_57.zy, float2(-0.91588580608367919921875f, 0.4577143192291259765625f));
            float2 _693 = (_53.xy * _86) + _43.xy;
            _73 = float3(_693.x, _693.y, _73.z);
            float3 _702 = float3(_73.xy, _97);
            _74.x = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _702.xy, _702.z);
            _36.x = _74.x + _36.x;
            _53.x = dot(_57.yx, float2(-0.8154423236846923828125f, -0.87912464141845703125f));
            _53.y = dot(_57.zy, float2(-0.8154423236846923828125f, -0.87912464141845703125f));
            float2 _731 = (_53.xy * _86) + _43.xy;
            _73 = float3(_731.x, _731.y, _73.z);
            float3 _740 = float3(_73.xy, _97);
            _74.x = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _740.xy, _740.z);
            _36.x = _74.x + _36.x;
            _53.x = dot(_57.yx, float2(-0.38277542591094970703125f, 0.2767684459686279296875f));
            _53.y = dot(_57.zy, float2(-0.38277542591094970703125f, 0.2767684459686279296875f));
            float2 _769 = (_53.xy * _86) + _43.xy;
            _73 = float3(_769.x, _769.y, _73.z);
            float3 _778 = float3(_73.xy, _97);
            _74.x = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _778.xy, _778.z);
            _36.x = _74.x + _36.x;
            _53.x = dot(_57.yx, float2(0.9748439788818359375f, 0.7564837932586669921875f));
            _53.y = dot(_57.zy, float2(0.9748439788818359375f, 0.7564837932586669921875f));
            float2 _807 = (_53.xy * _86) + _43.xy;
            _73 = float3(_807.x, _807.y, _73.z);
            float3 _816 = float3(_73.xy, _97);
            _74.x = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _816.xy, _816.z);
            _36.x = _74.x + _36.x;
            _53.x = dot(_57.yx, float2(0.4432332515716552734375f, -0.9751155376434326171875f));
            _53.y = dot(_57.zy, float2(0.4432332515716552734375f, -0.9751155376434326171875f));
            float2 _845 = (_53.xy * _86) + _43.xy;
            _73 = float3(_845.x, _845.y, _73.z);
            float3 _854 = float3(_73.xy, _97);
            _74.x = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _854.xy, _854.z);
            _36.x = _74.x + _36.x;
            _53.x = dot(_57.yx, float2(0.5374298095703125f, -0.473734200000762939453125f));
            _53.y = dot(_57.zy, float2(0.5374298095703125f, -0.473734200000762939453125f));
            float2 _883 = (_53.xy * _86) + _43.xy;
            _73 = float3(_883.x, _883.y, _73.z);
            float3 _892 = float3(_73.xy, _97);
            _74.x = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _892.xy, _892.z);
            _36.x = _74.x + _36.x;
            _53.x = dot(_57.yx, float2(-0.2649691104888916015625f, -0.418930232524871826171875f));
            _53.y = dot(_57.zy, float2(-0.2649691104888916015625f, -0.418930232524871826171875f));
            float2 _921 = (_53.xy * _86) + _43.xy;
            _73 = float3(_921.x, _921.y, _73.z);
            float3 _930 = float3(_73.xy, _97);
            _74.x = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _930.xy, _930.z);
            _36.x = _74.x + _36.x;
            _53.x = dot(_57.yx, float2(0.79197514057159423828125f, 0.19090187549591064453125f));
            _53.y = dot(_57.zy, float2(0.79197514057159423828125f, 0.19090187549591064453125f));
            float2 _959 = (_53.xy * _86) + _43.xy;
            _73 = float3(_959.x, _959.y, _73.z);
            float3 _968 = float3(_73.xy, _97);
            _74.x = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _968.xy, _968.z);
            _36.x = _74.x + _36.x;
            _53.x = dot(_57.yx, float2(-0.24188840389251708984375f, 0.997065067291259765625f));
            _53.y = dot(_57.zy, float2(-0.24188840389251708984375f, 0.997065067291259765625f));
            float2 _997 = (_53.xy * _86) + _43.xy;
            _73 = float3(_997.x, _997.y, _73.z);
            float3 _1006 = float3(_73.xy, _97);
            _74.x = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _1006.xy, _1006.z);
            _36.x = _74.x + _36.x;
            _53.x = dot(_57.yx, float2(-0.8140995502471923828125f, 0.91437590122222900390625f));
            _53.y = dot(_57.zy, float2(-0.8140995502471923828125f, 0.91437590122222900390625f));
            float2 _1035 = (_53.xy * _86) + _43.xy;
            _73 = float3(_1035.x, _1035.y, _73.z);
            float3 _1044 = float3(_73.xy, _97);
            _74.x = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _1044.xy, _1044.z);
            _36.x = _74.x + _36.x;
            _53.x = dot(_57.yx, float2(0.1998412609100341796875f, 0.786413669586181640625f));
            _53.y = dot(_57.zy, float2(0.1998412609100341796875f, 0.786413669586181640625f));
            float2 _1073 = (_53.xy * _86) + _43.xy;
            _73 = float3(_1073.x, _1073.y, _73.z);
            float3 _1082 = float3(_73.xy, _97);
            _74.x = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _1082.xy, _1082.z);
            _36.x = _74.x + _36.x;
            _53.x = dot(_57.yx, float2(0.14383161067962646484375f, -0.141007900238037109375f));
            _53.y = dot(_57.zy, float2(0.14383161067962646484375f, -0.141007900238037109375f));
            float2 _1111 = (_53.xy * _86) + _43.xy;
            _73 = float3(_1111.x, _1111.y, _73.z);
            float3 _1120 = float3(_73.xy, _97);
            _74.x = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _1120.xy, _1120.z);
            _36.x = _74.x + _36.x;
            _77.x = _36.x * 0.0625f;
        }
        _87 = (-_77.x) + 1.0f;
        _52 = (RD_Buffer_S1_B1_Data_m42 * _87) + _77.x;
    }
    _94 *= _52;
    _36.x = (_94 * 0.5f) + 0.5f;
    _85 = (_19.xy * RD_Buffer_S1_B1_Data_m62.xy) + RD_Buffer_S1_B1_Data_m62.zw;
    _44 = _RD_Tex_S2_B2.Sample(sampler_RD_Tex_S2_B2, _85);
    _52 = (-_44.y) + _46.w;
    _52 = (RD_Buffer_S1_B1_Data_m55 * _52) + _44.y;
    float4 _1196 = float4(RD_Buffer_S1_B1_Data_m51, RD_Buffer_S1_B1_Data_m52, RD_Buffer_S1_B1_Data_m49, RD_Buffer_S1_B1_Data_m51);
    bool3 _1198 = bool4(float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).x < _1196.x, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).y < _1196.y, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).z < _1196.z, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).w < _1196.w).xyz;
    _56 = bool4(_1198.x, _1198.y, _1198.z, _56.w);
    if (_56.x)
    {
        _36.y = 0.5f;
        _74 = _RD_Tex_S2_B3.Sample(sampler_RD_Tex_S2_B3, _36.xy).xyz;
        _77 = _74 * _51;
        _58 = RD_Buffer_S1_B1_Data_m77.xxx * RD_Buffer_S1_B1_Data_m79;
        _77 = (_77 * _58) + (-_51);
        _77 = (float3(RD_Buffer_S1_B1_Data_m78, RD_Buffer_S1_B1_Data_m78, RD_Buffer_S1_B1_Data_m78) * _77) + _51;
    }
    else
    {
        _77 = _51;
    }
    _58 = _77 * RD_Buffer_S1_B1_Data_m69;
    _59 = _77 * RD_Buffer_S1_B1_Data_m67;
    _60 = _77 * RD_Buffer_S1_B1_Data_m68;
    _101 = _56.y ? RD_Buffer_S1_B1_Data_m14 : RD_Buffer_S1_B1_Data_m9;
    bool3 _1268 = _56.y.xxx;
    _61 = float3(_1268.x ? RD_Buffer_S1_B1_Data_m10.x : RD_Buffer_S1_B1_Data_m5.x, _1268.y ? RD_Buffer_S1_B1_Data_m10.y : RD_Buffer_S1_B1_Data_m5.y, _1268.z ? RD_Buffer_S1_B1_Data_m10.z : RD_Buffer_S1_B1_Data_m5.z);
    _58 *= _61;
    bool3 _1281 = _56.y.xxx;
    _61 = float3(_1281.x ? RD_Buffer_S1_B1_Data_m11.x : RD_Buffer_S1_B1_Data_m6.x, _1281.y ? RD_Buffer_S1_B1_Data_m11.y : RD_Buffer_S1_B1_Data_m6.y, _1281.z ? RD_Buffer_S1_B1_Data_m11.z : RD_Buffer_S1_B1_Data_m6.z);
    _62 = _59 * _61;
    bool3 _1294 = _56.y.xxx;
    _63 = float3(_1294.x ? RD_Buffer_S1_B1_Data_m12.x : RD_Buffer_S1_B1_Data_m7.x, _1294.y ? RD_Buffer_S1_B1_Data_m12.y : RD_Buffer_S1_B1_Data_m7.y, _1294.z ? RD_Buffer_S1_B1_Data_m12.z : RD_Buffer_S1_B1_Data_m7.z);
    _102 = (-_52) + 1.5f;
    _102 = floor(_102);
    _102 = (-_102) + 1.0f;
    _103 = _52 * 0.5f;
    float2 _1322 = (_52.xx * float2(1.2000000476837158203125f, 1.25f)) + float2(-0.100000001490116119384765625f, -0.119999997317790985107421875f);
    _64 = float3(_1322.x, _1322.y, _64.z);
    _104 = (-_64.y) + _64.x;
    _102 = (_102 * _104) + _64.y;
    _102 = _36.x + _102;
    _102 = (_102 * 0.5f) + 1.0f;
    _102 += (-RD_Buffer_S1_B1_Data_m65);
    float4 _1361 = float4(RD_Buffer_S1_B1_Data_m53, RD_Buffer_S1_B1_Data_m54, RD_Buffer_S1_B1_Data_m53, RD_Buffer_S1_B1_Data_m53);
    bool2 _1363 = bool4(float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).x < _1361.x, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).y < _1361.y, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).z < _1361.z, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).w < _1361.w).xy;
    _75 = bool3(_1363.x, _1363.y, _75.z);
    _104 = _102 + (-1.0f);
    _104 = max(_104, -RD_Buffer_S1_B1_Data_m76);
    _104 = min(_104, RD_Buffer_S1_B1_Data_m76);
    _104 += RD_Buffer_S1_B1_Data_m76;
    _105 = RD_Buffer_S1_B1_Data_m76 + RD_Buffer_S1_B1_Data_m76;
    _104 /= _105;
    _104 = (-_104) + 1.0f;
    _102 = floor(_102);
    _102 = (-_102) + 1.0f;
    _102 = _75.x ? _104 : _102;
    _57 = _25.xyz / _25.www;
    _57 = (_57 * 0.5f.xxx) + 0.5f.xxx;
    bool2 _1416 = bool4(_57.xxyy.x >= float4(0.100000001490116119384765625f, 0.0f, 0.100000001490116119384765625f, 0.100000001490116119384765625f).x, _57.xxyy.y >= float4(0.100000001490116119384765625f, 0.0f, 0.100000001490116119384765625f, 0.100000001490116119384765625f).y, _57.xxyy.z >= float4(0.100000001490116119384765625f, 0.0f, 0.100000001490116119384765625f, 0.100000001490116119384765625f).z, _57.xxyy.w >= float4(0.100000001490116119384765625f, 0.0f, 0.100000001490116119384765625f, 0.100000001490116119384765625f).w).xz;
    _75 = bool3(_1416.x, _75.y, _1416.y);
    _73.x = float(_75.x);
    _73.z = float(_75.z);
    bool2 _1432 = bool4(float4(0.89999997615814208984375f, 0.0f, 0.0f, 0.89999997615814208984375f).x >= _57.xxxy.x, float4(0.89999997615814208984375f, 0.0f, 0.0f, 0.89999997615814208984375f).y >= _57.xxxy.y, float4(0.89999997615814208984375f, 0.0f, 0.0f, 0.89999997615814208984375f).z >= _57.xxxy.z, float4(0.89999997615814208984375f, 0.0f, 0.0f, 0.89999997615814208984375f).w >= _57.xxxy.w).xw;
    _56 = bool4(_1432.x, _56.y, _56.z, _1432.y);
    _53.x = float(_56.x);
    _53.w = float(_56.w);
    _94 = _73.x * _53.x;
    _94 = _73.z * _94;
    _73.x = dot(_30, RD_Buffer_S1_B1_Data_m38);
    _73.x = ((-_73.x) * _73.x) + 1.0f;
    _73.x = sqrt(_73.x);
    _73.x = (RD_Buffer_S1_B1_Data_m37 * _73.x) + RD_Buffer_S1_B1_Data_m36;
    _73.x = (-_73.x) + _57.z;
    _73.x = min(_73.x, 0.99800002574920654296875f);
    _46 = _RD_Tex_S2_B4.Sample(sampler_RD_Tex_S2_B4, _57.xy);
    _97 = dot(_46, float4(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f, 6.0308629201699659461155533790588e-08f));
    _75.x = _97 >= _73.x;
    _94 = ((-_94) * _53.w) + 1.0f;
#if defined(RD_SCENE_LIGHTING)
    _94 = RDSceneMainShadow();
#else
    _94 = _75.x ? 1.0f : _94;
#endif
    _102 += (-1.0f);
    _102 = (_94 * _102) + 1.0f;
    _104 = _101 * _102;
    _105 = _104;
    _105 = clamp(_105, 0.0f, 1.0f);
    _105 = (_105 * (-RD_Buffer_S1_B1_Data_m4)) + RD_Buffer_S1_B1_Data_m4;
    _59 = (_59 * _61) + (-_58);
    _59 = (_104.xxx * _59) + _58;
    _61.x = _36.x + _52;
    _61.x = (_61.x * 0.5f) + 1.0f;
    _61.x += (-RD_Buffer_S1_B1_Data_m66);
    _61.x = floor(_61.x);
    _61.x = (-_61.x) + 1.0f;
    _61.x = _101 * _61.x;
    _60 = (_60 * _63) + (-_62);
    _60 = (_61.xxx * _60) + _62;
    _61.x = _52 + 0.89999997615814208984375f;
    _61.x = floor(_61.x);
    _61.x = (-_61.x) + 1.0f;
    _80.x = _101 * _61.x;
    _60 = (-_59) + _60;
    _59 = (_80.xxx * _60) + _59;
    _91 = max(_91, 9.9999997473787516355514526367188e-05f);
    _60.x = (_91 * (-2.0f)) + 1.0f;
    _60.x = (RD_Buffer_S1_B1_Data_m48 * _60.x) + _91;
    _60.x = log2(_60.x);
    _60.x *= RD_Buffer_S1_B1_Data_m72;
    _60.x = exp2(_60.x);
    _60.x = _44.x + _60.x;
    _78 = RD_Buffer_S1_B1_Data_m75 + 1.0f;
    _60.x = (-_78) + _60.x;
    _60.x /= RD_Buffer_S1_B1_Data_m75;
    _60.x = clamp(_60.x, 0.0f, 1.0f);
    _93 = 0.100000001490116119384765625f < RD_Buffer_S1_B1_Data_m47;
    _78 = log2(_100);
    _78 *= RD_Buffer_S1_B1_Data_m70;
    _78 = exp2(_78);
    _89 = 1.0f / RD_Buffer_S1_B1_Data_m71;
    _78 = _89 * _78;
    _78 = clamp(_78, 0.0f, 1.0f);
    _89 = (_78 * (-2.0f)) + 3.0f;
    _78 *= _78;
    _78 *= _89;
    _78 = min(_78, 1.0f);
    _78 *= _60.x;
    _60.x = _93 ? _78 : _60.x;
    _78 = _44.z * RD_Buffer_S1_B1_Data_m73;
    _77 *= _78.xxx;
    _77 *= RD_Buffer_S1_B1_Data_m74;
    _101 = (_102 * _101) + _80.x;
    _93 = _101 >= 9.9999997473787516355514526367188e-05f;
    _101 = float(_93);
    _102 = (_60.x * RD_Buffer_S1_B1_Data_m58) + (-_60.x);
    _101 = (_101 * _102) + _60.x;
    _101 = _75.y ? _101 : _60.x;
    _77 *= _101.xxx;
    _59 = (_77 * RD_Buffer_S1_B1_Data_m3) + _59;
    if (_56.z)
    {
        _91 = dot(_30, RD_Buffer_S1_B1_Data_m60);
        _91 = clamp(_91, 0.0f, 1.0f);
        _101 = (-_100) + 1.0f;
        _101 += (-RD_Buffer_S1_B1_Data_m81);
        _102 = RD_Buffer_S1_B1_Data_m80 + (-RD_Buffer_S1_B1_Data_m81);
        _102 = 1.0f / _102;
        _101 *= _102;
        _101 = clamp(_101, 0.0f, 1.0f);
        _102 = _101 * _101;
        _101 = (_101 * (-2.0f)) + 3.0f;
        _101 *= _102;
        _102 = _96 + RD_Buffer_S1_B1_Data_m84;
        _95 = _102 >= 0.0f;
        _36.x = _101 * RD_Buffer_S1_B1_Data_m82;
        _36 = _36.xxx * RD_Buffer_S1_B1_Data_m83;
        bool3 _1842 = _95.xxx;
        _60 = float3(_1842.x ? _36.x : 0.0f.xxx.x, _1842.y ? _36.y : 0.0f.xxx.y, _1842.z ? _36.z : 0.0f.xxx.z);
        bool3 _1848 = _56.y.xxx;
        _80 = float3(_1848.x ? RD_Buffer_S1_B1_Data_m13.x : RD_Buffer_S1_B1_Data_m8.x, _1848.y ? RD_Buffer_S1_B1_Data_m13.y : RD_Buffer_S1_B1_Data_m8.y, _1848.z ? RD_Buffer_S1_B1_Data_m13.z : RD_Buffer_S1_B1_Data_m8.z);
        _60 *= _80;
        _33 = (-_33) + _35;
        _33.x = dot(_33, _33);
        _65.x = (-RD_Buffer_S1_B1_Data_m85) + RD_Buffer_S1_B1_Data_m86;
        _33.x += (-RD_Buffer_S1_B1_Data_m85);
        _65.x = 1.0f / _65.x;
        _33.x = _65.x * _33.x;
        _33.x = clamp(_33.x, 0.0f, 1.0f);
        _65.x = (_33.x * (-2.0f)) + 3.0f;
        _33.x *= _33.x;
        _33.x *= _65.x;
        _33.x = (RD_Buffer_S1_B1_Data_m59 * (-_33.x)) + 1.0f;
        _65.x = (-_33.x) + 1.0f;
        _33.x = (RD_Buffer_S1_B1_Data_m50 * _65.x) + _33.x;
        _91 *= _33.x;
        _33 = (_91.xxx * _60) + _59;
        bool3 _1954 = ((gl_FrontFacing ? 4294967295u : 0u) != 0u).xxx;
        _59 = float3(_1954.x ? _33.x : _59.x, _1954.y ? _33.y : _59.y, _1954.z ? _33.z : _59.z);
    }
    _60 = _45 * _59;
    _77 = (_77 * RD_Buffer_S1_B1_Data_m3) + _58;
#if defined(RD_SCENE_LIGHTING)
    _91 = 0.0;
#else
    _91 = min(RD_Buffer_S1_B1_Data_m33, 3.0f);
#endif
    _92 = int(_91);
    _100 = (-_100) + 1.0f;
    _100 = log2(_100);
    _58.x = 0.0f;
    _58.y = 0.0f;
    _58.z = 0.0f;
    for (; _1981 < _92; _1981++)
    {
        _72.x = 0.100000001490116119384765625f < RD_Buffer_S1_B1_Data_m27[_1981].w;
        if (_72.x)
        {
            _72 = bool4(0.0f.xxxx.x == RD_Buffer_S1_B1_Data_m25[_1981].xyzz.x, 0.0f.xxxx.y == RD_Buffer_S1_B1_Data_m25[_1981].xyzz.y, 0.0f.xxxx.z == RD_Buffer_S1_B1_Data_m25[_1981].xyzz.z, 0.0f.xxxx.w == RD_Buffer_S1_B1_Data_m25[_1981].xyzz.w).xyz;
            _72.x = _72.y && _72.x;
            _72.x = _72.z && _72.x;
            int _2026 = int(_72.x) * (-1);
            _82 = _122(_2026);
            _95 = 0.0f < RD_Buffer_S1_B1_Data_m29[_1981].w;
            _82 = int((uint(_95) * 4294967295u) | uint(_82));
            if (_82 != 0)
            {
                _36 = (RD_Buffer_S1_B1_Data_m2.xxx * (-RD_Buffer_S1_B1_Data_m0)) + RD_Buffer_S1_B1_Data_m26[_1981].xyz;
                float4 _2063 = RD_Buffer_S1_B1_Data_m30[_1981].w.xxxx;
                _84 = any(bool4(0.0f.xxxx.x != _2063.x, 0.0f.xxxx.y != _2063.y, 0.0f.xxxx.z != _2063.z, 0.0f.xxxx.w != _2063.w));
                _36 = (-_35) + _36;
                _101 = dot(_36, _36);
                _102 = sqrt(_101);
                _80.x = max(9.9999997473787516355514526367188e-06f, RD_Buffer_S1_B1_Data_m26[_1981].w);
                _102 /= _80.x;
                _102 = min(_102, 1.0f);
                _102 = (-_102) + 1.0f;
                _101 = rsqrt(_101);
                _80 = _36 * _101.xxx;
                _42.x = 0.5f < RD_Buffer_S1_B1_Data_m31[_1981].w;
                if (_42.x)
                {
                    _101 = dot(RD_Buffer_S1_B1_Data_m31[_1981].xyz, _80);
                    _42.x = _101 >= RD_Buffer_S1_B1_Data_m32[_1981].x;
                    if (_42.x)
                    {
                        _62.x = 1.0f;
                    }
                    else
                    {
                        _42.x = RD_Buffer_S1_B1_Data_m32[_1981].y >= _101;
                        _101 += (-RD_Buffer_S1_B1_Data_m32[_1981].y);
                        _62.y = (-RD_Buffer_S1_B1_Data_m32[_1981].y) + RD_Buffer_S1_B1_Data_m32[_1981].x;
                        _101 /= _62.y;
                        _101 *= _101;
                        _62.x = _42.x ? 0.0f : _101;
                    }
                }
                else
                {
                    _62.x = 1.0f;
                }
                _101 = _102 * _62.x;
                _36.x = dot(_80, _30);
                _36.x = clamp(_36.x, 0.0f, 1.0f);
                if (_84)
                {
                    _84 = _36.x >= 0.0500000007450580596923828125f;
                    _102 = float(_84);
                }
                else
                {
                    _102 = 1.0f;
                }
                _38 = _36.x;
            }
            else
            {
                _101 = 0.0f;
                _102 = 1.0f;
                _38 = 1.0f;
            }
            if (!_72.x)
            {
                _80.x = _38 + (-RD_Buffer_S1_B1_Data_m28[_1981].x);
                _90 = 1.0f / RD_Buffer_S1_B1_Data_m28[_1981].y;
                _80.x = _90 * _80.x;
                _80.x = clamp(_80.x, 0.0f, 1.0f);
                _90 = (_80.x * (-2.0f)) + 3.0f;
                _80.x *= _80.x;
                _80.x = (_90 * _80.x) + _103;
                _80.x = clamp(_80.x, 0.0f, 1.0f);
                _62 = RD_Buffer_S1_B1_Data_m25[_1981].xyz + (-RD_Buffer_S1_B1_Data_m27[_1981].xyz);
                _80 = (_80.xxx * _62) + RD_Buffer_S1_B1_Data_m27[_1981].xyz;
                _62 = (-_80) + RD_Buffer_S1_B1_Data_m27[_1981].xyz;
                _80 = (_61.xxx * _62) + _80;
                _80 = _77 * _80;
                _79 = _80;
            }
            else
            {
                _79.x = 0.0f;
                _79.y = 0.0f;
                _79.z = 0.0f;
            }
            _69 = _95 ? int(gl_FrontFacing ? 4294967295u : 0u) : 0;
            if (_69 != 0)
            {
                _62.x = max(1.0f, RD_Buffer_S1_B1_Data_m28[_1981].z);
                _62.x = _100 * _62.x;
                _62.x = exp2(_62.x);
                _62.x += (-0.5f);
                _81 = 1.0f / RD_Buffer_S1_B1_Data_m28[_1981].w;
                _62.x = _81 * _62.x;
                _62.x = clamp(_62.x, 0.0f, 1.0f);
                _81 = (_62.x * (-2.0f)) + 3.0f;
                _62.x *= _62.x;
                _62.x *= _81;
                _62 = _62.xxx * RD_Buffer_S1_B1_Data_m29[_1981].xyz;
                _62 *= RD_Buffer_S1_B1_Data_m29[_1981].www;
                _62 = _102.xxx * _62;
                _79 = (_62 * _52.xxx) + _79;
            }
            _65 = _101.xxx * _79;
            _66 = _65;
        }
        else
        {
            _43 = (RD_Buffer_S1_B1_Data_m2.xxx * (-RD_Buffer_S1_B1_Data_m0)) + RD_Buffer_S1_B1_Data_m26[_1981].xyz;
            bool3 _2371 = bool4(0.0f.xxxx.x == RD_Buffer_S1_B1_Data_m25[_1981].xyzx.x, 0.0f.xxxx.y == RD_Buffer_S1_B1_Data_m25[_1981].xyzx.y, 0.0f.xxxx.z == RD_Buffer_S1_B1_Data_m25[_1981].xyzx.z, 0.0f.xxxx.w == RD_Buffer_S1_B1_Data_m25[_1981].xyzx.w).xyz;
            _56 = bool4(_2371.x, _2371.y, _2371.z, _56.w);
            _56.x = _56.y && _56.x;
            _56.x = _56.z && _56.x;
            if (_56.x)
            {
                _62.x = 0.0f;
                _62.y = 0.0f;
                _62.z = 0.0f;
            }
            _43 = (-_35) + _43;
            _101 = dot(_43, _43);
            _102 = sqrt(_101);
            _101 = rsqrt(_101);
            _63 = _43 * _101.xxx;
            _106 = _102 + 1.0f;
            _106 += (-RD_Buffer_S1_B1_Data_m25[_1981].w);
            _106 = max(_106, 9.9999997473787516355514526367188e-06f);
            _106 = 1.0f / _106;
            _106 = min(_106, 1.0f);
            _64.x = max(9.9999997473787516355514526367188e-06f, RD_Buffer_S1_B1_Data_m26[_1981].w);
            _102 /= _64.x;
            _102 = min(_102, 1.0f);
            _102 = (-_102) + 1.0f;
            _64 = (_43 * _101.xxx) + (-_30);
            _64 = (_106.xxx * _64) + _30;
            _101 = dot(_63, _64);
            _101 = clamp(_101, 0.0f, 1.0f);
            _101 = _102 * _101;
            _63 = _101.xxx * RD_Buffer_S1_B1_Data_m25[_1981].xyz;
            bool3 _2466 = _56.x.xxx;
            _62 = float3(_2466.x ? _62.x : _63.x, _2466.y ? _62.y : _63.y, _2466.z ? _62.z : _63.z);
            _66 = _60 * _62;
        }
        _58 = _66 + _58;
    }
    float3 _2482 = (_59 * _45) + _58;
#if defined(RD_SCENE_LIGHTING)
    _2482 += RDSceneDiffuse(rdSceneNormal, rdSceneDiffuseColor, rdSceneOcclusion);
#endif

    _32 = float4(_2482.x, _2482.y, _2482.z, _32.w);
    _45.x = _105 + 1.0f;
    _45.x *= _99;
    _32.w = _45.x * RD_Buffer_S1_B1_Data_m20;
    _45 = _51 * RD_Buffer_S1_B1_Data_m18.xxx;
    _45 *= float3(RD_Buffer_S1_B1_Data_m19.x, RD_Buffer_S1_B1_Data_m19.y, RD_Buffer_S1_B1_Data_m19.z);
    float3 _2519 = _44.www * _45;
    _34 = float4(_2519.x, _2519.y, _2519.z, _34.w);
    _45.x = (-RD_Buffer_S1_B1_Data_m20) + RD_Buffer_S1_B1_Data_m21;
    _34.w = (_45.x * _44.w) + RD_Buffer_S1_B1_Data_m20;
    _32 += _34;
    _45.x = (-abs(_96)) + 1.0f;
    _45.x = max(_45.x, 0.001000000047497451305389404296875f);
    _45.x = log2(_45.x);
    _45.x *= RD_Buffer_S1_B1_Data_m88;
    _45.x = exp2(_45.x);
    _45 = _45.xxx * RD_Buffer_S1_B1_Data_m87.xyz;
    _45 = (float3(RD_Buffer_S1_B1_Data_m89, RD_Buffer_S1_B1_Data_m89, RD_Buffer_S1_B1_Data_m89) * _45) + _32.xyz;
    _51 = RD_Buffer_S1_B1_Data_m17 * RD_Buffer_S1_B1_Data_m63.xyz;
    _45 *= _51;
    _32.w = max(_32.w, 0.0f);
    _51 = _45 * RD_Buffer_S1_B1_Data_m23.xyz;
    _51 = (_51 * RD_Buffer_S1_B1_Data_m24.xxx) + (-_45);
    _45 = (float3(RD_Buffer_S1_B1_Data_m22, RD_Buffer_S1_B1_Data_m22, RD_Buffer_S1_B1_Data_m22) * _51) + _45;
    _99 = RD_Buffer_S1_B1_Data_m90;
    _99 = clamp(_99, 0.0f, 1.0f);
    _51.x = dot(_45, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f));
    _51 = (-_45) + _51.xxx;
    float3 _2651 = (_99.xxx * _51) + _45;
    _32 = float4(_2651.x, _2651.y, _2651.z, _32.w);
    _45.x = RD_Buffer_S1_B1_Data_m40 * RD_Buffer_S1_B1_Data_m64;
    _76 = (-_24) + 1.0f;
    _45.x = _76 * _45.x;
    _34 = (-_32) + RD_Buffer_S1_B1_Data_m39;
    _27 = (_45.xxxx * _34) + _32;
}

void frag_main()
{
    float3 _2715 = 0.0f.xxx;
    _131();
    if (_2 != 0u)
    {
        _2710 = _2693[((uint(gl_FragCoord.x) & 1u) << 1u) | (uint(gl_FragCoord.y) & 1u)];
        _2714 = (_2 >> 0u) & 3u;
        switch (_2714)
        {
            case 1u:
            {
                _2715 = (_2710 * 2.0f).xxx;
                _2718 = 15.0f.xxx;
                break;
            }
            case 2u:
            {
                _2715 = _2710.xxx;
                _2718 = 31.0f.xxx;
                break;
            }
            case 3u:
            {
                _2715 = float3(_2710, _2710 * 0.5f, _2710);
                _2718 = float3(31.0f, 63.0f, 31.0f);
                break;
            }
        }
        float3 _2743 = _27.xyz + _2715;
        _27 = float4(_2743.x, _2743.y, _2743.z, _27.w);
        float3 _2752 = round(_27.xyz * _2718) / _2718;
        _27 = float4(_2752.x, _2752.y, _2752.z, _27.w);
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
    _19 = stage_input._19;
    _20 = stage_input._20;
    _21 = stage_input._21;
    _22 = stage_input._22;
    _24 = stage_input._24;
    _25 = stage_input._25;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output._27 = _27;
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
    float4 _19 : TEXCOORD0;
    float4 _20 : TEXCOORD1;
    float4 _21 : TEXCOORD2;
    float4 _22 : TEXCOORD3;
    float4 _25 : TEXCOORD4;
    float _24 : TEXCOORD5;
    float4 rdOriginalClip : TEXCOORD15;
    float4 positionCS : SV_Position;
};

RDVertexOutput RDVertex(RDVertexInput input)
{
    RDVertexOutput output;
#if defined(RD_SCENE_LIGHTING)
    output.rdPositionWS = TransformObjectToWorld(input.positionOS);
#endif

    output._19 = input.source0.xyzw;
    output._20 = input.source1.xyzw;
    output._21 = input.source2.xyzw;
    output._22 = input.source3.xyzw;
    output._25 = input.source4.xyzw;
    output._24 = input.source5.x;
    output.rdOriginalClip = input.captureClip;
#if defined(RD_CAPTURE)
    output.positionCS = RDCapturePosition(input.captureClip);
#else
    output.positionCS = TransformObjectToHClip(input.positionOS);
#endif
    return output;
}
