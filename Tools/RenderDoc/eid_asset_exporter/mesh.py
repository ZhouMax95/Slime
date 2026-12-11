import json
import math
import re
import struct

import renderdoc as rd


INDEX_FORMATS = {1: "B", 2: "H", 4: "I"}
COMPONENT_FORMATS = {
    rd.CompType.Float: {2: "e", 4: "f", 8: "d"},
    rd.CompType.UInt: INDEX_FORMATS,
    rd.CompType.SInt: {1: "b", 2: "h", 4: "i"},
    rd.CompType.UNorm: INDEX_FORMATS,
    rd.CompType.SNorm: {1: "b", 2: "h", 4: "i"},
    rd.CompType.UScaled: INDEX_FORMATS,
    rd.CompType.SScaled: {1: "b", 2: "h", 4: "i"},
}


def read_indices(controller, pipe, draw):
    if not draw.flags & rd.ActionFlags.Indexed:
        return list(range(draw.numIndices)), None
    binding = pipe.GetIBuffer()
    component = INDEX_FORMATS.get(binding.byteStride)
    if not component or binding.resourceId == rd.ResourceId.Null():
        raise ValueError("No readable index buffer is bound.")
    count = draw.numIndices
    offset = binding.byteOffset + draw.indexOffset * binding.byteStride
    size = count * binding.byteStride
    data = controller.GetBufferData(binding.resourceId, offset, size)
    if len(data) != size:
        raise ValueError("The index range extends beyond the captured buffer.")
    restart = None
    if pipe.IsRestartEnabled():
        restart = pipe.GetRestartIndex() & ((1 << (binding.byteStride * 8)) - 1)
    return [value[0] for value in struct.iter_unpack("<" + component, data)], restart


def split_primitives(indices, restart):
    begin = 0
    for i, index in enumerate(indices):
        if index == restart:
            yield indices[begin:i]
            begin = i + 1
    yield indices[begin:]


def triangles(topology, indices, restart):
    for group in split_primitives(indices, restart):
        if topology == rd.Topology.TriangleList:
            faces = zip(group[::3], group[1::3], group[2::3])
        elif topology == rd.Topology.TriangleStrip:
            faces = (
                (b, a, c) if i % 2 else (a, b, c)
                for i, (a, b, c) in enumerate(zip(group, group[1:], group[2:]))
            )
        elif topology == rd.Topology.TriangleFan:
            faces = ((group[0], b, c) for b, c in zip(group[1:], group[2:]))
        else:
            raise ValueError("OBJ mesh export requires triangle list, strip or fan. Found {}.".format(topology))
        for a, b, c in faces:
            if a != b and b != c and c != a:
                yield a, b, c


def attribute_role(name):
    normalized = re.sub(r"[^a-z0-9]", "", name.lower())
    if normalized in ("pos", "pos0", "position", "position0", "vertex", "vertexposition") or normalized.endswith("position"):
        return "position"
    if normalized in ("norm", "norm0", "normal", "normal0", "vertexnormal") or normalized.endswith("normal"):
        return "normal"
    if normalized in ("tan", "tan0", "tangent", "tangent0", "vertextangent") or normalized.endswith("tangent"):
        return "tangent"
    if normalized in ("texcoord", "texcoord0", "uv", "uv0", "vertexuv") or normalized.endswith("texcoord0"):
        return "uv"
    return None


def select_attribute(attributes, role, override):
    candidates = [(i, attr) for i, attr in enumerate(attributes)
                  if attr.used and not attr.perInstance and not attr.genericEnabled]
    if override == "-":
        return None
    if override:
        for index, attribute in candidates:
            if override == str(index) or override.casefold() == attribute.name.casefold():
                return attribute
        raise ValueError("{} attribute '{}' is not bound as a vertex input.".format(role, override))
    for _, attribute in candidates:
        if attribute_role(attribute.name) == role:
            return attribute
    if role == "position":
        unnamed = [attribute for _, attribute in candidates if attribute.format.compCount >= 2
                   and attribute.format.compType == rd.CompType.Float and attribute_role(attribute.name) is None]
        if len(unnamed) == 1:
            return unnamed[0]
        available = ", ".join("{}:{}".format(index, attr.name) for index, attr in candidates)
        raise ValueError("Choose the position input by name or index. Available inputs: {}.".format(available or "none"))
    return None


def decoder(fmt):
    if fmt.Special():
        if fmt.type != rd.ResourceFormatType.R10G10B10A2 or fmt.compType != rd.CompType.UNorm:
            raise ValueError("Unsupported vertex format: {}.".format(fmt.Name()))

        def unpack(data, offset):
            word = struct.unpack_from("<I", data, offset)[0]
            values = tuple(((word >> shift) & mask) / mask
                           for shift, mask in ((0, 1023), (10, 1023), (20, 1023), (30, 3)))
            return (values[2], values[1], values[0], values[3]) if fmt.BGRAOrder() else values

        return 4, unpack

    component = COMPONENT_FORMATS.get(fmt.compType, {}).get(fmt.compByteWidth)
    if not component:
        raise ValueError("Unsupported vertex format: {}.".format(fmt.Name()))
    layout = struct.Struct("<" + component * fmt.compCount)
    bits = fmt.compByteWidth * 8
    maximum = (1 << bits) - 1
    signed_max = (1 << (bits - 1)) - 1

    def unpack(data, offset):
        values = layout.unpack_from(data, offset)
        if fmt.compType == rd.CompType.UNorm:
            values = tuple(value / maximum for value in values)
        elif fmt.compType == rd.CompType.SNorm:
            values = tuple(max(-1.0, value / signed_max) for value in values)
        if fmt.BGRAOrder() and len(values) >= 3:
            values = (values[2], values[1], values[0]) + values[3:]
        return values

    return layout.size, unpack


def read_attribute(controller, buffers, attribute, indices):
    if attribute.vertexBuffer >= len(buffers):
        raise ValueError("Vertex buffer slot {} is unbound.".format(attribute.vertexBuffer))
    binding = buffers[attribute.vertexBuffer]
    if binding.resourceId == rd.ResourceId.Null():
        raise ValueError("No buffer is bound for {}.".format(attribute.name))
    width, unpack = decoder(attribute.format)
    stride = binding.byteStride
    low, high = min(indices), max(indices)
    offset = binding.byteOffset + attribute.byteOffset + low * stride
    size = (high - low) * stride + width
    data = controller.GetBufferData(binding.resourceId, offset, size)
    if len(data) != size:
        raise ValueError("Vertex range for {} extends beyond the captured buffer.".format(attribute.name))
    return [unpack(data, (index - low) * stride) for index in indices]


def write_mesh(controller, pipe, action, path, label, overrides):
    if not action.numIndices:
        raise ValueError("The draw has no vertices or indices.")
    topology = pipe.GetPrimitiveTopology()
    source_indices, restart = read_indices(controller, pipe, action)
    offset = action.baseVertex if action.flags & rd.ActionFlags.Indexed else action.vertexOffset
    faces = list(triangles(topology, source_indices, restart))
    if not faces:
        raise ValueError("The draw has no non-degenerate triangle indices.")
    used = {index + offset: 0 for face in faces for index in face}
    if min(used) < 0:
        raise ValueError("The draw references a negative vertex index.")
    indices = list(used)
    used = {index: i for i, index in enumerate(indices)}
    local_faces = [tuple(used[index + offset] for index in face) for face in faces]
    attributes = pipe.GetVertexInputs()
    buffers = pipe.GetVBuffers()
    streams = {}
    names = {}
    for role, components in (("position", 3), ("normal", 3), ("tangent", 4), ("uv", 2)):
        attribute = select_attribute(attributes, role, overrides.get(role, ""))
        if attribute is None:
            if role == "position":
                raise ValueError("A position input is required.")
            continue
        count = attribute.format.compCount
        if count < components and not (role == "position" and count == 2):
            raise ValueError("{} input {} has too few components.".format(role, attribute.name))
        values = read_attribute(controller, buffers, attribute, indices)
        if role == "position" and count == 2:
            values = [value + (0.0,) for value in values]
        streams[role] = [value[:components] for value in values]
        names[role] = attribute.name
        if not all(math.isfinite(value) for vector in streams[role] for value in vector):
            raise ValueError("{} input contains non-finite values.".format(role))

    has_uv, has_normal = "uv" in streams, "normal" in streams

    def face_index(i):
        if has_uv and has_normal:
            return "{0}/{0}/{0}".format(i)
        if has_uv:
            return "{0}/{0}".format(i)
        if has_normal:
            return "{0}//{0}".format(i)
        return str(i)

    with open(path, "w", encoding="utf-8", newline="\n") as stream:
        stream.write("# RenderDoc VS Input, captured coordinate system\no {}\n".format(label))
        for role, prefix in (("position", "v"), ("uv", "vt"), ("normal", "vn")):
            for vector in streams.get(role, ()):
                stream.write(prefix + " " + " ".join("{:.9g}".format(value) for value in vector) + "\n")
        for face in local_faces:
            stream.write("f " + " ".join(face_index(index + 1) for index in face) + "\n")
    metadata = {
        "vertices": len(indices),
        "triangles": len(local_faces),
        "attribute_names": names,
        "topology": str(topology),
        "instances": max(1, action.numInstances),
    }
    if "tangent" in streams:
        unity_path = path.with_suffix(".rdmesh")
        data = {"version": 1, "label": label,
                "triangles": [index for face in local_faces for index in face]}
        for role, field in (("position", "positions"), ("normal", "normals"),
                            ("tangent", "tangents"), ("uv", "uv0")):
            data[field] = [value for vector in streams.get(role, ()) for value in vector]
        with unity_path.open("w", encoding="utf-8", newline="\n") as stream:
            json.dump(data, stream, separators=(",", ":"), allow_nan=False)
            stream.write("\n")
        metadata["unity_mesh_file"] = unity_path.name
    return metadata
