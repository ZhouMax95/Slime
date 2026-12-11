using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using UnityEngine;
using UnityEngine.Experimental.Rendering;
using UnityEngine.Rendering;

namespace Slime.RenderDocReference
{
    [ExecuteAlways]
    [DisallowMultipleComponent]
    public sealed class RenderDocCharacterReference : MonoBehaviour
    {
        [Serializable]
        public struct ConstantBinding
        {
            public string name;
            public TextAsset data;
        }

        [Serializable]
        public struct Draw
        {
            public int eventId;
            public MeshRenderer renderer;
            public ConstantBinding[] constants;
        }

        [StructLayout(LayoutKind.Sequential)]
        private struct ConstantRow
        {
            public uint x, y, z, w;
        }

        [SerializeField] private int width = 1920;
        [SerializeField] private int height = 1080;
        [SerializeField] private GraphicsFormat targetFormat = GraphicsFormat.R8G8B8A8_UNorm;
        [SerializeField] private Draw[] draws = Array.Empty<Draw>();

        private readonly Dictionary<TextAsset, GraphicsBuffer> buffers = new();

        public int Width => width;
        public int Height => height;
        public GraphicsFormat TargetFormat => targetFormat;
        public IReadOnlyList<Draw> Draws => draws;

        public void SetFrame(int frameWidth, int frameHeight, GraphicsFormat format, Draw[] frameDraws)
        {
            ReleaseBuffers();
            width = frameWidth;
            height = frameHeight;
            targetFormat = format;
            draws = frameDraws;
            if (isActiveAndEnabled)
                BindConstants();
        }

        private void OnEnable() => BindConstants();

        private void OnDisable() => ReleaseBuffers();

        private void BindConstants()
        {
            foreach (var draw in draws)
            {
                if (!draw.renderer)
                    continue;

                var properties = new MaterialPropertyBlock();
                foreach (var constant in draw.constants)
                {
                    if (!buffers.TryGetValue(constant.data, out var buffer))
                    {
                        var data = constant.data.bytes;
                        var words = new uint[((data.Length + 15) / 16) * 4];
                        Buffer.BlockCopy(data, 0, words, 0, data.Length);
                        var rows = new ConstantRow[words.Length / 4];
                        for (int i = 0; i < rows.Length; ++i)
                        {
                            int start = i * 4;
                            rows[i] = new ConstantRow
                            {
                                x = words[start], y = words[start + 1],
                                z = words[start + 2], w = words[start + 3]
                            };
                        }

                        buffer = new GraphicsBuffer(GraphicsBuffer.Target.Constant, rows.Length, 16);
                        buffer.SetData(rows);
                        buffers.Add(constant.data, buffer);
                    }

                    properties.SetConstantBuffer(Shader.PropertyToID(constant.name), buffer, 0, buffer.count * 16);
                }
                draw.renderer.SetPropertyBlock(properties);
            }
        }

        private void ReleaseBuffers()
        {
            foreach (var draw in draws)
                if (draw.renderer)
                    draw.renderer.SetPropertyBlock(null);
            foreach (var buffer in buffers.Values)
                buffer.Dispose();
            buffers.Clear();
        }

        public RenderTexture CreateCaptureTarget(string targetName)
        {
            var descriptor = new RenderTextureDescriptor(width, height)
            {
                graphicsFormat = targetFormat,
                depthStencilFormat = GraphicsFormat.D32_SFloat_S8_UInt,
                msaaSamples = 1,
                useMipMap = false
            };
            return new RenderTexture(descriptor) { name = targetName };
        }

        public void RenderCapture(RenderTexture target, int throughEvent = int.MaxValue)
        {
            if (target.width != width || target.height != height || target.graphicsFormat != targetFormat)
                throw new ArgumentException("The capture target must match the recorded size and color format.", nameof(target));

            using var commands = new CommandBuffer { name = "RenderDoc frame 8161 character replay" };
            commands.SetRenderTarget(target);
            commands.ClearRenderTarget(RTClearFlags.All, Color.clear, 1f, 0);
            var properties = new MaterialPropertyBlock();
            foreach (var draw in draws)
            {
                if (draw.eventId > throughEvent)
                    break;

                var renderer = draw.renderer;
                var mesh = renderer.GetComponent<MeshFilter>().sharedMesh;
                var material = renderer.sharedMaterial;
                int pass = material.FindPass("Capture");
                if (pass < 0)
                    throw new InvalidOperationException($"EID {draw.eventId} is missing the Capture pass.");

                renderer.GetPropertyBlock(properties);
                commands.DrawMesh(mesh, Matrix4x4.identity, material, 0, pass, properties);
            }
            Graphics.ExecuteCommandBuffer(commands);
        }
    }
}
