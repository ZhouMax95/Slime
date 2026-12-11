"""Convert a captured RenderDoc fragment module into Unity-compatible HLSL."""

import argparse
import ctypes as c
import hashlib
import json
import re
import struct
from pathlib import Path


SPVC_BACKEND_HLSL = 2
SPVC_CAPTURE_MODE_TAKE_OWNERSHIP = 1
SPVC_COMPILER_OPTION_HLSL_SHADER_MODEL = 0x4000000 | 13
SPVC_RESOURCE_UNIFORM_BUFFER = 1
SPVC_RESOURCE_STORAGE_BUFFER = 2
SPVC_RESOURCE_SUBPASS_INPUT = 5
SPVC_RESOURCE_STORAGE_IMAGE = 6
SPVC_RESOURCE_SAMPLED_IMAGE = 7
SPVC_RESOURCE_PUSH_CONSTANT = 9
SPVC_RESOURCE_SEPARATE_IMAGE = 10
SPVC_RESOURCE_SEPARATE_SAMPLER = 11
SPV_DECORATION_BINDING = 33
SPV_DECORATION_DESCRIPTOR_SET = 34

REGISTER = re.compile(r"\s*:\s*register\(\s*[bstu]\d+(?:\s*,\s*space\d+)?\s*\)")
INTERFACE = re.compile(r"\bstruct\s+SPIRV_Cross_(Input|Output)\s*\{(.*?)\s*}\s*;", re.S)
MEMBER = re.compile(
    r"(?:\s*(\w+(?:\s+\w+)*)\s+)?\s*(\w+)\s+(\w+)\s*:\s*(\w+)\s*;\s*"
)
FRAGMENT_ENTRY = re.compile(r"\b(SPIRV_Cross_Output|void)\s+main(?=\s*\()")
RASTER_HELPERS = """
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
"""


class ReflectedResource(c.Structure):
    _fields_ = [
        ("id", c.c_uint32),
        ("base_type_id", c.c_uint32),
        ("type_id", c.c_uint32),
        ("name", c.c_char_p),
    ]


class SpirvCross:
    def __init__(self, dll):
        self.dll = c.CDLL(str(dll.resolve()))
        ptr = c.c_void_p
        pointer = c.POINTER
        types = {
            "context_create": (c.c_int, pointer(ptr)),
            "context_destroy": (None, ptr),
            "context_get_last_error_string": (c.c_char_p, ptr),
            "context_parse_spirv": (c.c_int, ptr, pointer(c.c_uint32), c.c_size_t, pointer(ptr)),
            "context_create_compiler": (c.c_int, ptr, c.c_int, ptr, c.c_int, pointer(ptr)),
            "compiler_create_compiler_options": (c.c_int, ptr, pointer(ptr)),
            "compiler_options_set_uint": (c.c_int, ptr, c.c_int, c.c_uint),
            "compiler_install_compiler_options": (c.c_int, ptr, ptr),
            "compiler_create_shader_resources": (c.c_int, ptr, pointer(ptr)),
            "compiler_get_active_interface_variables": (c.c_int, ptr, pointer(ptr)),
            "compiler_create_shader_resources_for_active_variables": (c.c_int, ptr, pointer(ptr), ptr),
            "resources_get_resource_list_for_type": (
                c.c_int, ptr, c.c_int, pointer(pointer(ReflectedResource)), pointer(c.c_size_t)
            ),
            "compiler_get_decoration": (c.c_uint, ptr, c.c_uint32, c.c_int),
            "compiler_set_name": (None, ptr, c.c_uint32, c.c_char_p),
            "compiler_get_type_handle": (ptr, ptr, c.c_uint32),
            "compiler_get_declared_struct_size": (c.c_int, ptr, ptr, pointer(c.c_size_t)),
            "compiler_compile": (c.c_int, ptr, pointer(c.c_char_p)),
        }
        for name, (restype, *argtypes) in types.items():
            function = getattr(self.dll, "spvc_" + name)
            function.restype = restype
            function.argtypes = argtypes
            setattr(self, name, function)

    def translate(self, module):
        if len(module) < 20 or len(module) % 4 or module[:4] != b"\x03\x02\x23\x07":
            raise ValueError("Expected a little-endian SPIR-V module.")
        words = (c.c_uint32 * (len(module) // 4)).from_buffer_copy(module)
        context = c.c_void_p()
        if self.context_create(c.byref(context)):
            raise RuntimeError("Unable to initialize the SPIRV-Cross context.")

        def checked(result):
            if result:
                error = self.context_get_last_error_string(context)
                raise RuntimeError(error.decode("utf-8") if error else f"SPIRV-Cross error {result}")

        try:
            ir, compiler, options, resources, active, active_resources = (c.c_void_p() for _ in range(6))
            checked(self.context_parse_spirv(context, words, len(words), c.byref(ir)))
            checked(self.context_create_compiler(
                context, SPVC_BACKEND_HLSL, ir, SPVC_CAPTURE_MODE_TAKE_OWNERSHIP, c.byref(compiler)
            ))
            checked(self.compiler_create_compiler_options(compiler, c.byref(options)))
            checked(self.compiler_options_set_uint(options, SPVC_COMPILER_OPTION_HLSL_SHADER_MODEL, 50))
            checked(self.compiler_install_compiler_options(compiler, options))
            checked(self.compiler_create_shader_resources(compiler, c.byref(resources)))
            checked(self.compiler_get_active_interface_variables(compiler, c.byref(active)))
            checked(self.compiler_create_shader_resources_for_active_variables(
                compiler, c.byref(active_resources), active
            ))

            def resource_list(resource_type, resource_handle):
                values = c.POINTER(ReflectedResource)()
                count = c.c_size_t()
                checked(self.resources_get_resource_list_for_type(
                    resource_handle, resource_type, c.byref(values), c.byref(count)
                ))
                return [values[i] for i in range(count.value)]

            entries = []
            prefixes = {
                SPVC_RESOURCE_UNIFORM_BUFFER: ("constantBuffer", "RD_Buffer"),
                SPVC_RESOURCE_SAMPLED_IMAGE: ("texture", "_RD_Tex"),
                SPVC_RESOURCE_PUSH_CONSTANT: ("pushConstantBuffer", "RD_Buffer"),
                SPVC_RESOURCE_SEPARATE_IMAGE: ("texture", "_RD_Tex"),
                SPVC_RESOURCE_SEPARATE_SAMPLER: ("sampler", "_RD_Sampler"),
            }
            for resource_type in (SPVC_RESOURCE_STORAGE_BUFFER, SPVC_RESOURCE_SUBPASS_INPUT,
                                  SPVC_RESOURCE_STORAGE_IMAGE):
                if resource_list(resource_type, resources):
                    raise ValueError(f"Unsupported SPIRV-Cross fragment resource type {resource_type}.")
            for resource_type, (kind, prefix) in prefixes.items():
                active_ids = {value.id for value in resource_list(resource_type, active_resources)}
                for value in resource_list(resource_type, resources):
                    set_idx = self.compiler_get_decoration(compiler, value.id, SPV_DECORATION_DESCRIPTOR_SET)
                    binding = self.compiler_get_decoration(compiler, value.id, SPV_DECORATION_BINDING)
                    name = (f"{prefix}_PushConstants" if resource_type == SPVC_RESOURCE_PUSH_CONSTANT
                            else f"{prefix}_S{set_idx}_B{binding}")
                    entry = {"kind": kind, "name": name, "set": set_idx, "binding": binding,
                             "staticallyUsed": value.id in active_ids}
                    if resource_type in (SPVC_RESOURCE_UNIFORM_BUFFER, SPVC_RESOURCE_PUSH_CONSTANT):
                        size = c.c_size_t()
                        struct_type = self.compiler_get_type_handle(compiler, value.base_type_id)
                        checked(self.compiler_get_declared_struct_size(compiler, struct_type, c.byref(size)))
                        entry["byteSize"] = size.value
                        entry["alignedByteSize"] = (size.value + 15) & ~15
                        self.compiler_set_name(compiler, value.base_type_id, name.encode("ascii"))
                        self.compiler_set_name(compiler, value.id, (name + "_Data").encode("ascii"))
                    else:
                        self.compiler_set_name(compiler, value.id, name.encode("ascii"))
                    if resource_type == SPVC_RESOURCE_SAMPLED_IMAGE:
                        entry["combined"] = True
                    entries.append(entry)

            output = c.c_char_p()
            checked(self.compiler_compile(compiler, c.byref(output)))
            return output.value.decode("utf-8"), entries
        finally:
            self.context_destroy(context)


def interface_fields(body):
    fields = []
    for statement in body.split(";"):
        if not statement.strip():
            continue
        member = MEMBER.fullmatch(statement + ";")
        if not member:
            raise ValueError(f"Unrecognized shader interface field: {statement.strip()}")
        qualifiers, type_name, name, semantic = member.groups()
        fields.append({"name": name, "type": type_name, "semantic": semantic,
                       "qualifiers": qualifiers or ""})
    return fields


def append_vertex(source, inputs):
    varying = [field for field in inputs if field["semantic"].startswith("TEXCOORD")]
    frag_coord = [field for field in inputs if field["semantic"].lower() == "sv_position"]
    front_face = [field for field in inputs if field["semantic"].lower() == "sv_isfrontface"]
    if len(varying) + len(frag_coord) + len(front_face) != len(inputs):
        raise ValueError("Unsupported raster system value in fragment input.")

    mesh_fields = ["    float3 positionOS : POSITION;", "    float4 captureClip : TEXCOORD7;"]
    raster_fields = []
    assignments = []
    for field in varying:
        semantic = field["semantic"]
        location = int(semantic[len("TEXCOORD"):])
        if location > 6:
            raise ValueError(f"Capture varying {semantic} exceeds the replay mesh layout.")
        type_match = re.fullmatch(r"float([1-4])?", field["type"])
        if not type_match:
            raise ValueError(f"Unsupported replay varying type {field['type']} at {semantic}.")
        count = int(type_match[1] or "1")
        qualifier = (field["qualifiers"] + " ") if field["qualifiers"] else ""
        name = field["name"]
        mesh_fields.append(f"    float4 source{location} : {semantic};")
        raster_fields.append(f"    {qualifier}{field['type']} {name} : {semantic};")
        assignments.append(f"    output.{name} = input.source{location}.{'xyzw'[:count]};")
        field["location"] = location
        field["components"] = count

    if frag_coord:
        insert_point = re.search(r"(?m)^\s*float4\s+\w+\s*:\s*SV_Position\s*;", source)
        if not insert_point:
            raise ValueError("Unable to match SPIRV-Cross FragCoord interface.")
        source = (source[:insert_point.start()] + "\n    float4 rdOriginalClip : TEXCOORD15;"
                  + source[insert_point.start():])
        raster_fields.append("    float4 rdOriginalClip : TEXCOORD15;")
        assignments.append("    output.rdOriginalClip = input.captureClip;")
        symbol = frag_coord[0]["name"]
        original = rf"\b{symbol} = stage_input\.{symbol};\s*{symbol}\.w = 1\.0 / {symbol}\.w;"
        updated = f"{symbol} = RDCaptureFragCoord(stage_input.{symbol}, stage_input.rdOriginalClip);"
        source, replaced = re.subn(original, updated, source)
        if replaced != 1:
            raise ValueError("Unable to replace SPIRV-Cross FragCoord conversion.")
    if front_face:
        symbol = front_face[0]["name"]
        original = f"{symbol} = stage_input.{symbol};"
        updated = (
            f"{original}\n#if defined(RD_FRONT_INVERTED)\n"
            f"    {symbol} = !{symbol};\n#endif"
        )
        if source.count(original) != 1:
            raise ValueError("Unable to locate SPIRV-Cross front-face assignment.")
        source = source.replace(original, updated)

    raster_fields.append("    float4 positionCS : SV_Position;")
    vertex = (
        "\nstruct RDVertexInput\n{\n" + "\n".join(mesh_fields) + "\n};\n\n"
        "struct RDVertexOutput\n{\n" + "\n".join(raster_fields) + "\n};\n\n"
        "RDVertexOutput RDVertex(RDVertexInput input)\n{\n"
        "    RDVertexOutput output;\n" + "\n".join(assignments) + "\n"
        "#if defined(RD_CAPTURE)\n"
        "    output.positionCS = RDCapturePosition(input.captureClip);\n"
        "#else\n"
        "    output.positionCS = TransformObjectToHClip(input.positionOS);\n"
        "#endif\n"
        "    return output;\n"
        "}\n"
    )
    return RASTER_HELPERS + "\n" + source.rstrip() + "\n" + vertex


def unity_hlsl(source, resources, specialization, sampler_overrides=None):
    sampler_overrides = sampler_overrides or {}
    source = REGISTER.sub("", source)
    for resource in resources:
        name = resource["name"]
        sampler_override = sampler_overrides.get((resource["set"], resource["binding"]))
        if resource["kind"] == "texture":
            declaration = re.search(r"\b(Texture\w*)(?:<[^>]+>)?\s+" + re.escape(name) + r"\s*;", source)
            if not declaration:
                raise ValueError(f"Expected texture declaration for {name}.")
            resource["textureType"] = declaration[1]
            if resource.pop("combined", False):
                emitted_sampler = re.escape(f"_{name}_sampler")
                sampler = re.search(r"\b(Sampler(?:Comparison)?State)\s+" + emitted_sampler + r"\s*;", source)
                if sampler:
                    resource["samplerName"] = sampler_override or f"sampler{name}"
                    resource["samplerType"] = sampler[1]
                    source = re.sub(r"\b" + emitted_sampler + r"\b", resource["samplerName"], source)
        elif resource["kind"] == "sampler":
            declaration = re.search(r"\b(Sampler(?:Comparison)?State)\s+" + re.escape(name) + r"\s*;", source)
            if not declaration:
                raise ValueError(f"Expected sampler declaration for {name}.")
            resource["samplerType"] = declaration[1]
            if sampler_override:
                source = re.sub(r"\b" + re.escape(name) + r"\b", sampler_override, source)
                resource["name"] = sampler_override
        elif not re.search(r"\bcbuffer\s+" + re.escape(name) + r"\s*\{", source):
            raise ValueError(f"Expected constant buffer declaration for {name}.")

    interfaces = {kind.lower(): interface_fields(body) for kind, body in INTERFACE.findall(source)}
    source, count = FRAGMENT_ENTRY.subn(r"\1 RDFragment", source)
    if count != 1:
        raise ValueError("Expected a single SPIRV-Cross fragment entry point.")
    macros = sorted(set(int(value) for value in re.findall(r"SPIRV_CROSS_CONSTANT_ID_(\d+)", source)))
    defines = []
    for spec_id in macros:
        if spec_id not in specialization:
            raise ValueError(f"Captured specialization value {spec_id} is required.")
        value = specialization[spec_id]
        if not re.fullmatch(r"true|false|-?(?:\d+(?:\.\d*)?|\.\d+)(?:[eE][+-]?\d+)?[uUfF]?", value):
            raise ValueError(f"Invalid HLSL scalar literal for specialization value {spec_id}: {value}")
        defines.append(f"#define SPIRV_CROSS_CONSTANT_ID_{spec_id} {value}")
    source = append_vertex(source, interfaces.get("input", []))
    metadata = {"entry": "RDFragment", "vertexEntry": "RDVertex", "input": interfaces.get("input", []),
                "output": interfaces.get("output", []), "resources": resources,
                "specializationIds": macros}
    if defines:
        source = "\n".join(defines) + "\n\n" + source
    return source, metadata


def captured_specialization(shader):
    literals = {}
    for item in shader.get("specialization", ()):
        bits = item["valueBits"]
        name = item["type"]
        if name == "UInt":
            value = f"{bits}u"
        elif name in ("Int", "SInt"):
            value = str(struct.unpack("<i", struct.pack("<I", bits))[0])
        elif name == "Float":
            value = f"{struct.unpack('<f', struct.pack('<I', bits))[0]!r}f"
        elif name == "Bool":
            value = "true" if bits else "false"
        else:
            raise ValueError(f"Unsupported captured specialization type {name}.")
        literals[item["id"]] = value
    return literals


def convert(spvc, module, hlsl_path, metadata_path, specialization, samplers, shader=None):
    blob = module.read_bytes()
    checksum = hashlib.sha256(blob).hexdigest()
    if shader and shader.get("sha256") and shader["sha256"] != checksum:
        raise ValueError(f"SPIR-V SHA-256 does not match capture manifest for {module.name}.")
    source, resources = spvc.translate(blob)
    source, metadata = unity_hlsl(source, resources, specialization, samplers)
    metadata["spirvSha256"] = checksum
    if shader:
        metadata["shaderResourceId"] = shader["id"]
    hlsl_path.write_text(source, encoding="utf-8")
    metadata_path.write_text(json.dumps(metadata, indent=2) + "\n", encoding="utf-8")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dll", type=Path, required=True, help="Unity's spirv-cross-c-shared.dll.")
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument("--input", type=Path, help="A fragment shader exported as raw SPIR-V.")
    mode.add_argument("--capture-manifest", type=Path, help="Generate one include per draw in this capture manifest.")
    parser.add_argument("--hlsl", type=Path, help="Destination HLSL file for --input.")
    parser.add_argument("--metadata", type=Path, help="Destination interface and resource JSON for --input.")
    parser.add_argument("--output-dir", type=Path, help="Output directory for --capture-manifest.")
    parser.add_argument("--spec", action="append", default=[], metavar="ID=LITERAL",
                        help="Override a captured specialization constant by its Vulkan SpecId.")
    parser.add_argument("--sampler", action="append", default=[], metavar="SET:BINDING=NAME",
                        help="Override a sampler's HLSL name for Unity inline sampler states.")
    args = parser.parse_args()
    specialization = {}
    for item in args.spec:
        key, sep, value = item.partition("=")
        if not sep or not key.isdecimal():
            parser.error(f"Expected --spec ID=LITERAL, got {item!r}.")
        specialization[int(key)] = value
    sampler_overrides = {}
    for item in args.sampler:
        match = re.fullmatch(r"(\d+):(\d+)=([A-Za-z_]\w*)", item)
        if not match:
            parser.error(f"Expected --sampler SET:BINDING=NAME, got {item!r}.")
        sampler_overrides[int(match[1]), int(match[2])] = match[3]
    if args.input:
        if not args.hlsl or not args.metadata:
            parser.error("--input requires --hlsl and --metadata.")
        convert(SpirvCross(args.dll), args.input, args.hlsl, args.metadata, specialization, sampler_overrides)
        return
    if not args.output_dir:
        parser.error("--capture-manifest requires --output-dir.")
    spvc = SpirvCross(args.dll)
    manifest = json.loads(args.capture_manifest.read_text(encoding="utf-8-sig"))
    args.output_dir.mkdir(parents=True, exist_ok=True)
    for draw in manifest["draws"]:
        shader = draw["shader"]
        source = args.capture_manifest.parent / shader["file"]
        output = args.output_dir / f"eid_{draw['eid']:04}"
        captured = captured_specialization(shader)
        captured.update(specialization)
        convert(spvc, source, output.with_suffix(".hlsl"), output.with_suffix(".json"),
                captured, sampler_overrides, shader)


if __name__ == "__main__":
    main()
