using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.Experimental.Rendering;
using UnityEngine.Rendering;
using UnityEngine.SceneManagement;

namespace Slime.RenderDocReference
{
    public static class RenderDocCharacterReferenceInstaller
    {
        private const string AssetFolder = "Assets/RenderDocReference/Frame8161";
        private static string CaptureFolder => Path.GetFullPath(Path.Combine(Application.dataPath, "../Logs/RenderDocReferenceCapture"));

        [Serializable]
        private sealed class FrameData
        {
            public int width, height;
            public string targetFormat;
            public float[] viewProjection;
            public DrawData[] draws;
            public TextureData[] textures;
        }

        [Serializable]
        private sealed class DrawData
        {
            public int eventId, vertexCount, stride, clipOffset;
            public string label, vertices, indices, outline;
            public bool sceneLighting;
            public VaryingData[] varyings;
            public TextureBinding[] textures;
            public BufferBinding[] constants;
        }

        [Serializable]
        private sealed class VaryingData
        {
            public int channel, offset, count;
        }

        [Serializable]
        private sealed class TextureBinding
        {
            public string name, id;
        }

        [Serializable]
        private sealed class BufferBinding
        {
            public string name, file;
        }

        [Serializable]
        private sealed class TextureData
        {
            public int width, height, mips, anisotropy;
            public bool cube;
            public float mipBias;
            public string id, format, filter, wrapU, wrapV, wrapW;
            public TextureSlice[] slices;
        }

        [Serializable]
        private sealed class TextureSlice
        {
            public int mip, face;
            public string file;
        }

        [MenuItem("Tools/RenderDoc/Install frame 8161 character in active scene")]
        public static void Install()
        {
            var scene = SceneManager.GetActiveScene();
            if (scene.path != "Assets/Scenes/Charecter.unity")
                throw new InvalidOperationException("Frame 8161 was prepared for Slime's Charecter scene.");

            var source = ReadFrame();
            var format = Enum.Parse<GraphicsFormat>(source.targetFormat);
            Directory.CreateDirectory($"{AssetFolder}/Data");
            Directory.CreateDirectory($"{AssetFolder}/Constants");
            AssetDatabase.Refresh();

            var textures = new Dictionary<string, Texture>();
            foreach (var texture in source.textures)
                textures.Add(texture.id, InstallTexture(texture));

            var definitions = new List<(DrawData source, Mesh mesh, Material material, RenderDocCharacterReference.ConstantBinding[] constants)>();
            foreach (var draw in source.draws)
            {
                string id = draw.eventId.ToString("D4");
                var mesh = SaveAsset(CreateMesh(source, draw), $"{AssetFolder}/Data/EID_{id}_Mesh.asset");
                var shader = AssetDatabase.LoadAssetAtPath<Shader>($"{AssetFolder}/Shaders/EID_{id}.shader");
                if (!shader || ShaderUtil.ShaderHasError(shader))
                    throw new InvalidOperationException($"EID {id} shader is missing or failed to compile.");

                var material = new Material(shader) { name = $"EID {id} {draw.label}" };
                foreach (var binding in draw.textures)
                    material.SetTexture(binding.name, textures[binding.id]);
                material = SaveAsset(material, $"{AssetFolder}/Data/EID_{id}.mat");
                var constants = draw.constants.Select(InstallConstant).ToArray();
                definitions.Add((draw, mesh, material, constants));
            }
            AssetDatabase.SaveAssets();

            var oldRoot = scene.GetRootGameObjects().Select(root => root.GetComponent<RenderDocCharacterReference>())
                .FirstOrDefault(reference => reference);
            Vector3? previousPosition = oldRoot ? oldRoot.transform.position : null;
            Quaternion? previousRotation = oldRoot ? oldRoot.transform.rotation : null;
            var character = new GameObject("RenderDoc Character - Frame 8161");
            Undo.RegisterCreatedObjectUndo(character, "Install RenderDoc character");
            character.SetActive(false);
            var reference = character.AddComponent<RenderDocCharacterReference>();

            Bounds bounds = definitions[0].mesh.bounds;
            foreach (var definition in definitions)
                bounds.Encapsulate(definition.mesh.bounds);
            var origin = new Vector3(bounds.center.x, bounds.min.y, bounds.center.z);
            var draws = new List<RenderDocCharacterReference.Draw>();
            foreach (var definition in definitions)
            {
                var part = new GameObject($"{definition.source.eventId:D4} {definition.source.label}");
                part.transform.SetParent(character.transform, false);
                part.transform.localPosition = -origin;
                part.AddComponent<MeshFilter>().sharedMesh = definition.mesh;
                var renderer = part.AddComponent<MeshRenderer>();
                renderer.sharedMaterial = definition.material;
                ConfigureSceneLighting(renderer, definition.source.sceneLighting);
                renderer.motionVectorGenerationMode = MotionVectorGenerationMode.ForceNoMotion;
                renderer.allowOcclusionWhenDynamic = false;
                draws.Add(new RenderDocCharacterReference.Draw
                {
                    eventId = definition.source.eventId,
                    renderer = renderer,
                    constants = definition.constants
                });
            }

            reference.SetFrame(source.width, source.height, format, draws.ToArray());
            var original = scene.GetRootGameObjects().FirstOrDefault(root => root.name == "R2LuxiyaMd010031");
            var camera = Camera.main;
            Vector3 side = camera ? Vector3.ProjectOnPlane(camera.transform.right, Vector3.up).normalized : Vector3.right;
            Vector3 forward = camera ? Vector3.ProjectOnPlane(camera.transform.forward, Vector3.up).normalized : Vector3.forward;
            character.transform.SetPositionAndRotation(
                previousPosition ?? ((original ? original.transform.position : Vector3.zero) + side * 1.2f),
                previousRotation ?? Quaternion.LookRotation(forward, Vector3.up));
            character.SetActive(true);
            if (oldRoot)
                Undo.DestroyObjectImmediate(oldRoot.gameObject);
            Selection.activeGameObject = character;
            EditorSceneManager.MarkSceneDirty(scene);
        }

        public static void UpdateSceneLighting()
        {
            var reference = UnityEngine.Object.FindFirstObjectByType<RenderDocCharacterReference>();
            if (!reference)
                throw new InvalidOperationException("Install the frame 8161 character before updating its scene lighting.");

            var definitions = ReadFrame().draws.ToDictionary(draw => draw.eventId);
            foreach (var draw in reference.Draws)
            {
                var definition = definitions[draw.eventId];
                ConfigureSceneLighting(draw.renderer, definition.sceneLighting);
                if (!string.IsNullOrEmpty(definition.outline))
                {
                    var mesh = draw.renderer.GetComponent<MeshFilter>().sharedMesh;
                    InstallOutlineChannels(mesh, definition);
                    EditorUtility.SetDirty(mesh);
                }
            }
            AssetDatabase.SaveAssets();
            if (!Application.isPlaying)
                EditorSceneManager.MarkSceneDirty(reference.gameObject.scene);
        }

        private static void ConfigureSceneLighting(MeshRenderer renderer, bool sceneLighting)
        {
            renderer.shadowCastingMode = renderer.sharedMaterial.FindPass("ShadowCaster") >= 0
                ? ShadowCastingMode.On : ShadowCastingMode.Off;
            renderer.receiveShadows = sceneLighting;
            renderer.lightProbeUsage = sceneLighting ? LightProbeUsage.BlendProbes : LightProbeUsage.Off;
            renderer.reflectionProbeUsage = sceneLighting ? ReflectionProbeUsage.BlendProbes : ReflectionProbeUsage.Off;
        }

        [MenuItem("Tools/RenderDoc/Write frame 8161 validation readback")]
        public static void WriteValidationReadback()
        {
            var reference = UnityEngine.Object.FindFirstObjectByType<RenderDocCharacterReference>();
            if (!reference)
                throw new InvalidOperationException("Install the frame 8161 character before reading back the replay.");

            const int validationEvent = 565;
            Directory.CreateDirectory(CaptureFolder);
            var target = reference.CreateCaptureTarget("Frame 8161 validation");
            try
            {
                reference.RenderCapture(target, validationEvent);
                var readback = AsyncGPUReadback.Request(target);
                readback.WaitForCompletion();
                if (readback.hasError)
                    throw new InvalidOperationException($"GPU readback failed at EID {validationEvent}.");
                File.WriteAllBytes(Path.Combine(CaptureFolder, $"unity_{validationEvent:D4}.raw"), readback.GetData<byte>().ToArray());
            }
            finally
            {
                target.Release();
                UnityEngine.Object.DestroyImmediate(target);
            }
        }

        private static FrameData ReadFrame()
        {
            var path = Path.Combine(CaptureFolder, "unity_frame.json");
            if (!File.Exists(path))
                throw new FileNotFoundException("Export and prepare the frame 8161 capture first.", path);
            return JsonUtility.FromJson<FrameData>(File.ReadAllText(path));
        }

        private static RenderDocCharacterReference.ConstantBinding InstallConstant(BufferBinding binding)
        {
            string path = $"{AssetFolder}/Constants/{Path.GetFileNameWithoutExtension(binding.file)}.bytes";
            var data = ReadBytes(binding.file);
            if (!File.Exists(path) || !File.ReadAllBytes(path).SequenceEqual(data))
            {
                File.WriteAllBytes(path, data);
                AssetDatabase.ImportAsset(path, ImportAssetOptions.ForceSynchronousImport);
            }
            return new RenderDocCharacterReference.ConstantBinding
            {
                name = binding.name,
                data = AssetDatabase.LoadAssetAtPath<TextAsset>(path)
            };
        }

        private static Texture InstallTexture(TextureData source)
        {
            var format = Enum.Parse<GraphicsFormat>(source.format);
            var flags = source.mips > 1 ? TextureCreationFlags.MipChain : TextureCreationFlags.None;
            Texture texture;
            if (source.cube)
            {
                var cube = new Cubemap(source.width, format, flags, source.mips);
                foreach (var slice in source.slices)
                    cube.SetPixelData(ReadBytes(slice.file), slice.mip, (CubemapFace)slice.face);
                cube.Apply(false, false);
                texture = cube;
            }
            else
            {
                var tex = new Texture2D(source.width, source.height, format, source.mips, flags);
                foreach (var slice in source.slices)
                    tex.SetPixelData(ReadBytes(slice.file), slice.mip);
                tex.Apply(false, false);
                texture = tex;
            }
            texture.name = source.id;
            texture.filterMode = Enum.Parse<FilterMode>(source.filter);
            texture.wrapModeU = Enum.Parse<TextureWrapMode>(source.wrapU);
            texture.wrapModeV = Enum.Parse<TextureWrapMode>(source.wrapV);
            texture.wrapModeW = Enum.Parse<TextureWrapMode>(source.wrapW);
            texture.anisoLevel = source.anisotropy;
            texture.mipMapBias = source.mipBias;
            return SaveAsset(texture, $"{AssetFolder}/Data/{source.id}.asset");
        }

        private static Mesh CreateMesh(FrameData frame, DrawData draw)
        {
            var recorded = ReadBytes(draw.vertices);
            var viewProjection = new Matrix4x4();
            for (int column = 0; column < 4; ++column)
            {
                int start = column * 4;
                viewProjection.SetColumn(column, new Vector4(frame.viewProjection[start], frame.viewProjection[start + 1],
                    frame.viewProjection[start + 2], frame.viewProjection[start + 3]));
            }
            var clipToWorld = viewProjection.inverse;
            var positions = new Vector3[draw.vertexCount];
            var clips = new Vector4[draw.vertexCount];
            for (int i = 0; i < draw.vertexCount; ++i)
            {
                var clip = ReadVector(recorded, i * draw.stride + draw.clipOffset, 4);
                clips[i] = clip;
                var world = clipToWorld * clip;
                positions[i] = new Vector3(world.x, world.y, world.z) / world.w;
            }

            var indexData = ReadBytes(draw.indices);
            var indices = new int[indexData.Length / sizeof(int)];
            Buffer.BlockCopy(indexData, 0, indices, 0, indexData.Length);
            var mesh = new Mesh
            {
                name = $"EID {draw.eventId:D4} {draw.label}",
                indexFormat = draw.vertexCount > ushort.MaxValue ? IndexFormat.UInt32 : IndexFormat.UInt16,
                vertices = positions
            };
            foreach (var varying in draw.varyings)
            {
                var values = new Vector4[draw.vertexCount];
                for (int i = 0; i < values.Length; ++i)
                    values[i] = ReadVector(recorded, i * draw.stride + varying.offset, varying.count);
                mesh.SetUVs(varying.channel, values);
            }
            mesh.SetUVs(7, clips);
            mesh.SetIndices(indices, MeshTopology.Triangles, 0);
            if (!string.IsNullOrEmpty(draw.outline))
                InstallOutlineChannels(mesh, draw);
            return mesh;
        }

        private static void InstallOutlineChannels(Mesh mesh, DrawData draw)
        {
            var outlineData = ReadBytes(draw.outline);
            if (mesh.vertexCount != draw.vertexCount || outlineData.Length != mesh.vertexCount * 32)
                throw new InvalidDataException($"EID {draw.eventId}: outline data does not match the mesh vertices.");

            var basePositions = new Vector4[mesh.vertexCount];
            var directions = new Vector4[mesh.vertexCount];
            for (int i = 0; i < mesh.vertexCount; ++i)
            {
                basePositions[i] = ReadVector(outlineData, i * 32, 4);
                directions[i] = ReadVector(outlineData, i * 32 + 16, 4);
            }
            mesh.SetUVs(5, basePositions);
            mesh.SetUVs(6, directions);
            mesh.RecalculateBounds();
            var bounds = mesh.bounds;
            bounds.Expand(0.04f);
            mesh.bounds = bounds;
        }

        private static Vector4 ReadVector(byte[] source, int offset, int count)
        {
            var value = Vector4.zero;
            for (int i = 0; i < count; ++i)
                value[i] = BitConverter.ToSingle(source, offset + i * sizeof(float));
            return value;
        }

        private static byte[] ReadBytes(string file) => File.ReadAllBytes(Path.Combine(CaptureFolder, file));

        private static T SaveAsset<T>(T source, string path) where T : UnityEngine.Object
        {
            var existing = AssetDatabase.LoadAssetAtPath<T>(path);
            if (!existing)
            {
                AssetDatabase.CreateAsset(source, path);
                return source;
            }
            EditorUtility.CopySerialized(source, existing);
            EditorUtility.SetDirty(existing);
            UnityEngine.Object.DestroyImmediate(source);
            return existing;
        }
    }
}
