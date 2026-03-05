using BepInEx.Configuration;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using UnityEngine;

namespace HotKeys
{
    /// <summary>
    /// The settings for the mod
    /// </summary>
    public class Config
    {
        public static Config Instance { get; private set; }

        public ConfigEntry<KeyboardShortcut> CardKey1 { get; set; }
        public ConfigEntry<KeyboardShortcut> CardKey2 { get; set; }
        public ConfigEntry<KeyboardShortcut> CardKey3 { get; set; }
        public ConfigEntry<KeyboardShortcut> CardKey4 { get; set; }
        public ConfigEntry<KeyboardShortcut> CardKey5 { get; set; }
        public ConfigEntry<KeyboardShortcut> CardKey6 { get; set; }
        public ConfigEntry<KeyboardShortcut> CardKey7 { get; set; }
        public ConfigEntry<KeyboardShortcut> CardKey8 { get; set; }
        public ConfigEntry<KeyboardShortcut> CardKey9 { get; set; }
        public ConfigEntry<KeyboardShortcut> CardKey10 { get; set; }

        public ConfigEntry<KeyboardShortcut> EndPassKey { get; set; }
        public ConfigEntry<KeyboardShortcut> EndPassKey2 { get; set; }

        public ConfigEntry<KeyboardShortcut> PassAllKey { get; set; }

        public ConfigEntry<KeyboardShortcut> DrawCardKey { get; set; }

        public ConfigEntry<KeyboardShortcut> CancelCardKey { get; set; }
        public ConfigEntry<float> CardMoveSpeed { get; set; }

        public ConfigEntry<KeyboardShortcut> EquipmentKey1 { get; set; }
        public ConfigEntry<KeyboardShortcut> EquipmentKey2 { get; set; }
        public ConfigEntry<KeyboardShortcut> EquipmentKey3 { get; set; }

        /// <summary>
        /// Checks the Card Keys to see if one has been pressed.  If so, returns the zero based index.
        /// Ex: if CardKey1 is pressed, returns 0. If CardKey10 is pressed, returns 9.
        /// </summary>
        /// <returns>-1 if not found, or the zero-based index of the pressed card key.</returns>
        public int GetCardKeyIndex()
        { 
            if (CardKey1.Value.IsDown()) return 0;
            if (CardKey2.Value.IsDown()) return 1;
            if (CardKey3.Value.IsDown()) return 2;
            if (CardKey4.Value.IsDown()) return 3;
            if (CardKey5.Value.IsDown()) return 4;
            if (CardKey6.Value.IsDown()) return 5;
            if (CardKey7.Value.IsDown()) return 6;
            if (CardKey8.Value.IsDown()) return 7;
            if (CardKey9.Value.IsDown()) return 8;
            if (CardKey10.Value.IsDown()) return 9;
            return -1;
        }

        public void Init(ConfigFile config)
        {
            CardKey1 = config.Bind("Keys", nameof(Config.CardKey1), new KeyboardShortcut(KeyCode.Alpha1), "The key to select card 1");
            CardKey2 = config.Bind("Keys", nameof(Config.CardKey2), new KeyboardShortcut(KeyCode.Alpha2), "The key to select card 2");
            CardKey3 = config.Bind("Keys", nameof(Config.CardKey3), new KeyboardShortcut(KeyCode.Alpha3), "The key to select card 3");
            CardKey4 = config.Bind("Keys", nameof(Config.CardKey4), new KeyboardShortcut(KeyCode.Alpha4), "The key to select card 4");
            CardKey5 = config.Bind("Keys", nameof(Config.CardKey5), new KeyboardShortcut(KeyCode.Alpha5), "The key to select card 5");
            CardKey6 = config.Bind("Keys", nameof(Config.CardKey6), new KeyboardShortcut(KeyCode.Alpha6), "The key to select card 6");
            CardKey7 = config.Bind("Keys", nameof(Config.CardKey7), new KeyboardShortcut(KeyCode.Alpha7), "The key to select card 7");
            CardKey8 = config.Bind("Keys", nameof(Config.CardKey8), new KeyboardShortcut(KeyCode.Alpha8), "The key to select card 8");
            CardKey9 = config.Bind("Keys", nameof(Config.CardKey9), new KeyboardShortcut(KeyCode.Alpha9), "The key to select card 9");
            CardKey10 = config.Bind("Keys", nameof(Config.CardKey10), new KeyboardShortcut(KeyCode.Alpha0), "The key to select card 10");
            EndPassKey = config.Bind("Keys", nameof(Config.EndPassKey), new KeyboardShortcut(KeyCode.Space), "The key to end the turn or pass a defense");
            EndPassKey2 = config.Bind("Keys", nameof(Config.EndPassKey2), new KeyboardShortcut(KeyCode.Mouse3), "An alternate key to end the turn or pass a defense");
            PassAllKey = config.Bind("Keys", nameof(Config.PassAllKey), new KeyboardShortcut(KeyCode.Space, KeyCode.LeftShift), "The key to pass all remaining defenses and end the turn");
            DrawCardKey = config.Bind("Keys", nameof(Config.DrawCardKey), new KeyboardShortcut(KeyCode.Q), "The key to draw a card");
            CancelCardKey = config.Bind("Keys", nameof(Config.CancelCardKey), new KeyboardShortcut(KeyCode.BackQuote), "The key to cancel the card selection");

            EquipmentKey1 = config.Bind("Keys", nameof(Config.EquipmentKey1), new KeyboardShortcut(KeyCode.F1), "The key to select equipment 1");
            EquipmentKey2 = config.Bind("Keys", nameof(Config.EquipmentKey2), new KeyboardShortcut(KeyCode.F2), "The key to select equipment 2");
            EquipmentKey3 = config.Bind("Keys", nameof(Config.EquipmentKey3), new KeyboardShortcut(KeyCode.F3), "The key to select equipment 3");
            CardMoveSpeed = config.Bind("General", nameof(Config.CardMoveSpeed), .15f, "Speed of the animations.  The game's default is .3.  Zero is instant.  Requires the game to be restarted if changed.");

            Instance = this;
        }


        /// <summary>
        /// Returns the card in the player's hand corresponding to the pressed hotkey, 
        /// or null if no hotkey or an invalid hotkey was pressed.
        /// </summary>
        /// <param name="gamePlayer"></param>
        /// <returns></returns>
        public InGameCard GetPlayerCardWithHotkeys(GamePlayer gamePlayer)
        {
            if (gamePlayer == null || gamePlayer.PlayerHand == null) return null;

            int index = GetCardKeyIndex();
            if (index == -1) return null;
            if (gamePlayer.PlayerHand.Count > index) return gamePlayer.PlayerHand[index];

            return null;
        }

        /// <summary>
        /// Returns the enemy in the current room corresponding to the pressed hotkey, 
        /// or null if no hotkey or an invalid hotkey was pressed.
        /// </summary>
        /// <returns></returns>
        internal InGameEnemy GetEnemyWithHotkeys(GamePlayer gamePlayer)
        {
            int index = GetCardKeyIndex();
            if (index == -1) return null;
            if (GamePlayer.instance.CurrentRoom.CurrentEnemies.Count > index)
            {
                return GamePlayer.instance.CurrentRoom.CurrentEnemies[index];
            }

            return null;
        }


    }
}
