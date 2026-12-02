using System;
using UnityEditor;
using UnityEngine;
using UnityEngine.Rendering;

/// <summary>
/// 在 Scene 视图中对比模型导入法线、由三角面重建的几何法线和顶点色法线。
/// 主要用于检查角色脸部是否使用了为卡通光照定制的法线。
/// </summary>
public sealed class CharacterNormalGizmosWindow : EditorWindow
{
    private enum VertexColorEncoding
    {
        RGB = 0,
        Oct = 1,
        HemiOct = 2
    }

    [SerializeField] private Renderer targetRenderer;
    [SerializeField] private bool drawImportedNormals = true;
    [SerializeField] private bool drawGeometryNormals = true;
    [SerializeField] private bool drawVertexColorNormals;
    [SerializeField] private VertexColorEncoding vertexColorEncoding = VertexColorEncoding.HemiOct;
    [SerializeField] private bool heatmapImportedNormals = true;
    [SerializeField] private bool onlyLargeDifferences;
    [SerializeField] private float differenceThreshold = 20f;
    [SerializeField] private bool onlySceneFacing = true;
    [SerializeField] private bool liveSkinnedMesh = true;
    [SerializeField] private float normalLength = 0.025f;
    [SerializeField] private float lineWidth = 1.5f;
    [SerializeField] private int vertexStep = 1;
    [SerializeField] private int maxDisplayedNormals = 4000;

    private Vector3[] positions = Array.Empty<Vector3>();
    private Vector3[] importedNormals = Array.Empty<Vector3>();
    private Vector3[] geometryNormals = Array.Empty<Vector3>();
    private Vector3[] vertexColorNormals = Array.Empty<Vector3>();
    private float[] deviationAngles = Array.Empty<float>();
    private Mesh bakedSkinnedMesh;
    private string cacheError;
    private double lastSkinnedMeshUpdate;
    private float averageDeviation;
    private float maximumDeviation;
    private int validVertexCount;

    private static readonly Color ImportedColor = new Color(0.2f, 1f, 0.25f, 1f);
    private static readonly Color GeometryColor = new Color(0.1f, 0.8f, 1f, 1f);
    private static readonly Color VertexColorNormalColor = new Color(1f, 0.25f, 1f, 1f);

    [MenuItem("Tools/角色渲染/法线 Gizmos 检查器")]
    private static void Open()
    {
        CharacterNormalGizmosWindow window =
            GetWindow<CharacterNormalGizmosWindow>("法线 Gizmos");
        window.minSize = new Vector2(400f, 500f);
        window.TryUseSelection();
    }

    private void OnEnable()
    {
        SceneView.duringSceneGui += DrawSceneNormals;
        Selection.selectionChanged += OnSelectionChanged;
        TryUseSelection();
    }

    private void OnDisable()
    {
        SceneView.duringSceneGui -= DrawSceneNormals;
        Selection.selectionChanged -= OnSelectionChanged;
        DestroyBakedMesh();
    }

    private void OnSelectionChanged()
    {
        if (targetRenderer == null)
            TryUseSelection();
        Repaint();
    }

    private void OnGUI()
    {
        EditorGUILayout.LabelField("目标", EditorStyles.boldLabel);
        EditorGUI.BeginChangeCheck();
        targetRenderer = (Renderer)EditorGUILayout.ObjectField(
            "Renderer", targetRenderer, typeof(Renderer), true);
        if (EditorGUI.EndChangeCheck())
            RebuildCache();

        using (new EditorGUILayout.HorizontalScope())
        {
            if (GUILayout.Button("读取当前选择"))
                TryUseSelection(true);
            if (GUILayout.Button("刷新网格数据"))
                RebuildCache();
            using (new EditorGUI.DisabledScope(targetRenderer == null))
            {
                if (GUILayout.Button("在 Scene 中聚焦"))
                {
                    Selection.activeGameObject = targetRenderer.gameObject;
                    SceneView.lastActiveSceneView?.FrameSelected();
                }
            }
        }

        EditorGUILayout.Space();
        EditorGUILayout.LabelField("显示内容", EditorStyles.boldLabel);
        drawImportedNormals = EditorGUILayout.ToggleLeft(
            "导入法线（绿；可按偏差显示热力色）", drawImportedNormals);
        drawGeometryNormals = EditorGUILayout.ToggleLeft(
            "三角面重建的几何法线（青）", drawGeometryNormals);
        drawVertexColorNormals = EditorGUILayout.ToggleLeft(
            "顶点色解码法线（紫，用于检查描边法线）", drawVertexColorNormals);
        using (new EditorGUI.DisabledScope(!drawVertexColorNormals))
        {
            EditorGUI.indentLevel++;
            EditorGUI.BeginChangeCheck();
            vertexColorEncoding = (VertexColorEncoding)EditorGUILayout.EnumPopup(
                "顶点色编码", vertexColorEncoding);
            if (EditorGUI.EndChangeCheck())
                RebuildCache();
            EditorGUI.indentLevel--;
        }
        heatmapImportedNormals = EditorGUILayout.Toggle(
            "导入法线偏差热力图", heatmapImportedNormals);

        EditorGUILayout.Space();
        EditorGUILayout.LabelField("筛选与性能", EditorStyles.boldLabel);
        onlyLargeDifferences = EditorGUILayout.Toggle(
            "只看疑似重映射顶点", onlyLargeDifferences);
        differenceThreshold = EditorGUILayout.Slider(
            "偏差阈值", differenceThreshold, 0f, 90f);
        onlySceneFacing = EditorGUILayout.Toggle(
            "仅显示朝向 Scene 相机", onlySceneFacing);
        liveSkinnedMesh = EditorGUILayout.Toggle(
            "实时刷新蒙皮姿态", liveSkinnedMesh);
        vertexStep = EditorGUILayout.IntSlider("顶点采样步长", vertexStep, 1, 100);
        maxDisplayedNormals = EditorGUILayout.IntSlider(
            "最多显示顶点数", maxDisplayedNormals, 100, 20000);
        normalLength = EditorGUILayout.Slider("法线长度（世界单位）", normalLength, 0.001f, 0.2f);
        lineWidth = EditorGUILayout.Slider("线宽", lineWidth, 1f, 5f);

        EditorGUILayout.Space();
        DrawAnalysisSummary();

        if (!string.IsNullOrEmpty(cacheError))
            EditorGUILayout.HelpBox(cacheError, MessageType.Warning);

        EditorGUILayout.HelpBox(
            "判断方法：面部导入法线若大面积明显偏离青色几何法线，并呈规则的球面、" +
            "圆柱面或统一方向分布，通常说明模型为卡通光照重映射过法线。" +
            "少量偏差也可能只是普通平滑、硬边、UV 接缝或三角形面积权重造成，不能单凭单个顶点下结论。",
            MessageType.Info);

        if (GUI.changed)
        {
            SceneView.RepaintAll();
            Repaint();
        }
    }

    private void DrawAnalysisSummary()
    {
        if (validVertexCount == 0)
        {
            EditorGUILayout.HelpBox("请选择带 Mesh 的 Renderer。", MessageType.Info);
            return;
        }

        int aboveThreshold = 0;
        for (int i = 0; i < deviationAngles.Length; i++)
        {
            if (deviationAngles[i] >= differenceThreshold)
                aboveThreshold++;
        }

        float ratio = deviationAngles.Length > 0
            ? 100f * aboveThreshold / deviationAngles.Length
            : 0f;
        EditorGUILayout.LabelField("分析结果", EditorStyles.boldLabel);
        EditorGUILayout.LabelField("有效顶点", validVertexCount.ToString("N0"));
        EditorGUILayout.LabelField(
            "导入法线 vs 几何法线",
            $"平均 {averageDeviation:F1}° / 最大 {maximumDeviation:F1}°");
        EditorGUILayout.LabelField(
            $"≥ {differenceThreshold:F0}° 的顶点",
            $"{aboveThreshold:N0}（{ratio:F1}%）");
    }

    private void TryUseSelection(bool force = false)
    {
        GameObject selected = Selection.activeGameObject;
        if (selected == null || (!force && targetRenderer != null))
            return;

        Renderer renderer = selected.GetComponent<Renderer>();
        if (renderer == null)
            renderer = selected.GetComponentInChildren<Renderer>();
        if (renderer == null)
            renderer = selected.GetComponentInParent<Renderer>();
        if (renderer == null)
            return;

        targetRenderer = renderer;
        RebuildCache();
        Repaint();
    }

    private void DrawSceneNormals(SceneView sceneView)
    {
        if (targetRenderer == null || Event.current.type != EventType.Repaint)
            return;

        if (targetRenderer is SkinnedMeshRenderer && liveSkinnedMesh &&
            EditorApplication.timeSinceStartup - lastSkinnedMeshUpdate > 0.1d)
        {
            RebuildCache();
        }

        if (positions.Length == 0 || positions.Length != importedNormals.Length)
            return;

        Matrix4x4 localToWorld = targetRenderer.localToWorldMatrix;
        Matrix4x4 normalMatrix = localToWorld.inverse.transpose;
        Camera sceneCamera = sceneView.camera;
        int stride = Mathf.Max(1, vertexStep);
        int candidateCount = Mathf.CeilToInt((float)positions.Length / stride);
        if (candidateCount > maxDisplayedNormals)
            stride *= Mathf.CeilToInt((float)candidateCount / maxDisplayedNormals);

        CompareFunction oldZTest = Handles.zTest;
        Color oldColor = Handles.color;
        Handles.zTest = CompareFunction.LessEqual;

        for (int i = 0; i < positions.Length; i += stride)
        {
            if (onlyLargeDifferences && deviationAngles[i] < differenceThreshold)
                continue;

            Vector3 worldPosition = localToWorld.MultiplyPoint3x4(positions[i]);
            Vector3 importedWorldNormal =
                normalMatrix.MultiplyVector(importedNormals[i]).normalized;
            Vector3 geometryWorldNormal =
                normalMatrix.MultiplyVector(geometryNormals[i]).normalized;
            if (onlySceneFacing && sceneCamera != null &&
                Vector3.Dot(geometryWorldNormal,
                    sceneCamera.transform.position - worldPosition) <= 0f)
            {
                continue;
            }

            if (drawGeometryNormals)
                DrawNormal(worldPosition, geometryWorldNormal, GeometryColor);

            if (drawImportedNormals)
            {
                Color color = heatmapImportedNormals
                    ? EvaluateHeatmap(deviationAngles[i])
                    : ImportedColor;
                DrawNormal(worldPosition, importedWorldNormal, color);
            }

            if (drawVertexColorNormals && vertexColorNormals.Length == positions.Length)
            {
                Vector3 colorWorldNormal =
                    normalMatrix.MultiplyVector(vertexColorNormals[i]).normalized;
                DrawNormal(worldPosition, colorWorldNormal, VertexColorNormalColor);
            }
        }

        Handles.color = oldColor;
        Handles.zTest = oldZTest;
    }

    private void DrawNormal(Vector3 origin, Vector3 direction, Color color)
    {
        if (direction.sqrMagnitude < 0.000001f)
            return;
        Handles.color = color;
        Handles.DrawAAPolyLine(lineWidth, origin, origin + direction * normalLength);
    }

    private Color EvaluateHeatmap(float angle)
    {
        float t = Mathf.InverseLerp(0f, Mathf.Max(1f, differenceThreshold * 2f), angle);
        return Color.Lerp(ImportedColor, new Color(1f, 0.1f, 0.05f, 1f), t);
    }

    private void RebuildCache()
    {
        cacheError = null;
        positions = Array.Empty<Vector3>();
        importedNormals = Array.Empty<Vector3>();
        geometryNormals = Array.Empty<Vector3>();
        vertexColorNormals = Array.Empty<Vector3>();
        deviationAngles = Array.Empty<float>();
        averageDeviation = 0f;
        maximumDeviation = 0f;
        validVertexCount = 0;

        Mesh source = GetMeshForAnalysis();
        if (source == null)
        {
            SceneView.RepaintAll();
            return;
        }

        try
        {
            positions = source.vertices;
            importedNormals = source.normals;
            if (positions.Length == 0 || importedNormals.Length != positions.Length)
            {
                cacheError = "目标网格没有可用的顶点法线。";
                return;
            }

            geometryNormals = BuildGeometryNormals(source, positions, importedNormals);
            deviationAngles = new float[positions.Length];
            float totalAngle = 0f;
            for (int i = 0; i < positions.Length; i++)
            {
                float angle = Vector3.Angle(importedNormals[i], geometryNormals[i]);
                deviationAngles[i] = angle;
                totalAngle += angle;
                maximumDeviation = Mathf.Max(maximumDeviation, angle);
            }

            averageDeviation = totalAngle / positions.Length;
            validVertexCount = positions.Length;
            vertexColorNormals = DecodeVertexColorNormals(source, importedNormals);
        }
        catch (Exception exception)
        {
            cacheError = "无法读取网格数据：" + exception.Message +
                         "\n请检查模型导入设置中的 Read/Write，或确认 Mesh 数据有效。";
        }
        finally
        {
            lastSkinnedMeshUpdate = EditorApplication.timeSinceStartup;
            SceneView.RepaintAll();
        }
    }

    private Mesh GetMeshForAnalysis()
    {
        if (targetRenderer is SkinnedMeshRenderer skinnedRenderer)
        {
            if (skinnedRenderer.sharedMesh == null)
                return null;
            if (bakedSkinnedMesh == null)
            {
                bakedSkinnedMesh = new Mesh
                {
                    name = "CharacterNormalGizmos_TemporaryMesh",
                    hideFlags = HideFlags.HideAndDontSave
                };
            }
            skinnedRenderer.BakeMesh(bakedSkinnedMesh);
            return bakedSkinnedMesh;
        }

        MeshFilter meshFilter = targetRenderer.GetComponent<MeshFilter>();
        return meshFilter != null ? meshFilter.sharedMesh : null;
    }

    private static Vector3[] BuildGeometryNormals(
        Mesh mesh, Vector3[] vertices, Vector3[] fallbackNormals)
    {
        var result = new Vector3[vertices.Length];
        for (int subMesh = 0; subMesh < mesh.subMeshCount; subMesh++)
        {
            if (mesh.GetTopology(subMesh) != MeshTopology.Triangles)
                continue;

            int[] triangles = mesh.GetTriangles(subMesh);
            for (int i = 0; i + 2 < triangles.Length; i += 3)
            {
                int i0 = triangles[i];
                int i1 = triangles[i + 1];
                int i2 = triangles[i + 2];
                Vector3 faceNormal = Vector3.Cross(
                    vertices[i1] - vertices[i0],
                    vertices[i2] - vertices[i0]);
                result[i0] += faceNormal;
                result[i1] += faceNormal;
                result[i2] += faceNormal;
            }
        }

        for (int i = 0; i < result.Length; i++)
        {
            result[i] = result[i].sqrMagnitude > 0.000001f
                ? result[i].normalized
                : fallbackNormals[i].normalized;
        }
        return result;
    }

    private Vector3[] DecodeVertexColorNormals(Mesh mesh, Vector3[] normals)
    {
        Color[] colors = mesh.colors;
        Vector4[] tangents = mesh.tangents;
        if (colors.Length != mesh.vertexCount || tangents.Length != mesh.vertexCount)
            return Array.Empty<Vector3>();

        var result = new Vector3[mesh.vertexCount];
        for (int i = 0; i < result.Length; i++)
        {
            Vector3 normal = normals[i].normalized;
            Vector4 tangentData = tangents[i];
            Vector3 tangent =
                new Vector3(tangentData.x, tangentData.y, tangentData.z).normalized;
            Vector3 bitangent = Vector3.Cross(normal, tangent) * tangentData.w;
            Vector3 normalTS = DecodeNormal(colors[i], vertexColorEncoding);
            result[i] = (
                tangent * normalTS.x +
                bitangent * normalTS.y +
                normal * normalTS.z).normalized;
        }
        return result;
    }

    private static Vector3 DecodeNormal(Color color, VertexColorEncoding encoding)
    {
        if (encoding == VertexColorEncoding.RGB)
            return new Vector3(
                color.r * 2f - 1f,
                color.g * 2f - 1f,
                color.b * 2f - 1f).normalized;

        float x = color.r * 2f - 1f;
        float y = color.g * 2f - 1f;
        if (encoding == VertexColorEncoding.HemiOct)
        {
            float normalX = (x + y) * 0.5f;
            float normalY = (x - y) * 0.5f;
            float normalZ = Mathf.Max(0f, 1f - Mathf.Abs(normalX) - Mathf.Abs(normalY));
            return new Vector3(normalX, normalY, normalZ).normalized;
        }

        Vector3 normal = new Vector3(x, y, 1f - Mathf.Abs(x) - Mathf.Abs(y));
        float fold = Mathf.Clamp01(-normal.z);
        normal.x += normal.x >= 0f ? -fold : fold;
        normal.y += normal.y >= 0f ? -fold : fold;
        return normal.normalized;
    }

    private void DestroyBakedMesh()
    {
        if (bakedSkinnedMesh == null)
            return;
        DestroyImmediate(bakedSkinnedMesh);
        bakedSkinnedMesh = null;
    }
}
