using BepInEx.Logging;
using HarmonyLib;
using System;
using System.Collections.Generic;
using System.IO;
using System.Reflection.Emit;
using UnityEngine;

namespace HotKeys
{
    public static class ILUtils
    {

        /// <summary>
        /// Returns a code matcher for the Opcode that
        /// has a local variable at the index of index, and the type of type.
        /// </summary>
        /// <param name="matcher"></param>
        /// <param name="opcode"></param>
        /// <param name="index"></param>
        /// <param name="type"></param>
        /// <returns></returns>
        public static CodeMatch MatchVariable(OpCode opcode,
            int index, Type type)
        {
            return new CodeMatch((x) => 
            {
                LocalBuilder localBuilder = x.operand as LocalBuilder;
                if (localBuilder == null) throw new ArgumentException("operand is not a local builder");

                return x.opcode == opcode &&
                    localBuilder.LocalType == type &&
                    localBuilder.LocalIndex == index;
            });
        }


        public static void LogIL(IEnumerable<CodeInstruction> instructions, string fileName)
        {
            Plugin.Log.LogError($"!!!! --------------------------------------------  Logging IL to '{fileName}'");

            int line = 1;

            using (StreamWriter x = new StreamWriter(fileName, false))
            {
                foreach (CodeInstruction instruction in instructions)
                {
                    string operandType = instruction.operand?.GetType().Name ?? "";
                    x.WriteLine($"{instruction.ToString()} {operandType}");
                    line++;
                }

                x.Close();
            }
        }

        public static void LogIL(IEnumerable<CodeInstruction> instructions)
        {
            Plugin.Log.LogWarning("------------ Start IL");

            foreach (CodeInstruction instruction in instructions)
            {
                string operandType = instruction.operand?.GetType().Name ?? "";
                Plugin.Log.LogInfo($"{instruction.ToString()} {operandType}");
            }

            Plugin.Log.LogWarning("------------ End IL");
        }

    }

}
