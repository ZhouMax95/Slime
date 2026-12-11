// Frame 8161, EID 512, fragment resource 75218. Generated from captured SPIR-V.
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

static const float _2579[4] = { -0.01171875f, 0.00390625f, 0.01171875f, -0.00390625f };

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
SamplerComparisonState sampler_RD_Tex_S2_B5;

static float4 gl_FragCoord;
static bool gl_FrontFacing;
static float4 _18;
static float3 _21;
static float _23;
static float4 _24;
static float4 _25;
static float4 _27;

struct SPIRV_Cross_Input
{
#if defined(RD_SCENE_LIGHTING)
    float3 rdPositionWS : TEXCOORD14;
#endif
    float4 _18 : TEXCOORD0;
    float4 _24 : TEXCOORD1;
    float4 _25 : TEXCOORD2;
    float3 _21 : TEXCOORD3;
    float _23 : TEXCOORD4;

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
#define RD_Buffer_S1_B1_Data_m58 (RDSceneMainDirection())
#endif
static float3 _29;
static float4 _31;
static float3 _32;
static float4 _33;
static float3 _34;
static float _36;
static bool2 _40;
static float3 _41;
static float4 _42;
static float3 _43;
static float4 _44;
static float2 _47;
static float4 _48;
static float3 _49;
static float _50;
static float4 _51;
static bool4 _54;
static float3 _55;
static float3 _56;
static float3 _57;
static bool2 _58;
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
static float2 _74;
static float _75;
static bool2 _76;
static float _77;
static float _78;
static float3 _79;
static float _80;
static float3 _81;
static float3 _82;
static float _83;
static int _84;
static bool _86;
static float _87;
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
static bool _98;
static float _99;
static float _100;
static float _101;
static float _102;
static float _103;
static float _104;
static float _105;
static float _106;
static float _2596;
static uint _2600;
static float3 _2604 = 255.0f.xxx;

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
    int _1865 = 0;
    _29.x = dot(_21, _21);
    _29.x = rsqrt(_29.x);
    _29 = _29.xxx * _21;
    _32 = (RD_Buffer_S1_B1_Data_m2.xxx * (-RD_Buffer_S1_B1_Data_m0)) + RD_Buffer_S1_B1_Data_m0;
    _34 = _32 + (-_24.xyz);
    _92 = dot(_34, _34);
    _92 = rsqrt(_92);
    _41 = _92.xxx * _34;
    _96 = 0.5f < RD_Buffer_S1_B1_Data_m41;
    if (_96)
    {
        _43 = RD_Buffer_S1_B1_Data_m15 * RD_Buffer_S1_B1_Data_m39.xyz;
        float3 _201 = ((-RD_Buffer_S1_B1_Data_m15) * RD_Buffer_S1_B1_Data_m39.xyz) + RD_Buffer_S1_B1_Data_m15;
        _44 = float4(_201.x, _201.y, _201.z, _44.w);
        _43 = (_24.xxx * _44.xyz) + _43;
    }
    else
    {
        _43 = RD_Buffer_S1_B1_Data_m15;
    }
    _47 = (_18.xy * RD_Buffer_S1_B1_Data_m59.xy) + RD_Buffer_S1_B1_Data_m59.zw;
    _44 = _RD_Tex_S2_B0.Sample(sampler_RD_Tex_S2_B0, _47);
    _99 = (-_44.w) + 1.0f;
    _99 = (RD_Buffer_S1_B1_Data_m53 * _99) + _44.w;
    _48 = RD_Buffer_S1_B1_Data_m54 * RD_Buffer_S1_B1_Data_m55.xxxx;
    _49 = _44.xyz * _48.xyz;
#if defined(RD_SCENE_LIGHTING)
    float3 rdSceneDiffuseColor = _49;
    float rdSceneOcclusion = 1.0;
#endif

    _99 *= _48.w;
    _95 = dot(_29, RD_Buffer_S1_B1_Data_m16);
#if defined(RD_SCENE_LIGHTING)
    float3 rdSceneNormal = _29;
#endif

    _97 = dot(_29, _41);
    _100 = _97;
    _100 = clamp(_100, 0.0f, 1.0f);
    _34 = (_34 * _92.xxx) + RD_Buffer_S1_B1_Data_m16;
    _92 = dot(_34, _34);
    _92 = rsqrt(_92);
    _34 = _92.xxx * _34;
    _92 = dot(_29, _34);
    _92 = clamp(_92, 0.0f, 1.0f);
    float4 _300 = float4(RD_Buffer_S1_B1_Data_m43, RD_Buffer_S1_B1_Data_m44, RD_Buffer_S1_B1_Data_m43, RD_Buffer_S1_B1_Data_m43);
    _40 = bool4(_300.x < float4(0.5f, 0.5f, 0.0f, 0.0f).x, _300.y < float4(0.5f, 0.5f, 0.0f, 0.0f).y, _300.z < float4(0.5f, 0.5f, 0.0f, 0.0f).z, _300.w < float4(0.5f, 0.5f, 0.0f, 0.0f).w).xy;
    _40.x = _40.y || _40.x;
    if (_40.x)
    {
        _50 = 1.0f;
    }
    if (!_40.x)
    {
        _34.x = RD_Buffer_S1_B1_Data_m1[0u].z * 0.00999999977648258209228515625f;
        _34.y = RD_Buffer_S1_B1_Data_m1[1u].z * 0.00999999977648258209228515625f;
        _34.z = RD_Buffer_S1_B1_Data_m1[2u].z * 0.00999999977648258209228515625f;
        _34 += _24.xyz;
        _41 = _34.yyy * RD_Buffer_S1_B1_Data_m42[1u].xyz;
        _41 = (RD_Buffer_S1_B1_Data_m42[0u].xyz * _34.xxx) + _41;
        _41 = (RD_Buffer_S1_B1_Data_m42[2u].xyz * _34.zzz) + _41;
        _41 += RD_Buffer_S1_B1_Data_m42[3u].xyz;
        bool2 _369 = bool4(_41.xyxx.x < 0.0f.xxxx.x, _41.xyxx.y < 0.0f.xxxx.y, _41.xyxx.z < 0.0f.xxxx.z, _41.xyxx.w < 0.0f.xxxx.w).xy;
        _54 = bool4(_369.x, _369.y, _54.z, _54.w);
        _89 = bool4(1.0f.xxxx.x < _41.xyxy.x, 1.0f.xxxx.y < _41.xyxy.y, 1.0f.xxxx.z < _41.xyxy.z, 1.0f.xxxx.w < _41.xyxy.w).xy;
        _98 = _89.x || _54.x;
        _98 = _54.y || _98;
        _98 = _89.y || _98;
        if (_98)
        {
            _79.x = 1.0f;
        }
        if (!_98)
        {
            _87 = max(_41.z, 9.9999997473787516355514526367188e-06f);
            uint _406_dummy_parameter;
            _51.x = float2(int2(spvTextureSize(_RD_Tex_S2_B4, uint(0), _406_dummy_parameter))).x;
            uint _412_dummy_parameter;
            _51.y = float2(int2(spvTextureSize(_RD_Tex_S2_B4, uint(0), _412_dummy_parameter))).y;
            float2 _420 = 3.0f.xx / _51.xy;
            _51 = float4(_420.x, _420.y, _51.z, _51.w);
            float2 _427 = _34.yz + _34.xy;
            _34 = float3(_427.x, _427.y, _34.z);
            _34.x = dot(_34.xy, float2(12.98980045318603515625f, 78.233001708984375f));
            _34.x = sin(_34.x);
            _34.x *= 43758.546875f;
            _34.x = frac(_34.x);
            _34.x *= 6.283185482025146484375f;
            _55.x = cos(_34.x);
            _34.x = sin(_34.x);
            _57.x = -_34.x;
            _57.y = _55.x;
            _55.x = dot(_57.yx, float2(-0.94201624393463134765625f, -0.39906215667724609375f));
            _57.z = _34.x;
            _55.y = dot(_57.zy, float2(-0.94201624393463134765625f, -0.39906215667724609375f));
            float2 _491 = (_55.xy * _51.xy) + _41.xy;
            _34 = float3(_491.x, _491.y, _34.z);
            float3 _501 = float3(_34.xy, _87);
            _36 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _501.xy, _501.z);
            _55.x = dot(_57.yx, float2(0.94558608531951904296875f, -0.768907248973846435546875f));
            _55.y = dot(_57.zy, float2(0.94558608531951904296875f, -0.768907248973846435546875f));
            _74 = (_55.xy * _51.xy) + _41.xy;
            float3 _530 = float3(_74, _87);
            _75 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _530.xy, _530.z);
            _34.x = _75 + _36;
            _55.x = dot(_57.yx, float2(-0.094184100627899169921875f, -0.929388701915740966796875f));
            _55.y = dot(_57.zy, float2(-0.094184100627899169921875f, -0.929388701915740966796875f));
            _74 = (_55.xy * _51.xy) + _41.xy;
            float3 _563 = float3(_74, _87);
            _75 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _563.xy, _563.z);
            _34.x = _75 + _34.x;
            _55.x = dot(_57.yx, float2(0.34495937824249267578125f, 0.29387760162353515625f));
            _55.y = dot(_57.zy, float2(0.34495937824249267578125f, 0.29387760162353515625f));
            _74 = (_55.xy * _51.xy) + _41.xy;
            float3 _597 = float3(_74, _87);
            _75 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _597.xy, _597.z);
            _34.x = _75 + _34.x;
            _55.x = dot(_57.yx, float2(-0.91588580608367919921875f, 0.4577143192291259765625f));
            _55.y = dot(_57.zy, float2(-0.91588580608367919921875f, 0.4577143192291259765625f));
            _74 = (_55.xy * _51.xy) + _41.xy;
            float3 _631 = float3(_74, _87);
            _75 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _631.xy, _631.z);
            _34.x = _75 + _34.x;
            _55.x = dot(_57.yx, float2(-0.8154423236846923828125f, -0.87912464141845703125f));
            _55.y = dot(_57.zy, float2(-0.8154423236846923828125f, -0.87912464141845703125f));
            _74 = (_55.xy * _51.xy) + _41.xy;
            float3 _665 = float3(_74, _87);
            _75 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _665.xy, _665.z);
            _34.x = _75 + _34.x;
            _55.x = dot(_57.yx, float2(-0.38277542591094970703125f, 0.2767684459686279296875f));
            _55.y = dot(_57.zy, float2(-0.38277542591094970703125f, 0.2767684459686279296875f));
            _74 = (_55.xy * _51.xy) + _41.xy;
            float3 _699 = float3(_74, _87);
            _75 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _699.xy, _699.z);
            _34.x = _75 + _34.x;
            _55.x = dot(_57.yx, float2(0.9748439788818359375f, 0.7564837932586669921875f));
            _55.y = dot(_57.zy, float2(0.9748439788818359375f, 0.7564837932586669921875f));
            _74 = (_55.xy * _51.xy) + _41.xy;
            float3 _733 = float3(_74, _87);
            _75 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _733.xy, _733.z);
            _34.x = _75 + _34.x;
            _55.x = dot(_57.yx, float2(0.4432332515716552734375f, -0.9751155376434326171875f));
            _55.y = dot(_57.zy, float2(0.4432332515716552734375f, -0.9751155376434326171875f));
            _74 = (_55.xy * _51.xy) + _41.xy;
            float3 _767 = float3(_74, _87);
            _75 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _767.xy, _767.z);
            _34.x = _75 + _34.x;
            _55.x = dot(_57.yx, float2(0.5374298095703125f, -0.473734200000762939453125f));
            _55.y = dot(_57.zy, float2(0.5374298095703125f, -0.473734200000762939453125f));
            _74 = (_55.xy * _51.xy) + _41.xy;
            float3 _801 = float3(_74, _87);
            _75 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _801.xy, _801.z);
            _34.x = _75 + _34.x;
            _55.x = dot(_57.yx, float2(-0.2649691104888916015625f, -0.418930232524871826171875f));
            _55.y = dot(_57.zy, float2(-0.2649691104888916015625f, -0.418930232524871826171875f));
            _74 = (_55.xy * _51.xy) + _41.xy;
            float3 _835 = float3(_74, _87);
            _75 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _835.xy, _835.z);
            _34.x = _75 + _34.x;
            _55.x = dot(_57.yx, float2(0.79197514057159423828125f, 0.19090187549591064453125f));
            _55.y = dot(_57.zy, float2(0.79197514057159423828125f, 0.19090187549591064453125f));
            _74 = (_55.xy * _51.xy) + _41.xy;
            float3 _869 = float3(_74, _87);
            _75 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _869.xy, _869.z);
            _34.x = _75 + _34.x;
            _55.x = dot(_57.yx, float2(-0.24188840389251708984375f, 0.997065067291259765625f));
            _55.y = dot(_57.zy, float2(-0.24188840389251708984375f, 0.997065067291259765625f));
            _74 = (_55.xy * _51.xy) + _41.xy;
            float3 _903 = float3(_74, _87);
            _75 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _903.xy, _903.z);
            _34.x = _75 + _34.x;
            _55.x = dot(_57.yx, float2(-0.8140995502471923828125f, 0.91437590122222900390625f));
            _55.y = dot(_57.zy, float2(-0.8140995502471923828125f, 0.91437590122222900390625f));
            _74 = (_55.xy * _51.xy) + _41.xy;
            float3 _937 = float3(_74, _87);
            _75 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _937.xy, _937.z);
            _34.x = _75 + _34.x;
            _55.x = dot(_57.yx, float2(0.1998412609100341796875f, 0.786413669586181640625f));
            _55.y = dot(_57.zy, float2(0.1998412609100341796875f, 0.786413669586181640625f));
            _74 = (_55.xy * _51.xy) + _41.xy;
            float3 _971 = float3(_74, _87);
            _75 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _971.xy, _971.z);
            _34.x = _75 + _34.x;
            _55.x = dot(_57.yx, float2(0.14383161067962646484375f, -0.141007900238037109375f));
            _55.y = dot(_57.zy, float2(0.14383161067962646484375f, -0.141007900238037109375f));
            _74 = (_55.xy * _51.xy) + _41.xy;
            float3 _1005 = float3(_74, _87);
            _75 = _RD_Tex_S2_B5.SampleCmpLevelZero(sampler_RD_Tex_S2_B5, _1005.xy, _1005.z);
            _34.x = _75 + _34.x;
            _79.x = _34.x * 0.0625f;
        }
        _88 = (-_79.x) + 1.0f;
        _50 = (RD_Buffer_S1_B1_Data_m40 * _88) + _79.x;
    }
    _95 *= _50;
    _34.x = (_95 * 0.5f) + 0.5f;
    float2 _1049 = (_18.xy * RD_Buffer_S1_B1_Data_m60.xy) + RD_Buffer_S1_B1_Data_m60.zw;
    _41 = float3(_1049.x, _1049.y, _41.z);
    _42 = _RD_Tex_S2_B1.Sample(sampler_RD_Tex_S2_B1, _41.xy);
    _50 = (-_42.y) + _44.w;
    _50 = (RD_Buffer_S1_B1_Data_m53 * _50) + _42.y;
    float4 _1082 = float4(RD_Buffer_S1_B1_Data_m49, RD_Buffer_S1_B1_Data_m50, RD_Buffer_S1_B1_Data_m47, RD_Buffer_S1_B1_Data_m49);
    bool3 _1084 = bool4(float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).x < _1082.x, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).y < _1082.y, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).z < _1082.z, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).w < _1082.w).xyz;
    _54 = bool4(_1084.x, _1084.y, _1084.z, _54.w);
    if (_54.x)
    {
        _34.y = 0.5f;
        _56 = _RD_Tex_S2_B2.Sample(sampler_RD_Tex_S2_B2, _34.xy).xyz;
        _79 = _49 * _56;
        _59 = RD_Buffer_S1_B1_Data_m75.xxx * RD_Buffer_S1_B1_Data_m77;
        _79 = (_79 * _59) + (-_49);
        _79 = (float3(RD_Buffer_S1_B1_Data_m76, RD_Buffer_S1_B1_Data_m76, RD_Buffer_S1_B1_Data_m76) * _79) + _49;
    }
    else
    {
        _79 = _49;
    }
    _59 = _79 * RD_Buffer_S1_B1_Data_m67;
    _60 = _79 * RD_Buffer_S1_B1_Data_m65;
    _61 = _79 * RD_Buffer_S1_B1_Data_m66;
    _101 = _54.y ? RD_Buffer_S1_B1_Data_m14 : RD_Buffer_S1_B1_Data_m9;
    bool3 _1154 = _54.y.xxx;
    _62 = float3(_1154.x ? RD_Buffer_S1_B1_Data_m10.x : RD_Buffer_S1_B1_Data_m5.x, _1154.y ? RD_Buffer_S1_B1_Data_m10.y : RD_Buffer_S1_B1_Data_m5.y, _1154.z ? RD_Buffer_S1_B1_Data_m10.z : RD_Buffer_S1_B1_Data_m5.z);
    _59 *= _62;
    bool3 _1167 = _54.y.xxx;
    _62 = float3(_1167.x ? RD_Buffer_S1_B1_Data_m11.x : RD_Buffer_S1_B1_Data_m6.x, _1167.y ? RD_Buffer_S1_B1_Data_m11.y : RD_Buffer_S1_B1_Data_m6.y, _1167.z ? RD_Buffer_S1_B1_Data_m11.z : RD_Buffer_S1_B1_Data_m6.z);
    _63 = _60 * _62;
    bool3 _1180 = _54.y.xxx;
    _64 = float3(_1180.x ? RD_Buffer_S1_B1_Data_m12.x : RD_Buffer_S1_B1_Data_m7.x, _1180.y ? RD_Buffer_S1_B1_Data_m12.y : RD_Buffer_S1_B1_Data_m7.y, _1180.z ? RD_Buffer_S1_B1_Data_m12.z : RD_Buffer_S1_B1_Data_m7.z);
    _102 = (-_50) + 1.5f;
    _102 = floor(_102);
    _102 = (-_102) + 1.0f;
    _103 = _50 * 0.5f;
    float2 _1208 = (_50.xx * float2(1.2000000476837158203125f, 1.25f)) + float2(-0.100000001490116119384765625f, -0.119999997317790985107421875f);
    _65 = float3(_1208.x, _1208.y, _65.z);
    _104 = (-_65.y) + _65.x;
    _102 = (_102 * _104) + _65.y;
    _102 = _34.x + _102;
    _102 = (_102 * 0.5f) + 1.0f;
    _102 += (-RD_Buffer_S1_B1_Data_m63);
    float4 _1247 = float4(RD_Buffer_S1_B1_Data_m51, RD_Buffer_S1_B1_Data_m52, RD_Buffer_S1_B1_Data_m51, RD_Buffer_S1_B1_Data_m51);
    _76 = bool4(float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).x < _1247.x, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).y < _1247.y, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).z < _1247.z, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).w < _1247.w).xy;
    _104 = _102 + (-1.0f);
    _104 = max(_104, -RD_Buffer_S1_B1_Data_m74);
    _104 = min(_104, RD_Buffer_S1_B1_Data_m74);
    _104 += RD_Buffer_S1_B1_Data_m74;
    _105 = RD_Buffer_S1_B1_Data_m74 + RD_Buffer_S1_B1_Data_m74;
    _104 /= _105;
    _104 = (-_104) + 1.0f;
    _102 = floor(_102);
    _102 = (-_102) + 1.0f;
    _102 = _76.x ? _104 : _102;
    _55 = _25.xyz / _25.www;
    _55 = (_55 * 0.5f.xxx) + 0.5f.xxx;
    bool2 _1301 = bool4(_55.xxxy.x >= float4(0.100000001490116119384765625f, 0.0f, 0.0f, 0.100000001490116119384765625f).x, _55.xxxy.y >= float4(0.100000001490116119384765625f, 0.0f, 0.0f, 0.100000001490116119384765625f).y, _55.xxxy.z >= float4(0.100000001490116119384765625f, 0.0f, 0.0f, 0.100000001490116119384765625f).z, _55.xxxy.w >= float4(0.100000001490116119384765625f, 0.0f, 0.0f, 0.100000001490116119384765625f).w).xw;
    _54 = bool4(_1301.x, _54.y, _54.z, _1301.y);
    _51.x = float(_54.x);
    _51.w = float(_54.w);
    _58 = bool4(float4(0.89999997615814208984375f, 0.89999997615814208984375f, 0.0f, 0.0f).x >= _55.xyxx.x, float4(0.89999997615814208984375f, 0.89999997615814208984375f, 0.0f, 0.0f).y >= _55.xyxx.y, float4(0.89999997615814208984375f, 0.89999997615814208984375f, 0.0f, 0.0f).z >= _55.xyxx.z, float4(0.89999997615814208984375f, 0.89999997615814208984375f, 0.0f, 0.0f).w >= _55.xyxx.w).xy;
    _57.x = float(_58.x);
    _57.y = float(_58.y);
    _95 = _51.x * _57.x;
    _95 = _51.w * _95;
    _74.x = dot(_29, RD_Buffer_S1_B1_Data_m36);
    _74.x = ((-_74.x) * _74.x) + 1.0f;
    _74.x = sqrt(_74.x);
    _74.x = (RD_Buffer_S1_B1_Data_m35 * _74.x) + RD_Buffer_S1_B1_Data_m34;
    _74.x = (-_74.x) + _55.z;
    _74.x = min(_74.x, 0.99800002574920654296875f);
    _44 = _RD_Tex_S2_B3.Sample(sampler_RD_Tex_S2_B3, _55.xy);
    _77 = dot(_44, float4(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f, 6.0308629201699659461155533790588e-08f));
    _76.x = _77 >= _74.x;
    _95 = ((-_95) * _57.y) + 1.0f;
#if defined(RD_SCENE_LIGHTING)
    _95 = RDSceneMainShadow();
#else
    _95 = _76.x ? 1.0f : _95;
#endif
    _102 += (-1.0f);
    _102 = (_95 * _102) + 1.0f;
    _104 = _101 * _102;
    _105 = _104;
    _105 = clamp(_105, 0.0f, 1.0f);
    _105 = (_105 * (-RD_Buffer_S1_B1_Data_m4)) + RD_Buffer_S1_B1_Data_m4;
    _60 = (_60 * _62) + (-_59);
    _60 = (_104.xxx * _60) + _59;
    _62.x = _34.x + _50;
    _62.x = (_62.x * 0.5f) + 1.0f;
    _62.x += (-RD_Buffer_S1_B1_Data_m64);
    _62.x = floor(_62.x);
    _62.x = (-_62.x) + 1.0f;
    _62.x = _101 * _62.x;
    _61 = (_61 * _64) + (-_63);
    _61 = (_62.xxx * _61) + _63;
    _62.x = _50 + 0.89999997615814208984375f;
    _62.x = floor(_62.x);
    _62.x = (-_62.x) + 1.0f;
    _82.x = _101 * _62.x;
    _61 = (-_60) + _61;
    _60 = (_82.xxx * _61) + _60;
    _92 = max(_92, 9.9999997473787516355514526367188e-05f);
    _61.x = (_92 * (-2.0f)) + 1.0f;
    _61.x = (RD_Buffer_S1_B1_Data_m46 * _61.x) + _92;
    _61.x = log2(_61.x);
    _61.x *= RD_Buffer_S1_B1_Data_m70;
    _61.x = exp2(_61.x);
    _61.x = _42.x + _61.x;
    _80 = RD_Buffer_S1_B1_Data_m73 + 1.0f;
    _61.x = (-_80) + _61.x;
    _61.x /= RD_Buffer_S1_B1_Data_m73;
    _61.x = clamp(_61.x, 0.0f, 1.0f);
    _94 = 0.100000001490116119384765625f < RD_Buffer_S1_B1_Data_m45;
    _80 = log2(_100);
    _80 *= RD_Buffer_S1_B1_Data_m68;
    _80 = exp2(_80);
    _90 = 1.0f / RD_Buffer_S1_B1_Data_m69;
    _80 = _90 * _80;
    _80 = clamp(_80, 0.0f, 1.0f);
    _90 = (_80 * (-2.0f)) + 3.0f;
    _80 *= _80;
    _80 *= _90;
    _80 = min(_80, 1.0f);
    _80 *= _61.x;
    _61.x = _94 ? _80 : _61.x;
    _80 = _42.z * RD_Buffer_S1_B1_Data_m71;
    _79 *= _80.xxx;
    _79 *= RD_Buffer_S1_B1_Data_m72;
    _101 = (_102 * _101) + _82.x;
    _94 = _101 >= 9.9999997473787516355514526367188e-05f;
    _101 = float(_94);
    _102 = (_61.x * RD_Buffer_S1_B1_Data_m56) + (-_61.x);
    _101 = (_101 * _102) + _61.x;
    _101 = _76.y ? _101 : _61.x;
    _79 *= _101.xxx;
    _60 = (_79 * RD_Buffer_S1_B1_Data_m3) + _60;
    if (_54.z)
    {
        _92 = dot(_29, RD_Buffer_S1_B1_Data_m58);
        _92 = clamp(_92, 0.0f, 1.0f);
        _101 = (-_100) + 1.0f;
        _101 += (-RD_Buffer_S1_B1_Data_m79);
        _102 = RD_Buffer_S1_B1_Data_m78 + (-RD_Buffer_S1_B1_Data_m79);
        _102 = 1.0f / _102;
        _101 *= _102;
        _101 = clamp(_101, 0.0f, 1.0f);
        _102 = _101 * _101;
        _101 = (_101 * (-2.0f)) + 3.0f;
        _101 *= _102;
        _102 = _97 + RD_Buffer_S1_B1_Data_m82;
        _96 = _102 >= 0.0f;
        _34.x = _101 * RD_Buffer_S1_B1_Data_m80;
        _34 = _34.xxx * RD_Buffer_S1_B1_Data_m81;
        bool3 _1725 = _96.xxx;
        _61 = float3(_1725.x ? _34.x : 0.0f.xxx.x, _1725.y ? _34.y : 0.0f.xxx.y, _1725.z ? _34.z : 0.0f.xxx.z);
        bool3 _1731 = _54.y.xxx;
        _82 = float3(_1731.x ? RD_Buffer_S1_B1_Data_m13.x : RD_Buffer_S1_B1_Data_m8.x, _1731.y ? RD_Buffer_S1_B1_Data_m13.y : RD_Buffer_S1_B1_Data_m8.y, _1731.z ? RD_Buffer_S1_B1_Data_m13.z : RD_Buffer_S1_B1_Data_m8.z);
        _61 *= _82;
        _32 = (-_32) + _24.xyz;
        _32.x = dot(_32, _32);
        _66.x = (-RD_Buffer_S1_B1_Data_m83) + RD_Buffer_S1_B1_Data_m84;
        _32.x += (-RD_Buffer_S1_B1_Data_m83);
        _66.x = 1.0f / _66.x;
        _32.x = _66.x * _32.x;
        _32.x = clamp(_32.x, 0.0f, 1.0f);
        _66.x = (_32.x * (-2.0f)) + 3.0f;
        _32.x *= _32.x;
        _32.x *= _66.x;
        _32.x = (RD_Buffer_S1_B1_Data_m57 * (-_32.x)) + 1.0f;
        _66.x = (-_32.x) + 1.0f;
        _32.x = (RD_Buffer_S1_B1_Data_m48 * _66.x) + _32.x;
        _92 *= _32.x;
        _32 = (_92.xxx * _61) + _60;
        bool3 _1838 = ((gl_FrontFacing ? 4294967295u : 0u) != 0u).xxx;
        _60 = float3(_1838.x ? _32.x : _60.x, _1838.y ? _32.y : _60.y, _1838.z ? _32.z : _60.z);
    }
    _61 = _43 * _60;
    _79 = (_79 * RD_Buffer_S1_B1_Data_m3) + _59;
#if defined(RD_SCENE_LIGHTING)
    _92 = 0.0;
#else
    _92 = min(RD_Buffer_S1_B1_Data_m33, 3.0f);
#endif
    _93 = int(_92);
    _100 = (-_100) + 1.0f;
    _100 = log2(_100);
    _59.x = 0.0f;
    _59.y = 0.0f;
    _59.z = 0.0f;
    for (; _1865 < _93; _1865++)
    {
        _73.x = 0.100000001490116119384765625f < RD_Buffer_S1_B1_Data_m27[_1865].w;
        if (_73.x)
        {
            _73 = bool4(0.0f.xxxx.x == RD_Buffer_S1_B1_Data_m25[_1865].xyzz.x, 0.0f.xxxx.y == RD_Buffer_S1_B1_Data_m25[_1865].xyzz.y, 0.0f.xxxx.z == RD_Buffer_S1_B1_Data_m25[_1865].xyzz.z, 0.0f.xxxx.w == RD_Buffer_S1_B1_Data_m25[_1865].xyzz.w).xyz;
            _73.x = _73.y && _73.x;
            _73.x = _73.z && _73.x;
            int _1910 = int(_73.x) * (-1);
            _84 = _122(_1910);
            _96 = 0.0f < RD_Buffer_S1_B1_Data_m29[_1865].w;
            _84 = int((uint(_96) * 4294967295u) | uint(_84));
            if (_84 != 0)
            {
                _34 = (RD_Buffer_S1_B1_Data_m2.xxx * (-RD_Buffer_S1_B1_Data_m0)) + RD_Buffer_S1_B1_Data_m26[_1865].xyz;
                float4 _1947 = RD_Buffer_S1_B1_Data_m30[_1865].w.xxxx;
                _86 = any(bool4(0.0f.xxxx.x != _1947.x, 0.0f.xxxx.y != _1947.y, 0.0f.xxxx.z != _1947.z, 0.0f.xxxx.w != _1947.w));
                _34 += (-_24.xyz);
                _101 = dot(_34, _34);
                _102 = sqrt(_101);
                _82.x = max(9.9999997473787516355514526367188e-06f, RD_Buffer_S1_B1_Data_m26[_1865].w);
                _102 /= _82.x;
                _102 = min(_102, 1.0f);
                _102 = (-_102) + 1.0f;
                _101 = rsqrt(_101);
                _82 = _34 * _101.xxx;
                _40.x = 0.5f < RD_Buffer_S1_B1_Data_m31[_1865].w;
                if (_40.x)
                {
                    _101 = dot(RD_Buffer_S1_B1_Data_m31[_1865].xyz, _82);
                    _40.x = _101 >= RD_Buffer_S1_B1_Data_m32[_1865].x;
                    if (_40.x)
                    {
                        _63.x = 1.0f;
                    }
                    else
                    {
                        _40.x = RD_Buffer_S1_B1_Data_m32[_1865].y >= _101;
                        _101 += (-RD_Buffer_S1_B1_Data_m32[_1865].y);
                        _63.y = (-RD_Buffer_S1_B1_Data_m32[_1865].y) + RD_Buffer_S1_B1_Data_m32[_1865].x;
                        _101 /= _63.y;
                        _101 *= _101;
                        _63.x = _40.x ? 0.0f : _101;
                    }
                }
                else
                {
                    _63.x = 1.0f;
                }
                _101 = _102 * _63.x;
                _34.x = dot(_82, _29);
                _34.x = clamp(_34.x, 0.0f, 1.0f);
                if (_86)
                {
                    _86 = _34.x >= 0.0500000007450580596923828125f;
                    _102 = float(_86);
                }
                else
                {
                    _102 = 1.0f;
                }
                _36 = _34.x;
            }
            else
            {
                _101 = 0.0f;
                _102 = 1.0f;
                _36 = 1.0f;
            }
            if (!_73.x)
            {
                _82.x = _36 + (-RD_Buffer_S1_B1_Data_m28[_1865].x);
                _91 = 1.0f / RD_Buffer_S1_B1_Data_m28[_1865].y;
                _82.x = _91 * _82.x;
                _82.x = clamp(_82.x, 0.0f, 1.0f);
                _91 = (_82.x * (-2.0f)) + 3.0f;
                _82.x *= _82.x;
                _82.x = (_91 * _82.x) + _103;
                _82.x = clamp(_82.x, 0.0f, 1.0f);
                _63 = RD_Buffer_S1_B1_Data_m25[_1865].xyz + (-RD_Buffer_S1_B1_Data_m27[_1865].xyz);
                _82 = (_82.xxx * _63) + RD_Buffer_S1_B1_Data_m27[_1865].xyz;
                _63 = (-_82) + RD_Buffer_S1_B1_Data_m27[_1865].xyz;
                _82 = (_62.xxx * _63) + _82;
                _82 = _79 * _82;
                _81 = _82;
            }
            else
            {
                _81.x = 0.0f;
                _81.y = 0.0f;
                _81.z = 0.0f;
            }
            _70 = _96 ? int(gl_FrontFacing ? 4294967295u : 0u) : 0;
            if (_70 != 0)
            {
                _63.x = max(1.0f, RD_Buffer_S1_B1_Data_m28[_1865].z);
                _63.x = _100 * _63.x;
                _63.x = exp2(_63.x);
                _63.x += (-0.5f);
                _83 = 1.0f / RD_Buffer_S1_B1_Data_m28[_1865].w;
                _63.x = _83 * _63.x;
                _63.x = clamp(_63.x, 0.0f, 1.0f);
                _83 = (_63.x * (-2.0f)) + 3.0f;
                _63.x *= _63.x;
                _63.x *= _83;
                _63 = _63.xxx * RD_Buffer_S1_B1_Data_m29[_1865].xyz;
                _63 *= RD_Buffer_S1_B1_Data_m29[_1865].www;
                _63 = _102.xxx * _63;
                _81 = (_63 * _50.xxx) + _81;
            }
            _66 = _101.xxx * _81;
            _67 = _66;
        }
        else
        {
            _41 = (RD_Buffer_S1_B1_Data_m2.xxx * (-RD_Buffer_S1_B1_Data_m0)) + RD_Buffer_S1_B1_Data_m26[_1865].xyz;
            bool3 _2256 = bool4(0.0f.xxxx.x == RD_Buffer_S1_B1_Data_m25[_1865].xyzx.x, 0.0f.xxxx.y == RD_Buffer_S1_B1_Data_m25[_1865].xyzx.y, 0.0f.xxxx.z == RD_Buffer_S1_B1_Data_m25[_1865].xyzx.z, 0.0f.xxxx.w == RD_Buffer_S1_B1_Data_m25[_1865].xyzx.w).xyz;
            _54 = bool4(_2256.x, _2256.y, _2256.z, _54.w);
            _54.x = _54.y && _54.x;
            _54.x = _54.z && _54.x;
            if (_54.x)
            {
                _63.x = 0.0f;
                _63.y = 0.0f;
                _63.z = 0.0f;
            }
            _41 += (-_24.xyz);
            _101 = dot(_41, _41);
            _102 = sqrt(_101);
            _101 = rsqrt(_101);
            _64 = _41 * _101.xxx;
            _106 = _102 + 1.0f;
            _106 += (-RD_Buffer_S1_B1_Data_m25[_1865].w);
            _106 = max(_106, 9.9999997473787516355514526367188e-06f);
            _106 = 1.0f / _106;
            _106 = min(_106, 1.0f);
            _65.x = max(9.9999997473787516355514526367188e-06f, RD_Buffer_S1_B1_Data_m26[_1865].w);
            _102 /= _65.x;
            _102 = min(_102, 1.0f);
            _102 = (-_102) + 1.0f;
            _65 = (_41 * _101.xxx) + (-_29);
            _65 = (_106.xxx * _65) + _29;
            _101 = dot(_64, _65);
            _101 = clamp(_101, 0.0f, 1.0f);
            _101 = _102 * _101;
            _64 = _101.xxx * RD_Buffer_S1_B1_Data_m25[_1865].xyz;
            bool3 _2352 = _54.x.xxx;
            _63 = float3(_2352.x ? _63.x : _64.x, _2352.y ? _63.y : _64.y, _2352.z ? _63.z : _64.z);
            _67 = _61 * _63;
        }
        _59 = _67 + _59;
    }
    float3 _2368 = (_60 * _43) + _59;
#if defined(RD_SCENE_LIGHTING)
    _2368 += RDSceneDiffuse(rdSceneNormal, rdSceneDiffuseColor, rdSceneOcclusion);
#endif

    _31 = float4(_2368.x, _2368.y, _2368.z, _31.w);
    _43.x = _105 + 1.0f;
    _43.x *= _99;
    _31.w = _43.x * RD_Buffer_S1_B1_Data_m20;
    _43 = _49 * RD_Buffer_S1_B1_Data_m18.xxx;
    _43 *= float3(RD_Buffer_S1_B1_Data_m19.x, RD_Buffer_S1_B1_Data_m19.y, RD_Buffer_S1_B1_Data_m19.z);
    float3 _2405 = _42.www * _43;
    _33 = float4(_2405.x, _2405.y, _2405.z, _33.w);
    _43.x = (-RD_Buffer_S1_B1_Data_m20) + RD_Buffer_S1_B1_Data_m21;
    _33.w = (_43.x * _42.w) + RD_Buffer_S1_B1_Data_m20;
    _31 += _33;
    _43.x = (-abs(_97)) + 1.0f;
    _43.x = max(_43.x, 0.001000000047497451305389404296875f);
    _43.x = log2(_43.x);
    _43.x *= RD_Buffer_S1_B1_Data_m86;
    _43.x = exp2(_43.x);
    _43 = _43.xxx * RD_Buffer_S1_B1_Data_m85.xyz;
    _43 = (float3(RD_Buffer_S1_B1_Data_m87, RD_Buffer_S1_B1_Data_m87, RD_Buffer_S1_B1_Data_m87) * _43) + _31.xyz;
    _49 = RD_Buffer_S1_B1_Data_m17 * RD_Buffer_S1_B1_Data_m61.xyz;
    _43 *= _49;
    _31.w = max(_31.w, 0.0f);
    _49 = _43 * RD_Buffer_S1_B1_Data_m23.xyz;
    _49 = (_49 * RD_Buffer_S1_B1_Data_m24.xxx) + (-_43);
    _43 = (float3(RD_Buffer_S1_B1_Data_m22, RD_Buffer_S1_B1_Data_m22, RD_Buffer_S1_B1_Data_m22) * _49) + _43;
    _99 = RD_Buffer_S1_B1_Data_m88;
    _99 = clamp(_99, 0.0f, 1.0f);
    _49.x = dot(_43, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f));
    _49 = (-_43) + _49.xxx;
    float3 _2537 = (_99.xxx * _49) + _43;
    _31 = float4(_2537.x, _2537.y, _2537.z, _31.w);
    _43.x = RD_Buffer_S1_B1_Data_m38 * RD_Buffer_S1_B1_Data_m62;
    _78 = (-_23) + 1.0f;
    _43.x = _78 * _43.x;
    _33 = (-_31) + RD_Buffer_S1_B1_Data_m37;
    _27 = (_43.xxxx * _33) + _31;
}

void frag_main()
{
    float3 _2601 = 0.0f.xxx;
    _131();
    if (_2 != 0u)
    {
        _2596 = _2579[((uint(gl_FragCoord.x) & 1u) << 1u) | (uint(gl_FragCoord.y) & 1u)];
        _2600 = (_2 >> 0u) & 3u;
        switch (_2600)
        {
            case 1u:
            {
                _2601 = (_2596 * 2.0f).xxx;
                _2604 = 15.0f.xxx;
                break;
            }
            case 2u:
            {
                _2601 = _2596.xxx;
                _2604 = 31.0f.xxx;
                break;
            }
            case 3u:
            {
                _2601 = float3(_2596, _2596 * 0.5f, _2596);
                _2604 = float3(31.0f, 63.0f, 31.0f);
                break;
            }
        }
        float3 _2630 = _27.xyz + _2601;
        _27 = float4(_2630.x, _2630.y, _2630.z, _27.w);
        float3 _2639 = round(_27.xyz * _2604) / _2604;
        _27 = float4(_2639.x, _2639.y, _2639.z, _27.w);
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
};

struct RDVertexOutput
{
#if defined(RD_SCENE_LIGHTING)
    float3 rdPositionWS : TEXCOORD14;
#endif
    float4 _18 : TEXCOORD0;
    float4 _24 : TEXCOORD1;
    float4 _25 : TEXCOORD2;
    float3 _21 : TEXCOORD3;
    float _23 : TEXCOORD4;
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
    output._21 = input.source3.xyz;
    output._23 = input.source4.x;
    output.rdOriginalClip = input.captureClip;
#if defined(RD_CAPTURE)
    output.positionCS = RDCapturePosition(input.captureClip);
#else
    output.positionCS = TransformObjectToHClip(input.positionOS);
#endif
    return output;
}
