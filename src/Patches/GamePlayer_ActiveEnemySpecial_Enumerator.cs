using HarmonyLib;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Reflection.Emit;
using System.Text;
using System.Threading.Tasks;
using UnityEngine;

namespace HotKeys.Patches
{
    /// <summary>
    /// Handles selecting defense card when the enemy is attacking with a special.
    /// </summary>
    [HarmonyPatch(typeof(GamePlayer), nameof(GamePlayer.ActivateEnemySpecial), MethodType.Enumerator)]
    internal static class GamePlayer_ActiveEnemySpecial_Enumerator
    {
        private static InGameCard HotkeyDefenseCard = null;

        public static void Prefix()
        {
            //Simplify transpiler.  Preempitvely store the card if a hotkey was pressed.
            HotkeyDefenseCard = Config.Instance.GetPlayerCardWithHotkeys(GamePlayer.instance);

            if (HotkeyDefenseCard != null)
            {
                GamePlayer.instance.Pointer.selectedCard = HotkeyDefenseCard;
            }
        }

        public static IEnumerable<CodeInstruction> Transpiler(IEnumerable<CodeInstruction> instructions)
        {
            //Utils.LogIL(instructions, @"c:\work\s.il");

            List<CodeInstruction> source = new List<CodeInstruction>(instructions);
            var matcher = new CodeMatcher(source);


            List<CodeInstruction> result = matcher

                //Debug - tracking down cancel issue.
                //.ReplaceRmbDownCancel()

                //There is only one LMB down check.
                /*
                    IL_339f: ldc.i4.0
	                IL_33a0: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButtonDown(int32)
	                IL_33a5: brfalse.s IL_3420

                 */
                .MatchForward(false,
                    new CodeMatch(x => x.opcode == OpCodes.Ldc_I4_0 && x.labels.Count > 0),
                    new CodeMatch(OpCodes.Call, AccessTools.Method(typeof(UnityEngine.Input), nameof(UnityEngine.Input.GetMouseButtonDown), new Type[] { typeof(int) })),
                    new CodeMatch(OpCodes.Brfalse)
                )
                .ThrowIfInvalid("Could not find the LMB check in GamePlayer.ActivateEnemySpecial")
                .Advance(1) //Keep the ldc.i4.0 since it has labels.
                .RemoveInstructions(1)
                .Insert(
                    new CodeInstruction(OpCodes.Pop),
                    CodeInstruction.Call(() => LmbDownAndDefenseCardSelected()))

                //the other move logic.
                // There is only one LMB up check, so we can just search for that.
                /*
                // 		if (Input.GetMouseButtonUp(0) && (bool)gamePlayer.movedCard)
                IL_35d2: ldc.i4.0
                IL_35d3: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButtonUp(int32)
                IL_35d8: brfalse IL_3d1e
                */

                .MatchForward(false,
                    new CodeMatch(x => x.opcode == OpCodes.Ldc_I4_0 && x.labels.Count > 0),
                    new CodeMatch(OpCodes.Call, AccessTools.Method(typeof(UnityEngine.Input), nameof(UnityEngine.Input.GetMouseButtonUp), new Type[] { typeof(int) })),
                    new CodeMatch(OpCodes.Brfalse)
                )
                .ThrowIfInvalid("Could not find the LMB up check in GamePlayer.ActivateEnemySpecial")
                .Advance(1) //Keep the ldc.i4.0 since it has labels.
                .RemoveInstructions(1)
                .Insert(
                    new CodeInstruction(OpCodes.Pop),
                    CodeInstruction.Call(() => LmbUpAndDefenseCardSelected()))

                .InstructionEnumeration()
                .ToList();
                
            //Utils.LogIL(result, @"c:\work\after.il");
            return result;
        }

        private static bool LmbDownAndDefenseCardSelected()
        {
            return Input.GetMouseButtonDown(0) || HotkeyDefenseCard != null;
        }

        private static bool LmbUpAndDefenseCardSelected()
        {
            return Input.GetMouseButtonUp(0) || HotkeyDefenseCard != null;
        }


    }
}
