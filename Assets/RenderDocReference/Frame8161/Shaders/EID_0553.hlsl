// Frame 8161, EID 553, fragment resource 75229. Generated from captured SPIR-V.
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

struct _112
{
    float _m0;
    float _m1;
    float _m2;
    float _m3;
};

static const float _2452[4] = { -0.01171875f, 0.00390625f, 0.01171875f, -0.00390625f };

cbuffer RD_Buffer_S1_B1
{
    float3 RD_Buffer_S1_B1_Data_m0 : packoffset(c0);
    float4 RD_Buffer_S1_B1_Data_m1[4] : packoffset(c1);
    float RD_Buffer_S1_B1_Data_m2 : packoffset(c5);
    float3 RD_Buffer_S1_B1_Data_m3 : packoffset(c6);
    float3 RD_Buffer_S1_B1_Data_m4 : packoffset(c7);
    float3 RD_Buffer_S1_B1_Data_m5 : packoffset(c8);
    float3 RD_Buffer_S1_B1_Data_m6 : packoffset(c9);
    float3 RD_Buffer_S1_B1_Data_m7 : packoffset(c10);
    float RD_Buffer_S1_B1_Data_m8 : packoffset(c10.w);
    float3 RD_Buffer_S1_B1_Data_m9 : packoffset(c11);
    float3 RD_Buffer_S1_B1_Data_m10 : packoffset(c12);
    float3 RD_Buffer_S1_B1_Data_m11 : packoffset(c13);
    float3 RD_Buffer_S1_B1_Data_m12 : packoffset(c14);
    float RD_Buffer_S1_B1_Data_m13 : packoffset(c14.w);
    float3 RD_Buffer_S1_B1_Data_m14 : packoffset(c15);
    float3 RD_Buffer_S1_B1_Data_m15 : packoffset(c16);
    float3 RD_Buffer_S1_B1_Data_m16 : packoffset(c17);
    float RD_Buffer_S1_B1_Data_m17 : packoffset(c17.w);
    float3 RD_Buffer_S1_B1_Data_m18 : packoffset(c18);
    float RD_Buffer_S1_B1_Data_m19 : packoffset(c18.w);
    float4 RD_Buffer_S1_B1_Data_m20 : packoffset(c19);
    float RD_Buffer_S1_B1_Data_m21 : packoffset(c20);
    float4 RD_Buffer_S1_B1_Data_m22[3] : packoffset(c21);
    float4 RD_Buffer_S1_B1_Data_m23[3] : packoffset(c24);
    float4 RD_Buffer_S1_B1_Data_m24[3] : packoffset(c27);
    float4 RD_Buffer_S1_B1_Data_m25[3] : packoffset(c30);
    float4 RD_Buffer_S1_B1_Data_m26[3] : packoffset(c33);
    float4 RD_Buffer_S1_B1_Data_m27[3] : packoffset(c36);
    float4 RD_Buffer_S1_B1_Data_m28[3] : packoffset(c39);
    float4 RD_Buffer_S1_B1_Data_m29[3] : packoffset(c42);
    float RD_Buffer_S1_B1_Data_m30 : packoffset(c45);
    float RD_Buffer_S1_B1_Data_m31 : packoffset(c45.y);
    float4 RD_Buffer_S1_B1_Data_m32 : packoffset(c46);
    float4 RD_Buffer_S1_B1_Data_m33 : packoffset(c47);
    float RD_Buffer_S1_B1_Data_m34 : packoffset(c48);
    float4 RD_Buffer_S1_B1_Data_m35 : packoffset(c49);
    float RD_Buffer_S1_B1_Data_m36 : packoffset(c50);
    float RD_Buffer_S1_B1_Data_m37 : packoffset(c50.y);
    float4 RD_Buffer_S1_B1_Data_m38[4] : packoffset(c51);
    float RD_Buffer_S1_B1_Data_m39 : packoffset(c55);
    float RD_Buffer_S1_B1_Data_m40 : packoffset(c55.y);
    float RD_Buffer_S1_B1_Data_m41 : packoffset(c55.z);
    float RD_Buffer_S1_B1_Data_m42 : packoffset(c55.w);
    float RD_Buffer_S1_B1_Data_m43 : packoffset(c56);
    float RD_Buffer_S1_B1_Data_m44 : packoffset(c56.y);
    float RD_Buffer_S1_B1_Data_m45 : packoffset(c56.z);
    float RD_Buffer_S1_B1_Data_m46 : packoffset(c56.w);
    float RD_Buffer_S1_B1_Data_m47 : packoffset(c57);
    float RD_Buffer_S1_B1_Data_m48 : packoffset(c57.y);
    float RD_Buffer_S1_B1_Data_m49 : packoffset(c57.z);
    float4 RD_Buffer_S1_B1_Data_m50 : packoffset(c58);
    float RD_Buffer_S1_B1_Data_m51 : packoffset(c59);
    float RD_Buffer_S1_B1_Data_m52 : packoffset(c59.y);
    float RD_Buffer_S1_B1_Data_m53 : packoffset(c59.z);
    float3 RD_Buffer_S1_B1_Data_m54 : packoffset(c60);
    float4 RD_Buffer_S1_B1_Data_m55 : packoffset(c61);
    float4 RD_Buffer_S1_B1_Data_m56 : packoffset(c62);
    float4 RD_Buffer_S1_B1_Data_m57 : packoffset(c63);
    float RD_Buffer_S1_B1_Data_m58 : packoffset(c64);
    float RD_Buffer_S1_B1_Data_m59 : packoffset(c64.y);
    float RD_Buffer_S1_B1_Data_m60 : packoffset(c64.z);
    float3 RD_Buffer_S1_B1_Data_m61 : packoffset(c65);
    float3 RD_Buffer_S1_B1_Data_m62 : packoffset(c66);
    float3 RD_Buffer_S1_B1_Data_m63 : packoffset(c67);
    float RD_Buffer_S1_B1_Data_m64 : packoffset(c67.w);
    float RD_Buffer_S1_B1_Data_m65 : packoffset(c68);
    float RD_Buffer_S1_B1_Data_m66 : packoffset(c68.y);
    float RD_Buffer_S1_B1_Data_m67 : packoffset(c68.z);
    float3 RD_Buffer_S1_B1_Data_m68 : packoffset(c69);
    float RD_Buffer_S1_B1_Data_m69 : packoffset(c69.w);
    float RD_Buffer_S1_B1_Data_m70 : packoffset(c70);
    float RD_Buffer_S1_B1_Data_m71 : packoffset(c70.y);
    float RD_Buffer_S1_B1_Data_m72 : packoffset(c70.z);
    float3 RD_Buffer_S1_B1_Data_m73 : packoffset(c71);
    float RD_Buffer_S1_B1_Data_m74 : packoffset(c71.w);
    float RD_Buffer_S1_B1_Data_m75 : packoffset(c72);
    float RD_Buffer_S1_B1_Data_m76 : packoffset(c72.y);
    float3 RD_Buffer_S1_B1_Data_m77 : packoffset(c73);
    float RD_Buffer_S1_B1_Data_m78 : packoffset(c73.w);
    float RD_Buffer_S1_B1_Data_m79 : packoffset(c74);
    float RD_Buffer_S1_B1_Data_m80 : packoffset(c74.y);
    float4 RD_Buffer_S1_B1_Data_m81 : packoffset(c75);
    float RD_Buffer_S1_B1_Data_m82 : packoffset(c76);
    float RD_Buffer_S1_B1_Data_m83 : packoffset(c76.y);
    float RD_Buffer_S1_B1_Data_m84 : packoffset(c76.z);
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
    _112 RD_Buffer_S0_B0_Data_m7 : packoffset(c4);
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
static float4 _19;
static float4 _20;
static float4 _21;
static float _23;
static float4 _24;
static float4 _26;

struct SPIRV_Cross_Input
{
#if defined(RD_SCENE_LIGHTING)
    float3 rdPositionWS : TEXCOORD14;
#endif
    float4 _18 : TEXCOORD0;
    float4 _19 : TEXCOORD1;
    float4 _20 : TEXCOORD2;
    float4 _21 : TEXCOORD3;
    float4 _24 : TEXCOORD4;
    float _23 : TEXCOORD5;

    float4 rdOriginalClip : TEXCOORD15;    float4 gl_FragCoord : SV_Position;
    bool gl_FrontFacing : SV_IsFrontFace;
};

struct SPIRV_Cross_Output
{
    float4 _26 : SV_Target0;
};
#if defined(RD_SCENE_LIGHTING)
#define RD_Buffer_S1_B1_Data_m0 (RDSceneCameraPosition())
#define RD_Buffer_S1_B1_Data_m14 (RDSceneMainColor())
#define RD_Buffer_S1_B1_Data_m15 (RDSceneMainDirection())
#define RD_Buffer_S1_B1_Data_m54 (RDSceneMainDirection())
#endif
static float3 _29;
static float3 _30;
static float3 _31;
static float3 _32;
static float3 _33;
static float _35;
static bool2 _39;
static float3 _40;
static float4 _42;
static float3 _43;
static float4 _44;
static float2 _47;
static float4 _48;
static float3 _49;
static float _50;
static float2 _51;
static bool3 _54;
static float3 _55;
static bool3 _56;
static float3 _57;
static float3 _58;
static float3 _59;
static float3 _60;
static float3 _61;
static float3 _62;
static float3 _63;
static float3 _64;
static float3 _65;
static int _68;
static bool3 _69;
static float2 _70;
static float3 _71;
static bool2 _72;
static float3 _73;
static float _74;
static float3 _75;
static float3 _76;
static float _77;
static int _78;
static bool _80;
static float2 _81;
static float2 _82;
static float _83;
static bool2 _84;
static float _85;
static float _86;
static float _87;
static int _88;
static bool _89;
static float _90;
static bool _91;
static float _92;
static float _93;
static bool _94;
static float _95;
static float _96;
static float _97;
static float _98;
static float _99;
static float _100;
static float _101;
static float _102;
static float _2469;
static uint _2473;
static float3 _2477 = 255.0f.xxx;

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

int _118(int _119)
{
    return (-_119) - 1;
}

void _127()
{
    int _1782 = 0;
    float2 _140 = (_18.xy * RD_Buffer_S1_B1_Data_m32.xy) + RD_Buffer_S1_B1_Data_m32.zw;
    _29 = float3(_140.x, _140.y, _29.z);
    _30 = _RD_Tex_S2_B0.Sample(sampler_RD_Tex_S2_B0, _29.xy).xyz;
    _29 = (_30 * 2.0f.xxx) + (-1.0f).xxx;
    float2 _164 = _29.xy * float2(RD_Buffer_S1_B1_Data_m31, RD_Buffer_S1_B1_Data_m31);
    _29 = float3(_164.x, _164.y, _29.z);
    _31.x = dot(_19.xyz, _29);
    _31.y = dot(_20.xyz, _29);
    _31.z = dot(_21.xyz, _29);
    _29.x = dot(_31, _31);
    _29.x = rsqrt(_29.x);
    _29 = _29.xxx * _31;
    _31 = (RD_Buffer_S1_B1_Data_m2.xxx * (-RD_Buffer_S1_B1_Data_m0)) + RD_Buffer_S1_B1_Data_m0;
    _32.x = _19.w;
    _32.y = _20.w;
    _32.z = _21.w;
    _33 = _31 + (-_32);
    _87 = dot(_33, _33);
    _87 = rsqrt(_87);
    _40 = _87.xxx * _33;
    _91 = 0.5f < RD_Buffer_S1_B1_Data_m37;
    if (_91)
    {
        _43 = RD_Buffer_S1_B1_Data_m14 * RD_Buffer_S1_B1_Data_m35.xyz;
        float3 _257 = ((-RD_Buffer_S1_B1_Data_m14) * RD_Buffer_S1_B1_Data_m35.xyz) + RD_Buffer_S1_B1_Data_m14;
        _44 = float4(_257.x, _257.y, _257.z, _44.w);
        _43 = (_19.www * _44.xyz) + _43;
    }
    else
    {
        _43 = RD_Buffer_S1_B1_Data_m14;
    }
    _47 = (_18.xy * RD_Buffer_S1_B1_Data_m55.xy) + RD_Buffer_S1_B1_Data_m55.zw;
    _44 = _RD_Tex_S2_B1.Sample(sampler_RD_Tex_S2_B1, _47);
    _95 = (-_44.w) + 1.0f;
    _95 = (RD_Buffer_S1_B1_Data_m49 * _95) + _44.w;
    _48 = RD_Buffer_S1_B1_Data_m50 * RD_Buffer_S1_B1_Data_m51.xxxx;
    _49 = _44.xyz * _48.xyz;
#if defined(RD_SCENE_LIGHTING)
    float3 rdSceneDiffuseColor = _49;
    float rdSceneOcclusion = 1.0;
#endif

    _95 *= _48.w;
    _90 = dot(_29, RD_Buffer_S1_B1_Data_m15);
#if defined(RD_SCENE_LIGHTING)
    float3 rdSceneNormal = _29;
#endif

    _92 = dot(_29, _40);
    _96 = _92;
    _96 = clamp(_96, 0.0f, 1.0f);
    _33 = (_33 * _87.xxx) + RD_Buffer_S1_B1_Data_m15;
    _87 = dot(_33, _33);
    _87 = rsqrt(_87);
    _33 = _87.xxx * _33;
    _87 = dot(_29, _33);
    _87 = clamp(_87, 0.0f, 1.0f);
    float4 _356 = float4(RD_Buffer_S1_B1_Data_m39, RD_Buffer_S1_B1_Data_m40, RD_Buffer_S1_B1_Data_m39, RD_Buffer_S1_B1_Data_m39);
    _39 = bool4(_356.x < float4(0.5f, 0.5f, 0.0f, 0.0f).x, _356.y < float4(0.5f, 0.5f, 0.0f, 0.0f).y, _356.z < float4(0.5f, 0.5f, 0.0f, 0.0f).z, _356.w < float4(0.5f, 0.5f, 0.0f, 0.0f).w).xy;
    _39.x = _39.y || _39.x;
    if (_39.x)
    {
        _50 = 1.0f;
    }
    if (!_39.x)
    {
        _33.x = RD_Buffer_S1_B1_Data_m1[0u].z * 0.00999999977648258209228515625f;
        _33.y = RD_Buffer_S1_B1_Data_m1[1u].z * 0.00999999977648258209228515625f;
        _33.z = RD_Buffer_S1_B1_Data_m1[2u].z * 0.00999999977648258209228515625f;
        _33 = _32 + _33;
        _40 = _33.yyy * RD_Buffer_S1_B1_Data_m38[1u].xyz;
        _40 = (RD_Buffer_S1_B1_Data_m38[0u].xyz * _33.xxx) + _40;
        _40 = (RD_Buffer_S1_B1_Data_m38[2u].xyz * _33.zzz) + _40;
        _40 += RD_Buffer_S1_B1_Data_m38[3u].xyz;
        bool2 _424 = bool4(_40.xyxx.x < 0.0f.xxxx.x, _40.xyxx.y < 0.0f.xxxx.y, _40.xyxx.z < 0.0f.xxxx.z, _40.xyxx.w < 0.0f.xxxx.w).xy;
        _54 = bool3(_424.x, _424.y, _54.z);
        _84 = bool4(1.0f.xxxx.x < _40.xyxy.x, 1.0f.xxxx.y < _40.xyxy.y, 1.0f.xxxx.z < _40.xyxy.z, 1.0f.xxxx.w < _40.xyxy.w).xy;
        _94 = _84.x || _54.x;
        _94 = _54.y || _94;
        _94 = _84.y || _94;
        if (_94)
        {
            _73.x = 1.0f;
        }
        if (!_94)
        {
            _93 = max(_40.z, 9.9999997473787516355514526367188e-06f);
            uint _461_dummy_parameter;
            _82.x = float2(int2(spvTextureSize(_RD_Tex_S2_B4, uint(0), _461_dummy_parameter))).x;
            uint _467_dummy_parameter;
            _82.y = float2(int2(spvTextureSize(_RD_Tex_S2_B4, uint(0), _467_dummy_parameter))).y;
            _82 = 3.0f.xx / _82;
            float2 _479 = _33.yz + _33.xy;
            _33 = float3(_479.x, _479.y, _33.z);
            _33.x = dot(_33.xy, float2(12.98980045318603515625f, 78.233001708984375f));
            _33.x = sin(_33.x);
            _33.x *= 43758.546875f;
            _33.x = frac(_33.x);
            _33.x *= 6.283185482025146484375f;
            _51.x = cos(_33.x);
            _33.x = sin(_33.x);
            _55.x = -_33.x;
            _55.y = _51.x;
            _51.x = dot(_55.yx, float2(-0.94201624393463134765625f, -0.39906215667724609375f));
            _55.z = _33.x;
            _51.y = dot(_55.zy, float2(-0.94201624393463134765625f, -0.39906215667724609375f));
            float2 _541 = (_51 * _82) + _40.xy;
            _33 = float3(_541.x, _541.y, _33.z);
            float3 _551 = float3(_33.xy, _93);
            _35 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _551.xy, _551.z);
            _51.x = dot(_55.yx, float2(0.94558608531951904296875f, -0.768907248973846435546875f));
            _51.y = dot(_55.zy, float2(0.94558608531951904296875f, -0.768907248973846435546875f));
            _70 = (_51 * _82) + _40.xy;
            float3 _578 = float3(_70, _93);
            _71.x = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _578.xy, _578.z);
            _33.x = _71.x + _35;
            _51.x = dot(_55.yx, float2(-0.094184100627899169921875f, -0.929388701915740966796875f));
            _51.y = dot(_55.zy, float2(-0.094184100627899169921875f, -0.929388701915740966796875f));
            _70 = (_51 * _82) + _40.xy;
            float3 _611 = float3(_70, _93);
            _71.x = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _611.xy, _611.z);
            _33.x = _71.x + _33.x;
            _51.x = dot(_55.yx, float2(0.34495937824249267578125f, 0.29387760162353515625f));
            _51.y = dot(_55.zy, float2(0.34495937824249267578125f, 0.29387760162353515625f));
            _70 = (_51 * _82) + _40.xy;
            float3 _645 = float3(_70, _93);
            _71.x = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _645.xy, _645.z);
            _33.x = _71.x + _33.x;
            _51.x = dot(_55.yx, float2(-0.91588580608367919921875f, 0.4577143192291259765625f));
            _51.y = dot(_55.zy, float2(-0.91588580608367919921875f, 0.4577143192291259765625f));
            _70 = (_51 * _82) + _40.xy;
            float3 _679 = float3(_70, _93);
            _71.x = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _679.xy, _679.z);
            _33.x = _71.x + _33.x;
            _51.x = dot(_55.yx, float2(-0.8154423236846923828125f, -0.87912464141845703125f));
            _51.y = dot(_55.zy, float2(-0.8154423236846923828125f, -0.87912464141845703125f));
            _70 = (_51 * _82) + _40.xy;
            float3 _713 = float3(_70, _93);
            _71.x = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _713.xy, _713.z);
            _33.x = _71.x + _33.x;
            _51.x = dot(_55.yx, float2(-0.38277542591094970703125f, 0.2767684459686279296875f));
            _51.y = dot(_55.zy, float2(-0.38277542591094970703125f, 0.2767684459686279296875f));
            _70 = (_51 * _82) + _40.xy;
            float3 _747 = float3(_70, _93);
            _71.x = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _747.xy, _747.z);
            _33.x = _71.x + _33.x;
            _51.x = dot(_55.yx, float2(0.9748439788818359375f, 0.7564837932586669921875f));
            _51.y = dot(_55.zy, float2(0.9748439788818359375f, 0.7564837932586669921875f));
            _70 = (_51 * _82) + _40.xy;
            float3 _781 = float3(_70, _93);
            _71.x = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _781.xy, _781.z);
            _33.x = _71.x + _33.x;
            _51.x = dot(_55.yx, float2(0.4432332515716552734375f, -0.9751155376434326171875f));
            _51.y = dot(_55.zy, float2(0.4432332515716552734375f, -0.9751155376434326171875f));
            _70 = (_51 * _82) + _40.xy;
            float3 _815 = float3(_70, _93);
            _71.x = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _815.xy, _815.z);
            _33.x = _71.x + _33.x;
            _51.x = dot(_55.yx, float2(0.5374298095703125f, -0.473734200000762939453125f));
            _51.y = dot(_55.zy, float2(0.5374298095703125f, -0.473734200000762939453125f));
            _70 = (_51 * _82) + _40.xy;
            float3 _849 = float3(_70, _93);
            _71.x = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _849.xy, _849.z);
            _33.x = _71.x + _33.x;
            _51.x = dot(_55.yx, float2(-0.2649691104888916015625f, -0.418930232524871826171875f));
            _51.y = dot(_55.zy, float2(-0.2649691104888916015625f, -0.418930232524871826171875f));
            _70 = (_51 * _82) + _40.xy;
            float3 _883 = float3(_70, _93);
            _71.x = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _883.xy, _883.z);
            _33.x = _71.x + _33.x;
            _51.x = dot(_55.yx, float2(0.79197514057159423828125f, 0.19090187549591064453125f));
            _51.y = dot(_55.zy, float2(0.79197514057159423828125f, 0.19090187549591064453125f));
            _70 = (_51 * _82) + _40.xy;
            float3 _917 = float3(_70, _93);
            _71.x = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _917.xy, _917.z);
            _33.x = _71.x + _33.x;
            _51.x = dot(_55.yx, float2(-0.24188840389251708984375f, 0.997065067291259765625f));
            _51.y = dot(_55.zy, float2(-0.24188840389251708984375f, 0.997065067291259765625f));
            _70 = (_51 * _82) + _40.xy;
            float3 _951 = float3(_70, _93);
            _71.x = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _951.xy, _951.z);
            _33.x = _71.x + _33.x;
            _51.x = dot(_55.yx, float2(-0.8140995502471923828125f, 0.91437590122222900390625f));
            _51.y = dot(_55.zy, float2(-0.8140995502471923828125f, 0.91437590122222900390625f));
            _70 = (_51 * _82) + _40.xy;
            float3 _985 = float3(_70, _93);
            _71.x = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _985.xy, _985.z);
            _33.x = _71.x + _33.x;
            _51.x = dot(_55.yx, float2(0.1998412609100341796875f, 0.786413669586181640625f));
            _51.y = dot(_55.zy, float2(0.1998412609100341796875f, 0.786413669586181640625f));
            _70 = (_51 * _82) + _40.xy;
            float3 _1019 = float3(_70, _93);
            _71.x = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _1019.xy, _1019.z);
            _33.x = _71.x + _33.x;
            _51.x = dot(_55.yx, float2(0.14383161067962646484375f, -0.141007900238037109375f));
            _51.y = dot(_55.zy, float2(0.14383161067962646484375f, -0.141007900238037109375f));
            _70 = (_51 * _82) + _40.xy;
            float3 _1053 = float3(_70, _93);
            _71.x = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _1053.xy, _1053.z);
            _33.x = _71.x + _33.x;
            _73.x = _33.x * 0.0625f;
        }
        _83 = (-_73.x) + 1.0f;
        _50 = (RD_Buffer_S1_B1_Data_m36 * _83) + _73.x;
    }
    _90 *= _50;
    _33.x = (_90 * 0.5f) + 0.5f;
    _81 = (_18.xy * RD_Buffer_S1_B1_Data_m56.xy) + RD_Buffer_S1_B1_Data_m56.zw;
    _42 = _RD_Tex_S2_B2.Sample(sampler_RD_Tex_S2_B2, _81);
    _50 = (-_42.y) + _44.w;
    _50 = (RD_Buffer_S1_B1_Data_m49 * _50) + _42.y;
    float4 _1129 = float4(RD_Buffer_S1_B1_Data_m45, RD_Buffer_S1_B1_Data_m46, RD_Buffer_S1_B1_Data_m43, RD_Buffer_S1_B1_Data_m45);
    _54 = bool4(float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).x < _1129.x, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).y < _1129.y, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).z < _1129.z, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).w < _1129.w).xyz;
    if (_54.x)
    {
        _33.y = 0.5f;
        _71 = _RD_Tex_S2_B3.Sample(sampler_RD_Tex_S2_B3, _33.xy).xyz;
        _73 = _71 * _49;
        _57 = RD_Buffer_S1_B1_Data_m71.xxx * RD_Buffer_S1_B1_Data_m73;
        _73 = (_73 * _57) + (-_49);
        _73 = (float3(RD_Buffer_S1_B1_Data_m72, RD_Buffer_S1_B1_Data_m72, RD_Buffer_S1_B1_Data_m72) * _73) + _49;
    }
    else
    {
        _73 = _49;
    }
    _57 = _73 * RD_Buffer_S1_B1_Data_m63;
    _58 = _73 * RD_Buffer_S1_B1_Data_m61;
    _59 = _73 * RD_Buffer_S1_B1_Data_m62;
    _97 = _54.y ? RD_Buffer_S1_B1_Data_m13 : RD_Buffer_S1_B1_Data_m8;
    bool3 _1199 = _54.y.xxx;
    _60 = float3(_1199.x ? RD_Buffer_S1_B1_Data_m9.x : RD_Buffer_S1_B1_Data_m4.x, _1199.y ? RD_Buffer_S1_B1_Data_m9.y : RD_Buffer_S1_B1_Data_m4.y, _1199.z ? RD_Buffer_S1_B1_Data_m9.z : RD_Buffer_S1_B1_Data_m4.z);
    _57 *= _60;
    bool3 _1211 = _54.y.xxx;
    _60 = float3(_1211.x ? RD_Buffer_S1_B1_Data_m10.x : RD_Buffer_S1_B1_Data_m5.x, _1211.y ? RD_Buffer_S1_B1_Data_m10.y : RD_Buffer_S1_B1_Data_m5.y, _1211.z ? RD_Buffer_S1_B1_Data_m10.z : RD_Buffer_S1_B1_Data_m5.z);
    _61 = _58 * _60;
    bool3 _1224 = _54.y.xxx;
    _62 = float3(_1224.x ? RD_Buffer_S1_B1_Data_m11.x : RD_Buffer_S1_B1_Data_m6.x, _1224.y ? RD_Buffer_S1_B1_Data_m11.y : RD_Buffer_S1_B1_Data_m6.y, _1224.z ? RD_Buffer_S1_B1_Data_m11.z : RD_Buffer_S1_B1_Data_m6.z);
    _98 = (-_50) + 1.5f;
    _98 = floor(_98);
    _98 = (-_98) + 1.0f;
    _99 = _50 * 0.5f;
    float2 _1252 = (_50.xx * float2(1.2000000476837158203125f, 1.25f)) + float2(-0.100000001490116119384765625f, -0.119999997317790985107421875f);
    _63 = float3(_1252.x, _1252.y, _63.z);
    _100 = (-_63.y) + _63.x;
    _98 = (_98 * _100) + _63.y;
    _98 = _33.x + _98;
    _98 = (_98 * 0.5f) + 1.0f;
    _98 += (-RD_Buffer_S1_B1_Data_m59);
    float4 _1291 = float4(RD_Buffer_S1_B1_Data_m47, RD_Buffer_S1_B1_Data_m48, RD_Buffer_S1_B1_Data_m47, RD_Buffer_S1_B1_Data_m47);
    _72 = bool4(float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).x < _1291.x, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).y < _1291.y, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).z < _1291.z, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).w < _1291.w).xy;
    _100 = _98 + (-1.0f);
    _100 = max(_100, -RD_Buffer_S1_B1_Data_m70);
    _100 = min(_100, RD_Buffer_S1_B1_Data_m70);
    _100 += RD_Buffer_S1_B1_Data_m70;
    _101 = RD_Buffer_S1_B1_Data_m70 + RD_Buffer_S1_B1_Data_m70;
    _100 /= _101;
    _100 = (-_100) + 1.0f;
    _98 = floor(_98);
    _98 = (-_98) + 1.0f;
    _98 = _72.x ? _100 : _98;
#if defined(RD_SCENE_LIGHTING)
    _98 = 1.0 + RDSceneMainShadow() * (_98 - 1.0);
#endif

    _100 = _97 * _98;
    _58 = (_58 * _60) + (-_57);
    _58 = (_100.xxx * _58) + _57;
    _60.x = _33.x + _50;
    _60.x = (_60.x * 0.5f) + 1.0f;
    _60.x += (-RD_Buffer_S1_B1_Data_m60);
    _60.x = floor(_60.x);
    _60.x = (-_60.x) + 1.0f;
    _60.x = _97 * _60.x;
    _59 = (_59 * _62) + (-_61);
    _59 = (_60.xxx * _59) + _61;
    _60.x = _50 + 0.89999997615814208984375f;
    _60.x = floor(_60.x);
    _60.x = (-_60.x) + 1.0f;
    _76.x = _97 * _60.x;
    _59 = (-_58) + _59;
    _58 = (_76.xxx * _59) + _58;
    _87 = max(_87, 9.9999997473787516355514526367188e-05f);
    _59.x = (_87 * (-2.0f)) + 1.0f;
    _59.x = (RD_Buffer_S1_B1_Data_m42 * _59.x) + _87;
    _59.x = log2(_59.x);
    _59.x *= RD_Buffer_S1_B1_Data_m66;
    _59.x = exp2(_59.x);
    _59.x = _42.x + _59.x;
    _74 = RD_Buffer_S1_B1_Data_m69 + 1.0f;
    _59.x = (-_74) + _59.x;
    _59.x /= RD_Buffer_S1_B1_Data_m69;
    _59.x = clamp(_59.x, 0.0f, 1.0f);
    _89 = 0.100000001490116119384765625f < RD_Buffer_S1_B1_Data_m41;
    _74 = log2(_96);
    _74 *= RD_Buffer_S1_B1_Data_m64;
    _74 = exp2(_74);
    _85 = 1.0f / RD_Buffer_S1_B1_Data_m65;
    _74 = _85 * _74;
    _74 = clamp(_74, 0.0f, 1.0f);
    _85 = (_74 * (-2.0f)) + 3.0f;
    _74 *= _74;
    _74 *= _85;
    _74 = min(_74, 1.0f);
    _74 *= _59.x;
    _59.x = _89 ? _74 : _59.x;
    _74 = _42.z * RD_Buffer_S1_B1_Data_m67;
    _73 *= _74.xxx;
    _73 *= RD_Buffer_S1_B1_Data_m68;
    _97 = (_98 * _97) + _76.x;
    _89 = _97 >= 9.9999997473787516355514526367188e-05f;
    _97 = float(_89);
    _98 = (_59.x * RD_Buffer_S1_B1_Data_m52) + (-_59.x);
    _97 = (_97 * _98) + _59.x;
    _97 = _72.y ? _97 : _59.x;
    _73 *= _97.xxx;
    _58 = (_73 * RD_Buffer_S1_B1_Data_m3) + _58;
    if (_54.z)
    {
        _87 = dot(_29, RD_Buffer_S1_B1_Data_m54);
        _87 = clamp(_87, 0.0f, 1.0f);
        _97 = (-_96) + 1.0f;
        _97 += (-RD_Buffer_S1_B1_Data_m75);
        _98 = RD_Buffer_S1_B1_Data_m74 + (-RD_Buffer_S1_B1_Data_m75);
        _98 = 1.0f / _98;
        _97 *= _98;
        _97 = clamp(_97, 0.0f, 1.0f);
        _98 = _97 * _97;
        _97 = (_97 * (-2.0f)) + 3.0f;
        _97 *= _98;
        _98 = _92 + RD_Buffer_S1_B1_Data_m78;
        _91 = _98 >= 0.0f;
        _33.x = _97 * RD_Buffer_S1_B1_Data_m76;
        _33 = _33.xxx * RD_Buffer_S1_B1_Data_m77;
        bool3 _1639 = _91.xxx;
        _59 = float3(_1639.x ? _33.x : 0.0f.xxx.x, _1639.y ? _33.y : 0.0f.xxx.y, _1639.z ? _33.z : 0.0f.xxx.z);
        bool3 _1645 = _54.y.xxx;
        _76 = float3(_1645.x ? RD_Buffer_S1_B1_Data_m12.x : RD_Buffer_S1_B1_Data_m7.x, _1645.y ? RD_Buffer_S1_B1_Data_m12.y : RD_Buffer_S1_B1_Data_m7.y, _1645.z ? RD_Buffer_S1_B1_Data_m12.z : RD_Buffer_S1_B1_Data_m7.z);
        _59 *= _76;
        _59 *= _24.www;
        _31 = (-_31) + _32;
        _31.x = dot(_31, _31);
        _64.x = (-RD_Buffer_S1_B1_Data_m79) + RD_Buffer_S1_B1_Data_m80;
        _31.x += (-RD_Buffer_S1_B1_Data_m79);
        _64.x = 1.0f / _64.x;
        _31.x = _64.x * _31.x;
        _31.x = clamp(_31.x, 0.0f, 1.0f);
        _64.x = (_31.x * (-2.0f)) + 3.0f;
        _31.x *= _31.x;
        _31.x *= _64.x;
        _31.x = (RD_Buffer_S1_B1_Data_m53 * (-_31.x)) + 1.0f;
        _64.x = (-_31.x) + 1.0f;
        _31.x = (RD_Buffer_S1_B1_Data_m44 * _64.x) + _31.x;
        _87 *= _31.x;
        _31 = (_87.xxx * _59) + _58;
        bool3 _1755 = ((gl_FrontFacing ? 4294967295u : 0u) != 0u).xxx;
        _58 = float3(_1755.x ? _31.x : _58.x, _1755.y ? _31.y : _58.y, _1755.z ? _31.z : _58.z);
    }
    _59 = _43 * _58;
    _73 = (_73 * RD_Buffer_S1_B1_Data_m3) + _57;
#if defined(RD_SCENE_LIGHTING)
    _87 = 0.0;
#else
    _87 = min(RD_Buffer_S1_B1_Data_m30, 3.0f);
#endif
    _88 = int(_87);
    _96 = (-_96) + 1.0f;
    _96 = log2(_96);
    _57.x = 0.0f;
    _57.y = 0.0f;
    _57.z = 0.0f;
    for (; _1782 < _88; _1782++)
    {
        _69.x = 0.100000001490116119384765625f < RD_Buffer_S1_B1_Data_m24[_1782].w;
        if (_69.x)
        {
            _69 = bool4(0.0f.xxxx.x == RD_Buffer_S1_B1_Data_m22[_1782].xyzz.x, 0.0f.xxxx.y == RD_Buffer_S1_B1_Data_m22[_1782].xyzz.y, 0.0f.xxxx.z == RD_Buffer_S1_B1_Data_m22[_1782].xyzz.z, 0.0f.xxxx.w == RD_Buffer_S1_B1_Data_m22[_1782].xyzz.w).xyz;
            _69.x = _69.y && _69.x;
            _69.x = _69.z && _69.x;
            int _1827 = int(_69.x) * (-1);
            _78 = _118(_1827);
            _91 = 0.0f < RD_Buffer_S1_B1_Data_m26[_1782].w;
            _78 = int((uint(_91) * 4294967295u) | uint(_78));
            if (_78 != 0)
            {
                _33 = (RD_Buffer_S1_B1_Data_m2.xxx * (-RD_Buffer_S1_B1_Data_m0)) + RD_Buffer_S1_B1_Data_m23[_1782].xyz;
                float4 _1864 = RD_Buffer_S1_B1_Data_m27[_1782].w.xxxx;
                _80 = any(bool4(0.0f.xxxx.x != _1864.x, 0.0f.xxxx.y != _1864.y, 0.0f.xxxx.z != _1864.z, 0.0f.xxxx.w != _1864.w));
                _33 = (-_32) + _33;
                _97 = dot(_33, _33);
                _98 = sqrt(_97);
                _76.x = max(9.9999997473787516355514526367188e-06f, RD_Buffer_S1_B1_Data_m23[_1782].w);
                _98 /= _76.x;
                _98 = min(_98, 1.0f);
                _98 = (-_98) + 1.0f;
                _97 = rsqrt(_97);
                _76 = _33 * _97.xxx;
                _39.x = 0.5f < RD_Buffer_S1_B1_Data_m28[_1782].w;
                if (_39.x)
                {
                    _97 = dot(RD_Buffer_S1_B1_Data_m28[_1782].xyz, _76);
                    _39.x = _97 >= RD_Buffer_S1_B1_Data_m29[_1782].x;
                    if (_39.x)
                    {
                        _61.x = 1.0f;
                    }
                    else
                    {
                        _39.x = RD_Buffer_S1_B1_Data_m29[_1782].y >= _97;
                        _97 += (-RD_Buffer_S1_B1_Data_m29[_1782].y);
                        _61.y = (-RD_Buffer_S1_B1_Data_m29[_1782].y) + RD_Buffer_S1_B1_Data_m29[_1782].x;
                        _97 /= _61.y;
                        _97 *= _97;
                        _61.x = _39.x ? 0.0f : _97;
                    }
                }
                else
                {
                    _61.x = 1.0f;
                }
                _97 = _98 * _61.x;
                _33.x = dot(_76, _29);
                _33.x = clamp(_33.x, 0.0f, 1.0f);
                if (_80)
                {
                    _80 = _33.x >= 0.0500000007450580596923828125f;
                    _98 = float(_80);
                }
                else
                {
                    _98 = 1.0f;
                }
                _35 = _33.x;
            }
            else
            {
                _97 = 0.0f;
                _98 = 1.0f;
                _35 = 1.0f;
            }
            if (!_69.x)
            {
                _76.x = _35 + (-RD_Buffer_S1_B1_Data_m25[_1782].x);
                _86 = 1.0f / RD_Buffer_S1_B1_Data_m25[_1782].y;
                _76.x = _86 * _76.x;
                _76.x = clamp(_76.x, 0.0f, 1.0f);
                _86 = (_76.x * (-2.0f)) + 3.0f;
                _76.x *= _76.x;
                _76.x = (_86 * _76.x) + _99;
                _76.x = clamp(_76.x, 0.0f, 1.0f);
                _61 = RD_Buffer_S1_B1_Data_m22[_1782].xyz + (-RD_Buffer_S1_B1_Data_m24[_1782].xyz);
                _76 = (_76.xxx * _61) + RD_Buffer_S1_B1_Data_m24[_1782].xyz;
                _61 = (-_76) + RD_Buffer_S1_B1_Data_m24[_1782].xyz;
                _76 = (_60.xxx * _61) + _76;
                _76 = _73 * _76;
                _75 = _76;
            }
            else
            {
                _75.x = 0.0f;
                _75.y = 0.0f;
                _75.z = 0.0f;
            }
            _68 = _91 ? int(gl_FrontFacing ? 4294967295u : 0u) : 0;
            if (_68 != 0)
            {
                _61.x = max(1.0f, RD_Buffer_S1_B1_Data_m25[_1782].z);
                _61.x = _96 * _61.x;
                _61.x = exp2(_61.x);
                _61.x += (-0.5f);
                _77 = 1.0f / RD_Buffer_S1_B1_Data_m25[_1782].w;
                _61.x = _77 * _61.x;
                _61.x = clamp(_61.x, 0.0f, 1.0f);
                _77 = (_61.x * (-2.0f)) + 3.0f;
                _61.x *= _61.x;
                _61.x *= _77;
                _61 = _61.xxx * RD_Buffer_S1_B1_Data_m26[_1782].xyz;
                _61 *= RD_Buffer_S1_B1_Data_m26[_1782].www;
                _61 = _98.xxx * _61;
                _75 = (_61 * _50.xxx) + _75;
            }
            _64 = _97.xxx * _75;
            _65 = _64;
        }
        else
        {
            _40 = (RD_Buffer_S1_B1_Data_m2.xxx * (-RD_Buffer_S1_B1_Data_m0)) + RD_Buffer_S1_B1_Data_m23[_1782].xyz;
            _56 = bool4(0.0f.xxxx.x == RD_Buffer_S1_B1_Data_m22[_1782].xyzx.x, 0.0f.xxxx.y == RD_Buffer_S1_B1_Data_m22[_1782].xyzx.y, 0.0f.xxxx.z == RD_Buffer_S1_B1_Data_m22[_1782].xyzx.z, 0.0f.xxxx.w == RD_Buffer_S1_B1_Data_m22[_1782].xyzx.w).xyz;
            _56.x = _56.y && _56.x;
            _56.x = _56.z && _56.x;
            if (_56.x)
            {
                _61.x = 0.0f;
                _61.y = 0.0f;
                _61.z = 0.0f;
            }
            _40 = (-_32) + _40;
            _97 = dot(_40, _40);
            _98 = sqrt(_97);
            _97 = rsqrt(_97);
            _62 = _40 * _97.xxx;
            _101 = _98 + 1.0f;
            _101 += (-RD_Buffer_S1_B1_Data_m22[_1782].w);
            _101 = max(_101, 9.9999997473787516355514526367188e-06f);
            _101 = 1.0f / _101;
            _101 = min(_101, 1.0f);
            _102 = max(9.9999997473787516355514526367188e-06f, RD_Buffer_S1_B1_Data_m23[_1782].w);
            _98 /= _102;
            _98 = min(_98, 1.0f);
            _98 = (-_98) + 1.0f;
            _63 = (_40 * _97.xxx) + (-_29);
            _63 = (_101.xxx * _63) + _29;
            _97 = dot(_62, _63);
            _97 = clamp(_97, 0.0f, 1.0f);
            _97 = _98 * _97;
            _62 = _97.xxx * RD_Buffer_S1_B1_Data_m22[_1782].xyz;
            bool3 _2263 = _56.x.xxx;
            _61 = float3(_2263.x ? _61.x : _62.x, _2263.y ? _61.y : _62.y, _2263.z ? _61.z : _62.z);
            _65 = _59 * _61;
        }
        _57 = _65 + _57;
    }
    _43 = (_58 * _43) + _57;
#if defined(RD_SCENE_LIGHTING)
    _43 += RDSceneDiffuse(rdSceneNormal, rdSceneDiffuseColor, rdSceneOcclusion);
#endif

    _49 *= RD_Buffer_S1_B1_Data_m17.xxx;
    _49 *= float3(RD_Buffer_S1_B1_Data_m18.x, RD_Buffer_S1_B1_Data_m18.y, RD_Buffer_S1_B1_Data_m18.z);
    _43 = (_49 * _42.www) + _43;
    _49.x = (-abs(_92)) + 1.0f;
    _49.x = max(_49.x, 0.001000000047497451305389404296875f);
    _49.x = log2(_49.x);
    _49.x *= RD_Buffer_S1_B1_Data_m82;
    _49.x = exp2(_49.x);
    _49 = _49.xxx * RD_Buffer_S1_B1_Data_m81.xyz;
    _43 = (float3(RD_Buffer_S1_B1_Data_m83, RD_Buffer_S1_B1_Data_m83, RD_Buffer_S1_B1_Data_m83) * _49) + _43;
    _49 = RD_Buffer_S1_B1_Data_m16 * RD_Buffer_S1_B1_Data_m57.xyz;
    _43 *= _49;
    _26.w = max(_95, 0.0f);
    _49 = _43 * RD_Buffer_S1_B1_Data_m20.xyz;
    _49 = (_49 * RD_Buffer_S1_B1_Data_m21.xxx) + (-_43);
    _43 = (float3(RD_Buffer_S1_B1_Data_m19, RD_Buffer_S1_B1_Data_m19, RD_Buffer_S1_B1_Data_m19) * _49) + _43;
    _95 = RD_Buffer_S1_B1_Data_m84;
    _95 = clamp(_95, 0.0f, 1.0f);
    _49.x = dot(_43, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f));
    _49 = (-_43) + _49.xxx;
    _43 = (_95.xxx * _49) + _43;
    _95 = RD_Buffer_S1_B1_Data_m34 * RD_Buffer_S1_B1_Data_m58;
    _49.x = (-_23) + 1.0f;
    _95 *= _49.x;
    _49 = (-_43) + RD_Buffer_S1_B1_Data_m33.xyz;
    float3 _2438 = (_95.xxx * _49) + _43;
    _26 = float4(_2438.x, _2438.y, _2438.z, _26.w);
}

void frag_main()
{
    float3 _2474 = 0.0f.xxx;
    _127();
    if (_2 != 0u)
    {
        _2469 = _2452[((uint(gl_FragCoord.x) & 1u) << 1u) | (uint(gl_FragCoord.y) & 1u)];
        _2473 = (_2 >> 0u) & 3u;
        switch (_2473)
        {
            case 1u:
            {
                _2474 = (_2469 * 2.0f).xxx;
                _2477 = 15.0f.xxx;
                break;
            }
            case 2u:
            {
                _2474 = _2469.xxx;
                _2477 = 31.0f.xxx;
                break;
            }
            case 3u:
            {
                _2474 = float3(_2469, _2469 * 0.5f, _2469);
                _2477 = float3(31.0f, 63.0f, 31.0f);
                break;
            }
        }
        float3 _2502 = _26.xyz + _2474;
        _26 = float4(_2502.x, _2502.y, _2502.z, _26.w);
        float3 _2511 = round(_26.xyz * _2477) / _2477;
        _26 = float4(_2511.x, _2511.y, _2511.z, _26.w);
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
    _19 = stage_input._19;
    _20 = stage_input._20;
    _21 = stage_input._21;
    _23 = stage_input._23;
    _24 = stage_input._24;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output._26 = _26;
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
    float4 _19 : TEXCOORD1;
    float4 _20 : TEXCOORD2;
    float4 _21 : TEXCOORD3;
    float4 _24 : TEXCOORD4;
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
    output._19 = input.source1.xyzw;
    output._20 = input.source2.xyzw;
    output._21 = input.source3.xyzw;
    output._24 = input.source4.xyzw;
    output._23 = input.source5.x;
    output.rdOriginalClip = input.captureClip;
#if defined(RD_CAPTURE)
    output.positionCS = RDCapturePosition(input.captureClip);
#else
    output.positionCS = TransformObjectToHClip(input.positionOS);
#endif
    return output;
}
