"""Adapt scene inputs at named data-flow boundaries in the frame 8161 fragment programs."""

from dataclasses import dataclass
import re


@dataclass(frozen=True)
class Surface:
    base_color: str
    normal: str
    color_merge: str
    shadow_value: str
    shadow_test: str
    material_diffuse: str = ""
    material_mix: str = ""
    occlusion: str = ""
    reflection_coord: str = ""
    roughness: str = ""


# Values refer to SPIRV-Cross's names for this fixed capture. Each insertion checks its anchor.
SURFACES = {
    454: Surface("_57", "_33", "_2724", "_109", "", "_60", "_107", "_92", "_46", "_59.y"),
    461: Surface("_57", "_35", "_2794", "_106", "_110", "_60", "_116", "_97", "_46", "_59.y"),
    468: Surface("_60", "_36", "_2839", "_102", "_106", "_63", "_111", "_96", "_49", "_62.y"),
    475: Surface("_51", "_30", "_2482", "_94", "_75.x"),
    505: Surface("_50", "_30", "_2373", "_96", "_77.x"),
    512: Surface("_49", "_29", "_2368", "_95", "_76.x"),
    542: Surface("_52", "_31", "_2487", "_95", "_76.x"),
    553: Surface("_49", "_29", "_43", "_98", ""),
    587: Surface("_45", "_27", "_39", "_93", ""),
}

OUTLINES = {447, 481, 487, 493, 498, 565}
OPAQUE_SURFACES = {454, 461, 468, 475, 505, 512, 542}
RIM_DIRECTION = {454: 60, 461: 63, 468: 63, 475: 60, 505: 58, 512: 58, 542: 60, 553: 54, 587: 52}


def replace_once(source, pattern, transform):
    result, count = re.subn(pattern, transform, source, flags=re.MULTILINE)
    if count != 1:
        raise ValueError(f"Expected one shader anchor, got {count}: {pattern}")
    return result


def scene_only(code):
    return f"#if defined(RD_SCENE_LIGHTING)\n{code}\n#endif"


def scene_or_capture(scene, capture):
    return f"#if defined(RD_SCENE_LIGHTING)\n{scene}\n#else\n{capture}\n#endif"


def insert_after(source, pattern, code):
    return replace_once(source, pattern, lambda match: f"{match[0].rstrip()}\n{scene_only(code)}\n")


def adapt_fragment(source, event):
    surface = SURFACES.get(event)
    if surface is None:
        return source

    tint_index, direction_index = (14, 15) if event in (553, 587) else (15, 16)
    member = "RD_Buffer_S1_B1_Data_m"
    source = insert_after(source, r"^};\n\n(?=\s*static (?:float|bool))", "\n".join([
        f"#define {member}0 (RDSceneCameraPosition())",
        f"#define {member}{tint_index} (RDSceneMainColor())",
        f"#define {member}{direction_index} (RDSceneMainDirection())",
        f"#define {member}{RIM_DIRECTION[event]} (RDSceneMainDirection())",
    ]))
    source = insert_after(source, rf"^    {surface.base_color} = _\d+\.xyz \* _\d+\.xyz;$",
                          f"    float3 rdSceneDiffuseColor = {surface.base_color};\n    float rdSceneOcclusion = 1.0;")
    source = insert_after(source, rf"^    _\d+ = dot\({surface.normal}, {member}{direction_index}\);$",
                          f"    float3 rdSceneNormal = {surface.normal};")

    if surface.material_diffuse:
        source = insert_after(source, rf"^    {surface.material_diffuse} = {surface.base_color} \* _\d+\.xxx;$",
                              f"    rdSceneDiffuseColor = lerp(rdSceneDiffuseColor, {surface.material_diffuse}, {surface.material_mix});\n"
                              f"    rdSceneOcclusion = lerp(1.0, {surface.occlusion}, {surface.material_mix});")
        coord = surface.reflection_coord
        source = replace_once(source,
                              rf"^    _\d+ = _RD_Tex_S2_B[78]\.SampleLevel\([^\n]+\);\n"
                              rf"    float3 _\d+ = _\d+\.www \* _\d+\.xyz;\n"
                              rf"    {coord} = float4\([^\n]+\);\n"
                              rf"    float3 _\d+ = {coord}\.xyz \* 6\.0f\.xxx;\n"
                              rf"    {coord} = float4\([^\n]+\);$",
                              lambda match: scene_or_capture(
                                  f"    {coord}.xyz = RDSceneReflection({coord}.xyz, {surface.roughness});", match[0]))

    shadow = surface.shadow_value
    if surface.shadow_test:
        source = replace_once(source, rf"^    {shadow} = {re.escape(surface.shadow_test)} \? 1\.0f : {shadow};$",
                              lambda match: scene_or_capture(f"    {shadow} = RDSceneMainShadow();", match[0]))
    else:
        source = insert_after(source, rf"^    {shadow} = [^;\n]+ \? _\d+ : {shadow};$",
                              f"    {shadow} = 1.0 + RDSceneMainShadow() * ({shadow} - 1.0);")
    source = insert_after(source, rf"^    (?:float3 )?{surface.color_merge} = \(_\d+ \* _\d+\) \+ _\d+;$",
                          f"    {surface.color_merge} += RDSceneDiffuse(rdSceneNormal, rdSceneDiffuseColor, rdSceneOcclusion);")

    # The capture's local-light list is a separate input from URP's clustered light list.
    source = replace_once(source, r"^    (_\d+) = min\(RD_Buffer_S1_B1_Data_m\d+, 3\.0f\);$",
                          lambda match: scene_or_capture(f"    {match[1]} = 0.0;", match[0]))

    source = replace_once(source, r"(?<=struct SPIRV_Cross_Input\n\{\n)",
                          lambda _: scene_only("    float3 rdPositionWS : TEXCOORD14;") + "\n")
    source = replace_once(source, r"(?<=struct RDVertexOutput\n\{\n)",
                          lambda _: scene_only("    float3 rdPositionWS : TEXCOORD14;") + "\n")
    source = replace_once(source, r"(?<=SPIRV_Cross_Output RDFragment\(SPIRV_Cross_Input stage_input\)\n\{\n)",
                          lambda _: scene_only("    RDInitializeSceneLighting(stage_input.rdPositionWS, stage_input.gl_FragCoord);") + "\n")
    return insert_after(source, r"^    RDVertexOutput output;$",
                        "    output.rdPositionWS = TransformObjectToWorld(input.positionOS);")


def adapt_outline(source, event):
    if event not in OUTLINES:
        return source
    source = replace_once(source, r"(?<=struct RDVertexInput\n\{\n)",
                          lambda _: "#if defined(RD_SCENE_OUTLINE)\n"
                                    "    float4 rdOutlinePosition : TEXCOORD5;\n"
                                    "    float4 rdOutlineDirection : TEXCOORD6;\n"
                                    "#endif\n")
    return replace_once(source, r"^#else\n(    output\.positionCS = TransformObjectToHClip\(input\.positionOS\);)$",
                        lambda match: "#elif defined(RD_SCENE_OUTLINE)\n"
                                      "    output.positionCS = RDSceneOutlineClip(input.rdOutlinePosition.xyz, input.rdOutlineDirection);\n"
                                      f"#else\n{match[1]}")
