using Newtonsoft.Json.Linq;
using UnityEngine;

namespace Quill
{
    public class QuillFragment
    {
        public string type;
        public JObject data;
        public string[] links = { };
    }
}