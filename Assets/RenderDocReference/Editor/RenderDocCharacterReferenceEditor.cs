using System.Linq;
using UnityEditor;
using UnityEngine;

namespace Slime.RenderDocReference
{
    [CustomEditor(typeof(RenderDocCharacterReference))]
    internal sealed class RenderDocCharacterReferenceEditor : Editor
    {
        public override void OnInspectorGUI()
        {
            EditorGUILayout.LabelField("RenderDoc frame 8161", EditorStyles.boldLabel);
            var reference = (RenderDocCharacterReference)target;
            EditorGUILayout.LabelField("Scene lighting", "Live URP");
            EditorGUILayout.LabelField("Character draws", reference.Draws.Count.ToString());
            if (GUILayout.Button("Open captured view"))
                RenderDocCharacterPreview.Open(reference);
        }
    }

    internal sealed class RenderDocCharacterPreview : EditorWindow
    {
        private RenderDocCharacterReference reference;
        private RenderTexture preview;
        private int drawIndex;

        public static void Open(RenderDocCharacterReference source)
        {
            var window = GetWindow<RenderDocCharacterPreview>("RenderDoc Character");
            window.reference = source;
            window.drawIndex = source.Draws.Count - 1;
            window.RefreshPreview();
            window.Show();
        }

        private void OnDisable() => ReleasePreview();

        private void OnGUI()
        {
            if (!reference || reference.Draws.Count == 0)
            {
                EditorGUILayout.LabelField("Select the frame 8161 character root to open its captured view.");
                return;
            }

            string[] events = reference.Draws.Select(draw => $"Through EID {draw.eventId}").ToArray();
            EditorGUI.BeginChangeCheck();
            drawIndex = EditorGUILayout.Popup(drawIndex, events);
            if (EditorGUI.EndChangeCheck() || !preview)
                RefreshPreview();

            float remainingHeight = position.height - EditorGUIUtility.singleLineHeight - 8f;
            float aspect = reference.Width / (float)reference.Height;
            float width = Mathf.Min(position.width, remainingHeight * aspect);
            var image = GUILayoutUtility.GetRect(0, width, 0, width / aspect, GUILayout.ExpandWidth(true));
            var rect = new Rect(image.center.x - width / 2, image.y, width, width / aspect);
            GUI.DrawTextureWithTexCoords(rect, preview, new Rect(0, 1, 1, -1), false);
        }

        private void RefreshPreview()
        {
            ReleasePreview();
            if (!reference || drawIndex < 0)
                return;
            preview = reference.CreateCaptureTarget("RenderDoc character preview");
            reference.RenderCapture(preview, reference.Draws[drawIndex].eventId);
            Repaint();
        }

        private void ReleasePreview()
        {
            if (!preview)
                return;
            preview.Release();
            DestroyImmediate(preview);
        }
    }
}
