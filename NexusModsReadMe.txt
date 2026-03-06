[b][size=5]Card Quest Hotkeys and QoL[/size][/b] 
 
Adds hotkeys to the game similar to other card based games.
 
Note that this uses the well known BepInEx mod loader and is required by this mod to run.  See the [font=Courier New]installation[/font] section.
 
[img]https://raw.githubusercontent.com/NBKRedSpy/CQ_HotKeys/refs/heads/main/media/HotkeyExample.png[/img]
 
Hotkeys are listed in [font=Courier New]Hotkeys Configuration[/font] section below.
 
Adds the following Hotkeys:
[list]
[*]Select a player card
[*]Select target monster.
[*]Pass a defense or end the turn.
[*]Pass all remaining defenses and end the turn.
[*]Draw a card.
[*]Cancel a card selection.
[*]Use equipment.
[/list]
 
Options
[list]
[*]Can set the speed of the card animations.  Setting it to zero makes them instant.
[/list]
 
The settings can be changed in the config file located at [font=Courier New]<Game Folder>\BepInEx\config\nbk_redspy.HotKeys.cfg[/font]
 
[b][size=5]HotKeys Configuration[/size][/b] 
 
Note that [font=Courier New]AlphaX[/font] means the normal number keys.
[font=Courier New]+---------------+--------------------------------------------------------------+-------------------+
| Setting       | Description                                                  | Value             |
|===============+==============================================================+===================|
| CardMoveSpeed | Speed of the animations. The game's default is .3. Zero is   | 0.15              |
|               | instant. Requires the game to be restarted if changed.       |                   |
|---------------+--------------------------------------------------------------+-------------------|
| CardKey1      | The key to select card 1                                     | Alpha1            |
|---------------+--------------------------------------------------------------+-------------------|
| CardKey2      | The key to select card 2                                     | Alpha2            |
|---------------+--------------------------------------------------------------+-------------------|
| CardKey3      | The key to select card 3                                     | Alpha3            |
|---------------+--------------------------------------------------------------+-------------------|
| CardKey4      | The key to select card 4                                     | Alpha4            |
|---------------+--------------------------------------------------------------+-------------------|
| CardKey5      | The key to select card 5                                     | Alpha5            |
|---------------+--------------------------------------------------------------+-------------------|
| CardKey6      | The key to select card 6                                     | Alpha6            |
|---------------+--------------------------------------------------------------+-------------------|
| CardKey7      | The key to select card 7                                     | Alpha7            |
|---------------+--------------------------------------------------------------+-------------------|
| CardKey8      | The key to select card 8                                     | Alpha8            |
|---------------+--------------------------------------------------------------+-------------------|
| CardKey9      | The key to select card 9                                     | Alpha9            |
|---------------+--------------------------------------------------------------+-------------------|
| CardKey10     | The key to select card 10                                    | Alpha0            |
|---------------+--------------------------------------------------------------+-------------------|
| EndPassKey    | The key to end the turn or pass a defense                    | Space             |
|---------------+--------------------------------------------------------------+-------------------|
| EndPassKey2   | An alternate key to end the turn or pass a defense           | Mouse3            |
|---------------+--------------------------------------------------------------+-------------------|
| PassAllKey    | The key to pass all remaining defenses and end the turn      | LeftShift & Space |
|---------------+--------------------------------------------------------------+-------------------|
| DrawCardKey   | The key to draw a card                                       | Q                 |
|---------------+--------------------------------------------------------------+-------------------|
| CancelCardKey | The key to cancel the card selection                         | BackQuote         |
|---------------+--------------------------------------------------------------+-------------------|
| EquipmentKey1 | The key to select equipment 1                                | F1                |
|---------------+--------------------------------------------------------------+-------------------|
| EquipmentKey2 | The key to select equipment 2                                | F2                |
|---------------+--------------------------------------------------------------+-------------------|
| EquipmentKey3 | The key to select equipment 3                                | F3                |
+---------------+--------------------------------------------------------------+-------------------+
[/font]
 
[b][size=5]Installation[/size][/b] 
 
This mod requires BepInEx 5.4.23.5.  Do not use 6.x versions of BepInEx as they are not compatible with this mod.
 
[b][size=4]BepInEx[/size][/b] 
 
If you are not familiar with BepInEx, this section covers the how to install it and mods.
 
[b][size=4]Finding Game's Install Folder[/size][/b] 
 
For Steam, right click the game in your library, then click Manage > Browse local Files.
 
See [url=https://github.com/NBKRedSpy/BepInExInstaller?tab=readme-ov-file#finding-the-games-folder]https://github.com/NBKRedSpy/BepInExInstaller?tab=readme-ov-file#finding-the-games-folder[/url] for GoG and Epic versions.
 
[b][size=4]Installing BepInEx Manually[/size][/b] 
 
Download BepInEx [url=https://github.com/BepInEx/BepInEx/releases/download/v5.4.23.5/BepInEx_win_x64_5.4.23.5.zip]https://github.com/BepInEx/BepInEx/releases/download/v5.4.23.5/BepInEx_win_x64_5.4.23.5.zip[/url]
 
Extract the zip file and place the contents in the game's install folder.
[quote]
[b]Important:[/b] Make sure the BepInEx folder is in the same folder as the game's executable.
If unzipped correctly, there will be a [font=Courier New]<game folder>/BepInEx/core[/font] folder.
A common mistake is to use the zip's default folder and not the BepInEx folder [i]inside[/i] of the zip.  Ex: [font=Courier New]<game folder>/BepInEx_win_x64_5.4.23.5/BepInEx[/font] is incorrect.
[/quote]
 
Run the game once to generate the necessary configuration files and folders within the [font=Courier New]BepInEx[/font] directory.
 
[b][size=4]Mod Installation[/size][/b] 
[list=1]
[*]Download the latest [font=Courier New]HotKeys.zip[/font] release.
[*]Extract the zip file.
[*]Place the [font=Courier New]HotKeys[/font] folder into the [font=Courier New]BepInEx\plugins[/font] folder.
[list]
[*]The plugins folder will not exist until the game is run and exited after installing BepInEx.
[/list]
[/list]
 
[b][size=5]Enjoy my mods?[/size][/b] 
 
If you enjoy my mods and want to buy me a coffee, check out my [url=https://ko-fi.com/nbkredspy71915]Ko-Fi[/url] page.
Thanks!
 
[b][size=5]Credits[/size][/b] 
 
This doc was translated from markdown to Nexus's mods proprietary BBCode with [url=https://github.com/NBKRedSpy/MarkdownToNexusMods]https://github.com/NBKRedSpy/MarkdownToNexusMods[/url].
 
[b][size=5]Source Code[/size][/b] 
 
The source code for this mod can be found at [url=https://github.com/NBKRedSpy/CQ_Hotkeys]https://github.com/NBKRedSpy/CQ_Hotkeys[/url]
