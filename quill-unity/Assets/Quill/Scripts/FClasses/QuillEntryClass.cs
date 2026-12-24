using Quill;
using UnityEngine;

public class QuillEntryClass : QuillFClass
{

    public override void OnEnter(QuillFragment fragmentData)
    {
        QuillRuntime.singleton.NextFragment();
    }

}
