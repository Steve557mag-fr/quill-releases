using Quill;
using UnityEngine;

public class QuillEventClass : QuillFClass
{
    public override void OnEnter(QuillFragment fragmentData)
    {
        string event_name = fragmentData.data.SelectToken("global.name").ToObject<string>();
        string argument = fragmentData.data.SelectToken("global.argument").ToObject<string>();

        QuillRuntime.singleton.CallEvent(event_name, argument);
        QuillRuntime.singleton.NextFragment();
    }
}
