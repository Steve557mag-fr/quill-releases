using Newtonsoft.Json.Linq;
using Quill;
using UnityEngine;

public class QuillFClass
{
    public virtual void OnEnter(QuillFragment fragmentData) { }

    public virtual string OnExit(QuillFragment fragmentData, JObject extraData = null)
    {
        return fragmentData.links.Length > 0 ? fragmentData.links[0] : "";
    }
}
