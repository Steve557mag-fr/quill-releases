using Quill;
using TMPro;
using UnityEngine;

public class ExampleUI : MonoBehaviour
{
    public TextMeshProUGUI textDialogContent;
    public TextMeshProUGUI textDialogCharacterName;

    public GameObject nextAction;
    public GameObject choiceContainer;
    public GameObject choiceListContainer;
    public GameObject choicePrefab;


    public void GenerateChoices(QuillFragment fragment)
    {
        for (int i = 0; i < choiceListContainer.transform.childCount; i++) {
            var child = choiceListContainer.transform.GetChild(i);
            Destroy(child);
        }

        foreach(var prop in fragment.data.SelectToken("global.link_params"))
        {

        }
            
        choiceContainer.SetActive(true);
    }
}
