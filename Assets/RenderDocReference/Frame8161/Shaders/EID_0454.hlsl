// Frame 8161, EID 454, fragment resource 75192. Generated from captured SPIR-V.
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

struct _123
{
    float _m0;
    float _m1;
    float _m2;
    float _m3;
};

static const float _2935[4] = { -0.01171875f, 0.00390625f, 0.01171875f, -0.00390625f };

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
    float4 RD_Buffer_S1_B1_Data_m36 : packoffset(c48);
    float RD_Buffer_S1_B1_Data_m37 : packoffset(c49);
    float4 RD_Buffer_S1_B1_Data_m38 : packoffset(c50);
    float RD_Buffer_S1_B1_Data_m39 : packoffset(c51);
    float RD_Buffer_S1_B1_Data_m40 : packoffset(c51.y);
    float4 RD_Buffer_S1_B1_Data_m41[4] : packoffset(c52);
    float RD_Buffer_S1_B1_Data_m42 : packoffset(c56);
    float RD_Buffer_S1_B1_Data_m43 : packoffset(c56.y);
    float RD_Buffer_S1_B1_Data_m44 : packoffset(c56.z);
    float RD_Buffer_S1_B1_Data_m45 : packoffset(c56.w);
    float RD_Buffer_S1_B1_Data_m46 : packoffset(c57);
    float RD_Buffer_S1_B1_Data_m47 : packoffset(c57.y);
    float RD_Buffer_S1_B1_Data_m48 : packoffset(c57.z);
    float RD_Buffer_S1_B1_Data_m49 : packoffset(c57.w);
    float RD_Buffer_S1_B1_Data_m50 : packoffset(c58);
    float RD_Buffer_S1_B1_Data_m51 : packoffset(c58.y);
    float RD_Buffer_S1_B1_Data_m52 : packoffset(c58.z);
    float RD_Buffer_S1_B1_Data_m53 : packoffset(c58.w);
    float RD_Buffer_S1_B1_Data_m54 : packoffset(c59);
    float4 RD_Buffer_S1_B1_Data_m55 : packoffset(c60);
    float RD_Buffer_S1_B1_Data_m56 : packoffset(c61);
    float4 RD_Buffer_S1_B1_Data_m57[4] : packoffset(c62);
    float RD_Buffer_S1_B1_Data_m58 : packoffset(c66);
    float RD_Buffer_S1_B1_Data_m59 : packoffset(c66.y);
    float3 RD_Buffer_S1_B1_Data_m60 : packoffset(c67);
    float4 RD_Buffer_S1_B1_Data_m61 : packoffset(c68);
    float4 RD_Buffer_S1_B1_Data_m62 : packoffset(c69);
    float4 RD_Buffer_S1_B1_Data_m63 : packoffset(c70);
    float RD_Buffer_S1_B1_Data_m64 : packoffset(c71);
    float RD_Buffer_S1_B1_Data_m65 : packoffset(c71.y);
    float RD_Buffer_S1_B1_Data_m66 : packoffset(c71.z);
    float3 RD_Buffer_S1_B1_Data_m67 : packoffset(c72);
    float3 RD_Buffer_S1_B1_Data_m68 : packoffset(c73);
    float3 RD_Buffer_S1_B1_Data_m69 : packoffset(c74);
    float RD_Buffer_S1_B1_Data_m70 : packoffset(c74.w);
    float RD_Buffer_S1_B1_Data_m71 : packoffset(c75);
    float RD_Buffer_S1_B1_Data_m72 : packoffset(c75.y);
    float RD_Buffer_S1_B1_Data_m73 : packoffset(c75.z);
    float3 RD_Buffer_S1_B1_Data_m74 : packoffset(c76);
    float RD_Buffer_S1_B1_Data_m75 : packoffset(c76.w);
    float RD_Buffer_S1_B1_Data_m76 : packoffset(c77);
    float RD_Buffer_S1_B1_Data_m77 : packoffset(c77.y);
    float RD_Buffer_S1_B1_Data_m78 : packoffset(c77.z);
    float RD_Buffer_S1_B1_Data_m79 : packoffset(c77.w);
    float RD_Buffer_S1_B1_Data_m80 : packoffset(c78);
    float3 RD_Buffer_S1_B1_Data_m81 : packoffset(c79);
    float RD_Buffer_S1_B1_Data_m82 : packoffset(c79.w);
    float RD_Buffer_S1_B1_Data_m83 : packoffset(c80);
    float RD_Buffer_S1_B1_Data_m84 : packoffset(c80.y);
    float3 RD_Buffer_S1_B1_Data_m85 : packoffset(c81);
    float RD_Buffer_S1_B1_Data_m86 : packoffset(c81.w);
    float RD_Buffer_S1_B1_Data_m87 : packoffset(c82);
    float RD_Buffer_S1_B1_Data_m88 : packoffset(c82.y);
    float4 RD_Buffer_S1_B1_Data_m89 : packoffset(c83);
    float RD_Buffer_S1_B1_Data_m90 : packoffset(c84);
    float RD_Buffer_S1_B1_Data_m91 : packoffset(c84.y);
    float RD_Buffer_S1_B1_Data_m92 : packoffset(c84.z);
    float4 RD_Buffer_S1_B1_Data_m93 : packoffset(c85);
    float RD_Buffer_S1_B1_Data_m94 : packoffset(c86);
    float RD_Buffer_S1_B1_Data_m95 : packoffset(c86.y);
    float RD_Buffer_S1_B1_Data_m96 : packoffset(c86.z);
    float RD_Buffer_S1_B1_Data_m97 : packoffset(c86.w);
    float4 RD_Buffer_S1_B1_Data_m98 : packoffset(c87);
    float4 RD_Buffer_S1_B1_Data_m99 : packoffset(c88);
    float RD_Buffer_S1_B1_Data_m100 : packoffset(c89);
    float4 RD_Buffer_S1_B1_Data_m101 : packoffset(c90);
    float RD_Buffer_S1_B1_Data_m102 : packoffset(c91);
    float4 RD_Buffer_S1_B1_Data_m103 : packoffset(c92);
    float RD_Buffer_S1_B1_Data_m104 : packoffset(c93);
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
    _123 RD_Buffer_S0_B0_Data_m7 : packoffset(c4);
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
TextureCube<float4> _RD_Tex_S2_B7;
SamplerState sampler_RD_Tex_S2_B7;

static float4 gl_FragCoord;
static bool gl_FrontFacing;
static float4 _23;
static float4 _24;
static float4 _25;
static float4 _26;
static float _28;
static float4 _30;

struct SPIRV_Cross_Input
{
#if defined(RD_SCENE_LIGHTING)
    float3 rdPositionWS : TEXCOORD14;
#endif
    float4 _23 : TEXCOORD0;
    float4 _24 : TEXCOORD1;
    float4 _25 : TEXCOORD2;
    float4 _26 : TEXCOORD3;
    float _28 : TEXCOORD4;

    float4 rdOriginalClip : TEXCOORD15;    float4 gl_FragCoord : SV_Position;
    bool gl_FrontFacing : SV_IsFrontFace;
};

struct SPIRV_Cross_Output
{
    float4 _30 : SV_Target0;
};
#if defined(RD_SCENE_LIGHTING)
#define RD_Buffer_S1_B1_Data_m0 (RDSceneCameraPosition())
#define RD_Buffer_S1_B1_Data_m15 (RDSceneMainColor())
#define RD_Buffer_S1_B1_Data_m16 (RDSceneMainDirection())
#define RD_Buffer_S1_B1_Data_m60 (RDSceneMainDirection())
#endif
static float3 _33;
static float4 _35;
static float3 _36;
static float4 _37;
static float3 _38;
static float3 _39;
static float _41;
static bool2 _45;
static float4 _46;
static float4 _47;
static bool4 _50;
static float3 _51;
static float4 _52;
static float2 _55;
static float4 _56;
static float3 _57;
static float4 _58;
static float3 _59;
static float3 _60;
static float3 _61;
static float3 _62;
static float4 _63;
static bool4 _64;
static float3 _65;
static float3 _66;
static bool2 _67;
static float3 _68;
static float3 _69;
static float3 _70;
static float3 _71;
static float3 _72;
static float3 _73;
static float3 _74;
static int _77;
static bool3 _80;
static float2 _81;
static float _82;
static float _83;
static float _84;
static float _85;
static float3 _86;
static float3 _87;
static float _88;
static int _89;
static bool _91;
static float _92;
static float _93;
static float _94;
static float _95;
static int _96;
static bool _97;
static float _98;
static bool _99;
static float _100;
static float _101;
static bool _102;
static float _103;
static float _104;
static float _105;
static float _106;
static float _107;
static float _108;
static float _109;
static float _110;
static float _111;
static float _112;
static float _113;
static float _2952;
static uint _2956;
static float3 _2960 = 255.0f.xxx;

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

int _129(int _130)
{
    return (-_130) - 1;
}

void _138()
{
    int _2234 = 0;
    float2 _151 = (_23.xy * RD_Buffer_S1_B1_Data_m35.xy) + RD_Buffer_S1_B1_Data_m35.zw;
    _33 = float3(_151.x, _151.y, _33.z);
    float3 _158 = _RD_Tex_S2_B0.Sample(sampler_RD_Tex_S2_B0, _33.xy).xyz;
    _35 = float4(_158.x, _158.y, _158.z, _35.w);
    _33 = (_35.xyz * 2.0f.xxx) + (-1.0f).xxx;
    float2 _178 = _33.xy * float2(RD_Buffer_S1_B1_Data_m34, RD_Buffer_S1_B1_Data_m34);
    _33 = float3(_178.x, _178.y, _33.z);
    _36.x = dot(_24.xyz, _33);
    _36.y = dot(_25.xyz, _33);
    _36.z = dot(_26.xyz, _33);
    _33.x = dot(_36, _36);
    _33.x = rsqrt(_33.x);
    _33 = _33.xxx * _36;
    _36 = (RD_Buffer_S1_B1_Data_m2.xxx * (-RD_Buffer_S1_B1_Data_m0)) + RD_Buffer_S1_B1_Data_m0;
    _38.x = _24.w;
    _38.y = _25.w;
    _38.z = _26.w;
    _39 = _36 + (-_38);
    _95 = dot(_39, _39);
    _95 = rsqrt(_95);
    float3 _244 = _95.xxx * _39;
    _46 = float4(_244.x, _244.y, _244.z, _46.w);
    _99 = 0.5f < RD_Buffer_S1_B1_Data_m40;
    if (_99)
    {
        _51 = RD_Buffer_S1_B1_Data_m15 * RD_Buffer_S1_B1_Data_m38.xyz;
        float3 _273 = ((-RD_Buffer_S1_B1_Data_m15) * RD_Buffer_S1_B1_Data_m38.xyz) + RD_Buffer_S1_B1_Data_m15;
        _52 = float4(_273.x, _273.y, _273.z, _52.w);
        _51 = (_24.www * _52.xyz) + _51;
    }
    else
    {
        _51 = RD_Buffer_S1_B1_Data_m15;
    }
    _55 = (_23.xy * RD_Buffer_S1_B1_Data_m61.xy) + RD_Buffer_S1_B1_Data_m61.zw;
    _52 = _RD_Tex_S2_B1.Sample(sampler_RD_Tex_S2_B1, _55);
    _105 = (-_52.w) + 1.0f;
    _105 = (RD_Buffer_S1_B1_Data_m54 * _105) + _52.w;
    _56 = RD_Buffer_S1_B1_Data_m55 * RD_Buffer_S1_B1_Data_m56.xxxx;
    _57 = _52.xyz * _56.xyz;
#if defined(RD_SCENE_LIGHTING)
    float3 rdSceneDiffuseColor = _57;
    float rdSceneOcclusion = 1.0;
#endif

    _105 *= _56.w;
    _98 = dot(_33, RD_Buffer_S1_B1_Data_m16);
#if defined(RD_SCENE_LIGHTING)
    float3 rdSceneNormal = _33;
#endif

    _100 = _98;
    _100 = clamp(_100, 0.0f, 1.0f);
    _103 = dot(_33, _46.xyz);
    _106 = _103;
    _106 = clamp(_106, 0.0f, 1.0f);
    _39 = (_39 * _95.xxx) + RD_Buffer_S1_B1_Data_m16;
    _95 = dot(_39, _39);
    _95 = rsqrt(_95);
    _39 = _95.xxx * _39;
    _95 = dot(_33, _39);
    _95 = clamp(_95, 0.0f, 1.0f);
    float2 _376 = (_23.xy * RD_Buffer_S1_B1_Data_m93.xy) + RD_Buffer_S1_B1_Data_m93.zw;
    _39 = float3(_376.x, _376.y, _39.z);
    _58 = _RD_Tex_S2_B2.Sample(sampler_RD_Tex_S2_B2, _39.xy);
    float2 _392 = _58.yx * float2(RD_Buffer_S1_B1_Data_m94, RD_Buffer_S1_B1_Data_m95);
    _59 = float3(_392.x, _392.y, _59.z);
    _92 = _58.z + (-1.0f);
    _92 = (RD_Buffer_S1_B1_Data_m96 * _92) + 1.0f;
    _107 = _58.w * RD_Buffer_S1_B1_Data_m97;
    _60.x = (_59.x * (-0.959999978542327880859375f)) + 0.959999978542327880859375f;
    _60 = _57 * _60.xxx;
#if defined(RD_SCENE_LIGHTING)
    rdSceneDiffuseColor = lerp(rdSceneDiffuseColor, _60, _107);
    rdSceneOcclusion = lerp(1.0, _92, _107);
#endif

    _61 = (_52.xyz * _56.xyz) + (-0.039999999105930328369140625f).xxx;
    _61 = (_59.xxx * _61) + 0.039999999105930328369140625f.xxx;
    _61 *= RD_Buffer_S1_B1_Data_m101.xyz;
    _60 *= RD_Buffer_S1_B1_Data_m99.xyz;
    _58 = (_59.yyyy * float4(-1.0f, -0.0274999998509883880615234375f, -0.572000026702880859375f, 0.02199999988079071044921875f)) + float4(1.0f, 0.0425000004470348358154296875f, 1.03999996185302734375f, -0.039999999105930328369140625f);
    _59.x = _58.x * _58.x;
    _108 = _106 * (-9.27999973297119140625f);
    _108 = exp2(_108);
    _59.x = min(_59.x, _108);
    _59.x = (_59.x * _58.x) + _58.y;
    float2 _491 = (_59.xx * float2(-1.03999996185302734375f, 1.03999996185302734375f)) + _58.zw;
    _62 = float3(_491.x, _491.y, _62.z);
    _59.x = _61.y * 50.0f;
    _59.x = clamp(_59.x, 0.0f, 1.0f);
    _59.x *= _62.y;
    _61 = (_61 * _62.xxx) + _59.xxx;
    _59.x = _59.y * _59.y;
    _59.x = max(_59.x, 0.00200000009499490261077880859375f);
    _39.x = _59.x * _59.x;
    _81.x = (_95 * _39.x) + (-_95);
    _81.x = (_81.x * _95) + 1.000010013580322265625f;
    _39.x *= 0.3183098733425140380859375f;
    _81.x = (_81.x * _81.x) + 1.0000000116860974230803549289703e-07f;
    _39.x /= _81.x;
    _62 = _39.xxx * _61;
    _39 = _62 * RD_Buffer_S1_B1_Data_m102.xxx;
    _59.x = ((-_59.y) * 0.699999988079071044921875f) + 1.7000000476837158203125f;
    _59.x *= _59.y;
    _59.x *= 8.0f;
    _104 = dot(-_46.xyz, _33);
    _104 += _104;
    float3 _612 = (_33 * (-_104.xxx)) + (-_46.xyz);
    _46 = float4(_612.x, _612.y, _612.z, _46.w);
    float4 _627 = float4(RD_Buffer_S1_B1_Data_m45, RD_Buffer_S1_B1_Data_m44, RD_Buffer_S1_B1_Data_m45, RD_Buffer_S1_B1_Data_m45);
    bool2 _629 = bool4(float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).x < _627.x, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).y < _627.y, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).z < _627.z, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).w < _627.w).xy;
    _64 = bool4(_629.x, _629.y, _64.z, _64.w);
    _65 = _46.yyy * RD_Buffer_S1_B1_Data_m57[1u].xyz;
    _65 = (RD_Buffer_S1_B1_Data_m57[0u].xyz * _46.xxx) + _65;
    _65 = (RD_Buffer_S1_B1_Data_m57[2u].xyz * _46.zzz) + _65;
    bool3 _657 = _64.x.xxx;
    float3 _661 = float3(_657.x ? _65.x : _46.xyz.x, _657.y ? _65.y : _46.xyz.y, _657.z ? _65.z : _46.xyz.z);
    _46 = float4(_661.x, _661.y, _661.z, _46.w);
#if defined(RD_SCENE_LIGHTING)
    _46.xyz = RDSceneReflection(_46.xyz, _59.y);
#else
    _47 = _RD_Tex_S2_B7.SampleLevel(sampler_RD_Tex_S2_B7, _46.xyz, _59.x);
    float3 _674 = _47.www * _47.xyz;
    _46 = float4(_674.x, _674.y, _674.z, _46.w);
    float3 _681 = _46.xyz * 6.0f.xxx;
    _46 = float4(_681.x, _681.y, _681.z, _46.w);
#endif
    _61 *= _46.xyz;
    _61 *= RD_Buffer_S1_B1_Data_m103.xyz;
    _62 = _61 * RD_Buffer_S1_B1_Data_m104.xxx;
    float4 _712 = float4(RD_Buffer_S1_B1_Data_m52, RD_Buffer_S1_B1_Data_m51, RD_Buffer_S1_B1_Data_m53, RD_Buffer_S1_B1_Data_m52);
    bool3 _714 = bool4(float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).x < _712.x, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).y < _712.y, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).z < _712.z, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).w < _712.w).xyz;
    _50 = bool4(_714.x, _714.y, _714.z, _50.w);
    _59.x = dot(_39, float3(0.0396819151937961578369140625f, 0.4580217897891998291015625f, 0.0060965395532548427581787109375f));
    _59.x += (-RD_Buffer_S1_B1_Data_m76);
    _59.x = max(_59.x, 0.0f);
    _59.x = (_59.x * RD_Buffer_S1_B1_Data_m75) + _105;
    _105 = _50.x ? _59.x : _105;
    _61 = (_61 * RD_Buffer_S1_B1_Data_m104.xxx) + _39;
    _61 *= RD_Buffer_S1_B1_Data_m98.xyz;
    _60 = (_60 * RD_Buffer_S1_B1_Data_m100.xxx) + _62;
    _59 = _92.xxx * _60;
    _59 = (_61 * _100.xxx) + _59;
    _59 = ((-_52.xyz) * _56.xyz) + _59;
    _59 = (_107.xxx * _59) + _57;
    float4 _806 = float4(RD_Buffer_S1_B1_Data_m42, RD_Buffer_S1_B1_Data_m43, RD_Buffer_S1_B1_Data_m42, RD_Buffer_S1_B1_Data_m42);
    _45 = bool4(_806.x < float4(0.5f, 0.5f, 0.0f, 0.0f).x, _806.y < float4(0.5f, 0.5f, 0.0f, 0.0f).y, _806.z < float4(0.5f, 0.5f, 0.0f, 0.0f).z, _806.w < float4(0.5f, 0.5f, 0.0f, 0.0f).w).xy;
    _102 = _45.y || _45.x;
    if (_102)
    {
        _107 = 1.0f;
    }
    if (!_102)
    {
        _39.x = RD_Buffer_S1_B1_Data_m1[0u].z * 0.00999999977648258209228515625f;
        _39.y = RD_Buffer_S1_B1_Data_m1[1u].z * 0.00999999977648258209228515625f;
        _39.z = RD_Buffer_S1_B1_Data_m1[2u].z * 0.00999999977648258209228515625f;
        _39 = _38 + _39;
        float3 _844 = _39.yyy * RD_Buffer_S1_B1_Data_m41[1u].xyz;
        _63 = float4(_844.x, _63.y, _844.y, _844.z);
        float3 _855 = (RD_Buffer_S1_B1_Data_m41[0u].xyz * _39.xxx) + _63.xzw;
        _63 = float4(_855.x, _63.y, _855.y, _855.z);
        float3 _866 = (RD_Buffer_S1_B1_Data_m41[2u].xyz * _39.zzz) + _63.xzw;
        _63 = float4(_866.x, _63.y, _866.y, _866.z);
        float3 _874 = _63.xzw + RD_Buffer_S1_B1_Data_m41[3u].xyz;
        _63 = float4(_874.x, _63.y, _874.y, _874.z);
        bool2 _881 = bool4(_63.xxxz.x < 0.0f.xxxx.x, _63.xxxz.y < 0.0f.xxxx.y, _63.xxxz.z < 0.0f.xxxx.z, _63.xxxz.w < 0.0f.xxxx.w).xw;
        _50 = bool4(_881.x, _50.y, _50.z, _881.y);
        _67 = bool4(float4(1.0f, 1.0f, 0.0f, 0.0f).x < _63.xzxx.x, float4(1.0f, 1.0f, 0.0f, 0.0f).y < _63.xzxx.y, float4(1.0f, 1.0f, 0.0f, 0.0f).z < _63.xzxx.z, float4(1.0f, 1.0f, 0.0f, 0.0f).w < _63.xzxx.w).xy;
        _102 = _50.x || _67.x;
        _102 = _50.w || _102;
        _102 = _67.y || _102;
        if (_102)
        {
            _60.x = 1.0f;
        }
        if (!_102)
        {
            _100 = max(_63.w, 9.9999997473787516355514526367188e-06f);
            uint _918_dummy_parameter;
            _46.x = float2(int2(spvTextureSize(_RD_Tex_S2_B5, uint(0), _918_dummy_parameter))).x;
            uint _924_dummy_parameter;
            _46.w = float2(int2(spvTextureSize(_RD_Tex_S2_B5, uint(0), _924_dummy_parameter))).y;
            float2 _932 = 3.0f.xx / _46.xw;
            _46 = float4(_932.x, _46.y, _46.z, _932.y);
            float2 _939 = _39.yz + _39.xy;
            _39 = float3(_939.x, _939.y, _39.z);
            _39.x = dot(_39.xy, float2(12.98980045318603515625f, 78.233001708984375f));
            _39.x = sin(_39.x);
            _39.x *= 43758.546875f;
            _39.x = frac(_39.x);
            _39.x *= 6.283185482025146484375f;
            _65.x = cos(_39.x);
            _39.x = sin(_39.x);
            _68.x = -_39.x;
            _68.y = _65.x;
            _65.x = dot(_68.yx, float2(-0.94201624393463134765625f, -0.39906215667724609375f));
            _68.z = _39.x;
            _65.y = dot(_68.zy, float2(-0.94201624393463134765625f, -0.39906215667724609375f));
            float2 _1003 = (_65.xy * _46.xw) + _63.xz;
            _39 = float3(_1003.x, _1003.y, _39.z);
            float3 _1013 = float3(_39.xy, _100);
            _41 = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _1013.xy, _1013.z);
            _65.x = dot(_68.yx, float2(0.94558608531951904296875f, -0.768907248973846435546875f));
            _65.y = dot(_68.zy, float2(0.94558608531951904296875f, -0.768907248973846435546875f));
            _81 = (_65.xy * _46.xw) + _63.xz;
            float3 _1042 = float3(_81, _100);
            _82 = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _1042.xy, _1042.z);
            _39.x = _82 + _41;
            _65.x = dot(_68.yx, float2(-0.094184100627899169921875f, -0.929388701915740966796875f));
            _65.y = dot(_68.zy, float2(-0.094184100627899169921875f, -0.929388701915740966796875f));
            _81 = (_65.xy * _46.xw) + _63.xz;
            float3 _1075 = float3(_81, _100);
            _82 = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _1075.xy, _1075.z);
            _39.x = _82 + _39.x;
            _65.x = dot(_68.yx, float2(0.34495937824249267578125f, 0.29387760162353515625f));
            _65.y = dot(_68.zy, float2(0.34495937824249267578125f, 0.29387760162353515625f));
            _81 = (_65.xy * _46.xw) + _63.xz;
            float3 _1109 = float3(_81, _100);
            _82 = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _1109.xy, _1109.z);
            _39.x = _82 + _39.x;
            _65.x = dot(_68.yx, float2(-0.91588580608367919921875f, 0.4577143192291259765625f));
            _65.y = dot(_68.zy, float2(-0.91588580608367919921875f, 0.4577143192291259765625f));
            _81 = (_65.xy * _46.xw) + _63.xz;
            float3 _1143 = float3(_81, _100);
            _82 = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _1143.xy, _1143.z);
            _39.x = _82 + _39.x;
            _65.x = dot(_68.yx, float2(-0.8154423236846923828125f, -0.87912464141845703125f));
            _65.y = dot(_68.zy, float2(-0.8154423236846923828125f, -0.87912464141845703125f));
            _81 = (_65.xy * _46.xw) + _63.xz;
            float3 _1177 = float3(_81, _100);
            _82 = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _1177.xy, _1177.z);
            _39.x = _82 + _39.x;
            _65.x = dot(_68.yx, float2(-0.38277542591094970703125f, 0.2767684459686279296875f));
            _65.y = dot(_68.zy, float2(-0.38277542591094970703125f, 0.2767684459686279296875f));
            _81 = (_65.xy * _46.xw) + _63.xz;
            float3 _1211 = float3(_81, _100);
            _82 = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _1211.xy, _1211.z);
            _39.x = _82 + _39.x;
            _65.x = dot(_68.yx, float2(0.9748439788818359375f, 0.7564837932586669921875f));
            _65.y = dot(_68.zy, float2(0.9748439788818359375f, 0.7564837932586669921875f));
            _81 = (_65.xy * _46.xw) + _63.xz;
            float3 _1245 = float3(_81, _100);
            _82 = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _1245.xy, _1245.z);
            _39.x = _82 + _39.x;
            _65.x = dot(_68.yx, float2(0.4432332515716552734375f, -0.9751155376434326171875f));
            _65.y = dot(_68.zy, float2(0.4432332515716552734375f, -0.9751155376434326171875f));
            _81 = (_65.xy * _46.xw) + _63.xz;
            float3 _1279 = float3(_81, _100);
            _82 = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _1279.xy, _1279.z);
            _39.x = _82 + _39.x;
            _65.x = dot(_68.yx, float2(0.5374298095703125f, -0.473734200000762939453125f));
            _65.y = dot(_68.zy, float2(0.5374298095703125f, -0.473734200000762939453125f));
            _81 = (_65.xy * _46.xw) + _63.xz;
            float3 _1313 = float3(_81, _100);
            _82 = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _1313.xy, _1313.z);
            _39.x = _82 + _39.x;
            _65.x = dot(_68.yx, float2(-0.2649691104888916015625f, -0.418930232524871826171875f));
            _65.y = dot(_68.zy, float2(-0.2649691104888916015625f, -0.418930232524871826171875f));
            _81 = (_65.xy * _46.xw) + _63.xz;
            float3 _1347 = float3(_81, _100);
            _82 = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _1347.xy, _1347.z);
            _39.x = _82 + _39.x;
            _65.x = dot(_68.yx, float2(0.79197514057159423828125f, 0.19090187549591064453125f));
            _65.y = dot(_68.zy, float2(0.79197514057159423828125f, 0.19090187549591064453125f));
            _81 = (_65.xy * _46.xw) + _63.xz;
            float3 _1381 = float3(_81, _100);
            _82 = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _1381.xy, _1381.z);
            _39.x = _82 + _39.x;
            _65.x = dot(_68.yx, float2(-0.24188840389251708984375f, 0.997065067291259765625f));
            _65.y = dot(_68.zy, float2(-0.24188840389251708984375f, 0.997065067291259765625f));
            _81 = (_65.xy * _46.xw) + _63.xz;
            float3 _1415 = float3(_81, _100);
            _82 = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _1415.xy, _1415.z);
            _39.x = _82 + _39.x;
            _65.x = dot(_68.yx, float2(-0.8140995502471923828125f, 0.91437590122222900390625f));
            _65.y = dot(_68.zy, float2(-0.8140995502471923828125f, 0.91437590122222900390625f));
            _81 = (_65.xy * _46.xw) + _63.xz;
            float3 _1449 = float3(_81, _100);
            _82 = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _1449.xy, _1449.z);
            _39.x = _82 + _39.x;
            _65.x = dot(_68.yx, float2(0.1998412609100341796875f, 0.786413669586181640625f));
            _65.y = dot(_68.zy, float2(0.1998412609100341796875f, 0.786413669586181640625f));
            _81 = (_65.xy * _46.xw) + _63.xz;
            float3 _1483 = float3(_81, _100);
            _82 = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _1483.xy, _1483.z);
            _39.x = _82 + _39.x;
            _65.x = dot(_68.yx, float2(0.14383161067962646484375f, -0.141007900238037109375f));
            _65.y = dot(_68.zy, float2(0.14383161067962646484375f, -0.141007900238037109375f));
            _81 = (_65.xy * _46.xw) + _63.xz;
            float3 _1517 = float3(_81, _100);
            _101 = _RD_Tex_S2_B6.SampleCmpLevelZero(sampler_RD_Tex_S2_B6, _1517.xy, _1517.z);
            _100 = _101 + _39.x;
            _60.x = _100 * 0.0625f;
        }
        _84 = (-_60.x) + 1.0f;
        _107 = (RD_Buffer_S1_B1_Data_m39 * _84) + _60.x;
    }
    _98 *= _107;
    _39.x = (_98 * 0.5f) + 0.5f;
    float2 _1559 = (_23.xy * RD_Buffer_S1_B1_Data_m62.xy) + RD_Buffer_S1_B1_Data_m62.zw;
    _46 = float4(_1559.x, _46.y, _46.z, _1559.y);
    _56 = _RD_Tex_S2_B3.Sample(sampler_RD_Tex_S2_B3, _46.xw);
    _107 = _52.w + (-_56.y);
    _107 = (RD_Buffer_S1_B1_Data_m54 * _107) + _56.y;
    float4 _1591 = float4(RD_Buffer_S1_B1_Data_m49, RD_Buffer_S1_B1_Data_m49, RD_Buffer_S1_B1_Data_m50, RD_Buffer_S1_B1_Data_m47);
    bool3 _1593 = bool4(float4(0.100000001490116119384765625f, 0.0f, 0.100000001490116119384765625f, 0.100000001490116119384765625f).x < _1591.x, float4(0.100000001490116119384765625f, 0.0f, 0.100000001490116119384765625f, 0.100000001490116119384765625f).y < _1591.y, float4(0.100000001490116119384765625f, 0.0f, 0.100000001490116119384765625f, 0.100000001490116119384765625f).z < _1591.z, float4(0.100000001490116119384765625f, 0.0f, 0.100000001490116119384765625f, 0.100000001490116119384765625f).w < _1591.w).xzw;
    _64 = bool4(_1593.x, _64.y, _1593.y, _1593.z);
    if (_64.x)
    {
        _39.y = 0.5f;
        _66 = _RD_Tex_S2_B4.Sample(sampler_RD_Tex_S2_B4, _39.xy).xyz;
        _60 = _59 * _66;
        _61 = RD_Buffer_S1_B1_Data_m79.xxx * RD_Buffer_S1_B1_Data_m81;
        _60 = (_60 * _61) + (-_59);
        _59 = (float3(RD_Buffer_S1_B1_Data_m80, RD_Buffer_S1_B1_Data_m80, RD_Buffer_S1_B1_Data_m80) * _60) + _59;
    }
    _60 = _59 * RD_Buffer_S1_B1_Data_m69;
    _61 = _59 * RD_Buffer_S1_B1_Data_m67;
    _62 = _59 * RD_Buffer_S1_B1_Data_m68;
    _108 = _64.z ? RD_Buffer_S1_B1_Data_m14 : RD_Buffer_S1_B1_Data_m9;
    bool3 _1661 = _64.z.xxx;
    _69 = float3(_1661.x ? RD_Buffer_S1_B1_Data_m10.x : RD_Buffer_S1_B1_Data_m5.x, _1661.y ? RD_Buffer_S1_B1_Data_m10.y : RD_Buffer_S1_B1_Data_m5.y, _1661.z ? RD_Buffer_S1_B1_Data_m10.z : RD_Buffer_S1_B1_Data_m5.z);
    _60 *= _69;
    bool3 _1674 = _64.z.xxx;
    _69 = float3(_1674.x ? RD_Buffer_S1_B1_Data_m11.x : RD_Buffer_S1_B1_Data_m6.x, _1674.y ? RD_Buffer_S1_B1_Data_m11.y : RD_Buffer_S1_B1_Data_m6.y, _1674.z ? RD_Buffer_S1_B1_Data_m11.z : RD_Buffer_S1_B1_Data_m6.z);
    _70 = _61 * _69;
    bool3 _1687 = _64.z.xxx;
    _71 = float3(_1687.x ? RD_Buffer_S1_B1_Data_m12.x : RD_Buffer_S1_B1_Data_m7.x, _1687.y ? RD_Buffer_S1_B1_Data_m12.y : RD_Buffer_S1_B1_Data_m7.y, _1687.z ? RD_Buffer_S1_B1_Data_m12.z : RD_Buffer_S1_B1_Data_m7.z);
    _109 = (-_107) + 1.5f;
    _109 = floor(_109);
    _109 = (-_109) + 1.0f;
    _110 = _107 * 0.5f;
    float2 _1715 = (_107.xx * float2(1.2000000476837158203125f, 1.25f)) + float2(-0.100000001490116119384765625f, -0.119999997317790985107421875f);
    _72 = float3(_1715.x, _1715.y, _72.z);
    _111 = (-_72.y) + _72.x;
    _109 = (_109 * _111) + _72.y;
    _109 = _39.x + _109;
    _109 = (_109 * 0.5f) + 1.0f;
    _109 += (-RD_Buffer_S1_B1_Data_m65);
    _111 = _109 + (-1.0f);
    _111 = max(_111, -RD_Buffer_S1_B1_Data_m78);
    _111 = min(_111, RD_Buffer_S1_B1_Data_m78);
    _111 += RD_Buffer_S1_B1_Data_m78;
    _112 = RD_Buffer_S1_B1_Data_m78 + RD_Buffer_S1_B1_Data_m78;
    _111 /= _112;
    _111 = (-_111) + 1.0f;
    _109 = floor(_109);
    _109 = (-_109) + 1.0f;
    _109 = _50.y ? _111 : _109;
#if defined(RD_SCENE_LIGHTING)
    _109 = 1.0 + RDSceneMainShadow() * (_109 - 1.0);
#endif

    _111 = _108 * _109;
    _112 = _111;
    _112 = clamp(_112, 0.0f, 1.0f);
    _112 = (_112 * (-RD_Buffer_S1_B1_Data_m4)) + RD_Buffer_S1_B1_Data_m4;
    _61 = (_61 * _69) + (-_60);
    _61 = (_111.xxx * _61) + _60;
    _69.x = _39.x + _107;
    _69.x = (_69.x * 0.5f) + 1.0f;
    _69.x += (-RD_Buffer_S1_B1_Data_m66);
    _69.x = floor(_69.x);
    _69.x = (-_69.x) + 1.0f;
    _69.x = _108 * _69.x;
    _62 = (_62 * _71) + (-_70);
    _62 = (_69.xxx * _62) + _70;
    _69.x = _107 + 0.89999997615814208984375f;
    _69.x = floor(_69.x);
    _69.x = (-_69.x) + 1.0f;
    _87.x = _108 * _69.x;
    _62 = (-_61) + _62;
    _61 = (_87.xxx * _62) + _61;
    _95 = max(_95, 9.9999997473787516355514526367188e-05f);
    _62.x = (_95 * (-2.0f)) + 1.0f;
    _62.x = (RD_Buffer_S1_B1_Data_m46 * _62.x) + _95;
    _62.x = log2(_62.x);
    _62.x *= RD_Buffer_S1_B1_Data_m72;
    _62.x = exp2(_62.x);
    _62.x = _56.x + _62.x;
    _85 = RD_Buffer_S1_B1_Data_m77 + 1.0f;
    _62.x = (-_85) + _62.x;
    _62.x /= RD_Buffer_S1_B1_Data_m77;
    _62.x = clamp(_62.x, 0.0f, 1.0f);
    _85 = log2(_106);
    _85 *= RD_Buffer_S1_B1_Data_m70;
    _85 = exp2(_85);
    _93 = 1.0f / RD_Buffer_S1_B1_Data_m71;
    _85 = _93 * _85;
    _85 = clamp(_85, 0.0f, 1.0f);
    _93 = (_85 * (-2.0f)) + 3.0f;
    _85 *= _85;
    _85 *= _93;
    _85 = min(_85, 1.0f);
    _85 *= _62.x;
    _62.x = _64.y ? _85 : _62.x;
    _85 = _56.z * RD_Buffer_S1_B1_Data_m73;
    _59 *= _85.xxx;
    _59 *= RD_Buffer_S1_B1_Data_m74;
    _108 = (_109 * _108) + _87.x;
    _97 = _108 >= 9.9999997473787516355514526367188e-05f;
    _108 = float(_97);
    _109 = (_62.x * RD_Buffer_S1_B1_Data_m58) + (-_62.x);
    _108 = (_108 * _109) + _62.x;
    _108 = _50.z ? _108 : _62.x;
    _59 *= _108.xxx;
    _61 = (_59 * RD_Buffer_S1_B1_Data_m3) + _61;
    if (_64.w)
    {
        _95 = dot(_33, RD_Buffer_S1_B1_Data_m60);
        _95 = clamp(_95, 0.0f, 1.0f);
        _108 = (-_106) + 1.0f;
        _108 += (-RD_Buffer_S1_B1_Data_m83);
        _109 = RD_Buffer_S1_B1_Data_m82 + (-RD_Buffer_S1_B1_Data_m83);
        _109 = 1.0f / _109;
        _108 *= _109;
        _108 = clamp(_108, 0.0f, 1.0f);
        _109 = _108 * _108;
        _108 = (_108 * (-2.0f)) + 3.0f;
        _108 *= _109;
        _109 = _103 + RD_Buffer_S1_B1_Data_m86;
        _99 = _109 >= 0.0f;
        _100 = _108 * RD_Buffer_S1_B1_Data_m84;
        _39 = _100.xxx * RD_Buffer_S1_B1_Data_m85;
        bool3 _2095 = _99.xxx;
        _62 = float3(_2095.x ? _39.x : 0.0f.xxx.x, _2095.y ? _39.y : 0.0f.xxx.y, _2095.z ? _39.z : 0.0f.xxx.z);
        bool3 _2101 = _64.z.xxx;
        _87 = float3(_2101.x ? RD_Buffer_S1_B1_Data_m13.x : RD_Buffer_S1_B1_Data_m8.x, _2101.y ? RD_Buffer_S1_B1_Data_m13.y : RD_Buffer_S1_B1_Data_m8.y, _2101.z ? RD_Buffer_S1_B1_Data_m13.z : RD_Buffer_S1_B1_Data_m8.z);
        _62 *= _87;
        _36 = (-_36) + _38;
        _36.x = dot(_36, _36);
        _73.x = (-RD_Buffer_S1_B1_Data_m87) + RD_Buffer_S1_B1_Data_m88;
        _36.x += (-RD_Buffer_S1_B1_Data_m87);
        _73.x = 1.0f / _73.x;
        _36.x = _73.x * _36.x;
        _36.x = clamp(_36.x, 0.0f, 1.0f);
        _73.x = (_36.x * (-2.0f)) + 3.0f;
        _36.x *= _36.x;
        _36.x *= _73.x;
        _36.x = (RD_Buffer_S1_B1_Data_m59 * (-_36.x)) + 1.0f;
        _73.x = (-_36.x) + 1.0f;
        _36.x = (RD_Buffer_S1_B1_Data_m48 * _73.x) + _36.x;
        _95 *= _36.x;
        _36 = (_95.xxx * _62) + _61;
        bool3 _2207 = ((gl_FrontFacing ? 4294967295u : 0u) != 0u).xxx;
        _61 = float3(_2207.x ? _36.x : _61.x, _2207.y ? _36.y : _61.y, _2207.z ? _36.z : _61.z);
    }
    _62 = _51 * _61;
    _59 = (_59 * RD_Buffer_S1_B1_Data_m3) + _60;
#if defined(RD_SCENE_LIGHTING)
    _95 = 0.0;
#else
    _95 = min(RD_Buffer_S1_B1_Data_m33, 3.0f);
#endif
    _96 = int(_95);
    _106 = (-_106) + 1.0f;
    _106 = log2(_106);
    _60.x = 0.0f;
    _60.y = 0.0f;
    _60.z = 0.0f;
    for (; _2234 < _96; _2234++)
    {
        _80.x = 0.100000001490116119384765625f < RD_Buffer_S1_B1_Data_m27[_2234].w;
        if (_80.x)
        {
            _80 = bool4(0.0f.xxxx.x == RD_Buffer_S1_B1_Data_m25[_2234].xyzz.x, 0.0f.xxxx.y == RD_Buffer_S1_B1_Data_m25[_2234].xyzz.y, 0.0f.xxxx.z == RD_Buffer_S1_B1_Data_m25[_2234].xyzz.z, 0.0f.xxxx.w == RD_Buffer_S1_B1_Data_m25[_2234].xyzz.w).xyz;
            _80.x = _80.y && _80.x;
            _80.x = _80.z && _80.x;
            int _2279 = int(_80.x) * (-1);
            _89 = _129(_2279);
            _99 = 0.0f < RD_Buffer_S1_B1_Data_m29[_2234].w;
            _89 = int((uint(_99) * 4294967295u) | uint(_89));
            if (_89 != 0)
            {
                _39 = (RD_Buffer_S1_B1_Data_m2.xxx * (-RD_Buffer_S1_B1_Data_m0)) + RD_Buffer_S1_B1_Data_m26[_2234].xyz;
                float4 _2316 = RD_Buffer_S1_B1_Data_m30[_2234].w.xxxx;
                _91 = any(bool4(0.0f.xxxx.x != _2316.x, 0.0f.xxxx.y != _2316.y, 0.0f.xxxx.z != _2316.z, 0.0f.xxxx.w != _2316.w));
                _39 = (-_38) + _39;
                _108 = dot(_39, _39);
                _109 = sqrt(_108);
                _87.x = max(9.9999997473787516355514526367188e-06f, RD_Buffer_S1_B1_Data_m26[_2234].w);
                _109 /= _87.x;
                _109 = min(_109, 1.0f);
                _109 = (-_109) + 1.0f;
                _108 = rsqrt(_108);
                _87 = _39 * _108.xxx;
                _102 = 0.5f < RD_Buffer_S1_B1_Data_m31[_2234].w;
                if (_102)
                {
                    _108 = dot(RD_Buffer_S1_B1_Data_m31[_2234].xyz, _87);
                    _102 = _108 >= RD_Buffer_S1_B1_Data_m32[_2234].x;
                    if (_102)
                    {
                        _70.x = 1.0f;
                    }
                    else
                    {
                        _102 = RD_Buffer_S1_B1_Data_m32[_2234].y >= _108;
                        _108 += (-RD_Buffer_S1_B1_Data_m32[_2234].y);
                        _70.y = (-RD_Buffer_S1_B1_Data_m32[_2234].y) + RD_Buffer_S1_B1_Data_m32[_2234].x;
                        _108 /= _70.y;
                        _108 *= _108;
                        _70.x = _102 ? 0.0f : _108;
                    }
                }
                else
                {
                    _70.x = 1.0f;
                }
                _108 = _109 * _70.x;
                _100 = dot(_87, _33);
                _100 = clamp(_100, 0.0f, 1.0f);
                if (_91)
                {
                    _91 = _100 >= 0.0500000007450580596923828125f;
                    _109 = float(_91);
                }
                else
                {
                    _109 = 1.0f;
                }
                _101 = _100;
            }
            else
            {
                _108 = 0.0f;
                _109 = 1.0f;
                _101 = 1.0f;
            }
            if (!_80.x)
            {
                _87.x = _101 + (-RD_Buffer_S1_B1_Data_m28[_2234].x);
                _94 = 1.0f / RD_Buffer_S1_B1_Data_m28[_2234].y;
                _87.x = _94 * _87.x;
                _87.x = clamp(_87.x, 0.0f, 1.0f);
                _94 = (_87.x * (-2.0f)) + 3.0f;
                _87.x *= _87.x;
                _87.x = (_94 * _87.x) + _110;
                _87.x = clamp(_87.x, 0.0f, 1.0f);
                _70 = RD_Buffer_S1_B1_Data_m25[_2234].xyz + (-RD_Buffer_S1_B1_Data_m27[_2234].xyz);
                _87 = (_87.xxx * _70) + RD_Buffer_S1_B1_Data_m27[_2234].xyz;
                _70 = (-_87) + RD_Buffer_S1_B1_Data_m27[_2234].xyz;
                _87 = (_69.xxx * _70) + _87;
                _87 = _59 * _87;
                _86 = _87;
            }
            else
            {
                _86.x = 0.0f;
                _86.y = 0.0f;
                _86.z = 0.0f;
            }
            _77 = _99 ? int(gl_FrontFacing ? 4294967295u : 0u) : 0;
            if (_77 != 0)
            {
                _70.x = max(1.0f, RD_Buffer_S1_B1_Data_m28[_2234].z);
                _70.x = _106 * _70.x;
                _70.x = exp2(_70.x);
                _70.x += (-0.5f);
                _88 = 1.0f / RD_Buffer_S1_B1_Data_m28[_2234].w;
                _70.x = _88 * _70.x;
                _70.x = clamp(_70.x, 0.0f, 1.0f);
                _88 = (_70.x * (-2.0f)) + 3.0f;
                _70.x *= _70.x;
                _70.x *= _88;
                _70 = _70.xxx * RD_Buffer_S1_B1_Data_m29[_2234].xyz;
                _70 *= RD_Buffer_S1_B1_Data_m29[_2234].www;
                _70 = _109.xxx * _70;
                _86 = (_70 * _107.xxx) + _86;
            }
            _73 = _108.xxx * _86;
            _74 = _73;
        }
        else
        {
            _39 = (RD_Buffer_S1_B1_Data_m2.xxx * (-RD_Buffer_S1_B1_Data_m0)) + RD_Buffer_S1_B1_Data_m26[_2234].xyz;
            bool3 _2613 = bool4(0.0f.xxxx.x == RD_Buffer_S1_B1_Data_m25[_2234].xyzx.x, 0.0f.xxxx.y == RD_Buffer_S1_B1_Data_m25[_2234].xyzx.y, 0.0f.xxxx.z == RD_Buffer_S1_B1_Data_m25[_2234].xyzx.z, 0.0f.xxxx.w == RD_Buffer_S1_B1_Data_m25[_2234].xyzx.w).xyz;
            _50 = bool4(_2613.x, _2613.y, _2613.z, _50.w);
            _50.x = _50.y && _50.x;
            _50.x = _50.z && _50.x;
            if (_50.x)
            {
                _70.x = 0.0f;
                _70.y = 0.0f;
                _70.z = 0.0f;
            }
            _39 = (-_38) + _39;
            _108 = dot(_39, _39);
            _109 = sqrt(_108);
            _108 = rsqrt(_108);
            _71 = _39 * _108.xxx;
            _113 = _109 + 1.0f;
            _113 += (-RD_Buffer_S1_B1_Data_m25[_2234].w);
            _113 = max(_113, 9.9999997473787516355514526367188e-06f);
            _113 = 1.0f / _113;
            _113 = min(_113, 1.0f);
            _72.x = max(9.9999997473787516355514526367188e-06f, RD_Buffer_S1_B1_Data_m26[_2234].w);
            _109 /= _72.x;
            _109 = min(_109, 1.0f);
            _109 = (-_109) + 1.0f;
            _72 = (_39 * _108.xxx) + (-_33);
            _72 = (_113.xxx * _72) + _33;
            _108 = dot(_71, _72);
            _108 = clamp(_108, 0.0f, 1.0f);
            _108 = _109 * _108;
            _71 = _108.xxx * RD_Buffer_S1_B1_Data_m25[_2234].xyz;
            bool3 _2708 = _50.x.xxx;
            _70 = float3(_2708.x ? _70.x : _71.x, _2708.y ? _70.y : _71.y, _2708.z ? _70.z : _71.z);
            _74 = _62 * _70;
        }
        _60 = _74 + _60;
    }
    float3 _2724 = (_61 * _51) + _60;
#if defined(RD_SCENE_LIGHTING)
    _2724 += RDSceneDiffuse(rdSceneNormal, rdSceneDiffuseColor, rdSceneOcclusion);
#endif

    _35 = float4(_2724.x, _2724.y, _2724.z, _35.w);
    _51.x = _112 + 1.0f;
    _51.x *= _105;
    _35.w = _51.x * RD_Buffer_S1_B1_Data_m20;
    _51 = _57 * RD_Buffer_S1_B1_Data_m18.xxx;
    _51 *= float3(RD_Buffer_S1_B1_Data_m19.x, RD_Buffer_S1_B1_Data_m19.y, RD_Buffer_S1_B1_Data_m19.z);
    float3 _2761 = _56.www * _51;
    _37 = float4(_2761.x, _2761.y, _2761.z, _37.w);
    _51.x = (-RD_Buffer_S1_B1_Data_m20) + RD_Buffer_S1_B1_Data_m21;
    _37.w = (_51.x * _56.w) + RD_Buffer_S1_B1_Data_m20;
    _35 += _37;
    _51.x = (-abs(_103)) + 1.0f;
    _51.x = max(_51.x, 0.001000000047497451305389404296875f);
    _51.x = log2(_51.x);
    _51.x *= RD_Buffer_S1_B1_Data_m90;
    _51.x = exp2(_51.x);
    _51 = _51.xxx * RD_Buffer_S1_B1_Data_m89.xyz;
    _51 = (float3(RD_Buffer_S1_B1_Data_m91, RD_Buffer_S1_B1_Data_m91, RD_Buffer_S1_B1_Data_m91) * _51) + _35.xyz;
    _57 = RD_Buffer_S1_B1_Data_m17 * RD_Buffer_S1_B1_Data_m63.xyz;
    _51 *= _57;
    _35.w = max(_35.w, 0.0f);
    _57 = _51 * RD_Buffer_S1_B1_Data_m23.xyz;
    _57 = (_57 * RD_Buffer_S1_B1_Data_m24.xxx) + (-_51);
    _51 = (float3(RD_Buffer_S1_B1_Data_m22, RD_Buffer_S1_B1_Data_m22, RD_Buffer_S1_B1_Data_m22) * _57) + _51;
    _105 = RD_Buffer_S1_B1_Data_m92;
    _105 = clamp(_105, 0.0f, 1.0f);
    _57.x = dot(_51, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f));
    _57 = (-_51) + _57.xxx;
    float3 _2893 = (_105.xxx * _57) + _51;
    _35 = float4(_2893.x, _2893.y, _2893.z, _35.w);
    _51.x = RD_Buffer_S1_B1_Data_m37 * RD_Buffer_S1_B1_Data_m64;
    _83 = (-_28) + 1.0f;
    _51.x = _83 * _51.x;
    _37 = (-_35) + RD_Buffer_S1_B1_Data_m36;
    _30 = (_51.xxxx * _37) + _35;
}

void frag_main()
{
    float3 _2957 = 0.0f.xxx;
    _138();
    if (_2 != 0u)
    {
        _2952 = _2935[((uint(gl_FragCoord.x) & 1u) << 1u) | (uint(gl_FragCoord.y) & 1u)];
        _2956 = (_2 >> 0u) & 3u;
        switch (_2956)
        {
            case 1u:
            {
                _2957 = (_2952 * 2.0f).xxx;
                _2960 = 15.0f.xxx;
                break;
            }
            case 2u:
            {
                _2957 = _2952.xxx;
                _2960 = 31.0f.xxx;
                break;
            }
            case 3u:
            {
                _2957 = float3(_2952, _2952 * 0.5f, _2952);
                _2960 = float3(31.0f, 63.0f, 31.0f);
                break;
            }
        }
        float3 _2985 = _30.xyz + _2957;
        _30 = float4(_2985.x, _2985.y, _2985.z, _30.w);
        float3 _2994 = round(_30.xyz * _2960) / _2960;
        _30 = float4(_2994.x, _2994.y, _2994.z, _30.w);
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
    _23 = stage_input._23;
    _24 = stage_input._24;
    _25 = stage_input._25;
    _26 = stage_input._26;
    _28 = stage_input._28;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output._30 = _30;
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
    float4 _23 : TEXCOORD0;
    float4 _24 : TEXCOORD1;
    float4 _25 : TEXCOORD2;
    float4 _26 : TEXCOORD3;
    float _28 : TEXCOORD4;
    float4 rdOriginalClip : TEXCOORD15;
    float4 positionCS : SV_Position;
};

RDVertexOutput RDVertex(RDVertexInput input)
{
    RDVertexOutput output;
#if defined(RD_SCENE_LIGHTING)
    output.rdPositionWS = TransformObjectToWorld(input.positionOS);
#endif

    output._23 = input.source0.xyzw;
    output._24 = input.source1.xyzw;
    output._25 = input.source2.xyzw;
    output._26 = input.source3.xyzw;
    output._28 = input.source4.x;
    output.rdOriginalClip = input.captureClip;
#if defined(RD_CAPTURE)
    output.positionCS = RDCapturePosition(input.captureClip);
#else
    output.positionCS = TransformObjectToHClip(input.positionOS);
#endif
    return output;
}
