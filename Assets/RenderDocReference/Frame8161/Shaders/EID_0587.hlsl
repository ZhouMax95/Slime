// Frame 8161, EID 587, fragment resource 24643. Generated from captured SPIR-V.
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

struct _107
{
    float _m0;
    float _m1;
    float _m2;
    float _m3;
};

static const float _2362[4] = { -0.01171875f, 0.00390625f, 0.01171875f, -0.00390625f };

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
    float4 RD_Buffer_S1_B1_Data_m31 : packoffset(c46);
    float RD_Buffer_S1_B1_Data_m32 : packoffset(c47);
    float4 RD_Buffer_S1_B1_Data_m33 : packoffset(c48);
    float RD_Buffer_S1_B1_Data_m34 : packoffset(c49);
    float RD_Buffer_S1_B1_Data_m35 : packoffset(c49.y);
    float4 RD_Buffer_S1_B1_Data_m36[4] : packoffset(c50);
    float RD_Buffer_S1_B1_Data_m37 : packoffset(c54);
    float RD_Buffer_S1_B1_Data_m38 : packoffset(c54.y);
    float RD_Buffer_S1_B1_Data_m39 : packoffset(c54.z);
    float RD_Buffer_S1_B1_Data_m40 : packoffset(c54.w);
    float RD_Buffer_S1_B1_Data_m41 : packoffset(c55);
    float RD_Buffer_S1_B1_Data_m42 : packoffset(c55.y);
    float RD_Buffer_S1_B1_Data_m43 : packoffset(c55.z);
    float RD_Buffer_S1_B1_Data_m44 : packoffset(c55.w);
    float RD_Buffer_S1_B1_Data_m45 : packoffset(c56);
    float RD_Buffer_S1_B1_Data_m46 : packoffset(c56.y);
    float RD_Buffer_S1_B1_Data_m47 : packoffset(c56.z);
    float4 RD_Buffer_S1_B1_Data_m48 : packoffset(c57);
    float RD_Buffer_S1_B1_Data_m49 : packoffset(c58);
    float RD_Buffer_S1_B1_Data_m50 : packoffset(c58.y);
    float RD_Buffer_S1_B1_Data_m51 : packoffset(c58.z);
    float3 RD_Buffer_S1_B1_Data_m52 : packoffset(c59);
    float4 RD_Buffer_S1_B1_Data_m53 : packoffset(c60);
    float4 RD_Buffer_S1_B1_Data_m54 : packoffset(c61);
    float4 RD_Buffer_S1_B1_Data_m55 : packoffset(c62);
    float RD_Buffer_S1_B1_Data_m56 : packoffset(c63);
    float RD_Buffer_S1_B1_Data_m57 : packoffset(c63.y);
    float RD_Buffer_S1_B1_Data_m58 : packoffset(c63.z);
    float3 RD_Buffer_S1_B1_Data_m59 : packoffset(c64);
    float3 RD_Buffer_S1_B1_Data_m60 : packoffset(c65);
    float3 RD_Buffer_S1_B1_Data_m61 : packoffset(c66);
    float RD_Buffer_S1_B1_Data_m62 : packoffset(c66.w);
    float RD_Buffer_S1_B1_Data_m63 : packoffset(c67);
    float RD_Buffer_S1_B1_Data_m64 : packoffset(c67.y);
    float RD_Buffer_S1_B1_Data_m65 : packoffset(c67.z);
    float3 RD_Buffer_S1_B1_Data_m66 : packoffset(c68);
    float RD_Buffer_S1_B1_Data_m67 : packoffset(c68.w);
    float RD_Buffer_S1_B1_Data_m68 : packoffset(c69);
    float RD_Buffer_S1_B1_Data_m69 : packoffset(c69.y);
    float RD_Buffer_S1_B1_Data_m70 : packoffset(c69.z);
    float3 RD_Buffer_S1_B1_Data_m71 : packoffset(c70);
    float RD_Buffer_S1_B1_Data_m72 : packoffset(c70.w);
    float RD_Buffer_S1_B1_Data_m73 : packoffset(c71);
    float RD_Buffer_S1_B1_Data_m74 : packoffset(c71.y);
    float3 RD_Buffer_S1_B1_Data_m75 : packoffset(c72);
    float RD_Buffer_S1_B1_Data_m76 : packoffset(c72.w);
    float RD_Buffer_S1_B1_Data_m77 : packoffset(c73);
    float RD_Buffer_S1_B1_Data_m78 : packoffset(c73.y);
    float4 RD_Buffer_S1_B1_Data_m79 : packoffset(c74);
    float RD_Buffer_S1_B1_Data_m80 : packoffset(c75);
    float RD_Buffer_S1_B1_Data_m81 : packoffset(c75.y);
    float RD_Buffer_S1_B1_Data_m82 : packoffset(c75.z);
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
    _107 RD_Buffer_S0_B0_Data_m7 : packoffset(c4);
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
SamplerComparisonState sampler_RD_Tex_S2_B4;

static float4 gl_FragCoord;
static bool gl_FrontFacing;
static float4 _17;
static float3 _20;
static float _22;
static float4 _23;
static float4 _25;

struct SPIRV_Cross_Input
{
#if defined(RD_SCENE_LIGHTING)
    float3 rdPositionWS : TEXCOORD14;
#endif
    float4 _17 : TEXCOORD0;
    float4 _23 : TEXCOORD1;
    float3 _20 : TEXCOORD2;
    float _22 : TEXCOORD3;

    float4 rdOriginalClip : TEXCOORD15;    float4 gl_FragCoord : SV_Position;
    bool gl_FrontFacing : SV_IsFrontFace;
};

struct SPIRV_Cross_Output
{
    float4 _25 : SV_Target0;
};
#if defined(RD_SCENE_LIGHTING)
#define RD_Buffer_S1_B1_Data_m0 (RDSceneCameraPosition())
#define RD_Buffer_S1_B1_Data_m14 (RDSceneMainColor())
#define RD_Buffer_S1_B1_Data_m15 (RDSceneMainDirection())
#define RD_Buffer_S1_B1_Data_m52 (RDSceneMainDirection())
#endif
static float3 _27;
static float3 _28;
static float3 _29;
static float _31;
static bool2 _35;
static float3 _36;
static float4 _38;
static float3 _39;
static float4 _40;
static float2 _43;
static float4 _44;
static float3 _45;
static float _46;
static float2 _47;
static bool3 _50;
static float2 _51;
static float3 _52;
static float3 _53;
static float3 _54;
static float3 _55;
static float3 _56;
static float3 _57;
static float3 _58;
static float3 _59;
static float3 _60;
static float3 _61;
static float3 _62;
static int _65;
static bool3 _66;
static float2 _67;
static float _68;
static bool2 _69;
static float3 _70;
static float _71;
static float3 _72;
static float3 _73;
static float _74;
static int _75;
static bool _77;
static float _78;
static float _79;
static bool2 _80;
static float _81;
static float _82;
static float _83;
static int _84;
static bool _85;
static float _86;
static bool _87;
static float _88;
static bool _89;
static float _90;
static float _91;
static float _92;
static float _93;
static float _94;
static float _95;
static float _96;
static float _97;
static float _2379;
static uint _2383;
static float3 _2387 = 255.0f.xxx;

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

int _113(int _114)
{
    return (-_114) - 1;
}

void _122()
{
    int _1690 = 0;
    _27.x = dot(_20, _20);
    _27.x = rsqrt(_27.x);
    _27 = _27.xxx * _20;
    _28 = (RD_Buffer_S1_B1_Data_m2.xxx * (-RD_Buffer_S1_B1_Data_m0)) + RD_Buffer_S1_B1_Data_m0;
    _29 = _28 + (-_23.xyz);
    _83 = dot(_29, _29);
    _83 = rsqrt(_83);
    _36 = _83.xxx * _29;
    _87 = 0.5f < RD_Buffer_S1_B1_Data_m35;
    if (_87)
    {
        _39 = RD_Buffer_S1_B1_Data_m14 * RD_Buffer_S1_B1_Data_m33.xyz;
        float3 _192 = ((-RD_Buffer_S1_B1_Data_m14) * RD_Buffer_S1_B1_Data_m33.xyz) + RD_Buffer_S1_B1_Data_m14;
        _40 = float4(_192.x, _192.y, _192.z, _40.w);
        _39 = (_23.xxx * _40.xyz) + _39;
    }
    else
    {
        _39 = RD_Buffer_S1_B1_Data_m14;
    }
    _43 = (_17.xy * RD_Buffer_S1_B1_Data_m53.xy) + RD_Buffer_S1_B1_Data_m53.zw;
    _40 = _RD_Tex_S2_B0.Sample(sampler_RD_Tex_S2_B0, _43);
    _90 = (-_40.w) + 1.0f;
    _90 = (RD_Buffer_S1_B1_Data_m47 * _90) + _40.w;
    _44 = RD_Buffer_S1_B1_Data_m48 * RD_Buffer_S1_B1_Data_m49.xxxx;
    _45 = _40.xyz * _44.xyz;
#if defined(RD_SCENE_LIGHTING)
    float3 rdSceneDiffuseColor = _45;
    float rdSceneOcclusion = 1.0;
#endif

    _90 *= _44.w;
    _86 = dot(_27, RD_Buffer_S1_B1_Data_m15);
#if defined(RD_SCENE_LIGHTING)
    float3 rdSceneNormal = _27;
#endif

    _88 = dot(_27, _36);
    _91 = _88;
    _91 = clamp(_91, 0.0f, 1.0f);
    _29 = (_29 * _83.xxx) + RD_Buffer_S1_B1_Data_m15;
    _83 = dot(_29, _29);
    _83 = rsqrt(_83);
    _29 = _83.xxx * _29;
    _83 = dot(_27, _29);
    _83 = clamp(_83, 0.0f, 1.0f);
    float4 _291 = float4(RD_Buffer_S1_B1_Data_m37, RD_Buffer_S1_B1_Data_m38, RD_Buffer_S1_B1_Data_m37, RD_Buffer_S1_B1_Data_m37);
    _35 = bool4(_291.x < float4(0.5f, 0.5f, 0.0f, 0.0f).x, _291.y < float4(0.5f, 0.5f, 0.0f, 0.0f).y, _291.z < float4(0.5f, 0.5f, 0.0f, 0.0f).z, _291.w < float4(0.5f, 0.5f, 0.0f, 0.0f).w).xy;
    _35.x = _35.y || _35.x;
    if (_35.x)
    {
        _46 = 1.0f;
    }
    if (!_35.x)
    {
        _29.x = RD_Buffer_S1_B1_Data_m1[0u].z * 0.00999999977648258209228515625f;
        _29.y = RD_Buffer_S1_B1_Data_m1[1u].z * 0.00999999977648258209228515625f;
        _29.z = RD_Buffer_S1_B1_Data_m1[2u].z * 0.00999999977648258209228515625f;
        _29 += _23.xyz;
        _36 = _29.yyy * RD_Buffer_S1_B1_Data_m36[1u].xyz;
        _36 = (RD_Buffer_S1_B1_Data_m36[0u].xyz * _29.xxx) + _36;
        _36 = (RD_Buffer_S1_B1_Data_m36[2u].xyz * _29.zzz) + _36;
        _36 += RD_Buffer_S1_B1_Data_m36[3u].xyz;
        bool2 _361 = bool4(_36.xyxx.x < 0.0f.xxxx.x, _36.xyxx.y < 0.0f.xxxx.y, _36.xyxx.z < 0.0f.xxxx.z, _36.xyxx.w < 0.0f.xxxx.w).xy;
        _50 = bool3(_361.x, _361.y, _50.z);
        _80 = bool4(1.0f.xxxx.x < _36.xyxy.x, 1.0f.xxxx.y < _36.xyxy.y, 1.0f.xxxx.z < _36.xyxy.z, 1.0f.xxxx.w < _36.xyxy.w).xy;
        _89 = _80.x || _50.x;
        _89 = _50.y || _89;
        _89 = _80.y || _89;
        if (_89)
        {
            _70.x = 1.0f;
        }
        if (!_89)
        {
            _78 = max(_36.z, 9.9999997473787516355514526367188e-06f);
            uint _398_dummy_parameter;
            _47.x = float2(int2(spvTextureSize(_RD_Tex_S2_B3, uint(0), _398_dummy_parameter))).x;
            uint _404_dummy_parameter;
            _47.y = float2(int2(spvTextureSize(_RD_Tex_S2_B3, uint(0), _404_dummy_parameter))).y;
            _47 = 3.0f.xx / _47;
            float2 _416 = _29.yz + _29.xy;
            _29 = float3(_416.x, _416.y, _29.z);
            _29.x = dot(_29.xy, float2(12.98980045318603515625f, 78.233001708984375f));
            _29.x = sin(_29.x);
            _29.x *= 43758.546875f;
            _29.x = frac(_29.x);
            _29.x *= 6.283185482025146484375f;
            _51.x = cos(_29.x);
            _29.x = sin(_29.x);
            _53.x = -_29.x;
            _53.y = _51.x;
            _51.x = dot(_53.yx, float2(-0.94201624393463134765625f, -0.39906215667724609375f));
            _53.z = _29.x;
            _51.y = dot(_53.zy, float2(-0.94201624393463134765625f, -0.39906215667724609375f));
            float2 _478 = (_51 * _47) + _36.xy;
            _29 = float3(_478.x, _478.y, _29.z);
            float3 _488 = float3(_29.xy, _78);
            _31 = _RD_Tex_S2_B4.SampleCmpLevelZero(sampler_RD_Tex_S2_B4, _488.xy, _488.z);
            _51.x = dot(_53.yx, float2(0.94558608531951904296875f, -0.768907248973846435546875f));
            _51.y = dot(_53.zy, float2(0.94558608531951904296875f, -0.768907248973846435546875f));
            _67 = (_51 * _47) + _36.xy;
            float3 _515 = float3(_67, _78);
            _68 = _RD_Tex_S2_B4.SampleCmpLevelZero(sampler_RD_Tex_S2_B4, _515.xy, _515.z);
            _29.x = _68 + _31;
            _51.x = dot(_53.yx, float2(-0.094184100627899169921875f, -0.929388701915740966796875f));
            _51.y = dot(_53.zy, float2(-0.094184100627899169921875f, -0.929388701915740966796875f));
            _67 = (_51 * _47) + _36.xy;
            float3 _546 = float3(_67, _78);
            _68 = _RD_Tex_S2_B4.SampleCmpLevelZero(sampler_RD_Tex_S2_B4, _546.xy, _546.z);
            _29.x = _68 + _29.x;
            _51.x = dot(_53.yx, float2(0.34495937824249267578125f, 0.29387760162353515625f));
            _51.y = dot(_53.zy, float2(0.34495937824249267578125f, 0.29387760162353515625f));
            _67 = (_51 * _47) + _36.xy;
            float3 _578 = float3(_67, _78);
            _68 = _RD_Tex_S2_B4.SampleCmpLevelZero(sampler_RD_Tex_S2_B4, _578.xy, _578.z);
            _29.x = _68 + _29.x;
            _51.x = dot(_53.yx, float2(-0.91588580608367919921875f, 0.4577143192291259765625f));
            _51.y = dot(_53.zy, float2(-0.91588580608367919921875f, 0.4577143192291259765625f));
            _67 = (_51 * _47) + _36.xy;
            float3 _610 = float3(_67, _78);
            _68 = _RD_Tex_S2_B4.SampleCmpLevelZero(sampler_RD_Tex_S2_B4, _610.xy, _610.z);
            _29.x = _68 + _29.x;
            _51.x = dot(_53.yx, float2(-0.8154423236846923828125f, -0.87912464141845703125f));
            _51.y = dot(_53.zy, float2(-0.8154423236846923828125f, -0.87912464141845703125f));
            _67 = (_51 * _47) + _36.xy;
            float3 _642 = float3(_67, _78);
            _68 = _RD_Tex_S2_B4.SampleCmpLevelZero(sampler_RD_Tex_S2_B4, _642.xy, _642.z);
            _29.x = _68 + _29.x;
            _51.x = dot(_53.yx, float2(-0.38277542591094970703125f, 0.2767684459686279296875f));
            _51.y = dot(_53.zy, float2(-0.38277542591094970703125f, 0.2767684459686279296875f));
            _67 = (_51 * _47) + _36.xy;
            float3 _674 = float3(_67, _78);
            _68 = _RD_Tex_S2_B4.SampleCmpLevelZero(sampler_RD_Tex_S2_B4, _674.xy, _674.z);
            _29.x = _68 + _29.x;
            _51.x = dot(_53.yx, float2(0.9748439788818359375f, 0.7564837932586669921875f));
            _51.y = dot(_53.zy, float2(0.9748439788818359375f, 0.7564837932586669921875f));
            _67 = (_51 * _47) + _36.xy;
            float3 _706 = float3(_67, _78);
            _68 = _RD_Tex_S2_B4.SampleCmpLevelZero(sampler_RD_Tex_S2_B4, _706.xy, _706.z);
            _29.x = _68 + _29.x;
            _51.x = dot(_53.yx, float2(0.4432332515716552734375f, -0.9751155376434326171875f));
            _51.y = dot(_53.zy, float2(0.4432332515716552734375f, -0.9751155376434326171875f));
            _67 = (_51 * _47) + _36.xy;
            float3 _738 = float3(_67, _78);
            _68 = _RD_Tex_S2_B4.SampleCmpLevelZero(sampler_RD_Tex_S2_B4, _738.xy, _738.z);
            _29.x = _68 + _29.x;
            _51.x = dot(_53.yx, float2(0.5374298095703125f, -0.473734200000762939453125f));
            _51.y = dot(_53.zy, float2(0.5374298095703125f, -0.473734200000762939453125f));
            _67 = (_51 * _47) + _36.xy;
            float3 _770 = float3(_67, _78);
            _68 = _RD_Tex_S2_B4.SampleCmpLevelZero(sampler_RD_Tex_S2_B4, _770.xy, _770.z);
            _29.x = _68 + _29.x;
            _51.x = dot(_53.yx, float2(-0.2649691104888916015625f, -0.418930232524871826171875f));
            _51.y = dot(_53.zy, float2(-0.2649691104888916015625f, -0.418930232524871826171875f));
            _67 = (_51 * _47) + _36.xy;
            float3 _802 = float3(_67, _78);
            _68 = _RD_Tex_S2_B4.SampleCmpLevelZero(sampler_RD_Tex_S2_B4, _802.xy, _802.z);
            _29.x = _68 + _29.x;
            _51.x = dot(_53.yx, float2(0.79197514057159423828125f, 0.19090187549591064453125f));
            _51.y = dot(_53.zy, float2(0.79197514057159423828125f, 0.19090187549591064453125f));
            _67 = (_51 * _47) + _36.xy;
            float3 _834 = float3(_67, _78);
            _68 = _RD_Tex_S2_B4.SampleCmpLevelZero(sampler_RD_Tex_S2_B4, _834.xy, _834.z);
            _29.x = _68 + _29.x;
            _51.x = dot(_53.yx, float2(-0.24188840389251708984375f, 0.997065067291259765625f));
            _51.y = dot(_53.zy, float2(-0.24188840389251708984375f, 0.997065067291259765625f));
            _67 = (_51 * _47) + _36.xy;
            float3 _866 = float3(_67, _78);
            _68 = _RD_Tex_S2_B4.SampleCmpLevelZero(sampler_RD_Tex_S2_B4, _866.xy, _866.z);
            _29.x = _68 + _29.x;
            _51.x = dot(_53.yx, float2(-0.8140995502471923828125f, 0.91437590122222900390625f));
            _51.y = dot(_53.zy, float2(-0.8140995502471923828125f, 0.91437590122222900390625f));
            _67 = (_51 * _47) + _36.xy;
            float3 _898 = float3(_67, _78);
            _68 = _RD_Tex_S2_B4.SampleCmpLevelZero(sampler_RD_Tex_S2_B4, _898.xy, _898.z);
            _29.x = _68 + _29.x;
            _51.x = dot(_53.yx, float2(0.1998412609100341796875f, 0.786413669586181640625f));
            _51.y = dot(_53.zy, float2(0.1998412609100341796875f, 0.786413669586181640625f));
            _67 = (_51 * _47) + _36.xy;
            float3 _930 = float3(_67, _78);
            _68 = _RD_Tex_S2_B4.SampleCmpLevelZero(sampler_RD_Tex_S2_B4, _930.xy, _930.z);
            _29.x = _68 + _29.x;
            _51.x = dot(_53.yx, float2(0.14383161067962646484375f, -0.141007900238037109375f));
            _51.y = dot(_53.zy, float2(0.14383161067962646484375f, -0.141007900238037109375f));
            _67 = (_51 * _47) + _36.xy;
            float3 _962 = float3(_67, _78);
            _68 = _RD_Tex_S2_B4.SampleCmpLevelZero(sampler_RD_Tex_S2_B4, _962.xy, _962.z);
            _29.x = _68 + _29.x;
            _70.x = _29.x * 0.0625f;
        }
        _79 = (-_70.x) + 1.0f;
        _46 = (RD_Buffer_S1_B1_Data_m34 * _79) + _70.x;
    }
    _86 *= _46;
    _29.x = (_86 * 0.5f) + 0.5f;
    float2 _1006 = (_17.xy * RD_Buffer_S1_B1_Data_m54.xy) + RD_Buffer_S1_B1_Data_m54.zw;
    _36 = float3(_1006.x, _1006.y, _36.z);
    _38 = _RD_Tex_S2_B1.Sample(sampler_RD_Tex_S2_B1, _36.xy);
    _46 = (-_38.y) + _40.w;
    _46 = (RD_Buffer_S1_B1_Data_m47 * _46) + _38.y;
    float4 _1039 = float4(RD_Buffer_S1_B1_Data_m43, RD_Buffer_S1_B1_Data_m44, RD_Buffer_S1_B1_Data_m41, RD_Buffer_S1_B1_Data_m43);
    _50 = bool4(float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).x < _1039.x, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).y < _1039.y, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).z < _1039.z, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).w < _1039.w).xyz;
    if (_50.x)
    {
        _29.y = 0.5f;
        _52 = _RD_Tex_S2_B2.Sample(sampler_RD_Tex_S2_B2, _29.xy).xyz;
        _70 = _45 * _52;
        _54 = RD_Buffer_S1_B1_Data_m69.xxx * RD_Buffer_S1_B1_Data_m71;
        _70 = (_70 * _54) + (-_45);
        _70 = (float3(RD_Buffer_S1_B1_Data_m70, RD_Buffer_S1_B1_Data_m70, RD_Buffer_S1_B1_Data_m70) * _70) + _45;
    }
    else
    {
        _70 = _45;
    }
    _54 = _70 * RD_Buffer_S1_B1_Data_m61;
    _55 = _70 * RD_Buffer_S1_B1_Data_m59;
    _56 = _70 * RD_Buffer_S1_B1_Data_m60;
    _92 = _50.y ? RD_Buffer_S1_B1_Data_m13 : RD_Buffer_S1_B1_Data_m8;
    bool3 _1109 = _50.y.xxx;
    _57 = float3(_1109.x ? RD_Buffer_S1_B1_Data_m9.x : RD_Buffer_S1_B1_Data_m4.x, _1109.y ? RD_Buffer_S1_B1_Data_m9.y : RD_Buffer_S1_B1_Data_m4.y, _1109.z ? RD_Buffer_S1_B1_Data_m9.z : RD_Buffer_S1_B1_Data_m4.z);
    _54 *= _57;
    bool3 _1121 = _50.y.xxx;
    _57 = float3(_1121.x ? RD_Buffer_S1_B1_Data_m10.x : RD_Buffer_S1_B1_Data_m5.x, _1121.y ? RD_Buffer_S1_B1_Data_m10.y : RD_Buffer_S1_B1_Data_m5.y, _1121.z ? RD_Buffer_S1_B1_Data_m10.z : RD_Buffer_S1_B1_Data_m5.z);
    _58 = _55 * _57;
    bool3 _1134 = _50.y.xxx;
    _59 = float3(_1134.x ? RD_Buffer_S1_B1_Data_m11.x : RD_Buffer_S1_B1_Data_m6.x, _1134.y ? RD_Buffer_S1_B1_Data_m11.y : RD_Buffer_S1_B1_Data_m6.y, _1134.z ? RD_Buffer_S1_B1_Data_m11.z : RD_Buffer_S1_B1_Data_m6.z);
    _93 = (-_46) + 1.5f;
    _93 = floor(_93);
    _93 = (-_93) + 1.0f;
    _94 = _46 * 0.5f;
    float2 _1162 = (_46.xx * float2(1.2000000476837158203125f, 1.25f)) + float2(-0.100000001490116119384765625f, -0.119999997317790985107421875f);
    _60 = float3(_1162.x, _1162.y, _60.z);
    _95 = (-_60.y) + _60.x;
    _93 = (_93 * _95) + _60.y;
    _93 = _29.x + _93;
    _93 = (_93 * 0.5f) + 1.0f;
    _93 += (-RD_Buffer_S1_B1_Data_m57);
    float4 _1201 = float4(RD_Buffer_S1_B1_Data_m45, RD_Buffer_S1_B1_Data_m46, RD_Buffer_S1_B1_Data_m45, RD_Buffer_S1_B1_Data_m45);
    _69 = bool4(float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).x < _1201.x, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).y < _1201.y, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).z < _1201.z, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).w < _1201.w).xy;
    _95 = _93 + (-1.0f);
    _95 = max(_95, -RD_Buffer_S1_B1_Data_m68);
    _95 = min(_95, RD_Buffer_S1_B1_Data_m68);
    _95 += RD_Buffer_S1_B1_Data_m68;
    _96 = RD_Buffer_S1_B1_Data_m68 + RD_Buffer_S1_B1_Data_m68;
    _95 /= _96;
    _95 = (-_95) + 1.0f;
    _93 = floor(_93);
    _93 = (-_93) + 1.0f;
    _93 = _69.x ? _95 : _93;
#if defined(RD_SCENE_LIGHTING)
    _93 = 1.0 + RDSceneMainShadow() * (_93 - 1.0);
#endif

    _95 = _92 * _93;
    _55 = (_55 * _57) + (-_54);
    _55 = (_95.xxx * _55) + _54;
    _57.x = _29.x + _46;
    _57.x = (_57.x * 0.5f) + 1.0f;
    _57.x += (-RD_Buffer_S1_B1_Data_m58);
    _57.x = floor(_57.x);
    _57.x = (-_57.x) + 1.0f;
    _57.x = _92 * _57.x;
    _56 = (_56 * _59) + (-_58);
    _56 = (_57.xxx * _56) + _58;
    _57.x = _46 + 0.89999997615814208984375f;
    _57.x = floor(_57.x);
    _57.x = (-_57.x) + 1.0f;
    _73.x = _92 * _57.x;
    _56 = (-_55) + _56;
    _55 = (_73.xxx * _56) + _55;
    _83 = max(_83, 9.9999997473787516355514526367188e-05f);
    _56.x = (_83 * (-2.0f)) + 1.0f;
    _56.x = (RD_Buffer_S1_B1_Data_m40 * _56.x) + _83;
    _56.x = log2(_56.x);
    _56.x *= RD_Buffer_S1_B1_Data_m64;
    _56.x = exp2(_56.x);
    _56.x = _38.x + _56.x;
    _71 = RD_Buffer_S1_B1_Data_m67 + 1.0f;
    _56.x = (-_71) + _56.x;
    _56.x /= RD_Buffer_S1_B1_Data_m67;
    _56.x = clamp(_56.x, 0.0f, 1.0f);
    _85 = 0.100000001490116119384765625f < RD_Buffer_S1_B1_Data_m39;
    _71 = log2(_91);
    _71 *= RD_Buffer_S1_B1_Data_m62;
    _71 = exp2(_71);
    _81 = 1.0f / RD_Buffer_S1_B1_Data_m63;
    _71 = _81 * _71;
    _71 = clamp(_71, 0.0f, 1.0f);
    _81 = (_71 * (-2.0f)) + 3.0f;
    _71 *= _71;
    _71 *= _81;
    _71 = min(_71, 1.0f);
    _71 *= _56.x;
    _56.x = _85 ? _71 : _56.x;
    _71 = _38.z * RD_Buffer_S1_B1_Data_m65;
    _70 *= _71.xxx;
    _70 *= RD_Buffer_S1_B1_Data_m66;
    _92 = (_93 * _92) + _73.x;
    _85 = _92 >= 9.9999997473787516355514526367188e-05f;
    _92 = float(_85);
    _93 = (_56.x * RD_Buffer_S1_B1_Data_m50) + (-_56.x);
    _92 = (_92 * _93) + _56.x;
    _92 = _69.y ? _92 : _56.x;
    _70 *= _92.xxx;
    _55 = (_70 * RD_Buffer_S1_B1_Data_m3) + _55;
    if (_50.z)
    {
        _83 = dot(_27, RD_Buffer_S1_B1_Data_m52);
        _83 = clamp(_83, 0.0f, 1.0f);
        _92 = (-_91) + 1.0f;
        _92 += (-RD_Buffer_S1_B1_Data_m73);
        _93 = RD_Buffer_S1_B1_Data_m72 + (-RD_Buffer_S1_B1_Data_m73);
        _93 = 1.0f / _93;
        _92 *= _93;
        _92 = clamp(_92, 0.0f, 1.0f);
        _93 = _92 * _92;
        _92 = (_92 * (-2.0f)) + 3.0f;
        _92 *= _93;
        _93 = _88 + RD_Buffer_S1_B1_Data_m76;
        _87 = _93 >= 0.0f;
        _29.x = _92 * RD_Buffer_S1_B1_Data_m74;
        _29 = _29.xxx * RD_Buffer_S1_B1_Data_m75;
        bool3 _1550 = _87.xxx;
        _56 = float3(_1550.x ? _29.x : 0.0f.xxx.x, _1550.y ? _29.y : 0.0f.xxx.y, _1550.z ? _29.z : 0.0f.xxx.z);
        bool3 _1556 = _50.y.xxx;
        _73 = float3(_1556.x ? RD_Buffer_S1_B1_Data_m12.x : RD_Buffer_S1_B1_Data_m7.x, _1556.y ? RD_Buffer_S1_B1_Data_m12.y : RD_Buffer_S1_B1_Data_m7.y, _1556.z ? RD_Buffer_S1_B1_Data_m12.z : RD_Buffer_S1_B1_Data_m7.z);
        _56 *= _73;
        _28 = (-_28) + _23.xyz;
        _28.x = dot(_28, _28);
        _61.x = (-RD_Buffer_S1_B1_Data_m77) + RD_Buffer_S1_B1_Data_m78;
        _28.x += (-RD_Buffer_S1_B1_Data_m77);
        _61.x = 1.0f / _61.x;
        _28.x = _61.x * _28.x;
        _28.x = clamp(_28.x, 0.0f, 1.0f);
        _61.x = (_28.x * (-2.0f)) + 3.0f;
        _28.x *= _28.x;
        _28.x *= _61.x;
        _28.x = (RD_Buffer_S1_B1_Data_m51 * (-_28.x)) + 1.0f;
        _61.x = (-_28.x) + 1.0f;
        _28.x = (RD_Buffer_S1_B1_Data_m42 * _61.x) + _28.x;
        _83 *= _28.x;
        _28 = (_83.xxx * _56) + _55;
        bool3 _1663 = ((gl_FrontFacing ? 4294967295u : 0u) != 0u).xxx;
        _55 = float3(_1663.x ? _28.x : _55.x, _1663.y ? _28.y : _55.y, _1663.z ? _28.z : _55.z);
    }
    _56 = _39 * _55;
    _70 = (_70 * RD_Buffer_S1_B1_Data_m3) + _54;
#if defined(RD_SCENE_LIGHTING)
    _83 = 0.0;
#else
    _83 = min(RD_Buffer_S1_B1_Data_m30, 3.0f);
#endif
    _84 = int(_83);
    _91 = (-_91) + 1.0f;
    _91 = log2(_91);
    _54.x = 0.0f;
    _54.y = 0.0f;
    _54.z = 0.0f;
    for (; _1690 < _84; _1690++)
    {
        _66.x = 0.100000001490116119384765625f < RD_Buffer_S1_B1_Data_m24[_1690].w;
        if (_66.x)
        {
            _66 = bool4(0.0f.xxxx.x == RD_Buffer_S1_B1_Data_m22[_1690].xyzz.x, 0.0f.xxxx.y == RD_Buffer_S1_B1_Data_m22[_1690].xyzz.y, 0.0f.xxxx.z == RD_Buffer_S1_B1_Data_m22[_1690].xyzz.z, 0.0f.xxxx.w == RD_Buffer_S1_B1_Data_m22[_1690].xyzz.w).xyz;
            _66.x = _66.y && _66.x;
            _66.x = _66.z && _66.x;
            int _1735 = int(_66.x) * (-1);
            _75 = _113(_1735);
            _87 = 0.0f < RD_Buffer_S1_B1_Data_m26[_1690].w;
            _75 = int((uint(_87) * 4294967295u) | uint(_75));
            if (_75 != 0)
            {
                _29 = (RD_Buffer_S1_B1_Data_m2.xxx * (-RD_Buffer_S1_B1_Data_m0)) + RD_Buffer_S1_B1_Data_m23[_1690].xyz;
                float4 _1772 = RD_Buffer_S1_B1_Data_m27[_1690].w.xxxx;
                _77 = any(bool4(0.0f.xxxx.x != _1772.x, 0.0f.xxxx.y != _1772.y, 0.0f.xxxx.z != _1772.z, 0.0f.xxxx.w != _1772.w));
                _29 += (-_23.xyz);
                _92 = dot(_29, _29);
                _93 = sqrt(_92);
                _73.x = max(9.9999997473787516355514526367188e-06f, RD_Buffer_S1_B1_Data_m23[_1690].w);
                _93 /= _73.x;
                _93 = min(_93, 1.0f);
                _93 = (-_93) + 1.0f;
                _92 = rsqrt(_92);
                _73 = _29 * _92.xxx;
                _35.x = 0.5f < RD_Buffer_S1_B1_Data_m28[_1690].w;
                if (_35.x)
                {
                    _92 = dot(RD_Buffer_S1_B1_Data_m28[_1690].xyz, _73);
                    _35.x = _92 >= RD_Buffer_S1_B1_Data_m29[_1690].x;
                    if (_35.x)
                    {
                        _58.x = 1.0f;
                    }
                    else
                    {
                        _35.x = RD_Buffer_S1_B1_Data_m29[_1690].y >= _92;
                        _92 += (-RD_Buffer_S1_B1_Data_m29[_1690].y);
                        _58.y = (-RD_Buffer_S1_B1_Data_m29[_1690].y) + RD_Buffer_S1_B1_Data_m29[_1690].x;
                        _92 /= _58.y;
                        _92 *= _92;
                        _58.x = _35.x ? 0.0f : _92;
                    }
                }
                else
                {
                    _58.x = 1.0f;
                }
                _92 = _93 * _58.x;
                _29.x = dot(_73, _27);
                _29.x = clamp(_29.x, 0.0f, 1.0f);
                if (_77)
                {
                    _77 = _29.x >= 0.0500000007450580596923828125f;
                    _93 = float(_77);
                }
                else
                {
                    _93 = 1.0f;
                }
                _31 = _29.x;
            }
            else
            {
                _92 = 0.0f;
                _93 = 1.0f;
                _31 = 1.0f;
            }
            if (!_66.x)
            {
                _73.x = _31 + (-RD_Buffer_S1_B1_Data_m25[_1690].x);
                _82 = 1.0f / RD_Buffer_S1_B1_Data_m25[_1690].y;
                _73.x = _82 * _73.x;
                _73.x = clamp(_73.x, 0.0f, 1.0f);
                _82 = (_73.x * (-2.0f)) + 3.0f;
                _73.x *= _73.x;
                _73.x = (_82 * _73.x) + _94;
                _73.x = clamp(_73.x, 0.0f, 1.0f);
                _58 = RD_Buffer_S1_B1_Data_m22[_1690].xyz + (-RD_Buffer_S1_B1_Data_m24[_1690].xyz);
                _73 = (_73.xxx * _58) + RD_Buffer_S1_B1_Data_m24[_1690].xyz;
                _58 = (-_73) + RD_Buffer_S1_B1_Data_m24[_1690].xyz;
                _73 = (_57.xxx * _58) + _73;
                _73 = _70 * _73;
                _72 = _73;
            }
            else
            {
                _72.x = 0.0f;
                _72.y = 0.0f;
                _72.z = 0.0f;
            }
            _65 = _87 ? int(gl_FrontFacing ? 4294967295u : 0u) : 0;
            if (_65 != 0)
            {
                _58.x = max(1.0f, RD_Buffer_S1_B1_Data_m25[_1690].z);
                _58.x = _91 * _58.x;
                _58.x = exp2(_58.x);
                _58.x += (-0.5f);
                _74 = 1.0f / RD_Buffer_S1_B1_Data_m25[_1690].w;
                _58.x = _74 * _58.x;
                _58.x = clamp(_58.x, 0.0f, 1.0f);
                _74 = (_58.x * (-2.0f)) + 3.0f;
                _58.x *= _58.x;
                _58.x *= _74;
                _58 = _58.xxx * RD_Buffer_S1_B1_Data_m26[_1690].xyz;
                _58 *= RD_Buffer_S1_B1_Data_m26[_1690].www;
                _58 = _93.xxx * _58;
                _72 = (_58 * _46.xxx) + _72;
            }
            _61 = _92.xxx * _72;
            _62 = _61;
        }
        else
        {
            _36 = (RD_Buffer_S1_B1_Data_m2.xxx * (-RD_Buffer_S1_B1_Data_m0)) + RD_Buffer_S1_B1_Data_m23[_1690].xyz;
            _50 = bool4(0.0f.xxxx.x == RD_Buffer_S1_B1_Data_m22[_1690].xyzx.x, 0.0f.xxxx.y == RD_Buffer_S1_B1_Data_m22[_1690].xyzx.y, 0.0f.xxxx.z == RD_Buffer_S1_B1_Data_m22[_1690].xyzx.z, 0.0f.xxxx.w == RD_Buffer_S1_B1_Data_m22[_1690].xyzx.w).xyz;
            _50.x = _50.y && _50.x;
            _50.x = _50.z && _50.x;
            if (_50.x)
            {
                _58.x = 0.0f;
                _58.y = 0.0f;
                _58.z = 0.0f;
            }
            _36 += (-_23.xyz);
            _92 = dot(_36, _36);
            _93 = sqrt(_92);
            _92 = rsqrt(_92);
            _59 = _36 * _92.xxx;
            _96 = _93 + 1.0f;
            _96 += (-RD_Buffer_S1_B1_Data_m22[_1690].w);
            _96 = max(_96, 9.9999997473787516355514526367188e-06f);
            _96 = 1.0f / _96;
            _96 = min(_96, 1.0f);
            _97 = max(9.9999997473787516355514526367188e-06f, RD_Buffer_S1_B1_Data_m23[_1690].w);
            _93 /= _97;
            _93 = min(_93, 1.0f);
            _93 = (-_93) + 1.0f;
            _60 = (_36 * _92.xxx) + (-_27);
            _60 = (_96.xxx * _60) + _27;
            _92 = dot(_59, _60);
            _92 = clamp(_92, 0.0f, 1.0f);
            _92 = _93 * _92;
            _59 = _92.xxx * RD_Buffer_S1_B1_Data_m22[_1690].xyz;
            bool3 _2173 = _50.x.xxx;
            _58 = float3(_2173.x ? _58.x : _59.x, _2173.y ? _58.y : _59.y, _2173.z ? _58.z : _59.z);
            _62 = _56 * _58;
        }
        _54 = _62 + _54;
    }
    _39 = (_55 * _39) + _54;
#if defined(RD_SCENE_LIGHTING)
    _39 += RDSceneDiffuse(rdSceneNormal, rdSceneDiffuseColor, rdSceneOcclusion);
#endif

    _45 *= RD_Buffer_S1_B1_Data_m17.xxx;
    _45 *= float3(RD_Buffer_S1_B1_Data_m18.x, RD_Buffer_S1_B1_Data_m18.y, RD_Buffer_S1_B1_Data_m18.z);
    _39 = (_45 * _38.www) + _39;
    _45.x = (-abs(_88)) + 1.0f;
    _45.x = max(_45.x, 0.001000000047497451305389404296875f);
    _45.x = log2(_45.x);
    _45.x *= RD_Buffer_S1_B1_Data_m80;
    _45.x = exp2(_45.x);
    _45 = _45.xxx * RD_Buffer_S1_B1_Data_m79.xyz;
    _39 = (float3(RD_Buffer_S1_B1_Data_m81, RD_Buffer_S1_B1_Data_m81, RD_Buffer_S1_B1_Data_m81) * _45) + _39;
    _45 = RD_Buffer_S1_B1_Data_m16 * RD_Buffer_S1_B1_Data_m55.xyz;
    _39 *= _45;
    _25.w = max(_90, 0.0f);
    _45 = _39 * RD_Buffer_S1_B1_Data_m20.xyz;
    _45 = (_45 * RD_Buffer_S1_B1_Data_m21.xxx) + (-_39);
    _39 = (float3(RD_Buffer_S1_B1_Data_m19, RD_Buffer_S1_B1_Data_m19, RD_Buffer_S1_B1_Data_m19) * _45) + _39;
    _90 = RD_Buffer_S1_B1_Data_m82;
    _90 = clamp(_90, 0.0f, 1.0f);
    _45.x = dot(_39, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f));
    _45 = (-_39) + _45.xxx;
    _39 = (_90.xxx * _45) + _39;
    _90 = RD_Buffer_S1_B1_Data_m32 * RD_Buffer_S1_B1_Data_m56;
    _45.x = (-_22) + 1.0f;
    _90 *= _45.x;
    _45 = (-_39) + RD_Buffer_S1_B1_Data_m31.xyz;
    float3 _2348 = (_90.xxx * _45) + _39;
    _25 = float4(_2348.x, _2348.y, _2348.z, _25.w);
}

void frag_main()
{
    float3 _2384 = 0.0f.xxx;
    _122();
    if (_2 != 0u)
    {
        _2379 = _2362[((uint(gl_FragCoord.x) & 1u) << 1u) | (uint(gl_FragCoord.y) & 1u)];
        _2383 = (_2 >> 0u) & 3u;
        switch (_2383)
        {
            case 1u:
            {
                _2384 = (_2379 * 2.0f).xxx;
                _2387 = 15.0f.xxx;
                break;
            }
            case 2u:
            {
                _2384 = _2379.xxx;
                _2387 = 31.0f.xxx;
                break;
            }
            case 3u:
            {
                _2384 = float3(_2379, _2379 * 0.5f, _2379);
                _2387 = float3(31.0f, 63.0f, 31.0f);
                break;
            }
        }
        float3 _2413 = _25.xyz + _2384;
        _25 = float4(_2413.x, _2413.y, _2413.z, _25.w);
        float3 _2422 = round(_25.xyz * _2387) / _2387;
        _25 = float4(_2422.x, _2422.y, _2422.z, _25.w);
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
    _17 = stage_input._17;
    _20 = stage_input._20;
    _22 = stage_input._22;
    _23 = stage_input._23;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output._25 = _25;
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
};

struct RDVertexOutput
{
#if defined(RD_SCENE_LIGHTING)
    float3 rdPositionWS : TEXCOORD14;
#endif
    float4 _17 : TEXCOORD0;
    float4 _23 : TEXCOORD1;
    float3 _20 : TEXCOORD2;
    float _22 : TEXCOORD3;
    float4 rdOriginalClip : TEXCOORD15;
    float4 positionCS : SV_Position;
};

RDVertexOutput RDVertex(RDVertexInput input)
{
    RDVertexOutput output;
#if defined(RD_SCENE_LIGHTING)
    output.rdPositionWS = TransformObjectToWorld(input.positionOS);
#endif

    output._17 = input.source0.xyzw;
    output._23 = input.source1.xyzw;
    output._20 = input.source2.xyz;
    output._22 = input.source3.x;
    output.rdOriginalClip = input.captureClip;
#if defined(RD_CAPTURE)
    output.positionCS = RDCapturePosition(input.captureClip);
#else
    output.positionCS = TransformObjectToHClip(input.positionOS);
#endif
    return output;
}
