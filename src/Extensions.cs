using HarmonyLib;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Reflection.Emit;
using System.Text;
using System.Threading.Tasks;
using UnityEngine;

namespace HotKeys
{
    internal static class Extensions
    {
        public static bool ClickIfEnabled(this UnityEngine.UI.Button button)
        {
            if (button.isActiveAndEnabled)
            {
                button.onClick.Invoke();
                return true;
            }
            return false;
        }

        /// <summary>
        /// Replace the cancel action which is RMB down to include the cancel hotkey.
        /// </summary>
        /// <param name="codeMatcher">The CodeMatcher instance to modify.</param>
        /// <param name="errorMessage">The error message to display if the pattern is not found.</param>
        /// <returns>The modified CodeMatcher instance.</returns>
        public static CodeMatcher ReplaceRmbDownCancel(this CodeMatcher codeMatcher,
            string errorMessage = "RMB down cancel action: Did not find IL")
        {
            return codeMatcher
             //-- Cancel selected card button

             //Only one RMB down in the code.
             /*
	            // if (Input.GetMouseButtonDown(1) && (!gamePlayer.TutorialSetup.TutorialActive || gamePlayer.TutorialSetup.TutorialStep >= 9) && (bool)gamePlayer.Pointer.SelectedCard)
	            IL_0c31: ldc.i4.1
	            IL_0c32: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButtonDown(int32)
	            IL_0c37: brfalse IL_0e86
              */
             .Start()
             .MatchForward(false,
                new CodeMatch(OpCodes.Ldc_I4_1),
                new CodeMatch(OpCodes.Call, AccessTools.Method(typeof(Input), nameof(Input.GetMouseButtonDown)))
                //Note - not using the brfalse/brtrue criteria since the game only uses RMB Down for canceling card selection.
             )
            .ThrowIfInvalid("Did not find the RMB down check")
            .Advance(1) //Keep the ldc_i4_1 since it has labels on it.
            .RemoveInstructions(1)
            .Insert(
                new CodeInstruction(OpCodes.Pop),
                CodeInstruction.Call(() => CancelHotKeyOrRightMouseButtonDown())
                );
        }

        private static bool CancelHotKeyOrRightMouseButtonDown()
        {
            return (Config.Instance.CancelCardKey.Value.IsPressed() || Input.GetMouseButtonDown(1));
        }


    }
}
