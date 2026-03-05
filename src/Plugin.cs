using BepInEx;
using BepInEx.Logging;
using HarmonyLib;
using System;
using System.Collections.Generic;
using System.Text;

namespace HotKeys
{


    [BepInPlugin(Plugin.GUID, "HotKeys", "1.0.0")]
    internal class Plugin : BaseUnityPlugin
    {
        public const string GUID = "nbk_redspy.HotKeys";

        public static ManualLogSource Log { get; set; }

        public static Config ModConfig;

        public void Awake()
        {
            Log = Logger;
            ModConfig = new Config();
            ModConfig.Init(Config); 


            new Harmony(GUID).PatchAll();
        }


    }
}
