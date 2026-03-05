using HarmonyLib;
using System;
using System.Collections.Generic;
using System.Text;

namespace HotKeys.Patches
{

    /// <summary>
    /// Adds the hotkey numbers to the card titles in the player's hand.
    /// </summary>
    [HarmonyPatch(typeof(CardGraphics), nameof(CardGraphics.Update))]
    internal static class CardGraphics_Update
    {
        private static void Postfix(CardGraphics __instance)
        {
            if (!__instance.RepresentedCard || !__instance.RepresentedCard.Model)
            {
                return;
            }

            int index = GamePlayer.Instance.PlayerHand.FindIndex(x => x.Graphics == __instance);

            if (index >= 0)
            {
                __instance.CardTitle.text = $"{index + 1}. {__instance.RepresentedCard.Model.InGameName}";
                return;
            }

        }


    }
}
