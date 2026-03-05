using HarmonyLib;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Reflection;
using System.Reflection.Emit;
using System.Text;
using System.Threading.Tasks;
using UnityEngine;

namespace HotKeys.Patches
{
    /// <summary>
    /// Handles allowing the player to select a defense card with a hotkey during the enemy turn.
    /// </summary>
    [HarmonyPatch(typeof(GamePlayer), nameof(GamePlayer.EnemyTurn), MethodType.Enumerator)]
    internal static class GamePlayer_EnemyTurn
    {
        private static InGameCard HotkeyDefenseCard = null;

        //Simplify transpile by getting the card from a hotkey.
        public static void Prefix()
        {
            HotkeyDefenseCard = Config.Instance.GetPlayerCardWithHotkeys (GamePlayer.instance);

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

            //GamePlayer_PickCard.SelectCardWithHotkeys

            List<CodeInstruction> result = matcher

                //Search for the LMB down
                /*
                    IL_7257: ldfld class RandomSoundPlay GameSounds::DrawCard
                    IL_725c: callvirt instance void RandomSoundPlay::PlaySound()

                    // 		if (Input.GetMouseButtonDown(0) && (bool)gamePlayer.Pointer.SelectedCard)
                    IL_7261: ldc.i4.0
                    IL_7262: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButtonDown(int32)
                    IL_7267: brfalse.s IL_72e2

                    IL_7269: ldloc.1
                    IL_726a: ldfld class CardPointer GamePlayer::Pointer
                    IL_726f: callvirt instance class InGameCard CardPointer::get_SelectedCard()
                    IL_7274: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
                */
                //Defense card
                .MatchForward(false,
                    //Search for the LMB down
                    new CodeMatch(x => x.opcode == OpCodes.Ldc_I4_0 && x.labels.Count > 0),
                    new CodeMatch(OpCodes.Call, AccessTools.Method(typeof(Input), nameof(Input.GetMouseButtonDown))),
                    new CodeMatch(OpCodes.Brfalse),
                    new CodeMatch(OpCodes.Ldloc_1),
                    new CodeMatch(OpCodes.Ldfld, AccessTools.Field(typeof(GamePlayer), nameof(GamePlayer.Pointer))),
                    new CodeMatch(OpCodes.Callvirt, AccessTools.Method(typeof(CardPointer), "get_SelectedCard")),
                    new CodeMatch(OpCodes.Call, AccessTools.Method(typeof(UnityEngine.Object), "op_Implicit"))
                )
                .ThrowIfNotMatch("Failed to find the LMB down check in EnemyTurn.")
                //Only need to replace the LMB down call.
                .Advance(1) //Keep the ldc.i4.0 since it has labels on it.
                .RemoveInstructions(1)
                .Insert(
                    new CodeInstruction(OpCodes.Pop),
                    CodeInstruction.Call(() => LmbDownAndDefenseCardSelected())
                    )


                /*
                	//if (Input.GetMouseButtonUp(0) && (bool)gamePlayer.movedCard)
	                IL_7494: ldc.i4.0
	                IL_7495: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButtonUp(int32)
                */
                //There is only one LMB up check in the method, so we can just search for that.
                .MatchForward(false,
                    new CodeMatch(OpCodes.Ldc_I4_0),
                    new CodeMatch(OpCodes.Call, AccessTools.Method(typeof(UnityEngine.Input), nameof(UnityEngine.Input.GetMouseButtonUp)))
                )
                .ThrowIfInvalid("Failed to find the LMB up check in EnemyTurn.")
                .Advance(1) //Keep the ldc.i4.0 since it has labels on it.
                .RemoveInstructions(1)
                .Insert(
                    new CodeInstruction(OpCodes.Pop),
                    CodeInstruction.Call(() => LmbUpAndDefenseCardSelected()))

                .Start()
                //Debug - tracking down cancel issue.
                //.ReplaceRmbDownCancel()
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
