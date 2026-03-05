.method private final hidebysig newslot virtual 
	instance bool MoveNext () cil managed 
{
	.override method instance bool [netstandard]System.Collections.IEnumerator::MoveNext()
	// Method begins at RVA 0x6476c
	// Header size: 12
	// Code size: 6132 (0x17f4)
	.maxstack 9
	.locals init (
		[0] int32,
		[1] class GamePlayer,
		[2] int32,
		[3] int32,
		[4] int32,
		[5] valuetype TargetTypes
	)

	// int num = <>1__state;
	IL_0000: ldarg.0
	IL_0001: ldfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	IL_0006: stloc.0
	// GamePlayer gamePlayer = <>4__this;
	IL_0007: ldarg.0
	IL_0008: ldfld class GamePlayer GamePlayer/'<PickCard>d__169'::'<>4__this'
	IL_000d: stloc.1
	// switch (num)
	IL_000e: ldloc.0
	IL_000f: switch (IL_006e, IL_0118, IL_02cb, IL_0333, IL_03a6, IL_064a, IL_0735, IL_084a, IL_0929, IL_0995, IL_0a4a, IL_0b89, IL_0d05, IL_0df5, IL_11fe, IL_12a2, IL_138b, IL_1436, IL_154e, IL_162e, IL_16d6, IL_1770)

	// return false;
	IL_006c: ldc.i4.0
	IL_006d: ret

	// <>1__state = -1;
	IL_006e: ldarg.0
	IL_006f: ldc.i4.m1
	IL_0070: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// gamePlayer.Pointer.SetCardsActive(cardsActive: true);
	IL_0075: ldloc.1
	IL_0076: ldfld class CardPointer GamePlayer::Pointer
	IL_007b: ldc.i4.1
	IL_007c: callvirt instance void CardPointer::SetCardsActive(bool)
	// gamePlayer.Pointer.SetEnemiesActive(enemiesActive: true);
	IL_0081: ldloc.1
	IL_0082: ldfld class CardPointer GamePlayer::Pointer
	IL_0087: ldc.i4.1
	IL_0088: callvirt instance void CardPointer::SetEnemiesActive(bool)
	// gamePlayer.CurrentStage = GameStage.PickCard;
	IL_008d: ldloc.1
	IL_008e: ldc.i4.2
	IL_008f: stfld valuetype GameStage GamePlayer::CurrentStage
	// gamePlayer.passAllNoDamage = false;
	IL_0094: ldloc.1
	IL_0095: ldc.i4.0
	IL_0096: stfld bool GamePlayer::passAllNoDamage
	// <playedHiddenMessage>5__2 = false;
	IL_009b: ldarg.0
	IL_009c: ldc.i4.0
	IL_009d: stfld bool GamePlayer/'<PickCard>d__169'::'<playedHiddenMessage>5__2'
	// goto IL_1777;
	IL_00a2: br IL_1777

	// if (gamePlayer.HighlightEndTurn())
	IL_00a7: ldloc.1
	IL_00a8: call instance bool GamePlayer::HighlightEndTurn()
	IL_00ad: brfalse.s IL_00bf

	// gamePlayer.Stats.Graphics.HighlightEndTurn();
	IL_00af: ldloc.1
	IL_00b0: ldfld class PlayerStats GamePlayer::Stats
	IL_00b5: ldfld class PlayerStatsGraphics PlayerStats::Graphics
	IL_00ba: callvirt instance void PlayerStatsGraphics::HighlightEndTurn()

	// if (gamePlayer.TutorialSetup.TutorialActive && gamePlayer.TutorialSetup.TutorialStep == 3)
	IL_00bf: ldloc.1
	IL_00c0: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_00c5: ldfld bool TutorialObjects::TutorialActive
	IL_00ca: brfalse.s IL_012d

	IL_00cc: ldloc.1
	IL_00cd: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_00d2: ldfld int32 TutorialObjects::TutorialStep
	IL_00d7: ldc.i4.3
	IL_00d8: bne.un.s IL_012d

	// gamePlayer.TutorialSetup.EndTurn.SetActive(value: true);
	IL_00da: ldloc.1
	IL_00db: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_00e0: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject TutorialObjects::EndTurn
	IL_00e5: ldc.i4.1
	IL_00e6: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// gamePlayer.Stats.Graphics.EndTurnButton.GetComponent<Button>().interactable = true;
	IL_00eb: ldloc.1
	IL_00ec: ldfld class PlayerStats GamePlayer::Stats
	IL_00f1: ldfld class PlayerStatsGraphics PlayerStats::Graphics
	IL_00f6: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject PlayerStatsGraphics::EndTurnButton
	IL_00fb: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.GameObject::GetComponent<class [UnityEngine.UI]UnityEngine.UI.Button>()
	IL_0100: ldc.i4.1
	IL_0101: callvirt instance void [UnityEngine.UI]UnityEngine.UI.Selectable::set_interactable(bool)
	// goto IL_011f;
	IL_0106: br.s IL_011f

	// <>2__current = null;
	IL_0108: ldarg.0
	IL_0109: ldnull
	IL_010a: stfld object GamePlayer/'<PickCard>d__169'::'<>2__current'
	// <>1__state = 1;
	IL_010f: ldarg.0
	IL_0110: ldc.i4.1
	IL_0111: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// return true;
	IL_0116: ldc.i4.1
	IL_0117: ret

	// <>1__state = -1;
	IL_0118: ldarg.0
	IL_0119: ldc.i4.m1
	IL_011a: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'

	// if (gamePlayer.TutorialSetup.TutorialStep == 3)
	IL_011f: ldloc.1
	IL_0120: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_0125: ldfld int32 TutorialObjects::TutorialStep
	IL_012a: ldc.i4.3
	IL_012b: beq.s IL_0108

	// gamePlayer.triggeredEffects = 0;
	IL_012d: ldloc.1
	IL_012e: ldc.i4.0
	IL_012f: stfld int32 GamePlayer::triggeredEffects
	// if (gamePlayer.Stats.HiddenStatsEffectsToTrigger != null && gamePlayer.Stats.HiddenStatsEffectsToTrigger.Count > 0)
	IL_0134: ldloc.1
	IL_0135: ldfld class PlayerStats GamePlayer::Stats
	IL_013a: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_013f: brfalse IL_04b2

	IL_0144: ldloc.1
	IL_0145: ldfld class PlayerStats GamePlayer::Stats
	IL_014a: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_014f: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Count()
	IL_0154: ldc.i4.0
	IL_0155: ble IL_04b2

	// <effectCard>5__3 = null;
	IL_015a: ldarg.0
	IL_015b: ldnull
	IL_015c: stfld class InGameCard GamePlayer/'<PickCard>d__169'::'<effectCard>5__3'
	// <j>5__4 = 0;
	IL_0161: ldarg.0
	IL_0162: ldc.i4.0
	IL_0163: stfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	// goto IL_0480;
	IL_0168: br IL_0480

	// if (gamePlayer.Stats.HiddenStatsEffectsToTrigger[<j>5__4].Effects != null)
	IL_016d: ldloc.1
	IL_016e: ldfld class PlayerStats GamePlayer::Stats
	IL_0173: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_0178: ldarg.0
	IL_0179: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_017e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_0183: ldfld class Card VariableTriggeredEffect::Effects
	IL_0188: ldnull
	IL_0189: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_018e: brfalse IL_02e2

	// <effectCard>5__3 = gamePlayer.Stats.HiddenStatsEffectsToTrigger[<j>5__4].Effects.SpawnCard(instantiate: true);
	IL_0193: ldarg.0
	IL_0194: ldloc.1
	IL_0195: ldfld class PlayerStats GamePlayer::Stats
	IL_019a: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_019f: ldarg.0
	IL_01a0: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_01a5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_01aa: ldfld class Card VariableTriggeredEffect::Effects
	IL_01af: ldc.i4.1
	IL_01b0: callvirt instance class InGameCard Card::SpawnCard(bool)
	IL_01b5: stfld class InGameCard GamePlayer/'<PickCard>d__169'::'<effectCard>5__3'
	// if ((bool)gamePlayer.TextPrefabs.CardDialog)
	IL_01ba: ldloc.1
	IL_01bb: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_01c0: ldfld class AnimatedText TextObjects::CardDialog
	IL_01c5: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_01ca: brfalse.s IL_0232

	// gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.CardDialog, <effectCard>5__3.Model.InGameName, gamePlayer.PlayedCardPos.position + new Vector3(0f, gamePlayer.effectsTextYOffset * (float)<j>5__4 + gamePlayer.effectsTextYOffset * (float)gamePlayer.triggeredEffects, 0f)));
	IL_01cc: ldloc.1
	IL_01cd: ldloc.1
	IL_01ce: ldloc.1
	IL_01cf: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_01d4: ldfld class AnimatedText TextObjects::CardDialog
	IL_01d9: ldarg.0
	IL_01da: ldfld class InGameCard GamePlayer/'<PickCard>d__169'::'<effectCard>5__3'
	IL_01df: ldfld class Card InGameCard::Model
	IL_01e4: ldfld string Card::InGameName
	IL_01e9: ldloc.1
	IL_01ea: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_01ef: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_01f4: ldc.r4 0.0
	IL_01f9: ldloc.1
	IL_01fa: ldfld float32 GamePlayer::effectsTextYOffset
	IL_01ff: ldarg.0
	IL_0200: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_0205: conv.r4
	IL_0206: mul
	IL_0207: ldloc.1
	IL_0208: ldfld float32 GamePlayer::effectsTextYOffset
	IL_020d: ldloc.1
	IL_020e: ldfld int32 GamePlayer::triggeredEffects
	IL_0213: conv.r4
	IL_0214: mul
	IL_0215: add
	IL_0216: ldc.r4 0.0
	IL_021b: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_0220: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_0225: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_022a: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_022f: pop
	// else if ((bool)gamePlayer.TextPrefabs.EnemySpecial)
	IL_0230: br.s IL_02a8

	IL_0232: ldloc.1
	IL_0233: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_0238: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_023d: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0242: brfalse.s IL_02a8

	// gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, <effectCard>5__3.Model.InGameName, gamePlayer.PlayedCardPos.position + new Vector3(0f, gamePlayer.effectsTextYOffset * (float)<j>5__4 + gamePlayer.effectsTextYOffset * (float)gamePlayer.triggeredEffects, 0f)));
	IL_0244: ldloc.1
	IL_0245: ldloc.1
	IL_0246: ldloc.1
	IL_0247: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_024c: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_0251: ldarg.0
	IL_0252: ldfld class InGameCard GamePlayer/'<PickCard>d__169'::'<effectCard>5__3'
	IL_0257: ldfld class Card InGameCard::Model
	IL_025c: ldfld string Card::InGameName
	IL_0261: ldloc.1
	IL_0262: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_0267: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_026c: ldc.r4 0.0
	IL_0271: ldloc.1
	IL_0272: ldfld float32 GamePlayer::effectsTextYOffset
	IL_0277: ldarg.0
	IL_0278: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_027d: conv.r4
	IL_027e: mul
	IL_027f: ldloc.1
	IL_0280: ldfld float32 GamePlayer::effectsTextYOffset
	IL_0285: ldloc.1
	IL_0286: ldfld int32 GamePlayer::triggeredEffects
	IL_028b: conv.r4
	IL_028c: mul
	IL_028d: add
	IL_028e: ldc.r4 0.0
	IL_0293: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_0298: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_029d: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_02a2: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_02a7: pop

	// <>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayCard(<effectCard>5__3, specialUse: true, ignoreChain: true));
	IL_02a8: ldarg.0
	IL_02a9: ldloc.1
	IL_02aa: ldloc.1
	IL_02ab: ldarg.0
	IL_02ac: ldfld class InGameCard GamePlayer/'<PickCard>d__169'::'<effectCard>5__3'
	IL_02b1: ldc.i4.1
	IL_02b2: ldc.i4.1
	IL_02b3: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayCard(class InGameCard, bool, bool)
	IL_02b8: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_02bd: stfld object GamePlayer/'<PickCard>d__169'::'<>2__current'
	// <>1__state = 2;
	IL_02c2: ldarg.0
	IL_02c3: ldc.i4.2
	IL_02c4: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// return true;
	IL_02c9: ldc.i4.1
	IL_02ca: ret

	// <>1__state = -1;
	IL_02cb: ldarg.0
	IL_02cc: ldc.i4.m1
	IL_02cd: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// Object.Destroy(<effectCard>5__3.gameObject);
	IL_02d2: ldarg.0
	IL_02d3: ldfld class InGameCard GamePlayer/'<PickCard>d__169'::'<effectCard>5__3'
	IL_02d8: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_02dd: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

	// <>2__current = gamePlayer.StartCoroutine(gamePlayer.AddLootFromEnemy(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<j>5__4].UnlockedLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<j>5__4].UpgradeMessage));
	IL_02e2: ldarg.0
	IL_02e3: ldloc.1
	IL_02e4: ldloc.1
	IL_02e5: ldloc.1
	IL_02e6: ldfld class PlayerStats GamePlayer::Stats
	IL_02eb: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_02f0: ldarg.0
	IL_02f1: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_02f6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_02fb: ldfld class LootPack[] VariableTriggeredEffect::UnlockedLoot
	IL_0300: ldloc.1
	IL_0301: ldfld class PlayerStats GamePlayer::Stats
	IL_0306: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_030b: ldarg.0
	IL_030c: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_0311: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_0316: ldfld string VariableTriggeredEffect::UpgradeMessage
	IL_031b: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::AddLootFromEnemy(class LootPack[], string)
	IL_0320: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0325: stfld object GamePlayer/'<PickCard>d__169'::'<>2__current'
	// <>1__state = 3;
	IL_032a: ldarg.0
	IL_032b: ldc.i4.3
	IL_032c: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// return true;
	IL_0331: ldc.i4.1
	IL_0332: ret

	// <>1__state = -1;
	IL_0333: ldarg.0
	IL_0334: ldc.i4.m1
	IL_0335: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// <>2__current = gamePlayer.StartCoroutine(gamePlayer.AddInRunLoot(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<j>5__4].UnlockedInRunLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<j>5__4].RuleForInRunLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<j>5__4].RandomInRunAmt));
	IL_033a: ldarg.0
	IL_033b: ldloc.1
	IL_033c: ldloc.1
	IL_033d: ldloc.1
	IL_033e: ldfld class PlayerStats GamePlayer::Stats
	IL_0343: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_0348: ldarg.0
	IL_0349: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_034e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_0353: ldfld class InRunLoot[] VariableTriggeredEffect::UnlockedInRunLoot
	IL_0358: ldloc.1
	IL_0359: ldfld class PlayerStats GamePlayer::Stats
	IL_035e: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_0363: ldarg.0
	IL_0364: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_0369: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_036e: ldfld valuetype LootRule VariableTriggeredEffect::RuleForInRunLoot
	IL_0373: ldloc.1
	IL_0374: ldfld class PlayerStats GamePlayer::Stats
	IL_0379: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_037e: ldarg.0
	IL_037f: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_0384: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_0389: ldfld int32 VariableTriggeredEffect::RandomInRunAmt
	IL_038e: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::AddInRunLoot(class InRunLoot[], valuetype LootRule, int32)
	IL_0393: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0398: stfld object GamePlayer/'<PickCard>d__169'::'<>2__current'
	// <>1__state = 4;
	IL_039d: ldarg.0
	IL_039e: ldc.i4.4
	IL_039f: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// return true;
	IL_03a4: ldc.i4.1
	IL_03a5: ret

	// <>1__state = -1;
	IL_03a6: ldarg.0
	IL_03a7: ldc.i4.m1
	IL_03a8: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// if (gamePlayer.Stats.HiddenStatsEffectsToTrigger[<j>5__4].VariableEffects != null && gamePlayer.Stats.HiddenStatsEffectsToTrigger[<j>5__4].VariableEffects.Length != 0)
	IL_03ad: ldloc.1
	IL_03ae: ldfld class PlayerStats GamePlayer::Stats
	IL_03b3: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_03b8: ldarg.0
	IL_03b9: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_03be: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_03c3: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
	IL_03c8: brfalse IL_0462

	IL_03cd: ldloc.1
	IL_03ce: ldfld class PlayerStats GamePlayer::Stats
	IL_03d3: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_03d8: ldarg.0
	IL_03d9: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_03de: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_03e3: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
	IL_03e8: ldlen
	IL_03e9: brfalse.s IL_0462

	// for (int i = 0; i < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<j>5__4].VariableEffects.Length; i++)
	IL_03eb: ldc.i4.0
	IL_03ec: stloc.2
	// GameVarManager.ChangeVarValue(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<j>5__4].VariableEffects[i].Variable.VarID, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<j>5__4].VariableEffects[i].ComputeEffect(), updateEffects: true);
	IL_03ed: br.s IL_0442
	// loop start (head: IL_0442)
		IL_03ef: ldloc.1
		IL_03f0: ldfld class PlayerStats GamePlayer::Stats
		IL_03f5: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_03fa: ldarg.0
		IL_03fb: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
		IL_0400: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_0405: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_040a: ldloc.2
		IL_040b: ldelem.ref
		IL_040c: ldfld class GameVar ChanceHiddenVarEffect::Variable
		IL_0411: ldfld string GameVar::VarID
		IL_0416: ldloc.1
		IL_0417: ldfld class PlayerStats GamePlayer::Stats
		IL_041c: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_0421: ldarg.0
		IL_0422: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
		IL_0427: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_042c: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_0431: ldloc.2
		IL_0432: ldelem.ref
		IL_0433: callvirt instance int32 ChanceHiddenVarEffect::ComputeEffect()
		IL_0438: ldc.i4.1
		IL_0439: call void GameVarManager::ChangeVarValue(string, int32, bool)
		// for (int i = 0; i < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<j>5__4].VariableEffects.Length; i++)
		IL_043e: ldloc.2
		IL_043f: ldc.i4.1
		IL_0440: add
		IL_0441: stloc.2

		// for (int i = 0; i < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<j>5__4].VariableEffects.Length; i++)
		IL_0442: ldloc.2
		IL_0443: ldloc.1
		IL_0444: ldfld class PlayerStats GamePlayer::Stats
		IL_0449: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_044e: ldarg.0
		IL_044f: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
		IL_0454: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_0459: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_045e: ldlen
		IL_045f: conv.i4
		IL_0460: blt.s IL_03ef
	// end loop

	// gamePlayer.triggeredEffects++;
	IL_0462: ldloc.1
	IL_0463: ldloc.1
	IL_0464: ldfld int32 GamePlayer::triggeredEffects
	IL_0469: ldc.i4.1
	IL_046a: add
	IL_046b: stfld int32 GamePlayer::triggeredEffects
	// <j>5__4++;
	IL_0470: ldarg.0
	IL_0471: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_0476: stloc.3
	// if (<j>5__4 < gamePlayer.Stats.HiddenStatsEffectsToTrigger.Count)
	IL_0477: ldarg.0
	IL_0478: ldloc.3
	IL_0479: ldc.i4.1
	IL_047a: add
	IL_047b: stfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'

	IL_0480: ldarg.0
	IL_0481: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_0486: ldloc.1
	IL_0487: ldfld class PlayerStats GamePlayer::Stats
	IL_048c: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_0491: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Count()
	IL_0496: blt IL_016d

	// gamePlayer.Stats.HiddenStatsEffectsToTrigger.Clear();
	IL_049b: ldloc.1
	IL_049c: ldfld class PlayerStats GamePlayer::Stats
	IL_04a1: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_04a6: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::Clear()
	// <effectCard>5__3 = null;
	IL_04ab: ldarg.0
	IL_04ac: ldnull
	IL_04ad: stfld class InGameCard GamePlayer/'<PickCard>d__169'::'<effectCard>5__3'

	// if (gamePlayer.Stats.Specials != null && gamePlayer.Stats.Specials.Count > 0)
	IL_04b2: ldloc.1
	IL_04b3: ldfld class PlayerStats GamePlayer::Stats
	IL_04b8: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_04bd: brfalse IL_06fc

	IL_04c2: ldloc.1
	IL_04c3: ldfld class PlayerStats GamePlayer::Stats
	IL_04c8: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_04cd: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
	IL_04d2: ldc.i4.0
	IL_04d3: ble IL_06fc

	// <j>5__4 = 0;
	IL_04d8: ldarg.0
	IL_04d9: ldc.i4.0
	IL_04da: stfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	// goto IL_06e1;
	IL_04df: br IL_06e1

	// if (gamePlayer.Stats.Specials[<j>5__4].EffectsToTrigger.Count > 0)
	IL_04e4: ldloc.1
	IL_04e5: ldfld class PlayerStats GamePlayer::Stats
	IL_04ea: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_04ef: ldarg.0
	IL_04f0: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_04f5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_04fa: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_04ff: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Count()
	IL_0504: ldc.i4.0
	IL_0505: ble IL_06d1

	// <effectCard>5__3 = null;
	IL_050a: ldarg.0
	IL_050b: ldnull
	IL_050c: stfld class InGameCard GamePlayer/'<PickCard>d__169'::'<effectCard>5__3'
	// <j>5__5 = 0;
	IL_0511: ldarg.0
	IL_0512: ldc.i4.0
	IL_0513: stfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__5'
	// goto IL_067f;
	IL_0518: br IL_067f

	// if (!(gamePlayer.Stats.Specials[<j>5__4].EffectsToTrigger[<j>5__5].Effects == null))
	IL_051d: ldloc.1
	IL_051e: ldfld class PlayerStats GamePlayer::Stats
	IL_0523: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_0528: ldarg.0
	IL_0529: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_052e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_0533: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_0538: ldarg.0
	IL_0539: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__5'
	IL_053e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Item(int32)
	IL_0543: ldfld class Card StatTriggeredEffect::Effects
	IL_0548: ldnull
	IL_0549: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_054e: brtrue IL_066f

	// <effectCard>5__3 = gamePlayer.Stats.Specials[<j>5__4].EffectsToTrigger[<j>5__5].Effects.SpawnCard(instantiate: true);
	IL_0553: ldarg.0
	IL_0554: ldloc.1
	IL_0555: ldfld class PlayerStats GamePlayer::Stats
	IL_055a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_055f: ldarg.0
	IL_0560: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_0565: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_056a: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_056f: ldarg.0
	IL_0570: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__5'
	IL_0575: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Item(int32)
	IL_057a: ldfld class Card StatTriggeredEffect::Effects
	IL_057f: ldc.i4.1
	IL_0580: callvirt instance class InGameCard Card::SpawnCard(bool)
	IL_0585: stfld class InGameCard GamePlayer/'<PickCard>d__169'::'<effectCard>5__3'
	// gamePlayer.Stats.Specials[<j>5__4].EffectsToTrigger[<j>5__5] = null;
	IL_058a: ldloc.1
	IL_058b: ldfld class PlayerStats GamePlayer::Stats
	IL_0590: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_0595: ldarg.0
	IL_0596: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_059b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_05a0: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_05a5: ldarg.0
	IL_05a6: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__5'
	IL_05ab: ldnull
	IL_05ac: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::set_Item(int32, !0)
	// if ((bool)gamePlayer.TextPrefabs.EnemySpecial)
	IL_05b1: ldloc.1
	IL_05b2: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_05b7: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_05bc: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_05c1: brfalse.s IL_0627

	// gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, <effectCard>5__3.Model.InGameName, gamePlayer.PlayedCardPos.position + new Vector3(0f, gamePlayer.effectsTextYOffset * (float)<j>5__5 + gamePlayer.effectsTextYOffset * (float)gamePlayer.triggeredEffects, 0f)));
	IL_05c3: ldloc.1
	IL_05c4: ldloc.1
	IL_05c5: ldloc.1
	IL_05c6: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_05cb: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_05d0: ldarg.0
	IL_05d1: ldfld class InGameCard GamePlayer/'<PickCard>d__169'::'<effectCard>5__3'
	IL_05d6: ldfld class Card InGameCard::Model
	IL_05db: ldfld string Card::InGameName
	IL_05e0: ldloc.1
	IL_05e1: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_05e6: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_05eb: ldc.r4 0.0
	IL_05f0: ldloc.1
	IL_05f1: ldfld float32 GamePlayer::effectsTextYOffset
	IL_05f6: ldarg.0
	IL_05f7: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__5'
	IL_05fc: conv.r4
	IL_05fd: mul
	IL_05fe: ldloc.1
	IL_05ff: ldfld float32 GamePlayer::effectsTextYOffset
	IL_0604: ldloc.1
	IL_0605: ldfld int32 GamePlayer::triggeredEffects
	IL_060a: conv.r4
	IL_060b: mul
	IL_060c: add
	IL_060d: ldc.r4 0.0
	IL_0612: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_0617: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_061c: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_0621: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0626: pop

	// <>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayCard(<effectCard>5__3, specialUse: true, ignoreChain: true));
	IL_0627: ldarg.0
	IL_0628: ldloc.1
	IL_0629: ldloc.1
	IL_062a: ldarg.0
	IL_062b: ldfld class InGameCard GamePlayer/'<PickCard>d__169'::'<effectCard>5__3'
	IL_0630: ldc.i4.1
	IL_0631: ldc.i4.1
	IL_0632: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayCard(class InGameCard, bool, bool)
	IL_0637: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_063c: stfld object GamePlayer/'<PickCard>d__169'::'<>2__current'
	// <>1__state = 5;
	IL_0641: ldarg.0
	IL_0642: ldc.i4.5
	IL_0643: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// return true;
	IL_0648: ldc.i4.1
	IL_0649: ret

	// <>1__state = -1;
	IL_064a: ldarg.0
	IL_064b: ldc.i4.m1
	IL_064c: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// Object.Destroy(<effectCard>5__3.gameObject);
	IL_0651: ldarg.0
	IL_0652: ldfld class InGameCard GamePlayer/'<PickCard>d__169'::'<effectCard>5__3'
	IL_0657: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_065c: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)
	// gamePlayer.triggeredEffects++;
	IL_0661: ldloc.1
	IL_0662: ldloc.1
	IL_0663: ldfld int32 GamePlayer::triggeredEffects
	IL_0668: ldc.i4.1
	IL_0669: add
	IL_066a: stfld int32 GamePlayer::triggeredEffects

	// <j>5__5++;
	IL_066f: ldarg.0
	IL_0670: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__5'
	IL_0675: stloc.3
	// if (<j>5__5 < gamePlayer.Stats.Specials[<j>5__4].EffectsToTrigger.Count)
	IL_0676: ldarg.0
	IL_0677: ldloc.3
	IL_0678: ldc.i4.1
	IL_0679: add
	IL_067a: stfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__5'

	IL_067f: ldarg.0
	IL_0680: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__5'
	IL_0685: ldloc.1
	IL_0686: ldfld class PlayerStats GamePlayer::Stats
	IL_068b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_0690: ldarg.0
	IL_0691: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_0696: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_069b: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_06a0: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Count()
	IL_06a5: blt IL_051d

	// gamePlayer.Stats.Specials[<j>5__4].EffectsToTrigger.Clear();
	IL_06aa: ldloc.1
	IL_06ab: ldfld class PlayerStats GamePlayer::Stats
	IL_06b0: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_06b5: ldarg.0
	IL_06b6: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_06bb: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_06c0: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_06c5: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::Clear()
	// <effectCard>5__3 = null;
	IL_06ca: ldarg.0
	IL_06cb: ldnull
	IL_06cc: stfld class InGameCard GamePlayer/'<PickCard>d__169'::'<effectCard>5__3'

	// <j>5__4++;
	IL_06d1: ldarg.0
	IL_06d2: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_06d7: stloc.3
	// if (<j>5__4 < gamePlayer.Stats.Specials.Count)
	IL_06d8: ldarg.0
	IL_06d9: ldloc.3
	IL_06da: ldc.i4.1
	IL_06db: add
	IL_06dc: stfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'

	IL_06e1: ldarg.0
	IL_06e2: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_06e7: ldloc.1
	IL_06e8: ldfld class PlayerStats GamePlayer::Stats
	IL_06ed: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_06f2: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
	IL_06f7: blt IL_04e4

	// if (gamePlayer.Stats.CurrentHP <= 0)
	IL_06fc: ldloc.1
	IL_06fd: ldfld class PlayerStats GamePlayer::Stats
	IL_0702: ldfld int32 PlayerStats::CurrentHP
	IL_0707: ldc.i4.0
	IL_0708: bgt.s IL_0712

	// gamePlayer.GameOver();
	IL_070a: ldloc.1
	IL_070b: call instance void GamePlayer::GameOver()
	// return false;
	IL_0710: ldc.i4.0
	IL_0711: ret

	// if (gamePlayer.OnlyPassiveEnemiesRemaining)
	IL_0712: ldloc.1
	IL_0713: call instance bool GamePlayer::get_OnlyPassiveEnemiesRemaining()
	IL_0718: brfalse.s IL_073c

	// <>2__current = gamePlayer.StartCoroutine(gamePlayer.ClearRoomOfPassiveEnemies());
	IL_071a: ldarg.0
	IL_071b: ldloc.1
	IL_071c: ldloc.1
	IL_071d: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::ClearRoomOfPassiveEnemies()
	IL_0722: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0727: stfld object GamePlayer/'<PickCard>d__169'::'<>2__current'
	// <>1__state = 6;
	IL_072c: ldarg.0
	IL_072d: ldc.i4.6
	IL_072e: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// return true;
	IL_0733: ldc.i4.1
	IL_0734: ret

	// <>1__state = -1;
	IL_0735: ldarg.0
	IL_0736: ldc.i4.m1
	IL_0737: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'

	// if (gamePlayer.CurrentRoom.CurrentEnemies.Count == 0)
	IL_073c: ldloc.1
	IL_073d: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0742: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0747: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_074c: brtrue.s IL_07a6

	// if (gamePlayer.CurrentRoom.DynamicHiddenEnemies.Count == 0)
	IL_074e: ldloc.1
	IL_074f: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0754: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::DynamicHiddenEnemies
	IL_0759: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_075e: brtrue.s IL_076f

	// gamePlayer.StartCoroutine(gamePlayer.EndBattle());
	IL_0760: ldloc.1
	IL_0761: ldloc.1
	IL_0762: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::EndBattle()
	IL_0767: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_076c: pop
	// return false;
	IL_076d: ldc.i4.0
	IL_076e: ret

	// if (!<playedHiddenMessage>5__2)
	IL_076f: ldarg.0
	IL_0770: ldfld bool GamePlayer/'<PickCard>d__169'::'<playedHiddenMessage>5__2'
	IL_0775: brtrue.s IL_07a6

	// gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemiesDetected, "Something's not right...", gamePlayer.EnemiesPos.position));
	IL_0777: ldloc.1
	IL_0778: ldloc.1
	IL_0779: ldloc.1
	IL_077a: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_077f: ldfld class AnimatedText TextObjects::EnemiesDetected
	IL_0784: ldstr "Something's not right..."
	IL_0789: ldloc.1
	IL_078a: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::EnemiesPos
	IL_078f: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_0794: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_0799: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_079e: pop
	// <playedHiddenMessage>5__2 = true;
	IL_079f: ldarg.0
	IL_07a0: ldc.i4.1
	IL_07a1: stfld bool GamePlayer/'<PickCard>d__169'::'<playedHiddenMessage>5__2'

	// if (gamePlayer.Focus)
	IL_07a6: ldloc.1
	IL_07a7: ldfld bool GamePlayer::Focus
	IL_07ac: brfalse IL_0954

	// if (gamePlayer.CanDoMulligan)
	IL_07b1: ldloc.1
	IL_07b2: ldfld bool GamePlayer::CanDoMulligan
	IL_07b7: brfalse IL_0856

	// int num2 = Mathf.RoundToInt((float)gamePlayer.Stats.MaxStamina * gamePlayer.MulliganCosts[Mathf.Clamp(gamePlayer.MulliganUses, 0, gamePlayer.MulliganCosts.Length - 1)]);
	IL_07bc: ldloc.1
	IL_07bd: ldfld class PlayerStats GamePlayer::Stats
	IL_07c2: ldfld int32 PlayerStats::MaxStamina
	IL_07c7: conv.r4
	IL_07c8: ldloc.1
	IL_07c9: ldfld float32[] GamePlayer::MulliganCosts
	IL_07ce: ldloc.1
	IL_07cf: ldfld int32 GamePlayer::MulliganUses
	IL_07d4: ldc.i4.0
	IL_07d5: ldloc.1
	IL_07d6: ldfld float32[] GamePlayer::MulliganCosts
	IL_07db: ldlen
	IL_07dc: conv.i4
	IL_07dd: ldc.i4.1
	IL_07de: sub
	IL_07df: call int32 [UnityEngine.CoreModule]UnityEngine.Mathf::Clamp(int32, int32, int32)
	IL_07e4: ldelem.r4
	IL_07e5: mul
	IL_07e6: call int32 [UnityEngine.CoreModule]UnityEngine.Mathf::RoundToInt(float32)
	IL_07eb: stloc.s 4
	// if (num2 < 1)
	IL_07ed: ldloc.s 4
	IL_07ef: ldc.i4.1
	IL_07f0: bge.s IL_07f5

	// num2 = 1;
	IL_07f2: ldc.i4.1
	IL_07f3: stloc.s 4

	// gamePlayer.Stats.CurrentStamina -= num2;
	IL_07f5: ldloc.1
	IL_07f6: ldfld class PlayerStats GamePlayer::Stats
	IL_07fb: dup
	IL_07fc: ldfld int32 PlayerStats::CurrentStamina
	IL_0801: ldloc.s 4
	IL_0803: sub
	IL_0804: stfld int32 PlayerStats::CurrentStamina
	// gamePlayer.StartCoroutine(gamePlayer.PlayStaminaChangeFeedback(num2, positive: false, gamePlayer.PlayedCardPos.position, gamePlayer.Stats.CurrentStamina));
	IL_0809: ldloc.1
	IL_080a: ldloc.1
	IL_080b: ldloc.s 4
	IL_080d: ldc.i4.0
	IL_080e: ldloc.1
	IL_080f: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_0814: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_0819: ldloc.1
	IL_081a: ldfld class PlayerStats GamePlayer::Stats
	IL_081f: ldfld int32 PlayerStats::CurrentStamina
	IL_0824: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayStaminaChangeFeedback(int32, bool, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, int32)
	IL_0829: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_082e: pop
	// <>2__current = gamePlayer.StartCoroutine(gamePlayer.DoMulligan());
	IL_082f: ldarg.0
	IL_0830: ldloc.1
	IL_0831: ldloc.1
	IL_0832: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::DoMulligan()
	IL_0837: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_083c: stfld object GamePlayer/'<PickCard>d__169'::'<>2__current'
	// <>1__state = 7;
	IL_0841: ldarg.0
	IL_0842: ldc.i4.7
	IL_0843: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// return true;
	IL_0848: ldc.i4.1
	IL_0849: ret

	// <>1__state = -1;
	IL_084a: ldarg.0
	IL_084b: ldc.i4.m1
	IL_084c: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// goto IL_0930;
	IL_0851: br IL_0930

	// if (gamePlayer.Stats.CurrentStamina >= gamePlayer.DrawingStCost && gamePlayer.PlayerHand.Count < gamePlayer.MaxHandSize)
	IL_0856: ldloc.1
	IL_0857: ldfld class PlayerStats GamePlayer::Stats
	IL_085c: ldfld int32 PlayerStats::CurrentStamina
	IL_0861: ldloc.1
	IL_0862: ldfld int32 GamePlayer::DrawingStCost
	IL_0867: blt IL_0930

	IL_086c: ldloc.1
	IL_086d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_0872: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_0877: ldloc.1
	IL_0878: ldfld int32 GamePlayer::MaxHandSize
	IL_087d: bge IL_0930

	// gamePlayer.Stats.CurrentStamina -= gamePlayer.DrawingStCost;
	IL_0882: ldloc.1
	IL_0883: ldfld class PlayerStats GamePlayer::Stats
	IL_0888: dup
	IL_0889: ldfld int32 PlayerStats::CurrentStamina
	IL_088e: ldloc.1
	IL_088f: ldfld int32 GamePlayer::DrawingStCost
	IL_0894: sub
	IL_0895: stfld int32 PlayerStats::CurrentStamina
	// gamePlayer.LastPlayedCard = null;
	IL_089a: ldloc.1
	IL_089b: ldnull
	IL_089c: stfld class Card GamePlayer::LastPlayedCard
	// if (gamePlayer.ChainCount > 0)
	IL_08a1: ldloc.1
	IL_08a2: ldfld int32 GamePlayer::ChainCount
	IL_08a7: ldc.i4.0
	IL_08a8: ble.s IL_08dc

	// if (!gamePlayer.TutorialSetup.TutorialActive && !gamePlayer.TrainingParams)
	IL_08aa: ldloc.1
	IL_08ab: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_08b0: ldfld bool TutorialObjects::TutorialActive
	IL_08b5: brtrue.s IL_08d5

	IL_08b7: ldloc.1
	IL_08b8: ldfld class TrainingProgram GamePlayer::TrainingParams
	IL_08bd: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_08c2: brtrue.s IL_08d5

	// KartridgeStatsManager.SubmitStat("LongestChainPlayed", gamePlayer.ChainCount);
	IL_08c4: ldstr "LongestChainPlayed"
	IL_08c9: ldloc.1
	IL_08ca: ldfld int32 GamePlayer::ChainCount
	IL_08cf: conv.i8
	IL_08d0: call void KartridgeStatsManager::SubmitStat(string, int64)

	// gamePlayer.ChainCount = 0;
	IL_08d5: ldloc.1
	IL_08d6: ldc.i4.0
	IL_08d7: stfld int32 GamePlayer::ChainCount

	// gamePlayer.SecondToLastPlayedCard = null;
	IL_08dc: ldloc.1
	IL_08dd: ldnull
	IL_08de: stfld class Card GamePlayer::SecondToLastPlayedCard
	// gamePlayer.StartCoroutine(gamePlayer.PlayStaminaChangeFeedback(gamePlayer.DrawingStCost, positive: false, gamePlayer.PlayedCardPos.position, gamePlayer.Stats.CurrentStamina));
	IL_08e3: ldloc.1
	IL_08e4: ldloc.1
	IL_08e5: ldloc.1
	IL_08e6: ldfld int32 GamePlayer::DrawingStCost
	IL_08eb: ldc.i4.0
	IL_08ec: ldloc.1
	IL_08ed: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_08f2: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_08f7: ldloc.1
	IL_08f8: ldfld class PlayerStats GamePlayer::Stats
	IL_08fd: ldfld int32 PlayerStats::CurrentStamina
	IL_0902: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayStaminaChangeFeedback(int32, bool, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, int32)
	IL_0907: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_090c: pop
	// <>2__current = gamePlayer.StartCoroutine(gamePlayer.DrawCard(sort: true));
	IL_090d: ldarg.0
	IL_090e: ldloc.1
	IL_090f: ldloc.1
	IL_0910: ldc.i4.1
	IL_0911: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::DrawCard(bool)
	IL_0916: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_091b: stfld object GamePlayer/'<PickCard>d__169'::'<>2__current'
	// <>1__state = 8;
	IL_0920: ldarg.0
	IL_0921: ldc.i4.8
	IL_0922: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// return true;
	IL_0927: ldc.i4.1
	IL_0928: ret

	// <>1__state = -1;
	IL_0929: ldarg.0
	IL_092a: ldc.i4.m1
	IL_092b: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'

	// gamePlayer.Focus = false;
	IL_0930: ldloc.1
	IL_0931: ldc.i4.0
	IL_0932: stfld bool GamePlayer::Focus
	// if (!gamePlayer.TutorialSetup.TutorialActive)
	IL_0937: ldloc.1
	IL_0938: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_093d: ldfld bool TutorialObjects::TutorialActive
	IL_0942: brtrue IL_1777

	// gamePlayer.SaveGame(GameOver: false, newSave: true);
	IL_0947: ldloc.1
	IL_0948: ldc.i4.0
	IL_0949: ldc.i4.1
	IL_094a: call instance void GamePlayer::SaveGame(bool, bool)
	// goto IL_1777;
	IL_094f: br IL_1777

	// if (gamePlayer.CheatCards)
	IL_0954: ldloc.1
	IL_0955: ldfld bool GamePlayer::CheatCards
	IL_095a: brfalse.s IL_09d9

	// <j>5__4 = 0;
	IL_095c: ldarg.0
	IL_095d: ldc.i4.0
	IL_095e: stfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	// goto IL_09ac;
	IL_0963: br.s IL_09ac

	// if (gamePlayer.PlayerHand.Count < gamePlayer.MaxHandSize)
	IL_0965: ldloc.1
	IL_0966: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_096b: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_0970: ldloc.1
	IL_0971: ldfld int32 GamePlayer::MaxHandSize
	IL_0976: bge.s IL_099c

	// <>2__current = gamePlayer.StartCoroutine(gamePlayer.DrawCard(sort: true));
	IL_0978: ldarg.0
	IL_0979: ldloc.1
	IL_097a: ldloc.1
	IL_097b: ldc.i4.1
	IL_097c: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::DrawCard(bool)
	IL_0981: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0986: stfld object GamePlayer/'<PickCard>d__169'::'<>2__current'
	// <>1__state = 9;
	IL_098b: ldarg.0
	IL_098c: ldc.i4.s 9
	IL_098e: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// return true;
	IL_0993: ldc.i4.1
	IL_0994: ret

	// <>1__state = -1;
	IL_0995: ldarg.0
	IL_0996: ldc.i4.m1
	IL_0997: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'

	// <j>5__4++;
	IL_099c: ldarg.0
	IL_099d: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_09a2: stloc.3
	// if (<j>5__4 < 5)
	IL_09a3: ldarg.0
	IL_09a4: ldloc.3
	IL_09a5: ldc.i4.1
	IL_09a6: add
	IL_09a7: stfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'

	IL_09ac: ldarg.0
	IL_09ad: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_09b2: ldc.i4.5
	IL_09b3: blt.s IL_0965

	// gamePlayer.CheatCards = false;
	IL_09b5: ldloc.1
	IL_09b6: ldc.i4.0
	IL_09b7: stfld bool GamePlayer::CheatCards
	// if (!gamePlayer.TutorialSetup.TutorialActive)
	IL_09bc: ldloc.1
	IL_09bd: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_09c2: ldfld bool TutorialObjects::TutorialActive
	IL_09c7: brtrue IL_1777

	// gamePlayer.SaveGame(GameOver: false, newSave: true);
	IL_09cc: ldloc.1
	IL_09cd: ldc.i4.0
	IL_09ce: ldc.i4.1
	IL_09cf: call instance void GamePlayer::SaveGame(bool, bool)
	// goto IL_1777;
	IL_09d4: br IL_1777

	// if (gamePlayer.CheatRestart)
	IL_09d9: ldloc.1
	IL_09da: ldfld bool GamePlayer::CheatRestart
	IL_09df: brfalse.s IL_09f0

	// gamePlayer.StartCoroutine(gamePlayer.RestartRoom());
	IL_09e1: ldloc.1
	IL_09e2: ldloc.1
	IL_09e3: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::RestartRoom()
	IL_09e8: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_09ed: pop
	// return false;
	IL_09ee: ldc.i4.0
	IL_09ef: ret

	// if (gamePlayer.Stats.ItemEffectToPlay != null)
	IL_09f0: ldloc.1
	IL_09f1: ldfld class PlayerStats GamePlayer::Stats
	IL_09f6: ldfld class Card PlayerStats::ItemEffectToPlay
	IL_09fb: ldnull
	IL_09fc: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0a01: brfalse IL_0c31

	// if (gamePlayer.Stats.ItemEffectToPlay.RestartsRoom && (bool)gamePlayer.RestartRoomPopup)
	IL_0a06: ldloc.1
	IL_0a07: ldfld class PlayerStats GamePlayer::Stats
	IL_0a0c: ldfld class Card PlayerStats::ItemEffectToPlay
	IL_0a11: ldfld bool Card::RestartsRoom
	IL_0a16: brfalse IL_0ab0

	IL_0a1b: ldloc.1
	IL_0a1c: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::RestartRoomPopup
	IL_0a21: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0a26: brfalse IL_0ab0

	// gamePlayer.RestartRoomPopup.SetActive(value: true);
	IL_0a2b: ldloc.1
	IL_0a2c: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::RestartRoomPopup
	IL_0a31: ldc.i4.1
	IL_0a32: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// goto IL_0a51;
	IL_0a37: br.s IL_0a51

	// <>2__current = null;
	IL_0a39: ldarg.0
	IL_0a3a: ldnull
	IL_0a3b: stfld object GamePlayer/'<PickCard>d__169'::'<>2__current'
	// <>1__state = 10;
	IL_0a40: ldarg.0
	IL_0a41: ldc.i4.s 10
	IL_0a43: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// return true;
	IL_0a48: ldc.i4.1
	IL_0a49: ret

	// <>1__state = -1;
	IL_0a4a: ldarg.0
	IL_0a4b: ldc.i4.m1
	IL_0a4c: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'

	// if (gamePlayer.RestartRoomPopup.activeInHierarchy)
	IL_0a51: ldloc.1
	IL_0a52: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::RestartRoomPopup
	IL_0a57: callvirt instance bool [UnityEngine.CoreModule]UnityEngine.GameObject::get_activeInHierarchy()
	IL_0a5c: brtrue.s IL_0a39

	// if (gamePlayer.CheatRestart)
	IL_0a5e: ldloc.1
	IL_0a5f: ldfld bool GamePlayer::CheatRestart
	IL_0a64: brfalse.s IL_0a75

	// gamePlayer.StartCoroutine(gamePlayer.RestartRoom());
	IL_0a66: ldloc.1
	IL_0a67: ldloc.1
	IL_0a68: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::RestartRoom()
	IL_0a6d: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0a72: pop
	// return false;
	IL_0a73: ldc.i4.0
	IL_0a74: ret

	// gamePlayer.CurrentUsedItem.CurrentUses++;
	IL_0a75: ldloc.1
	IL_0a76: ldfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	IL_0a7b: dup
	IL_0a7c: ldfld int32 InGamePassiveEquipment::CurrentUses
	IL_0a81: ldc.i4.1
	IL_0a82: add
	IL_0a83: stfld int32 InGamePassiveEquipment::CurrentUses
	// gamePlayer.Stats.ItemEffectToPlay = null;
	IL_0a88: ldloc.1
	IL_0a89: ldfld class PlayerStats GamePlayer::Stats
	IL_0a8e: ldnull
	IL_0a8f: stfld class Card PlayerStats::ItemEffectToPlay
	// gamePlayer.CurrentUsedItem = null;
	IL_0a94: ldloc.1
	IL_0a95: ldnull
	IL_0a96: stfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	// gamePlayer.Stats.Graphics.UpdateInventory();
	IL_0a9b: ldloc.1
	IL_0a9c: ldfld class PlayerStats GamePlayer::Stats
	IL_0aa1: ldfld class PlayerStatsGraphics PlayerStats::Graphics
	IL_0aa6: callvirt instance void PlayerStatsGraphics::UpdateInventory()
	// goto IL_0c31;
	IL_0aab: br IL_0c31

	// if ((bool)gamePlayer.itemEffectCard && (bool)gamePlayer.itemEffectCard.gameObject)
	IL_0ab0: ldloc.1
	IL_0ab1: ldfld class InGameCard GamePlayer::itemEffectCard
	IL_0ab6: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0abb: brfalse.s IL_0adf

	IL_0abd: ldloc.1
	IL_0abe: ldfld class InGameCard GamePlayer::itemEffectCard
	IL_0ac3: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_0ac8: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0acd: brfalse.s IL_0adf

	// Object.Destroy(gamePlayer.itemEffectCard.gameObject);
	IL_0acf: ldloc.1
	IL_0ad0: ldfld class InGameCard GamePlayer::itemEffectCard
	IL_0ad5: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_0ada: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

	// gamePlayer.itemEffectCard = gamePlayer.Stats.ItemEffectToPlay.SpawnCard(instantiate: true);
	IL_0adf: ldloc.1
	IL_0ae0: ldloc.1
	IL_0ae1: ldfld class PlayerStats GamePlayer::Stats
	IL_0ae6: ldfld class Card PlayerStats::ItemEffectToPlay
	IL_0aeb: ldc.i4.1
	IL_0aec: callvirt instance class InGameCard Card::SpawnCard(bool)
	IL_0af1: stfld class InGameCard GamePlayer::itemEffectCard
	// gamePlayer.itemEffectCard.Graphics.EffectsOriginPos.transform.position = gamePlayer.CurrentUsedItem.transform.position;
	IL_0af6: ldloc.1
	IL_0af7: ldfld class InGameCard GamePlayer::itemEffectCard
	IL_0afc: ldfld class CardGraphics InGameCard::Graphics
	IL_0b01: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform CardGraphics::EffectsOriginPos
	IL_0b06: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_0b0b: ldloc.1
	IL_0b0c: ldfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	IL_0b11: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_0b16: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_0b1b: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// if ((bool)gamePlayer.TextPrefabs.EnemySpecial)
	IL_0b20: ldloc.1
	IL_0b21: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_0b26: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_0b2b: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0b30: brfalse.s IL_0b65

	// gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, gamePlayer.itemEffectCard.Model.InGameName, gamePlayer.PlayedCardPos.position));
	IL_0b32: ldloc.1
	IL_0b33: ldloc.1
	IL_0b34: ldloc.1
	IL_0b35: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_0b3a: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_0b3f: ldloc.1
	IL_0b40: ldfld class InGameCard GamePlayer::itemEffectCard
	IL_0b45: ldfld class Card InGameCard::Model
	IL_0b4a: ldfld string Card::InGameName
	IL_0b4f: ldloc.1
	IL_0b50: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_0b55: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_0b5a: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_0b5f: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0b64: pop

	// <>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayCard(gamePlayer.itemEffectCard, specialUse: true, ignoreChain: false));
	IL_0b65: ldarg.0
	IL_0b66: ldloc.1
	IL_0b67: ldloc.1
	IL_0b68: ldloc.1
	IL_0b69: ldfld class InGameCard GamePlayer::itemEffectCard
	IL_0b6e: ldc.i4.1
	IL_0b6f: ldc.i4.0
	IL_0b70: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayCard(class InGameCard, bool, bool)
	IL_0b75: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0b7a: stfld object GamePlayer/'<PickCard>d__169'::'<>2__current'
	// <>1__state = 11;
	IL_0b7f: ldarg.0
	IL_0b80: ldc.i4.s 11
	IL_0b82: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// return true;
	IL_0b87: ldc.i4.1
	IL_0b88: ret

	// <>1__state = -1;
	IL_0b89: ldarg.0
	IL_0b8a: ldc.i4.m1
	IL_0b8b: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// gamePlayer.Stats.Graphics.UpdateInventory();
	IL_0b90: ldloc.1
	IL_0b91: ldfld class PlayerStats GamePlayer::Stats
	IL_0b96: ldfld class PlayerStatsGraphics PlayerStats::Graphics
	IL_0b9b: callvirt instance void PlayerStatsGraphics::UpdateInventory()
	// if ((bool)gamePlayer.alternateMovedCard && Input.GetMouseButton(0))
	IL_0ba0: ldloc.1
	IL_0ba1: ldfld class InGameCard GamePlayer::alternateMovedCard
	IL_0ba6: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0bab: brfalse.s IL_0c07

	IL_0bad: ldc.i4.0
	IL_0bae: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButton(int32)
	IL_0bb3: brfalse.s IL_0c07

	// gamePlayer.movedCard = gamePlayer.alternateMovedCard;
	IL_0bb5: ldloc.1
	IL_0bb6: ldloc.1
	IL_0bb7: ldfld class InGameCard GamePlayer::alternateMovedCard
	IL_0bbc: stfld class InGameCard GamePlayer::movedCard
	// gamePlayer.movedCardInitialPos = gamePlayer.movedCard.transform.position;
	IL_0bc1: ldloc.1
	IL_0bc2: ldloc.1
	IL_0bc3: ldfld class InGameCard GamePlayer::movedCard
	IL_0bc8: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_0bcd: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_0bd2: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Implicit(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_0bd7: stfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 GamePlayer::movedCardInitialPos
	// gamePlayer.movedCardOffset = gamePlayer.movedCard.transform.position - gamePlayer.Pointer.transform.position;
	IL_0bdc: ldloc.1
	IL_0bdd: ldloc.1
	IL_0bde: ldfld class InGameCard GamePlayer::movedCard
	IL_0be3: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_0be8: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_0bed: ldloc.1
	IL_0bee: ldfld class CardPointer GamePlayer::Pointer
	IL_0bf3: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_0bf8: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_0bfd: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_0c02: stfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::movedCardOffset

	// gamePlayer.alternateMovedCard = null;
	IL_0c07: ldloc.1
	IL_0c08: ldnull
	IL_0c09: stfld class InGameCard GamePlayer::alternateMovedCard
	// gamePlayer.Stats.ItemEffectToPlay = null;
	IL_0c0e: ldloc.1
	IL_0c0f: ldfld class PlayerStats GamePlayer::Stats
	IL_0c14: ldnull
	IL_0c15: stfld class Card PlayerStats::ItemEffectToPlay
	// gamePlayer.CurrentUsedItem = null;
	IL_0c1a: ldloc.1
	IL_0c1b: ldnull
	IL_0c1c: stfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	// gamePlayer.Stats.Graphics.UpdateInventory();
	IL_0c21: ldloc.1
	IL_0c22: ldfld class PlayerStats GamePlayer::Stats
	IL_0c27: ldfld class PlayerStatsGraphics PlayerStats::Graphics
	IL_0c2c: callvirt instance void PlayerStatsGraphics::UpdateInventory()

	// if (Input.GetMouseButtonDown(1) && (!gamePlayer.TutorialSetup.TutorialActive || gamePlayer.TutorialSetup.TutorialStep >= 9) && (bool)gamePlayer.Pointer.SelectedCard)
	IL_0c31: ldc.i4.1
	IL_0c32: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButtonDown(int32)
	IL_0c37: brfalse IL_0e86

	IL_0c3c: ldloc.1
	IL_0c3d: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_0c42: ldfld bool TutorialObjects::TutorialActive
	IL_0c47: brfalse.s IL_0c5b

	// (no C# code)
	IL_0c49: ldloc.1
	IL_0c4a: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_0c4f: ldfld int32 TutorialObjects::TutorialStep
	IL_0c54: ldc.i4.s 9
	IL_0c56: blt IL_0e86

	// if (gamePlayer.Pointer.SelectedCard.Graphics.ReadyToDiscard)
	IL_0c5b: ldloc.1
	IL_0c5c: ldfld class CardPointer GamePlayer::Pointer
	IL_0c61: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_0c66: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0c6b: brfalse IL_0e86

	IL_0c70: ldloc.1
	IL_0c71: ldfld class CardPointer GamePlayer::Pointer
	IL_0c76: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_0c7b: ldfld class CardGraphics InGameCard::Graphics
	IL_0c80: callvirt instance bool CardGraphics::get_ReadyToDiscard()
	IL_0c85: brfalse IL_0e61

	// gamePlayer.movedCard = gamePlayer.Pointer.SelectedCard;
	IL_0c8a: ldloc.1
	IL_0c8b: ldloc.1
	IL_0c8c: ldfld class CardPointer GamePlayer::Pointer
	IL_0c91: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_0c96: stfld class InGameCard GamePlayer::movedCard
	// gamePlayer.CanDoMulligan = false;
	IL_0c9b: ldloc.1
	IL_0c9c: ldc.i4.0
	IL_0c9d: stfld bool GamePlayer::CanDoMulligan
	// gamePlayer.movedCard.Graphics.StartDiscardParticles();
	IL_0ca2: ldloc.1
	IL_0ca3: ldfld class InGameCard GamePlayer::movedCard
	IL_0ca8: ldfld class CardGraphics InGameCard::Graphics
	IL_0cad: callvirt instance void CardGraphics::StartDiscardParticles()
	// if ((bool)gamePlayer.SoundObjects.DiscardCard)
	IL_0cb2: ldloc.1
	IL_0cb3: ldfld class GameSounds GamePlayer::SoundObjects
	IL_0cb8: ldfld class RandomSoundPlay GameSounds::DiscardCard
	IL_0cbd: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0cc2: brfalse.s IL_0cd4

	// gamePlayer.SoundObjects.DiscardCard.PlaySound();
	IL_0cc4: ldloc.1
	IL_0cc5: ldfld class GameSounds GamePlayer::SoundObjects
	IL_0cca: ldfld class RandomSoundPlay GameSounds::DiscardCard
	IL_0ccf: callvirt instance void RandomSoundPlay::PlaySound()

	// <>2__current = gamePlayer.StartCoroutine(CardAnimations.Shrink(gamePlayer.movedCard.Graphics.gameObject, gamePlayer.CardTravellingTime));
	IL_0cd4: ldarg.0
	IL_0cd5: ldloc.1
	IL_0cd6: ldloc.1
	IL_0cd7: ldfld class InGameCard GamePlayer::movedCard
	IL_0cdc: ldfld class CardGraphics InGameCard::Graphics
	IL_0ce1: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_0ce6: ldloc.1
	IL_0ce7: ldfld float32 GamePlayer::CardTravellingTime
	IL_0cec: call class [netstandard]System.Collections.IEnumerator CardAnimations::Shrink(class [UnityEngine.CoreModule]UnityEngine.GameObject, float32)
	IL_0cf1: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0cf6: stfld object GamePlayer/'<PickCard>d__169'::'<>2__current'
	// <>1__state = 12;
	IL_0cfb: ldarg.0
	IL_0cfc: ldc.i4.s 12
	IL_0cfe: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// return true;
	IL_0d03: ldc.i4.1
	IL_0d04: ret

	// <>1__state = -1;
	IL_0d05: ldarg.0
	IL_0d06: ldc.i4.m1
	IL_0d07: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// gamePlayer.movedCard.Graphics.StopDiscardParticles();
	IL_0d0c: ldloc.1
	IL_0d0d: ldfld class InGameCard GamePlayer::movedCard
	IL_0d12: ldfld class CardGraphics InGameCard::Graphics
	IL_0d17: callvirt instance void CardGraphics::StopDiscardParticles()
	// gamePlayer.movedCard.Graphics.CancelDiscard();
	IL_0d1c: ldloc.1
	IL_0d1d: ldfld class InGameCard GamePlayer::movedCard
	IL_0d22: ldfld class CardGraphics InGameCard::Graphics
	IL_0d27: callvirt instance void CardGraphics::CancelDiscard()
	// gamePlayer.PlayerHand.Remove(gamePlayer.movedCard);
	IL_0d2c: ldloc.1
	IL_0d2d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_0d32: ldloc.1
	IL_0d33: ldfld class InGameCard GamePlayer::movedCard
	IL_0d38: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameCard>::Remove(!0)
	IL_0d3d: pop
	// gamePlayer.movedCard.transform.position = gamePlayer.DeckPos.position;
	IL_0d3e: ldloc.1
	IL_0d3f: ldfld class InGameCard GamePlayer::movedCard
	IL_0d44: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_0d49: ldloc.1
	IL_0d4a: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::DeckPos
	IL_0d4f: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_0d54: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// gamePlayer.movedCard.Graphics.gameObject.SetActive(value: false);
	IL_0d59: ldloc.1
	IL_0d5a: ldfld class InGameCard GamePlayer::movedCard
	IL_0d5f: ldfld class CardGraphics InGameCard::Graphics
	IL_0d64: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_0d69: ldc.i4.0
	IL_0d6a: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// gamePlayer.PlayedCards.Add(gamePlayer.movedCard);
	IL_0d6f: ldloc.1
	IL_0d70: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayedCards
	IL_0d75: ldloc.1
	IL_0d76: ldfld class InGameCard GamePlayer::movedCard
	IL_0d7b: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameCard>::Add(!0)
	// if (gamePlayer.PlayerHand.Count > 0)
	IL_0d80: ldloc.1
	IL_0d81: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_0d86: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_0d8b: ldc.i4.0
	IL_0d8c: ble IL_0e58

	// <j>5__4 = 0;
	IL_0d91: ldarg.0
	IL_0d92: ldc.i4.0
	IL_0d93: stfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	// goto IL_0e42;
	IL_0d98: br IL_0e42

	// if (<j>5__4 == gamePlayer.PlayerHand.Count - 1)
	IL_0d9d: ldarg.0
	IL_0d9e: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_0da3: ldloc.1
	IL_0da4: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_0da9: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_0dae: ldc.i4.1
	IL_0daf: sub
	IL_0db0: bne.un.s IL_0dfe

	// <>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.PlayerHand[<j>5__4].gameObject, gamePlayer.CalculateCardPos(<j>5__4), gamePlayer.CardTravellingTime));
	IL_0db2: ldarg.0
	IL_0db3: ldloc.1
	IL_0db4: ldloc.1
	IL_0db5: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_0dba: ldarg.0
	IL_0dbb: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_0dc0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_0dc5: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_0dca: ldloc.1
	IL_0dcb: ldarg.0
	IL_0dcc: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_0dd1: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_0dd6: ldloc.1
	IL_0dd7: ldfld float32 GamePlayer::CardTravellingTime
	IL_0ddc: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_0de1: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0de6: stfld object GamePlayer/'<PickCard>d__169'::'<>2__current'
	// <>1__state = 13;
	IL_0deb: ldarg.0
	IL_0dec: ldc.i4.s 13
	IL_0dee: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// return true;
	IL_0df3: ldc.i4.1
	IL_0df4: ret

	// <>1__state = -1;
	IL_0df5: ldarg.0
	IL_0df6: ldc.i4.m1
	IL_0df7: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// goto IL_0e32;
	IL_0dfc: br.s IL_0e32

	// gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.PlayerHand[<j>5__4].gameObject, gamePlayer.CalculateCardPos(<j>5__4), gamePlayer.CardTravellingTime));
	IL_0dfe: ldloc.1
	IL_0dff: ldloc.1
	IL_0e00: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_0e05: ldarg.0
	IL_0e06: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_0e0b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_0e10: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_0e15: ldloc.1
	IL_0e16: ldarg.0
	IL_0e17: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_0e1c: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_0e21: ldloc.1
	IL_0e22: ldfld float32 GamePlayer::CardTravellingTime
	IL_0e27: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_0e2c: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0e31: pop

	// <j>5__4++;
	IL_0e32: ldarg.0
	IL_0e33: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_0e38: stloc.3
	// if (<j>5__4 < gamePlayer.PlayerHand.Count)
	IL_0e39: ldarg.0
	IL_0e3a: ldloc.3
	IL_0e3b: ldc.i4.1
	IL_0e3c: add
	IL_0e3d: stfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'

	IL_0e42: ldarg.0
	IL_0e43: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_0e48: ldloc.1
	IL_0e49: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_0e4e: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_0e53: blt IL_0d9d

	// gamePlayer.movedCard = null;
	IL_0e58: ldloc.1
	IL_0e59: ldnull
	IL_0e5a: stfld class InGameCard GamePlayer::movedCard
	// goto IL_0e86;
	IL_0e5f: br.s IL_0e86

	// gamePlayer.Pointer.SelectedCard.Graphics.PrepareToDiscard();
	IL_0e61: ldloc.1
	IL_0e62: ldfld class CardPointer GamePlayer::Pointer
	IL_0e67: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_0e6c: ldfld class CardGraphics InGameCard::Graphics
	IL_0e71: callvirt instance void CardGraphics::PrepareToDiscard()
	// gamePlayer.SoundObjects.DrawCard.PlaySound();
	IL_0e76: ldloc.1
	IL_0e77: ldfld class GameSounds GamePlayer::SoundObjects
	IL_0e7c: ldfld class RandomSoundPlay GameSounds::DrawCard
	IL_0e81: callvirt instance void RandomSoundPlay::PlaySound()

	// if (Input.GetMouseButtonDown(0) && (bool)gamePlayer.Pointer.SelectedCard)
	IL_0e86: ldc.i4.0
	IL_0e87: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButtonDown(int32)
	IL_0e8c: brfalse IL_0fad

	IL_0e91: ldloc.1
	IL_0e92: ldfld class CardPointer GamePlayer::Pointer
	IL_0e97: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_0e9c: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0ea1: brfalse IL_0fad

	// if (gamePlayer.TutorialSetup.TutoBoardActive(fromPointer: false))
	IL_0ea6: ldloc.1
	IL_0ea7: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_0eac: ldc.i4.0
	IL_0ead: callvirt instance bool TutorialObjects::TutoBoardActive(bool)
	IL_0eb2: brfalse IL_0f46

	// if (gamePlayer.TutorialSetup.CanGetMovedCard(gamePlayer.PlayerHand.IndexOf(gamePlayer.Pointer.SelectedCard)))
	IL_0eb7: ldloc.1
	IL_0eb8: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_0ebd: ldloc.1
	IL_0ebe: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_0ec3: ldloc.1
	IL_0ec4: ldfld class CardPointer GamePlayer::Pointer
	IL_0ec9: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_0ece: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::IndexOf(!0)
	IL_0ed3: callvirt instance bool TutorialObjects::CanGetMovedCard(int32)
	IL_0ed8: brfalse IL_0fad

	// gamePlayer.movedCard = gamePlayer.Pointer.SelectedCard;
	IL_0edd: ldloc.1
	IL_0ede: ldloc.1
	IL_0edf: ldfld class CardPointer GamePlayer::Pointer
	IL_0ee4: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_0ee9: stfld class InGameCard GamePlayer::movedCard
	// gamePlayer.movedCard.Graphics.CancelDiscard();
	IL_0eee: ldloc.1
	IL_0eef: ldfld class InGameCard GamePlayer::movedCard
	IL_0ef4: ldfld class CardGraphics InGameCard::Graphics
	IL_0ef9: callvirt instance void CardGraphics::CancelDiscard()
	// gamePlayer.movedCardInitialPos = gamePlayer.movedCard.transform.position;
	IL_0efe: ldloc.1
	IL_0eff: ldloc.1
	IL_0f00: ldfld class InGameCard GamePlayer::movedCard
	IL_0f05: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_0f0a: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_0f0f: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Implicit(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_0f14: stfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 GamePlayer::movedCardInitialPos
	// gamePlayer.movedCardOffset = gamePlayer.movedCard.transform.position - gamePlayer.Pointer.transform.position;
	IL_0f19: ldloc.1
	IL_0f1a: ldloc.1
	IL_0f1b: ldfld class InGameCard GamePlayer::movedCard
	IL_0f20: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_0f25: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_0f2a: ldloc.1
	IL_0f2b: ldfld class CardPointer GamePlayer::Pointer
	IL_0f30: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_0f35: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_0f3a: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_0f3f: stfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::movedCardOffset
	// gamePlayer.movedCard = gamePlayer.Pointer.SelectedCard;
	IL_0f44: br.s IL_0fad

	IL_0f46: ldloc.1
	IL_0f47: ldloc.1
	IL_0f48: ldfld class CardPointer GamePlayer::Pointer
	IL_0f4d: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_0f52: stfld class InGameCard GamePlayer::movedCard
	// gamePlayer.movedCard.Graphics.CancelDiscard();
	IL_0f57: ldloc.1
	IL_0f58: ldfld class InGameCard GamePlayer::movedCard
	IL_0f5d: ldfld class CardGraphics InGameCard::Graphics
	IL_0f62: callvirt instance void CardGraphics::CancelDiscard()
	// gamePlayer.movedCardInitialPos = gamePlayer.movedCard.transform.position;
	IL_0f67: ldloc.1
	IL_0f68: ldloc.1
	IL_0f69: ldfld class InGameCard GamePlayer::movedCard
	IL_0f6e: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_0f73: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_0f78: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Implicit(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_0f7d: stfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 GamePlayer::movedCardInitialPos
	// gamePlayer.movedCardOffset = gamePlayer.movedCard.transform.position - gamePlayer.Pointer.transform.position;
	IL_0f82: ldloc.1
	IL_0f83: ldloc.1
	IL_0f84: ldfld class InGameCard GamePlayer::movedCard
	IL_0f89: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_0f8e: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_0f93: ldloc.1
	IL_0f94: ldfld class CardPointer GamePlayer::Pointer
	IL_0f99: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_0f9e: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_0fa3: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_0fa8: stfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::movedCardOffset

	// if ((bool)gamePlayer.movedCard)
	IL_0fad: ldloc.1
	IL_0fae: ldfld class InGameCard GamePlayer::movedCard
	IL_0fb3: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0fb8: brfalse IL_1126

	// gamePlayer.mouseButtonDownTimer += Time.deltaTime;
	IL_0fbd: ldloc.1
	IL_0fbe: ldloc.1
	IL_0fbf: ldfld float32 GamePlayer::mouseButtonDownTimer
	IL_0fc4: call float32 [UnityEngine.CoreModule]UnityEngine.Time::get_deltaTime()
	IL_0fc9: add
	IL_0fca: stfld float32 GamePlayer::mouseButtonDownTimer
	// if (!QuitOnBack.isOnAndroid)
	IL_0fcf: ldsfld bool QuitOnBack::isOnAndroid
	IL_0fd4: brtrue.s IL_1006

	// gamePlayer.movedCard.transform.position = gamePlayer.Pointer.transform.position + gamePlayer.movedCardOffset;
	IL_0fd6: ldloc.1
	IL_0fd7: ldfld class InGameCard GamePlayer::movedCard
	IL_0fdc: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_0fe1: ldloc.1
	IL_0fe2: ldfld class CardPointer GamePlayer::Pointer
	IL_0fe7: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_0fec: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_0ff1: ldloc.1
	IL_0ff2: ldfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::movedCardOffset
	IL_0ff7: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_0ffc: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// else if (gamePlayer.mouseButtonDownTimer >= 0.2f && gamePlayer.movedCard.Graphics.Playable)
	IL_1001: br IL_115f

	IL_1006: ldloc.1
	IL_1007: ldfld float32 GamePlayer::mouseButtonDownTimer
	IL_100c: ldc.r4 0.2
	IL_1011: blt.un IL_115f

	IL_1016: ldloc.1
	IL_1017: ldfld class InGameCard GamePlayer::movedCard
	IL_101c: ldfld class CardGraphics InGameCard::Graphics
	IL_1021: callvirt instance bool CardGraphics::get_Playable()
	IL_1026: brfalse IL_115f

	// TargetTypes targeting = gamePlayer.movedCard.Model.Targeting;
	IL_102b: ldloc.1
	IL_102c: ldfld class InGameCard GamePlayer::movedCard
	IL_1031: ldfld class Card InGameCard::Model
	IL_1036: ldfld valuetype TargetTypes Card::Targeting
	IL_103b: stloc.s 5
	// if (targeting == TargetTypes.OneEnemy || targeting == TargetTypes.AreaOfEffect)
	IL_103d: ldloc.s 5
	IL_103f: ldc.i4.1
	IL_1040: beq.s IL_1047

	IL_1042: ldloc.s 5
	IL_1044: ldc.i4.4
	IL_1045: bne.un.s IL_10ad

	// if ((bool)gamePlayer.SelectTargetText)
	IL_1047: ldloc.1
	IL_1048: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_104d: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1052: brfalse IL_10fe

	// gamePlayer.SelectTargetText.SetActive(value: true);
	IL_1057: ldloc.1
	IL_1058: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_105d: ldc.i4.1
	IL_105e: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// gamePlayer.selectTargetTrueText.text = "Drag to a target";
	IL_1063: ldloc.1
	IL_1064: ldfld class [UnityEngine.UI]UnityEngine.UI.Text GamePlayer::selectTargetTrueText
	IL_1069: ldstr "Drag to a target"
	IL_106e: callvirt instance void [UnityEngine.UI]UnityEngine.UI.Text::set_text(string)
	// if (gamePlayer.movedCardInitialPos.x - gamePlayer.MobilePlayedCardPos.transform.position.x > 0f)
	IL_1073: ldloc.1
	IL_1074: ldflda valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 GamePlayer::movedCardInitialPos
	IL_1079: ldfld float32 [UnityEngine.CoreModule]UnityEngine.Vector2::x
	IL_107e: ldloc.1
	IL_107f: ldfld class [UnityEngine.Physics2DModule]UnityEngine.BoxCollider2D GamePlayer::MobilePlayedCardPos
	IL_1084: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_1089: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_108e: ldfld float32 [UnityEngine.CoreModule]UnityEngine.Vector3::x
	IL_1093: sub
	IL_1094: ldc.r4 0.0
	IL_1099: ble.un.s IL_10a4

	// gamePlayer.AlignDragText(0);
	IL_109b: ldloc.1
	IL_109c: ldc.i4.0
	IL_109d: call instance void GamePlayer::AlignDragText(int32)
	// gamePlayer.AlignDragText(2);
	IL_10a2: br.s IL_10fe

	IL_10a4: ldloc.1
	IL_10a5: ldc.i4.2
	IL_10a6: call instance void GamePlayer::AlignDragText(int32)
	// else if ((bool)gamePlayer.MobileDragUpText)
	IL_10ab: br.s IL_10fe

	IL_10ad: ldloc.1
	IL_10ae: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::MobileDragUpText
	IL_10b3: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_10b8: brfalse.s IL_10fe

	// gamePlayer.MobileDragUpText.SetActive(value: true);
	IL_10ba: ldloc.1
	IL_10bb: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::MobileDragUpText
	IL_10c0: ldc.i4.1
	IL_10c1: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// if (gamePlayer.movedCardInitialPos.x - gamePlayer.MobilePlayedCardPos.transform.position.x > 0f)
	IL_10c6: ldloc.1
	IL_10c7: ldflda valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 GamePlayer::movedCardInitialPos
	IL_10cc: ldfld float32 [UnityEngine.CoreModule]UnityEngine.Vector2::x
	IL_10d1: ldloc.1
	IL_10d2: ldfld class [UnityEngine.Physics2DModule]UnityEngine.BoxCollider2D GamePlayer::MobilePlayedCardPos
	IL_10d7: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_10dc: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_10e1: ldfld float32 [UnityEngine.CoreModule]UnityEngine.Vector3::x
	IL_10e6: sub
	IL_10e7: ldc.r4 0.0
	IL_10ec: ble.un.s IL_10f7

	// gamePlayer.AlignDragText(0);
	IL_10ee: ldloc.1
	IL_10ef: ldc.i4.0
	IL_10f0: call instance void GamePlayer::AlignDragText(int32)
	// gamePlayer.AlignDragText(2);
	IL_10f5: br.s IL_10fe

	IL_10f7: ldloc.1
	IL_10f8: ldc.i4.2
	IL_10f9: call instance void GamePlayer::AlignDragText(int32)

	// if ((bool)gamePlayer.discardHint && !gamePlayer.discardHint.SelectedCard)
	IL_10fe: ldloc.1
	IL_10ff: ldfld class DiscardHint GamePlayer::discardHint
	IL_1104: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1109: brfalse.s IL_115f

	IL_110b: ldloc.1
	IL_110c: ldfld class DiscardHint GamePlayer::discardHint
	IL_1111: callvirt instance bool DiscardHint::get_SelectedCard()
	IL_1116: brtrue.s IL_115f

	// gamePlayer.discardHint.SelectedCard = true;
	IL_1118: ldloc.1
	IL_1119: ldfld class DiscardHint GamePlayer::discardHint
	IL_111e: ldc.i4.1
	IL_111f: callvirt instance void DiscardHint::set_SelectedCard(bool)
	// else if (QuitOnBack.isOnAndroid)
	IL_1124: br.s IL_115f

	IL_1126: ldsfld bool QuitOnBack::isOnAndroid
	IL_112b: brfalse.s IL_115f

	// if ((bool)gamePlayer.SelectTargetText)
	IL_112d: ldloc.1
	IL_112e: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_1133: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1138: brfalse.s IL_1146

	// gamePlayer.SelectTargetText.SetActive(value: false);
	IL_113a: ldloc.1
	IL_113b: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_1140: ldc.i4.0
	IL_1141: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)

	// if ((bool)gamePlayer.MobileDragUpText)
	IL_1146: ldloc.1
	IL_1147: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::MobileDragUpText
	IL_114c: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1151: brfalse.s IL_115f

	// gamePlayer.MobileDragUpText.SetActive(value: false);
	IL_1153: ldloc.1
	IL_1154: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::MobileDragUpText
	IL_1159: ldc.i4.0
	IL_115a: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)

	// if (Input.GetMouseButtonUp(0) && (bool)gamePlayer.movedCard)
	IL_115f: ldc.i4.0
	IL_1160: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButtonUp(int32)
	IL_1165: brfalse IL_175f

	IL_116a: ldloc.1
	IL_116b: ldfld class InGameCard GamePlayer::movedCard
	IL_1170: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1175: brfalse IL_175f

	// if (Vector2.SqrMagnitude(gamePlayer.movedCardInitialPos - (Vector2)gamePlayer.movedCard.transform.position) <= 0.09f && gamePlayer.mouseButtonDownTimer <= 0.3f)
	IL_117a: ldloc.1
	IL_117b: ldfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 GamePlayer::movedCardInitialPos
	IL_1180: ldloc.1
	IL_1181: ldfld class InGameCard GamePlayer::movedCard
	IL_1186: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_118b: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_1190: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Implicit(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_1195: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector2, valuetype [UnityEngine.CoreModule]UnityEngine.Vector2)
	IL_119a: call float32 [UnityEngine.CoreModule]UnityEngine.Vector2::SqrMagnitude(valuetype [UnityEngine.CoreModule]UnityEngine.Vector2)
	IL_119f: ldc.r4 0.09
	IL_11a4: bgt.un IL_12ae

	IL_11a9: ldloc.1
	IL_11aa: ldfld float32 GamePlayer::mouseButtonDownTimer
	IL_11af: ldc.r4 0.3
	IL_11b4: bgt.un IL_12ae

	// if (gamePlayer.movedCard.Model.PlayedAt != PlayMoments.OnDefense && gamePlayer.CanAffordCard(gamePlayer.movedCard))
	IL_11b9: ldloc.1
	IL_11ba: ldfld class InGameCard GamePlayer::movedCard
	IL_11bf: ldfld class Card InGameCard::Model
	IL_11c4: ldfld valuetype PlayMoments Card::PlayedAt
	IL_11c9: ldc.i4.1
	IL_11ca: beq.s IL_120a

	IL_11cc: ldloc.1
	IL_11cd: ldloc.1
	IL_11ce: ldfld class InGameCard GamePlayer::movedCard
	IL_11d3: call instance bool GamePlayer::CanAffordCard(class InGameCard)
	IL_11d8: brfalse.s IL_120a

	// <>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayCard(gamePlayer.movedCard, specialUse: false, ignoreChain: false));
	IL_11da: ldarg.0
	IL_11db: ldloc.1
	IL_11dc: ldloc.1
	IL_11dd: ldloc.1
	IL_11de: ldfld class InGameCard GamePlayer::movedCard
	IL_11e3: ldc.i4.0
	IL_11e4: ldc.i4.0
	IL_11e5: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayCard(class InGameCard, bool, bool)
	IL_11ea: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_11ef: stfld object GamePlayer/'<PickCard>d__169'::'<>2__current'
	// <>1__state = 14;
	IL_11f4: ldarg.0
	IL_11f5: ldc.i4.s 14
	IL_11f7: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// return true;
	IL_11fc: ldc.i4.1
	IL_11fd: ret

	// <>1__state = -1;
	IL_11fe: ldarg.0
	IL_11ff: ldc.i4.m1
	IL_1200: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// goto IL_16dd;
	IL_1205: br IL_16dd

	// if (gamePlayer.movedCard.Model.PlayedAt == PlayMoments.OnDefense)
	IL_120a: ldloc.1
	IL_120b: ldfld class InGameCard GamePlayer::movedCard
	IL_1210: ldfld class Card InGameCard::Model
	IL_1215: ldfld valuetype PlayMoments Card::PlayedAt
	IL_121a: ldc.i4.1
	IL_121b: bne.un.s IL_124c

	// gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.NotEnoughStat, "Defensive card", gamePlayer.movedCard.Graphics.EffectsOriginPos));
	IL_121d: ldloc.1
	IL_121e: ldloc.1
	IL_121f: ldloc.1
	IL_1220: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_1225: ldfld class AnimatedText TextObjects::NotEnoughStat
	IL_122a: ldstr "Defensive card"
	IL_122f: ldloc.1
	IL_1230: ldfld class InGameCard GamePlayer::movedCard
	IL_1235: ldfld class CardGraphics InGameCard::Graphics
	IL_123a: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform CardGraphics::EffectsOriginPos
	IL_123f: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, class [UnityEngine.CoreModule]UnityEngine.Transform)
	IL_1244: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_1249: pop
	// gamePlayer.StartCoroutine(gamePlayer.DisplayShortages(gamePlayer.movedCard));
	IL_124a: br.s IL_125f

	IL_124c: ldloc.1
	IL_124d: ldloc.1
	IL_124e: ldloc.1
	IL_124f: ldfld class InGameCard GamePlayer::movedCard
	IL_1254: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::DisplayShortages(class InGameCard)
	IL_1259: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_125e: pop

	// <>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.movedCard.gameObject, gamePlayer.CalculateCardPos(gamePlayer.PlayerHand.IndexOf(gamePlayer.movedCard)), gamePlayer.CardTravellingTime));
	IL_125f: ldarg.0
	IL_1260: ldloc.1
	IL_1261: ldloc.1
	IL_1262: ldfld class InGameCard GamePlayer::movedCard
	IL_1267: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_126c: ldloc.1
	IL_126d: ldloc.1
	IL_126e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_1273: ldloc.1
	IL_1274: ldfld class InGameCard GamePlayer::movedCard
	IL_1279: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::IndexOf(!0)
	IL_127e: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_1283: ldloc.1
	IL_1284: ldfld float32 GamePlayer::CardTravellingTime
	IL_1289: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_128e: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_1293: stfld object GamePlayer/'<PickCard>d__169'::'<>2__current'
	// <>1__state = 15;
	IL_1298: ldarg.0
	IL_1299: ldc.i4.s 15
	IL_129b: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// return true;
	IL_12a0: ldc.i4.1
	IL_12a1: ret

	// <>1__state = -1;
	IL_12a2: ldarg.0
	IL_12a3: ldc.i4.m1
	IL_12a4: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// goto IL_16dd;
	IL_12a9: br IL_16dd

	// if (gamePlayer.PlayedCardPos.GetComponent<BoxCollider2D>().OverlapPoint(gamePlayer.movedCard.transform.position) || (bool)gamePlayer.Pointer.SelectedEnemy || (QuitOnBack.isOnAndroid && gamePlayer.MobilePlayedCardPos.OverlapPoint(gamePlayer.Pointer.transform.position) && gamePlayer.MobileDragUpText.activeInHierarchy))
	IL_12ae: ldloc.1
	IL_12af: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_12b4: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.Component::GetComponent<class [UnityEngine.Physics2DModule]UnityEngine.BoxCollider2D>()
	IL_12b9: ldloc.1
	IL_12ba: ldfld class InGameCard GamePlayer::movedCard
	IL_12bf: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_12c4: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_12c9: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Implicit(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_12ce: callvirt instance bool [UnityEngine.Physics2DModule]UnityEngine.Collider2D::OverlapPoint(valuetype [UnityEngine.CoreModule]UnityEngine.Vector2)
	IL_12d3: brtrue.s IL_1326

	IL_12d5: ldloc.1
	IL_12d6: ldfld class CardPointer GamePlayer::Pointer
	IL_12db: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_12e0: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_12e5: brtrue.s IL_1326

	// (no C# code)
	IL_12e7: ldsfld bool QuitOnBack::isOnAndroid
	IL_12ec: brfalse IL_1442

	IL_12f1: ldloc.1
	IL_12f2: ldfld class [UnityEngine.Physics2DModule]UnityEngine.BoxCollider2D GamePlayer::MobilePlayedCardPos
	IL_12f7: ldloc.1
	IL_12f8: ldfld class CardPointer GamePlayer::Pointer
	IL_12fd: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_1302: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_1307: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Implicit(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_130c: callvirt instance bool [UnityEngine.Physics2DModule]UnityEngine.Collider2D::OverlapPoint(valuetype [UnityEngine.CoreModule]UnityEngine.Vector2)
	IL_1311: brfalse IL_1442

	// if (gamePlayer.movedCard.Model.PlayedAt != PlayMoments.OnDefense && gamePlayer.CanAffordCard(gamePlayer.movedCard))
	IL_1316: ldloc.1
	IL_1317: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::MobileDragUpText
	IL_131c: callvirt instance bool [UnityEngine.CoreModule]UnityEngine.GameObject::get_activeInHierarchy()
	IL_1321: brfalse IL_1442

	IL_1326: ldloc.1
	IL_1327: ldfld class InGameCard GamePlayer::movedCard
	IL_132c: ldfld class Card InGameCard::Model
	IL_1331: ldfld valuetype PlayMoments Card::PlayedAt
	IL_1336: ldc.i4.1
	IL_1337: beq.s IL_139e

	IL_1339: ldloc.1
	IL_133a: ldloc.1
	IL_133b: ldfld class InGameCard GamePlayer::movedCard
	IL_1340: call instance bool GamePlayer::CanAffordCard(class InGameCard)
	IL_1345: brfalse.s IL_139e

	// if ((bool)gamePlayer.Pointer.SelectedEnemy && QuitOnBack.isOnAndroid)
	IL_1347: ldloc.1
	IL_1348: ldfld class CardPointer GamePlayer::Pointer
	IL_134d: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_1352: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1357: brfalse.s IL_1367

	IL_1359: ldsfld bool QuitOnBack::isOnAndroid
	IL_135e: brfalse.s IL_1367

	// gamePlayer.draggedOnEnemy = true;
	IL_1360: ldloc.1
	IL_1361: ldc.i4.1
	IL_1362: stfld bool GamePlayer::draggedOnEnemy

	// <>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayCard(gamePlayer.movedCard, specialUse: false, ignoreChain: false));
	IL_1367: ldarg.0
	IL_1368: ldloc.1
	IL_1369: ldloc.1
	IL_136a: ldloc.1
	IL_136b: ldfld class InGameCard GamePlayer::movedCard
	IL_1370: ldc.i4.0
	IL_1371: ldc.i4.0
	IL_1372: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayCard(class InGameCard, bool, bool)
	IL_1377: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_137c: stfld object GamePlayer/'<PickCard>d__169'::'<>2__current'
	// <>1__state = 16;
	IL_1381: ldarg.0
	IL_1382: ldc.i4.s 16
	IL_1384: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// return true;
	IL_1389: ldc.i4.1
	IL_138a: ret

	// <>1__state = -1;
	IL_138b: ldarg.0
	IL_138c: ldc.i4.m1
	IL_138d: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// gamePlayer.draggedOnEnemy = false;
	IL_1392: ldloc.1
	IL_1393: ldc.i4.0
	IL_1394: stfld bool GamePlayer::draggedOnEnemy
	// goto IL_16dd;
	IL_1399: br IL_16dd

	// if (gamePlayer.movedCard.Model.PlayedAt == PlayMoments.OnDefense)
	IL_139e: ldloc.1
	IL_139f: ldfld class InGameCard GamePlayer::movedCard
	IL_13a4: ldfld class Card InGameCard::Model
	IL_13a9: ldfld valuetype PlayMoments Card::PlayedAt
	IL_13ae: ldc.i4.1
	IL_13af: bne.un.s IL_13e0

	// gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.NotEnoughStat, "Defensive card", gamePlayer.movedCard.Graphics.EffectsOriginPos));
	IL_13b1: ldloc.1
	IL_13b2: ldloc.1
	IL_13b3: ldloc.1
	IL_13b4: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_13b9: ldfld class AnimatedText TextObjects::NotEnoughStat
	IL_13be: ldstr "Defensive card"
	IL_13c3: ldloc.1
	IL_13c4: ldfld class InGameCard GamePlayer::movedCard
	IL_13c9: ldfld class CardGraphics InGameCard::Graphics
	IL_13ce: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform CardGraphics::EffectsOriginPos
	IL_13d3: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, class [UnityEngine.CoreModule]UnityEngine.Transform)
	IL_13d8: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_13dd: pop
	// gamePlayer.StartCoroutine(gamePlayer.DisplayShortages(gamePlayer.movedCard));
	IL_13de: br.s IL_13f3

	IL_13e0: ldloc.1
	IL_13e1: ldloc.1
	IL_13e2: ldloc.1
	IL_13e3: ldfld class InGameCard GamePlayer::movedCard
	IL_13e8: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::DisplayShortages(class InGameCard)
	IL_13ed: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_13f2: pop

	// <>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.movedCard.gameObject, gamePlayer.CalculateCardPos(gamePlayer.PlayerHand.IndexOf(gamePlayer.movedCard)), gamePlayer.CardTravellingTime));
	IL_13f3: ldarg.0
	IL_13f4: ldloc.1
	IL_13f5: ldloc.1
	IL_13f6: ldfld class InGameCard GamePlayer::movedCard
	IL_13fb: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_1400: ldloc.1
	IL_1401: ldloc.1
	IL_1402: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_1407: ldloc.1
	IL_1408: ldfld class InGameCard GamePlayer::movedCard
	IL_140d: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::IndexOf(!0)
	IL_1412: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_1417: ldloc.1
	IL_1418: ldfld float32 GamePlayer::CardTravellingTime
	IL_141d: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_1422: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_1427: stfld object GamePlayer/'<PickCard>d__169'::'<>2__current'
	// <>1__state = 17;
	IL_142c: ldarg.0
	IL_142d: ldc.i4.s 17
	IL_142f: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// return true;
	IL_1434: ldc.i4.1
	IL_1435: ret

	// <>1__state = -1;
	IL_1436: ldarg.0
	IL_1437: ldc.i4.m1
	IL_1438: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// goto IL_16dd;
	IL_143d: br IL_16dd

	// if ((gamePlayer.DiscardCardPos.GetComponent<BoxCollider2D>().OverlapPoint(gamePlayer.movedCard.transform.position) || (QuitOnBack.isOnAndroid && gamePlayer.DiscardCardPos.GetComponent<BoxCollider2D>().OverlapPoint(gamePlayer.Pointer.transform.position))) && (!gamePlayer.TutorialSetup.TutorialActive || gamePlayer.TutorialSetup.TutorialStep >= 9))
	IL_1442: ldloc.1
	IL_1443: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::DiscardCardPos
	IL_1448: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.Component::GetComponent<class [UnityEngine.Physics2DModule]UnityEngine.BoxCollider2D>()
	IL_144d: ldloc.1
	IL_144e: ldfld class InGameCard GamePlayer::movedCard
	IL_1453: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_1458: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_145d: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Implicit(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_1462: callvirt instance bool [UnityEngine.Physics2DModule]UnityEngine.Collider2D::OverlapPoint(valuetype [UnityEngine.CoreModule]UnityEngine.Vector2)
	IL_1467: brtrue.s IL_149d

	IL_1469: ldsfld bool QuitOnBack::isOnAndroid
	IL_146e: brfalse IL_1693

	// (no C# code)
	IL_1473: ldloc.1
	IL_1474: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::DiscardCardPos
	IL_1479: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.Component::GetComponent<class [UnityEngine.Physics2DModule]UnityEngine.BoxCollider2D>()
	IL_147e: ldloc.1
	IL_147f: ldfld class CardPointer GamePlayer::Pointer
	IL_1484: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_1489: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_148e: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Implicit(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_1493: callvirt instance bool [UnityEngine.Physics2DModule]UnityEngine.Collider2D::OverlapPoint(valuetype [UnityEngine.CoreModule]UnityEngine.Vector2)
	IL_1498: brfalse IL_1693

	IL_149d: ldloc.1
	IL_149e: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_14a3: ldfld bool TutorialObjects::TutorialActive
	IL_14a8: brfalse.s IL_14bc

	// gamePlayer.CanDoMulligan = false;
	IL_14aa: ldloc.1
	IL_14ab: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_14b0: ldfld int32 TutorialObjects::TutorialStep
	IL_14b5: ldc.i4.s 9
	IL_14b7: blt IL_1693

	IL_14bc: ldloc.1
	IL_14bd: ldc.i4.0
	IL_14be: stfld bool GamePlayer::CanDoMulligan
	// gamePlayer.movedCard.Graphics.StartDiscardParticles();
	IL_14c3: ldloc.1
	IL_14c4: ldfld class InGameCard GamePlayer::movedCard
	IL_14c9: ldfld class CardGraphics InGameCard::Graphics
	IL_14ce: callvirt instance void CardGraphics::StartDiscardParticles()
	// gamePlayer.StartCoroutine(CardAnimations.Shrink(gamePlayer.movedCard.Graphics.gameObject, gamePlayer.CardTravellingTime));
	IL_14d3: ldloc.1
	IL_14d4: ldloc.1
	IL_14d5: ldfld class InGameCard GamePlayer::movedCard
	IL_14da: ldfld class CardGraphics InGameCard::Graphics
	IL_14df: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_14e4: ldloc.1
	IL_14e5: ldfld float32 GamePlayer::CardTravellingTime
	IL_14ea: call class [netstandard]System.Collections.IEnumerator CardAnimations::Shrink(class [UnityEngine.CoreModule]UnityEngine.GameObject, float32)
	IL_14ef: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_14f4: pop
	// if ((bool)gamePlayer.SoundObjects.DiscardCard)
	IL_14f5: ldloc.1
	IL_14f6: ldfld class GameSounds GamePlayer::SoundObjects
	IL_14fb: ldfld class RandomSoundPlay GameSounds::DiscardCard
	IL_1500: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1505: brfalse.s IL_1517

	// gamePlayer.SoundObjects.DiscardCard.PlaySound();
	IL_1507: ldloc.1
	IL_1508: ldfld class GameSounds GamePlayer::SoundObjects
	IL_150d: ldfld class RandomSoundPlay GameSounds::DiscardCard
	IL_1512: callvirt instance void RandomSoundPlay::PlaySound()

	// <>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.movedCard.gameObject, gamePlayer.DiscardCardPos.position, gamePlayer.CardTravellingTime));
	IL_1517: ldarg.0
	IL_1518: ldloc.1
	IL_1519: ldloc.1
	IL_151a: ldfld class InGameCard GamePlayer::movedCard
	IL_151f: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_1524: ldloc.1
	IL_1525: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::DiscardCardPos
	IL_152a: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_152f: ldloc.1
	IL_1530: ldfld float32 GamePlayer::CardTravellingTime
	IL_1535: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_153a: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_153f: stfld object GamePlayer/'<PickCard>d__169'::'<>2__current'
	// <>1__state = 18;
	IL_1544: ldarg.0
	IL_1545: ldc.i4.s 18
	IL_1547: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// return true;
	IL_154c: ldc.i4.1
	IL_154d: ret

	// <>1__state = -1;
	IL_154e: ldarg.0
	IL_154f: ldc.i4.m1
	IL_1550: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// gamePlayer.movedCard.Graphics.StopDiscardParticles();
	IL_1555: ldloc.1
	IL_1556: ldfld class InGameCard GamePlayer::movedCard
	IL_155b: ldfld class CardGraphics InGameCard::Graphics
	IL_1560: callvirt instance void CardGraphics::StopDiscardParticles()
	// gamePlayer.PlayerHand.Remove(gamePlayer.movedCard);
	IL_1565: ldloc.1
	IL_1566: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_156b: ldloc.1
	IL_156c: ldfld class InGameCard GamePlayer::movedCard
	IL_1571: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameCard>::Remove(!0)
	IL_1576: pop
	// gamePlayer.movedCard.transform.position = gamePlayer.DeckPos.position;
	IL_1577: ldloc.1
	IL_1578: ldfld class InGameCard GamePlayer::movedCard
	IL_157d: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_1582: ldloc.1
	IL_1583: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::DeckPos
	IL_1588: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_158d: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// gamePlayer.movedCard.Graphics.gameObject.SetActive(value: false);
	IL_1592: ldloc.1
	IL_1593: ldfld class InGameCard GamePlayer::movedCard
	IL_1598: ldfld class CardGraphics InGameCard::Graphics
	IL_159d: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_15a2: ldc.i4.0
	IL_15a3: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// gamePlayer.PlayedCards.Add(gamePlayer.movedCard);
	IL_15a8: ldloc.1
	IL_15a9: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayedCards
	IL_15ae: ldloc.1
	IL_15af: ldfld class InGameCard GamePlayer::movedCard
	IL_15b4: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameCard>::Add(!0)
	// if (gamePlayer.PlayerHand.Count > 0)
	IL_15b9: ldloc.1
	IL_15ba: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_15bf: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_15c4: ldc.i4.0
	IL_15c5: ble IL_16dd

	// <j>5__4 = 0;
	IL_15ca: ldarg.0
	IL_15cb: ldc.i4.0
	IL_15cc: stfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	// goto IL_167b;
	IL_15d1: br IL_167b

	// if (<j>5__4 == gamePlayer.PlayerHand.Count - 1)
	IL_15d6: ldarg.0
	IL_15d7: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_15dc: ldloc.1
	IL_15dd: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_15e2: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_15e7: ldc.i4.1
	IL_15e8: sub
	IL_15e9: bne.un.s IL_1637

	// <>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.PlayerHand[<j>5__4].gameObject, gamePlayer.CalculateCardPos(<j>5__4), gamePlayer.CardTravellingTime));
	IL_15eb: ldarg.0
	IL_15ec: ldloc.1
	IL_15ed: ldloc.1
	IL_15ee: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_15f3: ldarg.0
	IL_15f4: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_15f9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_15fe: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_1603: ldloc.1
	IL_1604: ldarg.0
	IL_1605: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_160a: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_160f: ldloc.1
	IL_1610: ldfld float32 GamePlayer::CardTravellingTime
	IL_1615: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_161a: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_161f: stfld object GamePlayer/'<PickCard>d__169'::'<>2__current'
	// <>1__state = 19;
	IL_1624: ldarg.0
	IL_1625: ldc.i4.s 19
	IL_1627: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// return true;
	IL_162c: ldc.i4.1
	IL_162d: ret

	// <>1__state = -1;
	IL_162e: ldarg.0
	IL_162f: ldc.i4.m1
	IL_1630: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// goto IL_166b;
	IL_1635: br.s IL_166b

	// gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.PlayerHand[<j>5__4].gameObject, gamePlayer.CalculateCardPos(<j>5__4), gamePlayer.CardTravellingTime));
	IL_1637: ldloc.1
	IL_1638: ldloc.1
	IL_1639: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_163e: ldarg.0
	IL_163f: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_1644: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_1649: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_164e: ldloc.1
	IL_164f: ldarg.0
	IL_1650: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_1655: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_165a: ldloc.1
	IL_165b: ldfld float32 GamePlayer::CardTravellingTime
	IL_1660: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_1665: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_166a: pop

	// <j>5__4++;
	IL_166b: ldarg.0
	IL_166c: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_1671: stloc.3
	// if (<j>5__4 < gamePlayer.PlayerHand.Count)
	IL_1672: ldarg.0
	IL_1673: ldloc.3
	IL_1674: ldc.i4.1
	IL_1675: add
	IL_1676: stfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'

	IL_167b: ldarg.0
	IL_167c: ldfld int32 GamePlayer/'<PickCard>d__169'::'<j>5__4'
	IL_1681: ldloc.1
	IL_1682: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_1687: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_168c: blt IL_15d6

	// goto IL_16dd;
	IL_1691: br.s IL_16dd

	// <>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.movedCard.gameObject, gamePlayer.CalculateCardPos(gamePlayer.PlayerHand.IndexOf(gamePlayer.movedCard)), gamePlayer.CardTravellingTime));
	IL_1693: ldarg.0
	IL_1694: ldloc.1
	IL_1695: ldloc.1
	IL_1696: ldfld class InGameCard GamePlayer::movedCard
	IL_169b: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_16a0: ldloc.1
	IL_16a1: ldloc.1
	IL_16a2: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_16a7: ldloc.1
	IL_16a8: ldfld class InGameCard GamePlayer::movedCard
	IL_16ad: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::IndexOf(!0)
	IL_16b2: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_16b7: ldloc.1
	IL_16b8: ldfld float32 GamePlayer::CardTravellingTime
	IL_16bd: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_16c2: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_16c7: stfld object GamePlayer/'<PickCard>d__169'::'<>2__current'
	// <>1__state = 20;
	IL_16cc: ldarg.0
	IL_16cd: ldc.i4.s 20
	IL_16cf: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// return true;
	IL_16d4: ldc.i4.1
	IL_16d5: ret

	// <>1__state = -1;
	IL_16d6: ldarg.0
	IL_16d7: ldc.i4.m1
	IL_16d8: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'

	// if ((bool)gamePlayer.alternateMovedCard && Input.GetMouseButton(0))
	IL_16dd: ldloc.1
	IL_16de: ldfld class InGameCard GamePlayer::alternateMovedCard
	IL_16e3: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_16e8: brfalse.s IL_1746

	IL_16ea: ldc.i4.0
	IL_16eb: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButton(int32)
	IL_16f0: brfalse.s IL_1746

	// gamePlayer.movedCard = gamePlayer.alternateMovedCard;
	IL_16f2: ldloc.1
	IL_16f3: ldloc.1
	IL_16f4: ldfld class InGameCard GamePlayer::alternateMovedCard
	IL_16f9: stfld class InGameCard GamePlayer::movedCard
	// gamePlayer.movedCardInitialPos = gamePlayer.movedCard.transform.position;
	IL_16fe: ldloc.1
	IL_16ff: ldloc.1
	IL_1700: ldfld class InGameCard GamePlayer::movedCard
	IL_1705: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_170a: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_170f: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Implicit(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_1714: stfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 GamePlayer::movedCardInitialPos
	// gamePlayer.movedCardOffset = gamePlayer.movedCard.transform.position - gamePlayer.Pointer.transform.position;
	IL_1719: ldloc.1
	IL_171a: ldloc.1
	IL_171b: ldfld class InGameCard GamePlayer::movedCard
	IL_1720: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_1725: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_172a: ldloc.1
	IL_172b: ldfld class CardPointer GamePlayer::Pointer
	IL_1730: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_1735: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_173a: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_173f: stfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::movedCardOffset
	// gamePlayer.movedCard = null;
	IL_1744: br.s IL_174d

	IL_1746: ldloc.1
	IL_1747: ldnull
	IL_1748: stfld class InGameCard GamePlayer::movedCard

	// gamePlayer.alternateMovedCard = null;
	IL_174d: ldloc.1
	IL_174e: ldnull
	IL_174f: stfld class InGameCard GamePlayer::alternateMovedCard
	// gamePlayer.mouseButtonDownTimer = 0f;
	IL_1754: ldloc.1
	IL_1755: ldc.r4 0.0
	IL_175a: stfld float32 GamePlayer::mouseButtonDownTimer

	// <>2__current = null;
	IL_175f: ldarg.0
	IL_1760: ldnull
	IL_1761: stfld object GamePlayer/'<PickCard>d__169'::'<>2__current'
	// <>1__state = 21;
	IL_1766: ldarg.0
	IL_1767: ldc.i4.s 21
	IL_1769: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'
	// return true;
	IL_176e: ldc.i4.1
	IL_176f: ret

	// <>1__state = -1;
	IL_1770: ldarg.0
	IL_1771: ldc.i4.m1
	IL_1772: stfld int32 GamePlayer/'<PickCard>d__169'::'<>1__state'

	// if (gamePlayer.CurrentStage != GameStage.EnemyTurn)
	IL_1777: ldloc.1
	IL_1778: ldfld valuetype GameStage GamePlayer::CurrentStage
	IL_177d: ldc.i4.4
	IL_177e: bne.un IL_00a7

	// gamePlayer.Pointer.SetCardsActive(cardsActive: false);
	IL_1783: ldloc.1
	IL_1784: ldfld class CardPointer GamePlayer::Pointer
	IL_1789: ldc.i4.0
	IL_178a: callvirt instance void CardPointer::SetCardsActive(bool)
	// gamePlayer.Pointer.SetEnemiesActive(enemiesActive: false);
	IL_178f: ldloc.1
	IL_1790: ldfld class CardPointer GamePlayer::Pointer
	IL_1795: ldc.i4.0
	IL_1796: callvirt instance void CardPointer::SetEnemiesActive(bool)
	// gamePlayer.LastPlayedCard = null;
	IL_179b: ldloc.1
	IL_179c: ldnull
	IL_179d: stfld class Card GamePlayer::LastPlayedCard
	// if (gamePlayer.ChainCount > 0)
	IL_17a2: ldloc.1
	IL_17a3: ldfld int32 GamePlayer::ChainCount
	IL_17a8: ldc.i4.0
	IL_17a9: ble.s IL_17dd

	// if (!gamePlayer.TutorialSetup.TutorialActive && !gamePlayer.TrainingParams)
	IL_17ab: ldloc.1
	IL_17ac: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_17b1: ldfld bool TutorialObjects::TutorialActive
	IL_17b6: brtrue.s IL_17d6

	IL_17b8: ldloc.1
	IL_17b9: ldfld class TrainingProgram GamePlayer::TrainingParams
	IL_17be: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_17c3: brtrue.s IL_17d6

	// KartridgeStatsManager.SubmitStat("LongestChainPlayed", gamePlayer.ChainCount);
	IL_17c5: ldstr "LongestChainPlayed"
	IL_17ca: ldloc.1
	IL_17cb: ldfld int32 GamePlayer::ChainCount
	IL_17d0: conv.i8
	IL_17d1: call void KartridgeStatsManager::SubmitStat(string, int64)

	// gamePlayer.ChainCount = 0;
	IL_17d6: ldloc.1
	IL_17d7: ldc.i4.0
	IL_17d8: stfld int32 GamePlayer::ChainCount

	// gamePlayer.SecondToLastPlayedCard = null;
	IL_17dd: ldloc.1
	IL_17de: ldnull
	IL_17df: stfld class Card GamePlayer::SecondToLastPlayedCard
	// gamePlayer.StartCoroutine(gamePlayer.EnemyTurn(ambushTurn: false));
	IL_17e4: ldloc.1
	IL_17e5: ldloc.1
	IL_17e6: ldc.i4.0
	IL_17e7: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::EnemyTurn(bool)
	IL_17ec: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_17f1: pop
	// return false;
	IL_17f2: ldc.i4.0
	IL_17f3: ret
} // end of method '<PickCard>d__169'::MoveNext
