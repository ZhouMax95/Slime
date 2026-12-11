// Frame 8161, EID 542, fragment resource 24886. Generated from captured SPIR-V.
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

static const float _2698[4] = { -0.01171875f, 0.00390625f, 0.01171875f, -0.00390625f };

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
static float4 _26;
static float4 _28;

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
    float4 _26 : TEXCOORD5;
    float _24 : TEXCOORD6;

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
#define RD_Buffer_S1_B1_Data_m60 (RDSceneMainDirection())
#endif
static float3 _31;
static float4 _33;
static float3 _34;
static float4 _35;
static float3 _36;
static float3 _37;
static float _39;
static bool2 _43;
static float3 _44;
static float4 _45;
static float3 _46;
static float4 _47;
static float2 _50;
static float4 _51;
static float3 _52;
static float _53;
static float4 _54;
static bool4 _57;
static float3 _58;
static float3 _59;
static float3 _60;
static float3 _61;
static float3 _62;
static float3 _63;
static float3 _64;
static float3 _65;
static float3 _66;
static float3 _67;
static int _70;
static bool3 _73;
static float3 _74;
static float3 _75;
static bool3 _76;
static float _77;
static float3 _78;
static float _79;
static float3 _80;
static float3 _81;
static float _82;
static int _83;
static bool _85;
static float2 _86;
static float2 _87;
static float _88;
static bool2 _89;
static float _90;
static float _91;
static float _92;
static int _93;
static bool _94;
static float _95;
static bool _96;
static float _97;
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
static float _2715;
static uint _2719;
static float3 _2723 = 255.0f.xxx;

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
    int _1986 = 0;
    float2 _145 = (_19.xy * RD_Buffer_S1_B1_Data_m35.xy) + RD_Buffer_S1_B1_Data_m35.zw;
    _31 = float3(_145.x, _145.y, _31.z);
    float3 _152 = _RD_Tex_S2_B0.Sample(sampler_RD_Tex_S2_B0, _31.xy).xyz;
    _33 = float4(_152.x, _152.y, _152.z, _33.w);
    _31 = (_33.xyz * 2.0f.xxx) + (-1.0f).xxx;
    float2 _172 = _31.xy * float2(RD_Buffer_S1_B1_Data_m34, RD_Buffer_S1_B1_Data_m34);
    _31 = float3(_172.x, _172.y, _31.z);
    _34.x = dot(_20.xyz, _31);
    _34.y = dot(_21.xyz, _31);
    _34.z = dot(_22.xyz, _31);
    _31.x = dot(_34, _34);
    _31.x = rsqrt(_31.x);
    _31 = _31.xxx * _34;
    _34 = (RD_Buffer_S1_B1_Data_m2.xxx * (-RD_Buffer_S1_B1_Data_m0)) + RD_Buffer_S1_B1_Data_m0;
    _36.x = _20.w;
    _36.y = _21.w;
    _36.z = _22.w;
    _37 = _34 + (-_36);
    _92 = dot(_37, _37);
    _92 = rsqrt(_92);
    _44 = _92.xxx * _37;
    _96 = 0.5f < RD_Buffer_S1_B1_Data_m43;
    if (_96)
    {
        _46 = RD_Buffer_S1_B1_Data_m15 * RD_Buffer_S1_B1_Data_m41.xyz;
        float3 _265 = ((-RD_Buffer_S1_B1_Data_m15) * RD_Buffer_S1_B1_Data_m41.xyz) + RD_Buffer_S1_B1_Data_m15;
        _47 = float4(_265.x, _265.y, _265.z, _47.w);
        _46 = (_20.www * _47.xyz) + _46;
    }
    else
    {
        _46 = RD_Buffer_S1_B1_Data_m15;
    }
    _50 = (_19.xy * RD_Buffer_S1_B1_Data_m61.xy) + RD_Buffer_S1_B1_Data_m61.zw;
    _47 = _RD_Tex_S2_B1.Sample(sampler_RD_Tex_S2_B1, _50);
    _100 = (-_47.w) + 1.0f;
    _100 = (RD_Buffer_S1_B1_Data_m55 * _100) + _47.w;
    _51 = RD_Buffer_S1_B1_Data_m56 * RD_Buffer_S1_B1_Data_m57.xxxx;
    _52 = _47.xyz * _51.xyz;
#if defined(RD_SCENE_LIGHTING)
    float3 rdSceneDiffuseColor = _52;
    float rdSceneOcclusion = 1.0;
#endif

    _100 *= _51.w;
    _95 = dot(_31, RD_Buffer_S1_B1_Data_m16);
#if defined(RD_SCENE_LIGHTING)
    float3 rdSceneNormal = _31;
#endif

    _97 = dot(_31, _44);
    _101 = _97;
    _101 = clamp(_101, 0.0f, 1.0f);
    _37 = (_37 * _92.xxx) + RD_Buffer_S1_B1_Data_m16;
    _92 = dot(_37, _37);
    _92 = rsqrt(_92);
    _37 = _92.xxx * _37;
    _92 = dot(_31, _37);
    _92 = clamp(_92, 0.0f, 1.0f);
    float4 _364 = float4(RD_Buffer_S1_B1_Data_m45, RD_Buffer_S1_B1_Data_m46, RD_Buffer_S1_B1_Data_m45, RD_Buffer_S1_B1_Data_m45);
    _43 = bool4(_364.x < float4(0.5f, 0.5f, 0.0f, 0.0f).x, _364.y < float4(0.5f, 0.5f, 0.0f, 0.0f).y, _364.z < float4(0.5f, 0.5f, 0.0f, 0.0f).z, _364.w < float4(0.5f, 0.5f, 0.0f, 0.0f).w).xy;
    _43.x = _43.y || _43.x;
    if (_43.x)
    {
        _53 = 1.0f;
    }
    if (!_43.x)
    {
        _37.x = RD_Buffer_S1_B1_Data_m1[0u].z * 0.00999999977648258209228515625f;
        _37.y = RD_Buffer_S1_B1_Data_m1[1u].z * 0.00999999977648258209228515625f;
        _37.z = RD_Buffer_S1_B1_Data_m1[2u].z * 0.00999999977648258209228515625f;
        _37 = _36 + _37;
        _44 = _37.yyy * RD_Buffer_S1_B1_Data_m44[1u].xyz;
        _44 = (RD_Buffer_S1_B1_Data_m44[0u].xyz * _37.xxx) + _44;
        _44 = (RD_Buffer_S1_B1_Data_m44[2u].xyz * _37.zzz) + _44;
        _44 += RD_Buffer_S1_B1_Data_m44[3u].xyz;
        bool2 _431 = bool4(_44.xyxx.x < 0.0f.xxxx.x, _44.xyxx.y < 0.0f.xxxx.y, _44.xyxx.z < 0.0f.xxxx.z, _44.xyxx.w < 0.0f.xxxx.w).xy;
        _57 = bool4(_431.x, _431.y, _57.z, _57.w);
        _89 = bool4(1.0f.xxxx.x < _44.xyxy.x, 1.0f.xxxx.y < _44.xyxy.y, 1.0f.xxxx.z < _44.xyxy.z, 1.0f.xxxx.w < _44.xyxy.w).xy;
        _99 = _89.x || _57.x;
        _99 = _57.y || _99;
        _99 = _89.y || _99;
        if (_99)
        {
            _78.x = 1.0f;
        }
        if (!_99)
        {
            _98 = max(_44.z, 9.9999997473787516355514526367188e-06f);
            uint _468_dummy_parameter;
            _87.x = float2(int2(spvTextureSize(_RD_Tex_S2_B5, uint(0), _468_dummy_parameter))).x;
            uint _474_dummy_parameter;
            _87.y = float2(int2(spvTextureSize(_RD_Tex_S2_B5, uint(0), _474_dummy_parameter))).y;
            _87 = 3.0f.xx / _87;
            float2 _486 = _37.yz + _37.xy;
            _37 = float3(_486.x, _486.y, _37.z);
            _37.x = dot(_37.xy, float2(12.98980045318603515625f, 78.233001708984375f));
            _37.x = sin(_37.x);
            _37.x *= 43758.546875f;
            _37.x = frac(_37.x);
            _37.x *= 6.283185482025146484375f;
            _54.x = cos(_37.x);
            _37.x = sin(_37.x);
            _58.x = -_37.x;
            _58.y = _54.x;
            _54.x = dot(_58.yx, float2(-0.94201624393463134765625f, -0.39906215667724609375f));
            _58.z = _37.x;
            _54.y = dot(_58.zy, float2(-0.94201624393463134765625f, -0.39906215667724609375f));
            float2 _549 = (_54.xy * _87) + _44.xy;
            _37 = float3(_549.x, _549.y, _37.z);
            float3 _559 = float3(_37.xy, _98);
            _39 = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _559.xy, _559.z);
            _54.x = dot(_58.yx, float2(0.94558608531951904296875f, -0.768907248973846435546875f));
            _54.y = dot(_58.zy, float2(0.94558608531951904296875f, -0.768907248973846435546875f));
            float2 _581 = (_54.xy * _87) + _44.xy;
            _74 = float3(_581.x, _581.y, _74.z);
            float3 _590 = float3(_74.xy, _98);
            _75.x = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _590.xy, _590.z);
            _37.x = _75.x + _39;
            _54.x = dot(_58.yx, float2(-0.094184100627899169921875f, -0.929388701915740966796875f));
            _54.y = dot(_58.zy, float2(-0.094184100627899169921875f, -0.929388701915740966796875f));
            float2 _618 = (_54.xy * _87) + _44.xy;
            _74 = float3(_618.x, _618.y, _74.z);
            float3 _627 = float3(_74.xy, _98);
            _75.x = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _627.xy, _627.z);
            _37.x = _75.x + _37.x;
            _54.x = dot(_58.yx, float2(0.34495937824249267578125f, 0.29387760162353515625f));
            _54.y = dot(_58.zy, float2(0.34495937824249267578125f, 0.29387760162353515625f));
            float2 _656 = (_54.xy * _87) + _44.xy;
            _74 = float3(_656.x, _656.y, _74.z);
            float3 _665 = float3(_74.xy, _98);
            _75.x = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _665.xy, _665.z);
            _37.x = _75.x + _37.x;
            _54.x = dot(_58.yx, float2(-0.91588580608367919921875f, 0.4577143192291259765625f));
            _54.y = dot(_58.zy, float2(-0.91588580608367919921875f, 0.4577143192291259765625f));
            float2 _694 = (_54.xy * _87) + _44.xy;
            _74 = float3(_694.x, _694.y, _74.z);
            float3 _703 = float3(_74.xy, _98);
            _75.x = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _703.xy, _703.z);
            _37.x = _75.x + _37.x;
            _54.x = dot(_58.yx, float2(-0.8154423236846923828125f, -0.87912464141845703125f));
            _54.y = dot(_58.zy, float2(-0.8154423236846923828125f, -0.87912464141845703125f));
            float2 _732 = (_54.xy * _87) + _44.xy;
            _74 = float3(_732.x, _732.y, _74.z);
            float3 _741 = float3(_74.xy, _98);
            _75.x = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _741.xy, _741.z);
            _37.x = _75.x + _37.x;
            _54.x = dot(_58.yx, float2(-0.38277542591094970703125f, 0.2767684459686279296875f));
            _54.y = dot(_58.zy, float2(-0.38277542591094970703125f, 0.2767684459686279296875f));
            float2 _770 = (_54.xy * _87) + _44.xy;
            _74 = float3(_770.x, _770.y, _74.z);
            float3 _779 = float3(_74.xy, _98);
            _75.x = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _779.xy, _779.z);
            _37.x = _75.x + _37.x;
            _54.x = dot(_58.yx, float2(0.9748439788818359375f, 0.7564837932586669921875f));
            _54.y = dot(_58.zy, float2(0.9748439788818359375f, 0.7564837932586669921875f));
            float2 _808 = (_54.xy * _87) + _44.xy;
            _74 = float3(_808.x, _808.y, _74.z);
            float3 _817 = float3(_74.xy, _98);
            _75.x = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _817.xy, _817.z);
            _37.x = _75.x + _37.x;
            _54.x = dot(_58.yx, float2(0.4432332515716552734375f, -0.9751155376434326171875f));
            _54.y = dot(_58.zy, float2(0.4432332515716552734375f, -0.9751155376434326171875f));
            float2 _846 = (_54.xy * _87) + _44.xy;
            _74 = float3(_846.x, _846.y, _74.z);
            float3 _855 = float3(_74.xy, _98);
            _75.x = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _855.xy, _855.z);
            _37.x = _75.x + _37.x;
            _54.x = dot(_58.yx, float2(0.5374298095703125f, -0.473734200000762939453125f));
            _54.y = dot(_58.zy, float2(0.5374298095703125f, -0.473734200000762939453125f));
            float2 _884 = (_54.xy * _87) + _44.xy;
            _74 = float3(_884.x, _884.y, _74.z);
            float3 _893 = float3(_74.xy, _98);
            _75.x = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _893.xy, _893.z);
            _37.x = _75.x + _37.x;
            _54.x = dot(_58.yx, float2(-0.2649691104888916015625f, -0.418930232524871826171875f));
            _54.y = dot(_58.zy, float2(-0.2649691104888916015625f, -0.418930232524871826171875f));
            float2 _922 = (_54.xy * _87) + _44.xy;
            _74 = float3(_922.x, _922.y, _74.z);
            float3 _931 = float3(_74.xy, _98);
            _75.x = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _931.xy, _931.z);
            _37.x = _75.x + _37.x;
            _54.x = dot(_58.yx, float2(0.79197514057159423828125f, 0.19090187549591064453125f));
            _54.y = dot(_58.zy, float2(0.79197514057159423828125f, 0.19090187549591064453125f));
            float2 _960 = (_54.xy * _87) + _44.xy;
            _74 = float3(_960.x, _960.y, _74.z);
            float3 _969 = float3(_74.xy, _98);
            _75.x = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _969.xy, _969.z);
            _37.x = _75.x + _37.x;
            _54.x = dot(_58.yx, float2(-0.24188840389251708984375f, 0.997065067291259765625f));
            _54.y = dot(_58.zy, float2(-0.24188840389251708984375f, 0.997065067291259765625f));
            float2 _998 = (_54.xy * _87) + _44.xy;
            _74 = float3(_998.x, _998.y, _74.z);
            float3 _1007 = float3(_74.xy, _98);
            _75.x = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _1007.xy, _1007.z);
            _37.x = _75.x + _37.x;
            _54.x = dot(_58.yx, float2(-0.8140995502471923828125f, 0.91437590122222900390625f));
            _54.y = dot(_58.zy, float2(-0.8140995502471923828125f, 0.91437590122222900390625f));
            float2 _1036 = (_54.xy * _87) + _44.xy;
            _74 = float3(_1036.x, _1036.y, _74.z);
            float3 _1045 = float3(_74.xy, _98);
            _75.x = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _1045.xy, _1045.z);
            _37.x = _75.x + _37.x;
            _54.x = dot(_58.yx, float2(0.1998412609100341796875f, 0.786413669586181640625f));
            _54.y = dot(_58.zy, float2(0.1998412609100341796875f, 0.786413669586181640625f));
            float2 _1074 = (_54.xy * _87) + _44.xy;
            _74 = float3(_1074.x, _1074.y, _74.z);
            float3 _1083 = float3(_74.xy, _98);
            _75.x = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _1083.xy, _1083.z);
            _37.x = _75.x + _37.x;
            _54.x = dot(_58.yx, float2(0.14383161067962646484375f, -0.141007900238037109375f));
            _54.y = dot(_58.zy, float2(0.14383161067962646484375f, -0.141007900238037109375f));
            float2 _1112 = (_54.xy * _87) + _44.xy;
            _74 = float3(_1112.x, _1112.y, _74.z);
            float3 _1121 = float3(_74.xy, _98);
            _75.x = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _1121.xy, _1121.z);
            _37.x = _75.x + _37.x;
            _78.x = _37.x * 0.0625f;
        }
        _88 = (-_78.x) + 1.0f;
        _53 = (RD_Buffer_S1_B1_Data_m42 * _88) + _78.x;
    }
    _95 *= _53;
    _37.x = (_95 * 0.5f) + 0.5f;
    _86 = (_19.xy * RD_Buffer_S1_B1_Data_m62.xy) + RD_Buffer_S1_B1_Data_m62.zw;
    _45 = _RD_Tex_S2_B2.Sample(sampler_RD_Tex_S2_B2, _86);
    _53 = (-_45.y) + _47.w;
    _53 = (RD_Buffer_S1_B1_Data_m55 * _53) + _45.y;
    float4 _1197 = float4(RD_Buffer_S1_B1_Data_m51, RD_Buffer_S1_B1_Data_m52, RD_Buffer_S1_B1_Data_m49, RD_Buffer_S1_B1_Data_m51);
    bool3 _1199 = bool4(float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).x < _1197.x, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).y < _1197.y, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).z < _1197.z, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).w < _1197.w).xyz;
    _57 = bool4(_1199.x, _1199.y, _1199.z, _57.w);
    if (_57.x)
    {
        _37.y = 0.5f;
        _75 = _RD_Tex_S2_B3.Sample(sampler_RD_Tex_S2_B3, _37.xy).xyz;
        _78 = _75 * _52;
        _59 = RD_Buffer_S1_B1_Data_m77.xxx * RD_Buffer_S1_B1_Data_m79;
        _78 = (_78 * _59) + (-_52);
        _78 = (float3(RD_Buffer_S1_B1_Data_m78, RD_Buffer_S1_B1_Data_m78, RD_Buffer_S1_B1_Data_m78) * _78) + _52;
    }
    else
    {
        _78 = _52;
    }
    _59 = _78 * RD_Buffer_S1_B1_Data_m69;
    _60 = _78 * RD_Buffer_S1_B1_Data_m67;
    _61 = _78 * RD_Buffer_S1_B1_Data_m68;
    _102 = _57.y ? RD_Buffer_S1_B1_Data_m14 : RD_Buffer_S1_B1_Data_m9;
    bool3 _1269 = _57.y.xxx;
    _62 = float3(_1269.x ? RD_Buffer_S1_B1_Data_m10.x : RD_Buffer_S1_B1_Data_m5.x, _1269.y ? RD_Buffer_S1_B1_Data_m10.y : RD_Buffer_S1_B1_Data_m5.y, _1269.z ? RD_Buffer_S1_B1_Data_m10.z : RD_Buffer_S1_B1_Data_m5.z);
    _59 *= _62;
    bool3 _1282 = _57.y.xxx;
    _62 = float3(_1282.x ? RD_Buffer_S1_B1_Data_m11.x : RD_Buffer_S1_B1_Data_m6.x, _1282.y ? RD_Buffer_S1_B1_Data_m11.y : RD_Buffer_S1_B1_Data_m6.y, _1282.z ? RD_Buffer_S1_B1_Data_m11.z : RD_Buffer_S1_B1_Data_m6.z);
    _63 = _60 * _62;
    bool3 _1295 = _57.y.xxx;
    _64 = float3(_1295.x ? RD_Buffer_S1_B1_Data_m12.x : RD_Buffer_S1_B1_Data_m7.x, _1295.y ? RD_Buffer_S1_B1_Data_m12.y : RD_Buffer_S1_B1_Data_m7.y, _1295.z ? RD_Buffer_S1_B1_Data_m12.z : RD_Buffer_S1_B1_Data_m7.z);
    _103 = (-_53) + 1.5f;
    _103 = floor(_103);
    _103 = (-_103) + 1.0f;
    _104 = _53 * 0.5f;
    float2 _1323 = (_53.xx * float2(1.2000000476837158203125f, 1.25f)) + float2(-0.100000001490116119384765625f, -0.119999997317790985107421875f);
    _65 = float3(_1323.x, _1323.y, _65.z);
    _105 = (-_65.y) + _65.x;
    _103 = (_103 * _105) + _65.y;
    _103 = _37.x + _103;
    _103 = (_103 * 0.5f) + 1.0f;
    _103 += (-RD_Buffer_S1_B1_Data_m65);
    float4 _1362 = float4(RD_Buffer_S1_B1_Data_m53, RD_Buffer_S1_B1_Data_m54, RD_Buffer_S1_B1_Data_m53, RD_Buffer_S1_B1_Data_m53);
    bool2 _1364 = bool4(float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).x < _1362.x, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).y < _1362.y, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).z < _1362.z, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).w < _1362.w).xy;
    _76 = bool3(_1364.x, _1364.y, _76.z);
    _105 = _103 + (-1.0f);
    _105 = max(_105, -RD_Buffer_S1_B1_Data_m76);
    _105 = min(_105, RD_Buffer_S1_B1_Data_m76);
    _105 += RD_Buffer_S1_B1_Data_m76;
    _106 = RD_Buffer_S1_B1_Data_m76 + RD_Buffer_S1_B1_Data_m76;
    _105 /= _106;
    _105 = (-_105) + 1.0f;
    _103 = floor(_103);
    _103 = (-_103) + 1.0f;
    _103 = _76.x ? _105 : _103;
    _58 = _26.xyz / _26.www;
    _58 = (_58 * 0.5f.xxx) + 0.5f.xxx;
    bool2 _1417 = bool4(_58.xxyy.x >= float4(0.100000001490116119384765625f, 0.0f, 0.100000001490116119384765625f, 0.100000001490116119384765625f).x, _58.xxyy.y >= float4(0.100000001490116119384765625f, 0.0f, 0.100000001490116119384765625f, 0.100000001490116119384765625f).y, _58.xxyy.z >= float4(0.100000001490116119384765625f, 0.0f, 0.100000001490116119384765625f, 0.100000001490116119384765625f).z, _58.xxyy.w >= float4(0.100000001490116119384765625f, 0.0f, 0.100000001490116119384765625f, 0.100000001490116119384765625f).w).xz;
    _76 = bool3(_1417.x, _76.y, _1417.y);
    _74.x = float(_76.x);
    _74.z = float(_76.z);
    bool2 _1433 = bool4(float4(0.89999997615814208984375f, 0.0f, 0.0f, 0.89999997615814208984375f).x >= _58.xxxy.x, float4(0.89999997615814208984375f, 0.0f, 0.0f, 0.89999997615814208984375f).y >= _58.xxxy.y, float4(0.89999997615814208984375f, 0.0f, 0.0f, 0.89999997615814208984375f).z >= _58.xxxy.z, float4(0.89999997615814208984375f, 0.0f, 0.0f, 0.89999997615814208984375f).w >= _58.xxxy.w).xw;
    _57 = bool4(_1433.x, _57.y, _57.z, _1433.y);
    _54.x = float(_57.x);
    _54.w = float(_57.w);
    _95 = _74.x * _54.x;
    _95 = _74.z * _95;
    _74.x = dot(_31, RD_Buffer_S1_B1_Data_m38);
    _74.x = ((-_74.x) * _74.x) + 1.0f;
    _74.x = sqrt(_74.x);
    _74.x = (RD_Buffer_S1_B1_Data_m37 * _74.x) + RD_Buffer_S1_B1_Data_m36;
    _74.x = (-_74.x) + _58.z;
    _74.x = min(_74.x, 0.99800002574920654296875f);
    _47 = _RD_Tex_S2_B4.Sample(sampler_RD_Tex_S2_B4, _58.xy);
    _98 = dot(_47, float4(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f, 6.0308629201699659461155533790588e-08f));
    _76.x = _98 >= _74.x;
    _95 = ((-_95) * _54.w) + 1.0f;
#if defined(RD_SCENE_LIGHTING)
    _95 = RDSceneMainShadow();
#else
    _95 = _76.x ? 1.0f : _95;
#endif
    _103 += (-1.0f);
    _103 = (_95 * _103) + 1.0f;
    _105 = _102 * _103;
    _106 = _105;
    _106 = clamp(_106, 0.0f, 1.0f);
    _106 = (_106 * (-RD_Buffer_S1_B1_Data_m4)) + RD_Buffer_S1_B1_Data_m4;
    _60 = (_60 * _62) + (-_59);
    _60 = (_105.xxx * _60) + _59;
    _62.x = _37.x + _53;
    _62.x = (_62.x * 0.5f) + 1.0f;
    _62.x += (-RD_Buffer_S1_B1_Data_m66);
    _62.x = floor(_62.x);
    _62.x = (-_62.x) + 1.0f;
    _62.x = _102 * _62.x;
    _61 = (_61 * _64) + (-_63);
    _61 = (_62.xxx * _61) + _63;
    _62.x = _53 + 0.89999997615814208984375f;
    _62.x = floor(_62.x);
    _62.x = (-_62.x) + 1.0f;
    _81.x = _102 * _62.x;
    _61 = (-_60) + _61;
    _60 = (_81.xxx * _61) + _60;
    _92 = max(_92, 9.9999997473787516355514526367188e-05f);
    _61.x = (_92 * (-2.0f)) + 1.0f;
    _61.x = (RD_Buffer_S1_B1_Data_m48 * _61.x) + _92;
    _61.x = log2(_61.x);
    _61.x *= RD_Buffer_S1_B1_Data_m72;
    _61.x = exp2(_61.x);
    _61.x = _45.x + _61.x;
    _79 = RD_Buffer_S1_B1_Data_m75 + 1.0f;
    _61.x = (-_79) + _61.x;
    _61.x /= RD_Buffer_S1_B1_Data_m75;
    _61.x = clamp(_61.x, 0.0f, 1.0f);
    _94 = 0.100000001490116119384765625f < RD_Buffer_S1_B1_Data_m47;
    _79 = log2(_101);
    _79 *= RD_Buffer_S1_B1_Data_m70;
    _79 = exp2(_79);
    _90 = 1.0f / RD_Buffer_S1_B1_Data_m71;
    _79 = _90 * _79;
    _79 = clamp(_79, 0.0f, 1.0f);
    _90 = (_79 * (-2.0f)) + 3.0f;
    _79 *= _79;
    _79 *= _90;
    _79 = min(_79, 1.0f);
    _79 *= _61.x;
    _61.x = _94 ? _79 : _61.x;
    _79 = _45.z * RD_Buffer_S1_B1_Data_m73;
    _78 *= _79.xxx;
    _78 *= RD_Buffer_S1_B1_Data_m74;
    _102 = (_103 * _102) + _81.x;
    _94 = _102 >= 9.9999997473787516355514526367188e-05f;
    _102 = float(_94);
    _103 = (_61.x * RD_Buffer_S1_B1_Data_m58) + (-_61.x);
    _102 = (_102 * _103) + _61.x;
    _102 = _76.y ? _102 : _61.x;
    _78 *= _102.xxx;
    _60 = (_78 * RD_Buffer_S1_B1_Data_m3) + _60;
    if (_57.z)
    {
        _92 = dot(_31, RD_Buffer_S1_B1_Data_m60);
        _92 = clamp(_92, 0.0f, 1.0f);
        _102 = (-_101) + 1.0f;
        _102 += (-RD_Buffer_S1_B1_Data_m81);
        _103 = RD_Buffer_S1_B1_Data_m80 + (-RD_Buffer_S1_B1_Data_m81);
        _103 = 1.0f / _103;
        _102 *= _103;
        _102 = clamp(_102, 0.0f, 1.0f);
        _103 = _102 * _102;
        _102 = (_102 * (-2.0f)) + 3.0f;
        _102 *= _103;
        _103 = _97 + RD_Buffer_S1_B1_Data_m84;
        _96 = _103 >= 0.0f;
        _37.x = _102 * RD_Buffer_S1_B1_Data_m82;
        _37 = _37.xxx * RD_Buffer_S1_B1_Data_m83;
        bool3 _1843 = _96.xxx;
        _61 = float3(_1843.x ? _37.x : 0.0f.xxx.x, _1843.y ? _37.y : 0.0f.xxx.y, _1843.z ? _37.z : 0.0f.xxx.z);
        bool3 _1849 = _57.y.xxx;
        _81 = float3(_1849.x ? RD_Buffer_S1_B1_Data_m13.x : RD_Buffer_S1_B1_Data_m8.x, _1849.y ? RD_Buffer_S1_B1_Data_m13.y : RD_Buffer_S1_B1_Data_m8.y, _1849.z ? RD_Buffer_S1_B1_Data_m13.z : RD_Buffer_S1_B1_Data_m8.z);
        _61 *= _81;
        _61 *= _25.www;
        _34 = (-_34) + _36;
        _34.x = dot(_34, _34);
        _66.x = (-RD_Buffer_S1_B1_Data_m85) + RD_Buffer_S1_B1_Data_m86;
        _34.x += (-RD_Buffer_S1_B1_Data_m85);
        _66.x = 1.0f / _66.x;
        _34.x = _66.x * _34.x;
        _34.x = clamp(_34.x, 0.0f, 1.0f);
        _66.x = (_34.x * (-2.0f)) + 3.0f;
        _34.x *= _34.x;
        _34.x *= _66.x;
        _34.x = (RD_Buffer_S1_B1_Data_m59 * (-_34.x)) + 1.0f;
        _66.x = (-_34.x) + 1.0f;
        _34.x = (RD_Buffer_S1_B1_Data_m50 * _66.x) + _34.x;
        _92 *= _34.x;
        _34 = (_92.xxx * _61) + _60;
        bool3 _1959 = ((gl_FrontFacing ? 4294967295u : 0u) != 0u).xxx;
        _60 = float3(_1959.x ? _34.x : _60.x, _1959.y ? _34.y : _60.y, _1959.z ? _34.z : _60.z);
    }
    _61 = _46 * _60;
    _78 = (_78 * RD_Buffer_S1_B1_Data_m3) + _59;
#if defined(RD_SCENE_LIGHTING)
    _92 = 0.0;
#else
    _92 = min(RD_Buffer_S1_B1_Data_m33, 3.0f);
#endif
    _93 = int(_92);
    _101 = (-_101) + 1.0f;
    _101 = log2(_101);
    _59.x = 0.0f;
    _59.y = 0.0f;
    _59.z = 0.0f;
    for (; _1986 < _93; _1986++)
    {
        _73.x = 0.100000001490116119384765625f < RD_Buffer_S1_B1_Data_m27[_1986].w;
        if (_73.x)
        {
            _73 = bool4(0.0f.xxxx.x == RD_Buffer_S1_B1_Data_m25[_1986].xyzz.x, 0.0f.xxxx.y == RD_Buffer_S1_B1_Data_m25[_1986].xyzz.y, 0.0f.xxxx.z == RD_Buffer_S1_B1_Data_m25[_1986].xyzz.z, 0.0f.xxxx.w == RD_Buffer_S1_B1_Data_m25[_1986].xyzz.w).xyz;
            _73.x = _73.y && _73.x;
            _73.x = _73.z && _73.x;
            int _2031 = int(_73.x) * (-1);
            _83 = _123(_2031);
            _96 = 0.0f < RD_Buffer_S1_B1_Data_m29[_1986].w;
            _83 = int((uint(_96) * 4294967295u) | uint(_83));
            if (_83 != 0)
            {
                _37 = (RD_Buffer_S1_B1_Data_m2.xxx * (-RD_Buffer_S1_B1_Data_m0)) + RD_Buffer_S1_B1_Data_m26[_1986].xyz;
                float4 _2068 = RD_Buffer_S1_B1_Data_m30[_1986].w.xxxx;
                _85 = any(bool4(0.0f.xxxx.x != _2068.x, 0.0f.xxxx.y != _2068.y, 0.0f.xxxx.z != _2068.z, 0.0f.xxxx.w != _2068.w));
                _37 = (-_36) + _37;
                _102 = dot(_37, _37);
                _103 = sqrt(_102);
                _81.x = max(9.9999997473787516355514526367188e-06f, RD_Buffer_S1_B1_Data_m26[_1986].w);
                _103 /= _81.x;
                _103 = min(_103, 1.0f);
                _103 = (-_103) + 1.0f;
                _102 = rsqrt(_102);
                _81 = _37 * _102.xxx;
                _43.x = 0.5f < RD_Buffer_S1_B1_Data_m31[_1986].w;
                if (_43.x)
                {
                    _102 = dot(RD_Buffer_S1_B1_Data_m31[_1986].xyz, _81);
                    _43.x = _102 >= RD_Buffer_S1_B1_Data_m32[_1986].x;
                    if (_43.x)
                    {
                        _63.x = 1.0f;
                    }
                    else
                    {
                        _43.x = RD_Buffer_S1_B1_Data_m32[_1986].y >= _102;
                        _102 += (-RD_Buffer_S1_B1_Data_m32[_1986].y);
                        _63.y = (-RD_Buffer_S1_B1_Data_m32[_1986].y) + RD_Buffer_S1_B1_Data_m32[_1986].x;
                        _102 /= _63.y;
                        _102 *= _102;
                        _63.x = _43.x ? 0.0f : _102;
                    }
                }
                else
                {
                    _63.x = 1.0f;
                }
                _102 = _103 * _63.x;
                _37.x = dot(_81, _31);
                _37.x = clamp(_37.x, 0.0f, 1.0f);
                if (_85)
                {
                    _85 = _37.x >= 0.0500000007450580596923828125f;
                    _103 = float(_85);
                }
                else
                {
                    _103 = 1.0f;
                }
                _39 = _37.x;
            }
            else
            {
                _102 = 0.0f;
                _103 = 1.0f;
                _39 = 1.0f;
            }
            if (!_73.x)
            {
                _81.x = _39 + (-RD_Buffer_S1_B1_Data_m28[_1986].x);
                _91 = 1.0f / RD_Buffer_S1_B1_Data_m28[_1986].y;
                _81.x = _91 * _81.x;
                _81.x = clamp(_81.x, 0.0f, 1.0f);
                _91 = (_81.x * (-2.0f)) + 3.0f;
                _81.x *= _81.x;
                _81.x = (_91 * _81.x) + _104;
                _81.x = clamp(_81.x, 0.0f, 1.0f);
                _63 = RD_Buffer_S1_B1_Data_m25[_1986].xyz + (-RD_Buffer_S1_B1_Data_m27[_1986].xyz);
                _81 = (_81.xxx * _63) + RD_Buffer_S1_B1_Data_m27[_1986].xyz;
                _63 = (-_81) + RD_Buffer_S1_B1_Data_m27[_1986].xyz;
                _81 = (_62.xxx * _63) + _81;
                _81 = _78 * _81;
                _80 = _81;
            }
            else
            {
                _80.x = 0.0f;
                _80.y = 0.0f;
                _80.z = 0.0f;
            }
            _70 = _96 ? int(gl_FrontFacing ? 4294967295u : 0u) : 0;
            if (_70 != 0)
            {
                _63.x = max(1.0f, RD_Buffer_S1_B1_Data_m28[_1986].z);
                _63.x = _101 * _63.x;
                _63.x = exp2(_63.x);
                _63.x += (-0.5f);
                _82 = 1.0f / RD_Buffer_S1_B1_Data_m28[_1986].w;
                _63.x = _82 * _63.x;
                _63.x = clamp(_63.x, 0.0f, 1.0f);
                _82 = (_63.x * (-2.0f)) + 3.0f;
                _63.x *= _63.x;
                _63.x *= _82;
                _63 = _63.xxx * RD_Buffer_S1_B1_Data_m29[_1986].xyz;
                _63 *= RD_Buffer_S1_B1_Data_m29[_1986].www;
                _63 = _103.xxx * _63;
                _80 = (_63 * _53.xxx) + _80;
            }
            _66 = _102.xxx * _80;
            _67 = _66;
        }
        else
        {
            _44 = (RD_Buffer_S1_B1_Data_m2.xxx * (-RD_Buffer_S1_B1_Data_m0)) + RD_Buffer_S1_B1_Data_m26[_1986].xyz;
            bool3 _2376 = bool4(0.0f.xxxx.x == RD_Buffer_S1_B1_Data_m25[_1986].xyzx.x, 0.0f.xxxx.y == RD_Buffer_S1_B1_Data_m25[_1986].xyzx.y, 0.0f.xxxx.z == RD_Buffer_S1_B1_Data_m25[_1986].xyzx.z, 0.0f.xxxx.w == RD_Buffer_S1_B1_Data_m25[_1986].xyzx.w).xyz;
            _57 = bool4(_2376.x, _2376.y, _2376.z, _57.w);
            _57.x = _57.y && _57.x;
            _57.x = _57.z && _57.x;
            if (_57.x)
            {
                _63.x = 0.0f;
                _63.y = 0.0f;
                _63.z = 0.0f;
            }
            _44 = (-_36) + _44;
            _102 = dot(_44, _44);
            _103 = sqrt(_102);
            _102 = rsqrt(_102);
            _64 = _44 * _102.xxx;
            _107 = _103 + 1.0f;
            _107 += (-RD_Buffer_S1_B1_Data_m25[_1986].w);
            _107 = max(_107, 9.9999997473787516355514526367188e-06f);
            _107 = 1.0f / _107;
            _107 = min(_107, 1.0f);
            _65.x = max(9.9999997473787516355514526367188e-06f, RD_Buffer_S1_B1_Data_m26[_1986].w);
            _103 /= _65.x;
            _103 = min(_103, 1.0f);
            _103 = (-_103) + 1.0f;
            _65 = (_44 * _102.xxx) + (-_31);
            _65 = (_107.xxx * _65) + _31;
            _102 = dot(_64, _65);
            _102 = clamp(_102, 0.0f, 1.0f);
            _102 = _103 * _102;
            _64 = _102.xxx * RD_Buffer_S1_B1_Data_m25[_1986].xyz;
            bool3 _2471 = _57.x.xxx;
            _63 = float3(_2471.x ? _63.x : _64.x, _2471.y ? _63.y : _64.y, _2471.z ? _63.z : _64.z);
            _67 = _61 * _63;
        }
        _59 = _67 + _59;
    }
    float3 _2487 = (_60 * _46) + _59;
#if defined(RD_SCENE_LIGHTING)
    _2487 += RDSceneDiffuse(rdSceneNormal, rdSceneDiffuseColor, rdSceneOcclusion);
#endif

    _33 = float4(_2487.x, _2487.y, _2487.z, _33.w);
    _46.x = _106 + 1.0f;
    _46.x *= _100;
    _33.w = _46.x * RD_Buffer_S1_B1_Data_m20;
    _46 = _52 * RD_Buffer_S1_B1_Data_m18.xxx;
    _46 *= float3(RD_Buffer_S1_B1_Data_m19.x, RD_Buffer_S1_B1_Data_m19.y, RD_Buffer_S1_B1_Data_m19.z);
    float3 _2524 = _45.www * _46;
    _35 = float4(_2524.x, _2524.y, _2524.z, _35.w);
    _46.x = (-RD_Buffer_S1_B1_Data_m20) + RD_Buffer_S1_B1_Data_m21;
    _35.w = (_46.x * _45.w) + RD_Buffer_S1_B1_Data_m20;
    _33 += _35;
    _46.x = (-abs(_97)) + 1.0f;
    _46.x = max(_46.x, 0.001000000047497451305389404296875f);
    _46.x = log2(_46.x);
    _46.x *= RD_Buffer_S1_B1_Data_m88;
    _46.x = exp2(_46.x);
    _46 = _46.xxx * RD_Buffer_S1_B1_Data_m87.xyz;
    _46 = (float3(RD_Buffer_S1_B1_Data_m89, RD_Buffer_S1_B1_Data_m89, RD_Buffer_S1_B1_Data_m89) * _46) + _33.xyz;
    _52 = RD_Buffer_S1_B1_Data_m17 * RD_Buffer_S1_B1_Data_m63.xyz;
    _46 *= _52;
    _33.w = max(_33.w, 0.0f);
    _52 = _46 * RD_Buffer_S1_B1_Data_m23.xyz;
    _52 = (_52 * RD_Buffer_S1_B1_Data_m24.xxx) + (-_46);
    _46 = (float3(RD_Buffer_S1_B1_Data_m22, RD_Buffer_S1_B1_Data_m22, RD_Buffer_S1_B1_Data_m22) * _52) + _46;
    _100 = RD_Buffer_S1_B1_Data_m90;
    _100 = clamp(_100, 0.0f, 1.0f);
    _52.x = dot(_46, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f));
    _52 = (-_46) + _52.xxx;
    float3 _2656 = (_100.xxx * _52) + _46;
    _33 = float4(_2656.x, _2656.y, _2656.z, _33.w);
    _46.x = RD_Buffer_S1_B1_Data_m40 * RD_Buffer_S1_B1_Data_m64;
    _77 = (-_24) + 1.0f;
    _46.x = _77 * _46.x;
    _35 = (-_33) + RD_Buffer_S1_B1_Data_m39;
    _28 = (_46.xxxx * _35) + _33;
}

void frag_main()
{
    float3 _2720 = 0.0f.xxx;
    _132();
    if (_2 != 0u)
    {
        _2715 = _2698[((uint(gl_FragCoord.x) & 1u) << 1u) | (uint(gl_FragCoord.y) & 1u)];
        _2719 = (_2 >> 0u) & 3u;
        switch (_2719)
        {
            case 1u:
            {
                _2720 = (_2715 * 2.0f).xxx;
                _2723 = 15.0f.xxx;
                break;
            }
            case 2u:
            {
                _2720 = _2715.xxx;
                _2723 = 31.0f.xxx;
                break;
            }
            case 3u:
            {
                _2720 = float3(_2715, _2715 * 0.5f, _2715);
                _2723 = float3(31.0f, 63.0f, 31.0f);
                break;
            }
        }
        float3 _2748 = _28.xyz + _2720;
        _28 = float4(_2748.x, _2748.y, _2748.z, _28.w);
        float3 _2757 = round(_28.xyz * _2723) / _2723;
        _28 = float4(_2757.x, _2757.y, _2757.z, _28.w);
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
    float4 source6 : TEXCOORD6;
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
    float4 _26 : TEXCOORD5;
    float _24 : TEXCOORD6;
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
    output._26 = input.source5.xyzw;
    output._24 = input.source6.x;
    output.rdOriginalClip = input.captureClip;
#if defined(RD_CAPTURE)
    output.positionCS = RDCapturePosition(input.captureClip);
#else
    output.positionCS = TransformObjectToHClip(input.positionOS);
#endif
    return output;
}
