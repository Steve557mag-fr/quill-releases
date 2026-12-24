using UnityEditor;
using UnityEngine;
using UnityEditor.AssetImporters;
using System.IO;
using System;
using Quill.Configs;
using Newtonsoft.Json.Linq;
using Quill;

[ScriptedImporter(1, "qmd")]
public class QuillImporterQMD : ScriptedImporter
{
    public override void OnImportAsset(AssetImportContext ctx)
    {
        var raw = File.ReadAllText(ctx.assetPath);
        TextAsset text = new TextAsset(raw);

        var t = Resources.Load<Texture2D>("Icons/file_text");
        ctx.AddObjectToAsset("raw", text, t);
        ctx.SetMainObject(text);

    }
    
}

public class QuillImporterButtons
{
    [MenuItem("Quill/GenerateQConfig")]
    public static void GenerateQConfig()
    {
        string path = EditorUtility.OpenFilePanel("open QMD file", "/Resources", "qmd");
        Debug.Log(path);

        JObject jContent = JObject.Parse(File.ReadAllText(path));
        GenerateQConfig(jContent);
    }

    [MenuItem("Quill/GenerateGConfig")]
    public static void GenerateGConfig()
    {
        QuillGConfig gconf = ScriptableObject.CreateInstance<QuillGConfig>();

        EditorUtility.SetDirty(gconf);
        AssetDatabase.CreateAsset(gconf, "Assets/Quill/Resources/Imported/gconf.asset");
    }

    public static void GenerateQConfig(JObject contentJO)
    {
        QuillQConfig qconf = new();
        qconf.name = "QConfig";
        qconf.supportedLangs = contentJO.SelectToken("options.langs").ToObject<string[]>();
        qconf.events = new();
        qconf.entries = new();
        qconf.trees = new();


        QuillTree ctree = new QuillTree();
        string treeID = GUID.Generate().ToString();

        foreach (var prop in ((JObject)contentJO.SelectToken("fragments")).Properties())
        {
            Debug.Log($"import> {prop.ToString()}");
            string qtype = prop.Value.SelectToken("type").ToObject<string>();

            QuillFragment newFrag = new()
            {
                type = qtype,
                data = prop.Value.SelectToken("data").ToObject<JObject>(),
                links = prop.Value.SelectToken("links").ToObject<string[]>()
            };

            if(newFrag.type == "event")
            {
                qconf.events.Add(
                    newFrag.data.SelectToken("global.name").ToObject<string>(), null
                );
            }

            if(newFrag.type == "entry")
            {
                string entry_name = newFrag.data.SelectToken("global.name").ToObject<string>();
                string entry_path = $"{treeID}@{prop.Name}";
                qconf.entries.Add(entry_name, entry_path);
            }


            ctree.fragments.Add(prop.Name, newFrag);

            ////if(ctree.fragments.Count > 64)
            ////{
            //    var ctree = new QuillTree();
            //    string treeID = GUID.Generate().ToString();
            ////}

        }
        qconf.trees[treeID] = ctree; 


        EditorUtility.SetDirty(qconf);
        AssetDatabase.CreateAsset(qconf, "Assets/Quill/Resources/Imported/qconf.asset");
    }

}
