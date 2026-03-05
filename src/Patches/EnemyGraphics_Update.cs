using HarmonyLib;
using System;
using System.Collections.Generic;
using System.Text;

namespace HotKeys.Patches
{

    /// <summary>
    /// Adds the hotkey numbers to the card titles in the player's hand.
    /// </summary>
    [HarmonyPatch(typeof(EnemyGraphics), nameof(EnemyGraphics.Update))]
    internal static class EnemyGraphics_Update
    {
        private static void Postfix(EnemyGraphics __instance)
        {

            if (__instance.CardTitle == null) return;

            //Note - The game does indeed overwrite the text every update.

            //Create the hotkey numbers for the enemies.
            int index = GamePlayer.Instance.CurrentRoom?.CurrentEnemies
                .FindIndex(x => x.Graphics == __instance) ?? -1;

            if (index >= 0)
            {
                __instance.CardTitle.text = $"{index + 1}. {__instance.RepresentedEnemy.Model.InGameName}";
            }
        }


    }
}
