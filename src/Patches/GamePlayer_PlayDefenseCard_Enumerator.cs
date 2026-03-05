using HarmonyLib;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Management.Instrumentation;
using System.Reflection.Emit;
using System.Text;
using System.Threading.Tasks;
using UnityEngine;

namespace HotKeys.Patches
{
    /// <summary>
    /// Handles the events where the user selects an enemy during a defense.
    /// Ex: The card that is a dodge that redirects the damage to another unit.
    /// Also handles the "Cancel card" in this context.
    /// </summary>
    [HarmonyPatch(typeof(GamePlayer), nameof(GamePlayer.PlayDefenseCard),
        new Type[] {
            typeof(InGameCard), typeof(InGameEnemy), typeof(int), typeof(bool), typeof(bool),
            typeof(InRunLoot[])}
        )]
    [HarmonyPatch(MethodType.Enumerator)]
    internal static class GamePlayer_PlayDefenseCard_Enumerator
    {
        private static InGameEnemy HotkeyEnemyCard = null;
        private static bool CardCancelKeyPressed = true;

        public static void Prefix(GamePlayer __instance)
        {

            //Simplify transpiler.  Preempitvely store the card if a hotkey was pressed.
            HotkeyEnemyCard = Config.Instance.GetEnemyWithHotkeys(__instance);

            if (HotkeyEnemyCard != null)
            {
                GamePlayer.instance.Pointer.selectedEnemy = HotkeyEnemyCard;
            }

            CardCancelKeyPressed = Config.Instance.CancelCardKey.Value.IsDown();
        }

        public static IEnumerable<CodeInstruction> Transpiler(IEnumerable<CodeInstruction> instructions)
        {
            //Utils.LogIL(instructions, @"c:\work\s.il");

            List<CodeInstruction> source = new List<CodeInstruction>(instructions);
            var matcher = new CodeMatcher(source);


            List<CodeInstruction> result = matcher

                //--There are multiple LMB down checks, but they are the same.
                // 			if ((Input.GetMouseButtonDown(0) && !QuitOnBack.isOnAndroid) || (QuitOnBack.isOnAndroid && Input.GetMouseButtonUp(0) && MobileInput.Tap) || gamePlayer.draggedOnEnemy)

                /*
                    IL_0645: ldc.i4.0
                    IL_0646: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButtonDown(int32)
                    IL_064b: brfalse.s IL_0654
                */
                .MatchForward(false,
                    new CodeMatch(x => x.opcode == OpCodes.Ldc_I4_0 && x.labels.Count > 0),
                    new CodeMatch(OpCodes.Call, AccessTools.Method(typeof(UnityEngine.Input), nameof(UnityEngine.Input.GetMouseButtonDown), new Type[] { typeof(int) })),
                    new CodeMatch(OpCodes.Brfalse)
                )
                .ThrowIfInvalid("Could not find the LMB check in GamePlayer.PlayDefenseCard")
                .Repeat(x =>
                    x.Advance(1) //Keep the ldc.i4.0 since it has labels.
                    .RemoveInstructions(1)
                    .Insert(
                        new CodeInstruction(OpCodes.Pop),
                        CodeInstruction.Call(() => LmbDownAndEnemyCardSelected()))
                )


                //--Handle the cancel card select.  Which is RMB.  There are two and are identical.
                .Start()
                .ReplaceRmbDownCancel()
                .ReplaceRmbDownCancel()
                .InstructionEnumeration()
                .ToList();

            //Utils.LogIL(result, @"c:\work\after.il");
            return result;
        }

        private static bool LmbDownAndEnemyCardSelected()
        {
            return Input.GetMouseButtonDown(0) || HotkeyEnemyCard != null;
        }
    }
}
