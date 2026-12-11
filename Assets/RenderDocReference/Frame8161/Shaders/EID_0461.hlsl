// Frame 8161, EID 461, fragment resource 75199. Generated from captured SPIR-V.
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

struct _132
{
    float _m0;
    float _m1;
    float _m2;
    float _m3;
};

static const float _3005[4] = { -0.01171875f, 0.00390625f, 0.01171875f, -0.00390625f };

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
    _132 RD_Buffer_S0_B0_Data_m7 : packoffset(c4);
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
static float4 _32;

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
    float _29 : TEXCOORD5;

    float4 rdOriginalClip : TEXCOORD15;    float4 gl_FragCoord : SV_Position;
    bool gl_FrontFacing : SV_IsFrontFace;
};

struct SPIRV_Cross_Output
{
    float4 _32 : SV_Target0;
};
#if defined(RD_SCENE_LIGHTING)
#define RD_Buffer_S1_B1_Data_m0 (RDSceneCameraPosition())
#define RD_Buffer_S1_B1_Data_m15 (RDSceneMainColor())
#define RD_Buffer_S1_B1_Data_m16 (RDSceneMainDirection())
#define RD_Buffer_S1_B1_Data_m63 (RDSceneMainDirection())
#endif
static float3 _35;
static float4 _37;
static float3 _38;
static float4 _39;
static float3 _40;
static float3 _41;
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
static float _65;
static bool4 _66;
static float3 _67;
static float2 _68;
static bool2 _69;
static float3 _70;
static float3 _71;
static float3 _72;
static float3 _73;
static float3 _74;
static float3 _75;
static float3 _76;
static float3 _77;
static float3 _78;
static float3 _79;
static int _82;
static bool3 _85;
static float _86;
static float _87;
static float3 _88;
static float _89;
static float2 _90;
static float3 _91;
static bool2 _92;
static float _93;
static int _94;
static bool _96;
static float _97;
static float _98;
static float _99;
static float2 _100;
static float _101;
static float _102;
static float _103;
static int _104;
static bool _105;
static float _106;
static bool _107;
static float _108;
static float _109;
static bool _110;
static float _111;
static float _112;
static bool _113;
static float _114;
static float _115;
static float _116;
static float _117;
static float _118;
static float _119;
static float _120;
static float _121;
static float _122;
static float _3022;
static uint _3026;
static float3 _3030 = 255.0f.xxx;

uint2 spvTextureSize(Texture2D<float4> Tex, uint Level, out uint Param)
{
    uint2 ret;
    Tex.GetDimensions(Level, ret.x, ret.y, Param);
    return ret;
}

int _138(int _139)
{
    return (-_139) - 1;
}

void _147()
{
    int _2332 = 0;
    float2 _160 = (_24.xy * RD_Buffer_S1_B1_Data_m35.xy) + RD_Buffer_S1_B1_Data_m35.zw;
    _35 = float3(_160.x, _160.y, _35.z);
    float3 _167 = _RD_Tex_S2_B0.Sample(sampler_RD_Tex_S2_B0, _35.xy).xyz;
    _37 = float4(_167.x, _167.y, _167.z, _37.w);
    _35 = (_37.xyz * 2.0f.xxx) + (-1.0f).xxx;
    float2 _187 = _35.xy * float2(RD_Buffer_S1_B1_Data_m34, RD_Buffer_S1_B1_Data_m34);
    _35 = float3(_187.x, _187.y, _35.z);
    _38.x = dot(_25.xyz, _35);
    _38.y = dot(_26.xyz, _35);
    _38.z = dot(_27.xyz, _35);
    _35.x = dot(_38, _38);
    _35.x = rsqrt(_35.x);
    _35 = _35.xxx * _38;
    _38 = (RD_Buffer_S1_B1_Data_m2.xxx * (-RD_Buffer_S1_B1_Data_m0)) + RD_Buffer_S1_B1_Data_m0;
    _40.x = _25.w;
    _40.y = _26.w;
    _40.z = _27.w;
    _41 = _38 + (-_40);
    _103 = dot(_41, _41);
    _103 = rsqrt(_103);
    float3 _253 = _103.xxx * _41;
    _46 = float4(_253.x, _253.y, _253.z, _46.w);
    _107 = 0.5f < RD_Buffer_S1_B1_Data_m43;
    if (_107)
    {
        _51 = RD_Buffer_S1_B1_Data_m15 * RD_Buffer_S1_B1_Data_m41.xyz;
        float3 _282 = ((-RD_Buffer_S1_B1_Data_m15) * RD_Buffer_S1_B1_Data_m41.xyz) + RD_Buffer_S1_B1_Data_m15;
        _52 = float4(_282.x, _282.y, _282.z, _52.w);
        _51 = (_25.www * _52.xyz) + _51;
    }
    else
    {
        _51 = RD_Buffer_S1_B1_Data_m15;
    }
    _55 = (_24.xy * RD_Buffer_S1_B1_Data_m64.xy) + RD_Buffer_S1_B1_Data_m64.zw;
    _52 = _RD_Tex_S2_B1.Sample(sampler_RD_Tex_S2_B1, _55);
    _114 = (-_52.w) + 1.0f;
    _114 = (RD_Buffer_S1_B1_Data_m57 * _114) + _52.w;
    _56 = RD_Buffer_S1_B1_Data_m58 * RD_Buffer_S1_B1_Data_m59.xxxx;
    _57 = _52.xyz * _56.xyz;
#if defined(RD_SCENE_LIGHTING)
    float3 rdSceneDiffuseColor = _57;
    float rdSceneOcclusion = 1.0;
#endif

    _114 *= _56.w;
    _106 = dot(_35, RD_Buffer_S1_B1_Data_m16);
#if defined(RD_SCENE_LIGHTING)
    float3 rdSceneNormal = _35;
#endif

    _108 = _106;
    _108 = clamp(_108, 0.0f, 1.0f);
    _111 = dot(_35, _46.xyz);
    _115 = _111;
    _115 = clamp(_115, 0.0f, 1.0f);
    _41 = (_41 * _103.xxx) + RD_Buffer_S1_B1_Data_m16;
    _103 = dot(_41, _41);
    _103 = rsqrt(_103);
    _41 = _103.xxx * _41;
    _103 = dot(_35, _41);
    _103 = clamp(_103, 0.0f, 1.0f);
    float2 _385 = (_24.xy * RD_Buffer_S1_B1_Data_m96.xy) + RD_Buffer_S1_B1_Data_m96.zw;
    _41 = float3(_385.x, _385.y, _41.z);
    _58 = _RD_Tex_S2_B2.Sample(sampler_RD_Tex_S2_B2, _41.xy);
    float2 _401 = _58.yx * float2(RD_Buffer_S1_B1_Data_m97, RD_Buffer_S1_B1_Data_m98);
    _59 = float3(_401.x, _401.y, _59.z);
    _97 = _58.z + (-1.0f);
    _97 = (RD_Buffer_S1_B1_Data_m99 * _97) + 1.0f;
    _116 = _58.w * RD_Buffer_S1_B1_Data_m100;
    _60.x = (_59.x * (-0.959999978542327880859375f)) + 0.959999978542327880859375f;
    _60 = _57 * _60.xxx;
#if defined(RD_SCENE_LIGHTING)
    rdSceneDiffuseColor = lerp(rdSceneDiffuseColor, _60, _116);
    rdSceneOcclusion = lerp(1.0, _97, _116);
#endif

    _61 = (_52.xyz * _56.xyz) + (-0.039999999105930328369140625f).xxx;
    _61 = (_59.xxx * _61) + 0.039999999105930328369140625f.xxx;
    _61 *= RD_Buffer_S1_B1_Data_m104.xyz;
    _60 *= RD_Buffer_S1_B1_Data_m102.xyz;
    _58 = (_59.yyyy * float4(-1.0f, -0.0274999998509883880615234375f, -0.572000026702880859375f, 0.02199999988079071044921875f)) + float4(1.0f, 0.0425000004470348358154296875f, 1.03999996185302734375f, -0.039999999105930328369140625f);
    _59.x = _58.x * _58.x;
    _117 = _115 * (-9.27999973297119140625f);
    _117 = exp2(_117);
    _59.x = min(_59.x, _117);
    _59.x = (_59.x * _58.x) + _58.y;
    float2 _500 = (_59.xx * float2(-1.03999996185302734375f, 1.03999996185302734375f)) + _58.zw;
    _62 = float3(_500.x, _500.y, _62.z);
    _59.x = _61.y * 50.0f;
    _59.x = clamp(_59.x, 0.0f, 1.0f);
    _59.x *= _62.y;
    _61 = (_61 * _62.xxx) + _59.xxx;
    _59.x = _59.y * _59.y;
    _59.x = max(_59.x, 0.00200000009499490261077880859375f);
    _41.x = _59.x * _59.x;
    _86 = (_103 * _41.x) + (-_103);
    _86 = (_86 * _103) + 1.000010013580322265625f;
    _41.x *= 0.3183098733425140380859375f;
    _86 = (_86 * _86) + 1.0000000116860974230803549289703e-07f;
    _41.x /= _86;
    _62 = _41.xxx * _61;
    _41 = _62 * RD_Buffer_S1_B1_Data_m105.xxx;
    _59.x = ((-_59.y) * 0.699999988079071044921875f) + 1.7000000476837158203125f;
    _59.x *= _59.y;
    _59.x *= 8.0f;
    _112 = dot(-_46.xyz, _35);
    _112 += _112;
    float3 _614 = (_35 * (-_112.xxx)) + (-_46.xyz);
    _46 = float4(_614.x, _614.y, _614.z, _46.w);
    float4 _629 = float4(RD_Buffer_S1_B1_Data_m48, RD_Buffer_S1_B1_Data_m47, RD_Buffer_S1_B1_Data_m48, RD_Buffer_S1_B1_Data_m48);
    bool2 _631 = bool4(float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).x < _629.x, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).y < _629.y, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).z < _629.z, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).w < _629.w).xy;
    _66 = bool4(_631.x, _631.y, _66.z, _66.w);
    _67 = _46.yyy * RD_Buffer_S1_B1_Data_m60[1u].xyz;
    _67 = (RD_Buffer_S1_B1_Data_m60[0u].xyz * _46.xxx) + _67;
    _67 = (RD_Buffer_S1_B1_Data_m60[2u].xyz * _46.zzz) + _67;
    bool3 _659 = _66.x.xxx;
    float3 _663 = float3(_659.x ? _67.x : _46.xyz.x, _659.y ? _67.y : _46.xyz.y, _659.z ? _67.z : _46.xyz.z);
    _46 = float4(_663.x, _663.y, _663.z, _46.w);
#if defined(RD_SCENE_LIGHTING)
    _46.xyz = RDSceneReflection(_46.xyz, _59.y);
#else
    _47 = _RD_Tex_S2_B8.SampleLevel(sampler_RD_Tex_S2_B8, _46.xyz, _59.x);
    float3 _676 = _47.www * _47.xyz;
    _46 = float4(_676.x, _676.y, _676.z, _46.w);
    float3 _683 = _46.xyz * 6.0f.xxx;
    _46 = float4(_683.x, _683.y, _683.z, _46.w);
#endif
    _61 *= _46.xyz;
    _61 *= RD_Buffer_S1_B1_Data_m106.xyz;
    _62 = _61 * RD_Buffer_S1_B1_Data_m107.xxx;
    float4 _714 = float4(RD_Buffer_S1_B1_Data_m55, RD_Buffer_S1_B1_Data_m54, RD_Buffer_S1_B1_Data_m56, RD_Buffer_S1_B1_Data_m55);
    bool3 _716 = bool4(float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).x < _714.x, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).y < _714.y, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).z < _714.z, float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f).w < _714.w).xyz;
    _50 = bool4(_716.x, _716.y, _716.z, _50.w);
    _59.x = dot(_41, float3(0.0396819151937961578369140625f, 0.4580217897891998291015625f, 0.0060965395532548427581787109375f));
    _59.x += (-RD_Buffer_S1_B1_Data_m79);
    _59.x = max(_59.x, 0.0f);
    _59.x = (_59.x * RD_Buffer_S1_B1_Data_m78) + _114;
    _114 = _50.x ? _59.x : _114;
    _61 = (_61 * RD_Buffer_S1_B1_Data_m107.xxx) + _41;
    _61 *= RD_Buffer_S1_B1_Data_m101.xyz;
    _60 = (_60 * RD_Buffer_S1_B1_Data_m103.xxx) + _62;
    _59 = _97.xxx * _60;
    _59 = (_61 * _108.xxx) + _59;
    _59 = ((-_52.xyz) * _56.xyz) + _59;
    _59 = (_116.xxx * _59) + _57;
    float4 _808 = float4(RD_Buffer_S1_B1_Data_m45, RD_Buffer_S1_B1_Data_m46, RD_Buffer_S1_B1_Data_m45, RD_Buffer_S1_B1_Data_m45);
    _45 = bool4(_808.x < float4(0.5f, 0.5f, 0.0f, 0.0f).x, _808.y < float4(0.5f, 0.5f, 0.0f, 0.0f).y, _808.z < float4(0.5f, 0.5f, 0.0f, 0.0f).z, _808.w < float4(0.5f, 0.5f, 0.0f, 0.0f).w).xy;
    _110 = _45.y || _45.x;
    if (_110)
    {
        _60.x = 1.0f;
    }
    if (!_110)
    {
        _67.x = RD_Buffer_S1_B1_Data_m1[0u].z * 0.00999999977648258209228515625f;
        _67.y = RD_Buffer_S1_B1_Data_m1[1u].z * 0.00999999977648258209228515625f;
        _67.z = RD_Buffer_S1_B1_Data_m1[2u].z * 0.00999999977648258209228515625f;
        float3 _840 = _40 + _67;
        _63 = float4(_840.x, _63.y, _840.y, _840.z);
        _67 = _63.zzz * RD_Buffer_S1_B1_Data_m44[1u].xyz;
        _67 = (RD_Buffer_S1_B1_Data_m44[0u].xyz * _63.xxx) + _67;
        _67 = (RD_Buffer_S1_B1_Data_m44[2u].xyz * _63.www) + _67;
        _67 += RD_Buffer_S1_B1_Data_m44[3u].xyz;
        bool2 _875 = bool4(_67.xxxy.x < 0.0f.xxxx.x, _67.xxxy.y < 0.0f.xxxx.y, _67.xxxy.z < 0.0f.xxxx.z, _67.xxxy.w < 0.0f.xxxx.w).xw;
        _50 = bool4(_875.x, _50.y, _50.z, _875.y);
        _69 = bool4(float4(1.0f, 1.0f, 0.0f, 0.0f).x < _67.xyxx.x, float4(1.0f, 1.0f, 0.0f, 0.0f).y < _67.xyxx.y, float4(1.0f, 1.0f, 0.0f, 0.0f).z < _67.xyxx.z, float4(1.0f, 1.0f, 0.0f, 0.0f).w < _67.xyxx.w).xy;
        _110 = _50.x || _69.x;
        _110 = _50.w || _110;
        _110 = _69.y || _110;
        if (_110)
        {
            _60.y = 1.0f;
        }
        if (!_110)
        {
            _108 = max(_67.z, 9.9999997473787516355514526367188e-06f);
            uint _912_dummy_parameter;
            _46.x = float2(int2(spvTextureSize(_RD_Tex_S2_B6, uint(0), _912_dummy_parameter))).x;
            uint _918_dummy_parameter;
            _46.w = float2(int2(spvTextureSize(_RD_Tex_S2_B6, uint(0), _918_dummy_parameter))).y;
            float2 _926 = 3.0f.xx / _46.xw;
            _46 = float4(_926.x, _46.y, _46.z, _926.y);
            float2 _933 = _63.zw + _63.xz;
            _63 = float4(_933.x, _63.y, _933.y, _63.w);
            _63.x = dot(_63.xz, float2(12.98980045318603515625f, 78.233001708984375f));
            _63.x = sin(_63.x);
            _63.x *= 43758.546875f;
            _63.x = frac(_63.x);
            _63.x *= 6.283185482025146484375f;
            _68.x = cos(_63.x);
            _63.x = sin(_63.x);
            _70.x = -_63.x;
            _70.y = _68.x;
            _68.x = dot(_70.yx, float2(-0.94201624393463134765625f, -0.39906215667724609375f));
            _70.z = _63.x;
            _68.y = dot(_70.zy, float2(-0.94201624393463134765625f, -0.39906215667724609375f));
            float2 _996 = (_68 * _46.xw) + _67.xy;
            _63 = float4(_996.x, _63.y, _996.y, _63.w);
            float3 _1006 = float3(_63.xz, _108);
            _65 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1006.xy, _1006.z);
            _68.x = dot(_70.yx, float2(0.94558608531951904296875f, -0.768907248973846435546875f));
            _68.y = dot(_70.zy, float2(0.94558608531951904296875f, -0.768907248973846435546875f));
            _100 = (_68 * _46.xw) + _67.xy;
            float3 _1034 = float3(_100, _108);
            _101 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1034.xy, _1034.z);
            _63.x = _101 + _65;
            _68.x = dot(_70.yx, float2(-0.094184100627899169921875f, -0.929388701915740966796875f));
            _68.y = dot(_70.zy, float2(-0.094184100627899169921875f, -0.929388701915740966796875f));
            _100 = (_68 * _46.xw) + _67.xy;
            float3 _1066 = float3(_100, _108);
            _101 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1066.xy, _1066.z);
            _63.x = _101 + _63.x;
            _68.x = dot(_70.yx, float2(0.34495937824249267578125f, 0.29387760162353515625f));
            _68.y = dot(_70.zy, float2(0.34495937824249267578125f, 0.29387760162353515625f));
            _100 = (_68 * _46.xw) + _67.xy;
            float3 _1099 = float3(_100, _108);
            _101 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1099.xy, _1099.z);
            _63.x = _101 + _63.x;
            _68.x = dot(_70.yx, float2(-0.91588580608367919921875f, 0.4577143192291259765625f));
            _68.y = dot(_70.zy, float2(-0.91588580608367919921875f, 0.4577143192291259765625f));
            _100 = (_68 * _46.xw) + _67.xy;
            float3 _1132 = float3(_100, _108);
            _101 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1132.xy, _1132.z);
            _63.x = _101 + _63.x;
            _68.x = dot(_70.yx, float2(-0.8154423236846923828125f, -0.87912464141845703125f));
            _68.y = dot(_70.zy, float2(-0.8154423236846923828125f, -0.87912464141845703125f));
            _100 = (_68 * _46.xw) + _67.xy;
            float3 _1165 = float3(_100, _108);
            _101 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1165.xy, _1165.z);
            _63.x = _101 + _63.x;
            _68.x = dot(_70.yx, float2(-0.38277542591094970703125f, 0.2767684459686279296875f));
            _68.y = dot(_70.zy, float2(-0.38277542591094970703125f, 0.2767684459686279296875f));
            _100 = (_68 * _46.xw) + _67.xy;
            float3 _1198 = float3(_100, _108);
            _101 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1198.xy, _1198.z);
            _63.x = _101 + _63.x;
            _68.x = dot(_70.yx, float2(0.9748439788818359375f, 0.7564837932586669921875f));
            _68.y = dot(_70.zy, float2(0.9748439788818359375f, 0.7564837932586669921875f));
            _100 = (_68 * _46.xw) + _67.xy;
            float3 _1231 = float3(_100, _108);
            _101 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1231.xy, _1231.z);
            _63.x = _101 + _63.x;
            _68.x = dot(_70.yx, float2(0.4432332515716552734375f, -0.9751155376434326171875f));
            _68.y = dot(_70.zy, float2(0.4432332515716552734375f, -0.9751155376434326171875f));
            _100 = (_68 * _46.xw) + _67.xy;
            float3 _1264 = float3(_100, _108);
            _101 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1264.xy, _1264.z);
            _63.x = _101 + _63.x;
            _68.x = dot(_70.yx, float2(0.5374298095703125f, -0.473734200000762939453125f));
            _68.y = dot(_70.zy, float2(0.5374298095703125f, -0.473734200000762939453125f));
            _100 = (_68 * _46.xw) + _67.xy;
            float3 _1297 = float3(_100, _108);
            _101 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1297.xy, _1297.z);
            _63.x = _101 + _63.x;
            _68.x = dot(_70.yx, float2(-0.2649691104888916015625f, -0.418930232524871826171875f));
            _68.y = dot(_70.zy, float2(-0.2649691104888916015625f, -0.418930232524871826171875f));
            _100 = (_68 * _46.xw) + _67.xy;
            float3 _1330 = float3(_100, _108);
            _101 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1330.xy, _1330.z);
            _63.x = _101 + _63.x;
            _68.x = dot(_70.yx, float2(0.79197514057159423828125f, 0.19090187549591064453125f));
            _68.y = dot(_70.zy, float2(0.79197514057159423828125f, 0.19090187549591064453125f));
            _100 = (_68 * _46.xw) + _67.xy;
            float3 _1363 = float3(_100, _108);
            _101 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1363.xy, _1363.z);
            _63.x = _101 + _63.x;
            _68.x = dot(_70.yx, float2(-0.24188840389251708984375f, 0.997065067291259765625f));
            _68.y = dot(_70.zy, float2(-0.24188840389251708984375f, 0.997065067291259765625f));
            _100 = (_68 * _46.xw) + _67.xy;
            float3 _1396 = float3(_100, _108);
            _101 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1396.xy, _1396.z);
            _63.x = _101 + _63.x;
            _68.x = dot(_70.yx, float2(-0.8140995502471923828125f, 0.91437590122222900390625f));
            _68.y = dot(_70.zy, float2(-0.8140995502471923828125f, 0.91437590122222900390625f));
            _100 = (_68 * _46.xw) + _67.xy;
            float3 _1429 = float3(_100, _108);
            _101 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1429.xy, _1429.z);
            _63.x = _101 + _63.x;
            _68.x = dot(_70.yx, float2(0.1998412609100341796875f, 0.786413669586181640625f));
            _68.y = dot(_70.zy, float2(0.1998412609100341796875f, 0.786413669586181640625f));
            _100 = (_68 * _46.xw) + _67.xy;
            float3 _1462 = float3(_100, _108);
            _101 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1462.xy, _1462.z);
            _63.x = _101 + _63.x;
            _68.x = dot(_70.yx, float2(0.14383161067962646484375f, -0.141007900238037109375f));
            _68.y = dot(_70.zy, float2(0.14383161067962646484375f, -0.141007900238037109375f));
            float2 _1489 = (_68 * _46.xw) + _67.xy;
            _46 = float4(_1489.x, _46.y, _46.z, _1489.y);
            float3 _1498 = float3(_46.xw, _108);
            _109 = _RD_Tex_S2_B7.SampleCmpLevelZero(sampler_RD_Tex_S2_B7, _1498.xy, _1498.z);
            _108 = _109 + _63.x;
            _60.y = _108 * 0.0625f;
        }
        _98 = (-_60.y) + 1.0f;
        _60.x = (RD_Buffer_S1_B1_Data_m42 * _98) + _60.y;
    }
    _106 *= _60.x;
    _67.x = (_106 * 0.5f) + 0.5f;
    float2 _1542 = (_24.xy * RD_Buffer_S1_B1_Data_m65.xy) + RD_Buffer_S1_B1_Data_m65.zw;
    _46 = float4(_1542.x, _46.y, _46.z, _1542.y);
    _56 = _RD_Tex_S2_B3.Sample(sampler_RD_Tex_S2_B3, _46.xw);
    _60.x = _52.w + (-_56.y);
    _60.x = (RD_Buffer_S1_B1_Data_m57 * _60.x) + _56.y;
    float4 _1577 = float4(RD_Buffer_S1_B1_Data_m52, RD_Buffer_S1_B1_Data_m52, RD_Buffer_S1_B1_Data_m53, RD_Buffer_S1_B1_Data_m50);
    bool3 _1579 = bool4(float4(0.100000001490116119384765625f, 0.0f, 0.100000001490116119384765625f, 0.100000001490116119384765625f).x < _1577.x, float4(0.100000001490116119384765625f, 0.0f, 0.100000001490116119384765625f, 0.100000001490116119384765625f).y < _1577.y, float4(0.100000001490116119384765625f, 0.0f, 0.100000001490116119384765625f, 0.100000001490116119384765625f).z < _1577.z, float4(0.100000001490116119384765625f, 0.0f, 0.100000001490116119384765625f, 0.100000001490116119384765625f).w < _1577.w).xzw;
    _66 = bool4(_1579.x, _66.y, _1579.y, _1579.z);
    if (_66.x)
    {
        _67.y = 0.5f;
        _91 = _RD_Tex_S2_B4.Sample(sampler_RD_Tex_S2_B4, _67.xy).xyz;
        _88 = _59 * _91;
        _61 = RD_Buffer_S1_B1_Data_m82.xxx * RD_Buffer_S1_B1_Data_m84;
        _88 = (_88 * _61) + (-_59);
        _59 = (float3(RD_Buffer_S1_B1_Data_m83, RD_Buffer_S1_B1_Data_m83, RD_Buffer_S1_B1_Data_m83) * _88) + _59;
    }
    _88 = _59 * RD_Buffer_S1_B1_Data_m72;
    _61 = _59 * RD_Buffer_S1_B1_Data_m70;
    _62 = _59 * RD_Buffer_S1_B1_Data_m71;
    _118 = _66.z ? RD_Buffer_S1_B1_Data_m14 : RD_Buffer_S1_B1_Data_m9;
    bool3 _1647 = _66.z.xxx;
    _71 = float3(_1647.x ? RD_Buffer_S1_B1_Data_m10.x : RD_Buffer_S1_B1_Data_m5.x, _1647.y ? RD_Buffer_S1_B1_Data_m10.y : RD_Buffer_S1_B1_Data_m5.y, _1647.z ? RD_Buffer_S1_B1_Data_m10.z : RD_Buffer_S1_B1_Data_m5.z);
    _88 *= _71;
    bool3 _1660 = _66.z.xxx;
    _71 = float3(_1660.x ? RD_Buffer_S1_B1_Data_m11.x : RD_Buffer_S1_B1_Data_m6.x, _1660.y ? RD_Buffer_S1_B1_Data_m11.y : RD_Buffer_S1_B1_Data_m6.y, _1660.z ? RD_Buffer_S1_B1_Data_m11.z : RD_Buffer_S1_B1_Data_m6.z);
    _72 = _61 * _71;
    bool3 _1673 = _66.z.xxx;
    _74 = float3(_1673.x ? RD_Buffer_S1_B1_Data_m12.x : RD_Buffer_S1_B1_Data_m7.x, _1673.y ? RD_Buffer_S1_B1_Data_m12.y : RD_Buffer_S1_B1_Data_m7.y, _1673.z ? RD_Buffer_S1_B1_Data_m12.z : RD_Buffer_S1_B1_Data_m7.z);
    _119 = (-_60.x) + 1.5f;
    _119 = floor(_119);
    _119 = (-_119) + 1.0f;
    _120 = _60.x * 0.5f;
    float2 _1703 = (_60.xx * float2(1.2000000476837158203125f, 1.25f)) + float2(-0.100000001490116119384765625f, -0.119999997317790985107421875f);
    _75 = float3(_1703.x, _1703.y, _75.z);
    _121 = (-_75.y) + _75.x;
    _119 = (_119 * _121) + _75.y;
    _119 = _67.x + _119;
    _119 = (_119 * 0.5f) + 1.0f;
    _119 += (-RD_Buffer_S1_B1_Data_m68);
    _121 = _119 + (-1.0f);
    _121 = max(_121, -RD_Buffer_S1_B1_Data_m81);
    _121 = min(_121, RD_Buffer_S1_B1_Data_m81);
    _121 += RD_Buffer_S1_B1_Data_m81;
    _122 = RD_Buffer_S1_B1_Data_m81 + RD_Buffer_S1_B1_Data_m81;
    _121 /= _122;
    _121 = (-_121) + 1.0f;
    _119 = floor(_119);
    _119 = (-_119) + 1.0f;
    _119 = _50.y ? _121 : _119;
    float3 _1772 = _30.xyz / _30.www;
    _46 = float4(_1772.x, _1772.y, _46.z, _1772.z);
    float3 _1779 = (_46.xyw * 0.5f.xxx) + 0.5f.xxx;
    _46 = float4(_1779.x, _1779.y, _46.z, _1779.z);
    _92 = bool4(_46.xyxx.x >= float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).x, _46.xyxx.y >= float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).y, _46.xyxx.z >= float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).z, _46.xyxx.w >= float4(0.100000001490116119384765625f, 0.100000001490116119384765625f, 0.0f, 0.0f).w).xy;
    _90.x = float(_92.x);
    _90.y = float(_92.y);
    _69 = bool4(float4(0.89999997615814208984375f, 0.89999997615814208984375f, 0.0f, 0.0f).x >= _46.xyxx.x, float4(0.89999997615814208984375f, 0.89999997615814208984375f, 0.0f, 0.0f).y >= _46.xyxx.y, float4(0.89999997615814208984375f, 0.89999997615814208984375f, 0.0f, 0.0f).z >= _46.xyxx.z, float4(0.89999997615814208984375f, 0.89999997615814208984375f, 0.0f, 0.0f).w >= _46.xyxx.w).xy;
    _68.x = float(_69.x);
    _68.y = float(_69.y);
    _106 = _90.x * _68.x;
    _106 = _90.y * _106;
    _108 = dot(_35, RD_Buffer_S1_B1_Data_m38);
    _108 = ((-_108) * _108) + 1.0f;
    _108 = sqrt(_108);
    _108 = (RD_Buffer_S1_B1_Data_m37 * _108) + RD_Buffer_S1_B1_Data_m36;
    _108 = (-_108) + _46.w;
    _108 = min(_108, 0.99800002574920654296875f);
    _52 = _RD_Tex_S2_B5.Sample(sampler_RD_Tex_S2_B5, _46.xy);
    _46.x = dot(_52, float4(1.0f, 0.0039215688593685626983642578125f, 1.5378700481960549950599670410156e-05f, 6.0308629201699659461155533790588e-08f));
    _110 = _46.x >= _108;
    _106 = ((-_106) * _68.y) + 1.0f;
#if defined(RD_SCENE_LIGHTING)
    _106 = RDSceneMainShadow();
#else
    _106 = _110 ? 1.0f : _106;
#endif
    _119 += (-1.0f);
    _119 = (_106 * _119) + 1.0f;
    _121 = _118 * _119;
    _122 = _121;
    _122 = clamp(_122, 0.0f, 1.0f);
    _122 = (_122 * (-RD_Buffer_S1_B1_Data_m4)) + RD_Buffer_S1_B1_Data_m4;
    _61 = (_61 * _71) + (-_88);
    _61 = (_121.xxx * _61) + _88;
    _71.x = _67.x + _60.x;
    _71.x = (_71.x * 0.5f) + 1.0f;
    _71.x += (-RD_Buffer_S1_B1_Data_m69);
    _71.x = floor(_71.x);
    _71.x = (-_71.x) + 1.0f;
    _71.x = _118 * _71.x;
    _62 = (_62 * _74) + (-_72);
    _62 = (_71.xxx * _62) + _72;
    _71.x = _60.x + 0.89999997615814208984375f;
    _71.x = floor(_71.x);
    _71.x = (-_71.x) + 1.0f;
    _93 = _118 * _71.x;
    _62 = (-_61) + _62;
    _61 = (_93.xxx * _62) + _61;
    _103 = max(_103, 9.9999997473787516355514526367188e-05f);
    _62.x = (_103 * (-2.0f)) + 1.0f;
    _62.x = (RD_Buffer_S1_B1_Data_m49 * _62.x) + _103;
    _62.x = log2(_62.x);
    _62.x *= RD_Buffer_S1_B1_Data_m75;
    _62.x = exp2(_62.x);
    _62.x = _56.x + _62.x;
    _89 = RD_Buffer_S1_B1_Data_m80 + 1.0f;
    _62.x = (-_89) + _62.x;
    _62.x /= RD_Buffer_S1_B1_Data_m80;
    _62.x = clamp(_62.x, 0.0f, 1.0f);
    _89 = log2(_115);
    _89 *= RD_Buffer_S1_B1_Data_m73;
    _89 = exp2(_89);
    _99 = 1.0f / RD_Buffer_S1_B1_Data_m74;
    _89 = _99 * _89;
    _89 = clamp(_89, 0.0f, 1.0f);
    _99 = (_89 * (-2.0f)) + 3.0f;
    _89 *= _89;
    _89 *= _99;
    _89 = min(_89, 1.0f);
    _89 *= _62.x;
    _62.x = _66.y ? _89 : _62.x;
    _89 = _56.z * RD_Buffer_S1_B1_Data_m76;
    _72 = _59 * _89.xxx;
    _72 *= RD_Buffer_S1_B1_Data_m77;
    _118 = (_119 * _118) + _93;
    _105 = _118 >= 9.9999997473787516355514526367188e-05f;
    _118 = float(_105);
    _89 = (_62.x * RD_Buffer_S1_B1_Data_m61) + (-_62.x);
    _118 = (_118 * _89) + _62.x;
    _118 = _50.z ? _118 : _62.x;
    _62 = _72 * _118.xxx;
    _61 = (_62 * RD_Buffer_S1_B1_Data_m3) + _61;
    if (_66.w)
    {
        _103 = dot(_35, RD_Buffer_S1_B1_Data_m63);
        _103 = clamp(_103, 0.0f, 1.0f);
        _118 = (-_115) + 1.0f;
        _118 += (-RD_Buffer_S1_B1_Data_m86);
        _119 = RD_Buffer_S1_B1_Data_m85 + (-RD_Buffer_S1_B1_Data_m86);
        _119 = 1.0f / _119;
        _118 *= _119;
        _118 = clamp(_118, 0.0f, 1.0f);
        _119 = _118 * _118;
        _118 = (_118 * (-2.0f)) + 3.0f;
        _118 *= _119;
        _119 = _111 + RD_Buffer_S1_B1_Data_m89;
        _107 = _119 >= 0.0f;
        _108 = _118 * RD_Buffer_S1_B1_Data_m87;
        float3 _2188 = _108.xxx * RD_Buffer_S1_B1_Data_m88;
        _46 = float4(_2188.x, _2188.y, _2188.z, _46.w);
        bool3 _2192 = _107.xxx;
        _72 = float3(_2192.x ? _46.xyz.x : 0.0f.xxx.x, _2192.y ? _46.xyz.y : 0.0f.xxx.y, _2192.z ? _46.xyz.z : 0.0f.xxx.z);
        bool3 _2199 = _66.z.xxx;
        _74 = float3(_2199.x ? RD_Buffer_S1_B1_Data_m13.x : RD_Buffer_S1_B1_Data_m8.x, _2199.y ? RD_Buffer_S1_B1_Data_m13.y : RD_Buffer_S1_B1_Data_m8.y, _2199.z ? RD_Buffer_S1_B1_Data_m13.z : RD_Buffer_S1_B1_Data_m8.z);
        _72 *= _74;
        _38 = (-_38) + _40;
        _38.x = dot(_38, _38);
        _78.x = (-RD_Buffer_S1_B1_Data_m90) + RD_Buffer_S1_B1_Data_m91;
        _38.x += (-RD_Buffer_S1_B1_Data_m90);
        _78.x = 1.0f / _78.x;
        _38.x = _78.x * _38.x;
        _38.x = clamp(_38.x, 0.0f, 1.0f);
        _78.x = (_38.x * (-2.0f)) + 3.0f;
        _38.x *= _38.x;
        _38.x *= _78.x;
        _38.x = (RD_Buffer_S1_B1_Data_m62 * (-_38.x)) + 1.0f;
        _78.x = (-_38.x) + 1.0f;
        _38.x = (RD_Buffer_S1_B1_Data_m51 * _78.x) + _38.x;
        _103 *= _38.x;
        _38 = (_103.xxx * _72) + _61;
        bool3 _2305 = ((gl_FrontFacing ? 4294967295u : 0u) != 0u).xxx;
        _61 = float3(_2305.x ? _38.x : _61.x, _2305.y ? _38.y : _61.y, _2305.z ? _38.z : _61.z);
    }
    _72 = _51 * _61;
    _88 = (_62 * RD_Buffer_S1_B1_Data_m3) + _88;
#if defined(RD_SCENE_LIGHTING)
    _103 = 0.0;
#else
    _103 = min(RD_Buffer_S1_B1_Data_m33, 3.0f);
#endif
    _104 = int(_103);
    _115 = (-_115) + 1.0f;
    _115 = log2(_115);
    _62.x = 0.0f;
    _62.y = 0.0f;
    _62.z = 0.0f;
    for (; _2332 < _104; _2332++)
    {
        _85.x = 0.100000001490116119384765625f < RD_Buffer_S1_B1_Data_m27[_2332].w;
        if (_85.x)
        {
            _85 = bool4(0.0f.xxxx.x == RD_Buffer_S1_B1_Data_m25[_2332].xyzz.x, 0.0f.xxxx.y == RD_Buffer_S1_B1_Data_m25[_2332].xyzz.y, 0.0f.xxxx.z == RD_Buffer_S1_B1_Data_m25[_2332].xyzz.z, 0.0f.xxxx.w == RD_Buffer_S1_B1_Data_m25[_2332].xyzz.w).xyz;
            _85.x = _85.y && _85.x;
            _85.x = _85.z && _85.x;
            int _2377 = int(_85.x) * (-1);
            _94 = _138(_2377);
            _107 = 0.0f < RD_Buffer_S1_B1_Data_m29[_2332].w;
            _94 = int((uint(_107) * 4294967295u) | uint(_94));
            if (_94 != 0)
            {
                float3 _2409 = (RD_Buffer_S1_B1_Data_m2.xxx * (-RD_Buffer_S1_B1_Data_m0)) + RD_Buffer_S1_B1_Data_m26[_2332].xyz;
                _46 = float4(_2409.x, _2409.y, _2409.z, _46.w);
                float4 _2416 = RD_Buffer_S1_B1_Data_m30[_2332].w.xxxx;
                _96 = any(bool4(0.0f.xxxx.x != _2416.x, 0.0f.xxxx.y != _2416.y, 0.0f.xxxx.z != _2416.z, 0.0f.xxxx.w != _2416.w));
                float3 _2423 = (-_40) + _46.xyz;
                _46 = float4(_2423.x, _2423.y, _2423.z, _46.w);
                _118 = dot(_46.xyz, _46.xyz);
                _119 = sqrt(_118);
                _93 = max(9.9999997473787516355514526367188e-06f, RD_Buffer_S1_B1_Data_m26[_2332].w);
                _119 /= _93;
                _119 = min(_119, 1.0f);
                _119 = (-_119) + 1.0f;
                _118 = rsqrt(_118);
                _74 = _46.xyz * _118.xxx;
                _110 = 0.5f < RD_Buffer_S1_B1_Data_m31[_2332].w;
                if (_110)
                {
                    _118 = dot(RD_Buffer_S1_B1_Data_m31[_2332].xyz, _74);
                    _110 = _118 >= RD_Buffer_S1_B1_Data_m32[_2332].x;
                    if (_110)
                    {
                        _93 = 1.0f;
                    }
                    else
                    {
                        _110 = RD_Buffer_S1_B1_Data_m32[_2332].y >= _118;
                        _118 += (-RD_Buffer_S1_B1_Data_m32[_2332].y);
                        _102 = (-RD_Buffer_S1_B1_Data_m32[_2332].y) + RD_Buffer_S1_B1_Data_m32[_2332].x;
                        _118 /= _102;
                        _118 *= _118;
                        _93 = _110 ? 0.0f : _118;
                    }
                }
                else
                {
                    _93 = 1.0f;
                }
                _118 = _119 * _93;
                _108 = dot(_74, _35);
                _108 = clamp(_108, 0.0f, 1.0f);
                if (_96)
                {
                    _96 = _108 >= 0.0500000007450580596923828125f;
                    _119 = float(_96);
                }
                else
                {
                    _119 = 1.0f;
                }
                _109 = _108;
            }
            else
            {
                _118 = 0.0f;
                _119 = 1.0f;
                _109 = 1.0f;
            }
            if (!_85.x)
            {
                _93 = _109 + (-RD_Buffer_S1_B1_Data_m28[_2332].x);
                _102 = 1.0f / RD_Buffer_S1_B1_Data_m28[_2332].y;
                _93 = _102 * _93;
                _93 = clamp(_93, 0.0f, 1.0f);
                _102 = (_93 * (-2.0f)) + 3.0f;
                _93 *= _93;
                _93 = (_102 * _93) + _120;
                _93 = clamp(_93, 0.0f, 1.0f);
                _74 = RD_Buffer_S1_B1_Data_m25[_2332].xyz + (-RD_Buffer_S1_B1_Data_m27[_2332].xyz);
                _74 = (_93.xxx * _74) + RD_Buffer_S1_B1_Data_m27[_2332].xyz;
                _75 = (-_74) + RD_Buffer_S1_B1_Data_m27[_2332].xyz;
                _74 = (_71.xxx * _75) + _74;
                _74 = _88 * _74;
                _73 = _74;
            }
            else
            {
                _73.x = 0.0f;
                _73.y = 0.0f;
                _73.z = 0.0f;
            }
            _82 = _107 ? int(gl_FrontFacing ? 4294967295u : 0u) : 0;
            if (_82 != 0)
            {
                _93 = max(1.0f, RD_Buffer_S1_B1_Data_m28[_2332].z);
                _93 = _115 * _93;
                _93 = exp2(_93);
                _93 += (-0.5f);
                _102 = 1.0f / RD_Buffer_S1_B1_Data_m28[_2332].w;
                _93 = _102 * _93;
                _93 = clamp(_93, 0.0f, 1.0f);
                _102 = (_93 * (-2.0f)) + 3.0f;
                _93 *= _93;
                _93 *= _102;
                _75 = _93.xxx * RD_Buffer_S1_B1_Data_m29[_2332].xyz;
                _75 *= RD_Buffer_S1_B1_Data_m29[_2332].www;
                _75 = _119.xxx * _75;
                _73 = (_75 * _60.xxx) + _73;
            }
            _78 = _118.xxx * _73;
            _79 = _78;
        }
        else
        {
            float3 _2675 = (RD_Buffer_S1_B1_Data_m2.xxx * (-RD_Buffer_S1_B1_Data_m0)) + RD_Buffer_S1_B1_Data_m26[_2332].xyz;
            _46 = float4(_2675.x, _2675.y, _2675.z, _46.w);
            bool3 _2683 = bool4(0.0f.xxxx.x == RD_Buffer_S1_B1_Data_m25[_2332].xyzx.x, 0.0f.xxxx.y == RD_Buffer_S1_B1_Data_m25[_2332].xyzx.y, 0.0f.xxxx.z == RD_Buffer_S1_B1_Data_m25[_2332].xyzx.z, 0.0f.xxxx.w == RD_Buffer_S1_B1_Data_m25[_2332].xyzx.w).xyz;
            _66 = bool4(_2683.x, _2683.y, _2683.z, _66.w);
            _113 = _66.y && _66.x;
            _113 = _66.z && _113;
            if (_113)
            {
                _75.x = 0.0f;
                _75.y = 0.0f;
                _75.z = 0.0f;
            }
            float3 _2705 = (-_40) + _46.xyz;
            _46 = float4(_2705.x, _2705.y, _2705.z, _46.w);
            _118 = dot(_46.xyz, _46.xyz);
            _119 = sqrt(_118);
            _118 = rsqrt(_118);
            _76 = _46.xyz * _118.xxx;
            _93 = _119 + 1.0f;
            _93 += (-RD_Buffer_S1_B1_Data_m25[_2332].w);
            _93 = max(_93, 9.9999997473787516355514526367188e-06f);
            _93 = 1.0f / _93;
            _93 = min(_93, 1.0f);
            _102 = max(9.9999997473787516355514526367188e-06f, RD_Buffer_S1_B1_Data_m26[_2332].w);
            _119 /= _102;
            _119 = min(_119, 1.0f);
            _119 = (-_119) + 1.0f;
            _77 = (_46.xyz * _118.xxx) + (-_35);
            _77 = (_93.xxx * _77) + _35;
            _118 = dot(_76, _77);
            _118 = clamp(_118, 0.0f, 1.0f);
            _118 = _119 * _118;
            _76 = _118.xxx * RD_Buffer_S1_B1_Data_m25[_2332].xyz;
            bool3 _2778 = _113.xxx;
            _75 = float3(_2778.x ? _75.x : _76.x, _2778.y ? _75.y : _76.y, _2778.z ? _75.z : _76.z);
            _79 = _72 * _75;
        }
        _62 = _79 + _62;
    }
    float3 _2794 = (_61 * _51) + _62;
#if defined(RD_SCENE_LIGHTING)
    _2794 += RDSceneDiffuse(rdSceneNormal, rdSceneDiffuseColor, rdSceneOcclusion);
#endif

    _37 = float4(_2794.x, _2794.y, _2794.z, _37.w);
    _51.x = _122 + 1.0f;
    _51.x *= _114;
    _37.w = _51.x * RD_Buffer_S1_B1_Data_m20;
    _51 = _57 * RD_Buffer_S1_B1_Data_m18.xxx;
    _51 *= float3(RD_Buffer_S1_B1_Data_m19.x, RD_Buffer_S1_B1_Data_m19.y, RD_Buffer_S1_B1_Data_m19.z);
    float3 _2831 = _56.www * _51;
    _39 = float4(_2831.x, _2831.y, _2831.z, _39.w);
    _51.x = (-RD_Buffer_S1_B1_Data_m20) + RD_Buffer_S1_B1_Data_m21;
    _39.w = (_51.x * _56.w) + RD_Buffer_S1_B1_Data_m20;
    _37 += _39;
    _51.x = (-abs(_111)) + 1.0f;
    _51.x = max(_51.x, 0.001000000047497451305389404296875f);
    _51.x = log2(_51.x);
    _51.x *= RD_Buffer_S1_B1_Data_m93;
    _51.x = exp2(_51.x);
    _51 = _51.xxx * RD_Buffer_S1_B1_Data_m92.xyz;
    _51 = (float3(RD_Buffer_S1_B1_Data_m94, RD_Buffer_S1_B1_Data_m94, RD_Buffer_S1_B1_Data_m94) * _51) + _37.xyz;
    _57 = RD_Buffer_S1_B1_Data_m17 * RD_Buffer_S1_B1_Data_m66.xyz;
    _51 *= _57;
    _37.w = max(_37.w, 0.0f);
    _57 = _51 * RD_Buffer_S1_B1_Data_m23.xyz;
    _57 = (_57 * RD_Buffer_S1_B1_Data_m24.xxx) + (-_51);
    _51 = (float3(RD_Buffer_S1_B1_Data_m22, RD_Buffer_S1_B1_Data_m22, RD_Buffer_S1_B1_Data_m22) * _57) + _51;
    _114 = RD_Buffer_S1_B1_Data_m95;
    _114 = clamp(_114, 0.0f, 1.0f);
    _57.x = dot(_51, float3(0.300000011920928955078125f, 0.589999973773956298828125f, 0.10999999940395355224609375f));
    _57 = (-_51) + _57.xxx;
    float3 _2963 = (_114.xxx * _57) + _51;
    _37 = float4(_2963.x, _2963.y, _2963.z, _37.w);
    _51.x = RD_Buffer_S1_B1_Data_m40 * RD_Buffer_S1_B1_Data_m67;
    _87 = (-_29) + 1.0f;
    _51.x = _87 * _51.x;
    _39 = (-_37) + RD_Buffer_S1_B1_Data_m39;
    _32 = (_51.xxxx * _39) + _37;
}

void frag_main()
{
    float3 _3027 = 0.0f.xxx;
    _147();
    if (_2 != 0u)
    {
        _3022 = _3005[((uint(gl_FragCoord.x) & 1u) << 1u) | (uint(gl_FragCoord.y) & 1u)];
        _3026 = (_2 >> 0u) & 3u;
        switch (_3026)
        {
            case 1u:
            {
                _3027 = (_3022 * 2.0f).xxx;
                _3030 = 15.0f.xxx;
                break;
            }
            case 2u:
            {
                _3027 = _3022.xxx;
                _3030 = 31.0f.xxx;
                break;
            }
            case 3u:
            {
                _3027 = float3(_3022, _3022 * 0.5f, _3022);
                _3030 = float3(31.0f, 63.0f, 31.0f);
                break;
            }
        }
        float3 _3055 = _32.xyz + _3027;
        _32 = float4(_3055.x, _3055.y, _3055.z, _32.w);
        float3 _3064 = round(_32.xyz * _3030) / _3030;
        _32 = float4(_3064.x, _3064.y, _3064.z, _32.w);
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
    frag_main();
    SPIRV_Cross_Output stage_output;
    stage_output._32 = _32;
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
    float4 _24 : TEXCOORD0;
    float4 _25 : TEXCOORD1;
    float4 _26 : TEXCOORD2;
    float4 _27 : TEXCOORD3;
    float4 _30 : TEXCOORD4;
    float _29 : TEXCOORD5;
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
    output._29 = input.source5.x;
    output.rdOriginalClip = input.captureClip;
#if defined(RD_CAPTURE)
    output.positionCS = RDCapturePosition(input.captureClip);
#else
    output.positionCS = TransformObjectToHClip(input.positionOS);
#endif
    return output;
}
