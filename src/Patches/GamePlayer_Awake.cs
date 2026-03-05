using HarmonyLib;
using System;
using System.Collections.Generic;
using System.Text;

namespace HotKeys.Patches
{

    /// <summary>
    /// Changes the all card's speed.  Game defaults to .3
    /// </summary>
    [HarmonyPatch(typeof(GamePlayer), nameof(GamePlayer.Awake))]
    internal static class GamePlayer_Awake
    {
        private static void Postfix(GamePlayer __instance)
        {

            __instance.CardTravellingTime = Config.Instance.CardMoveSpeed.Value;
        }
    }
}
