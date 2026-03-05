using HarmonyLib;
using System;
using System.Collections.Generic;
using System.Reflection.Emit;
using System.Text;
using UnityEngine;
using BepInEx.Harmony;
using System.Linq;
using System.Reflection;
using UnityEngine.SearchService;

namespace HotKeys.Patches
{
    [HarmonyLib.HarmonyPatch(typeof(GamePlayer), nameof(GamePlayer.PickCard), MethodType.Enumerator)]
    [HarmonyPatch(typeof(GamePlayer), nameof(GamePlayer.PickCard))]
    internal static class GamePlayer_PickCard_Enumerator
    {

        /// <summary>
        /// Indicates if the user used a hotkey to select a card.
        /// </summary>
        private static bool HotkeyWasUsed = false;
        private static InGameCard HotkeyCard = null;

        /// Sets the hotkey card for use in the transpiler.
        /// </summary>
        /// <param name="__instance"></param>
        public static void Prefix()
        {
            //NOTE - Since this is an enumerator, the __instance is not actually a GamePlayer.
            //  Luckily there is an instance on the GamePlayer itself already.

            //Using the prefix to simplify the transpiler.
            InGameCard hotkeyCard = Config.Instance.GetPlayerCardWithHotkeys(GamePlayer.instance);
            
            HotkeyWasUsed = hotkeyCard != null;

            if (HotkeyWasUsed)
            {
                //Set the pointer's card since that is what all of the game's code uses.
                GamePlayer.instance.Pointer.selectedCard = hotkeyCard;
                HotkeyCard = hotkeyCard;
            }
        }

        public static IEnumerable<CodeInstruction> Transpiler(IEnumerable<CodeInstruction> instructions)
        {
            //Currently GamePlayer.PickCard's enumerator is located at GamePlayer+<PickCard>d__169.MoveNext

            //Utils.LogIL(instructions, @"c:\work\s.il");

            List<CodeInstruction> source = new List<CodeInstruction>(instructions);

            //Goal:  Replace the LMB check with an additional hotkey check.
            //  gamePlayer.Pointer.SelectedCard.Graphics.PrepareToDiscard();
            //  gamePlayer.SoundObjects.DrawCard.PlaySound();
            //  if (Input.GetMouseButtonDown(0) && (bool)gamePlayer.Pointer.SelectedCard)

            var matcher = new CodeMatcher(source);
                

            //IL_0e77: ldfld class GameSounds GamePlayer::SoundObjects
            //IL_0e7c: ldfld class RandomSoundPlay GameSounds::DrawCard
            //IL_0e81: callvirt instance void RandomSoundPlay::PlaySound()

            //// if (Input.GetMouseButtonDown(0) && (bool)gamePlayer.Pointer.SelectedCard)
            //IL_0e86: ldc.i4.0
            //IL_0e87: call bool[UnityEngine.InputLegacyModule] UnityEngine.Input::GetMouseButtonDown(int32)


            List<CodeInstruction> result = matcher

                //Debug - tracking down cancel issue.
                ///*	
                //    // if (Input.GetMouseButtonDown(1) && (!gamePlayer.TutorialSetup.TutorialActive || gamePlayer.TutorialSetup.TutorialStep >= 9) && (bool)gamePlayer.Pointer.SelectedCard)
                //    IL_0c31: ldc.i4.1
                //    IL_0c32: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButtonDown(int32)
                //    IL_0c37: brfalse IL_0e86

                // */
                //.ReplaceRmbDownCancel()
                .MatchForward(true,
                    new CodeMatch(OpCodes.Ldfld, AccessTools.Field(typeof(GamePlayer), nameof(GamePlayer.SoundObjects))),
                    new CodeMatch(OpCodes.Ldfld, AccessTools.Field(typeof(GameSounds), nameof(GameSounds.DrawCard))),
                    new CodeMatch(OpCodes.Callvirt, AccessTools.Method(typeof(RandomSoundPlay), nameof(RandomSoundPlay.PlaySound))),
                    new CodeMatch(OpCodes.Ldc_I4_0),
                    new CodeMatch(OpCodes.Call, AccessTools.Method(typeof(Input), nameof(Input.GetMouseButtonDown)))
                )
                .ThrowIfInvalid("Did not find the first GetMousebuttonDown")
                .RemoveInstruction()
                .Insert(
                    //Don't remove the ldc_I4_0 as it has multiple lables on it.
                    new CodeInstruction(OpCodes.Pop),
                    CodeInstruction.Call<bool>(x => HotkeyOrLeftMouseButtonDown())
                    )
                .ThrowIfNotMatchForward("Didn't find break after hotkey check",
                    new CodeMatch(OpCodes.Brfalse)
                )
                .Advance(1)
                .Insert(CodeInstruction.Call(() => ShowDamageInfoGraphics()))
                /*
                    //The next GetMouseButtonUp if statement.
                    // if (Input.GetMouseButtonUp(0) && (bool)gamePlayer.movedCard)
                    IL_115f: ldc.i4.0
                    IL_1160: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButtonUp(int32)
                    IL_1165: brfalse IL_175f

                    IL_116a: ldloc.1
                    IL_116b: ldfld class InGameCard GamePlayer::movedCard
                    IL_1170: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
                    IL_1175: brfalse IL_175f
                 */
                .MatchForward(false,
                    new CodeMatch(x => x.opcode == OpCodes.Ldc_I4_0 && x.labels.Count > 0),  //has labels.
                    new CodeMatch(OpCodes.Call, AccessTools.Method(typeof(Input), nameof(Input.GetMouseButtonUp))),
                    new CodeMatch(x =>
                    {
                        return x.opcode == OpCodes.Brfalse && ((Label)x.operand != default);
                    }),
                    new CodeMatch(OpCodes.Ldloc_1),
                    new CodeMatch(OpCodes.Ldfld, AccessTools.Field(typeof(GamePlayer), nameof(GamePlayer.movedCard))),
                    new CodeMatch(OpCodes.Call, AccessTools.Method(typeof(UnityEngine.Object), "op_Implicit")),
                    new CodeMatch(OpCodes.Brfalse)
                 )
                .ThrowIfInvalid("Did not find the following GetMouseButtonUp")
                .Advance(1) //The Ldc_I4_0 has labels.  Do not remove.
                .RemoveInstructions(5)
                .Insert(
                    new CodeInstruction(OpCodes.Pop),  //Remove the load with the labels on it.
                    CodeInstruction.Call(() => HotkeyOrLmbUpMovedCard()))

                //The only alternateMovedCard with a LMB check.

                /*
                 // if ((bool)gamePlayer.alternateMovedCard && Input.GetMouseButton(0))
	            IL_16dd: ldloc.1
	            IL_16de: ldfld class InGameCard GamePlayer::alternateMovedCard
	            IL_16e3: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	            IL_16e8: brfalse.s IL_1746

           	    IL_16ea: ldc.i4.0
	            IL_16eb: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButton(int32)
	            IL_16f0: brfalse.s IL_1746

                */
                .MatchForward(true,
                    new CodeMatch(OpCodes.Ldloc_1),
                    new CodeMatch(OpCodes.Ldfld, AccessTools.Field(typeof(GamePlayer), nameof(GamePlayer.alternateMovedCard))),
                    new CodeMatch(OpCodes.Call, AccessTools.Method(typeof(UnityEngine.Object), "op_Implicit")),
                    new CodeMatch(OpCodes.Brfalse),
                    new CodeMatch(OpCodes.Ldc_I4_0),
                    new CodeMatch(OpCodes.Call, AccessTools.Method(typeof(Input), nameof(Input.GetMouseButton))),
                    new CodeMatch(OpCodes.Brfalse)
                 )
                .ThrowIfInvalid("Did not find alternateMovedCard with a LMB ")
                 .Advance(-2)
                 .RemoveInstructions(2)
                 .Insert(CodeInstruction.Call(() => HotkeyOrLmbGetMouseButton())
                 )
                .InstructionEnumeration()
                .ToList();

            //Utils.LogIL(result, @"c:\work\after.il");
            return result;
        }


        /// <summary>
        /// Forces the damage info above cards to be shown.
        /// </summary>
        private static void ShowDamageInfoGraphics()
        {
            if(HotkeyCard == null) return;

            GamePlayer.Instance.RequestProperties(HotkeyCard.Graphics.RepresentedCard)
                .PrintReport(HotkeyCard.Graphics.RecapText);
        }


        /// <summary>
        /// The replacemnt for the game's LMB check.
        /// </summary>
        /// <returns></returns>
        private static bool HotkeyOrLeftMouseButtonDown()
        {
            return (HotkeyWasUsed || Input.GetMouseButtonDown(0)) && GamePlayer.instance.Pointer.SelectedCard != null;
        }

        private static bool HotkeyOrLmbUpMovedCard()
        {
            return (HotkeyWasUsed || Input.GetMouseButtonUp(0)) && GamePlayer.instance.movedCard != null;
        }

        private static bool HotkeyOrLmbGetMouseButton()
        {
            return (HotkeyWasUsed || Input.GetMouseButton(0));
        }

        /// <summary>
        /// The replacemnt for the game's LMB check.
        /// </summary>
        /// <returns></returns>
        private static bool HotkeyOrLeftMouseButtonUp()
        {
            return HotkeyWasUsed || Input.GetMouseButtonUp(0);
        }
    }
}
