# Card Quest Hotkeys and QoL

Adds hotkeys to the game similar to other card based games.

Note that this uses the well known BepInEx mod loader and is required by this mod to run.  See the [installation](#installation) section.


![hotkey screen example](./media/HotkeyExample.png)

Hotkeys are listed in [Hotkeys Configuration](#hotkeys-configuration) section below.  

Adds the following Hotkeys:
* Select a player card
* Select target monster.
* Pass a defense or end the turn.
* Pass all remaining defenses and end the turn.
* Draw a card.
* Cancel a card selection.
* Use equipment.  

Options
* Can set the speed of the card animations.  Setting it to zero makes them instant.  

The settings can be changed in the config file located at `<Game Folder>\BepInEx\config\nbk_redspy.HotKeys.cfg`

# HotKeys Configuration
Note that `AlphaX` means the normal number keys.

| Setting | Description | Value |
| :--- | :--- | :--- |
|CardMoveSpeed | Speed of the animations. The game's default is .3. Zero is instant. Requires the game to be restarted if changed. | 0.15 |
|CardKey1 | The key to select card 1 | Alpha1 |
|CardKey2 | The key to select card 2 | Alpha2 |
|CardKey3 | The key to select card 3 | Alpha3 |
|CardKey4 | The key to select card 4 | Alpha4 |
|CardKey5 | The key to select card 5 | Alpha5 |
|CardKey6 | The key to select card 6 | Alpha6 |
|CardKey7 | The key to select card 7 | Alpha7 |
|CardKey8 | The key to select card 8 | Alpha8 |
|CardKey9 | The key to select card 9 | Alpha9 |
|CardKey10 | The key to select card 10 | Alpha0 |
|EndPassKey | The key to end the turn or pass a defense | Space |
|EndPassKey2 | An alternate key to end the turn or pass a defense | Mouse3 |
|PassAllKey | The key to pass all remaining defenses and end the turn | LeftShift & Space |   
|DrawCardKey | The key to draw a card | Q |
|CancelCardKey | The key to cancel the card selection | BackQuote |
|EquipmentKey1 | The key to select equipment 1 | F1 |
|EquipmentKey2 | The key to select equipment 2 | F2 |
|EquipmentKey3 | The key to select equipment 3 | F3 | 

# Installation
This mod requires BepInEx 5.4.23.5.  Do not use 6.x versions of BepInEx as they are not compatible with this mod.

## BepInEx
If you are not familiar with BepInEx, this section covers the how to install it and mods.

## Finding Game's Install Folder
For Steam, right click the game in your library, then click Manage > Browse local Files.

See https://github.com/NBKRedSpy/BepInExInstaller?tab=readme-ov-file#finding-the-games-folder for GoG and Epic versions.

## Installing BepInEx Manually
Download BepInEx https://github.com/BepInEx/BepInEx/releases/download/v5.4.23.5/BepInEx_win_x64_5.4.23.5.zip

Extract the zip file and place the contents in the game's install folder.

> **Important:** Make sure the BepInEx folder is in the same folder as the game's executable.  
> If unzipped correctly, there will be a `<game folder>/BepInEx/core` folder.
> A common mistake is to use the zip's default folder and not the BepInEx folder *inside* of the zip.  Ex: `<game folder>/BepInEx_win_x64_5.4.23.5/BepInEx` is incorrect.  

Run the game once to generate the necessary configuration files and folders within the `BepInEx` directory.  

## Mod Installation

1.  Download the latest `HotKeys.zip` release.  
2.  Extract the zip file.
3.  Place the `HotKeys` folder into the `BepInEx\plugins` folder.
    * The plugins folder will not exist until the game is run and exited after installing BepInEx.

# Enjoy my mods?
If you enjoy my mods and want to buy me a coffee, check out my [Ko-Fi](https://ko-fi.com/nbkredspy71915) page.
Thanks!

# Credits
This doc was translated from markdown to Nexus's mods proprietary BBCode with https://github.com/NBKRedSpy/MarkdownToNexusMods.

# Source Code
The source code for this mod can be found at https://github.com/NBKRedSpy/CQ_Hotkeys

