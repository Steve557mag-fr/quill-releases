using System.Collections.Generic;
using UnityEngine;

namespace Quill
{
    public class QuillTree : ScriptableObject
    {
        public Dictionary<string, QuillFragment> fragments = new();
        public Dictionary<string, string> connections = new();

    }
}
