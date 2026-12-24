using Newtonsoft.Json.Linq;
using System.IO;
using UnityEditor;
using UnityEngine;
using UnityEngine.UIElements;


public class QuillEditorReader : EditorWindow
{

    [MenuItem("Quill/QMDReader")]
    public static void OpenReader()
    {
        var a = GetWindow<QuillEditorReader>();
        a.titleContent = new("quill qmd reader");
    }

    Label l;

    public void CreateGUI()
    {
        Button open_doc = new Button();
        open_doc.name = "openDocument";
        open_doc.text = "Open QMD";
        open_doc.clicked += OpenDocumentAndRead;
        rootVisualElement.Add(open_doc);

        l = new Label("...");
        l.selection.isSelectable = true;
        rootVisualElement.Add(l);

    }

    private void OpenDocumentAndRead()
    {
        string path = EditorUtility.OpenFilePanel("qmd", "Assets/Resources", "qmd");
        Debug.Log($"path:{path}");

        var text = File.ReadAllText(path);
        var json = JObject.Parse(text);
        var frags = json["fragments"].ToObject<JObject>();

        l.text = $"-- path : {path}\n\n";
        int i = 0;
        foreach (var e in frags.Values())
        {
            //Debug.Log(e.ToString());
            //Debug.Log(e.SelectToken("type"));
            if (e.SelectToken("type").ToString() == "entry")
            {
                l.text += $"entry({i}): {e.SelectToken("data.global.name").ToString()}\n";
                i++;
            }
            if (e.SelectToken("type").ToString() == "event")
            {
                l.text += $"events({i}): {e.SelectToken("data.global.name").ToString()}({e.SelectToken("data.global.argument").ToString()})\n";
                i++;
            }
        }

    }
}
