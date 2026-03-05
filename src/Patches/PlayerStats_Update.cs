using HarmonyLib;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using UnityEngine;
using UnityEngine.UI;

namespace HotKeys.Patches
{

    /// <summary>
    /// Adds hotkeys to the equipment items.  The three items on the right.
    /// </summary>
    [HarmonyPatch(typeof(PlayerStats), nameof(PlayerStats.Update))]
    internal static class PlayerStats_Update
    {
        public static void Postfix(PlayerStats __instance)
        {
            //Note - the buttons go from right to left.
            if (Config.Instance.EquipmentKey1.Value.IsDown()) __instance.UseItem(2);
            else if (Config.Instance.EquipmentKey2.Value.IsDown()) __instance.UseItem(1);
            else if (Config.Instance.EquipmentKey3.Value.IsDown()) __instance.UseItem(0);
            else if (Config.Instance.PassAllKey.Value.IsDown())
            {
                GamePlayer.instance.Stats.Graphics.PassAllButton.ClickIfEnabled();
            }
            else if (Config.Instance.EndPassKey.Value.IsDown() || Config.Instance.EndPassKey2.Value.IsDown())
            {
                Button button = GamePlayer.instance.Stats.Graphics.EndTurnButton.GetComponent<Button>();
                if(button != null) button.ClickIfEnabled();
            }
        }
    }
}
