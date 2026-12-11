// Frame 8161, EID 468, fragment resource 75206. Generated from captured SPIR-V.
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

struct _127
{
    float _m0;
    float _m1;
    float _m2;
    float _m3;
};

static const float _3050[4] = { -0.01171875f, 0.00390625f, 0.01171875f, -0.00390625f };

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
    float RD_Buffer_S1_B1_Data_m56 : packoffset(c60.w);
    float RD_Buffer_S1_B1_Data_m57 : packoffset(c61);
    float4 RD_Buffer_S1_B1_Data_m58 : packoffset(c62);
    float RD_Buffer_S1_B1_Data_m59 : packoffset(c63);
    float4 RD_Buffer_S1_B1_Data_m60[4] : packoffset(c64);
    float RD_Buffer_S1_B1_Data_m61 : packoffset(c68);
    float RD_Buffer_S1_B1_Data_m62 : packoffset(c68.y);
    float3 RD_Buffer_S1_B1_Data_m63 : packoffset(c69);
    float4 RD_Buffer_S1_B1_Data_m64 : packoffset(c70);
    float4 RD_Buffer_S1_B1_Data_m65 : packoffset(c71);
    float4 RD_Buffer_S1_B1_Data_m66 : packoffset(c72);
    float RD_Buffer_S1_B1_Data_m67 : packoffset(c73);
    float RD_Buffer_S1_B1_Data_m68 : packoffset(c73.y);
    float RD_Buffer_S1_B1_Data_m69 : packoffset(c73.z);
    float3 RD_Buffer_S1_B1_Data_m70 : packoffset(c74);
    float3 RD_Buffer_S1_B1_Data_m71 : packoffset(c75);
    float3 RD_Buffer_S1_B1_Data_m72 : packoffset(c76);
    float RD_Buffer_S1_B1_Data_m73 : packoffset(c76.w);
    float RD_Buffer_S1_B1_Data_m74 : packoffset(c77);
    float RD_Buffer_S1_B1_Data_m75 : packoffset(c77.y);
    float RD_Buffer_S1_B1_Data_m76 : packoffset(c77.z);
    float3 RD_Buffer_S1_B1_Data_m77 : packoffset(c78);
    float RD_Buffer_S1_B1_Data_m78 : packoffset(c78.w);
    float RD_Buffer_S1_B1_Data_m79 : packoffset(c79);
    float RD_Buffer_S1_B1_Data_m80 : packoffset(c79.y);
    float RD_Buffer_S1_B1_Data_m81 : packoffset(c79.z);
    float RD_Buffer_S1_B1_Data_m82 : packoffset(c79.w);
    float RD_Buffer_S1_B1_Data_m83 : packoffset(c80);
    float3 RD_Buffer_S1_B1_Data_m84 : packoffset(c81);
    float RD_Buffer_S1_B1_Data_m85 : packoffset(c81.w);
    float RD_Buffer_S1_B1_Data_m86 : packoffset(c82);
    float RD_Buffer_S1_B1_Data_m87 : packoffset(c82.y);
    float3 RD_Buffer_S1_B1_Data_m88 : packoffset(c83);
    float RD_Buffer_S1_B1_Data_m89 : packoffset(c83.w);
    float RD_Buffer_S1_B1_Data_m90 : packoffset(c84);
    float RD_Buffer_S1_B1_Data_m91 : packoffset(c84.y);
    float4 RD_Buffer_S1_B1_Data_m92 : packoffset(c85);
    float RD_Buffer_S1_B1_Data_m93 : packoffset(c86);
    float RD_Buffer_S1_B1_Data_m94 : packoffset(c86.y);
    float RD_Buffer_S1_B1_Data_m95 : packoffset(c86.z);
    float4 RD_Buffer_S1_B1_Data_m96 : packoffset(c87);
    float RD_Buffer_S1_B1_Data_m97 : packoffset(c88);
    float RD_Buffer_S1_B1_Data_m98 : packoffset(c88.y);
    float RD_Buffer_S1_B1_Data_m99 : packoffset(c88.z);
    float RD_Buffer_S1_B1_Data_m100 : packoffset(c88.w);
    float4 RD_Buffer_S1_B1_Data_m101 : packoffset(c89);
    float4 RD_Buffer_S1_B1_Data_m102 : packoffset(c90);
    float RD_Buffer_S1_B1_Data_m103 : packoffset(c91);
    float4 RD_Buffer_S1_B1_Data_m104 : packoffset(c92);
    float RD_Buffer_S1_B1_Data_m105 : packoffset(c93);
    float4 RD_Buffer_S1_B1_Data_m106 : packoffset(c94);
    float RD_Buffer_S1_B1_Data_m107 : packoffset(c95);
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
    _127 RD_Buffer_S0_B0_Data_m7 : packoffset(c4);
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
SamplerState sampler_RD_Tex_S2_B6;
Texture2D<float4> _RD_Tex_S2_B7;
SamplerComparisonState sampler_RD_Tex_S2_B7;
TextureCube<float4> _RD_Tex_S2_B8;
SamplerState sampler_RD_Tex_S2_B8;

static float4 gl_FragCoord;
static bool gl_FrontFacing;
static float4 _24;
static float4 _25;
static float4 _26;
static float4 _27;
static float _29;
static float4 _30;
static float4 _31;
static float4 _33;

struct SPIRV_Cross_Input
{
#if defined(RD_SCENE_LIGHTING)
    float3 rdPositionWS : TEXCOORD14;
#endif
    float4 _24 : TEXCOORD0;
    float4 _25 : TEXCOORD1;
    float4 _26 : TEXCOORD2;
    float4 _27 : TEXCOORD3;
    float4 _30 : TEXCOORD4;
    float4 _31 : TEXCOORD5;
    float _29 : TEXCOORD6;

    float4 rdOriginalClip : TEXCOORD15;    float4 gl_FragCoord : SV_Position;
    bool gl_FrontFacing : SV_IsFrontFace;
};

struct SPIRV_Cross_Output
{
    float4 _33 : SV_Target0;
};
#if defined(RD_SCENE_LIGHTING)
#define RD_Buffer_S1_B1_Data_m0 (RDSceneCameraPosition())
#define RD_Buffer_S1_B1_Data_m15 (RDSceneMainColor())
#define RD_Buffer_S1_B1_Data_m16 (RDSceneMainDirection())
#define RD_Buffer_S1_B1_Data_m63 (RDSceneMainDirection())
#endif
static float3 _36;
static float4 _38;
static float3 _39;
static float4 _40;
static float3 _41;
static float3 _42;
static float _44;
static bool2 _48;
static float4 _49;
static float4 _50;
static bool4 _53;
static float3 _54;
static float4 _55;
static float2 _58;
static float4 _59;
static float3 _60;
static float4 _61;
static float3 _62;
static float3 _63;
static float3 _64;
static float3 _65;
static float4 _66;
static bool4 _67;
static float3 _68;
static float3 _69;
static bool2 _70;
static float3 _71;
static float3 _72;
static float3 _73;
static float3 _74;
static float3 _75;
static float3 _76;
static float3 _77;
static int _80;
static bool3 _83;
static float2 _84;
static float _85;
static bool2 _86;
static float _87;
static float _88;
static float _89;
static float3 _90;
static float3 _91;
static float _92;
static int _93;
static bool _95;
static float _96;
static float _97;
static float _98;
static float _99;
static int _100;
static bool _101;
static float _102;
static bool _103;
static float _104;
static float _105;
static bool _106;
static float _107;
static float _108;
static float _109;
static float _110;
static float _111;
static float _112;
static float _113;
static float _114;
static float _115;
static float _116;
static float _117;
static float _3067;
static uint _3071;
static float3 _3075 = 255.0f.xxx;

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

int _133(int _134)
{
    return (-_134) - 1;
}

void _142()
{
    int _2349 = 0;
    float2 _155 = (_24.xy * RD_Buffer_S1_B1_Data_m35.xy) + RD_Buffer_S1_B1_Data_m35.zw;
    _36 = float3(_155.x, _155.y, _36.z);
    float3 _162 = _RD_Tex_S2_B0.Sample(sampler_RD_Tex_S2_B0, _36.xy).xyz;
    _38 = float4(_162.x, _162.y, _162.z, _38.w);
    _36 = (_38.xyz * 2.0f.xxx) + (-1.0f).xxx;
    float2 _182 = _36.xy * float2(RD_Buffer_S1_B1_Data_m34, RD_Buffer_S1_B1_Data_m34);
    _36 = float3(_182.x, _182.y, _36.z);
    _39.x = dot(_25.xyz, _36);
    _39.y = dot(_26.xyz, _36);
    _39.z = dot(_27.xyz, _36);
    _36.x = dot(_39, _39);
    _36.x = rsqrt(_36.x);
    _36 = _36.xxx * _39;
    _39 = (RD_Buffer_S1_B1_Data_m2.xxx * (-RD_Buffer_S1_B1_Data_m0)) + RD_Buffer_S1_B1_Data_m0;
    _41.x = _25.w;
    _41.y = _26.w;
    _41.z = _27.w;
    _42 = _39 + (-_41);
    _99 = dot(_42, _42);
    _99 = rsqrt(_99);
    float3 _248 = _99.xxx * _42;
    _49 = float4(_248.x, _248.y, _248.z, _49.w);
    _103 = 0.5f < RD_Buffer_S1_B1_Data_m43;
    if (_103)
    {
        _54 = RD_Buffer_S1_B1_Data_m15 * RD_Buffer_S1_B1_Data_m41.xyz;
        float3 _277 = ((-RD_Buffer_S1_B1_Data_m15) * RD_Buffer_S1_B1_Data_m41.xyz) + RD_Buffer_S1_B1_Data_m15;
        _55 = float4(_277.x, _277.y, _277.z, _55.w);
        _54 = (_25.www * _55.xyz) + _54;
    }
    else
    {
        _54 = RD_Buffer_S1_B1_Data_m15;
    }
    _58 = (_24.xy * RD_Buffer_S1_B1_Data_m64.xy) + RD_Buffer_S1_B1_Data_m64.zw;
    _55 = _RD_Tex_S2_B1.Sample(sampler_RD_Tex_S2_B1, _58);
    _109 = (-_55.w) + 1.0f;
    _109 = (RD_Buffer_S1_B1_Data_m57 * _109) + _55.w;
    _59 = RD_Buffer_S1_B1_Data_m58 * RD_Buffer_S1_B1_Data_m59.xxxx;
    _60 = _55.xyz * _59.xyz;
#if defined(RD_SCENE_LIGHTING)
    float3 rdSceneDiffuseColor = _60;
    float rdSceneOcclusion = 1.0;
#endif

    _109 *= _59.w;
    _102 = dot(_36, RD_Buffer_S1_B1_Data_m16);
#if defined(RD_SCENE_LIGHTING)
    float3 rdSceneNormal = _36;
#endif

    _104 = _102;
    _104 = clamp(_104, 0.0f, 1.0f);
    _107 = dot(_36, _49.xyz);
    _110 = _107;
    _110 = clamp(_110, 0.0f, 1.0f);
    _42 = (_42 * _99.xxx) + RD_Buffer_S1_B1_Data_m16;
    _99 = dot(_42, _42);
    _99 = rsqrt(_99);
    _42 = _99.xxx * _42;
    _99 = dot(_36, _42);
    _99 = clamp(_99, 0.0f, 1.0f);
    float2 _380 = (_24.xy * RD_Buffer_S1_B1_Data_m96.xy) + RD_Buffer_S1_B1_Data_m96.zw;
    _42 = float3(_380.x, _380.y, _42.z);
    _61 = _RD_Tex_S2_B2.Sample(sampler_RD_Tex_S2_B2, _42.xy);
    float2 _396 = _61.yx * float2(RD_Buffer_S1_B1_Data_m97, RD_Buffer_S1_B1_Data_m98);
    _62 = float3(_396.x, _396.y, _62.z);
    _96 = _61.z + (-1.0f);
    _96 = (RD_Buffer_S1_B1_Data_m99 * _96) + 1.0f;
    _111 = _61.w * RD_Buffer_S1_B1_Data_m100;
    _63.x = (_62.x * (-0.959999978542327880859375f)) + 0.959999978542327880859375f;
    _63 = _60 * _63.xxx;
#if defined(RD_SCENE_LIGHTING)
    rdSceneDiffuseColor = lerp(rdSceneDiffuseColor, _63, _111);
    rdSceneOcclusion = lerp(1.0, _96, _111);
#endif

    _64 = (_55.xyz * _59.xyz) + (-0.039999999105930328369140625f).xxx;
    _64 = (_62.xxx * _64) + 0.039999999105930328369140625f.xxx;
    _64 *= RD_Buffer_S1_B1_Data_m104.xyz;
    _63 *= RD_Buffer_S1_B1_Data_m102.xyz;
    _61 = (_62.yyyy * float4(-1.0f, -0.0274999998509883880615234375f, -0.572000026702880859375f, 0.02199999988079071044921875f)) + float4(1.0f, 0.0425000004470348358154296875f, 1.03999996185302734375f, -0.039999999105930328369140625f);
    _62.x = _61.x * _61.x;
    _112 = _110 * (-9.27999973297119140625f);
    _112 = exp2(_112);
    _62.x = min(_62.x, _112);
    _62.x = (_62.x * _61.x) + _61.y;
    float2 _495 = (_62.xx * float2(-1.03999996185302734375f, 1.03999996185302734375f)) + _61.zw;
    _65 = float3(_495.x, _495.y, _65.z);
    _62.x = _64.y * 50.0f;
    _62.x = clamp(_62.x, 0.0f, 1.0f);
    _62.x *= _65.y;
    _64 = (_64 * _65.xxx) + _62.xxx;
    _62.x = _62.y * _62.y;
    _62.x = max(_62.x, 0.00200000009499490261077880859375f);
    _42.x = _62.x * _62.x;
    _84.x = (_99 * _42.x) + (-_99);
    _84.x = (_84.x * _99) + 1.000010013580322265625f;
    _42.x *= 0.3183098733425140380859375f;
    _84.x = (_84.x * _84.x) + 1.0000000116860974230803549289703e-07f;
    _42.x /= _84.x;
    _65 = _42.xxx * _64;
    _42 = _65 * RD_Buffer_S1_B1_Data_m105.xxx;
    _62.x = ((-_62.y) * 0.699999988079071044921875f) + 1.7000000476837158203125f;
    _62.x *= _62.y;
    _62.x *= 8.0f;
    _108 = dot(-_49.xyz, _36);
    _108 += _108;
    float3 _616 = (_36 * (-_108.xxx)) + (-_49.xyz);
    _49 = float4(_616.x, _616.y, _616.z, _49.w);
    float4 _631 = float4(RD_Buffer_S1_B1_Data_m48, RD_Buffer_S1_B1_Data_m47, RD_Buffer_S1_B1_Data_m48, RD_Buffer_S1_B1_Data_m48);
    bool2 _633 = bool4(float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).x < _631.x, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).y < _631.y, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).z < _631.z, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).w < _631.w).xy;
    _67 = bool4(_633.x, _633.y, _67.z, _67.w);
    _68 = _49.yyy * RD_Buffer_S1_B1_Data_m60[1u].xyz;
    _68 = (RD_Buffer_S1_B1_Data_m60[0u].xyz * _49.xxx) + _68;
    _68 = (RD_Buffer_S1_B1_Data_m60[2u].xyz * _49.zzz) + _68;
    bool3 _661 = _67.x.xxx;
    float3 _665 = float3(_661.x ? _68.x : _49.xyz.x, _661.y ? _68.y : _49.xyz.y, _661.z ? _68.z : _49.xyz.z);
    _49 = float4(_665.x, _665.y, _665.z, _49.w);
#if defined(RD_SCENE_LIGHTING)
    _49.xyz = RDSceneReflection(_49.xyz, _62.y);
#else
    _50 = _RD_Tex_S2_B8.SampleLevel(sampler_RD_Tex_S2_B8, _49.xyz, _62.x);
    float3 _678 = _50.www * _50.xyz;
    _49 = float4(_678.x, _678.y, _678.z, _49.w);
    float3 _685 = _49.xyz * 6.0f.xxx;
    _49 = float4(_685.x, _685.y, _685.z, _49.w);
#endif
    _64 *= _49.xyz;
    _64 *= RD_Buffer_S1_B1_Data_m106.xyz;
    _65 = _64 * RD_Buffer_S1_B1_Data_m107.xxx;
    float4 _716 = float4(RD_Buffer_S1_B1_Data_m55, RD_Buffer_S1_B1_Data_m54, RD_Buffer_S1_B1_Data_m56, RD_Buffer_S1_B1_Data_m55);
    bool3 _718 = bool4(float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).x < _716.x, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).y < _716.y, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).z < _716.z, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).w < _716.w).xyz;
    _53 = bool4(_718.x, _718.y, _718.z, _53.w);
    _62.x = dot(_42, float3(0.0396819151937961578369140625f, 0.4580217897891998291015625f, 0.0060965395532548427581787109375f));
    _62.x += (-RD_Buffer_S1_B1_Data_m79);
    _62.x = max(_62.x, 0.0f);
    _62.x = (_62.x * RD_Buffer_S1_B1_Data_m78) + _109;
    _109 = _53.x ? _62.x : _109;
    _64 = (_64 * RD_Buffer_S1_B1_Data_m107.xxx) + _42;
    _64 *= RD_Buffer_S1_B1_Data_m101.xyz;
    _63 = (_63 * RD_Buffer_S1_B1_Data_m103.xxx) + _65;
    _62 = _96.xxx * _63;
    _62 = (_64 * _104.xxx) + _62;
    _62 = ((-_55.xyz) * _59.xyz) + _62;
    _62 = (_111.xxx * _62) + _60;
    float4 _810 = float4(RD_Buffer_S1_B1_Data_m45, RD_Buffer_S1_B1_Data_m46, RD_Buffer_S1_B1_Data_m45, RD_Buffer_S1_B1_Data_m45);
    _48 = bool4(_810.x < float4(0.5f, 0.5f, 0.0f, 0.0f).x, _810.y < float4(0.5f, 0.5f, 0.0f, 0.0f).y, _810.z < float4(0.5f, 0.5f, 0.0f, 0.0f).z, _810.w < float4(0.5f, 0.5f, 0.0f, 0.0f).w).xy;
    _106 = _48.y || _48.x;
    if (_106)
    {
        _111 = 1.0f;
    }
    if (!_106)
    {
        _42.x = RD_Buffer_S1_B1_Data_m1[0u].z * 0.00999999977648258209228515625f;
        _42.y = RD_Buffer_S1_B1_Data_m1[1u].z * 0.00999999977648258209228515625f;
        _42.z = RD_Buffer_S1_B1_Data_m1[2u].z * 0.00999999977648258209228515625f;
        _42 = _41 + _42;
        float3 _848 = _42.yyy * RD_Buffer_S1_B1_Data_m44[1u].xyz;
        _66 = float4(_848.x, _66.y, _848.y, _848.z);
        float3 _859 = (RD_Buffer_S1_B1_Data_m44[0u].xyz * _42.xxx) + _66.xzw;
        _66 = float4(_859.x, _66.y, _859.y, _859.z);
        float3 _870 = (RD_Buffer_S1_B1_Data_m44[2u].xyz * _42.zzz) + _66.xzw;
        _66 = float4(_870.x, _66.y, _870.y, _870.z);
        float3 _878 = _66.xzw + RD_Buffer_S1_B1_Data_m44[3u].xyz;
        _66 = float4(_878.x, _66.y, _878.y, _878.z);
        bool2 _885 = bool4(_66.xxxz.x < 0.0f.xxxx.x, _66.xxxz.y < 0.0f.xxxx.y, _66.xxxz.z < 0.0f.xxxx.z, _66.xxxz.w < 0.0f.xxxx.w).xw;
        _53 = bool4(_885.x, _53.y, _53.z, _885.y);
        _70 = bool4(float4(1.0f, 1.0f, 0.0f, 0.0f).x < _66.xzxx.x, float4(1.0f, 1.0f, 0.0f, 0.0f).y < _66.xzxx.y, float4(1.0f, 1.0f, 0.0f, 0.0f).z < _66.xzxx.z, float4(1.0f, 1.0f, 0.0f, 0.0f).w < _66.xzxx.w).xy;
        _106 = _53.x || _70.x;
        _106 = _53.w || _106;
        _106 = _70.y || _106;
        if (_106)
        {
            _63.x = 1.0f;
        }
        if (!_106)
        {
            _104 = max(_66.w, 9.9999997473787516355514526367188e-06f);
            uint _922_dummy_parameter;
            _49.x = float2(int2(spvTextureSize(_RD_Tex_S2_B6, uint(0), _922_dummy_parameter))).x;
            uint _928_dummy_parameter;
            _49.w = float2(int2(spvTextureSize(_RD_Tex_S2_B6, uint(0), _928_dummy_parameter))).y;
            float2 _936 = 3.0f.xx / _49.xw;
            _49 = float4(_936.x, _49.y, _49.z, _936.y);
            float2 _943 = _42.yz + _42.xy;
            _42 = float3(_943.x, _943.y, _42.z);
            _42.x = dot(_42.xy, float2(12.98980045318603515625f, 78.233001708984375f));
            _42.x = sin(_42.x);
            _42.x *= 43758.546875f;
            _42.x = frac(_42.x);
            _42.x *= 6.283185482025146484375f;
            _68.x = cos(_42.x);
            _42.x = sin(_42.x);
            _71.x = -_42.x;
            _71.y = _68.x;
            _68.x = dot(_71.yx, float2(-0.94201624393463134765625f, -0.39906215667724609375f));
            _71.z = _42.x;
            _68.y = dot(_71.zy, float2(-0.94201624393463134765625f, -0.39906215667724609375f));
            float2 _1007 = (_68.xy * _49.xw) + _66.xz;
            _42 = float3(_1007.x, _1007.y, _42.z);
            float3 _1017 = float3(_42.xy, _104);
            _44 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1017.xy, _1017.z);
            _68.x = dot(_71.yx, float2(0.94558608531951904296875f, -0.768907248973846435546875f));
            _68.y = dot(_71.zy, float2(0.94558608531951904296875f, -0.768907248973846435546875f));
            _84 = (_68.xy * _49.xw) + _66.xz;
            float3 _1046 = float3(_84, _104);
            _85 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1046.xy, _1046.z);
            _42.x = _85 + _44;
            _68.x = dot(_71.yx, float2(-0.094184100627899169921875f, -0.929388701915740966796875f));
            _68.y = dot(_71.zy, float2(-0.094184100627899169921875f, -0.929388701915740966796875f));
            _84 = (_68.xy * _49.xw) + _66.xz;
            float3 _1079 = float3(_84, _104);
            _85 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1079.xy, _1079.z);
            _42.x = _85 + _42.x;
            _68.x = dot(_71.yx, float2(0.34495937824249267578125f, 0.29387760162353515625f));
            _68.y = dot(_71.zy, float2(0.34495937824249267578125f, 0.29387760162353515625f));
            _84 = (_68.xy * _49.xw) + _66.xz;
            float3 _1113 = float3(_84, _104);
            _85 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1113.xy, _1113.z);
            _42.x = _85 + _42.x;
            _68.x = dot(_71.yx, float2(-0.91588580608367919921875f, 0.4577143192291259765625f));
            _68.y = dot(_71.zy, float2(-0.91588580608367919921875f, 0.4577143192291259765625f));
            _84 = (_68.xy * _49.xw) + _66.xz;
            float3 _1147 = float3(_84, _104);
            _85 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1147.xy, _1147.z);
            _42.x = _85 + _42.x;
            _68.x = dot(_71.yx, float2(-0.8154423236846923828125f, -0.87912464141845703125f));
            _68.y = dot(_71.zy, float2(-0.8154423236846923828125f, -0.87912464141845703125f));
            _84 = (_68.xy * _49.xw) + _66.xz;
            float3 _1181 = float3(_84, _104);
            _85 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1181.xy, _1181.z);
            _42.x = _85 + _42.x;
            _68.x = dot(_71.yx, float2(-0.38277542591094970703125f, 0.2767684459686279296875f));
            _68.y = dot(_71.zy, float2(-0.38277542591094970703125f, 0.2767684459686279296875f));
            _84 = (_68.xy * _49.xw) + _66.xz;
            float3 _1215 = float3(_84, _104);
            _85 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1215.xy, _1215.z);
            _42.x = _85 + _42.x;
            _68.x = dot(_71.yx, float2(0.9748439788818359375f, 0.7564837932586669921875f));
            _68.y = dot(_71.zy, float2(0.9748439788818359375f, 0.7564837932586669921875f));
            _84 = (_68.xy * _49.xw) + _66.xz;
            float3 _1249 = float3(_84, _104);
            _85 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1249.xy, _1249.z);
            _42.x = _85 + _42.x;
            _68.x = dot(_71.yx, float2(0.4432332515716552734375f, -0.9751155376434326171875f));
            _68.y = dot(_71.zy, float2(0.4432332515716552734375f, -0.9751155376434326171875f));
            _84 = (_68.xy * _49.xw) + _66.xz;
            float3 _1283 = float3(_84, _104);
            _85 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1283.xy, _1283.z);
            _42.x = _85 + _42.x;
            _68.x = dot(_71.yx, float2(0.5374298095703125f, -0.473734200000762939453125f));
            _68.y = dot(_71.zy, float2(0.5374298095703125f, -0.473734200000762939453125f));
            _84 = (_68.xy * _49.xw) + _66.xz;
            float3 _1317 = float3(_84, _104);
            _85 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1317.xy, _1317.z);
            _42.x = _85 + _42.x;
            _68.x = dot(_71.yx, float2(-0.2649691104888916015625f, -0.418930232524871826171875f));
            _68.y = dot(_71.zy, float2(-0.2649691104888916015625f, -0.418930232524871826171875f));
            _84 = (_68.xy * _49.xw) + _66.xz;
            float3 _1351 = float3(_84, _104);
            _85 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1351.xy, _1351.z);
            _42.x = _85 + _42.x;
            _68.x = dot(_71.yx, float2(0.79197514057159423828125f, 0.19090187549591064453125f));
            _68.y = dot(_71.zy, float2(0.79197514057159423828125f, 0.19090187549591064453125f));
            _84 = (_68.xy * _49.xw) + _66.xz;
            float3 _1385 = float3(_84, _104);
            _85 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1385.xy, _1385.z);
            _42.x = _85 + _42.x;
            _68.x = dot(_71.yx, float2(-0.24188840389251708984375f, 0.997065067291259765625f));
            _68.y = dot(_71.zy, float2(-0.24188840389251708984375f, 0.997065067291259765625f));
            _84 = (_68.xy * _49.xw) + _66.xz;
            float3 _1419 = float3(_84, _104);
            _85 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1419.xy, _1419.z);
            _42.x = _85 + _42.x;
            _68.x = dot(_71.yx, float2(-0.8140995502471923828125f, 0.91437590122222900390625f));
            _68.y = dot(_71.zy, float2(-0.8140995502471923828125f, 0.91437590122222900390625f));
            _84 = (_68.xy * _49.xw) + _66.xz;
            float3 _1453 = float3(_84, _104);
            _85 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1453.xy, _1453.z);
            _42.x = _85 + _42.x;
            _68.x = dot(_71.yx, float2(0.1998412609100341796875f, 0.786413669586181640625f));
            _68.y = dot(_71.zy, float2(0.1998412609100341796875f, 0.786413669586181640625f));
            _84 = (_68.xy * _49.xw) + _66.xz;
            float3 _1487 = float3(_84, _104);
            _85 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1487.xy, _1487.z);
            _42.x = _85 + _42.x;
            _68.x = dot(_71.yx, float2(0.14383161067962646484375f, -0.141007900238037109375f));
            _68.y = dot(_71.zy, float2(0.14383161067962646484375f, -0.141007900238037109375f));
            _84 = (_68.xy * _49.xw) + _66.xz;
            float3 _1521 = float3(_84, _104);
            _105 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1521.xy, _1521.z);
            _104 = _105 + _42.x;
            _63.x = _104 * 0.0625f;
        }
        _88 = (-_63.x) + 1.0f;
        _111 = (RD_Buffer_S1_B1_Data_m42 * _88) + _63.x;
    }
    _102 *= _111;
    _42.x = (_102 * 0.5f) + 0.5f;
    float2 _1563 = (_24.xy * RD_Buffer_S1_B1_Data_m65.xy) + RD_Buffer_S1_B1_Data_m65.zw;
    _49 = float4(_1563.x, _49.y, _49.z, _1563.y);
    _59 = _RD_Tex_S2_B3.Sample(sampler_RD_Tex_S2_B3, _49.xw);
    _111 = _55.w + (-_59.y);
    _111 = (RD_Buffer_S1_B1_Data_m57 * _111) + _59.y;
    float4 _1595 = float4(RD_Buffer_S1_B1_Data_m52, RD_Buffer_S1_B1_Data_m52, RD_Buffer_S1_B1_Data_m53, RD_Buffer_S1_B1_Data_m50);
    bool3 _1597 = bool4(float4(0.100000001490116119384765625f, 0.0f, 0.100000001490116119384765625f, 0.100000001490116119384765625f).x < _1595.x, float4(0.100000001490116119384765625f, 0.0f, 0.100000001490116119384765625f, 0.100000001490116119384765625f).y < _1595.y, float4(0.100000001490116119384765625f, 0.0f, 0.100000001490116119384765625f, 0.100000001490116119384765625f).z < _1595.z, float4(0.100000001490116119384765625f, 0.0f, 0.100000001490116119384765625f, 0.100000001490116119384765625f).w < _1595.w).xzw;
    _67 = bool4(_1597.x, _67.y, _1597.y, _1597.z);
    if (_67.x)
    {
        _42.y = 0.5f;
        _69 = _RD_Tex_S2_B4.Sample(sampler_RD_Tex_S2_B4, _42.xy).xyz;
        _63 = _62 * _69;
        _64 = RD_Buffer_S1_B1_Data_m82.xxx * RD_Buffer_S1_B1_Data_m84;
        _63 = (_63 * _64) + (-_62);
        _62 = (float3(RD_Buffer_S1_B1_Data_m83, RD_Buffer_S1_B1_Data_m83, RD_Buffer_S1_B1_Data_m83) * _63) + _62;
    }
    _63 = _62 * RD_Buffer_S1_B1_Data_m72;
    _64 = _62 * RD_Buffer_S1_B1_Data_m70;
    _65 = _62 * RD_Buffer_S1_B1_Data_m71;
    _112 = _67.z ? RD_Buffer_S1_B1_Data_m14 : RD_Buffer_S1_B1_Data_m9;
    bool3 _1665 = _67.z.xxx;
    _72 = float3(_1665.x ? RD_Buffer_S1_B1_Data_m10.x : RD_Buffer_S1_B1_Data_m5.x, _1665.y ? RD_Buffer_S1_B1_Data_m10.y : RD_Buffer_S1_B1_Data_m5.y, _1665.z ? RD_Buffer_S1_B1_Data_m10.z : RD_Buffer_S1_B1_Data_m5.z);
    _63 *= _72;
    bool3 _1678 = _67.z.xxx;
    _72 = float3(_1678.x ? RD_Buffer_S1_B1_Data_m11.x : RD_Buffer_S1_B1_Data_m6.x, _1678.y ? RD_Buffer_S1_B1_Data_m11.y : RD_Buffer_S1_B1_Data_m6.y, _1678.z ? RD_Buffer_S1_B1_Data_m11.z : RD_Buffer_S1_B1_Data_m6.z);
    _73 = _64 * _72;
    bool3 _1691 = _67.z.xxx;
    _74 = float3(_1691.x ? RD_Buffer_S1_B1_Data_m12.x : RD_Buffer_S1_B1_Data_m7.x, _1691.y ? RD_Buffer_S1_B1_Data_m12.y : RD_Buffer_S1_B1_Data_m7.y, _1691.z ? RD_Buffer_S1_B1_Data_m12.z : RD_Buffer_S1_B1_Data_m7.z);
    _113 = (-_111) + 1.5f;
    _113 = floor(_113);
    _113 = (-_113) + 1.0f;
    _114 = _111 * 0.5f;
    float2 _1719 = (_111.xx * float2(1.2000000476837158203125f, 1.25f)) + float2(-0.100000001490116119384765625f, -0.119999997317790985107421875f);
    _75 = float3(_1719.x, _1719.y, _75.z);
    _115 = (-_75.y) + _75.x;
    _113 = (_113 * _115) + _75.y;
    _113 = _42.x + _113;
    _113 = (_113 * 0.5f) + 1.0f;
    _113 += (-RD_Buffer_S1_B1_Data_m68);
    _115 = _113 + (-1.0f);
    _115 = max(_115, -RD_Buffer_S1_B1_Data_m81);
    _115 = min(_115, RD_Buffer_S1_B1_Data_m81);
    _115 += RD_Buffer_S1_B1_Data_m81;
    _116 = RD_Buffer_S1_B1_Data_m81 + RD_Buffer_S1_B1_Data_m81;
    _115 /= _116;
    _115 = (-_115) + 1.0f;
    _113 = floor(_113);
    _113 = (-_113) + 1.0f;
    _113 = _53.y ? _115 : _113;
    float3 _1788 = _31.xyz / _31.www;
    _49 = float4(_1788.x, _1788.y, _49.z, _1788.z);
    float3 _1795 = (_49.xyw * 0.5f.xxx) + 0.5f.xxx;
    _49 = float4(_1795.x, _1795.y, _49.z, _1795.z);
    _86 = bool4(_49.xyxx.x >= float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).x, _49.xyxx.y >= float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).y, _49.xyxx.z >= float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).z, _49.xyxx.w >= float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).w).xy;
    _84.x = float(_86.x);
    _84.y = float(_86.y);
    _70 = bool4(float4(0.89999997615814208984375f, 0.89999997615814208984375f, 0.0f, 0.0f).x >= _49.xyxx.x, float4(0.89999997615814208984375f, 0.89999997615814208984375f, 0.0f, 0.0f).y >= _49.xyxx.y, float4(0.89999997615814208984375f, 0.89999997615814208984375f, 0.0f, 0.0f).z >= _49.xyxx.z, float4(0.89999997615814208984375f, 0.89999997615814208984375f, 0.0f, 0.0f).w >= _49.xyxx.w).xy;
    _68.x = float(_70.x);
    _68.y = float(_70.y);
    _102 = _84.x * _68.x;
    _102 = _84.y * _102;
    _104 = dot(_36, RD_Buffer_S1_B1_Data_m38);
    _104 = ((-_104) * _104) + 1.0f;
    _104 = sqrt(_104);
    _104 = (RD_Buffer_S1_B1_Data_m37 * _104) + RD_Buffer_S1_B1_Data_m36;
    _104 = (-_104) + _49.w;
    _104 = min(_104, 0.99800002574920654296875f);
    _55 = _RD_Tex_S2_B5.Sample(sampler_RD_Tex_S2_B5, _49.xy);
    _84.x = dot(_55, float4(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f, 6.0308629201699659461155533790588e-08f));
    _106 = _84.x >= _104;
    _102 = ((-_102) * _68.y) + 1.0f;
#if defined(RD_SCENE_LIGHTING)
    _102 = RDSceneMainShadow();
#else
    _102 = _106 ? 1.0f : _102;
#endif
    _113 += (-1.0f);
    _113 = (_102 * _113) + 1.0f;
    _115 = _112 * _113;
    _116 = _115;
    _116 = clamp(_116, 0.0f, 1.0f);
    _116 = (_116 * (-RD_Buffer_S1_B1_Data_m4)) + RD_Buffer_S1_B1_Data_m4;
    _64 = (_64 * _72) + (-_63);
    _64 = (_115.xxx * _64) + _63;
    _72.x = _42.x + _111;
    _72.x = (_72.x * 0.5f) + 1.0f;
    _72.x += (-RD_Buffer_S1_B1_Data_m69);
    _72.x = floor(_72.x);
    _72.x = (-_72.x) + 1.0f;
    _72.x = _112 * _72.x;
    _65 = (_65 * _74) + (-_73);
    _65 = (_72.xxx * _65) + _73;
    _72.x = _111 + 0.89999997615814208984375f;
    _72.x = floor(_72.x);
    _72.x = (-_72.x) + 1.0f;
    _91.x = _112 * _72.x;
    _65 = (-_64) + _65;
    _64 = (_91.xxx * _65) + _64;
    _99 = max(_99, 9.9999997473787516355514526367188e-05f);
    _65.x = (_99 * (-2.0f)) + 1.0f;
    _65.x = (RD_Buffer_S1_B1_Data_m49 * _65.x) + _99;
    _65.x = log2(_65.x);
    _65.x *= RD_Buffer_S1_B1_Data_m75;
    _65.x = exp2(_65.x);
    _65.x = _59.x + _65.x;
    _89 = RD_Buffer_S1_B1_Data_m80 + 1.0f;
    _65.x = (-_89) + _65.x;
    _65.x /= RD_Buffer_S1_B1_Data_m80;
    _65.x = clamp(_65.x, 0.0f, 1.0f);
    _89 = log2(_110);
    _89 *= RD_Buffer_S1_B1_Data_m73;
    _89 = exp2(_89);
    _97 = 1.0f / RD_Buffer_S1_B1_Data_m74;
    _89 = _97 * _89;
    _89 = clamp(_89, 0.0f, 1.0f);
    _97 = (_89 * (-2.0f)) + 3.0f;
    _89 *= _89;
    _89 *= _97;
    _89 = min(_89, 1.0f);
    _89 *= _65.x;
    _65.x = _67.y ? _89 : _65.x;
    _89 = _59.z * RD_Buffer_S1_B1_Data_m76;
    _62 *= _89.xxx;
    _62 *= RD_Buffer_S1_B1_Data_m77;
    _112 = (_113 * _112) + _91.x;
    _101 = _112 >= 9.9999997473787516355514526367188e-05f;
    _112 = float(_101);
    _113 = (_65.x * RD_Buffer_S1_B1_Data_m61) + (-_65.x);
    _112 = (_112 * _113) + _65.x;
    _112 = _53.z ? _112 : _65.x;
    _62 *= _112.xxx;
    _64 = (_62 * RD_Buffer_S1_B1_Data_m3) + _64;
    if (_67.w)
    {
        _99 = dot(_36, RD_Buffer_S1_B1_Data_m63);
        _99 = clamp(_99, 0.0f, 1.0f);
        _112 = (-_110) + 1.0f;
        _112 += (-RD_Buffer_S1_B1_Data_m86);
        _113 = RD_Buffer_S1_B1_Data_m85 + (-RD_Buffer_S1_B1_Data_m86);
        _113 = 1.0f / _113;
        _112 *= _113;
        _112 = clamp(_112, 0.0f, 1.0f);
        _113 = _112 * _112;
        _112 = (_112 * (-2.0f)) + 3.0f;
        _112 *= _113;
        _113 = _107 + RD_Buffer_S1_B1_Data_m89;
        _103 = _113 >= 0.0f;
        _104 = _112 * RD_Buffer_S1_B1_Data_m87;
        _42 = _104.xxx * RD_Buffer_S1_B1_Data_m88;
        bool3 _2206 = _103.xxx;
        _65 = float3(_2206.x ? _42.x : 0.0f.xxx.x, _2206.y ? _42.y : 0.0f.xxx.y, _2206.z ? _42.z : 0.0f.xxx.z);
        bool3 _2212 = _67.z.xxx;
        _91 = float3(_2212.x ? RD_Buffer_S1_B1_Data_m13.x : RD_Buffer_S1_B1_Data_m8.x, _2212.y ? RD_Buffer_S1_B1_Data_m13.y : RD_Buffer_S1_B1_Data_m8.y, _2212.z ? RD_Buffer_S1_B1_Data_m13.z : RD_Buffer_S1_B1_Data_m8.z);
        _65 *= _91;
        _65 *= _30.www;
        _39 = (-_39) + _41;
        _39.x = dot(_39, _39);
        _76.x = (-RD_Buffer_S1_B1_Data_m90) + RD_Buffer_S1_B1_Data_m91;
        _39.x += (-RD_Buffer_S1_B1_Data_m90);
        _76.x = 1.0f / _76.x;
        _39.x = _76.x * _39.x;
        _39.x = clamp(_39.x, 0.0f, 1.0f);
        _76.x = (_39.x * (-2.0f)) + 3.0f;
        _39.x *= _39.x;
        _39.x *= _76.x;
        _39.x = (RD_Buffer_S1_B1_Data_m62 * (-_39.x)) + 1.0f;
        _76.x = (-_39.x) + 1.0f;
        _39.x = (RD_Buffer_S1_B1_Data_m51 * _76.x) + _39.x;
        _99 *= _39.x;
        _39 = (_99.xxx * _65) + _64;
        bool3 _2322 = ((gl_FrontFacing ? 4294967295u : 0u) != 0u).xxx;
        _64 = float3(_2322.x ? _39.x : _64.x, _2322.y ? _39.y : _64.y, _2322.z ? _39.z : _64.z);
    }
    _65 = _54 * _64;
    _62 = (_62 * RD_Buffer_S1_B1_Data_m3) + _63;
#if defined(RD_SCENE_LIGHTING)
    _99 = 0.0;
#else
    _99 = min(RD_Buffer_S1_B1_Data_m33, 3.0f);
#endif
    _100 = int(_99);
    _110 = (-_110) + 1.0f;
    _110 = log2(_110);
    _63.x = 0.0f;
    _63.y = 0.0f;
    _63.z = 0.0f;
    for (; _2349 < _100; _2349++)
    {
        _83.x = 0.100000001490116119384765625f < RD_Buffer_S1_B1_Data_m27[_2349].w;
        if (_83.x)
        {
            _83 = bool4(0.0f.xxxx.x == RD_Buffer_S1_B1_Data_m25[_2349].xyzz.x, 0.0f.xxxx.y == RD_Buffer_S1_B1_Data_m25[_2349].xyzz.y, 0.0f.xxxx.z == RD_Buffer_S1_B1_Data_m25[_2349].xyzz.z, 0.0f.xxxx.w == RD_Buffer_S1_B1_Data_m25[_2349].xyzz.w).xyz;
            _83.x = _83.y && _83.x;
            _83.x = _83.z && _83.x;
            int _2394 = int(_83.x) * (-1);
            _93 = _133(_2394);
            _103 = 0.0f < RD_Buffer_S1_B1_Data_m29[_2349].w;
            _93 = int((uint(_103) * 4294967295u) | uint(_93));
            if (_93 != 0)
            {
                _42 = (RD_Buffer_S1_B1_Data_m2.xxx * (-RD_Buffer_S1_B1_Data_m0)) + RD_Buffer_S1_B1_Data_m26[_2349].xyz;
                float4 _2431 = RD_Buffer_S1_B1_Data_m30[_2349].w.xxxx;
                _95 = any(bool4(0.0f.xxxx.x != _2431.x, 0.0f.xxxx.y != _2431.y, 0.0f.xxxx.z != _2431.z, 0.0f.xxxx.w != _2431.w));
                _42 = (-_41) + _42;
                _112 = dot(_42, _42);
                _113 = sqrt(_112);
                _91.x = max(9.9999997473787516355514526367188e-06f, RD_Buffer_S1_B1_Data_m26[_2349].w);
                _113 /= _91.x;
                _113 = min(_113, 1.0f);
                _113 = (-_113) + 1.0f;
                _112 = rsqrt(_112);
                _91 = _42 * _112.xxx;
                _106 = 0.5f < RD_Buffer_S1_B1_Data_m31[_2349].w;
                if (_106)
                {
                    _112 = dot(RD_Buffer_S1_B1_Data_m31[_2349].xyz, _91);
                    _106 = _112 >= RD_Buffer_S1_B1_Data_m32[_2349].x;
                    if (_106)
                    {
                        _73.x = 1.0f;
                    }
                    else
                    {
                        _106 = RD_Buffer_S1_B1_Data_m32[_2349].y >= _112;
                        _112 += (-RD_Buffer_S1_B1_Data_m32[_2349].y);
                        _73.y = (-RD_Buffer_S1_B1_Data_m32[_2349].y) + RD_Buffer_S1_B1_Data_m32[_2349].x;
                        _112 /= _73.y;
                        _112 *= _112;
                        _73.x = _106 ? 0.0f : _112;
                    }
                }
                else
                {
                    _73.x = 1.0f;
                }
                _112 = _113 * _73.x;
                _104 = dot(_91, _36);
                _104 = clamp(_104, 0.0f, 1.0f);
                if (_95)
                {
                    _95 = _104 >= 0.0500000007450580596923828125f;
                    _113 = float(_95);
                }
                else
                {
                    _113 = 1.0f;
                }
                _105 = _104;
            }
            else
            {
                _112 = 0.0f;
                _113 = 1.0f;
                _105 = 1.0f;
            }
            if (!_83.x)
            {
                _91.x = _105 + (-RD_Buffer_S1_B1_Data_m28[_2349].x);
                _98 = 1.0f / RD_Buffer_S1_B1_Data_m28[_2349].y;
                _91.x = _98 * _91.x;
                _91.x = clamp(_91.x, 0.0f, 1.0f);
                _98 = (_91.x * (-2.0f)) + 3.0f;
                _91.x *= _91.x;
                _91.x = (_98 * _91.x) + _114;
                _91.x = clamp(_91.x, 0.0f, 1.0f);
                _73 = RD_Buffer_S1_B1_Data_m25[_2349].xyz + (-RD_Buffer_S1_B1_Data_m27[_2349].xyz);
                _91 = (_91.xxx * _73) + RD_Buffer_S1_B1_Data_m27[_2349].xyz;
                _73 = (-_91) + RD_Buffer_S1_B1_Data_m27[_2349].xyz;
                _91 = (_72.xxx * _73) + _91;
                _91 = _62 * _91;
                _90 = _91;
            }
            else
            {
                _90.x = 0.0f;
                _90.y = 0.0f;
                _90.z = 0.0f;
            }
            _80 = _103 ? int(gl_FrontFacing ? 4294967295u : 0u) : 0;
            if (_80 != 0)
            {
                _73.x = max(1.0f, RD_Buffer_S1_B1_Data_m28[_2349].z);
                _73.x = _110 * _73.x;
                _73.x = exp2(_73.x);
                _73.x += (-0.5f);
                _92 = 1.0f / RD_Buffer_S1_B1_Data_m28[_2349].w;
                _73.x = _92 * _73.x;
                _73.x = clamp(_73.x, 0.0f, 1.0f);
                _92 = (_73.x * (-2.0f)) + 3.0f;
                _73.x *= _73.x;
                _73.x *= _92;
                _73 = _73.xxx * RD_Buffer_S1_B1_Data_m29[_2349].xyz;
                _73 *= RD_Buffer_S1_B1_Data_m29[_2349].www;
                _73 = _113.xxx * _73;
                _90 = (_73 * _111.xxx) + _90;
            }
            _76 = _112.xxx * _90;
            _77 = _76;
        }
        else
        {
            _42 = (RD_Buffer_S1_B1_Data_m2.xxx * (-RD_Buffer_S1_B1_Data_m0)) + RD_Buffer_S1_B1_Data_m26[_2349].xyz;
            bool3 _2728 = bool4(0.0f.xxxx.x == RD_Buffer_S1_B1_Data_m25[_2349].xyzx.x, 0.0f.xxxx.y == RD_Buffer_S1_B1_Data_m25[_2349].xyzx.y, 0.0f.xxxx.z == RD_Buffer_S1_B1_Data_m25[_2349].xyzx.z, 0.0f.xxxx.w == RD_Buffer_S1_B1_Data_m25[_2349].xyzx.w).xyz;
            _53 = bool4(_2728.x, _2728.y, _2728.z, _53.w);
            _53.x = _53.y && _53.x;
            _53.x = _53.z && _53.x;
            if (_53.x)
            {
                _73.x = 0.0f;
                _73.y = 0.0f;
                _73.z = 0.0f;
            }
            _42 = (-_41) + _42;
            _112 = dot(_42, _42);
            _113 = sqrt(_112);
            _112 = rsqrt(_112);
            _74 = _42 * _112.xxx;
            _117 = _113 + 1.0f;
            _117 += (-RD_Buffer_S1_B1_Data_m25[_2349].w);
            _117 = max(_117, 9.9999997473787516355514526367188e-06f);
            _117 = 1.0f / _117;
            _117 = min(_117, 1.0f);
            _75.x = max(9.9999997473787516355514526367188e-06f, RD_Buffer_S1_B1_Data_m26[_2349].w);
            _113 /= _75.x;
            _113 = min(_113, 1.0f);
            _113 = (-_113) + 1.0f;
            _75 = (_42 * _112.xxx) + (-_36);
            _75 = (_117.xxx * _75) + _36;
            _112 = dot(_74, _75);
            _112 = clamp(_112, 0.0f, 1.0f);
            _112 = _113 * _112;
            _74 = _112.xxx * RD_Buffer_S1_B1_Data_m25[_2349].xyz;
            bool3 _2823 = _53.x.xxx;
            _73 = float3(_2823.x ? _73.x : _74.x, _2823.y ? _73.y : _74.y, _2823.z ? _73.z : _74.z);
            _77 = _65 * _73;
        }
        _63 = _77 + _63;
    }
    float3 _2839 = (_64 * _54) + _63;
#if defined(RD_SCENE_LIGHTING)
    _2839 += RDSceneDiffuse(rdSceneNormal, rdSceneDiffuseColor, rdSceneOcclusion);
#endif

    _38 = float4(_2839.x, _2839.y, _2839.z, _38.w);
    _54.x = _116 + 1.0f;
    _54.x *= _109;
    _38.w = _54.x * RD_Buffer_S1_B1_Data_m20;
    _54 = _60 * RD_Buffer_S1_B1_Data_m18.xxx;
    _54 *= float3(RD_Buffer_S1_B1_Data_m19.x, RD_Buffer_S1_B1_Data_m19.y, RD_Buffer_S1_B1_Data_m19.z);
    float3 _2876 = _59.www * _54;
    _40 = float4(_2876.x, _2876.y, _2876.z, _40.w);
    _54.x = (-RD_Buffer_S1_B1_Data_m20) + RD_Buffer_S1_B1_Data_m21;
    _40.w = (_54.x * _59.w) + RD_Buffer_S1_B1_Data_m20;
    _38 += _40;
    _54.x = (-abs(_107)) + 1.0f;
    _54.x = max(_54.x, 0.001000000047497451305389404296875f);
    _54.x = log2(_54.x);
    _54.x *= RD_Buffer_S1_B1_Data_m93;
    _54.x = exp2(_54.x);
    _54 = _54.xxx * RD_Buffer_S1_B1_Data_m92.xyz;
    _54 = (float3(RD_Buffer_S1_B1_Data_m94, RD_Buffer_S1_B1_Data_m94, RD_Buffer_S1_B1_Data_m94) * _54) + _38.xyz;
    _60 = RD_Buffer_S1_B1_Data_m17 * RD_Buffer_S1_B1_Data_m66.xyz;
    _54 *= _60;
    _38.w = max(_38.w, 0.0f);
    _60 = _54 * RD_Buffer_S1_B1_Data_m23.xyz;
    _60 = (_60 * RD_Buffer_S1_B1_Data_m24.xxx) + (-_54);
    _54 = (float3(RD_Buffer_S1_B1_Data_m22, RD_Buffer_S1_B1_Data_m22, RD_Buffer_S1_B1_Data_m22) * _60) + _54;
    _109 = RD_Buffer_S1_B1_Data_m95;
    _109 = clamp(_109, 0.0f, 1.0f);
    _60.x = dot(_54, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f));
    _60 = (-_54) + _60.xxx;
    float3 _3008 = (_109.xxx * _60) + _54;
    _38 = float4(_3008.x, _3008.y, _3008.z, _38.w);
    _54.x = RD_Buffer_S1_B1_Data_m40 * RD_Buffer_S1_B1_Data_m67;
    _87 = (-_29) + 1.0f;
    _54.x = _87 * _54.x;
    _40 = (-_38) + RD_Buffer_S1_B1_Data_m39;
    _33 = (_54.xxxx * _40) + _38;
}

void frag_main()
{
    float3 _3072 = 0.0f.xxx;
    _142();
    if (_2 != 0u)
    {
        _3067 = _3050[((uint(gl_FragCoord.x) & 1u) << 1u) | (uint(gl_FragCoord.y) & 1u)];
        _3071 = (_2 >> 0u) & 3u;
        switch (_3071)
        {
            case 1u:
            {
                _3072 = (_3067 * 2.0f).xxx;
                _3075 = 15.0f.xxx;
                break;
            }
            case 2u:
            {
                _3072 = _3067.xxx;
                _3075 = 31.0f.xxx;
                break;
            }
            case 3u:
            {
                _3072 = float3(_3067, _3067 * 0.5f, _3067);
                _3075 = float3(31.0f, 63.0f, 31.0f);
                break;
            }
        }
        float3 _3100 = _33.xyz + _3072;
        _33 = float4(_3100.x, _3100.y, _3100.z, _33.w);
        float3 _3109 = round(_33.xyz * _3075) / _3075;
        _33 = float4(_3109.x, _3109.y, _3109.z, _33.w);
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
    _24 = stage_input._24;
    _25 = stage_input._25;
    _26 = stage_input._26;
    _27 = stage_input._27;
    _29 = stage_input._29;
    _30 = stage_input._30;
    _31 = stage_input._31;
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output._33 = _33;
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
    float4 _24 : TEXCOORD0;
    float4 _25 : TEXCOORD1;
    float4 _26 : TEXCOORD2;
    float4 _27 : TEXCOORD3;
    float4 _30 : TEXCOORD4;
    float4 _31 : TEXCOORD5;
    float _29 : TEXCOORD6;
    float4 rdOriginalClip : TEXCOORD15;
    float4 positionCS : SV_Position;
};

RDVertexOutput RDVertex(RDVertexInput input)
{
    RDVertexOutput output;
#if defined(RD_SCENE_LIGHTING)
    output.rdPositionWS = TransformObjectToWorld(input.positionOS);
#endif

    output._24 = input.source0.xyzw;
    output._25 = input.source1.xyzw;
    output._26 = input.source2.xyzw;
    output._27 = input.source3.xyzw;
    output._30 = input.source4.xyzw;
    output._31 = input.source5.xyzw;
    output._29 = input.source6.x;
    output.rdOriginalClip = input.captureClip;
#if defined(RD_CAPTURE)
    output.positionCS = RDCapturePosition(input.captureClip);
#else
    output.positionCS = TransformObjectToHClip(input.positionOS);
#endif
    return output;
}
