using Newtonsoft.Json.Linq;
using Quill;
using Quill.Configs;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.InteropServices.WindowsRuntime;
using UnityEngine;
using UnityEngine.UIElements;

namespace Quill
{
    public class QuillRuntime : MonoBehaviour
    {
        public static QuillRuntime singleton;

        public QuillGConfig gconf;
        public string qconfPath = "Imported/qconf";

        public delegate void QuillSignal();
        public delegate void QuillSignalArg(string fid);
        public QuillSignal onQuillLoaded;
        public QuillSignal onInterpretorEnded;
        public QuillSignalArg onInterpretorEntered;


        [SerializeField] QuillFClass[] generateFClasses;
        public Dictionary<string, QuillFClass> fClasses = new();
        Dictionary<string, QuillEventSignal> events = new();

        QuillQConfig qconf = null;
        string currentTree;
        string currentFragment;
        string currentLang = "enGB";



        string CurrentLang
        {
            get { return currentLang; }
            set { currentLang = qconf.supportedLangs.Contains(value) ? value : currentLang; }
        }


        /// <summary>
        /// Load the quill configs & stuffs.
        /// </summary>
        public void LoadQuill()
        {

            qconf = Resources.Load<QuillQConfig>(qconfPath);

            if (!gconf | !qconf)
            {
                Debug.LogError($"[QUILL/RUNTIME] <LoadQuill>: gconf or qconf missing! abort quill");
                return;
            }

            if(qconf.events != null) events = new Dictionary<string, QuillEventSignal>(qconf.events);
            Debug.Log($"[QUILL/RUNTIME] <LoadQuill>: loaded!");
            onQuillLoaded?.Invoke();
        }

        /// <summary>
        /// Start the interpretor at a specified entry with his name.
        /// </summary>
        /// <param name="entryName">the name of the entry. </param>
        /// <returns>if the call was successful.</returns>
        public bool StartAtEntry(string entryName)
        {
            if (!qconf.entries.ContainsKey(entryName))
            {
                Debug.LogWarning($"[QUILL/RUNTIME] <StartAtEntry>: entry not found! (entryName:{entryName})");
                return false;
            }

            string fragmentPath = qconf.entries[entryName];
            string[] fragPathParts = fragmentPath.Split("@");

            if(fragPathParts.Length < 2 )
            {
                Debug.LogWarning($"[QUILL/RUNTIME] <StartAtEntry>: path is misformed! (fragPath:{fragmentPath})");
                return false;
            }

            currentTree = fragPathParts[0];
            if (!qconf.trees.ContainsKey(currentTree))
            {
                Debug.LogWarning($"[QUILL/RUNTIME] <StartAtEntry>: treeId is invalid! (fragPath:{fragmentPath})");
                return false;
            }

            if (!qconf.trees[currentTree].fragments.ContainsKey(fragPathParts[1]))
            {
                Debug.LogWarning($"[QUILL/RUNTIME] <StartAtEntry>: fragmentId is invalid! (fragPath:{fragmentPath})");
                return false;
            }

            currentFragment = fragPathParts[1];
            NextFragment();
            return true;
        } 

        /// <summary>
        /// Proceed to the next fragment. This is the main procedure for the QuillRuntime.
        /// </summary>
        public void NextFragment(JObject extraData = null)
        {
            if (string.IsNullOrEmpty(currentFragment)) return;

            QuillFragment frag_data = qconf.trees[currentTree].fragments[currentFragment];
            string predicted = fClasses[frag_data.type].OnExit(frag_data, extraData);

            if (string.IsNullOrEmpty(predicted))
            {
                onInterpretorEnded?.Invoke();
                return;
            }

            if (!qconf.trees[currentTree].fragments.ContainsKey(predicted))
            {
                if (qconf.trees[currentTree].connections.ContainsKey(predicted)) {
                    string fragmentPath = qconf.trees[currentTree].connections[predicted];
                    string[] fragPathParts = fragmentPath.Split("@");

                    if (!qconf.trees.ContainsKey(fragPathParts[0]))
                    {
                        Debug.LogWarning($"[QUILL/RUNTIME] <NextFragment>: " +
                            $"the connected treeId is invalid! (treeId:{fragPathParts[0]})");
                        return;
                    }
                    currentTree = fragPathParts[0];

                    if (!qconf.trees[currentTree].fragments.ContainsKey(fragPathParts[1]))
                    {
                        Debug.LogWarning($"[QUILL/RUNTIME] <NextFragment>: " +
                            $"the connected fragmentId is invalid ! (fragmentId:{fragPathParts[1]})");
                        return;
                    }
                    currentFragment = fragPathParts[1];

                    onInterpretorEntered?.Invoke(currentFragment);
                    return;
                }

                Debug.LogWarning($"[QUILL/RUNTIME] <NextFragment>: " +
                    $"fragment not found in this tree (and his connections)! (fragId:{predicted})");
                onInterpretorEnded?.Invoke();
                return;
            }
            
            currentFragment = predicted;
            onInterpretorEntered?.Invoke(predicted);
        }


        public void ConnectEvent(string eventName, QuillEventSignal signal)
        {
            if (!events.ContainsKey(eventName))
            {
                Debug.LogWarning($"[QUILL/RUNTIME] <ConnectEvent>: event not found! (eventName:{eventName})");
                return;
            }

            events[eventName] += signal;
        }

        public void CallEvent(string eventName, string argument = "")
        {
            if (!events.ContainsKey(eventName))
            {
                Debug.LogWarning($"[QUILL/RUNTIME] <CallEvent>: event not found! (eventName:{eventName})");
                return;
            }

            events[eventName]?.Invoke(argument);
        }


        private void Awake()
        {
            if (singleton) { Destroy(this); return; }
            singleton = this;

            if (gconf && gconf.autoloadQuill) { LoadQuill(); }
        }
        
    }

}

public class QuillUtils
{
    public static void ResolvePath(QuillQConfig qconf, string path, out QuillTree tree, out QuillFragment fragment)
    {
        string symbol = "@"; // TODO : adapt with the template
        string[] args = path.Split(symbol);

        switch (args.Length)
        {
            case 1:
                if (qconf.trees.ContainsKey(args[0])) tree = qconf.trees[args[0]];
                else tree = null;

                fragment = null;
                break;

            case 2:
                if (qconf.trees.ContainsKey(args[0])) tree = qconf.trees[args[0]];
                else tree = null;

                if (tree != null) fragment = tree.fragments[args[1]];
                else fragment = null;
                break;

            default:
                tree = null;
                fragment = null;
                break;
        }
    }

}
