using System;
using System.IO;
using UnityEditor.AssetImporters;
using UnityEngine;
using UnityEngine.Rendering;

[ScriptedImporter(1, "rdmesh")]
public sealed class RenderDocMeshImporter : ScriptedImporter
{
    [Serializable]
    private sealed class MeshData
    {
        public int version;
        public string label;
        public float[] positions;
        public float[] normals;
        public float[] tangents;
        public float[] uv0;
        public int[] triangles;
    }

    public override void OnImportAsset(AssetImportContext context)
    {
        var data = JsonUtility.FromJson<MeshData>(File.ReadAllText(context.assetPath));
        if (data == null || data.version != 1 || data.positions == null ||
            data.positions.Length == 0 || data.positions.Length % 3 != 0)
        {
            context.LogImportError("Expected a version 1 .rdmesh with XYZ positions.");
            return;
        }

        var vertexCount = data.positions.Length / 3;
        if (data.tangents == null || data.tangents.Length != data.positions.Length + vertexCount ||
            !MatchesOptionalStream(data.normals, vertexCount, 3) ||
            !MatchesOptionalStream(data.uv0, vertexCount, 2) ||
            data.triangles == null || data.triangles.Length == 0 || data.triangles.Length % 3 != 0)
        {
            context.LogImportError("The .rdmesh tangent, normal, UV, or triangle stream has the wrong size.");
            return;
        }

        foreach (var index in data.triangles)
        {
            if (index < 0 || index >= vertexCount)
            {
                context.LogImportError("The .rdmesh contains a triangle index outside its vertex range.");
                return;
            }
        }

        var mesh = new Mesh
        {
            name = string.IsNullOrEmpty(data.label) ? Path.GetFileNameWithoutExtension(context.assetPath) : data.label,
            indexFormat = vertexCount > ushort.MaxValue ? IndexFormat.UInt32 : IndexFormat.UInt16,
            vertices = ToVector3(data.positions),
            triangles = data.triangles
        };
        if (data.normals != null && data.normals.Length > 0)
            mesh.normals = ToVector3(data.normals);
        if (data.uv0 != null && data.uv0.Length > 0)
        {
            var uv = new Vector2[vertexCount];
            for (var i = 0; i < uv.Length; i++)
                uv[i] = new Vector2(data.uv0[i * 2], data.uv0[i * 2 + 1]);
            mesh.uv = uv;
        }

        var tangents = new Vector4[vertexCount];
        for (var i = 0; i < tangents.Length; i++)
        {
            var offset = i * 4;
            tangents[i] = new Vector4(data.tangents[offset], data.tangents[offset + 1],
                data.tangents[offset + 2], data.tangents[offset + 3]);
        }
        mesh.tangents = tangents;
        mesh.RecalculateBounds();
        context.AddObjectToAsset("mesh", mesh);
        context.SetMainObject(mesh);
    }

    private static bool MatchesOptionalStream(float[] stream, int vertexCount, int components)
    {
        return stream == null || stream.Length == 0 || stream.Length % components == 0 &&
            stream.Length / components == vertexCount;
    }

    private static Vector3[] ToVector3(float[] values)
    {
        var vectors = new Vector3[values.Length / 3];
        for (var i = 0; i < vectors.Length; i++)
        {
            var offset = i * 3;
            vectors[i] = new Vector3(values[offset], values[offset + 1], values[offset + 2]);
        }
        return vectors;
    }
}
