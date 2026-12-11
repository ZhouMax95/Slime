"""Generate Unity shaders and import inputs from the frame 8161 replay export."""
import argparse
import json
from pathlib import Path

from translate_character_reference import SpirvCross, captured_specialization, unity_hlsl
from character_scene_lighting import OPAQUE_SURFACES, OUTLINES, SURFACES, adapt_fragment, adapt_outline


PARTS = {
    447: "Skin Outline", 454: "Weapon", 461: "Waist", 468: "Cloth", 475: "Skin",
    481: "Weapon Outline", 487: "Face Outline", 493: "Waist Outline", 498: "Cloth Outline",
    505: "Face", 512: "Eyes", 523: "Face Stencil", 529: "Eye Stencil", 542: "Hair",
    553: "Hair Overlay", 565: "Hair Outline", 587: "Cheek", 637: "Cheek Alpha",
}
FORMATS = {"R8G8B8A8_UNORM": "R8G8B8A8_UNorm", "R8G8B8A8_SRGB": "R8G8B8A8_SRGB",
           "R16G16B16A16_FLOAT": "R16G16B16A16_SFloat"}
COMPARE = {"Never": "Never", "AlwaysTrue": "Always", "Less": "Less", "LessEqual": "LEqual",
           "Greater": "Greater", "GreaterEqual": "GEqual", "Equal": "Equal", "NotEqual": "NotEqual"}
ADDRESS = {"Wrap": "Repeat", "Mirror": "Mirror", "ClampEdge": "Clamp", "MirrorOnce": "MirrorOnce"}
SWIZZLE_RGBA = ["Red", "Green", "Blue", "Alpha"]
SWIZZLE_RGB_ONE = ["Red", "Green", "Blue", "One"]
SCENE_LIGHT_KEYWORDS = (
    "#pragma multi_compile_fragment _ _MAIN_LIGHT_SHADOWS _MAIN_LIGHT_SHADOWS_CASCADE _MAIN_LIGHT_SHADOWS_SCREEN",
    "#pragma multi_compile_fragment _ _ADDITIONAL_LIGHTS",
    "#pragma multi_compile_fragment _ _ADDITIONAL_LIGHT_SHADOWS",
    "#pragma multi_compile_fragment _ _CLUSTER_LIGHT_LOOP",
    "#pragma multi_compile_fragment _ _SHADOWS_SOFT _SHADOWS_SOFT_LOW _SHADOWS_SOFT_MEDIUM _SHADOWS_SOFT_HIGH",
    "#pragma multi_compile_fragment _ _LIGHT_COOKIES",
    "#pragma multi_compile_fragment _ _LIGHT_LAYERS",
)
REFLECTION_KEYWORDS = (
    "#pragma multi_compile_fragment _ _REFLECTION_PROBE_BLENDING",
    "#pragma multi_compile_fragment _ _REFLECTION_PROBE_BOX_PROJECTION",
    "#pragma multi_compile_fragment _ _REFLECTION_PROBE_ATLAS",
)


def render_state(draw):
    raster = draw["raster"]
    if not raster["frontCCW"] or raster["depthBiasEnable"]:
        raise ValueError(f"EID {draw['eid']} uses an unsupported raster state.")
    cull = {"Front": "Front", "Back": "Back", "NoCull": "Off"}[raster["cullMode"]]
    depth = draw["depth"]
    blend = draw["blend"]["targets"][0]
    mask = "".join(name for bit, name in enumerate("RGBA") if blend["writeMask"] & (1 << bit))
    result = [f"Cull {cull}", f"ZTest {COMPARE[depth['depthFunction']] if depth['depthTestEnable'] else 'Always'}",
              f"ZWrite {'On' if depth['depthWriteEnable'] else 'Off'}", f"ColorMask {mask or '0'}"]
    if blend["enabled"]:
        def factors(channel):
            state = blend[channel]
            return " ".join(value.replace("Inv", "OneMinus") for value in (state["source"], state["destination"]))

        result += [f"Blend {factors('color')}, {factors('alpha')}",
                   f"BlendOp {blend['color']['operation']}, {blend['alpha']['operation']}"]
    stencil = draw["stencil"]
    if not stencil["enable"]:
        return result
    front, back = stencil["front"], stencil["back"]
    fields = ("reference", "compareMask", "writeMask")
    if any(front[key] != back[key] for key in fields):
        raise ValueError(f"EID {draw['eid']} has separate stencil reference or masks by face.")
    result += ["Stencil", "{", f"    Ref {front['reference']}", f"    ReadMask {front['compareMask']}",
               f"    WriteMask {front['writeMask']}"]
    for side, face in (("Front", front), ("Back", back)):
        result += [f"    Comp{side} {COMPARE[face['function']]}", f"    Pass{side} {face['passOperation']}",
                   f"    Fail{side} {face['failOperation']}", f"    ZFail{side} {face['depthFailOperation']}"]
    return result + ["}"]


def shaderlab(draw, width, height, ordinal, properties):
    eid = draw["eid"]
    lines = [f'Shader "Slime/RenderDoc Frame 8161/EID {eid:04d}"', "{", "    Properties", "    {"]
    lines += [f'        [NoScaleOffset] {name} ("Resource {rid}", {kind}) = "" {{}}'
              for name, rid, kind in properties]
    lines += ["    }", "    SubShader", "    {",
              f'        Tags {{ "RenderPipeline"="UniversalPipeline" "Queue"="Geometry+{50 + ordinal}" "DisableBatching"="True" }}']
    for name, tag in (("Scene", "UniversalForwardOnly"), ("Capture", "RenderDocCapture")):
        lines += ["        Pass", "        {", f'            Name "{name}"',
                  f'            Tags {{ "LightMode"="{tag}" }}']
        lines += ["            " + item for item in render_state(draw)]
        lines += ["            HLSLPROGRAM", "            #pragma target 5.0", "            #pragma vertex RDVertex",
                  "            #pragma fragment RDFragment",
                  '            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"']
        if name == "Capture":
            lines.append("            #define RD_CAPTURE 1")
        elif eid in SURFACES:
            lines += ["            " + item for item in SCENE_LIGHT_KEYWORDS]
            if SURFACES[eid].reflection_coord:
                lines += ["            " + item for item in REFLECTION_KEYWORDS]
            lines += ["            #define RD_SCENE_LIGHTING 1", '            #include "../RenderDocSceneLighting.hlsl"']
        elif eid in OUTLINES:
            lines += ["            #define RD_SCENE_OUTLINE 1", '            #include "../RenderDocSceneOutline.hlsl"']
        vp = draw["viewport"]
        if (vp["x"], vp["y"], vp["width"], vp["height"]) == (0, 0, width, height):
            lines.append("            #define RD_FULL_VIEWPORT 1")
        view = ", ".join(f"{vp[key]:.9g}" for key in ("x", "y", "width", "height"))
        depth = int(draw["depth"]["negativeOneToOne"])
        lines += [f"            #define RD_Viewport float4({view})",
                  f"            #define RD_Depth float4({vp['minDepth']:.9g}, {vp['maxDepth']:.9g}, {depth}, 0)",
                  f"            #define RD_TargetSize float4({width}, {height}, 0, 0)",
                  f'            #include "EID_{eid:04d}.hlsl"', "            ENDHLSL", "        }"]
    if eid in OPAQUE_SURFACES:
        cull = {"Front": "Front", "Back": "Back", "NoCull": "Off"}[draw["raster"]["cullMode"]]
        lines += [
            "        Pass", "        {", '            Name "ShadowCaster"',
            '            Tags { "LightMode"="ShadowCaster" }', f"            Cull {cull}",
            "            ZTest LEqual", "            ZWrite On", "            ColorMask 0",
            "            HLSLPROGRAM", "            #pragma target 4.5", "            #pragma vertex RDShadowVertex",
            "            #pragma fragment RDShadowFragment",
            "            #pragma multi_compile_vertex _ _CASTING_PUNCTUAL_LIGHT_SHADOW",
        ]
        if eid in (505, 512):
            lines.append(f"            #define RD_SHADOW_NORMAL_TEXCOORD TEXCOORD{4 if eid == 505 else 3}")
        lines += ['            #include "../RenderDocSceneShadowCaster.hlsl"', "            ENDHLSL", "        }"]
    return "\n".join(lines + ["    }", "    FallBack Off", "}"]) + "\n"


def texture_spec(view, source, texture_id, data):
    sampler = view["sampler"]
    mip_count = view["numMips"]
    first_mip = view["firstMip"]
    swizzle = view["swizzle"]
    filtering = sampler["filter"]
    if filtering["minify"] != filtering["magnify"] or sampler["unnormalized"]:
        raise ValueError(f"Unsupported filtering for resource {view['resource']}.")
    if mip_count > 1 and (sampler["minLOD"] > 0 or sampler["maxLOD"] < mip_count - 1):
        raise ValueError(f"Unsupported mip range for resource {view['resource']}.")
    if swizzle not in (SWIZZLE_RGBA, SWIZZLE_RGB_ONE):
        raise ValueError(f"Unsupported component mapping {swizzle}.")

    unity_filter = "Point" if filtering["minify"] == "Point" else "Bilinear"
    if unity_filter == "Bilinear" and mip_count > 1 and filtering["mip"] != "Point":
        unity_filter = "Trilinear"
    slices = []
    for subresource in source["subresources"]:
        mip = subresource["mip"] - first_mip
        face = subresource["slice"] - view["firstSlice"]
        if not (0 <= mip < mip_count and 0 <= face < view["numSlices"]):
            continue
        file = subresource["file"]
        if swizzle == SWIZZLE_RGB_ONE:
            texels = bytearray((data / file).read_bytes())
            texels[3::4] = b"\xff" * (len(texels) // 4)
            file = f"{Path(file).stem}_alpha_one.texels"
            (data / file).write_bytes(texels)
        slices.append({"mip": mip, "face": face, "file": file})
    return {"id": texture_id, "width": max(1, source["width"] >> first_mip),
            "height": max(1, source["height"] >> first_mip), "mips": mip_count, "cube": source["cubemap"],
            "format": FORMATS[view["viewFormat"]["name"]], "filter": unity_filter, "slices": slices,
            "anisotropy": round(sampler["maxAnisotropy"]), "mipBias": sampler["mipBias"],
            **{f"wrap{axis}": ADDRESS[sampler[f"address{axis}"]] for axis in "UVW"}}


def prepare(data, output, dll):
    manifest = json.loads((data / "manifest.json").read_text(encoding="utf-8"))
    target = manifest["snapshots"][0]["color"]
    width, height = target["width"], target["height"]
    projection = [value for column in manifest["camera"]["worldToClipColumns"] for value in column]
    frame = {"width": width, "height": height, "viewProjection": projection,
             "targetFormat": FORMATS[target["format"]["name"]], "draws": []}
    translator = SpirvCross(dll)
    textures = {}
    output.mkdir(parents=True, exist_ok=True)
    for ordinal, draw in enumerate(manifest["draws"]):
        eid = draw["eid"]
        shader = draw["shader"]
        source, resources = translator.translate((data / shader["file"]).read_bytes())
        fragment, reflection = unity_hlsl(source, resources, captured_specialization(shader))
        fragment = adapt_outline(adapt_fragment(fragment, eid), eid)
        properties, bindings, constants = [], [], []
        for resource in reflection["resources"]:
            slot = (resource["set"], resource["binding"])
            name = resource["name"]
            if resource["kind"] == "constantBuffer":
                buffer = next((item for item in draw["buffers"] if (item["set"], item["binding"]) == slot), None)
                if not buffer:
                    if resource["staticallyUsed"]:
                        raise ValueError(f"EID {eid} uses unbound buffer {name}.")
                    continue
                if buffer["size"] < resource["byteSize"]:
                    raise ValueError(f"EID {eid} {name} is too short for its shader block.")
                constants.append({"name": name, "file": buffer["file"]})
            elif resource["kind"] == "texture":
                view = next(item for item in draw["textures"] if (item["set"], item["binding"]) == slot)
                rid = view["resource"]
                texture_id = f"R{rid}_S{view['sampler']['resource']}_V{view['view']}"
                if texture_id not in textures:
                    textures[texture_id] = texture_spec(view, manifest["textures"][str(rid)], texture_id, data)
                properties.append((name, rid, "Cube" if textures[texture_id]["cube"] else "2D"))
                bindings.append({"name": name, "id": texture_id})
            else:
                raise ValueError(f"EID {eid} uses an independent sampler without a Unity mapping.")

        outputs = {item["location"]: item for item in draw["vsOutputs"]}
        varyings = []
        for item in reflection["input"]:
            if "location" not in item:
                continue
            source = outputs[item["location"]]
            if source["type"] != "Float" or source["count"] != item["components"] or source["component"]:
                raise ValueError(f"EID {eid} varying {item['location']} differs across stages.")
            varyings.append({"channel": source["location"], "offset": source["offset"], "count": source["count"]})
        clip = next(item for item in draw["vsOutputs"] if item["system"] == "Position")
        outline = f"eid_{eid:04d}.outline" if eid in OUTLINES else ""
        if outline and not (data / outline).is_file():
            raise FileNotFoundError(f"{outline} is required. Run export_character_outline.py with qrenderdoc first.")
        frame["draws"].append({"eventId": eid, "label": PARTS[eid], "vertexCount": draw["vertexCount"], "outline": outline,
                               "sceneLighting": eid in SURFACES,
                               "stride": draw["vertexStride"], "vertices": draw["vertices"], "indices": draw["indices"],
                               "clipOffset": clip["offset"], "varyings": varyings, "textures": bindings, "constants": constants})
        (output / f"EID_{eid:04d}.hlsl").write_text(
            f"// Frame 8161, EID {eid}, fragment resource {shader['id']}. Generated from captured SPIR-V.\n" + fragment,
            encoding="utf-8")
        (output / f"EID_{eid:04d}.shader").write_text(
            shaderlab(draw, width, height, ordinal, properties), encoding="utf-8")
    frame["textures"] = list(textures.values())
    (data / "unity_frame.json").write_text(json.dumps(frame, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--data", type=Path, default=Path("Logs/RenderDocReferenceCapture"))
    parser.add_argument("--shaders", type=Path, default=Path("Assets/RenderDocReference/Frame8161/Shaders"))
    parser.add_argument("--dll", type=Path, required=True, help="spirv-cross-c-shared.dll from the Unity installation")
    args = parser.parse_args()
    prepare(args.data, args.shaders, args.dll)
