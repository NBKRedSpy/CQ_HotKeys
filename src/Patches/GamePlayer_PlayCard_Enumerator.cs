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
    /// Adds:
    ///     Hotkey for enemy selection.
    ///     Hotkey to cancel a selected card.
    ///     Speed up user's card selection animation speed.
    /// </summary>
    [HarmonyLib.HarmonyPatch(typeof(GamePlayer), nameof(GamePlayer.PlayCard), MethodType.Enumerator)]
    internal static class GamePlayer_PlayCard_Enumerator   
    {

        private static InGameEnemy HotkeyEnemyCard = null;

        private static void Prefix(GamePlayer __instance)
        {
            //Simplify transpiler.  Preempitvely store the card if a hotkey was pressed.
            HotkeyEnemyCard = Config.Instance.GetEnemyWithHotkeys(__instance);

             if (HotkeyEnemyCard != null)
             {
                 GamePlayer.instance.Pointer.selectedEnemy = HotkeyEnemyCard;
            }

        }

        public static IEnumerable<CodeInstruction> Transpiler(IEnumerable<CodeInstruction> instructions)
        {
            //Utils.LogIL(instructions, @"c:\work\s.il");

            List<CodeInstruction> source = new List<CodeInstruction>(instructions);
            var matcher = new CodeMatcher(source);

            List<CodeInstruction> result = matcher
                //--Speed up the player's card selection.
                //This is the very first CardTravellingTime use in the function
                //  IL_01f3: ldloc.1
                //	IL_01f4: ldfld float32 GamePlayer::CardTravellingTime
                .MatchForward(false,
                    new CodeMatch(OpCodes.Ldloc_1),
                    new CodeMatch(OpCodes.Ldfld, AccessTools.Field(typeof(GamePlayer), nameof(GamePlayer.CardTravellingTime)))
                )
                .ThrowIfInvalid("Could not find the CardTravellingTime load in GamePlayer.PlayCard")
                .RemoveInstructions(2)
                .Insert(new CodeInstruction(OpCodes.Ldc_R4, 0f))


                .Start()

                //--Hotkey to cancel a selected card.  
                .ReplaceRmbDownCancel()

                //Debug - tracking down cancel issue.
                //.ReplaceRmbDownCancel()
                //.ReplaceRmbDownCancel()


                //--Add the enemy hotkey selection functionality.
                //There is only one call to AlignDragText.
                /*
	                IL_50fe: call instance void GamePlayer::AlignDragText(int32)
	                // 					goto IL_521b;
	                IL_5103: br IL_521b

	                // 			if ((Input.GetMouseButtonDown(0) && !QuitOnBack.isOnAndroid) || (QuitOnBack.isOnAndroid && Input.GetMouseButtonUp(0) && MobileInput.Tap) || gamePlayer.draggedOnEnemy)
	                IL_5108: ldc.i4.0
	                IL_5109: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButtonDown(int32)
	                IL_510e: brfalse.s IL_5117
                
                 */
                //Move back to simplify the earlier replacements.
                .Start()
                .MatchForward(false,
                    new CodeMatch(OpCodes.Call, AccessTools.Method(typeof(GamePlayer), nameof(GamePlayer.AlignDragText), new Type[] { typeof(int) })),
                    new CodeMatch(OpCodes.Br),
                    //not all versions have labels.
                    new CodeMatch(x => x.opcode == OpCodes.Ldc_I4_0 && x.labels.Count > 0),
                    new CodeMatch(OpCodes.Call, AccessTools.Method(typeof(Input), nameof(Input.GetMouseButtonDown), new Type[] { typeof(int) })),
                    new CodeMatch(OpCodes.Brfalse)
                )
                .ThrowIfInvalid("Could not find the mouse button check after AlignDragText in GamePlayer.PlayCard")
                //There are 4 total of this exact code.
                //  case TargetTypes.OneEnemy:
                //  case TargetTypes.AreaOfEffect:
                //  case TargetTypes.Attacker:
                //  The last is outside of the case block.
                //
                // Repeat() has no limit, but it's not an issue.
                .Repeat(x =>
                { 
                    x.Advance(3) //Keep the Ldc_I4_0 since it has labels.
                    .RemoveInstruction()
                    .Insert(
                        new CodeInstruction(OpCodes.Pop),
                        CodeInstruction.Call(() => LmbDownOrHotkeyCard())
                    );
                })
                .InstructionEnumeration()
                .ToList();

            //Utils.LogIL(result, @"c:\work\after.il");
            return result;
        }


        private static bool CancelCardSelectionOrRmbDown()
        {
            return Input.GetMouseButtonDown(1) || Config.Instance.CancelCardKey.Value.IsDown();
        }

        private static bool LmbDownOrHotkeyCard()
        {
            return HotkeyEnemyCard != null || Input.GetMouseButton(0);
        }
    }
}
