using HarmonyLib;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using UnityEngine;

namespace HotKeys.Patches
{
    /// <summary>
    /// Adds the draw card hotkey.
    /// </summary>
    [HarmonyPatch(typeof(FocusButton), nameof(FocusButton.Update))]
    internal static class FocusButton_Update
    {
        public static void Postfix(FocusButton __instance)
        {
            if (Config.Instance.DrawCardKey.Value.IsDown())
            {
                __instance.button.ClickIfEnabled();
            }
        }

    }
}
