using System.Collections.Generic;
using UnityEngine;

namespace Quill.Configs
{
    public delegate void QuillEventSignal(string argument = "");

    public class QuillQConfig : ScriptableObject
    {
        public Dictionary<string, QuillTree> trees;
        public string[] supportedLangs;

        public Dictionary<string, string> entries; // format : ["entry_name","fId@tId"]
        public Dictionary<string, QuillEventSignal> events;
        

        // utils
        public static void NextFragment()
        {
            QuillRuntime.singleton.NextFragment();
        }
        public static void StartEntry(string nameEntry)
        {
            QuillRuntime.singleton.StartAtEntry(nameEntry);
        }

    }

}
