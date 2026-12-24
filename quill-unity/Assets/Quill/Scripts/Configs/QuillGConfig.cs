using Quill.Configs;
using UnityEngine;

public class QuillGConfig : ScriptableObject
{
    public bool autoloadQuill = true;

    public bool enableDebugQuillRuntime = true;

    public bool enableDebugQuillImporter = true;

    public bool enableDebugQuillFClasses = true;

    public string fragmentPathSymbol = "@";
    public string variableTemplate = "QVar_#1";

}
