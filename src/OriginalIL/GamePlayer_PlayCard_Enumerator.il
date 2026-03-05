.method private final hidebysig newslot virtual 
	instance bool MoveNext () cil managed 
{
	.override method instance bool [netstandard]System.Collections.IEnumerator::MoveNext()
	// Method begins at RVA 0x66030
	// Header size: 12
	// Code size: 43989 (0xabd5)
	.maxstack 10
	.locals init (
		[0] int32,
		[1] class GamePlayer,
		[2] class SpecialEffectsGraphics,
		[3] int32,
		[4] int32,
		[5] int32,
		[6] valuetype TargetTypes,
		[7] class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>,
		[8] int32,
		[9] int32,
		[10] class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>,
		[11] int32,
		[12] int32,
		[13] int32,
		[14] int32,
		[15] int32,
		[16] int32,
		[17] int32,
		[18] int32,
		[19] int32,
		[20] int32,
		[21] int32,
		[22] int32,
		[23] int32,
		[24] int32,
		[25] int32,
		[26] int32,
		[27] int32,
		[28] int32,
		[29] int32,
		[30] int32,
		[31] int32,
		[32] int32,
		[33] bool,
		[34] int32,
		[35] int32,
		[36] int32,
		[37] bool,
		[38] int32,
		[39] int32,
		[40] int32,
		[41] int32,
		[42] int32,
		[43] int32,
		[44] int32,
		[45] int32,
		[46] int32,
		[47] int32,
		[48] int32,
		[49] int32,
		[50] bool,
		[51] int32,
		[52] class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>,
		[53] valuetype SecondaryTargetTypes,
		[54] int32,
		[55] int32,
		[56] int32,
		[57] int32,
		[58] int32,
		[59] bool,
		[60] int32,
		[61] int32,
		[62] bool,
		[63] int32,
		[64] bool,
		[65] int32,
		[66] int32,
		[67] int32,
		[68] int32,
		[69] int32,
		[70] int32,
		[71] int32,
		[72] int32,
		[73] int32,
		[74] int32,
		[75] int32,
		[76] int32,
		[77] int32,
		[78] class [netstandard]System.Collections.Generic.List`1<class InGameCard>,
		[79] int32,
		[80] int32,
		[81] int32,
		[82] int32,
		[83] int32,
		[84] int32,
		[85] int32,
		[86] int32,
		[87] int32,
		[88] int32,
		[89] int32,
		[90] int32,
		[91] int32,
		[92] int32,
		[93] int32,
		[94] int32,
		[95] int32,
		[96] int32,
		[97] int32,
		[98] int32,
		[99] bool,
		[100] int32,
		[101] int32,
		[102] bool,
		[103] int32,
		[104] int32,
		[105] int32,
		[106] int32,
		[107] int32,
		[108] int32,
		[109] int32,
		[110] int32,
		[111] int32,
		[112] int32,
		[113] int32,
		[114] int32,
		[115] int32,
		[116] int32,
		[117] class [netstandard]System.Collections.Generic.List`1<class Enemy>,
		[118] int32,
		[119] int32,
		[120] int32,
		[121] int32,
		[122] int32
	)

	// 	int num = <>1__state;
	IL_0000: ldarg.0
	IL_0001: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	IL_0006: stloc.0
	// 	GamePlayer gamePlayer = <>4__this;
	IL_0007: ldarg.0
	IL_0008: ldfld class GamePlayer GamePlayer/'<PlayCard>d__194'::'<>4__this'
	IL_000d: stloc.1
	// 	switch (num)
	IL_000e: ldloc.0
	IL_000f: switch (IL_0106, IL_0211, IL_028a, IL_0aac, IL_1210, IL_154c, IL_1c40, IL_337a, IL_3a38, IL_3b44, IL_3cad, IL_3cdf, IL_3d86, IL_3e81, IL_403e, IL_40f1, IL_43d9, IL_44f7, IL_4ecd, IL_5214, IL_5bd0, IL_62b1, IL_63bd, IL_65a2, IL_65da, IL_666a, IL_669c, IL_6743, IL_683e, IL_69fb, IL_6aae, IL_6d96, IL_6eb4, IL_788a, IL_8a69, IL_8cd5, IL_8d20, IL_8d50, IL_8e02, IL_8e8b, IL_8fde, IL_90a2, IL_9163, IL_9258, IL_9310, IL_937a, IL_93e0, IL_96db, IL_9e8a, IL_a0ef, IL_a353, IL_a635, IL_a6dd, IL_a7d5, IL_a8e0, IL_a985, IL_a9d1, IL_aa20, IL_aa59, IL_aace)

	// 		return false;
	IL_0104: ldc.i4.0
	IL_0105: ret

	// 		<>1__state = -1;
	IL_0106: ldarg.0
	IL_0107: ldc.i4.m1
	IL_0108: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		gamePlayer.Pointer.SetCardsActive(cardsActive: false);
	IL_010d: ldloc.1
	IL_010e: ldfld class CardPointer GamePlayer::Pointer
	IL_0113: ldc.i4.0
	IL_0114: callvirt instance void CardPointer::SetCardsActive(bool)
	// 		if (!gamePlayer.draggedOnEnemy)
	IL_0119: ldloc.1
	IL_011a: ldfld bool GamePlayer::draggedOnEnemy
	IL_011f: brtrue.s IL_012d

	// 			gamePlayer.Pointer.SetEnemiesActive(enemiesActive: false);
	IL_0121: ldloc.1
	IL_0122: ldfld class CardPointer GamePlayer::Pointer
	IL_0127: ldc.i4.0
	IL_0128: callvirt instance void CardPointer::SetEnemiesActive(bool)

	// 		if ((bool)gamePlayer.discardHint && QuitOnBack.isOnAndroid && gamePlayer.discardHint.SelectedCard)
	IL_012d: ldloc.1
	IL_012e: ldfld class DiscardHint GamePlayer::discardHint
	IL_0133: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0138: brfalse.s IL_015a

	IL_013a: ldsfld bool QuitOnBack::isOnAndroid
	IL_013f: brfalse.s IL_015a

	// 			gamePlayer.discardHint.SelectedCard = false;
	IL_0141: ldloc.1
	IL_0142: ldfld class DiscardHint GamePlayer::discardHint
	IL_0147: callvirt instance bool DiscardHint::get_SelectedCard()
	IL_014c: brfalse.s IL_015a

	IL_014e: ldloc.1
	IL_014f: ldfld class DiscardHint GamePlayer::discardHint
	IL_0154: ldc.i4.0
	IL_0155: callvirt instance void DiscardHint::set_SelectedCard(bool)

	// 		<prevStage>5__2 = gamePlayer.CurrentStage;
	IL_015a: ldarg.0
	IL_015b: ldloc.1
	IL_015c: ldfld valuetype GameStage GamePlayer::CurrentStage
	IL_0161: stfld valuetype GameStage GamePlayer/'<PlayCard>d__194'::'<prevStage>5__2'
	// 		if (!ignoreChain)
	IL_0166: ldarg.0
	IL_0167: ldfld bool GamePlayer/'<PlayCard>d__194'::ignoreChain
	IL_016c: brtrue.s IL_0175

	// 			gamePlayer.CurrentStage = GameStage.PickTarget;
	IL_016e: ldloc.1
	IL_016f: ldc.i4.3
	IL_0170: stfld valuetype GameStage GamePlayer::CurrentStage

	// 		if (!specialUse)
	IL_0175: ldarg.0
	IL_0176: ldfld bool GamePlayer/'<PlayCard>d__194'::specialUse
	IL_017b: brtrue IL_027a

	// 			if ((bool)gamePlayer.SoundObjects.PickCard)
	IL_0180: ldloc.1
	IL_0181: ldfld class GameSounds GamePlayer::SoundObjects
	IL_0186: ldfld class RandomSoundPlay GameSounds::PickCard
	IL_018b: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0190: brfalse.s IL_01a2

	// 				gamePlayer.SoundObjects.PickCard.PlaySound();
	IL_0192: ldloc.1
	IL_0193: ldfld class GameSounds GamePlayer::SoundObjects
	IL_0198: ldfld class RandomSoundPlay GameSounds::PickCard
	IL_019d: callvirt instance void RandomSoundPlay::PlaySound()

	// 			selectedCard.Graphics.Played = true;
	IL_01a2: ldarg.0
	IL_01a3: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_01a8: ldfld class CardGraphics InGameCard::Graphics
	IL_01ad: ldc.i4.1
	IL_01ae: stfld bool CardGraphics::Played
	// 			if (!gamePlayer.draggedOnEnemy)
	IL_01b3: ldloc.1
	IL_01b4: ldfld bool GamePlayer::draggedOnEnemy
	IL_01b9: brtrue.s IL_021a

	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(selectedCard.gameObject, gamePlayer.CalculateCardPos(gamePlayer.PlayerHand.IndexOf(selectedCard)) + Vector3.up * 1.5f, gamePlayer.CardTravellingTime));
	IL_01bb: ldarg.0
	IL_01bc: ldloc.1
	IL_01bd: ldarg.0
	IL_01be: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_01c3: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_01c8: ldloc.1
	IL_01c9: ldloc.1
	IL_01ca: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_01cf: ldarg.0
	IL_01d0: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_01d5: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::IndexOf(!0)
	IL_01da: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_01df: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_up()
	IL_01e4: ldc.r4 1.5
	IL_01e9: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Multiply(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_01ee: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_01f3: ldloc.1
	IL_01f4: ldfld float32 GamePlayer::CardTravellingTime
	IL_01f9: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_01fe: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0203: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 				<>1__state = 1;
	IL_0208: ldarg.0
	IL_0209: ldc.i4.1
	IL_020a: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 				return true;
	IL_020f: ldc.i4.1
	IL_0210: ret

	// 		<>1__state = -1;
	IL_0211: ldarg.0
	IL_0212: ldc.i4.m1
	IL_0213: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		goto IL_0268;
	IL_0218: br.s IL_0268

	// 			gamePlayer.StartCoroutine(CardAnimations.MoveTo(selectedCard.gameObject, gamePlayer.CalculateCardPos(gamePlayer.PlayerHand.IndexOf(selectedCard)) + Vector3.up * 1.5f, gamePlayer.CardTravellingTime / 2f));
	IL_021a: ldloc.1
	IL_021b: ldarg.0
	IL_021c: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_0221: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_0226: ldloc.1
	IL_0227: ldloc.1
	IL_0228: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_022d: ldarg.0
	IL_022e: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_0233: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::IndexOf(!0)
	IL_0238: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_023d: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_up()
	IL_0242: ldc.r4 1.5
	IL_0247: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Multiply(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_024c: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_0251: ldloc.1
	IL_0252: ldfld float32 GamePlayer::CardTravellingTime
	IL_0257: ldc.r4 2
	IL_025c: div
	IL_025d: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_0262: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0267: pop

	// 		selectedCard.Graphics.Select();
	IL_0268: ldarg.0
	IL_0269: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_026e: ldfld class CardGraphics InGameCard::Graphics
	IL_0273: callvirt instance void CardGraphics::Select()
	// 		goto IL_0291;
	IL_0278: br.s IL_0291

	// 		<>2__current = null;
	IL_027a: ldarg.0
	IL_027b: ldnull
	IL_027c: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 		<>1__state = 2;
	IL_0281: ldarg.0
	IL_0282: ldc.i4.2
	IL_0283: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		return true;
	IL_0288: ldc.i4.1
	IL_0289: ret

	// 		<>1__state = -1;
	IL_028a: ldarg.0
	IL_028b: ldc.i4.m1
	IL_028c: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'

	// 		<selectedEnemies>5__3 = new List<InGameEnemy>();
	IL_0291: ldarg.0
	IL_0292: newobj instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::.ctor()
	IL_0297: stfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	// 		<adjacentEnemies>5__4 = new InGameEnemy[2];
	IL_029c: ldarg.0
	IL_029d: ldc.i4.2
	IL_029e: newarr InGameEnemy
	IL_02a3: stfld class InGameEnemy[] GamePlayer/'<PlayCard>d__194'::'<adjacentEnemies>5__4'
	// 		<previousEnemies>5__5 = new List<InGameEnemy>();
	IL_02a8: ldarg.0
	IL_02a9: newobj instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::.ctor()
	IL_02ae: stfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<previousEnemies>5__5'
	// 		<previousEnemies>5__5.AddRange(gamePlayer.CurrentRoom.CurrentEnemies);
	IL_02b3: ldarg.0
	IL_02b4: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<previousEnemies>5__5'
	IL_02b9: ldloc.1
	IL_02ba: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_02bf: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_02c4: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::AddRange(class [netstandard]System.Collections.Generic.IEnumerable`1<!0>)
	// 		<currentAnimation>5__6 = selectedCard.Model.Animation;
	IL_02c9: ldarg.0
	IL_02ca: ldarg.0
	IL_02cb: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_02d0: ldfld class Card InGameCard::Model
	IL_02d5: ldfld class AnimatedEffect Card::Animation
	IL_02da: stfld class AnimatedEffect GamePlayer/'<PlayCard>d__194'::'<currentAnimation>5__6'
	// 		<currentSound>5__7 = selectedCard.Model.SoundEffect;
	IL_02df: ldarg.0
	IL_02e0: ldarg.0
	IL_02e1: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_02e6: ldfld class Card InGameCard::Model
	IL_02eb: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioClip Card::SoundEffect
	IL_02f0: stfld class [UnityEngine.AudioModule]UnityEngine.AudioClip GamePlayer/'<PlayCard>d__194'::'<currentSound>5__7'
	// 		<cardIsRanged>5__8 = selectedCard.CurrentRanged;
	IL_02f5: ldarg.0
	IL_02f6: ldarg.0
	IL_02f7: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_02fc: callvirt instance bool InGameCard::get_CurrentRanged()
	IL_0301: stfld bool GamePlayer/'<PlayCard>d__194'::'<cardIsRanged>5__8'
	// 		<cardHasNoContact>5__9 = selectedCard.Model.NoContact;
	IL_0306: ldarg.0
	IL_0307: ldarg.0
	IL_0308: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_030d: ldfld class Card InGameCard::Model
	IL_0312: ldfld bool Card::NoContact
	IL_0317: stfld bool GamePlayer/'<PlayCard>d__194'::'<cardHasNoContact>5__9'
	// 		if (gamePlayer.CurrentCardEffects.Count > 0)
	IL_031c: ldloc.1
	IL_031d: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
	IL_0322: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Count()
	IL_0327: ldc.i4.0
	IL_0328: ble IL_0441

	// 			for (int num3 = gamePlayer.CurrentCardEffects.Count - 1; num3 >= 0; num3--)
	IL_032d: ldloc.1
	IL_032e: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
	IL_0333: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Count()
	IL_0338: ldc.i4.1
	IL_0339: sub
	IL_033a: stloc.s 5
	// 				if ((!selectedCard.Model.IgnoreCardEffects || gamePlayer.CurrentCardEffects[num3].ForceEffect) && (gamePlayer.CurrentCardEffects[num3].Target == CardTypes.Any || gamePlayer.CurrentCardEffects[num3].Target == selectedCard.Model.Category) && gamePlayer.TestFilter(gamePlayer.CurrentCardEffects[num3], selectedCard.Model) && !gamePlayer.CurrentCardEffects[num3].SpendOnlyOnImpact && (selectedCard.CurrentStaminaCost > 0 || !gamePlayer.StaminaReductionEffectCheck(gamePlayer.CurrentCardEffects[num3])))
	IL_033c: br IL_0439
	// loop start (head: IL_0439)
		IL_0341: ldarg.0
		IL_0342: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_0347: ldfld class Card InGameCard::Model
		IL_034c: ldfld bool Card::IgnoreCardEffects
		IL_0351: brfalse.s IL_036a

		IL_0353: ldloc.1
		IL_0354: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_0359: ldloc.s 5
		IL_035b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_0360: ldfld bool CardEffect::ForceEffect
		IL_0365: brfalse IL_0433

		// (no C# code)
		IL_036a: ldloc.1
		IL_036b: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_0370: ldloc.s 5
		IL_0372: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_0377: ldfld valuetype CardTypes CardEffect::Target
		IL_037c: ldc.i4.4
		IL_037d: beq.s IL_03a6

		IL_037f: ldloc.1
		IL_0380: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_0385: ldloc.s 5
		IL_0387: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_038c: ldfld valuetype CardTypes CardEffect::Target
		IL_0391: ldarg.0
		IL_0392: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_0397: ldfld class Card InGameCard::Model
		IL_039c: ldfld valuetype CardTypes Card::Category
		IL_03a1: bne.un IL_0433

		IL_03a6: ldloc.1
		IL_03a7: ldloc.1
		IL_03a8: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_03ad: ldloc.s 5
		IL_03af: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_03b4: ldarg.0
		IL_03b5: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_03ba: ldfld class Card InGameCard::Model
		IL_03bf: call instance bool GamePlayer::TestFilter(class CardEffect, class Card)
		IL_03c4: brfalse.s IL_0433

		IL_03c6: ldloc.1
		IL_03c7: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_03cc: ldloc.s 5
		IL_03ce: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_03d3: ldfld bool CardEffect::SpendOnlyOnImpact
		IL_03d8: brtrue.s IL_0433

		IL_03da: ldarg.0
		IL_03db: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_03e0: callvirt instance int32 InGameCard::get_CurrentStaminaCost()
		IL_03e5: ldc.i4.0
		IL_03e6: bgt.s IL_03fd

		// 					if (gamePlayer.CurrentCardEffects[num3].AddedRanged)
		IL_03e8: ldloc.1
		IL_03e9: ldloc.1
		IL_03ea: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_03ef: ldloc.s 5
		IL_03f1: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_03f6: call instance bool GamePlayer::StaminaReductionEffectCheck(class CardEffect)
		IL_03fb: brtrue.s IL_0433

		IL_03fd: ldloc.1
		IL_03fe: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_0403: ldloc.s 5
		IL_0405: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_040a: ldfld bool CardEffect::AddedRanged
		IL_040f: brfalse.s IL_0418

		// 						<cardIsRanged>5__8 = true;
		IL_0411: ldarg.0
		IL_0412: ldc.i4.1
		IL_0413: stfld bool GamePlayer/'<PlayCard>d__194'::'<cardIsRanged>5__8'

		// 					if (gamePlayer.CurrentCardEffects[num3].AddedNoContact)
		IL_0418: ldloc.1
		IL_0419: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_041e: ldloc.s 5
		IL_0420: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_0425: ldfld bool CardEffect::AddedNoContact
		IL_042a: brfalse.s IL_0433

		// 						<cardHasNoContact>5__9 = true;
		IL_042c: ldarg.0
		IL_042d: ldc.i4.1
		IL_042e: stfld bool GamePlayer/'<PlayCard>d__194'::'<cardHasNoContact>5__9'

		// 			for (int num3 = gamePlayer.CurrentCardEffects.Count - 1; num3 >= 0; num3--)
		IL_0433: ldloc.s 5
		IL_0435: ldc.i4.1
		IL_0436: sub
		IL_0437: stloc.s 5

		// 			for (int num3 = gamePlayer.CurrentCardEffects.Count - 1; num3 >= 0; num3--)
		IL_0439: ldloc.s 5
		IL_043b: ldc.i4.0
		IL_043c: bge IL_0341
	// end loop

	// 		if (gamePlayer.CurrentRoom.CurrentEnemies.Count == 0 && selectedCard.Model.Targeting != TargetTypes.Self && selectedCard.Model.Targeting != TargetTypes.AllEnemies)
	IL_0441: ldloc.1
	IL_0442: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0447: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_044c: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_0451: brtrue IL_0588

	IL_0456: ldarg.0
	IL_0457: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_045c: ldfld class Card InGameCard::Model
	IL_0461: ldfld valuetype TargetTypes Card::Targeting
	IL_0466: brfalse IL_0588

	// 			gamePlayer.Back();
	IL_046b: ldarg.0
	IL_046c: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_0471: ldfld class Card InGameCard::Model
	IL_0476: ldfld valuetype TargetTypes Card::Targeting
	IL_047b: ldc.i4.3
	IL_047c: beq IL_0588

	IL_0481: ldloc.1
	IL_0482: call instance void GamePlayer::Back()
	// 			if (!specialUse)
	IL_0487: ldarg.0
	IL_0488: ldfld bool GamePlayer/'<PlayCard>d__194'::specialUse
	IL_048d: brtrue.s IL_04a1

	// 				selectedCard.Graphics.Deselect();
	IL_048f: ldarg.0
	IL_0490: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_0495: ldfld class CardGraphics InGameCard::Graphics
	IL_049a: callvirt instance void CardGraphics::Deselect()
	// 			else if (gamePlayer.CurrentUsedItem != null)
	IL_049f: br.s IL_04c2

	IL_04a1: ldloc.1
	IL_04a2: ldfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	IL_04a7: ldnull
	IL_04a8: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_04ad: brfalse.s IL_04c2

	// 				gamePlayer.CurrentUsedItem.CurrentUses++;
	IL_04af: ldloc.1
	IL_04b0: ldfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	IL_04b5: dup
	IL_04b6: ldfld int32 InGamePassiveEquipment::CurrentUses
	IL_04bb: ldc.i4.1
	IL_04bc: add
	IL_04bd: stfld int32 InGamePassiveEquipment::CurrentUses

	// 			gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.NotEnoughStat, "No visible target!", gamePlayer.EnemiesPos.transform.position));
	IL_04c2: ldloc.1
	IL_04c3: ldloc.1
	IL_04c4: ldloc.1
	IL_04c5: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_04ca: ldfld class AnimatedText TextObjects::NotEnoughStat
	IL_04cf: ldstr "No visible target!"
	IL_04d4: ldloc.1
	IL_04d5: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::EnemiesPos
	IL_04da: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_04df: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_04e4: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_04e9: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_04ee: pop
	// 			if ((bool)gamePlayer.SoundObjects.PickCard && !specialUse)
	IL_04ef: ldloc.1
	IL_04f0: ldfld class GameSounds GamePlayer::SoundObjects
	IL_04f5: ldfld class RandomSoundPlay GameSounds::PickCard
	IL_04fa: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_04ff: brfalse.s IL_0519

	IL_0501: ldarg.0
	IL_0502: ldfld bool GamePlayer/'<PlayCard>d__194'::specialUse
	IL_0507: brtrue.s IL_0519

	// 				gamePlayer.SoundObjects.PickCard.PlaySound();
	IL_0509: ldloc.1
	IL_050a: ldfld class GameSounds GamePlayer::SoundObjects
	IL_050f: ldfld class RandomSoundPlay GameSounds::PickCard
	IL_0514: callvirt instance void RandomSoundPlay::PlaySound()

	// 			if (!specialUse)
	IL_0519: ldarg.0
	IL_051a: ldfld bool GamePlayer/'<PlayCard>d__194'::specialUse
	IL_051f: brtrue.s IL_0555

	// 				gamePlayer.StartCoroutine(CardAnimations.MoveTo(selectedCard.gameObject, gamePlayer.CalculateCardPos(gamePlayer.PlayerHand.IndexOf(selectedCard)), gamePlayer.CardTravellingTime));
	IL_0521: ldloc.1
	IL_0522: ldarg.0
	IL_0523: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_0528: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_052d: ldloc.1
	IL_052e: ldloc.1
	IL_052f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_0534: ldarg.0
	IL_0535: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_053a: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::IndexOf(!0)
	IL_053f: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_0544: ldloc.1
	IL_0545: ldfld float32 GamePlayer::CardTravellingTime
	IL_054a: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_054f: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0554: pop

	// 			gamePlayer.Pointer.SetCardsActive(cardsActive: true);
	IL_0555: ldloc.1
	IL_0556: ldfld class CardPointer GamePlayer::Pointer
	IL_055b: ldc.i4.1
	IL_055c: callvirt instance void CardPointer::SetCardsActive(bool)
	// 			gamePlayer.Pointer.SetEnemiesActive(enemiesActive: true);
	IL_0561: ldloc.1
	IL_0562: ldfld class CardPointer GamePlayer::Pointer
	IL_0567: ldc.i4.1
	IL_0568: callvirt instance void CardPointer::SetEnemiesActive(bool)
	// 			if ((bool)gamePlayer.SelectTargetText)
	IL_056d: ldloc.1
	IL_056e: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_0573: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0578: brfalse.s IL_0586

	// 				gamePlayer.SelectTargetText.SetActive(value: false);
	IL_057a: ldloc.1
	IL_057b: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_0580: ldc.i4.0
	IL_0581: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)

	// 			return false;
	IL_0586: ldc.i4.0
	IL_0587: ret

	// 		switch (selectedCard.Model.Targeting)
	IL_0588: ldarg.0
	IL_0589: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_058e: ldfld class Card InGameCard::Model
	IL_0593: ldfld valuetype TargetTypes Card::Targeting
	IL_0598: stloc.s 6
	// 			goto IL_1c57;
	IL_059a: ldloc.s 6
	IL_059c: switch (IL_1c57, IL_05be, IL_122c, IL_156d, IL_0ac8, IL_1752)

	IL_05b9: br IL_1c57

	// 		gamePlayer.Pointer.SetEnemiesActive(enemiesActive: true);
	IL_05be: ldloc.1
	IL_05bf: ldfld class CardPointer GamePlayer::Pointer
	IL_05c4: ldc.i4.1
	IL_05c5: callvirt instance void CardPointer::SetEnemiesActive(bool)
	// 		if ((bool)gamePlayer.SelectTargetText)
	IL_05ca: ldloc.1
	IL_05cb: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_05d0: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_05d5: brfalse IL_0ab3

	// 			gamePlayer.SelectTargetText.SetActive(value: true);
	IL_05da: ldloc.1
	IL_05db: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_05e0: ldc.i4.1
	IL_05e1: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// 			if (QuitOnBack.isOnAndroid)
	IL_05e6: ldsfld bool QuitOnBack::isOnAndroid
	IL_05eb: brfalse IL_0ab3

	// 				gamePlayer.selectTargetTrueText.text = "Tap on a target";
	IL_05f0: ldloc.1
	IL_05f1: ldfld class [UnityEngine.UI]UnityEngine.UI.Text GamePlayer::selectTargetTrueText
	IL_05f6: ldstr "Tap on a target"
	IL_05fb: callvirt instance void [UnityEngine.UI]UnityEngine.UI.Text::set_text(string)
	// 				gamePlayer.AlignDragText(1);
	IL_0600: ldloc.1
	IL_0601: ldc.i4.1
	IL_0602: call instance void GamePlayer::AlignDragText(int32)
	// 		goto IL_0ab3;
	IL_0607: br IL_0ab3

	// 			if ((Input.GetMouseButtonDown(0) && !QuitOnBack.isOnAndroid) || (QuitOnBack.isOnAndroid && Input.GetMouseButtonUp(0) && MobileInput.Tap) || gamePlayer.draggedOnEnemy)
	IL_060c: ldc.i4.0
	IL_060d: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButtonDown(int32)
	IL_0612: brfalse.s IL_061b

	IL_0614: ldsfld bool QuitOnBack::isOnAndroid
	IL_0619: brfalse.s IL_063c

	// (no C# code)
	IL_061b: ldsfld bool QuitOnBack::isOnAndroid
	IL_0620: brfalse.s IL_0631

	IL_0622: ldc.i4.0
	IL_0623: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButtonUp(int32)
	IL_0628: brfalse.s IL_0631

	IL_062a: call bool MobileInput::get_Tap()
	IL_062f: brtrue.s IL_063c

	// 				if ((bool)gamePlayer.Pointer.SelectedEnemy)
	IL_0631: ldloc.1
	IL_0632: ldfld bool GamePlayer::draggedOnEnemy
	IL_0637: brfalse IL_099e

	IL_063c: ldloc.1
	IL_063d: ldfld class CardPointer GamePlayer::Pointer
	IL_0642: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_0647: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_064c: brfalse IL_0908

	// 					if (gamePlayer.Pointer.SelectedEnemy.RangeStunned > 0)
	IL_0651: ldloc.1
	IL_0652: ldfld class CardPointer GamePlayer::Pointer
	IL_0657: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_065c: ldfld int32 InGameEnemy::RangeStunned
	IL_0661: ldc.i4.0
	IL_0662: ble IL_083b

	// 						if (<cardIsRanged>5__8)
	IL_0667: ldarg.0
	IL_0668: ldfld bool GamePlayer/'<PlayCard>d__194'::'<cardIsRanged>5__8'
	IL_066d: brfalse IL_0747

	// 							<selectedEnemies>5__3.Add(gamePlayer.Pointer.SelectedEnemy);
	IL_0672: ldarg.0
	IL_0673: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_0678: ldloc.1
	IL_0679: ldfld class CardPointer GamePlayer::Pointer
	IL_067e: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_0683: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)
	// 							if (gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) > 0)
	IL_0688: ldloc.1
	IL_0689: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_068e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0693: ldloc.1
	IL_0694: ldfld class CardPointer GamePlayer::Pointer
	IL_0699: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_069e: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_06a3: ldc.i4.0
	IL_06a4: ble.s IL_06db

	// 								<adjacentEnemies>5__4[0] = gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) - 1];
	IL_06a6: ldarg.0
	IL_06a7: ldfld class InGameEnemy[] GamePlayer/'<PlayCard>d__194'::'<adjacentEnemies>5__4'
	IL_06ac: ldc.i4.0
	IL_06ad: ldloc.1
	IL_06ae: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_06b3: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_06b8: ldloc.1
	IL_06b9: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_06be: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_06c3: ldloc.1
	IL_06c4: ldfld class CardPointer GamePlayer::Pointer
	IL_06c9: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_06ce: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_06d3: ldc.i4.1
	IL_06d4: sub
	IL_06d5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_06da: stelem.ref

	// 							if (gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) < gamePlayer.CurrentRoom.CurrentEnemies.Count - 1)
	IL_06db: ldloc.1
	IL_06dc: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_06e1: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_06e6: ldloc.1
	IL_06e7: ldfld class CardPointer GamePlayer::Pointer
	IL_06ec: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_06f1: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_06f6: ldloc.1
	IL_06f7: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_06fc: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0701: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_0706: ldc.i4.1
	IL_0707: sub
	IL_0708: bge IL_0908

	// 								<adjacentEnemies>5__4[1] = gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) + 1];
	IL_070d: ldarg.0
	IL_070e: ldfld class InGameEnemy[] GamePlayer/'<PlayCard>d__194'::'<adjacentEnemies>5__4'
	IL_0713: ldc.i4.1
	IL_0714: ldloc.1
	IL_0715: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_071a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_071f: ldloc.1
	IL_0720: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0725: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_072a: ldloc.1
	IL_072b: ldfld class CardPointer GamePlayer::Pointer
	IL_0730: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_0735: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_073a: ldc.i4.1
	IL_073b: add
	IL_073c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_0741: stelem.ref
	// 							gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Distant!", gamePlayer.Pointer.SelectedEnemy.transform.position - new Vector3(0f, gamePlayer.Pointer.SelectedEnemy.Graphics.Height / 1.5f, 0f)));
	IL_0742: br IL_0908

	IL_0747: ldloc.1
	IL_0748: ldloc.1
	IL_0749: ldloc.1
	IL_074a: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_074f: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_0754: ldstr "Distant!"
	IL_0759: ldloc.1
	IL_075a: ldfld class CardPointer GamePlayer::Pointer
	IL_075f: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_0764: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_0769: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_076e: ldc.r4 0.0
	IL_0773: ldloc.1
	IL_0774: ldfld class CardPointer GamePlayer::Pointer
	IL_0779: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_077e: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_0783: callvirt instance float32 EnemyGraphics::get_Height()
	IL_0788: ldc.r4 1.5
	IL_078d: div
	IL_078e: ldc.r4 0.0
	IL_0793: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_0798: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_079d: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_07a2: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_07a7: pop
	// 							if (gamePlayer.draggedOnEnemy)
	IL_07a8: ldloc.1
	IL_07a9: ldfld bool GamePlayer::draggedOnEnemy
	IL_07ae: brfalse IL_0908

	// 								gamePlayer.Back();
	IL_07b3: ldloc.1
	IL_07b4: call instance void GamePlayer::Back()
	// 								if (!specialUse)
	IL_07b9: ldarg.0
	IL_07ba: ldfld bool GamePlayer/'<PlayCard>d__194'::specialUse
	IL_07bf: brtrue.s IL_07d3

	// 									selectedCard.Graphics.Deselect();
	IL_07c1: ldarg.0
	IL_07c2: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_07c7: ldfld class CardGraphics InGameCard::Graphics
	IL_07cc: callvirt instance void CardGraphics::Deselect()
	// 								else if (gamePlayer.CurrentUsedItem != null)
	IL_07d1: br.s IL_07f4

	IL_07d3: ldloc.1
	IL_07d4: ldfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	IL_07d9: ldnull
	IL_07da: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_07df: brfalse.s IL_07f4

	// 									gamePlayer.CurrentUsedItem.CurrentUses++;
	IL_07e1: ldloc.1
	IL_07e2: ldfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	IL_07e7: dup
	IL_07e8: ldfld int32 InGamePassiveEquipment::CurrentUses
	IL_07ed: ldc.i4.1
	IL_07ee: add
	IL_07ef: stfld int32 InGamePassiveEquipment::CurrentUses

	// 								if ((bool)gamePlayer.Pointer.SelectedCard && gamePlayer.Pointer.SelectedCard != selectedCard)
	IL_07f4: ldloc.1
	IL_07f5: ldfld class CardPointer GamePlayer::Pointer
	IL_07fa: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_07ff: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0804: brfalse.s IL_082f

	IL_0806: ldloc.1
	IL_0807: ldfld class CardPointer GamePlayer::Pointer
	IL_080c: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_0811: ldarg.0
	IL_0812: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_0817: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_081c: brfalse.s IL_082f

	// 									gamePlayer.alternateMovedCard = gamePlayer.Pointer.SelectedCard;
	IL_081e: ldloc.1
	IL_081f: ldloc.1
	IL_0820: ldfld class CardPointer GamePlayer::Pointer
	IL_0825: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_082a: stfld class InGameCard GamePlayer::alternateMovedCard

	// 								gamePlayer.draggedOnEnemy = false;
	IL_082f: ldloc.1
	IL_0830: ldc.i4.0
	IL_0831: stfld bool GamePlayer::draggedOnEnemy
	// 						<selectedEnemies>5__3.Add(gamePlayer.Pointer.SelectedEnemy);
	IL_0836: br IL_0908

	IL_083b: ldarg.0
	IL_083c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_0841: ldloc.1
	IL_0842: ldfld class CardPointer GamePlayer::Pointer
	IL_0847: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_084c: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)
	// 						if (gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) > 0)
	IL_0851: ldloc.1
	IL_0852: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0857: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_085c: ldloc.1
	IL_085d: ldfld class CardPointer GamePlayer::Pointer
	IL_0862: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_0867: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_086c: ldc.i4.0
	IL_086d: ble.s IL_08a4

	// 							<adjacentEnemies>5__4[0] = gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) - 1];
	IL_086f: ldarg.0
	IL_0870: ldfld class InGameEnemy[] GamePlayer/'<PlayCard>d__194'::'<adjacentEnemies>5__4'
	IL_0875: ldc.i4.0
	IL_0876: ldloc.1
	IL_0877: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_087c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0881: ldloc.1
	IL_0882: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0887: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_088c: ldloc.1
	IL_088d: ldfld class CardPointer GamePlayer::Pointer
	IL_0892: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_0897: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_089c: ldc.i4.1
	IL_089d: sub
	IL_089e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_08a3: stelem.ref

	// 						if (gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) < gamePlayer.CurrentRoom.CurrentEnemies.Count - 1)
	IL_08a4: ldloc.1
	IL_08a5: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_08aa: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_08af: ldloc.1
	IL_08b0: ldfld class CardPointer GamePlayer::Pointer
	IL_08b5: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_08ba: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_08bf: ldloc.1
	IL_08c0: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_08c5: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_08ca: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_08cf: ldc.i4.1
	IL_08d0: sub
	IL_08d1: bge.s IL_0908

	// 							<adjacentEnemies>5__4[1] = gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) + 1];
	IL_08d3: ldarg.0
	IL_08d4: ldfld class InGameEnemy[] GamePlayer/'<PlayCard>d__194'::'<adjacentEnemies>5__4'
	IL_08d9: ldc.i4.1
	IL_08da: ldloc.1
	IL_08db: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_08e0: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_08e5: ldloc.1
	IL_08e6: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_08eb: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_08f0: ldloc.1
	IL_08f1: ldfld class CardPointer GamePlayer::Pointer
	IL_08f6: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_08fb: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_0900: ldc.i4.1
	IL_0901: add
	IL_0902: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_0907: stelem.ref

	// 				if (gamePlayer.Pointer.SelectedEnemy == null)
	IL_0908: ldloc.1
	IL_0909: ldfld class CardPointer GamePlayer::Pointer
	IL_090e: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_0913: ldnull
	IL_0914: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0919: brfalse.s IL_0997

	// 					gamePlayer.Back();
	IL_091b: ldloc.1
	IL_091c: call instance void GamePlayer::Back()
	// 					if (!specialUse)
	IL_0921: ldarg.0
	IL_0922: ldfld bool GamePlayer/'<PlayCard>d__194'::specialUse
	IL_0927: brtrue.s IL_093b

	// 						selectedCard.Graphics.Deselect();
	IL_0929: ldarg.0
	IL_092a: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_092f: ldfld class CardGraphics InGameCard::Graphics
	IL_0934: callvirt instance void CardGraphics::Deselect()
	// 					else if (gamePlayer.CurrentUsedItem != null)
	IL_0939: br.s IL_095c

	IL_093b: ldloc.1
	IL_093c: ldfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	IL_0941: ldnull
	IL_0942: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0947: brfalse.s IL_095c

	// 						gamePlayer.CurrentUsedItem.CurrentUses++;
	IL_0949: ldloc.1
	IL_094a: ldfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	IL_094f: dup
	IL_0950: ldfld int32 InGamePassiveEquipment::CurrentUses
	IL_0955: ldc.i4.1
	IL_0956: add
	IL_0957: stfld int32 InGamePassiveEquipment::CurrentUses

	// 					if ((bool)gamePlayer.Pointer.SelectedCard && gamePlayer.Pointer.SelectedCard != selectedCard)
	IL_095c: ldloc.1
	IL_095d: ldfld class CardPointer GamePlayer::Pointer
	IL_0962: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_0967: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_096c: brfalse.s IL_0997

	IL_096e: ldloc.1
	IL_096f: ldfld class CardPointer GamePlayer::Pointer
	IL_0974: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_0979: ldarg.0
	IL_097a: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_097f: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0984: brfalse.s IL_0997

	// 						gamePlayer.alternateMovedCard = gamePlayer.Pointer.SelectedCard;
	IL_0986: ldloc.1
	IL_0987: ldloc.1
	IL_0988: ldfld class CardPointer GamePlayer::Pointer
	IL_098d: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_0992: stfld class InGameCard GamePlayer::alternateMovedCard

	// 				gamePlayer.draggedOnEnemy = false;
	IL_0997: ldloc.1
	IL_0998: ldc.i4.0
	IL_0999: stfld bool GamePlayer::draggedOnEnemy

	// 			if (Input.GetMouseButtonDown(1) || (QuitOnBack.isOnAndroid && Input.GetKeyDown(KeyCode.Escape)))
	IL_099e: ldc.i4.1
	IL_099f: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButtonDown(int32)
	IL_09a4: brtrue.s IL_09b6

	IL_09a6: ldsfld bool QuitOnBack::isOnAndroid
	IL_09ab: brfalse.s IL_09f7

	// 				gamePlayer.Back();
	IL_09ad: ldc.i4.s 27
	IL_09af: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetKeyDown(valuetype [UnityEngine.CoreModule]UnityEngine.KeyCode)
	IL_09b4: brfalse.s IL_09f7

	IL_09b6: ldloc.1
	IL_09b7: call instance void GamePlayer::Back()
	// 				if (!specialUse)
	IL_09bc: ldarg.0
	IL_09bd: ldfld bool GamePlayer/'<PlayCard>d__194'::specialUse
	IL_09c2: brtrue.s IL_09d6

	// 					selectedCard.Graphics.Deselect();
	IL_09c4: ldarg.0
	IL_09c5: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_09ca: ldfld class CardGraphics InGameCard::Graphics
	IL_09cf: callvirt instance void CardGraphics::Deselect()
	// 				else if (gamePlayer.CurrentUsedItem != null)
	IL_09d4: br.s IL_09f7

	IL_09d6: ldloc.1
	IL_09d7: ldfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	IL_09dc: ldnull
	IL_09dd: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_09e2: brfalse.s IL_09f7

	// 					gamePlayer.CurrentUsedItem.CurrentUses++;
	IL_09e4: ldloc.1
	IL_09e5: ldfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	IL_09ea: dup
	IL_09eb: ldfld int32 InGamePassiveEquipment::CurrentUses
	IL_09f0: ldc.i4.1
	IL_09f1: add
	IL_09f2: stfld int32 InGamePassiveEquipment::CurrentUses

	// 			if (gamePlayer.CurrentStage == GameStage.PickCard)
	IL_09f7: ldloc.1
	IL_09f8: ldfld valuetype GameStage GamePlayer::CurrentStage
	IL_09fd: ldc.i4.2
	IL_09fe: bne.un IL_0a9c

	// 				if ((bool)gamePlayer.SoundObjects.PickCard && !specialUse)
	IL_0a03: ldloc.1
	IL_0a04: ldfld class GameSounds GamePlayer::SoundObjects
	IL_0a09: ldfld class RandomSoundPlay GameSounds::PickCard
	IL_0a0e: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0a13: brfalse.s IL_0a2d

	IL_0a15: ldarg.0
	IL_0a16: ldfld bool GamePlayer/'<PlayCard>d__194'::specialUse
	IL_0a1b: brtrue.s IL_0a2d

	// 					gamePlayer.SoundObjects.PickCard.PlaySound();
	IL_0a1d: ldloc.1
	IL_0a1e: ldfld class GameSounds GamePlayer::SoundObjects
	IL_0a23: ldfld class RandomSoundPlay GameSounds::PickCard
	IL_0a28: callvirt instance void RandomSoundPlay::PlaySound()

	// 				if (!specialUse)
	IL_0a2d: ldarg.0
	IL_0a2e: ldfld bool GamePlayer/'<PlayCard>d__194'::specialUse
	IL_0a33: brtrue.s IL_0a69

	// 					gamePlayer.StartCoroutine(CardAnimations.MoveTo(selectedCard.gameObject, gamePlayer.CalculateCardPos(gamePlayer.PlayerHand.IndexOf(selectedCard)), gamePlayer.CardTravellingTime));
	IL_0a35: ldloc.1
	IL_0a36: ldarg.0
	IL_0a37: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_0a3c: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_0a41: ldloc.1
	IL_0a42: ldloc.1
	IL_0a43: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_0a48: ldarg.0
	IL_0a49: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_0a4e: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::IndexOf(!0)
	IL_0a53: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_0a58: ldloc.1
	IL_0a59: ldfld float32 GamePlayer::CardTravellingTime
	IL_0a5e: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_0a63: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0a68: pop

	// 				gamePlayer.Pointer.SetCardsActive(cardsActive: true);
	IL_0a69: ldloc.1
	IL_0a6a: ldfld class CardPointer GamePlayer::Pointer
	IL_0a6f: ldc.i4.1
	IL_0a70: callvirt instance void CardPointer::SetCardsActive(bool)
	// 				gamePlayer.Pointer.SetEnemiesActive(enemiesActive: true);
	IL_0a75: ldloc.1
	IL_0a76: ldfld class CardPointer GamePlayer::Pointer
	IL_0a7b: ldc.i4.1
	IL_0a7c: callvirt instance void CardPointer::SetEnemiesActive(bool)
	// 				if ((bool)gamePlayer.SelectTargetText)
	IL_0a81: ldloc.1
	IL_0a82: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_0a87: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0a8c: brfalse.s IL_0a9a

	// 					gamePlayer.SelectTargetText.SetActive(value: false);
	IL_0a8e: ldloc.1
	IL_0a8f: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_0a94: ldc.i4.0
	IL_0a95: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)

	// 				return false;
	IL_0a9a: ldc.i4.0
	IL_0a9b: ret

	// 			<>2__current = null;
	IL_0a9c: ldarg.0
	IL_0a9d: ldnull
	IL_0a9e: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 			<>1__state = 3;
	IL_0aa3: ldarg.0
	IL_0aa4: ldc.i4.3
	IL_0aa5: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 			return true;
	IL_0aaa: ldc.i4.1
	IL_0aab: ret

	// 		<>1__state = -1;
	IL_0aac: ldarg.0
	IL_0aad: ldc.i4.m1
	IL_0aae: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'

	// 		if (<selectedEnemies>5__3.Count == 0)
	IL_0ab3: ldarg.0
	IL_0ab4: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_0ab9: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_0abe: brfalse IL_060c

	// 		goto IL_1c57;
	IL_0ac3: br IL_1c57

	// 		gamePlayer.Pointer.SetEnemiesActive(enemiesActive: true);
	IL_0ac8: ldloc.1
	IL_0ac9: ldfld class CardPointer GamePlayer::Pointer
	IL_0ace: ldc.i4.1
	IL_0acf: callvirt instance void CardPointer::SetEnemiesActive(bool)
	// 		if ((bool)gamePlayer.SelectTargetText)
	IL_0ad4: ldloc.1
	IL_0ad5: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_0ada: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0adf: brfalse IL_1217

	// 			gamePlayer.SelectTargetText.SetActive(value: true);
	IL_0ae4: ldloc.1
	IL_0ae5: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_0aea: ldc.i4.1
	IL_0aeb: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// 			if (QuitOnBack.isOnAndroid)
	IL_0af0: ldsfld bool QuitOnBack::isOnAndroid
	IL_0af5: brfalse IL_1217

	// 				gamePlayer.selectTargetTrueText.text = "Tap on a target";
	IL_0afa: ldloc.1
	IL_0afb: ldfld class [UnityEngine.UI]UnityEngine.UI.Text GamePlayer::selectTargetTrueText
	IL_0b00: ldstr "Tap on a target"
	IL_0b05: callvirt instance void [UnityEngine.UI]UnityEngine.UI.Text::set_text(string)
	// 				gamePlayer.AlignDragText(1);
	IL_0b0a: ldloc.1
	IL_0b0b: ldc.i4.1
	IL_0b0c: call instance void GamePlayer::AlignDragText(int32)
	// 		goto IL_1217;
	IL_0b11: br IL_1217

	// 			if ((Input.GetMouseButtonDown(0) && !QuitOnBack.isOnAndroid) || (QuitOnBack.isOnAndroid && Input.GetMouseButtonUp(0) && MobileInput.Tap) || gamePlayer.draggedOnEnemy)
	IL_0b16: ldc.i4.0
	IL_0b17: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButtonDown(int32)
	IL_0b1c: brfalse.s IL_0b25

	IL_0b1e: ldsfld bool QuitOnBack::isOnAndroid
	IL_0b23: brfalse.s IL_0b46

	// (no C# code)
	IL_0b25: ldsfld bool QuitOnBack::isOnAndroid
	IL_0b2a: brfalse.s IL_0b3b

	IL_0b2c: ldc.i4.0
	IL_0b2d: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButtonUp(int32)
	IL_0b32: brfalse.s IL_0b3b

	IL_0b34: call bool MobileInput::get_Tap()
	IL_0b39: brtrue.s IL_0b46

	// 				if ((bool)gamePlayer.Pointer.SelectedEnemy)
	IL_0b3b: ldloc.1
	IL_0b3c: ldfld bool GamePlayer::draggedOnEnemy
	IL_0b41: brfalse IL_1102

	IL_0b46: ldloc.1
	IL_0b47: ldfld class CardPointer GamePlayer::Pointer
	IL_0b4c: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_0b51: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0b56: brfalse IL_106c

	// 					if (gamePlayer.Pointer.SelectedEnemy.RangeStunned > 0)
	IL_0b5b: ldloc.1
	IL_0b5c: ldfld class CardPointer GamePlayer::Pointer
	IL_0b61: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_0b66: ldfld int32 InGameEnemy::RangeStunned
	IL_0b6b: ldc.i4.0
	IL_0b6c: ble IL_0d4b

	// 						if (<cardIsRanged>5__8)
	IL_0b71: ldarg.0
	IL_0b72: ldfld bool GamePlayer/'<PlayCard>d__194'::'<cardIsRanged>5__8'
	IL_0b77: brfalse IL_0c57

	// 							<selectedEnemies>5__3.Add(gamePlayer.Pointer.SelectedEnemy);
	IL_0b7c: ldarg.0
	IL_0b7d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_0b82: ldloc.1
	IL_0b83: ldfld class CardPointer GamePlayer::Pointer
	IL_0b88: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_0b8d: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)
	// 							if (gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) > 0)
	IL_0b92: ldloc.1
	IL_0b93: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0b98: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0b9d: ldloc.1
	IL_0b9e: ldfld class CardPointer GamePlayer::Pointer
	IL_0ba3: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_0ba8: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_0bad: ldc.i4.0
	IL_0bae: ble.s IL_0be8

	// 								<selectedEnemies>5__3.Add(gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) - 1]);
	IL_0bb0: ldarg.0
	IL_0bb1: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_0bb6: ldloc.1
	IL_0bb7: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0bbc: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0bc1: ldloc.1
	IL_0bc2: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0bc7: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0bcc: ldloc.1
	IL_0bcd: ldfld class CardPointer GamePlayer::Pointer
	IL_0bd2: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_0bd7: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_0bdc: ldc.i4.1
	IL_0bdd: sub
	IL_0bde: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_0be3: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)

	// 							if (gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) < gamePlayer.CurrentRoom.CurrentEnemies.Count - 1)
	IL_0be8: ldloc.1
	IL_0be9: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0bee: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0bf3: ldloc.1
	IL_0bf4: ldfld class CardPointer GamePlayer::Pointer
	IL_0bf9: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_0bfe: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_0c03: ldloc.1
	IL_0c04: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0c09: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0c0e: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_0c13: ldc.i4.1
	IL_0c14: sub
	IL_0c15: bge IL_106c

	// 								<selectedEnemies>5__3.Add(gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) + 1]);
	IL_0c1a: ldarg.0
	IL_0c1b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_0c20: ldloc.1
	IL_0c21: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0c26: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0c2b: ldloc.1
	IL_0c2c: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0c31: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0c36: ldloc.1
	IL_0c37: ldfld class CardPointer GamePlayer::Pointer
	IL_0c3c: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_0c41: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_0c46: ldc.i4.1
	IL_0c47: add
	IL_0c48: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_0c4d: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)
	// 							gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Distant!", gamePlayer.Pointer.SelectedEnemy.transform.position - new Vector3(0f, gamePlayer.Pointer.SelectedEnemy.Graphics.Height / 1.5f, 0f)));
	IL_0c52: br IL_106c

	IL_0c57: ldloc.1
	IL_0c58: ldloc.1
	IL_0c59: ldloc.1
	IL_0c5a: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_0c5f: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_0c64: ldstr "Distant!"
	IL_0c69: ldloc.1
	IL_0c6a: ldfld class CardPointer GamePlayer::Pointer
	IL_0c6f: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_0c74: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_0c79: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_0c7e: ldc.r4 0.0
	IL_0c83: ldloc.1
	IL_0c84: ldfld class CardPointer GamePlayer::Pointer
	IL_0c89: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_0c8e: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_0c93: callvirt instance float32 EnemyGraphics::get_Height()
	IL_0c98: ldc.r4 1.5
	IL_0c9d: div
	IL_0c9e: ldc.r4 0.0
	IL_0ca3: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_0ca8: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_0cad: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_0cb2: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0cb7: pop
	// 							if (gamePlayer.draggedOnEnemy)
	IL_0cb8: ldloc.1
	IL_0cb9: ldfld bool GamePlayer::draggedOnEnemy
	IL_0cbe: brfalse IL_106c

	// 								gamePlayer.Back();
	IL_0cc3: ldloc.1
	IL_0cc4: call instance void GamePlayer::Back()
	// 								if (!specialUse)
	IL_0cc9: ldarg.0
	IL_0cca: ldfld bool GamePlayer/'<PlayCard>d__194'::specialUse
	IL_0ccf: brtrue.s IL_0ce3

	// 									selectedCard.Graphics.Deselect();
	IL_0cd1: ldarg.0
	IL_0cd2: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_0cd7: ldfld class CardGraphics InGameCard::Graphics
	IL_0cdc: callvirt instance void CardGraphics::Deselect()
	// 								else if (gamePlayer.CurrentUsedItem != null)
	IL_0ce1: br.s IL_0d04

	IL_0ce3: ldloc.1
	IL_0ce4: ldfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	IL_0ce9: ldnull
	IL_0cea: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0cef: brfalse.s IL_0d04

	// 									gamePlayer.CurrentUsedItem.CurrentUses++;
	IL_0cf1: ldloc.1
	IL_0cf2: ldfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	IL_0cf7: dup
	IL_0cf8: ldfld int32 InGamePassiveEquipment::CurrentUses
	IL_0cfd: ldc.i4.1
	IL_0cfe: add
	IL_0cff: stfld int32 InGamePassiveEquipment::CurrentUses

	// 								if ((bool)gamePlayer.Pointer.SelectedCard && gamePlayer.Pointer.SelectedCard != selectedCard)
	IL_0d04: ldloc.1
	IL_0d05: ldfld class CardPointer GamePlayer::Pointer
	IL_0d0a: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_0d0f: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0d14: brfalse.s IL_0d3f

	IL_0d16: ldloc.1
	IL_0d17: ldfld class CardPointer GamePlayer::Pointer
	IL_0d1c: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_0d21: ldarg.0
	IL_0d22: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_0d27: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0d2c: brfalse.s IL_0d3f

	// 									gamePlayer.alternateMovedCard = gamePlayer.Pointer.SelectedCard;
	IL_0d2e: ldloc.1
	IL_0d2f: ldloc.1
	IL_0d30: ldfld class CardPointer GamePlayer::Pointer
	IL_0d35: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_0d3a: stfld class InGameCard GamePlayer::alternateMovedCard

	// 								gamePlayer.draggedOnEnemy = false;
	IL_0d3f: ldloc.1
	IL_0d40: ldc.i4.0
	IL_0d41: stfld bool GamePlayer::draggedOnEnemy
	// 						<selectedEnemies>5__3.Add(gamePlayer.Pointer.SelectedEnemy);
	IL_0d46: br IL_106c

	IL_0d4b: ldarg.0
	IL_0d4c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_0d51: ldloc.1
	IL_0d52: ldfld class CardPointer GamePlayer::Pointer
	IL_0d57: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_0d5c: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)
	// 						if (gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) > 0)
	IL_0d61: ldloc.1
	IL_0d62: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0d67: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0d6c: ldloc.1
	IL_0d6d: ldfld class CardPointer GamePlayer::Pointer
	IL_0d72: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_0d77: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_0d7c: ldc.i4.0
	IL_0d7d: ble IL_0ede

	// 							if (gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) - 1].RangeStunned > 0)
	IL_0d82: ldloc.1
	IL_0d83: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0d88: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0d8d: ldloc.1
	IL_0d8e: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0d93: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0d98: ldloc.1
	IL_0d99: ldfld class CardPointer GamePlayer::Pointer
	IL_0d9e: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_0da3: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_0da8: ldc.i4.1
	IL_0da9: sub
	IL_0daa: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_0daf: ldfld int32 InGameEnemy::RangeStunned
	IL_0db4: ldc.i4.0
	IL_0db5: ble IL_0ea6

	// 								if (<cardIsRanged>5__8)
	IL_0dba: ldarg.0
	IL_0dbb: ldfld bool GamePlayer/'<PlayCard>d__194'::'<cardIsRanged>5__8'
	IL_0dc0: brfalse.s IL_0dff

	// 									<selectedEnemies>5__3.Add(gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) - 1]);
	IL_0dc2: ldarg.0
	IL_0dc3: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_0dc8: ldloc.1
	IL_0dc9: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0dce: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0dd3: ldloc.1
	IL_0dd4: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0dd9: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0dde: ldloc.1
	IL_0ddf: ldfld class CardPointer GamePlayer::Pointer
	IL_0de4: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_0de9: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_0dee: ldc.i4.1
	IL_0def: sub
	IL_0df0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_0df5: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)
	// 									gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Distant!", gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) - 1].transform.position - new Vector3(0f, gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) - 1].Graphics.Height / 1.5f, 0f)));
	IL_0dfa: br IL_0ede

	IL_0dff: ldloc.1
	IL_0e00: ldloc.1
	IL_0e01: ldloc.1
	IL_0e02: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_0e07: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_0e0c: ldstr "Distant!"
	IL_0e11: ldloc.1
	IL_0e12: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0e17: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0e1c: ldloc.1
	IL_0e1d: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0e22: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0e27: ldloc.1
	IL_0e28: ldfld class CardPointer GamePlayer::Pointer
	IL_0e2d: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_0e32: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_0e37: ldc.i4.1
	IL_0e38: sub
	IL_0e39: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_0e3e: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_0e43: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_0e48: ldc.r4 0.0
	IL_0e4d: ldloc.1
	IL_0e4e: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0e53: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0e58: ldloc.1
	IL_0e59: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0e5e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0e63: ldloc.1
	IL_0e64: ldfld class CardPointer GamePlayer::Pointer
	IL_0e69: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_0e6e: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_0e73: ldc.i4.1
	IL_0e74: sub
	IL_0e75: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_0e7a: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_0e7f: callvirt instance float32 EnemyGraphics::get_Height()
	IL_0e84: ldc.r4 1.5
	IL_0e89: div
	IL_0e8a: ldc.r4 0.0
	IL_0e8f: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_0e94: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_0e99: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_0e9e: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0ea3: pop
	// 								<selectedEnemies>5__3.Add(gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) - 1]);
	IL_0ea4: br.s IL_0ede

	IL_0ea6: ldarg.0
	IL_0ea7: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_0eac: ldloc.1
	IL_0ead: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0eb2: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0eb7: ldloc.1
	IL_0eb8: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0ebd: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0ec2: ldloc.1
	IL_0ec3: ldfld class CardPointer GamePlayer::Pointer
	IL_0ec8: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_0ecd: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_0ed2: ldc.i4.1
	IL_0ed3: sub
	IL_0ed4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_0ed9: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)

	// 						if (gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) < gamePlayer.CurrentRoom.CurrentEnemies.Count - 1)
	IL_0ede: ldloc.1
	IL_0edf: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0ee4: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0ee9: ldloc.1
	IL_0eea: ldfld class CardPointer GamePlayer::Pointer
	IL_0eef: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_0ef4: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_0ef9: ldloc.1
	IL_0efa: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0eff: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0f04: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_0f09: ldc.i4.1
	IL_0f0a: sub
	IL_0f0b: bge IL_106c

	// 							if (gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) + 1].RangeStunned > 0)
	IL_0f10: ldloc.1
	IL_0f11: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0f16: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0f1b: ldloc.1
	IL_0f1c: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0f21: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0f26: ldloc.1
	IL_0f27: ldfld class CardPointer GamePlayer::Pointer
	IL_0f2c: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_0f31: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_0f36: ldc.i4.1
	IL_0f37: add
	IL_0f38: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_0f3d: ldfld int32 InGameEnemy::RangeStunned
	IL_0f42: ldc.i4.0
	IL_0f43: ble IL_1034

	// 								if (<cardIsRanged>5__8)
	IL_0f48: ldarg.0
	IL_0f49: ldfld bool GamePlayer/'<PlayCard>d__194'::'<cardIsRanged>5__8'
	IL_0f4e: brfalse.s IL_0f8d

	// 									<selectedEnemies>5__3.Add(gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) + 1]);
	IL_0f50: ldarg.0
	IL_0f51: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_0f56: ldloc.1
	IL_0f57: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0f5c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0f61: ldloc.1
	IL_0f62: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0f67: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0f6c: ldloc.1
	IL_0f6d: ldfld class CardPointer GamePlayer::Pointer
	IL_0f72: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_0f77: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_0f7c: ldc.i4.1
	IL_0f7d: add
	IL_0f7e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_0f83: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)
	// 									gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Distant!", gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) + 1].transform.position - new Vector3(0f, gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) + 1].Graphics.Height / 1.5f, 0f)));
	IL_0f88: br IL_106c

	IL_0f8d: ldloc.1
	IL_0f8e: ldloc.1
	IL_0f8f: ldloc.1
	IL_0f90: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_0f95: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_0f9a: ldstr "Distant!"
	IL_0f9f: ldloc.1
	IL_0fa0: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0fa5: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0faa: ldloc.1
	IL_0fab: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0fb0: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0fb5: ldloc.1
	IL_0fb6: ldfld class CardPointer GamePlayer::Pointer
	IL_0fbb: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_0fc0: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_0fc5: ldc.i4.1
	IL_0fc6: add
	IL_0fc7: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_0fcc: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_0fd1: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_0fd6: ldc.r4 0.0
	IL_0fdb: ldloc.1
	IL_0fdc: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0fe1: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0fe6: ldloc.1
	IL_0fe7: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0fec: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_0ff1: ldloc.1
	IL_0ff2: ldfld class CardPointer GamePlayer::Pointer
	IL_0ff7: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_0ffc: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_1001: ldc.i4.1
	IL_1002: add
	IL_1003: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_1008: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_100d: callvirt instance float32 EnemyGraphics::get_Height()
	IL_1012: ldc.r4 1.5
	IL_1017: div
	IL_1018: ldc.r4 0.0
	IL_101d: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_1022: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_1027: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_102c: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_1031: pop
	// 								<selectedEnemies>5__3.Add(gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) + 1]);
	IL_1032: br.s IL_106c

	IL_1034: ldarg.0
	IL_1035: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_103a: ldloc.1
	IL_103b: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_1040: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_1045: ldloc.1
	IL_1046: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_104b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_1050: ldloc.1
	IL_1051: ldfld class CardPointer GamePlayer::Pointer
	IL_1056: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_105b: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_1060: ldc.i4.1
	IL_1061: add
	IL_1062: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_1067: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)

	// 				if (gamePlayer.Pointer.SelectedEnemy == null)
	IL_106c: ldloc.1
	IL_106d: ldfld class CardPointer GamePlayer::Pointer
	IL_1072: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_1077: ldnull
	IL_1078: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_107d: brfalse.s IL_10fb

	// 					gamePlayer.Back();
	IL_107f: ldloc.1
	IL_1080: call instance void GamePlayer::Back()
	// 					if (!specialUse)
	IL_1085: ldarg.0
	IL_1086: ldfld bool GamePlayer/'<PlayCard>d__194'::specialUse
	IL_108b: brtrue.s IL_109f

	// 						selectedCard.Graphics.Deselect();
	IL_108d: ldarg.0
	IL_108e: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_1093: ldfld class CardGraphics InGameCard::Graphics
	IL_1098: callvirt instance void CardGraphics::Deselect()
	// 					else if (gamePlayer.CurrentUsedItem != null)
	IL_109d: br.s IL_10c0

	IL_109f: ldloc.1
	IL_10a0: ldfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	IL_10a5: ldnull
	IL_10a6: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_10ab: brfalse.s IL_10c0

	// 						gamePlayer.CurrentUsedItem.CurrentUses++;
	IL_10ad: ldloc.1
	IL_10ae: ldfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	IL_10b3: dup
	IL_10b4: ldfld int32 InGamePassiveEquipment::CurrentUses
	IL_10b9: ldc.i4.1
	IL_10ba: add
	IL_10bb: stfld int32 InGamePassiveEquipment::CurrentUses

	// 					if ((bool)gamePlayer.Pointer.SelectedCard && gamePlayer.Pointer.SelectedCard != selectedCard)
	IL_10c0: ldloc.1
	IL_10c1: ldfld class CardPointer GamePlayer::Pointer
	IL_10c6: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_10cb: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_10d0: brfalse.s IL_10fb

	IL_10d2: ldloc.1
	IL_10d3: ldfld class CardPointer GamePlayer::Pointer
	IL_10d8: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_10dd: ldarg.0
	IL_10de: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_10e3: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_10e8: brfalse.s IL_10fb

	// 						gamePlayer.alternateMovedCard = gamePlayer.Pointer.SelectedCard;
	IL_10ea: ldloc.1
	IL_10eb: ldloc.1
	IL_10ec: ldfld class CardPointer GamePlayer::Pointer
	IL_10f1: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_10f6: stfld class InGameCard GamePlayer::alternateMovedCard

	// 				gamePlayer.draggedOnEnemy = false;
	IL_10fb: ldloc.1
	IL_10fc: ldc.i4.0
	IL_10fd: stfld bool GamePlayer::draggedOnEnemy

	// 			if (Input.GetMouseButtonDown(1) || (QuitOnBack.isOnAndroid && Input.GetKeyDown(KeyCode.Escape)))
	IL_1102: ldc.i4.1
	IL_1103: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButtonDown(int32)
	IL_1108: brtrue.s IL_111a

	IL_110a: ldsfld bool QuitOnBack::isOnAndroid
	IL_110f: brfalse.s IL_115b

	// 				gamePlayer.Back();
	IL_1111: ldc.i4.s 27
	IL_1113: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetKeyDown(valuetype [UnityEngine.CoreModule]UnityEngine.KeyCode)
	IL_1118: brfalse.s IL_115b

	IL_111a: ldloc.1
	IL_111b: call instance void GamePlayer::Back()
	// 				if (!specialUse)
	IL_1120: ldarg.0
	IL_1121: ldfld bool GamePlayer/'<PlayCard>d__194'::specialUse
	IL_1126: brtrue.s IL_113a

	// 					selectedCard.Graphics.Deselect();
	IL_1128: ldarg.0
	IL_1129: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_112e: ldfld class CardGraphics InGameCard::Graphics
	IL_1133: callvirt instance void CardGraphics::Deselect()
	// 				else if (gamePlayer.CurrentUsedItem != null)
	IL_1138: br.s IL_115b

	IL_113a: ldloc.1
	IL_113b: ldfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	IL_1140: ldnull
	IL_1141: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1146: brfalse.s IL_115b

	// 					gamePlayer.CurrentUsedItem.CurrentUses++;
	IL_1148: ldloc.1
	IL_1149: ldfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	IL_114e: dup
	IL_114f: ldfld int32 InGamePassiveEquipment::CurrentUses
	IL_1154: ldc.i4.1
	IL_1155: add
	IL_1156: stfld int32 InGamePassiveEquipment::CurrentUses

	// 			if (gamePlayer.CurrentStage == GameStage.PickCard)
	IL_115b: ldloc.1
	IL_115c: ldfld valuetype GameStage GamePlayer::CurrentStage
	IL_1161: ldc.i4.2
	IL_1162: bne.un IL_1200

	// 				if ((bool)gamePlayer.SoundObjects.PickCard && !specialUse)
	IL_1167: ldloc.1
	IL_1168: ldfld class GameSounds GamePlayer::SoundObjects
	IL_116d: ldfld class RandomSoundPlay GameSounds::PickCard
	IL_1172: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1177: brfalse.s IL_1191

	IL_1179: ldarg.0
	IL_117a: ldfld bool GamePlayer/'<PlayCard>d__194'::specialUse
	IL_117f: brtrue.s IL_1191

	// 					gamePlayer.SoundObjects.PickCard.PlaySound();
	IL_1181: ldloc.1
	IL_1182: ldfld class GameSounds GamePlayer::SoundObjects
	IL_1187: ldfld class RandomSoundPlay GameSounds::PickCard
	IL_118c: callvirt instance void RandomSoundPlay::PlaySound()

	// 				if (!specialUse)
	IL_1191: ldarg.0
	IL_1192: ldfld bool GamePlayer/'<PlayCard>d__194'::specialUse
	IL_1197: brtrue.s IL_11cd

	// 					gamePlayer.StartCoroutine(CardAnimations.MoveTo(selectedCard.gameObject, gamePlayer.CalculateCardPos(gamePlayer.PlayerHand.IndexOf(selectedCard)), gamePlayer.CardTravellingTime));
	IL_1199: ldloc.1
	IL_119a: ldarg.0
	IL_119b: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_11a0: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_11a5: ldloc.1
	IL_11a6: ldloc.1
	IL_11a7: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_11ac: ldarg.0
	IL_11ad: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_11b2: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::IndexOf(!0)
	IL_11b7: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_11bc: ldloc.1
	IL_11bd: ldfld float32 GamePlayer::CardTravellingTime
	IL_11c2: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_11c7: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_11cc: pop

	// 				gamePlayer.Pointer.SetCardsActive(cardsActive: true);
	IL_11cd: ldloc.1
	IL_11ce: ldfld class CardPointer GamePlayer::Pointer
	IL_11d3: ldc.i4.1
	IL_11d4: callvirt instance void CardPointer::SetCardsActive(bool)
	// 				gamePlayer.Pointer.SetEnemiesActive(enemiesActive: true);
	IL_11d9: ldloc.1
	IL_11da: ldfld class CardPointer GamePlayer::Pointer
	IL_11df: ldc.i4.1
	IL_11e0: callvirt instance void CardPointer::SetEnemiesActive(bool)
	// 				if ((bool)gamePlayer.SelectTargetText)
	IL_11e5: ldloc.1
	IL_11e6: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_11eb: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_11f0: brfalse.s IL_11fe

	// 					gamePlayer.SelectTargetText.SetActive(value: false);
	IL_11f2: ldloc.1
	IL_11f3: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_11f8: ldc.i4.0
	IL_11f9: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)

	// 				return false;
	IL_11fe: ldc.i4.0
	IL_11ff: ret

	// 			<>2__current = null;
	IL_1200: ldarg.0
	IL_1201: ldnull
	IL_1202: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 			<>1__state = 4;
	IL_1207: ldarg.0
	IL_1208: ldc.i4.4
	IL_1209: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 			return true;
	IL_120e: ldc.i4.1
	IL_120f: ret

	// 		<>1__state = -1;
	IL_1210: ldarg.0
	IL_1211: ldc.i4.m1
	IL_1212: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'

	// 		if (<selectedEnemies>5__3.Count == 0)
	IL_1217: ldarg.0
	IL_1218: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_121d: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_1222: brfalse IL_0b16

	// 		goto IL_1c57;
	IL_1227: br IL_1c57

	// 		if (<cardIsRanged>5__8)
	IL_122c: ldarg.0
	IL_122d: ldfld bool GamePlayer/'<PlayCard>d__194'::'<cardIsRanged>5__8'
	IL_1232: brfalse IL_132b

	// 			<selectedEnemies>5__3.Add(gamePlayer.CurrentRoom.CurrentEnemies[Random.Range(0, gamePlayer.CurrentRoom.CurrentEnemies.Count)]);
	IL_1237: ldarg.0
	IL_1238: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_123d: ldloc.1
	IL_123e: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_1243: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_1248: ldc.i4.0
	IL_1249: ldloc.1
	IL_124a: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_124f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_1254: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_1259: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
	IL_125e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_1263: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)
	// 			if (gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(<selectedEnemies>5__3[0]) > 0)
	IL_1268: ldloc.1
	IL_1269: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_126e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_1273: ldarg.0
	IL_1274: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_1279: ldc.i4.0
	IL_127a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_127f: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_1284: ldc.i4.0
	IL_1285: ble.s IL_12bd

	// 				<adjacentEnemies>5__4[0] = gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(<selectedEnemies>5__3[0]) - 1];
	IL_1287: ldarg.0
	IL_1288: ldfld class InGameEnemy[] GamePlayer/'<PlayCard>d__194'::'<adjacentEnemies>5__4'
	IL_128d: ldc.i4.0
	IL_128e: ldloc.1
	IL_128f: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_1294: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_1299: ldloc.1
	IL_129a: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_129f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_12a4: ldarg.0
	IL_12a5: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_12aa: ldc.i4.0
	IL_12ab: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_12b0: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_12b5: ldc.i4.1
	IL_12b6: sub
	IL_12b7: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_12bc: stelem.ref

	// 			if (gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(<selectedEnemies>5__3[0]) < gamePlayer.CurrentRoom.CurrentEnemies.Count - 1)
	IL_12bd: ldloc.1
	IL_12be: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_12c3: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_12c8: ldarg.0
	IL_12c9: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_12ce: ldc.i4.0
	IL_12cf: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_12d4: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_12d9: ldloc.1
	IL_12da: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_12df: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_12e4: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_12e9: ldc.i4.1
	IL_12ea: sub
	IL_12eb: bge IL_1c57

	// 				<adjacentEnemies>5__4[1] = gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(<selectedEnemies>5__3[0]) + 1];
	IL_12f0: ldarg.0
	IL_12f1: ldfld class InGameEnemy[] GamePlayer/'<PlayCard>d__194'::'<adjacentEnemies>5__4'
	IL_12f6: ldc.i4.1
	IL_12f7: ldloc.1
	IL_12f8: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_12fd: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_1302: ldloc.1
	IL_1303: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_1308: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_130d: ldarg.0
	IL_130e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_1313: ldc.i4.0
	IL_1314: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_1319: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_131e: ldc.i4.1
	IL_131f: add
	IL_1320: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_1325: stelem.ref
	// 			List<InGameEnemy> list3 = new List<InGameEnemy>();
	IL_1326: br IL_1c57

	IL_132b: newobj instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::.ctor()
	IL_1330: stloc.s 7
	// 			for (int num38 = 0; num38 < gamePlayer.CurrentRoom.CurrentEnemies.Count; num38++)
	IL_1332: ldc.i4.0
	IL_1333: stloc.s 8
	// 				if (gamePlayer.CurrentRoom.CurrentEnemies[num38].RangeStunned <= 0)
	IL_1335: br.s IL_1370
	// loop start (head: IL_1370)
		IL_1337: ldloc.1
		IL_1338: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_133d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_1342: ldloc.s 8
		IL_1344: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_1349: ldfld int32 InGameEnemy::RangeStunned
		IL_134e: ldc.i4.0
		IL_134f: bgt.s IL_136a

		// 					list3.Add(gamePlayer.CurrentRoom.CurrentEnemies[num38]);
		IL_1351: ldloc.s 7
		IL_1353: ldloc.1
		IL_1354: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_1359: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_135e: ldloc.s 8
		IL_1360: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_1365: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)

		// 			for (int num38 = 0; num38 < gamePlayer.CurrentRoom.CurrentEnemies.Count; num38++)
		IL_136a: ldloc.s 8
		IL_136c: ldc.i4.1
		IL_136d: add
		IL_136e: stloc.s 8

		// 			for (int num38 = 0; num38 < gamePlayer.CurrentRoom.CurrentEnemies.Count; num38++)
		IL_1370: ldloc.s 8
		IL_1372: ldloc.1
		IL_1373: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_1378: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_137d: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
		IL_1382: blt.s IL_1337
	// end loop

	// 			if (list3.Count <= 0)
	IL_1384: ldloc.s 7
	IL_1386: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_138b: ldc.i4.0
	IL_138c: ble IL_1473

	// 			<selectedEnemies>5__3.Add(list3[Random.Range(0, list3.Count)]);
	IL_1391: ldarg.0
	IL_1392: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_1397: ldloc.s 7
	IL_1399: ldc.i4.0
	IL_139a: ldloc.s 7
	IL_139c: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_13a1: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
	IL_13a6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_13ab: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)
	// 			if (gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(<selectedEnemies>5__3[0]) > 0)
	IL_13b0: ldloc.1
	IL_13b1: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_13b6: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_13bb: ldarg.0
	IL_13bc: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_13c1: ldc.i4.0
	IL_13c2: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_13c7: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_13cc: ldc.i4.0
	IL_13cd: ble.s IL_1405

	// 				<adjacentEnemies>5__4[0] = gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(<selectedEnemies>5__3[0]) - 1];
	IL_13cf: ldarg.0
	IL_13d0: ldfld class InGameEnemy[] GamePlayer/'<PlayCard>d__194'::'<adjacentEnemies>5__4'
	IL_13d5: ldc.i4.0
	IL_13d6: ldloc.1
	IL_13d7: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_13dc: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_13e1: ldloc.1
	IL_13e2: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_13e7: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_13ec: ldarg.0
	IL_13ed: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_13f2: ldc.i4.0
	IL_13f3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_13f8: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_13fd: ldc.i4.1
	IL_13fe: sub
	IL_13ff: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_1404: stelem.ref

	// 			if (gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(<selectedEnemies>5__3[0]) < gamePlayer.CurrentRoom.CurrentEnemies.Count - 1)
	IL_1405: ldloc.1
	IL_1406: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_140b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_1410: ldarg.0
	IL_1411: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_1416: ldc.i4.0
	IL_1417: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_141c: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_1421: ldloc.1
	IL_1422: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_1427: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_142c: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_1431: ldc.i4.1
	IL_1432: sub
	IL_1433: bge IL_1c57

	// 				<adjacentEnemies>5__4[1] = gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(<selectedEnemies>5__3[0]) + 1];
	IL_1438: ldarg.0
	IL_1439: ldfld class InGameEnemy[] GamePlayer/'<PlayCard>d__194'::'<adjacentEnemies>5__4'
	IL_143e: ldc.i4.1
	IL_143f: ldloc.1
	IL_1440: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_1445: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_144a: ldloc.1
	IL_144b: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_1450: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_1455: ldarg.0
	IL_1456: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_145b: ldc.i4.0
	IL_145c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_1461: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_1466: ldc.i4.1
	IL_1467: add
	IL_1468: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_146d: stelem.ref
	// 		goto IL_1c57;
	IL_146e: br IL_1c57

	// 				for (int num39 = 0; num39 < gamePlayer.CurrentRoom.CurrentEnemies.Count; num39++)
	IL_1473: ldc.i4.0
	IL_1474: stloc.s 9
	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Distant!", gamePlayer.CurrentRoom.CurrentEnemies[num39].transform.position - new Vector3(0f, gamePlayer.CurrentRoom.CurrentEnemies[num39].Graphics.Height / 1.5f, 0f)));
	IL_1476: br.s IL_14ed
	// loop start (head: IL_14ed)
		IL_1478: ldloc.1
		IL_1479: ldloc.1
		IL_147a: ldloc.1
		IL_147b: ldfld class TextObjects GamePlayer::TextPrefabs
		IL_1480: ldfld class AnimatedText TextObjects::EnemyStunned
		IL_1485: ldstr "Distant!"
		IL_148a: ldloc.1
		IL_148b: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_1490: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_1495: ldloc.s 9
		IL_1497: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_149c: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
		IL_14a1: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
		IL_14a6: ldc.r4 0.0
		IL_14ab: ldloc.1
		IL_14ac: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_14b1: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_14b6: ldloc.s 9
		IL_14b8: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_14bd: ldfld class EnemyGraphics InGameEnemy::Graphics
		IL_14c2: callvirt instance float32 EnemyGraphics::get_Height()
		IL_14c7: ldc.r4 1.5
		IL_14cc: div
		IL_14cd: ldc.r4 0.0
		IL_14d2: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
		IL_14d7: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
		IL_14dc: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
		IL_14e1: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
		IL_14e6: pop
		// 				for (int num39 = 0; num39 < gamePlayer.CurrentRoom.CurrentEnemies.Count; num39++)
		IL_14e7: ldloc.s 9
		IL_14e9: ldc.i4.1
		IL_14ea: add
		IL_14eb: stloc.s 9

		// 				for (int num39 = 0; num39 < gamePlayer.CurrentRoom.CurrentEnemies.Count; num39++)
		IL_14ed: ldloc.s 9
		IL_14ef: ldloc.1
		IL_14f0: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_14f5: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_14fa: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
		IL_14ff: blt IL_1478
	// end loop

	// 				gamePlayer.Back();
	IL_1504: ldloc.1
	IL_1505: call instance void GamePlayer::Back()
	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(selectedCard.gameObject, gamePlayer.CalculateCardPos(gamePlayer.PlayerHand.IndexOf(selectedCard)), gamePlayer.CardTravellingTime));
	IL_150a: ldarg.0
	IL_150b: ldloc.1
	IL_150c: ldarg.0
	IL_150d: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_1512: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_1517: ldloc.1
	IL_1518: ldloc.1
	IL_1519: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_151e: ldarg.0
	IL_151f: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_1524: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::IndexOf(!0)
	IL_1529: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_152e: ldloc.1
	IL_152f: ldfld float32 GamePlayer::CardTravellingTime
	IL_1534: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_1539: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_153e: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 				<>1__state = 5;
	IL_1543: ldarg.0
	IL_1544: ldc.i4.5
	IL_1545: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 				return true;
	IL_154a: ldc.i4.1
	IL_154b: ret

	// 		<>1__state = -1;
	IL_154c: ldarg.0
	IL_154d: ldc.i4.m1
	IL_154e: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		gamePlayer.Pointer.SetCardsActive(cardsActive: true);
	IL_1553: ldloc.1
	IL_1554: ldfld class CardPointer GamePlayer::Pointer
	IL_1559: ldc.i4.1
	IL_155a: callvirt instance void CardPointer::SetCardsActive(bool)
	// 		gamePlayer.Pointer.SetEnemiesActive(enemiesActive: true);
	IL_155f: ldloc.1
	IL_1560: ldfld class CardPointer GamePlayer::Pointer
	IL_1565: ldc.i4.1
	IL_1566: callvirt instance void CardPointer::SetEnemiesActive(bool)
	// 		return false;
	IL_156b: ldc.i4.0
	IL_156c: ret

	// 		if (<cardIsRanged>5__8)
	IL_156d: ldarg.0
	IL_156e: ldfld bool GamePlayer/'<PlayCard>d__194'::'<cardIsRanged>5__8'
	IL_1573: brfalse.s IL_1590

	// 			<selectedEnemies>5__3.AddRange(gamePlayer.CurrentRoom.CurrentEnemies);
	IL_1575: ldarg.0
	IL_1576: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_157b: ldloc.1
	IL_157c: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_1581: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_1586: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::AddRange(class [netstandard]System.Collections.Generic.IEnumerable`1<!0>)
	// 			List<InGameEnemy> list5 = new List<InGameEnemy>();
	IL_158b: br IL_1c57

	IL_1590: newobj instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::.ctor()
	IL_1595: stloc.s 10
	// 			for (int num72 = 0; num72 < gamePlayer.CurrentRoom.CurrentEnemies.Count; num72++)
	IL_1597: ldc.i4.0
	IL_1598: stloc.s 11
	// 				if (gamePlayer.CurrentRoom.CurrentEnemies[num72].RangeStunned <= 0)
	IL_159a: br IL_1649
	// loop start (head: IL_1649)
		IL_159f: ldloc.1
		IL_15a0: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_15a5: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_15aa: ldloc.s 11
		IL_15ac: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_15b1: ldfld int32 InGameEnemy::RangeStunned
		IL_15b6: ldc.i4.0
		IL_15b7: bgt.s IL_15d4

		// 					list5.Add(gamePlayer.CurrentRoom.CurrentEnemies[num72]);
		IL_15b9: ldloc.s 10
		IL_15bb: ldloc.1
		IL_15bc: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_15c1: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_15c6: ldloc.s 11
		IL_15c8: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_15cd: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)
		// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Distant!", gamePlayer.CurrentRoom.CurrentEnemies[num72].transform.position - new Vector3(0f, gamePlayer.CurrentRoom.CurrentEnemies[num72].Graphics.Height / 1.5f, 0f)));
		IL_15d2: br.s IL_1643

		IL_15d4: ldloc.1
		IL_15d5: ldloc.1
		IL_15d6: ldloc.1
		IL_15d7: ldfld class TextObjects GamePlayer::TextPrefabs
		IL_15dc: ldfld class AnimatedText TextObjects::EnemyStunned
		IL_15e1: ldstr "Distant!"
		IL_15e6: ldloc.1
		IL_15e7: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_15ec: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_15f1: ldloc.s 11
		IL_15f3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_15f8: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
		IL_15fd: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
		IL_1602: ldc.r4 0.0
		IL_1607: ldloc.1
		IL_1608: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_160d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_1612: ldloc.s 11
		IL_1614: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_1619: ldfld class EnemyGraphics InGameEnemy::Graphics
		IL_161e: callvirt instance float32 EnemyGraphics::get_Height()
		IL_1623: ldc.r4 1.5
		IL_1628: div
		IL_1629: ldc.r4 0.0
		IL_162e: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
		IL_1633: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
		IL_1638: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
		IL_163d: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
		IL_1642: pop

		// 			for (int num72 = 0; num72 < gamePlayer.CurrentRoom.CurrentEnemies.Count; num72++)
		IL_1643: ldloc.s 11
		IL_1645: ldc.i4.1
		IL_1646: add
		IL_1647: stloc.s 11

		// 			for (int num72 = 0; num72 < gamePlayer.CurrentRoom.CurrentEnemies.Count; num72++)
		IL_1649: ldloc.s 11
		IL_164b: ldloc.1
		IL_164c: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_1651: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_1656: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
		IL_165b: blt IL_159f
	// end loop

	// 			if (list5.Count > 0)
	IL_1660: ldloc.s 10
	IL_1662: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_1667: ldc.i4.0
	IL_1668: ble.s IL_167c

	// 				<selectedEnemies>5__3.AddRange(list5);
	IL_166a: ldarg.0
	IL_166b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_1670: ldloc.s 10
	IL_1672: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::AddRange(class [netstandard]System.Collections.Generic.IEnumerable`1<!0>)
	// 			else if (!selectedCard.Model.AlwaysPlay)
	IL_1677: br IL_1c57

	IL_167c: ldarg.0
	IL_167d: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_1682: ldfld class Card InGameCard::Model
	IL_1687: ldfld bool Card::AlwaysPlay
	IL_168c: brtrue IL_1c57

	// 				gamePlayer.Back();
	IL_1691: ldloc.1
	IL_1692: call instance void GamePlayer::Back()
	// 				if (!specialUse)
	IL_1697: ldarg.0
	IL_1698: ldfld bool GamePlayer/'<PlayCard>d__194'::specialUse
	IL_169d: brtrue.s IL_16b1

	// 					selectedCard.Graphics.Deselect();
	IL_169f: ldarg.0
	IL_16a0: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_16a5: ldfld class CardGraphics InGameCard::Graphics
	IL_16aa: callvirt instance void CardGraphics::Deselect()
	// 				else if (gamePlayer.CurrentUsedItem != null)
	IL_16af: br.s IL_16d2

	IL_16b1: ldloc.1
	IL_16b2: ldfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	IL_16b7: ldnull
	IL_16b8: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_16bd: brfalse.s IL_16d2

	// 					gamePlayer.CurrentUsedItem.CurrentUses++;
	IL_16bf: ldloc.1
	IL_16c0: ldfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	IL_16c5: dup
	IL_16c6: ldfld int32 InGamePassiveEquipment::CurrentUses
	IL_16cb: ldc.i4.1
	IL_16cc: add
	IL_16cd: stfld int32 InGamePassiveEquipment::CurrentUses

	// 				if ((bool)gamePlayer.SoundObjects.PickCard && !specialUse)
	IL_16d2: ldloc.1
	IL_16d3: ldfld class GameSounds GamePlayer::SoundObjects
	IL_16d8: ldfld class RandomSoundPlay GameSounds::PickCard
	IL_16dd: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_16e2: brfalse.s IL_16fc

	IL_16e4: ldarg.0
	IL_16e5: ldfld bool GamePlayer/'<PlayCard>d__194'::specialUse
	IL_16ea: brtrue.s IL_16fc

	// 					gamePlayer.SoundObjects.PickCard.PlaySound();
	IL_16ec: ldloc.1
	IL_16ed: ldfld class GameSounds GamePlayer::SoundObjects
	IL_16f2: ldfld class RandomSoundPlay GameSounds::PickCard
	IL_16f7: callvirt instance void RandomSoundPlay::PlaySound()

	// 				if (!specialUse)
	IL_16fc: ldarg.0
	IL_16fd: ldfld bool GamePlayer/'<PlayCard>d__194'::specialUse
	IL_1702: brtrue.s IL_1738

	// 					gamePlayer.StartCoroutine(CardAnimations.MoveTo(selectedCard.gameObject, gamePlayer.CalculateCardPos(gamePlayer.PlayerHand.IndexOf(selectedCard)), gamePlayer.CardTravellingTime));
	IL_1704: ldloc.1
	IL_1705: ldarg.0
	IL_1706: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_170b: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_1710: ldloc.1
	IL_1711: ldloc.1
	IL_1712: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_1717: ldarg.0
	IL_1718: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_171d: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::IndexOf(!0)
	IL_1722: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_1727: ldloc.1
	IL_1728: ldfld float32 GamePlayer::CardTravellingTime
	IL_172d: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_1732: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_1737: pop

	// 				gamePlayer.Pointer.SetCardsActive(cardsActive: true);
	IL_1738: ldloc.1
	IL_1739: ldfld class CardPointer GamePlayer::Pointer
	IL_173e: ldc.i4.1
	IL_173f: callvirt instance void CardPointer::SetCardsActive(bool)
	// 				gamePlayer.Pointer.SetEnemiesActive(enemiesActive: true);
	IL_1744: ldloc.1
	IL_1745: ldfld class CardPointer GamePlayer::Pointer
	IL_174a: ldc.i4.1
	IL_174b: callvirt instance void CardPointer::SetEnemiesActive(bool)
	// 				return false;
	IL_1750: ldc.i4.0
	IL_1751: ret

	// 		gamePlayer.Pointer.SetEnemiesActive(enemiesActive: true);
	IL_1752: ldloc.1
	IL_1753: ldfld class CardPointer GamePlayer::Pointer
	IL_1758: ldc.i4.1
	IL_1759: callvirt instance void CardPointer::SetEnemiesActive(bool)
	// 		if ((bool)gamePlayer.SelectTargetText)
	IL_175e: ldloc.1
	IL_175f: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_1764: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1769: brfalse IL_1c47

	// 			gamePlayer.SelectTargetText.SetActive(value: true);
	IL_176e: ldloc.1
	IL_176f: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_1774: ldc.i4.1
	IL_1775: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// 			if (QuitOnBack.isOnAndroid)
	IL_177a: ldsfld bool QuitOnBack::isOnAndroid
	IL_177f: brfalse IL_1c47

	// 				gamePlayer.selectTargetTrueText.text = "Tap on a target";
	IL_1784: ldloc.1
	IL_1785: ldfld class [UnityEngine.UI]UnityEngine.UI.Text GamePlayer::selectTargetTrueText
	IL_178a: ldstr "Tap on a target"
	IL_178f: callvirt instance void [UnityEngine.UI]UnityEngine.UI.Text::set_text(string)
	// 				gamePlayer.AlignDragText(1);
	IL_1794: ldloc.1
	IL_1795: ldc.i4.1
	IL_1796: call instance void GamePlayer::AlignDragText(int32)
	// 		goto IL_1c47;
	IL_179b: br IL_1c47

	// 			if ((Input.GetMouseButtonDown(0) && !QuitOnBack.isOnAndroid) || (QuitOnBack.isOnAndroid && Input.GetMouseButtonUp(0) && MobileInput.Tap) || gamePlayer.draggedOnEnemy)
	IL_17a0: ldc.i4.0
	IL_17a1: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButtonDown(int32)
	IL_17a6: brfalse.s IL_17af

	IL_17a8: ldsfld bool QuitOnBack::isOnAndroid
	IL_17ad: brfalse.s IL_17d0

	// (no C# code)
	IL_17af: ldsfld bool QuitOnBack::isOnAndroid
	IL_17b4: brfalse.s IL_17c5

	IL_17b6: ldc.i4.0
	IL_17b7: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButtonUp(int32)
	IL_17bc: brfalse.s IL_17c5

	IL_17be: call bool MobileInput::get_Tap()
	IL_17c3: brtrue.s IL_17d0

	// 				if ((bool)gamePlayer.Pointer.SelectedEnemy)
	IL_17c5: ldloc.1
	IL_17c6: ldfld bool GamePlayer::draggedOnEnemy
	IL_17cb: brfalse IL_1b32

	IL_17d0: ldloc.1
	IL_17d1: ldfld class CardPointer GamePlayer::Pointer
	IL_17d6: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_17db: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_17e0: brfalse IL_1a9c

	// 					if (gamePlayer.Pointer.SelectedEnemy.RangeStunned > 0)
	IL_17e5: ldloc.1
	IL_17e6: ldfld class CardPointer GamePlayer::Pointer
	IL_17eb: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_17f0: ldfld int32 InGameEnemy::RangeStunned
	IL_17f5: ldc.i4.0
	IL_17f6: ble IL_19cf

	// 						if (<cardIsRanged>5__8)
	IL_17fb: ldarg.0
	IL_17fc: ldfld bool GamePlayer/'<PlayCard>d__194'::'<cardIsRanged>5__8'
	IL_1801: brfalse IL_18db

	// 							<selectedEnemies>5__3.Add(gamePlayer.Pointer.SelectedEnemy);
	IL_1806: ldarg.0
	IL_1807: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_180c: ldloc.1
	IL_180d: ldfld class CardPointer GamePlayer::Pointer
	IL_1812: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_1817: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)
	// 							if (gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) > 0)
	IL_181c: ldloc.1
	IL_181d: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_1822: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_1827: ldloc.1
	IL_1828: ldfld class CardPointer GamePlayer::Pointer
	IL_182d: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_1832: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_1837: ldc.i4.0
	IL_1838: ble.s IL_186f

	// 								<adjacentEnemies>5__4[0] = gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) - 1];
	IL_183a: ldarg.0
	IL_183b: ldfld class InGameEnemy[] GamePlayer/'<PlayCard>d__194'::'<adjacentEnemies>5__4'
	IL_1840: ldc.i4.0
	IL_1841: ldloc.1
	IL_1842: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_1847: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_184c: ldloc.1
	IL_184d: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_1852: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_1857: ldloc.1
	IL_1858: ldfld class CardPointer GamePlayer::Pointer
	IL_185d: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_1862: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_1867: ldc.i4.1
	IL_1868: sub
	IL_1869: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_186e: stelem.ref

	// 							if (gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) < gamePlayer.CurrentRoom.CurrentEnemies.Count - 1)
	IL_186f: ldloc.1
	IL_1870: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_1875: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_187a: ldloc.1
	IL_187b: ldfld class CardPointer GamePlayer::Pointer
	IL_1880: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_1885: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_188a: ldloc.1
	IL_188b: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_1890: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_1895: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_189a: ldc.i4.1
	IL_189b: sub
	IL_189c: bge IL_1a9c

	// 								<adjacentEnemies>5__4[1] = gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) + 1];
	IL_18a1: ldarg.0
	IL_18a2: ldfld class InGameEnemy[] GamePlayer/'<PlayCard>d__194'::'<adjacentEnemies>5__4'
	IL_18a7: ldc.i4.1
	IL_18a8: ldloc.1
	IL_18a9: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_18ae: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_18b3: ldloc.1
	IL_18b4: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_18b9: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_18be: ldloc.1
	IL_18bf: ldfld class CardPointer GamePlayer::Pointer
	IL_18c4: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_18c9: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_18ce: ldc.i4.1
	IL_18cf: add
	IL_18d0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_18d5: stelem.ref
	// 							gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Distant!", gamePlayer.Pointer.SelectedEnemy.transform.position - new Vector3(0f, gamePlayer.Pointer.SelectedEnemy.Graphics.Height / 1.5f, 0f)));
	IL_18d6: br IL_1a9c

	IL_18db: ldloc.1
	IL_18dc: ldloc.1
	IL_18dd: ldloc.1
	IL_18de: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_18e3: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_18e8: ldstr "Distant!"
	IL_18ed: ldloc.1
	IL_18ee: ldfld class CardPointer GamePlayer::Pointer
	IL_18f3: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_18f8: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_18fd: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_1902: ldc.r4 0.0
	IL_1907: ldloc.1
	IL_1908: ldfld class CardPointer GamePlayer::Pointer
	IL_190d: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_1912: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_1917: callvirt instance float32 EnemyGraphics::get_Height()
	IL_191c: ldc.r4 1.5
	IL_1921: div
	IL_1922: ldc.r4 0.0
	IL_1927: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_192c: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_1931: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_1936: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_193b: pop
	// 							if (gamePlayer.draggedOnEnemy)
	IL_193c: ldloc.1
	IL_193d: ldfld bool GamePlayer::draggedOnEnemy
	IL_1942: brfalse IL_1a9c

	// 								gamePlayer.Back();
	IL_1947: ldloc.1
	IL_1948: call instance void GamePlayer::Back()
	// 								if (!specialUse)
	IL_194d: ldarg.0
	IL_194e: ldfld bool GamePlayer/'<PlayCard>d__194'::specialUse
	IL_1953: brtrue.s IL_1967

	// 									selectedCard.Graphics.Deselect();
	IL_1955: ldarg.0
	IL_1956: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_195b: ldfld class CardGraphics InGameCard::Graphics
	IL_1960: callvirt instance void CardGraphics::Deselect()
	// 								else if (gamePlayer.CurrentUsedItem != null)
	IL_1965: br.s IL_1988

	IL_1967: ldloc.1
	IL_1968: ldfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	IL_196d: ldnull
	IL_196e: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1973: brfalse.s IL_1988

	// 									gamePlayer.CurrentUsedItem.CurrentUses++;
	IL_1975: ldloc.1
	IL_1976: ldfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	IL_197b: dup
	IL_197c: ldfld int32 InGamePassiveEquipment::CurrentUses
	IL_1981: ldc.i4.1
	IL_1982: add
	IL_1983: stfld int32 InGamePassiveEquipment::CurrentUses

	// 								if ((bool)gamePlayer.Pointer.SelectedCard && gamePlayer.Pointer.SelectedCard != selectedCard)
	IL_1988: ldloc.1
	IL_1989: ldfld class CardPointer GamePlayer::Pointer
	IL_198e: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_1993: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1998: brfalse.s IL_19c3

	IL_199a: ldloc.1
	IL_199b: ldfld class CardPointer GamePlayer::Pointer
	IL_19a0: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_19a5: ldarg.0
	IL_19a6: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_19ab: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_19b0: brfalse.s IL_19c3

	// 									gamePlayer.alternateMovedCard = gamePlayer.Pointer.SelectedCard;
	IL_19b2: ldloc.1
	IL_19b3: ldloc.1
	IL_19b4: ldfld class CardPointer GamePlayer::Pointer
	IL_19b9: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_19be: stfld class InGameCard GamePlayer::alternateMovedCard

	// 								gamePlayer.draggedOnEnemy = false;
	IL_19c3: ldloc.1
	IL_19c4: ldc.i4.0
	IL_19c5: stfld bool GamePlayer::draggedOnEnemy
	// 						<selectedEnemies>5__3.Add(gamePlayer.Pointer.SelectedEnemy);
	IL_19ca: br IL_1a9c

	IL_19cf: ldarg.0
	IL_19d0: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_19d5: ldloc.1
	IL_19d6: ldfld class CardPointer GamePlayer::Pointer
	IL_19db: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_19e0: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)
	// 						if (gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) > 0)
	IL_19e5: ldloc.1
	IL_19e6: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_19eb: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_19f0: ldloc.1
	IL_19f1: ldfld class CardPointer GamePlayer::Pointer
	IL_19f6: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_19fb: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_1a00: ldc.i4.0
	IL_1a01: ble.s IL_1a38

	// 							<adjacentEnemies>5__4[0] = gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) - 1];
	IL_1a03: ldarg.0
	IL_1a04: ldfld class InGameEnemy[] GamePlayer/'<PlayCard>d__194'::'<adjacentEnemies>5__4'
	IL_1a09: ldc.i4.0
	IL_1a0a: ldloc.1
	IL_1a0b: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_1a10: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_1a15: ldloc.1
	IL_1a16: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_1a1b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_1a20: ldloc.1
	IL_1a21: ldfld class CardPointer GamePlayer::Pointer
	IL_1a26: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_1a2b: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_1a30: ldc.i4.1
	IL_1a31: sub
	IL_1a32: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_1a37: stelem.ref

	// 						if (gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) < gamePlayer.CurrentRoom.CurrentEnemies.Count - 1)
	IL_1a38: ldloc.1
	IL_1a39: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_1a3e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_1a43: ldloc.1
	IL_1a44: ldfld class CardPointer GamePlayer::Pointer
	IL_1a49: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_1a4e: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_1a53: ldloc.1
	IL_1a54: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_1a59: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_1a5e: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_1a63: ldc.i4.1
	IL_1a64: sub
	IL_1a65: bge.s IL_1a9c

	// 							<adjacentEnemies>5__4[1] = gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.Pointer.SelectedEnemy) + 1];
	IL_1a67: ldarg.0
	IL_1a68: ldfld class InGameEnemy[] GamePlayer/'<PlayCard>d__194'::'<adjacentEnemies>5__4'
	IL_1a6d: ldc.i4.1
	IL_1a6e: ldloc.1
	IL_1a6f: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_1a74: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_1a79: ldloc.1
	IL_1a7a: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_1a7f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_1a84: ldloc.1
	IL_1a85: ldfld class CardPointer GamePlayer::Pointer
	IL_1a8a: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_1a8f: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_1a94: ldc.i4.1
	IL_1a95: add
	IL_1a96: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_1a9b: stelem.ref

	// 				if (gamePlayer.Pointer.SelectedEnemy == null)
	IL_1a9c: ldloc.1
	IL_1a9d: ldfld class CardPointer GamePlayer::Pointer
	IL_1aa2: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_1aa7: ldnull
	IL_1aa8: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1aad: brfalse.s IL_1b2b

	// 					gamePlayer.Back();
	IL_1aaf: ldloc.1
	IL_1ab0: call instance void GamePlayer::Back()
	// 					if (!specialUse)
	IL_1ab5: ldarg.0
	IL_1ab6: ldfld bool GamePlayer/'<PlayCard>d__194'::specialUse
	IL_1abb: brtrue.s IL_1acf

	// 						selectedCard.Graphics.Deselect();
	IL_1abd: ldarg.0
	IL_1abe: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_1ac3: ldfld class CardGraphics InGameCard::Graphics
	IL_1ac8: callvirt instance void CardGraphics::Deselect()
	// 					else if (gamePlayer.CurrentUsedItem != null)
	IL_1acd: br.s IL_1af0

	IL_1acf: ldloc.1
	IL_1ad0: ldfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	IL_1ad5: ldnull
	IL_1ad6: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1adb: brfalse.s IL_1af0

	// 						gamePlayer.CurrentUsedItem.CurrentUses++;
	IL_1add: ldloc.1
	IL_1ade: ldfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	IL_1ae3: dup
	IL_1ae4: ldfld int32 InGamePassiveEquipment::CurrentUses
	IL_1ae9: ldc.i4.1
	IL_1aea: add
	IL_1aeb: stfld int32 InGamePassiveEquipment::CurrentUses

	// 					if ((bool)gamePlayer.Pointer.SelectedCard && gamePlayer.Pointer.SelectedCard != selectedCard)
	IL_1af0: ldloc.1
	IL_1af1: ldfld class CardPointer GamePlayer::Pointer
	IL_1af6: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_1afb: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1b00: brfalse.s IL_1b2b

	IL_1b02: ldloc.1
	IL_1b03: ldfld class CardPointer GamePlayer::Pointer
	IL_1b08: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_1b0d: ldarg.0
	IL_1b0e: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_1b13: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1b18: brfalse.s IL_1b2b

	// 						gamePlayer.alternateMovedCard = gamePlayer.Pointer.SelectedCard;
	IL_1b1a: ldloc.1
	IL_1b1b: ldloc.1
	IL_1b1c: ldfld class CardPointer GamePlayer::Pointer
	IL_1b21: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_1b26: stfld class InGameCard GamePlayer::alternateMovedCard

	// 				gamePlayer.draggedOnEnemy = false;
	IL_1b2b: ldloc.1
	IL_1b2c: ldc.i4.0
	IL_1b2d: stfld bool GamePlayer::draggedOnEnemy

	// 			if (Input.GetMouseButtonDown(1) || (QuitOnBack.isOnAndroid && Input.GetKeyDown(KeyCode.Escape)))
	IL_1b32: ldc.i4.1
	IL_1b33: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButtonDown(int32)
	IL_1b38: brtrue.s IL_1b4a

	IL_1b3a: ldsfld bool QuitOnBack::isOnAndroid
	IL_1b3f: brfalse.s IL_1b8b

	// 				gamePlayer.Back();
	IL_1b41: ldc.i4.s 27
	IL_1b43: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetKeyDown(valuetype [UnityEngine.CoreModule]UnityEngine.KeyCode)
	IL_1b48: brfalse.s IL_1b8b

	IL_1b4a: ldloc.1
	IL_1b4b: call instance void GamePlayer::Back()
	// 				if (!specialUse)
	IL_1b50: ldarg.0
	IL_1b51: ldfld bool GamePlayer/'<PlayCard>d__194'::specialUse
	IL_1b56: brtrue.s IL_1b6a

	// 					selectedCard.Graphics.Deselect();
	IL_1b58: ldarg.0
	IL_1b59: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_1b5e: ldfld class CardGraphics InGameCard::Graphics
	IL_1b63: callvirt instance void CardGraphics::Deselect()
	// 				else if (gamePlayer.CurrentUsedItem != null)
	IL_1b68: br.s IL_1b8b

	IL_1b6a: ldloc.1
	IL_1b6b: ldfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	IL_1b70: ldnull
	IL_1b71: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1b76: brfalse.s IL_1b8b

	// 					gamePlayer.CurrentUsedItem.CurrentUses++;
	IL_1b78: ldloc.1
	IL_1b79: ldfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	IL_1b7e: dup
	IL_1b7f: ldfld int32 InGamePassiveEquipment::CurrentUses
	IL_1b84: ldc.i4.1
	IL_1b85: add
	IL_1b86: stfld int32 InGamePassiveEquipment::CurrentUses

	// 			if (gamePlayer.CurrentStage == GameStage.PickCard)
	IL_1b8b: ldloc.1
	IL_1b8c: ldfld valuetype GameStage GamePlayer::CurrentStage
	IL_1b91: ldc.i4.2
	IL_1b92: bne.un IL_1c30

	// 				if ((bool)gamePlayer.SoundObjects.PickCard && !specialUse)
	IL_1b97: ldloc.1
	IL_1b98: ldfld class GameSounds GamePlayer::SoundObjects
	IL_1b9d: ldfld class RandomSoundPlay GameSounds::PickCard
	IL_1ba2: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1ba7: brfalse.s IL_1bc1

	IL_1ba9: ldarg.0
	IL_1baa: ldfld bool GamePlayer/'<PlayCard>d__194'::specialUse
	IL_1baf: brtrue.s IL_1bc1

	// 					gamePlayer.SoundObjects.PickCard.PlaySound();
	IL_1bb1: ldloc.1
	IL_1bb2: ldfld class GameSounds GamePlayer::SoundObjects
	IL_1bb7: ldfld class RandomSoundPlay GameSounds::PickCard
	IL_1bbc: callvirt instance void RandomSoundPlay::PlaySound()

	// 				if (!specialUse)
	IL_1bc1: ldarg.0
	IL_1bc2: ldfld bool GamePlayer/'<PlayCard>d__194'::specialUse
	IL_1bc7: brtrue.s IL_1bfd

	// 					gamePlayer.StartCoroutine(CardAnimations.MoveTo(selectedCard.gameObject, gamePlayer.CalculateCardPos(gamePlayer.PlayerHand.IndexOf(selectedCard)), gamePlayer.CardTravellingTime));
	IL_1bc9: ldloc.1
	IL_1bca: ldarg.0
	IL_1bcb: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_1bd0: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_1bd5: ldloc.1
	IL_1bd6: ldloc.1
	IL_1bd7: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_1bdc: ldarg.0
	IL_1bdd: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_1be2: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::IndexOf(!0)
	IL_1be7: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_1bec: ldloc.1
	IL_1bed: ldfld float32 GamePlayer::CardTravellingTime
	IL_1bf2: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_1bf7: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_1bfc: pop

	// 				gamePlayer.Pointer.SetCardsActive(cardsActive: true);
	IL_1bfd: ldloc.1
	IL_1bfe: ldfld class CardPointer GamePlayer::Pointer
	IL_1c03: ldc.i4.1
	IL_1c04: callvirt instance void CardPointer::SetCardsActive(bool)
	// 				gamePlayer.Pointer.SetEnemiesActive(enemiesActive: true);
	IL_1c09: ldloc.1
	IL_1c0a: ldfld class CardPointer GamePlayer::Pointer
	IL_1c0f: ldc.i4.1
	IL_1c10: callvirt instance void CardPointer::SetEnemiesActive(bool)
	// 				if ((bool)gamePlayer.SelectTargetText)
	IL_1c15: ldloc.1
	IL_1c16: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_1c1b: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1c20: brfalse.s IL_1c2e

	// 					gamePlayer.SelectTargetText.SetActive(value: false);
	IL_1c22: ldloc.1
	IL_1c23: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_1c28: ldc.i4.0
	IL_1c29: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)

	// 				return false;
	IL_1c2e: ldc.i4.0
	IL_1c2f: ret

	// 			<>2__current = null;
	IL_1c30: ldarg.0
	IL_1c31: ldnull
	IL_1c32: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 			<>1__state = 6;
	IL_1c37: ldarg.0
	IL_1c38: ldc.i4.6
	IL_1c39: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 			return true;
	IL_1c3e: ldc.i4.1
	IL_1c3f: ret

	// 		<>1__state = -1;
	IL_1c40: ldarg.0
	IL_1c41: ldc.i4.m1
	IL_1c42: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'

	// 		if (<selectedEnemies>5__3.Count == 0)
	IL_1c47: ldarg.0
	IL_1c48: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_1c4d: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_1c52: brfalse IL_17a0

	// 		if (!gamePlayer.playingInitialCards)
	IL_1c57: ldloc.1
	IL_1c58: ldfld bool GamePlayer::playingInitialCards
	IL_1c5d: brtrue.s IL_1c66

	// 			gamePlayer.CanDoMulligan = false;
	IL_1c5f: ldloc.1
	IL_1c60: ldc.i4.0
	IL_1c61: stfld bool GamePlayer::CanDoMulligan

	// 		if ((bool)gamePlayer.SelectTargetText)
	IL_1c66: ldloc.1
	IL_1c67: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_1c6c: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1c71: brfalse.s IL_1c7f

	// 			gamePlayer.SelectTargetText.SetActive(value: false);
	IL_1c73: ldloc.1
	IL_1c74: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_1c79: ldc.i4.0
	IL_1c7a: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)

	// 		if ((bool)gamePlayer.MobileDragUpText)
	IL_1c7f: ldloc.1
	IL_1c80: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::MobileDragUpText
	IL_1c85: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1c8a: brfalse.s IL_1c98

	// 			gamePlayer.MobileDragUpText.SetActive(value: false);
	IL_1c8c: ldloc.1
	IL_1c8d: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::MobileDragUpText
	IL_1c92: ldc.i4.0
	IL_1c93: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)

	// 		<bonusStaminaCost>5__10 = 0;
	IL_1c98: ldarg.0
	IL_1c99: ldc.i4.0
	IL_1c9a: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusStaminaCost>5__10'
	// 		<bonusDamage>5__11 = 0;
	IL_1c9f: ldarg.0
	IL_1ca0: ldc.i4.0
	IL_1ca1: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDamage>5__11'
	// 		<bonusDamageOnStunned>5__12 = 0;
	IL_1ca6: ldarg.0
	IL_1ca7: ldc.i4.0
	IL_1ca8: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDamageOnStunned>5__12'
	// 		<bonusDamageOnDistance>5__13 = 0;
	IL_1cad: ldarg.0
	IL_1cae: ldc.i4.0
	IL_1caf: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDamageOnDistance>5__13'
	// 		<bonusArmorPiercing>5__14 = 0;
	IL_1cb4: ldarg.0
	IL_1cb5: ldc.i4.0
	IL_1cb6: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusArmorPiercing>5__14'
	// 		<bonusStun>5__15 = 0;
	IL_1cbb: ldarg.0
	IL_1cbc: ldc.i4.0
	IL_1cbd: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusStun>5__15'
	// 		<bonusUnawareness>5__16 = 0;
	IL_1cc2: ldarg.0
	IL_1cc3: ldc.i4.0
	IL_1cc4: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusUnawareness>5__16'
	// 		<bonusDistance>5__17 = 0;
	IL_1cc9: ldarg.0
	IL_1cca: ldc.i4.0
	IL_1ccb: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDistance>5__17'
	// 		<bonusRegainedHealth>5__18 = 0;
	IL_1cd0: ldarg.0
	IL_1cd1: ldc.i4.0
	IL_1cd2: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusRegainedHealth>5__18'
	// 		<bonusRegainedStamina>5__19 = 0;
	IL_1cd7: ldarg.0
	IL_1cd8: ldc.i4.0
	IL_1cd9: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusRegainedStamina>5__19'
	// 		<bonusEarnedGold>5__20 = 0;
	IL_1cde: ldarg.0
	IL_1cdf: ldc.i4.0
	IL_1ce0: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusEarnedGold>5__20'
	// 		<bonusDrawnCards>5__21 = 0;
	IL_1ce5: ldarg.0
	IL_1ce6: ldc.i4.0
	IL_1ce7: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDrawnCards>5__21'
	// 		<bonusUndodgeable>5__22 = false;
	IL_1cec: ldarg.0
	IL_1ced: ldc.i4.0
	IL_1cee: stfld bool GamePlayer/'<PlayCard>d__194'::'<bonusUndodgeable>5__22'
	// 		<bonusAltDamage>5__23 = 0;
	IL_1cf3: ldarg.0
	IL_1cf4: ldc.i4.0
	IL_1cf5: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDamage>5__23'
	// 		<bonusAltDamageIfStunned>5__24 = 0;
	IL_1cfa: ldarg.0
	IL_1cfb: ldc.i4.0
	IL_1cfc: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDamageIfStunned>5__24'
	// 		<bonusAltDamageIfDistant>5__25 = 0;
	IL_1d01: ldarg.0
	IL_1d02: ldc.i4.0
	IL_1d03: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDamageIfDistant>5__25'
	// 		<bonusAltStun>5__26 = 0;
	IL_1d08: ldarg.0
	IL_1d09: ldc.i4.0
	IL_1d0a: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltStun>5__26'
	// 		<bonusAltUnaware>5__27 = 0;
	IL_1d0f: ldarg.0
	IL_1d10: ldc.i4.0
	IL_1d11: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltUnaware>5__27'
	// 		<bonusAltDistance>5__28 = 0;
	IL_1d16: ldarg.0
	IL_1d17: ldc.i4.0
	IL_1d18: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDistance>5__28'
	// 		<onKillEffects>5__29 = new List<OnKillEffects>();
	IL_1d1d: ldarg.0
	IL_1d1e: newobj instance void class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::.ctor()
	IL_1d23: stfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
	// 		<specialEffects>5__30 = new List<SpecialStatEffect>();
	IL_1d28: ldarg.0
	IL_1d29: newobj instance void class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::.ctor()
	IL_1d2e: stfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
	// 		<specialCosts>5__31 = new List<SpecialStatCost>();
	IL_1d33: ldarg.0
	IL_1d34: newobj instance void class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost>::.ctor()
	IL_1d39: stfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost> GamePlayer/'<PlayCard>d__194'::'<specialCosts>5__31'
	// 		<hiddenVarEffects>5__32 = new List<HiddenVarEffect>();
	IL_1d3e: ldarg.0
	IL_1d3f: newobj instance void class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::.ctor()
	IL_1d44: stfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
	// 		<enemyEffects>5__33 = new List<EnemyEffect>();
	IL_1d49: ldarg.0
	IL_1d4a: newobj instance void class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::.ctor()
	IL_1d4f: stfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<enemyEffects>5__33'
	// 		<secondaryEnemyEffects>5__34 = new List<EnemyEffect>();
	IL_1d54: ldarg.0
	IL_1d55: newobj instance void class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::.ctor()
	IL_1d5a: stfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<secondaryEnemyEffects>5__34'
	// 		<cancelledCardEffects>5__35 = new List<Card>();
	IL_1d5f: ldarg.0
	IL_1d60: newobj instance void class [netstandard]System.Collections.Generic.List`1<class Card>::.ctor()
	IL_1d65: stfld class [netstandard]System.Collections.Generic.List`1<class Card> GamePlayer/'<PlayCard>d__194'::'<cancelledCardEffects>5__35'
	// 		<currentSecondaryTargets>5__36 = null;
	IL_1d6a: ldarg.0
	IL_1d6b: ldnull
	IL_1d6c: stfld class SecondaryTarget GamePlayer/'<PlayCard>d__194'::'<currentSecondaryTargets>5__36'
	// 		<spendAllSpecialStat>5__37 = false;
	IL_1d71: ldarg.0
	IL_1d72: ldc.i4.0
	IL_1d73: stfld bool GamePlayer/'<PlayCard>d__194'::'<spendAllSpecialStat>5__37'
	// 		if (selectedCard.Model.EnemyEffects.Length != 0)
	IL_1d78: ldarg.0
	IL_1d79: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_1d7e: ldfld class Card InGameCard::Model
	IL_1d83: ldfld class EnemyEffect[] Card::EnemyEffects
	IL_1d88: ldlen
	IL_1d89: brfalse.s IL_1dca

	// 			for (int num73 = 0; num73 < selectedCard.Model.EnemyEffects.Length; num73++)
	IL_1d8b: ldc.i4.0
	IL_1d8c: stloc.s 12
	// 				<enemyEffects>5__33.Add(selectedCard.Model.EnemyEffects[num73]);
	IL_1d8e: br.s IL_1db4
	// loop start (head: IL_1db4)
		IL_1d90: ldarg.0
		IL_1d91: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<enemyEffects>5__33'
		IL_1d96: ldarg.0
		IL_1d97: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_1d9c: ldfld class Card InGameCard::Model
		IL_1da1: ldfld class EnemyEffect[] Card::EnemyEffects
		IL_1da6: ldloc.s 12
		IL_1da8: ldelem.ref
		IL_1da9: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::Add(!0)
		// 			for (int num73 = 0; num73 < selectedCard.Model.EnemyEffects.Length; num73++)
		IL_1dae: ldloc.s 12
		IL_1db0: ldc.i4.1
		IL_1db1: add
		IL_1db2: stloc.s 12

		// 			for (int num73 = 0; num73 < selectedCard.Model.EnemyEffects.Length; num73++)
		IL_1db4: ldloc.s 12
		IL_1db6: ldarg.0
		IL_1db7: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_1dbc: ldfld class Card InGameCard::Model
		IL_1dc1: ldfld class EnemyEffect[] Card::EnemyEffects
		IL_1dc6: ldlen
		IL_1dc7: conv.i4
		IL_1dc8: blt.s IL_1d90
	// end loop

	// 		if (gamePlayer.LastPlayedCard != null)
	IL_1dca: ldloc.1
	IL_1dcb: ldfld class Card GamePlayer::LastPlayedCard
	IL_1dd0: ldnull
	IL_1dd1: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1dd6: brfalse IL_1e98

	// 			if (gamePlayer.IsOnChain && selectedCard.Model.ChainEnemyEffects.Length != 0)
	IL_1ddb: ldloc.1
	IL_1ddc: call instance bool GamePlayer::get_IsOnChain()
	IL_1de1: brfalse.s IL_1e35

	IL_1de3: ldarg.0
	IL_1de4: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_1de9: ldfld class Card InGameCard::Model
	IL_1dee: ldfld class EnemyEffect[] Card::ChainEnemyEffects
	IL_1df3: ldlen
	IL_1df4: brfalse.s IL_1e35

	// 				for (int num74 = 0; num74 < selectedCard.Model.ChainEnemyEffects.Length; num74++)
	IL_1df6: ldc.i4.0
	IL_1df7: stloc.s 13
	// 					<enemyEffects>5__33.Add(selectedCard.Model.ChainEnemyEffects[num74]);
	IL_1df9: br.s IL_1e1f
	// loop start (head: IL_1e1f)
		IL_1dfb: ldarg.0
		IL_1dfc: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<enemyEffects>5__33'
		IL_1e01: ldarg.0
		IL_1e02: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_1e07: ldfld class Card InGameCard::Model
		IL_1e0c: ldfld class EnemyEffect[] Card::ChainEnemyEffects
		IL_1e11: ldloc.s 13
		IL_1e13: ldelem.ref
		IL_1e14: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::Add(!0)
		// 				for (int num74 = 0; num74 < selectedCard.Model.ChainEnemyEffects.Length; num74++)
		IL_1e19: ldloc.s 13
		IL_1e1b: ldc.i4.1
		IL_1e1c: add
		IL_1e1d: stloc.s 13

		// 				for (int num74 = 0; num74 < selectedCard.Model.ChainEnemyEffects.Length; num74++)
		IL_1e1f: ldloc.s 13
		IL_1e21: ldarg.0
		IL_1e22: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_1e27: ldfld class Card InGameCard::Model
		IL_1e2c: ldfld class EnemyEffect[] Card::ChainEnemyEffects
		IL_1e31: ldlen
		IL_1e32: conv.i4
		IL_1e33: blt.s IL_1dfb
	// end loop

	// 			if (gamePlayer.IsOnChain)
	IL_1e35: ldloc.1
	IL_1e36: call instance bool GamePlayer::get_IsOnChain()
	IL_1e3b: brfalse.s IL_1e98

	// 				gamePlayer.ChainCount++;
	IL_1e3d: ldloc.1
	IL_1e3e: ldloc.1
	IL_1e3f: ldfld int32 GamePlayer::ChainCount
	IL_1e44: ldc.i4.1
	IL_1e45: add
	IL_1e46: stfld int32 GamePlayer::ChainCount
	// 				if (gamePlayer.ChainCount > 0 && selectedCard.Model.ChainBreaker)
	IL_1e4b: ldloc.1
	IL_1e4c: ldfld int32 GamePlayer::ChainCount
	IL_1e51: ldc.i4.0
	IL_1e52: ble.s IL_1e98

	IL_1e54: ldarg.0
	IL_1e55: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_1e5a: ldfld class Card InGameCard::Model
	IL_1e5f: ldfld bool Card::ChainBreaker
	IL_1e64: brfalse.s IL_1e98

	// 					if (!gamePlayer.TutorialSetup.TutorialActive && !gamePlayer.TrainingParams)
	IL_1e66: ldloc.1
	IL_1e67: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_1e6c: ldfld bool TutorialObjects::TutorialActive
	IL_1e71: brtrue.s IL_1e91

	IL_1e73: ldloc.1
	IL_1e74: ldfld class TrainingProgram GamePlayer::TrainingParams
	IL_1e79: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1e7e: brtrue.s IL_1e91

	// 						KartridgeStatsManager.SubmitStat("LongestChainPlayed", gamePlayer.ChainCount);
	IL_1e80: ldstr "LongestChainPlayed"
	IL_1e85: ldloc.1
	IL_1e86: ldfld int32 GamePlayer::ChainCount
	IL_1e8b: conv.i8
	IL_1e8c: call void KartridgeStatsManager::SubmitStat(string, int64)

	// 					gamePlayer.ChainCount = 0;
	IL_1e91: ldloc.1
	IL_1e92: ldc.i4.0
	IL_1e93: stfld int32 GamePlayer::ChainCount

	// 		if (selectedCard.Model.HasSecondaryTargets)
	IL_1e98: ldarg.0
	IL_1e99: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_1e9e: ldfld class Card InGameCard::Model
	IL_1ea3: ldfld bool Card::HasSecondaryTargets
	IL_1ea8: brfalse.s IL_1ec0

	// 			<currentSecondaryTargets>5__36 = selectedCard.Model.SecondaryTargets;
	IL_1eaa: ldarg.0
	IL_1eab: ldarg.0
	IL_1eac: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_1eb1: ldfld class Card InGameCard::Model
	IL_1eb6: ldfld class SecondaryTarget Card::SecondaryTargets
	IL_1ebb: stfld class SecondaryTarget GamePlayer/'<PlayCard>d__194'::'<currentSecondaryTargets>5__36'

	// 		for (int num75 = 0; num75 < gamePlayer.Stats.Specials.Count; num75++)
	IL_1ec0: ldc.i4.0
	IL_1ec1: stloc.s 14
	// 			<specialEffects>5__30.Add(new SpecialStatEffect());
	IL_1ec3: br IL_1f66
	// loop start (head: IL_1f66)
		IL_1ec8: ldarg.0
		IL_1ec9: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
		IL_1ece: newobj instance void SpecialStatEffect::.ctor()
		IL_1ed3: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::Add(!0)
		// 			<specialCosts>5__31.Add(new SpecialStatCost());
		IL_1ed8: ldarg.0
		IL_1ed9: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost> GamePlayer/'<PlayCard>d__194'::'<specialCosts>5__31'
		IL_1ede: newobj instance void SpecialStatCost::.ctor()
		IL_1ee3: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost>::Add(!0)
		// 			<specialEffects>5__30[num75].Stat = gamePlayer.Stats.Specials[num75].Model;
		IL_1ee8: ldarg.0
		IL_1ee9: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
		IL_1eee: ldloc.s 14
		IL_1ef0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Item(int32)
		IL_1ef5: ldloc.1
		IL_1ef6: ldfld class PlayerStats GamePlayer::Stats
		IL_1efb: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
		IL_1f00: ldloc.s 14
		IL_1f02: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
		IL_1f07: ldfld class SpecialStat InGameSpecialStat::Model
		IL_1f0c: stfld class SpecialStat SpecialStatEffect::Stat
		// 			<specialEffects>5__30[num75].Effect = 0;
		IL_1f11: ldarg.0
		IL_1f12: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
		IL_1f17: ldloc.s 14
		IL_1f19: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Item(int32)
		IL_1f1e: ldc.i4.0
		IL_1f1f: stfld int32 SpecialStatEffect::Effect
		// 			<specialCosts>5__31[num75].Stat = gamePlayer.Stats.Specials[num75].Model;
		IL_1f24: ldarg.0
		IL_1f25: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost> GamePlayer/'<PlayCard>d__194'::'<specialCosts>5__31'
		IL_1f2a: ldloc.s 14
		IL_1f2c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost>::get_Item(int32)
		IL_1f31: ldloc.1
		IL_1f32: ldfld class PlayerStats GamePlayer::Stats
		IL_1f37: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
		IL_1f3c: ldloc.s 14
		IL_1f3e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
		IL_1f43: ldfld class SpecialStat InGameSpecialStat::Model
		IL_1f48: stfld class SpecialStat SpecialStatCost::Stat
		// 			<specialCosts>5__31[num75].StatCost = 0;
		IL_1f4d: ldarg.0
		IL_1f4e: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost> GamePlayer/'<PlayCard>d__194'::'<specialCosts>5__31'
		IL_1f53: ldloc.s 14
		IL_1f55: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost>::get_Item(int32)
		IL_1f5a: ldc.i4.0
		IL_1f5b: stfld int32 SpecialStatCost::StatCost
		// 		for (int num75 = 0; num75 < gamePlayer.Stats.Specials.Count; num75++)
		IL_1f60: ldloc.s 14
		IL_1f62: ldc.i4.1
		IL_1f63: add
		IL_1f64: stloc.s 14

		// 		for (int num75 = 0; num75 < gamePlayer.Stats.Specials.Count; num75++)
		IL_1f66: ldloc.s 14
		IL_1f68: ldloc.1
		IL_1f69: ldfld class PlayerStats GamePlayer::Stats
		IL_1f6e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
		IL_1f73: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
		IL_1f78: blt IL_1ec8
	// end loop

	// 		if (gamePlayer.CurrentCardEffects.Count > 0)
	IL_1f7d: ldloc.1
	IL_1f7e: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
	IL_1f83: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Count()
	IL_1f88: ldc.i4.0
	IL_1f89: ble IL_2b42

	// 			for (int num76 = gamePlayer.CurrentCardEffects.Count - 1; num76 >= 0; num76--)
	IL_1f8e: ldloc.1
	IL_1f8f: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
	IL_1f94: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Count()
	IL_1f99: ldc.i4.1
	IL_1f9a: sub
	IL_1f9b: stloc.s 15
	// 				if ((!selectedCard.Model.IgnoreCardEffects || gamePlayer.CurrentCardEffects[num76].ForceEffect) && (gamePlayer.CurrentCardEffects[num76].Target == CardTypes.Any || gamePlayer.CurrentCardEffects[num76].Target == selectedCard.Model.Category) && gamePlayer.TestFilter(gamePlayer.CurrentCardEffects[num76], selectedCard.Model) && (!gamePlayer.CurrentCardEffects[num76].SpendOnlyOnImpact || gamePlayer.TestImpact(selectedCard.Model, <selectedEnemies>5__3.ToArray())) && (selectedCard.CurrentStaminaCost > 0 || !gamePlayer.StaminaReductionEffectCheck(gamePlayer.CurrentCardEffects[num76])))
	IL_1f9d: br IL_2b3a
	// loop start (head: IL_2b3a)
		IL_1fa2: ldarg.0
		IL_1fa3: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_1fa8: ldfld class Card InGameCard::Model
		IL_1fad: ldfld bool Card::IgnoreCardEffects
		IL_1fb2: brfalse.s IL_1fcb

		IL_1fb4: ldloc.1
		IL_1fb5: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_1fba: ldloc.s 15
		IL_1fbc: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_1fc1: ldfld bool CardEffect::ForceEffect
		IL_1fc6: brfalse IL_2b34

		// (no C# code)
		IL_1fcb: ldloc.1
		IL_1fcc: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_1fd1: ldloc.s 15
		IL_1fd3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_1fd8: ldfld valuetype CardTypes CardEffect::Target
		IL_1fdd: ldc.i4.4
		IL_1fde: beq.s IL_2007

		IL_1fe0: ldloc.1
		IL_1fe1: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_1fe6: ldloc.s 15
		IL_1fe8: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_1fed: ldfld valuetype CardTypes CardEffect::Target
		IL_1ff2: ldarg.0
		IL_1ff3: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_1ff8: ldfld class Card InGameCard::Model
		IL_1ffd: ldfld valuetype CardTypes Card::Category
		IL_2002: bne.un IL_2b34

		IL_2007: ldloc.1
		IL_2008: ldloc.1
		IL_2009: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_200e: ldloc.s 15
		IL_2010: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_2015: ldarg.0
		IL_2016: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_201b: ldfld class Card InGameCard::Model
		IL_2020: call instance bool GamePlayer::TestFilter(class CardEffect, class Card)
		IL_2025: brfalse IL_2b34

		IL_202a: ldloc.1
		IL_202b: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_2030: ldloc.s 15
		IL_2032: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_2037: ldfld bool CardEffect::SpendOnlyOnImpact
		IL_203c: brfalse.s IL_205f

		IL_203e: ldloc.1
		IL_203f: ldarg.0
		IL_2040: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_2045: ldfld class Card InGameCard::Model
		IL_204a: ldarg.0
		IL_204b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
		IL_2050: callvirt instance !0[] class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::ToArray()
		IL_2055: call instance bool GamePlayer::TestImpact(class Card, class InGameEnemy[])
		IL_205a: brfalse IL_2b34

		IL_205f: ldarg.0
		IL_2060: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_2065: callvirt instance int32 InGameCard::get_CurrentStaminaCost()
		IL_206a: ldc.i4.0
		IL_206b: bgt.s IL_2085

		// 					if ((bool)gamePlayer.CurrentCardEffects[num76].AssociatedFeedback)
		IL_206d: ldloc.1
		IL_206e: ldloc.1
		IL_206f: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_2074: ldloc.s 15
		IL_2076: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_207b: call instance bool GamePlayer::StaminaReductionEffectCheck(class CardEffect)
		IL_2080: brtrue IL_2b34

		IL_2085: ldloc.1
		IL_2086: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_208b: ldloc.s 15
		IL_208d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_2092: ldfld class SpecialEffectsGraphics CardEffect::AssociatedFeedback
		IL_2097: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_209c: brfalse.s IL_20b5

		// 						gamePlayer.CurrentCardEffects[num76].AssociatedFeedback.Highlight();
		IL_209e: ldloc.1
		IL_209f: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_20a4: ldloc.s 15
		IL_20a6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_20ab: ldfld class SpecialEffectsGraphics CardEffect::AssociatedFeedback
		IL_20b0: callvirt instance void SpecialEffectsGraphics::Highlight()

		// 					if ((bool)gamePlayer.CurrentCardEffects[num76].ReplaceAnimation)
		IL_20b5: ldloc.1
		IL_20b6: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_20bb: ldloc.s 15
		IL_20bd: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_20c2: ldfld class AnimatedEffect CardEffect::ReplaceAnimation
		IL_20c7: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_20cc: brfalse.s IL_20e6

		// 						<currentAnimation>5__6 = gamePlayer.CurrentCardEffects[num76].ReplaceAnimation;
		IL_20ce: ldarg.0
		IL_20cf: ldloc.1
		IL_20d0: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_20d5: ldloc.s 15
		IL_20d7: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_20dc: ldfld class AnimatedEffect CardEffect::ReplaceAnimation
		IL_20e1: stfld class AnimatedEffect GamePlayer/'<PlayCard>d__194'::'<currentAnimation>5__6'

		// 					if ((bool)gamePlayer.CurrentCardEffects[num76].ReplaceSound)
		IL_20e6: ldloc.1
		IL_20e7: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_20ec: ldloc.s 15
		IL_20ee: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_20f3: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioClip CardEffect::ReplaceSound
		IL_20f8: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_20fd: brfalse.s IL_2117

		// 						<currentSound>5__7 = gamePlayer.CurrentCardEffects[num76].ReplaceSound;
		IL_20ff: ldarg.0
		IL_2100: ldloc.1
		IL_2101: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_2106: ldloc.s 15
		IL_2108: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_210d: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioClip CardEffect::ReplaceSound
		IL_2112: stfld class [UnityEngine.AudioModule]UnityEngine.AudioClip GamePlayer/'<PlayCard>d__194'::'<currentSound>5__7'

		// 					if (!specialUse || selectedCard.CurrentStaminaCost != 0)
		IL_2117: ldarg.0
		IL_2118: ldfld bool GamePlayer/'<PlayCard>d__194'::specialUse
		IL_211d: brfalse.s IL_212c

		IL_211f: ldarg.0
		IL_2120: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_2125: callvirt instance int32 InGameCard::get_CurrentStaminaCost()
		IL_212a: brfalse.s IL_214b

		// 						<bonusStaminaCost>5__10 += gamePlayer.CurrentCardEffects[num76].AddedStaminaCost;
		IL_212c: ldarg.0
		IL_212d: ldarg.0
		IL_212e: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusStaminaCost>5__10'
		IL_2133: ldloc.1
		IL_2134: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_2139: ldloc.s 15
		IL_213b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_2140: ldfld int32 CardEffect::AddedStaminaCost
		IL_2145: add
		IL_2146: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusStaminaCost>5__10'

		// 					<bonusDamage>5__11 += gamePlayer.CurrentCardEffects[num76].AddedDamage;
		IL_214b: ldarg.0
		IL_214c: ldarg.0
		IL_214d: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDamage>5__11'
		IL_2152: ldloc.1
		IL_2153: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_2158: ldloc.s 15
		IL_215a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_215f: ldfld int32 CardEffect::AddedDamage
		IL_2164: add
		IL_2165: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDamage>5__11'
		// 					<bonusDamageOnStunned>5__12 += gamePlayer.CurrentCardEffects[num76].AddedDamageIfStunned;
		IL_216a: ldarg.0
		IL_216b: ldarg.0
		IL_216c: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDamageOnStunned>5__12'
		IL_2171: ldloc.1
		IL_2172: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_2177: ldloc.s 15
		IL_2179: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_217e: ldfld int32 CardEffect::AddedDamageIfStunned
		IL_2183: add
		IL_2184: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDamageOnStunned>5__12'
		// 					<bonusDamageOnDistance>5__13 += gamePlayer.CurrentCardEffects[num76].AddedDamageIfDistant;
		IL_2189: ldarg.0
		IL_218a: ldarg.0
		IL_218b: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDamageOnDistance>5__13'
		IL_2190: ldloc.1
		IL_2191: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_2196: ldloc.s 15
		IL_2198: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_219d: ldfld int32 CardEffect::AddedDamageIfDistant
		IL_21a2: add
		IL_21a3: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDamageOnDistance>5__13'
		// 					<bonusArmorPiercing>5__14 += gamePlayer.CurrentCardEffects[num76].AddedArmorPiercing;
		IL_21a8: ldarg.0
		IL_21a9: ldarg.0
		IL_21aa: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusArmorPiercing>5__14'
		IL_21af: ldloc.1
		IL_21b0: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_21b5: ldloc.s 15
		IL_21b7: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_21bc: ldfld int32 CardEffect::AddedArmorPiercing
		IL_21c1: add
		IL_21c2: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusArmorPiercing>5__14'
		// 					<bonusStun>5__15 += gamePlayer.CurrentCardEffects[num76].AddedStun;
		IL_21c7: ldarg.0
		IL_21c8: ldarg.0
		IL_21c9: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusStun>5__15'
		IL_21ce: ldloc.1
		IL_21cf: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_21d4: ldloc.s 15
		IL_21d6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_21db: ldfld int32 CardEffect::AddedStun
		IL_21e0: add
		IL_21e1: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusStun>5__15'
		// 					<bonusUnawareness>5__16 += gamePlayer.CurrentCardEffects[num76].AddedUnawareness;
		IL_21e6: ldarg.0
		IL_21e7: ldarg.0
		IL_21e8: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusUnawareness>5__16'
		IL_21ed: ldloc.1
		IL_21ee: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_21f3: ldloc.s 15
		IL_21f5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_21fa: ldfld int32 CardEffect::AddedUnawareness
		IL_21ff: add
		IL_2200: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusUnawareness>5__16'
		// 					<bonusDistance>5__17 += gamePlayer.CurrentCardEffects[num76].AddedDistance;
		IL_2205: ldarg.0
		IL_2206: ldarg.0
		IL_2207: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDistance>5__17'
		IL_220c: ldloc.1
		IL_220d: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_2212: ldloc.s 15
		IL_2214: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_2219: ldfld int32 CardEffect::AddedDistance
		IL_221e: add
		IL_221f: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDistance>5__17'
		// 					if (!gamePlayer.CurrentCardEffects[num76].ApplyOnlyToPrimaryEffect && (!selectedCard.Model.HasSecondaryTargets || !selectedCard.Model.SecondaryTargets.IgnoreCardEffects))
		IL_2224: ldloc.1
		IL_2225: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_222a: ldloc.s 15
		IL_222c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_2231: ldfld bool CardEffect::ApplyOnlyToPrimaryEffect
		IL_2236: brtrue IL_2313

		IL_223b: ldarg.0
		IL_223c: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_2241: ldfld class Card InGameCard::Model
		IL_2246: ldfld bool Card::HasSecondaryTargets
		IL_224b: brfalse.s IL_2267

		// (no C# code)
		IL_224d: ldarg.0
		IL_224e: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_2253: ldfld class Card InGameCard::Model
		IL_2258: ldfld class SecondaryTarget Card::SecondaryTargets
		IL_225d: ldfld bool SecondaryTarget::IgnoreCardEffects
		IL_2262: brtrue IL_2313

		// 						<bonusAltDamage>5__23 += gamePlayer.CurrentCardEffects[num76].AddedDamage;
		IL_2267: ldarg.0
		IL_2268: ldarg.0
		IL_2269: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDamage>5__23'
		IL_226e: ldloc.1
		IL_226f: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_2274: ldloc.s 15
		IL_2276: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_227b: ldfld int32 CardEffect::AddedDamage
		IL_2280: add
		IL_2281: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDamage>5__23'
		// 						<bonusAltStun>5__26 += gamePlayer.CurrentCardEffects[num76].AddedStun;
		IL_2286: ldarg.0
		IL_2287: ldarg.0
		IL_2288: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltStun>5__26'
		IL_228d: ldloc.1
		IL_228e: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_2293: ldloc.s 15
		IL_2295: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_229a: ldfld int32 CardEffect::AddedStun
		IL_229f: add
		IL_22a0: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltStun>5__26'
		// 						<bonusAltUnaware>5__27 += gamePlayer.CurrentCardEffects[num76].AddedUnawareness;
		IL_22a5: ldarg.0
		IL_22a6: ldarg.0
		IL_22a7: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltUnaware>5__27'
		IL_22ac: ldloc.1
		IL_22ad: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_22b2: ldloc.s 15
		IL_22b4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_22b9: ldfld int32 CardEffect::AddedUnawareness
		IL_22be: add
		IL_22bf: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltUnaware>5__27'
		// 						<bonusAltDistance>5__28 += gamePlayer.CurrentCardEffects[num76].AddedDistance;
		IL_22c4: ldarg.0
		IL_22c5: ldarg.0
		IL_22c6: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDistance>5__28'
		IL_22cb: ldloc.1
		IL_22cc: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_22d1: ldloc.s 15
		IL_22d3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_22d8: ldfld int32 CardEffect::AddedDistance
		IL_22dd: add
		IL_22de: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDistance>5__28'
		// 						<bonusAltDamageIfStunned>5__24 = gamePlayer.CurrentCardEffects[num76].AddedDamageIfStunned;
		IL_22e3: ldarg.0
		IL_22e4: ldloc.1
		IL_22e5: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_22ea: ldloc.s 15
		IL_22ec: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_22f1: ldfld int32 CardEffect::AddedDamageIfStunned
		IL_22f6: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDamageIfStunned>5__24'
		// 						<bonusAltDamageIfDistant>5__25 = gamePlayer.CurrentCardEffects[num76].AddedDamageIfDistant;
		IL_22fb: ldarg.0
		IL_22fc: ldloc.1
		IL_22fd: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_2302: ldloc.s 15
		IL_2304: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_2309: ldfld int32 CardEffect::AddedDamageIfDistant
		IL_230e: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDamageIfDistant>5__25'

		// 					<bonusRegainedHealth>5__18 += gamePlayer.CurrentCardEffects[num76].AddedRegainedHP;
		IL_2313: ldarg.0
		IL_2314: ldarg.0
		IL_2315: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusRegainedHealth>5__18'
		IL_231a: ldloc.1
		IL_231b: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_2320: ldloc.s 15
		IL_2322: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_2327: ldfld int32 CardEffect::AddedRegainedHP
		IL_232c: add
		IL_232d: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusRegainedHealth>5__18'
		// 					<bonusRegainedStamina>5__19 += gamePlayer.CurrentCardEffects[num76].AddedRegainedStamina;
		IL_2332: ldarg.0
		IL_2333: ldarg.0
		IL_2334: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusRegainedStamina>5__19'
		IL_2339: ldloc.1
		IL_233a: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_233f: ldloc.s 15
		IL_2341: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_2346: ldfld int32 CardEffect::AddedRegainedStamina
		IL_234b: add
		IL_234c: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusRegainedStamina>5__19'
		// 					<bonusDrawnCards>5__21 += gamePlayer.CurrentCardEffects[num76].AddedDrawnCards;
		IL_2351: ldarg.0
		IL_2352: ldarg.0
		IL_2353: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDrawnCards>5__21'
		IL_2358: ldloc.1
		IL_2359: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_235e: ldloc.s 15
		IL_2360: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_2365: ldfld int32 CardEffect::AddedDrawnCards
		IL_236a: add
		IL_236b: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDrawnCards>5__21'
		// 					if (gamePlayer.CurrentCardEffects[num76].AddedUndodgeable)
		IL_2370: ldloc.1
		IL_2371: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_2376: ldloc.s 15
		IL_2378: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_237d: ldfld bool CardEffect::AddedUndodgeable
		IL_2382: brfalse.s IL_238b

		// 						<bonusUndodgeable>5__22 = true;
		IL_2384: ldarg.0
		IL_2385: ldc.i4.1
		IL_2386: stfld bool GamePlayer/'<PlayCard>d__194'::'<bonusUndodgeable>5__22'

		// 					if (gamePlayer.CurrentCardEffects[num76].AddedSpecialStatEffects.Length != 0)
		IL_238b: ldloc.1
		IL_238c: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_2391: ldloc.s 15
		IL_2393: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_2398: ldfld class SpecialStatEffect[] CardEffect::AddedSpecialStatEffects
		IL_239d: ldlen
		IL_239e: brfalse IL_244c

		// 						for (int num77 = 0; num77 < gamePlayer.CurrentCardEffects[num76].AddedSpecialStatEffects.Length; num77++)
		IL_23a3: ldc.i4.0
		IL_23a4: stloc.s 16
		// 							for (int num78 = 0; num78 < <specialEffects>5__30.Count; num78++)
		IL_23a6: br IL_2431
		// loop start (head: IL_2431)
			IL_23ab: ldc.i4.0
			IL_23ac: stloc.s 17
			// 								if (gamePlayer.CurrentCardEffects[num76].AddedSpecialStatEffects[num77].Stat == <specialEffects>5__30[num78].Stat)
			IL_23ae: br.s IL_241c
			// loop start (head: IL_241c)
				IL_23b0: ldloc.1
				IL_23b1: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
				IL_23b6: ldloc.s 15
				IL_23b8: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
				IL_23bd: ldfld class SpecialStatEffect[] CardEffect::AddedSpecialStatEffects
				IL_23c2: ldloc.s 16
				IL_23c4: ldelem.ref
				IL_23c5: ldfld class SpecialStat SpecialStatEffect::Stat
				IL_23ca: ldarg.0
				IL_23cb: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
				IL_23d0: ldloc.s 17
				IL_23d2: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Item(int32)
				IL_23d7: ldfld class SpecialStat SpecialStatEffect::Stat
				IL_23dc: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
				IL_23e1: brfalse.s IL_2416

				// 									<specialEffects>5__30[num78].Effect += gamePlayer.CurrentCardEffects[num76].AddedSpecialStatEffects[num77].Effect;
				IL_23e3: ldarg.0
				IL_23e4: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
				IL_23e9: ldloc.s 17
				IL_23eb: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Item(int32)
				IL_23f0: dup
				IL_23f1: ldfld int32 SpecialStatEffect::Effect
				IL_23f6: ldloc.1
				IL_23f7: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
				IL_23fc: ldloc.s 15
				IL_23fe: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
				IL_2403: ldfld class SpecialStatEffect[] CardEffect::AddedSpecialStatEffects
				IL_2408: ldloc.s 16
				IL_240a: ldelem.ref
				IL_240b: ldfld int32 SpecialStatEffect::Effect
				IL_2410: add
				IL_2411: stfld int32 SpecialStatEffect::Effect

				// 							for (int num78 = 0; num78 < <specialEffects>5__30.Count; num78++)
				IL_2416: ldloc.s 17
				IL_2418: ldc.i4.1
				IL_2419: add
				IL_241a: stloc.s 17

				// 							for (int num78 = 0; num78 < <specialEffects>5__30.Count; num78++)
				IL_241c: ldloc.s 17
				IL_241e: ldarg.0
				IL_241f: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
				IL_2424: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Count()
				IL_2429: blt.s IL_23b0
			// end loop

			// 						for (int num77 = 0; num77 < gamePlayer.CurrentCardEffects[num76].AddedSpecialStatEffects.Length; num77++)
			IL_242b: ldloc.s 16
			IL_242d: ldc.i4.1
			IL_242e: add
			IL_242f: stloc.s 16

			// 						for (int num77 = 0; num77 < gamePlayer.CurrentCardEffects[num76].AddedSpecialStatEffects.Length; num77++)
			IL_2431: ldloc.s 16
			IL_2433: ldloc.1
			IL_2434: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
			IL_2439: ldloc.s 15
			IL_243b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
			IL_2440: ldfld class SpecialStatEffect[] CardEffect::AddedSpecialStatEffects
			IL_2445: ldlen
			IL_2446: conv.i4
			IL_2447: blt IL_23ab
		// end loop

		// 					if (gamePlayer.CurrentCardEffects[num76].AddedHiddenVariablesEffects.Length != 0)
		IL_244c: ldloc.1
		IL_244d: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_2452: ldloc.s 15
		IL_2454: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_2459: ldfld class ChanceHiddenVarEffect[] CardEffect::AddedHiddenVariablesEffects
		IL_245e: ldlen
		IL_245f: brfalse IL_26b3

		// 						for (int num79 = 0; num79 < gamePlayer.CurrentCardEffects[num76].AddedHiddenVariablesEffects.Length; num79++)
		IL_2464: ldc.i4.0
		IL_2465: stloc.s 18
		// 							if (!gamePlayer.CurrentCardEffects[num76].AddedHiddenVariablesEffects[num79].Variable || (!gamePlayer.CurrentCardEffects[num76].AddedHiddenVariablesEffects[num79].Variable.UpdateConditions.VariableIsUpdated && !gamePlayer.CurrentCardEffects[num76].AddedHiddenVariablesEffects[num79].ForceModification) || (Random.Range(0, 100) >= gamePlayer.CurrentCardEffects[num76].AddedHiddenVariablesEffects[num79].ChanceToHappen && gamePlayer.CurrentCardEffects[num76].AddedHiddenVariablesEffects[num79].RandomChance))
		IL_2467: br IL_2698
		// loop start (head: IL_2698)
			IL_246c: ldloc.1
			IL_246d: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
			IL_2472: ldloc.s 15
			IL_2474: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
			IL_2479: ldfld class ChanceHiddenVarEffect[] CardEffect::AddedHiddenVariablesEffects
			IL_247e: ldloc.s 18
			IL_2480: ldelem.ref
			IL_2481: ldfld class GameVar ChanceHiddenVarEffect::Variable
			IL_2486: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_248b: brfalse IL_2692

			IL_2490: ldloc.1
			IL_2491: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
			IL_2496: ldloc.s 15
			IL_2498: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
			IL_249d: ldfld class ChanceHiddenVarEffect[] CardEffect::AddedHiddenVariablesEffects
			IL_24a2: ldloc.s 18
			IL_24a4: ldelem.ref
			IL_24a5: ldfld class GameVar ChanceHiddenVarEffect::Variable
			IL_24aa: ldfld class VarConditions GameVar::UpdateConditions
			IL_24af: callvirt instance bool VarConditions::get_VariableIsUpdated()
			IL_24b4: brtrue.s IL_24d5

			// (no C# code)
			IL_24b6: ldloc.1
			IL_24b7: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
			IL_24bc: ldloc.s 15
			IL_24be: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
			IL_24c3: ldfld class ChanceHiddenVarEffect[] CardEffect::AddedHiddenVariablesEffects
			IL_24c8: ldloc.s 18
			IL_24ca: ldelem.ref
			IL_24cb: ldfld bool ChanceHiddenVarEffect::ForceModification
			IL_24d0: brfalse IL_2692

			IL_24d5: ldc.i4.0
			IL_24d6: ldc.i4.s 100
			IL_24d8: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
			IL_24dd: ldloc.1
			IL_24de: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
			IL_24e3: ldloc.s 15
			IL_24e5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
			IL_24ea: ldfld class ChanceHiddenVarEffect[] CardEffect::AddedHiddenVariablesEffects
			IL_24ef: ldloc.s 18
			IL_24f1: ldelem.ref
			IL_24f2: ldfld int32 ChanceHiddenVarEffect::ChanceToHappen
			IL_24f7: blt.s IL_2518

			// 							if (<hiddenVarEffects>5__32.Count == 0)
			IL_24f9: ldloc.1
			IL_24fa: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
			IL_24ff: ldloc.s 15
			IL_2501: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
			IL_2506: ldfld class ChanceHiddenVarEffect[] CardEffect::AddedHiddenVariablesEffects
			IL_250b: ldloc.s 18
			IL_250d: ldelem.ref
			IL_250e: ldfld bool ChanceHiddenVarEffect::RandomChance
			IL_2513: brtrue IL_2692

			IL_2518: ldarg.0
			IL_2519: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_251e: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
			IL_2523: brtrue.s IL_256c

			// 								<hiddenVarEffects>5__32.Add(new HiddenVarEffect());
			IL_2525: ldarg.0
			IL_2526: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_252b: newobj instance void HiddenVarEffect::.ctor()
			IL_2530: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::Add(!0)
			// 								<hiddenVarEffects>5__32[<hiddenVarEffects>5__32.Count - 1].Variable = gamePlayer.CurrentCardEffects[num76].AddedHiddenVariablesEffects[num79].Variable;
			IL_2535: ldarg.0
			IL_2536: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_253b: ldarg.0
			IL_253c: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_2541: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
			IL_2546: ldc.i4.1
			IL_2547: sub
			IL_2548: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
			IL_254d: ldloc.1
			IL_254e: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
			IL_2553: ldloc.s 15
			IL_2555: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
			IL_255a: ldfld class ChanceHiddenVarEffect[] CardEffect::AddedHiddenVariablesEffects
			IL_255f: ldloc.s 18
			IL_2561: ldelem.ref
			IL_2562: ldfld class GameVar ChanceHiddenVarEffect::Variable
			IL_2567: stfld class GameVar HiddenVarEffect::Variable

			// 							for (int num80 = 0; num80 < <hiddenVarEffects>5__32.Count; num80++)
			IL_256c: ldc.i4.0
			IL_256d: stloc.s 19
			// 								if (gamePlayer.CurrentCardEffects[num76].AddedHiddenVariablesEffects[num79].Variable == <hiddenVarEffects>5__32[num80].Variable)
			IL_256f: br IL_2680
			// loop start (head: IL_2680)
				IL_2574: ldloc.1
				IL_2575: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
				IL_257a: ldloc.s 15
				IL_257c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
				IL_2581: ldfld class ChanceHiddenVarEffect[] CardEffect::AddedHiddenVariablesEffects
				IL_2586: ldloc.s 18
				IL_2588: ldelem.ref
				IL_2589: ldfld class GameVar ChanceHiddenVarEffect::Variable
				IL_258e: ldarg.0
				IL_258f: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
				IL_2594: ldloc.s 19
				IL_2596: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
				IL_259b: ldfld class GameVar HiddenVarEffect::Variable
				IL_25a0: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
				IL_25a5: brfalse.s IL_25df

				// 									<hiddenVarEffects>5__32[num80].Effect += gamePlayer.CurrentCardEffects[num76].AddedHiddenVariablesEffects[num79].ComputeEffect();
				IL_25a7: ldarg.0
				IL_25a8: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
				IL_25ad: ldloc.s 19
				IL_25af: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
				IL_25b4: dup
				IL_25b5: ldfld int32 HiddenVarEffect::Effect
				IL_25ba: ldloc.1
				IL_25bb: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
				IL_25c0: ldloc.s 15
				IL_25c2: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
				IL_25c7: ldfld class ChanceHiddenVarEffect[] CardEffect::AddedHiddenVariablesEffects
				IL_25cc: ldloc.s 18
				IL_25ce: ldelem.ref
				IL_25cf: callvirt instance int32 ChanceHiddenVarEffect::ComputeEffect()
				IL_25d4: add
				IL_25d5: stfld int32 HiddenVarEffect::Effect
				// 									break;
				IL_25da: br IL_2692

				// 								if (num80 == <hiddenVarEffects>5__32.Count - 1)
				IL_25df: ldloc.s 19
				IL_25e1: ldarg.0
				IL_25e2: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
				IL_25e7: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
				IL_25ec: ldc.i4.1
				IL_25ed: sub
				IL_25ee: bne.un IL_267a

				// 									<hiddenVarEffects>5__32.Add(new HiddenVarEffect());
				IL_25f3: ldarg.0
				IL_25f4: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
				IL_25f9: newobj instance void HiddenVarEffect::.ctor()
				IL_25fe: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::Add(!0)
				// 									<hiddenVarEffects>5__32[<hiddenVarEffects>5__32.Count - 1].Variable = gamePlayer.CurrentCardEffects[num76].AddedHiddenVariablesEffects[num79].Variable;
				IL_2603: ldarg.0
				IL_2604: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
				IL_2609: ldarg.0
				IL_260a: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
				IL_260f: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
				IL_2614: ldc.i4.1
				IL_2615: sub
				IL_2616: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
				IL_261b: ldloc.1
				IL_261c: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
				IL_2621: ldloc.s 15
				IL_2623: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
				IL_2628: ldfld class ChanceHiddenVarEffect[] CardEffect::AddedHiddenVariablesEffects
				IL_262d: ldloc.s 18
				IL_262f: ldelem.ref
				IL_2630: ldfld class GameVar ChanceHiddenVarEffect::Variable
				IL_2635: stfld class GameVar HiddenVarEffect::Variable
				// 									<hiddenVarEffects>5__32[<hiddenVarEffects>5__32.Count - 1].Effect += gamePlayer.CurrentCardEffects[num76].AddedHiddenVariablesEffects[num79].ComputeEffect();
				IL_263a: ldarg.0
				IL_263b: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
				IL_2640: ldarg.0
				IL_2641: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
				IL_2646: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
				IL_264b: ldc.i4.1
				IL_264c: sub
				IL_264d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
				IL_2652: dup
				IL_2653: ldfld int32 HiddenVarEffect::Effect
				IL_2658: ldloc.1
				IL_2659: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
				IL_265e: ldloc.s 15
				IL_2660: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
				IL_2665: ldfld class ChanceHiddenVarEffect[] CardEffect::AddedHiddenVariablesEffects
				IL_266a: ldloc.s 18
				IL_266c: ldelem.ref
				IL_266d: callvirt instance int32 ChanceHiddenVarEffect::ComputeEffect()
				IL_2672: add
				IL_2673: stfld int32 HiddenVarEffect::Effect
				// 									break;
				IL_2678: br.s IL_2692

				// 							for (int num80 = 0; num80 < <hiddenVarEffects>5__32.Count; num80++)
				IL_267a: ldloc.s 19
				IL_267c: ldc.i4.1
				IL_267d: add
				IL_267e: stloc.s 19

				// 							for (int num80 = 0; num80 < <hiddenVarEffects>5__32.Count; num80++)
				IL_2680: ldloc.s 19
				IL_2682: ldarg.0
				IL_2683: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
				IL_2688: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
				IL_268d: blt IL_2574
			// end loop

			// 						for (int num79 = 0; num79 < gamePlayer.CurrentCardEffects[num76].AddedHiddenVariablesEffects.Length; num79++)
			IL_2692: ldloc.s 18
			IL_2694: ldc.i4.1
			IL_2695: add
			IL_2696: stloc.s 18

			// 						for (int num79 = 0; num79 < gamePlayer.CurrentCardEffects[num76].AddedHiddenVariablesEffects.Length; num79++)
			IL_2698: ldloc.s 18
			IL_269a: ldloc.1
			IL_269b: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
			IL_26a0: ldloc.s 15
			IL_26a2: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
			IL_26a7: ldfld class ChanceHiddenVarEffect[] CardEffect::AddedHiddenVariablesEffects
			IL_26ac: ldlen
			IL_26ad: conv.i4
			IL_26ae: blt IL_246c
		// end loop

		// 					if (gamePlayer.CurrentCardEffects[num76].AddedSpecialStatsCost.Length != 0)
		IL_26b3: ldloc.1
		IL_26b4: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_26b9: ldloc.s 15
		IL_26bb: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_26c0: ldfld class SpecialStatCost[] CardEffect::AddedSpecialStatsCost
		IL_26c5: ldlen
		IL_26c6: brfalse IL_2774

		// 						for (int num81 = 0; num81 < gamePlayer.CurrentCardEffects[num76].AddedSpecialStatsCost.Length; num81++)
		IL_26cb: ldc.i4.0
		IL_26cc: stloc.s 20
		// 							for (int num82 = 0; num82 < <specialCosts>5__31.Count; num82++)
		IL_26ce: br IL_2759
		// loop start (head: IL_2759)
			IL_26d3: ldc.i4.0
			IL_26d4: stloc.s 21
			// 								if (gamePlayer.CurrentCardEffects[num76].AddedSpecialStatsCost[num81].Stat == <specialCosts>5__31[num82].Stat)
			IL_26d6: br.s IL_2744
			// loop start (head: IL_2744)
				IL_26d8: ldloc.1
				IL_26d9: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
				IL_26de: ldloc.s 15
				IL_26e0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
				IL_26e5: ldfld class SpecialStatCost[] CardEffect::AddedSpecialStatsCost
				IL_26ea: ldloc.s 20
				IL_26ec: ldelem.ref
				IL_26ed: ldfld class SpecialStat SpecialStatCost::Stat
				IL_26f2: ldarg.0
				IL_26f3: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost> GamePlayer/'<PlayCard>d__194'::'<specialCosts>5__31'
				IL_26f8: ldloc.s 21
				IL_26fa: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost>::get_Item(int32)
				IL_26ff: ldfld class SpecialStat SpecialStatCost::Stat
				IL_2704: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
				IL_2709: brfalse.s IL_273e

				// 									<specialCosts>5__31[num82].StatCost += gamePlayer.CurrentCardEffects[num76].AddedSpecialStatsCost[num81].StatCost;
				IL_270b: ldarg.0
				IL_270c: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost> GamePlayer/'<PlayCard>d__194'::'<specialCosts>5__31'
				IL_2711: ldloc.s 21
				IL_2713: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost>::get_Item(int32)
				IL_2718: dup
				IL_2719: ldfld int32 SpecialStatCost::StatCost
				IL_271e: ldloc.1
				IL_271f: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
				IL_2724: ldloc.s 15
				IL_2726: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
				IL_272b: ldfld class SpecialStatCost[] CardEffect::AddedSpecialStatsCost
				IL_2730: ldloc.s 20
				IL_2732: ldelem.ref
				IL_2733: ldfld int32 SpecialStatCost::StatCost
				IL_2738: add
				IL_2739: stfld int32 SpecialStatCost::StatCost

				// 							for (int num82 = 0; num82 < <specialCosts>5__31.Count; num82++)
				IL_273e: ldloc.s 21
				IL_2740: ldc.i4.1
				IL_2741: add
				IL_2742: stloc.s 21

				// 							for (int num82 = 0; num82 < <specialCosts>5__31.Count; num82++)
				IL_2744: ldloc.s 21
				IL_2746: ldarg.0
				IL_2747: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost> GamePlayer/'<PlayCard>d__194'::'<specialCosts>5__31'
				IL_274c: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost>::get_Count()
				IL_2751: blt.s IL_26d8
			// end loop

			// 						for (int num81 = 0; num81 < gamePlayer.CurrentCardEffects[num76].AddedSpecialStatsCost.Length; num81++)
			IL_2753: ldloc.s 20
			IL_2755: ldc.i4.1
			IL_2756: add
			IL_2757: stloc.s 20

			// 						for (int num81 = 0; num81 < gamePlayer.CurrentCardEffects[num76].AddedSpecialStatsCost.Length; num81++)
			IL_2759: ldloc.s 20
			IL_275b: ldloc.1
			IL_275c: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
			IL_2761: ldloc.s 15
			IL_2763: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
			IL_2768: ldfld class SpecialStatCost[] CardEffect::AddedSpecialStatsCost
			IL_276d: ldlen
			IL_276e: conv.i4
			IL_276f: blt IL_26d3
		// end loop

		// 					if (gamePlayer.CurrentCardEffects[num76].AddsSecondaryTarget && !selectedCard.Model.HasSecondaryTargets)
		IL_2774: ldloc.1
		IL_2775: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_277a: ldloc.s 15
		IL_277c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_2781: ldfld bool CardEffect::AddsSecondaryTarget
		IL_2786: brfalse IL_28ed

		IL_278b: ldarg.0
		IL_278c: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_2791: ldfld class Card InGameCard::Model
		IL_2796: ldfld bool Card::HasSecondaryTargets
		IL_279b: brtrue IL_28ed

		// 						<currentSecondaryTargets>5__36 = gamePlayer.CurrentCardEffects[num76].AddedSecondaryTargets;
		IL_27a0: ldarg.0
		IL_27a1: ldloc.1
		IL_27a2: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_27a7: ldloc.s 15
		IL_27a9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_27ae: ldfld class SecondaryTarget CardEffect::AddedSecondaryTargets
		IL_27b3: stfld class SecondaryTarget GamePlayer/'<PlayCard>d__194'::'<currentSecondaryTargets>5__36'
		// 						if (!<currentSecondaryTargets>5__36.IgnoreCardEffects)
		IL_27b8: ldarg.0
		IL_27b9: ldfld class SecondaryTarget GamePlayer/'<PlayCard>d__194'::'<currentSecondaryTargets>5__36'
		IL_27be: ldfld bool SecondaryTarget::IgnoreCardEffects
		IL_27c3: brtrue IL_285d

		// 							<bonusAltDamage>5__23 += gamePlayer.CurrentCardEffects[num76].AddedSecondaryTargets.Damage;
		IL_27c8: ldarg.0
		IL_27c9: ldarg.0
		IL_27ca: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDamage>5__23'
		IL_27cf: ldloc.1
		IL_27d0: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_27d5: ldloc.s 15
		IL_27d7: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_27dc: ldfld class SecondaryTarget CardEffect::AddedSecondaryTargets
		IL_27e1: ldfld int32 SecondaryTarget::Damage
		IL_27e6: add
		IL_27e7: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDamage>5__23'
		// 							<bonusAltStun>5__26 += gamePlayer.CurrentCardEffects[num76].AddedSecondaryTargets.Stun;
		IL_27ec: ldarg.0
		IL_27ed: ldarg.0
		IL_27ee: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltStun>5__26'
		IL_27f3: ldloc.1
		IL_27f4: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_27f9: ldloc.s 15
		IL_27fb: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_2800: ldfld class SecondaryTarget CardEffect::AddedSecondaryTargets
		IL_2805: ldfld int32 SecondaryTarget::Stun
		IL_280a: add
		IL_280b: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltStun>5__26'
		// 							<bonusAltUnaware>5__27 += gamePlayer.CurrentCardEffects[num76].AddedSecondaryTargets.Unaware;
		IL_2810: ldarg.0
		IL_2811: ldarg.0
		IL_2812: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltUnaware>5__27'
		IL_2817: ldloc.1
		IL_2818: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_281d: ldloc.s 15
		IL_281f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_2824: ldfld class SecondaryTarget CardEffect::AddedSecondaryTargets
		IL_2829: ldfld int32 SecondaryTarget::Unaware
		IL_282e: add
		IL_282f: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltUnaware>5__27'
		// 							<bonusAltDistance>5__28 += gamePlayer.CurrentCardEffects[num76].AddedSecondaryTargets.Distance;
		IL_2834: ldarg.0
		IL_2835: ldarg.0
		IL_2836: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDistance>5__28'
		IL_283b: ldloc.1
		IL_283c: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_2841: ldloc.s 15
		IL_2843: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_2848: ldfld class SecondaryTarget CardEffect::AddedSecondaryTargets
		IL_284d: ldfld int32 SecondaryTarget::Distance
		IL_2852: add
		IL_2853: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDistance>5__28'
		// (no C# code)
		IL_2858: br IL_28ed

		// 							<bonusAltDamage>5__23 += gamePlayer.CurrentCardEffects[num76].AddedSecondaryTargets.Damage;
		IL_285d: ldarg.0
		IL_285e: ldarg.0
		IL_285f: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDamage>5__23'
		IL_2864: ldloc.1
		IL_2865: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_286a: ldloc.s 15
		IL_286c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_2871: ldfld class SecondaryTarget CardEffect::AddedSecondaryTargets
		IL_2876: ldfld int32 SecondaryTarget::Damage
		IL_287b: add
		IL_287c: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDamage>5__23'
		// 							<bonusAltStun>5__26 += gamePlayer.CurrentCardEffects[num76].AddedSecondaryTargets.Stun;
		IL_2881: ldarg.0
		IL_2882: ldarg.0
		IL_2883: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltStun>5__26'
		IL_2888: ldloc.1
		IL_2889: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_288e: ldloc.s 15
		IL_2890: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_2895: ldfld class SecondaryTarget CardEffect::AddedSecondaryTargets
		IL_289a: ldfld int32 SecondaryTarget::Stun
		IL_289f: add
		IL_28a0: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltStun>5__26'
		// 							<bonusAltUnaware>5__27 += gamePlayer.CurrentCardEffects[num76].AddedSecondaryTargets.Unaware;
		IL_28a5: ldarg.0
		IL_28a6: ldarg.0
		IL_28a7: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltUnaware>5__27'
		IL_28ac: ldloc.1
		IL_28ad: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_28b2: ldloc.s 15
		IL_28b4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_28b9: ldfld class SecondaryTarget CardEffect::AddedSecondaryTargets
		IL_28be: ldfld int32 SecondaryTarget::Unaware
		IL_28c3: add
		IL_28c4: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltUnaware>5__27'
		// 							<bonusAltDistance>5__28 += gamePlayer.CurrentCardEffects[num76].AddedSecondaryTargets.Distance;
		IL_28c9: ldarg.0
		IL_28ca: ldarg.0
		IL_28cb: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDistance>5__28'
		IL_28d0: ldloc.1
		IL_28d1: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_28d6: ldloc.s 15
		IL_28d8: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_28dd: ldfld class SecondaryTarget CardEffect::AddedSecondaryTargets
		IL_28e2: ldfld int32 SecondaryTarget::Distance
		IL_28e7: add
		IL_28e8: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDistance>5__28'

		// 					if (gamePlayer.CurrentCardEffects[num76].AddedEnemyEffects.Length != 0)
		IL_28ed: ldloc.1
		IL_28ee: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_28f3: ldloc.s 15
		IL_28f5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_28fa: ldfld class EnemyEffect[] CardEffect::AddedEnemyEffects
		IL_28ff: ldlen
		IL_2900: brfalse IL_298e

		// 						for (int num83 = 0; num83 < gamePlayer.CurrentCardEffects[num76].AddedEnemyEffects.Length; num83++)
		IL_2905: ldc.i4.0
		IL_2906: stloc.s 22
		// 							<enemyEffects>5__33.Add(gamePlayer.CurrentCardEffects[num76].AddedEnemyEffects[num83]);
		IL_2908: br.s IL_2930
		// loop start (head: IL_2930)
			IL_290a: ldarg.0
			IL_290b: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<enemyEffects>5__33'
			IL_2910: ldloc.1
			IL_2911: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
			IL_2916: ldloc.s 15
			IL_2918: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
			IL_291d: ldfld class EnemyEffect[] CardEffect::AddedEnemyEffects
			IL_2922: ldloc.s 22
			IL_2924: ldelem.ref
			IL_2925: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::Add(!0)
			// 						for (int num83 = 0; num83 < gamePlayer.CurrentCardEffects[num76].AddedEnemyEffects.Length; num83++)
			IL_292a: ldloc.s 22
			IL_292c: ldc.i4.1
			IL_292d: add
			IL_292e: stloc.s 22

			// 						for (int num83 = 0; num83 < gamePlayer.CurrentCardEffects[num76].AddedEnemyEffects.Length; num83++)
			IL_2930: ldloc.s 22
			IL_2932: ldloc.1
			IL_2933: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
			IL_2938: ldloc.s 15
			IL_293a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
			IL_293f: ldfld class EnemyEffect[] CardEffect::AddedEnemyEffects
			IL_2944: ldlen
			IL_2945: conv.i4
			IL_2946: blt.s IL_290a
		// end loop

		// 						if (<currentSecondaryTargets>5__36 != null && !gamePlayer.CurrentCardEffects[num76].ApplyOnlyToPrimaryEffect && !<currentSecondaryTargets>5__36.IgnoreCardEffects)
		IL_2948: ldarg.0
		IL_2949: ldfld class SecondaryTarget GamePlayer/'<PlayCard>d__194'::'<currentSecondaryTargets>5__36'
		IL_294e: brfalse.s IL_298e

		IL_2950: ldloc.1
		IL_2951: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_2956: ldloc.s 15
		IL_2958: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_295d: ldfld bool CardEffect::ApplyOnlyToPrimaryEffect
		IL_2962: brtrue.s IL_298e

		// 							<secondaryEnemyEffects>5__34.AddRange(gamePlayer.CurrentCardEffects[num76].AddedEnemyEffects);
		IL_2964: ldarg.0
		IL_2965: ldfld class SecondaryTarget GamePlayer/'<PlayCard>d__194'::'<currentSecondaryTargets>5__36'
		IL_296a: ldfld bool SecondaryTarget::IgnoreCardEffects
		IL_296f: brtrue.s IL_298e

		IL_2971: ldarg.0
		IL_2972: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<secondaryEnemyEffects>5__34'
		IL_2977: ldloc.1
		IL_2978: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_297d: ldloc.s 15
		IL_297f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_2984: ldfld class EnemyEffect[] CardEffect::AddedEnemyEffects
		IL_2989: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::AddRange(class [netstandard]System.Collections.Generic.IEnumerable`1<!0>)

		// 					if (gamePlayer.CurrentCardEffects[num76].AddedOnKill != null && gamePlayer.CurrentCardEffects[num76].AddedOnKill.ChanceToTrigger > 0)
		IL_298e: ldloc.1
		IL_298f: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_2994: ldloc.s 15
		IL_2996: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_299b: ldfld class OnKillEffects CardEffect::AddedOnKill
		IL_29a0: brfalse.s IL_29d9

		IL_29a2: ldloc.1
		IL_29a3: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_29a8: ldloc.s 15
		IL_29aa: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_29af: ldfld class OnKillEffects CardEffect::AddedOnKill
		IL_29b4: ldfld int32 OnKillEffects::ChanceToTrigger
		IL_29b9: ldc.i4.0
		IL_29ba: ble.s IL_29d9

		// 						<onKillEffects>5__29.Add(gamePlayer.CurrentCardEffects[num76].AddedOnKill);
		IL_29bc: ldarg.0
		IL_29bd: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
		IL_29c2: ldloc.1
		IL_29c3: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_29c8: ldloc.s 15
		IL_29ca: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_29cf: ldfld class OnKillEffects CardEffect::AddedOnKill
		IL_29d4: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::Add(!0)

		// 					if (gamePlayer.CurrentCardEffects[num76].AddedCancelledCardEffects != null)
		IL_29d9: ldloc.1
		IL_29da: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_29df: ldloc.s 15
		IL_29e1: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_29e6: ldfld class Card[] CardEffect::AddedCancelledCardEffects
		IL_29eb: brfalse.s IL_2a4c

		// 						for (int num84 = 0; num84 < gamePlayer.CurrentCardEffects[num76].AddedCancelledCardEffects.Length; num84++)
		IL_29ed: ldc.i4.0
		IL_29ee: stloc.s 23
		// 							if ((bool)gamePlayer.CurrentCardEffects[num76].AddedCancelledCardEffects[num84])
		IL_29f0: br.s IL_2a34
		// loop start (head: IL_2a34)
			IL_29f2: ldloc.1
			IL_29f3: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
			IL_29f8: ldloc.s 15
			IL_29fa: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
			IL_29ff: ldfld class Card[] CardEffect::AddedCancelledCardEffects
			IL_2a04: ldloc.s 23
			IL_2a06: ldelem.ref
			IL_2a07: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_2a0c: brfalse.s IL_2a2e

			// 								<cancelledCardEffects>5__35.Add(gamePlayer.CurrentCardEffects[num76].AddedCancelledCardEffects[num84]);
			IL_2a0e: ldarg.0
			IL_2a0f: ldfld class [netstandard]System.Collections.Generic.List`1<class Card> GamePlayer/'<PlayCard>d__194'::'<cancelledCardEffects>5__35'
			IL_2a14: ldloc.1
			IL_2a15: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
			IL_2a1a: ldloc.s 15
			IL_2a1c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
			IL_2a21: ldfld class Card[] CardEffect::AddedCancelledCardEffects
			IL_2a26: ldloc.s 23
			IL_2a28: ldelem.ref
			IL_2a29: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class Card>::Add(!0)

			// 						for (int num84 = 0; num84 < gamePlayer.CurrentCardEffects[num76].AddedCancelledCardEffects.Length; num84++)
			IL_2a2e: ldloc.s 23
			IL_2a30: ldc.i4.1
			IL_2a31: add
			IL_2a32: stloc.s 23

			// 						for (int num84 = 0; num84 < gamePlayer.CurrentCardEffects[num76].AddedCancelledCardEffects.Length; num84++)
			IL_2a34: ldloc.s 23
			IL_2a36: ldloc.1
			IL_2a37: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
			IL_2a3c: ldloc.s 15
			IL_2a3e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
			IL_2a43: ldfld class Card[] CardEffect::AddedCancelledCardEffects
			IL_2a48: ldlen
			IL_2a49: conv.i4
			IL_2a4a: blt.s IL_29f2
		// end loop

		// 					if (gamePlayer.CurrentCardEffects[num76].DurationType == EffectDurations.ApplyToNext)
		IL_2a4c: ldloc.1
		IL_2a4d: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_2a52: ldloc.s 15
		IL_2a54: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_2a59: ldfld valuetype EffectDurations CardEffect::DurationType
		IL_2a5e: brtrue IL_2b34

		// 						gamePlayer.CurrentCardEffects[num76].Duration--;
		IL_2a63: ldloc.1
		IL_2a64: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_2a69: ldloc.s 15
		IL_2a6b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_2a70: dup
		IL_2a71: ldfld int32 CardEffect::Duration
		IL_2a76: ldc.i4.1
		IL_2a77: sub
		IL_2a78: stfld int32 CardEffect::Duration
		// 						if ((bool)gamePlayer.CurrentCardEffects[num76].AssociatedFeedback)
		IL_2a7d: ldloc.1
		IL_2a7e: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_2a83: ldloc.s 15
		IL_2a85: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_2a8a: ldfld class SpecialEffectsGraphics CardEffect::AssociatedFeedback
		IL_2a8f: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_2a94: brfalse.s IL_2abf

		// 							gamePlayer.CurrentCardEffects[num76].AssociatedFeedback.UpdateDuration(gamePlayer.CurrentCardEffects[num76].Duration);
		IL_2a96: ldloc.1
		IL_2a97: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_2a9c: ldloc.s 15
		IL_2a9e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_2aa3: ldfld class SpecialEffectsGraphics CardEffect::AssociatedFeedback
		IL_2aa8: ldloc.1
		IL_2aa9: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_2aae: ldloc.s 15
		IL_2ab0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_2ab5: ldfld int32 CardEffect::Duration
		IL_2aba: callvirt instance void SpecialEffectsGraphics::UpdateDuration(int32)

		// 						if (gamePlayer.CurrentCardEffects[num76].Duration <= 0)
		IL_2abf: ldloc.1
		IL_2ac0: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_2ac5: ldloc.s 15
		IL_2ac7: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_2acc: ldfld int32 CardEffect::Duration
		IL_2ad1: ldc.i4.0
		IL_2ad2: bgt.s IL_2b34

		// 							if ((bool)gamePlayer.CurrentCardEffects[num76].AssociatedFeedback)
		IL_2ad4: ldloc.1
		IL_2ad5: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_2ada: ldloc.s 15
		IL_2adc: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_2ae1: ldfld class SpecialEffectsGraphics CardEffect::AssociatedFeedback
		IL_2ae6: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_2aeb: brfalse.s IL_2b27

		// 								gamePlayer.CurrentEffectVisuals.Remove(gamePlayer.CurrentCardEffects[num76].AssociatedFeedback);
		IL_2aed: ldloc.1
		IL_2aee: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
		IL_2af3: ldloc.1
		IL_2af4: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_2af9: ldloc.s 15
		IL_2afb: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_2b00: ldfld class SpecialEffectsGraphics CardEffect::AssociatedFeedback
		IL_2b05: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Remove(!0)
		IL_2b0a: pop
		// 								Object.Destroy(gamePlayer.CurrentCardEffects[num76].AssociatedFeedback.gameObject);
		IL_2b0b: ldloc.1
		IL_2b0c: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_2b11: ldloc.s 15
		IL_2b13: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_2b18: ldfld class SpecialEffectsGraphics CardEffect::AssociatedFeedback
		IL_2b1d: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
		IL_2b22: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

		// 							gamePlayer.CurrentCardEffects.RemoveAt(num76);
		IL_2b27: ldloc.1
		IL_2b28: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_2b2d: ldloc.s 15
		IL_2b2f: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class CardEffect>::RemoveAt(int32)

		// 			for (int num76 = gamePlayer.CurrentCardEffects.Count - 1; num76 >= 0; num76--)
		IL_2b34: ldloc.s 15
		IL_2b36: ldc.i4.1
		IL_2b37: sub
		IL_2b38: stloc.s 15

		// 			for (int num76 = gamePlayer.CurrentCardEffects.Count - 1; num76 >= 0; num76--)
		IL_2b3a: ldloc.s 15
		IL_2b3c: ldc.i4.0
		IL_2b3d: bge IL_1fa2
	// end loop

	// 		if ((bool)gamePlayer.SoundObjects.UseCard && (bool)<currentSound>5__7)
	IL_2b42: ldloc.1
	IL_2b43: ldfld class GameSounds GamePlayer::SoundObjects
	IL_2b48: ldfld class RandomSoundPlay GameSounds::UseCard
	IL_2b4d: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_2b52: brfalse.s IL_2b77

	IL_2b54: ldarg.0
	IL_2b55: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioClip GamePlayer/'<PlayCard>d__194'::'<currentSound>5__7'
	IL_2b5a: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_2b5f: brfalse.s IL_2b77

	// 			gamePlayer.SoundObjects.UseCard.PlaySound(<currentSound>5__7);
	IL_2b61: ldloc.1
	IL_2b62: ldfld class GameSounds GamePlayer::SoundObjects
	IL_2b67: ldfld class RandomSoundPlay GameSounds::UseCard
	IL_2b6c: ldarg.0
	IL_2b6d: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioClip GamePlayer/'<PlayCard>d__194'::'<currentSound>5__7'
	IL_2b72: callvirt instance void RandomSoundPlay::PlaySound(class [UnityEngine.AudioModule]UnityEngine.AudioClip)

	// 		if (<currentSecondaryTargets>5__36 != null)
	IL_2b77: ldarg.0
	IL_2b78: ldfld class SecondaryTarget GamePlayer/'<PlayCard>d__194'::'<currentSecondaryTargets>5__36'
	IL_2b7d: brfalse IL_2c16

	// 			if (<currentSecondaryTargets>5__36.EnemyEffects.Length != 0)
	IL_2b82: ldarg.0
	IL_2b83: ldfld class SecondaryTarget GamePlayer/'<PlayCard>d__194'::'<currentSecondaryTargets>5__36'
	IL_2b88: ldfld class EnemyEffect[] SecondaryTarget::EnemyEffects
	IL_2b8d: ldlen
	IL_2b8e: brfalse.s IL_2bc5

	// 				for (int num85 = 0; num85 < <currentSecondaryTargets>5__36.EnemyEffects.Length; num85++)
	IL_2b90: ldc.i4.0
	IL_2b91: stloc.s 24
	// 					<secondaryEnemyEffects>5__34.Add(<currentSecondaryTargets>5__36.EnemyEffects[num85]);
	IL_2b93: br.s IL_2bb4
	// loop start (head: IL_2bb4)
		IL_2b95: ldarg.0
		IL_2b96: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<secondaryEnemyEffects>5__34'
		IL_2b9b: ldarg.0
		IL_2b9c: ldfld class SecondaryTarget GamePlayer/'<PlayCard>d__194'::'<currentSecondaryTargets>5__36'
		IL_2ba1: ldfld class EnemyEffect[] SecondaryTarget::EnemyEffects
		IL_2ba6: ldloc.s 24
		IL_2ba8: ldelem.ref
		IL_2ba9: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::Add(!0)
		// 				for (int num85 = 0; num85 < <currentSecondaryTargets>5__36.EnemyEffects.Length; num85++)
		IL_2bae: ldloc.s 24
		IL_2bb0: ldc.i4.1
		IL_2bb1: add
		IL_2bb2: stloc.s 24

		// 				for (int num85 = 0; num85 < <currentSecondaryTargets>5__36.EnemyEffects.Length; num85++)
		IL_2bb4: ldloc.s 24
		IL_2bb6: ldarg.0
		IL_2bb7: ldfld class SecondaryTarget GamePlayer/'<PlayCard>d__194'::'<currentSecondaryTargets>5__36'
		IL_2bbc: ldfld class EnemyEffect[] SecondaryTarget::EnemyEffects
		IL_2bc1: ldlen
		IL_2bc2: conv.i4
		IL_2bc3: blt.s IL_2b95
	// end loop

	// 			if (gamePlayer.LastPlayedCard != null && <currentSecondaryTargets>5__36.ChainEnemyEffects.Length != 0)
	IL_2bc5: ldloc.1
	IL_2bc6: ldfld class Card GamePlayer::LastPlayedCard
	IL_2bcb: ldnull
	IL_2bcc: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_2bd1: brfalse.s IL_2c16

	IL_2bd3: ldarg.0
	IL_2bd4: ldfld class SecondaryTarget GamePlayer/'<PlayCard>d__194'::'<currentSecondaryTargets>5__36'
	IL_2bd9: ldfld class EnemyEffect[] SecondaryTarget::ChainEnemyEffects
	IL_2bde: ldlen
	IL_2bdf: brfalse.s IL_2c16

	// 				for (int num86 = 0; num86 < <currentSecondaryTargets>5__36.ChainEnemyEffects.Length; num86++)
	IL_2be1: ldc.i4.0
	IL_2be2: stloc.s 25
	// 					<secondaryEnemyEffects>5__34.Add(<currentSecondaryTargets>5__36.ChainEnemyEffects[num86]);
	IL_2be4: br.s IL_2c05
	// loop start (head: IL_2c05)
		IL_2be6: ldarg.0
		IL_2be7: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<secondaryEnemyEffects>5__34'
		IL_2bec: ldarg.0
		IL_2bed: ldfld class SecondaryTarget GamePlayer/'<PlayCard>d__194'::'<currentSecondaryTargets>5__36'
		IL_2bf2: ldfld class EnemyEffect[] SecondaryTarget::ChainEnemyEffects
		IL_2bf7: ldloc.s 25
		IL_2bf9: ldelem.ref
		IL_2bfa: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::Add(!0)
		// 				for (int num86 = 0; num86 < <currentSecondaryTargets>5__36.ChainEnemyEffects.Length; num86++)
		IL_2bff: ldloc.s 25
		IL_2c01: ldc.i4.1
		IL_2c02: add
		IL_2c03: stloc.s 25

		// 				for (int num86 = 0; num86 < <currentSecondaryTargets>5__36.ChainEnemyEffects.Length; num86++)
		IL_2c05: ldloc.s 25
		IL_2c07: ldarg.0
		IL_2c08: ldfld class SecondaryTarget GamePlayer/'<PlayCard>d__194'::'<currentSecondaryTargets>5__36'
		IL_2c0d: ldfld class EnemyEffect[] SecondaryTarget::ChainEnemyEffects
		IL_2c12: ldlen
		IL_2c13: conv.i4
		IL_2c14: blt.s IL_2be6
	// end loop

	// 		if (selectedCard.Model.SpecialCosts.Length != 0)
	IL_2c16: ldarg.0
	IL_2c17: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_2c1c: ldfld class Card InGameCard::Model
	IL_2c21: ldfld class SpecialStatCost[] Card::SpecialCosts
	IL_2c26: ldlen
	IL_2c27: brfalse IL_2ccf

	// 			for (int num87 = 0; num87 < <specialCosts>5__31.Count; num87++)
	IL_2c2c: ldc.i4.0
	IL_2c2d: stloc.s 26
	// 				for (int num88 = 0; num88 < selectedCard.Model.SpecialCosts.Length; num88++)
	IL_2c2f: br IL_2cbd
	// loop start (head: IL_2cbd)
		IL_2c34: ldc.i4.0
		IL_2c35: stloc.s 27
		// 					if (<specialCosts>5__31[num87].Stat == selectedCard.Model.SpecialCosts[num88].Stat)
		IL_2c37: br.s IL_2ca1
		// loop start (head: IL_2ca1)
			IL_2c39: ldarg.0
			IL_2c3a: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost> GamePlayer/'<PlayCard>d__194'::'<specialCosts>5__31'
			IL_2c3f: ldloc.s 26
			IL_2c41: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost>::get_Item(int32)
			IL_2c46: ldfld class SpecialStat SpecialStatCost::Stat
			IL_2c4b: ldarg.0
			IL_2c4c: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_2c51: ldfld class Card InGameCard::Model
			IL_2c56: ldfld class SpecialStatCost[] Card::SpecialCosts
			IL_2c5b: ldloc.s 27
			IL_2c5d: ldelem.ref
			IL_2c5e: ldfld class SpecialStat SpecialStatCost::Stat
			IL_2c63: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_2c68: brfalse.s IL_2c9b

			// 						<specialCosts>5__31[num87].StatCost += selectedCard.Model.SpecialCosts[num88].StatCost;
			IL_2c6a: ldarg.0
			IL_2c6b: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost> GamePlayer/'<PlayCard>d__194'::'<specialCosts>5__31'
			IL_2c70: ldloc.s 26
			IL_2c72: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost>::get_Item(int32)
			IL_2c77: dup
			IL_2c78: ldfld int32 SpecialStatCost::StatCost
			IL_2c7d: ldarg.0
			IL_2c7e: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_2c83: ldfld class Card InGameCard::Model
			IL_2c88: ldfld class SpecialStatCost[] Card::SpecialCosts
			IL_2c8d: ldloc.s 27
			IL_2c8f: ldelem.ref
			IL_2c90: ldfld int32 SpecialStatCost::StatCost
			IL_2c95: add
			IL_2c96: stfld int32 SpecialStatCost::StatCost

			// 				for (int num88 = 0; num88 < selectedCard.Model.SpecialCosts.Length; num88++)
			IL_2c9b: ldloc.s 27
			IL_2c9d: ldc.i4.1
			IL_2c9e: add
			IL_2c9f: stloc.s 27

			// 				for (int num88 = 0; num88 < selectedCard.Model.SpecialCosts.Length; num88++)
			IL_2ca1: ldloc.s 27
			IL_2ca3: ldarg.0
			IL_2ca4: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_2ca9: ldfld class Card InGameCard::Model
			IL_2cae: ldfld class SpecialStatCost[] Card::SpecialCosts
			IL_2cb3: ldlen
			IL_2cb4: conv.i4
			IL_2cb5: blt.s IL_2c39
		// end loop

		// 			for (int num87 = 0; num87 < <specialCosts>5__31.Count; num87++)
		IL_2cb7: ldloc.s 26
		IL_2cb9: ldc.i4.1
		IL_2cba: add
		IL_2cbb: stloc.s 26

		// 			for (int num87 = 0; num87 < <specialCosts>5__31.Count; num87++)
		IL_2cbd: ldloc.s 26
		IL_2cbf: ldarg.0
		IL_2cc0: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost> GamePlayer/'<PlayCard>d__194'::'<specialCosts>5__31'
		IL_2cc5: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost>::get_Count()
		IL_2cca: blt IL_2c34
	// end loop

	// 		if (gamePlayer.LastPlayedCard != null && gamePlayer.IsOnChain && selectedCard.Model.ChainSpecialCosts.Length != 0)
	IL_2ccf: ldloc.1
	IL_2cd0: ldfld class Card GamePlayer::LastPlayedCard
	IL_2cd5: ldnull
	IL_2cd6: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_2cdb: brfalse IL_2da4

	IL_2ce0: ldloc.1
	IL_2ce1: call instance bool GamePlayer::get_IsOnChain()
	IL_2ce6: brfalse IL_2da4

	// 			for (int num89 = 0; num89 < <specialCosts>5__31.Count; num89++)
	IL_2ceb: ldarg.0
	IL_2cec: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_2cf1: ldfld class Card InGameCard::Model
	IL_2cf6: ldfld class SpecialStatCost[] Card::ChainSpecialCosts
	IL_2cfb: ldlen
	IL_2cfc: brfalse IL_2da4

	IL_2d01: ldc.i4.0
	IL_2d02: stloc.s 28
	// 				for (int num90 = 0; num90 < selectedCard.Model.ChainSpecialCosts.Length; num90++)
	IL_2d04: br IL_2d92
	// loop start (head: IL_2d92)
		IL_2d09: ldc.i4.0
		IL_2d0a: stloc.s 29
		// 					if (<specialCosts>5__31[num89].Stat == selectedCard.Model.ChainSpecialCosts[num90].Stat)
		IL_2d0c: br.s IL_2d76
		// loop start (head: IL_2d76)
			IL_2d0e: ldarg.0
			IL_2d0f: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost> GamePlayer/'<PlayCard>d__194'::'<specialCosts>5__31'
			IL_2d14: ldloc.s 28
			IL_2d16: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost>::get_Item(int32)
			IL_2d1b: ldfld class SpecialStat SpecialStatCost::Stat
			IL_2d20: ldarg.0
			IL_2d21: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_2d26: ldfld class Card InGameCard::Model
			IL_2d2b: ldfld class SpecialStatCost[] Card::ChainSpecialCosts
			IL_2d30: ldloc.s 29
			IL_2d32: ldelem.ref
			IL_2d33: ldfld class SpecialStat SpecialStatCost::Stat
			IL_2d38: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_2d3d: brfalse.s IL_2d70

			// 						<specialCosts>5__31[num89].StatCost += selectedCard.Model.ChainSpecialCosts[num90].StatCost;
			IL_2d3f: ldarg.0
			IL_2d40: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost> GamePlayer/'<PlayCard>d__194'::'<specialCosts>5__31'
			IL_2d45: ldloc.s 28
			IL_2d47: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost>::get_Item(int32)
			IL_2d4c: dup
			IL_2d4d: ldfld int32 SpecialStatCost::StatCost
			IL_2d52: ldarg.0
			IL_2d53: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_2d58: ldfld class Card InGameCard::Model
			IL_2d5d: ldfld class SpecialStatCost[] Card::ChainSpecialCosts
			IL_2d62: ldloc.s 29
			IL_2d64: ldelem.ref
			IL_2d65: ldfld int32 SpecialStatCost::StatCost
			IL_2d6a: add
			IL_2d6b: stfld int32 SpecialStatCost::StatCost

			// 				for (int num90 = 0; num90 < selectedCard.Model.ChainSpecialCosts.Length; num90++)
			IL_2d70: ldloc.s 29
			IL_2d72: ldc.i4.1
			IL_2d73: add
			IL_2d74: stloc.s 29

			// 				for (int num90 = 0; num90 < selectedCard.Model.ChainSpecialCosts.Length; num90++)
			IL_2d76: ldloc.s 29
			IL_2d78: ldarg.0
			IL_2d79: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_2d7e: ldfld class Card InGameCard::Model
			IL_2d83: ldfld class SpecialStatCost[] Card::ChainSpecialCosts
			IL_2d88: ldlen
			IL_2d89: conv.i4
			IL_2d8a: blt.s IL_2d0e
		// end loop

		// 			for (int num89 = 0; num89 < <specialCosts>5__31.Count; num89++)
		IL_2d8c: ldloc.s 28
		IL_2d8e: ldc.i4.1
		IL_2d8f: add
		IL_2d90: stloc.s 28

		// 			for (int num89 = 0; num89 < <specialCosts>5__31.Count; num89++)
		IL_2d92: ldloc.s 28
		IL_2d94: ldarg.0
		IL_2d95: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost> GamePlayer/'<PlayCard>d__194'::'<specialCosts>5__31'
		IL_2d9a: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost>::get_Count()
		IL_2d9f: blt IL_2d09
	// end loop

	// 		if (selectedCard.Model.DamagePerSpecialCharge > 0 && gamePlayer.Stats.Specials.Count > 0 && selectedCard.Model.SpecialCosts.Length != 0)
	IL_2da4: ldarg.0
	IL_2da5: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_2daa: ldfld class Card InGameCard::Model
	IL_2daf: ldfld int32 Card::DamagePerSpecialCharge
	IL_2db4: ldc.i4.0
	IL_2db5: ble IL_2edf

	IL_2dba: ldloc.1
	IL_2dbb: ldfld class PlayerStats GamePlayer::Stats
	IL_2dc0: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_2dc5: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
	IL_2dca: ldc.i4.0
	IL_2dcb: ble IL_2edf

	IL_2dd0: ldarg.0
	IL_2dd1: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_2dd6: ldfld class Card InGameCard::Model
	IL_2ddb: ldfld class SpecialStatCost[] Card::SpecialCosts
	IL_2de0: ldlen
	IL_2de1: brfalse IL_2edf

	// 			for (int num91 = 0; num91 < gamePlayer.Stats.Specials.Count; num91++)
	IL_2de6: ldc.i4.0
	IL_2de7: stloc.s 30
	// 				if (!(gamePlayer.Stats.Specials[num91].Model != selectedCard.Model.SpecialCosts[0].Stat) && gamePlayer.Stats.Specials[num91].CurrentValue > <specialCosts>5__31[num91].StatCost)
	IL_2de9: br IL_2ec8
	// loop start (head: IL_2ec8)
		IL_2dee: ldloc.1
		IL_2def: ldfld class PlayerStats GamePlayer::Stats
		IL_2df4: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
		IL_2df9: ldloc.s 30
		IL_2dfb: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
		IL_2e00: ldfld class SpecialStat InGameSpecialStat::Model
		IL_2e05: ldarg.0
		IL_2e06: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_2e0b: ldfld class Card InGameCard::Model
		IL_2e10: ldfld class SpecialStatCost[] Card::SpecialCosts
		IL_2e15: ldc.i4.0
		IL_2e16: ldelem.ref
		IL_2e17: ldfld class SpecialStat SpecialStatCost::Stat
		IL_2e1c: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_2e21: brtrue IL_2ec2

		IL_2e26: ldloc.1
		IL_2e27: ldfld class PlayerStats GamePlayer::Stats
		IL_2e2c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
		IL_2e31: ldloc.s 30
		IL_2e33: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
		IL_2e38: callvirt instance int32 InGameSpecialStat::get_CurrentValue()
		IL_2e3d: ldarg.0
		IL_2e3e: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost> GamePlayer/'<PlayCard>d__194'::'<specialCosts>5__31'
		IL_2e43: ldloc.s 30
		IL_2e45: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost>::get_Item(int32)
		IL_2e4a: ldfld int32 SpecialStatCost::StatCost
		IL_2e4f: ble.s IL_2ec2

		// 					for (int num92 = gamePlayer.Stats.Specials[num91].CurrentValue; num92 > <specialCosts>5__31[num91].StatCost; num92--)
		IL_2e51: ldloc.1
		IL_2e52: ldfld class PlayerStats GamePlayer::Stats
		IL_2e57: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
		IL_2e5c: ldloc.s 30
		IL_2e5e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
		IL_2e63: callvirt instance int32 InGameSpecialStat::get_CurrentValue()
		IL_2e68: stloc.s 31
		// (no C# code)
		IL_2e6a: br.s IL_2eac
		// loop start (head: IL_2eac)
			// 						<bonusDamage>5__11 += selectedCard.Model.DamagePerSpecialCharge;
			IL_2e6c: ldarg.0
			IL_2e6d: ldarg.0
			IL_2e6e: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDamage>5__11'
			IL_2e73: ldarg.0
			IL_2e74: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_2e79: ldfld class Card InGameCard::Model
			IL_2e7e: ldfld int32 Card::DamagePerSpecialCharge
			IL_2e83: add
			IL_2e84: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDamage>5__11'
			// 						<bonusAltDamage>5__23 += selectedCard.Model.DamagePerSpecialCharge;
			IL_2e89: ldarg.0
			IL_2e8a: ldarg.0
			IL_2e8b: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDamage>5__23'
			IL_2e90: ldarg.0
			IL_2e91: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_2e96: ldfld class Card InGameCard::Model
			IL_2e9b: ldfld int32 Card::DamagePerSpecialCharge
			IL_2ea0: add
			IL_2ea1: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDamage>5__23'
			// 					for (int num92 = gamePlayer.Stats.Specials[num91].CurrentValue; num92 > <specialCosts>5__31[num91].StatCost; num92--)
			IL_2ea6: ldloc.s 31
			IL_2ea8: ldc.i4.1
			IL_2ea9: sub
			IL_2eaa: stloc.s 31

			// 					for (int num92 = gamePlayer.Stats.Specials[num91].CurrentValue; num92 > <specialCosts>5__31[num91].StatCost; num92--)
			IL_2eac: ldloc.s 31
			IL_2eae: ldarg.0
			IL_2eaf: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost> GamePlayer/'<PlayCard>d__194'::'<specialCosts>5__31'
			IL_2eb4: ldloc.s 30
			IL_2eb6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost>::get_Item(int32)
			IL_2ebb: ldfld int32 SpecialStatCost::StatCost
			IL_2ec0: bgt.s IL_2e6c
		// end loop

		// 			for (int num91 = 0; num91 < gamePlayer.Stats.Specials.Count; num91++)
		IL_2ec2: ldloc.s 30
		IL_2ec4: ldc.i4.1
		IL_2ec5: add
		IL_2ec6: stloc.s 30

		// 			for (int num91 = 0; num91 < gamePlayer.Stats.Specials.Count; num91++)
		IL_2ec8: ldloc.s 30
		IL_2eca: ldloc.1
		IL_2ecb: ldfld class PlayerStats GamePlayer::Stats
		IL_2ed0: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
		IL_2ed5: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
		IL_2eda: blt IL_2dee
	// end loop

	// 		<impactedEnemy>5__38 = false;
	IL_2edf: ldarg.0
	IL_2ee0: ldc.i4.0
	IL_2ee1: stfld bool GamePlayer/'<PlayCard>d__194'::'<impactedEnemy>5__38'
	// 		<impactedPrimaryTarget>5__39 = <selectedEnemies>5__3.Count == 0;
	IL_2ee6: ldarg.0
	IL_2ee7: ldarg.0
	IL_2ee8: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_2eed: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_2ef2: ldc.i4.0
	IL_2ef3: ceq
	IL_2ef5: stfld bool GamePlayer/'<PlayCard>d__194'::'<impactedPrimaryTarget>5__39'
	// 		if (<selectedEnemies>5__3.Count > 0 && (selectedCard.CurrentDamage + <bonusDamage>5__11 + <bonusDamageOnStunned>5__12 + <bonusDamageOnDistance>5__13 + selectedCard.Model.ExtraDamageIfStunned + selectedCard.Model.ExtraDamageIfDistant > 0 || selectedCard.CurrentStun + <bonusStun>5__15 + selectedCard.Model.ExtraStunIfDistant > 0 || selectedCard.CurrentUnawareness + <bonusUnawareness>5__16 != 0 || selectedCard.CurrentDistance + <bonusDistance>5__17 != 0 || <enemyEffects>5__33.Count > 0))
	IL_2efa: ldarg.0
	IL_2efb: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_2f00: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_2f05: ldc.i4.0
	IL_2f06: ble IL_4f4a

	IL_2f0b: ldarg.0
	IL_2f0c: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_2f11: callvirt instance int32 InGameCard::get_CurrentDamage()
	IL_2f16: ldarg.0
	IL_2f17: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDamage>5__11'
	IL_2f1c: add
	IL_2f1d: ldarg.0
	IL_2f1e: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDamageOnStunned>5__12'
	IL_2f23: add
	IL_2f24: ldarg.0
	IL_2f25: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDamageOnDistance>5__13'
	IL_2f2a: add
	IL_2f2b: ldarg.0
	IL_2f2c: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_2f31: ldfld class Card InGameCard::Model
	IL_2f36: ldfld int32 Card::ExtraDamageIfStunned
	IL_2f3b: add
	IL_2f3c: ldarg.0
	IL_2f3d: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_2f42: ldfld class Card InGameCard::Model
	IL_2f47: ldfld int32 Card::ExtraDamageIfDistant
	IL_2f4c: add
	IL_2f4d: ldc.i4.0
	IL_2f4e: bgt.s IL_2faf

	IL_2f50: ldarg.0
	IL_2f51: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_2f56: callvirt instance int32 InGameCard::get_CurrentStun()
	IL_2f5b: ldarg.0
	IL_2f5c: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusStun>5__15'
	IL_2f61: add
	IL_2f62: ldarg.0
	IL_2f63: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_2f68: ldfld class Card InGameCard::Model
	IL_2f6d: ldfld int32 Card::ExtraStunIfDistant
	IL_2f72: add
	IL_2f73: ldc.i4.0
	IL_2f74: bgt.s IL_2faf

	IL_2f76: ldarg.0
	IL_2f77: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_2f7c: callvirt instance int32 InGameCard::get_CurrentUnawareness()
	IL_2f81: ldarg.0
	IL_2f82: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusUnawareness>5__16'
	IL_2f87: add
	IL_2f88: brtrue.s IL_2faf

	// (no C# code)
	IL_2f8a: ldarg.0
	IL_2f8b: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_2f90: callvirt instance int32 InGameCard::get_CurrentDistance()
	IL_2f95: ldarg.0
	IL_2f96: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDistance>5__17'
	IL_2f9b: add
	IL_2f9c: brtrue.s IL_2faf

	// 			<dodged>5__40 = new bool[<selectedEnemies>5__3.Count];
	IL_2f9e: ldarg.0
	IL_2f9f: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<enemyEffects>5__33'
	IL_2fa4: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::get_Count()
	IL_2fa9: ldc.i4.0
	IL_2faa: ble IL_4f4a

	IL_2faf: ldarg.0
	IL_2fb0: ldarg.0
	IL_2fb1: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_2fb6: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_2fbb: newarr [netstandard]System.Boolean
	IL_2fc0: stfld bool[] GamePlayer/'<PlayCard>d__194'::'<dodged>5__40'
	// 			int num59 = 0;
	IL_2fc5: ldc.i4.0
	IL_2fc6: stloc.s 32
	// 			<extraStun>5__41 = 0;
	IL_2fc8: ldarg.0
	IL_2fc9: ldc.i4.0
	IL_2fca: stfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	// 			<totalDmg>5__42 = new int[<selectedEnemies>5__3.Count];
	IL_2fcf: ldarg.0
	IL_2fd0: ldarg.0
	IL_2fd1: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_2fd6: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_2fdb: newarr [netstandard]System.Int32
	IL_2fe0: stfld int32[] GamePlayer/'<PlayCard>d__194'::'<totalDmg>5__42'
	// 			<sensitivityDamage>5__43 = 0;
	IL_2fe5: ldarg.0
	IL_2fe6: ldc.i4.0
	IL_2fe7: stfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	// 			<healthBeforeAttack>5__44 = 0;
	IL_2fec: ldarg.0
	IL_2fed: ldc.i4.0
	IL_2fee: stfld int32 GamePlayer/'<PlayCard>d__194'::'<healthBeforeAttack>5__44'
	// 			<i>5__46 = 0;
	IL_2ff3: ldarg.0
	IL_2ff4: ldc.i4.0
	IL_2ff5: stfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	// 			goto IL_3c13;
	IL_2ffa: br IL_3c13

	// 			<dodged>5__40[<i>5__46] = false;
	IL_2fff: ldarg.0
	IL_3000: ldfld bool[] GamePlayer/'<PlayCard>d__194'::'<dodged>5__40'
	IL_3005: ldarg.0
	IL_3006: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_300b: ldc.i4.0
	IL_300c: stelem.i1
	// 			<healthBeforeAttack>5__44 = <selectedEnemies>5__3[<i>5__46].CurrentHP;
	IL_300d: ldarg.0
	IL_300e: ldarg.0
	IL_300f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3014: ldarg.0
	IL_3015: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_301a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_301f: ldfld int32 InGameEnemy::CurrentHP
	IL_3024: stfld int32 GamePlayer/'<PlayCard>d__194'::'<healthBeforeAttack>5__44'
	// 			int num59 = ((<selectedEnemies>5__3[<i>5__46].Stunned > 0 || <selectedEnemies>5__3[<i>5__46].Unaware > 0) ? (selectedCard.Model.ExtraDamageIfStunned + <bonusDamageOnStunned>5__12) : 0);
	IL_3029: ldarg.0
	IL_302a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_302f: ldarg.0
	IL_3030: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3035: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_303a: ldfld int32 InGameEnemy::Stunned
	IL_303f: ldc.i4.0
	IL_3040: bgt.s IL_305e

	IL_3042: ldarg.0
	IL_3043: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3048: ldarg.0
	IL_3049: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_304e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3053: ldfld int32 InGameEnemy::Unaware
	IL_3058: ldc.i4.0
	IL_3059: bgt.s IL_305e

	IL_305b: ldc.i4.0
	IL_305c: br.s IL_3075

	// 			if (<selectedEnemies>5__3[<i>5__46].RangeStunned > 0)
	IL_305e: ldarg.0
	IL_305f: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_3064: ldfld class Card InGameCard::Model
	IL_3069: ldfld int32 Card::ExtraDamageIfStunned
	IL_306e: ldarg.0
	IL_306f: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDamageOnStunned>5__12'
	IL_3074: add

	IL_3075: stloc.s 32
	IL_3077: ldarg.0
	IL_3078: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_307d: ldarg.0
	IL_307e: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3083: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3088: ldfld int32 InGameEnemy::RangeStunned
	IL_308d: ldc.i4.0
	IL_308e: ble.s IL_30c2

	// 				num59 += selectedCard.Model.ExtraDamageIfDistant + <bonusDamageOnDistance>5__13;
	IL_3090: ldloc.s 32
	IL_3092: ldarg.0
	IL_3093: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_3098: ldfld class Card InGameCard::Model
	IL_309d: ldfld int32 Card::ExtraDamageIfDistant
	IL_30a2: ldarg.0
	IL_30a3: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDamageOnDistance>5__13'
	IL_30a8: add
	IL_30a9: add
	IL_30aa: stloc.s 32
	// 				<extraStun>5__41 = selectedCard.Model.ExtraStunIfDistant;
	IL_30ac: ldarg.0
	IL_30ad: ldarg.0
	IL_30ae: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_30b3: ldfld class Card InGameCard::Model
	IL_30b8: ldfld int32 Card::ExtraStunIfDistant
	IL_30bd: stfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'

	// 			<sensitivityDamage>5__43 = ((selectedCard.CurrentDamage + <bonusDamage>5__11 + num59 > 0) ? <selectedEnemies>5__3[<i>5__46].CurrentDamageSensitivity : 0);
	IL_30c2: ldarg.0
	IL_30c3: ldarg.0
	IL_30c4: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_30c9: callvirt instance int32 InGameCard::get_CurrentDamage()
	IL_30ce: ldarg.0
	IL_30cf: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDamage>5__11'
	IL_30d4: add
	IL_30d5: ldloc.s 32
	IL_30d7: add
	IL_30d8: ldc.i4.0
	IL_30d9: bgt.s IL_30de

	IL_30db: ldc.i4.0
	IL_30dc: br.s IL_30f4

	IL_30de: ldarg.0
	IL_30df: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_30e4: ldarg.0
	IL_30e5: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_30ea: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_30ef: ldfld int32 InGameEnemy::CurrentDamageSensitivity

	IL_30f4: stfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	// 			if (!selectedCard.Model.Undodgeable && !<bonusUndodgeable>5__22)
	IL_30f9: ldarg.0
	IL_30fa: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_30ff: ldfld class Card InGameCard::Model
	IL_3104: ldfld bool Card::Undodgeable
	IL_3109: brtrue.s IL_316d

	IL_310b: ldarg.0
	IL_310c: ldfld bool GamePlayer/'<PlayCard>d__194'::'<bonusUndodgeable>5__22'
	IL_3111: brtrue.s IL_316d

	// 				<dodged>5__40[<i>5__46] = <selectedEnemies>5__3[<i>5__46].CurrentDodges > 0 && <selectedEnemies>5__3[<i>5__46].Stunned == 0 && <selectedEnemies>5__3[<i>5__46].Unaware == 0;
	IL_3113: ldarg.0
	IL_3114: ldfld bool[] GamePlayer/'<PlayCard>d__194'::'<dodged>5__40'
	IL_3119: ldarg.0
	IL_311a: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_311f: ldarg.0
	IL_3120: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3125: ldarg.0
	IL_3126: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_312b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3130: ldfld int32 InGameEnemy::CurrentDodges
	IL_3135: ldc.i4.0
	IL_3136: ble.s IL_316b

	IL_3138: ldarg.0
	IL_3139: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_313e: ldarg.0
	IL_313f: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3144: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3149: ldfld int32 InGameEnemy::Stunned
	IL_314e: brtrue.s IL_316b

	IL_3150: ldarg.0
	IL_3151: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3156: ldarg.0
	IL_3157: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_315c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3161: ldfld int32 InGameEnemy::Unaware
	IL_3166: ldc.i4.0
	IL_3167: ceq
	IL_3169: br.s IL_316c

	IL_316b: ldc.i4.0

	IL_316c: stelem.i1

	// 			if (!<dodged>5__40[<i>5__46])
	IL_316d: ldarg.0
	IL_316e: ldfld bool[] GamePlayer/'<PlayCard>d__194'::'<dodged>5__40'
	IL_3173: ldarg.0
	IL_3174: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3179: ldelem.u1
	IL_317a: brtrue IL_3b75

	// 				<impactedEnemy>5__38 = true;
	IL_317f: ldarg.0
	IL_3180: ldc.i4.1
	IL_3181: stfld bool GamePlayer/'<PlayCard>d__194'::'<impactedEnemy>5__38'
	// 				<impactedPrimaryTarget>5__39 = true;
	IL_3186: ldarg.0
	IL_3187: ldc.i4.1
	IL_3188: stfld bool GamePlayer/'<PlayCard>d__194'::'<impactedPrimaryTarget>5__39'
	// 				if (<selectedEnemies>5__3[<i>5__46].Stunned == 0 && selectedCard.CurrentDamage + <bonusDamage>5__11 + num59 > 0)
	IL_318d: ldarg.0
	IL_318e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3193: ldarg.0
	IL_3194: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3199: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_319e: ldfld int32 InGameEnemy::Stunned
	IL_31a3: brtrue.s IL_321e

	IL_31a5: ldarg.0
	IL_31a6: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_31ab: callvirt instance int32 InGameCard::get_CurrentDamage()
	IL_31b0: ldarg.0
	IL_31b1: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDamage>5__11'
	IL_31b6: add
	IL_31b7: ldloc.s 32
	IL_31b9: add
	IL_31ba: ldc.i4.0
	IL_31bb: ble.s IL_321e

	// 					if (selectedCard.CurrentStun + <bonusStun>5__15 == 0)
	IL_31bd: ldarg.0
	IL_31be: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_31c3: callvirt instance int32 InGameCard::get_CurrentStun()
	IL_31c8: ldarg.0
	IL_31c9: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusStun>5__15'
	IL_31ce: add
	IL_31cf: brtrue.s IL_31ea

	// 						<selectedEnemies>5__3[<i>5__46].Unaware = 0;
	IL_31d1: ldarg.0
	IL_31d2: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_31d7: ldarg.0
	IL_31d8: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_31dd: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_31e2: ldc.i4.0
	IL_31e3: stfld int32 InGameEnemy::Unaware
	// 					else if (<selectedEnemies>5__3[<i>5__46].Model.StunImmune)
	IL_31e8: br.s IL_321e

	IL_31ea: ldarg.0
	IL_31eb: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_31f0: ldarg.0
	IL_31f1: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_31f6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_31fb: ldfld class Enemy InGameEnemy::Model
	IL_3200: ldfld bool Enemy::StunImmune
	IL_3205: brfalse.s IL_321e

	// 						<selectedEnemies>5__3[<i>5__46].Unaware = 0;
	IL_3207: ldarg.0
	IL_3208: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_320d: ldarg.0
	IL_320e: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3213: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3218: ldc.i4.0
	IL_3219: stfld int32 InGameEnemy::Unaware

	// 				if (selectedCard.CurrentDamage + <bonusDamage>5__11 + num59 + <sensitivityDamage>5__43 > <selectedEnemies>5__3[<i>5__46].CurrentArmor - (selectedCard.CurrentArmorPiercing + <bonusArmorPiercing>5__14))
	IL_321e: ldarg.0
	IL_321f: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_3224: callvirt instance int32 InGameCard::get_CurrentDamage()
	IL_3229: ldarg.0
	IL_322a: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDamage>5__11'
	IL_322f: add
	IL_3230: ldloc.s 32
	IL_3232: add
	IL_3233: ldarg.0
	IL_3234: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_3239: add
	IL_323a: ldarg.0
	IL_323b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3240: ldarg.0
	IL_3241: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3246: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_324b: ldfld int32 InGameEnemy::CurrentArmor
	IL_3250: ldarg.0
	IL_3251: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_3256: callvirt instance int32 InGameCard::get_CurrentArmorPiercing()
	IL_325b: ldarg.0
	IL_325c: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusArmorPiercing>5__14'
	IL_3261: add
	IL_3262: sub
	IL_3263: ble IL_3383

	// 					<totalDmg>5__42[<i>5__46] = selectedCard.CurrentDamage + <bonusDamage>5__11 + num59 + <sensitivityDamage>5__43 - Mathf.Clamp(<selectedEnemies>5__3[<i>5__46].CurrentArmor - (selectedCard.CurrentArmorPiercing + <bonusArmorPiercing>5__14), 0, 1000);
	IL_3268: ldarg.0
	IL_3269: ldfld int32[] GamePlayer/'<PlayCard>d__194'::'<totalDmg>5__42'
	IL_326e: ldarg.0
	IL_326f: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3274: ldarg.0
	IL_3275: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_327a: callvirt instance int32 InGameCard::get_CurrentDamage()
	IL_327f: ldarg.0
	IL_3280: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDamage>5__11'
	IL_3285: add
	IL_3286: ldloc.s 32
	IL_3288: add
	IL_3289: ldarg.0
	IL_328a: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_328f: add
	IL_3290: ldarg.0
	IL_3291: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3296: ldarg.0
	IL_3297: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_329c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_32a1: ldfld int32 InGameEnemy::CurrentArmor
	IL_32a6: ldarg.0
	IL_32a7: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_32ac: callvirt instance int32 InGameCard::get_CurrentArmorPiercing()
	IL_32b1: ldarg.0
	IL_32b2: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusArmorPiercing>5__14'
	IL_32b7: add
	IL_32b8: sub
	IL_32b9: ldc.i4.0
	IL_32ba: ldc.i4 1000
	IL_32bf: call int32 [UnityEngine.CoreModule]UnityEngine.Mathf::Clamp(int32, int32, int32)
	IL_32c4: sub
	IL_32c5: stelem.i4
	// 					int currentHP2 = <selectedEnemies>5__3[<i>5__46].CurrentHP;
	IL_32c6: ldarg.0
	IL_32c7: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_32cc: ldarg.0
	IL_32cd: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_32d2: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_32d7: ldfld int32 InGameEnemy::CurrentHP
	IL_32dc: stloc.s 34
	// 					<selectedEnemies>5__3[<i>5__46].CurrentHP -= selectedCard.CurrentDamage + <bonusDamage>5__11 + num59 + <sensitivityDamage>5__43 - Mathf.Clamp(<selectedEnemies>5__3[<i>5__46].CurrentArmor - (selectedCard.CurrentArmorPiercing + <bonusArmorPiercing>5__14), 0, 1000);
	IL_32de: ldarg.0
	IL_32df: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_32e4: ldarg.0
	IL_32e5: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_32ea: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_32ef: dup
	IL_32f0: ldfld int32 InGameEnemy::CurrentHP
	IL_32f5: ldarg.0
	IL_32f6: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_32fb: callvirt instance int32 InGameCard::get_CurrentDamage()
	IL_3300: ldarg.0
	IL_3301: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDamage>5__11'
	IL_3306: add
	IL_3307: ldloc.s 32
	IL_3309: add
	IL_330a: ldarg.0
	IL_330b: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_3310: add
	IL_3311: ldarg.0
	IL_3312: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3317: ldarg.0
	IL_3318: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_331d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3322: ldfld int32 InGameEnemy::CurrentArmor
	IL_3327: ldarg.0
	IL_3328: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_332d: callvirt instance int32 InGameCard::get_CurrentArmorPiercing()
	IL_3332: ldarg.0
	IL_3333: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusArmorPiercing>5__14'
	IL_3338: add
	IL_3339: sub
	IL_333a: ldc.i4.0
	IL_333b: ldc.i4 1000
	IL_3340: call int32 [UnityEngine.CoreModule]UnityEngine.Mathf::Clamp(int32, int32, int32)
	IL_3345: sub
	IL_3346: sub
	IL_3347: stfld int32 InGameEnemy::CurrentHP
	// 					<>2__current = gamePlayer.StartCoroutine(gamePlayer.ApplyOnHealthChangeSpecials(<selectedEnemies>5__3[<i>5__46], currentHP2));
	IL_334c: ldarg.0
	IL_334d: ldloc.1
	IL_334e: ldloc.1
	IL_334f: ldarg.0
	IL_3350: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3355: ldarg.0
	IL_3356: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_335b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3360: ldloc.s 34
	IL_3362: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::ApplyOnHealthChangeSpecials(class InGameEnemy, int32)
	IL_3367: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_336c: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 					<>1__state = 7;
	IL_3371: ldarg.0
	IL_3372: ldc.i4.7
	IL_3373: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 					return true;
	IL_3378: ldc.i4.1
	IL_3379: ret

	// 		<>1__state = -1;
	IL_337a: ldarg.0
	IL_337b: ldc.i4.m1
	IL_337c: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		goto IL_3391;
	IL_3381: br.s IL_3391

	// 				<totalDmg>5__42[<i>5__46] = 0;
	IL_3383: ldarg.0
	IL_3384: ldfld int32[] GamePlayer/'<PlayCard>d__194'::'<totalDmg>5__42'
	IL_3389: ldarg.0
	IL_338a: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_338f: ldc.i4.0
	IL_3390: stelem.i4

	// 		if (!<selectedEnemies>5__3[<i>5__46].Model.StunImmune)
	IL_3391: ldarg.0
	IL_3392: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3397: ldarg.0
	IL_3398: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_339d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_33a2: ldfld class Enemy InGameEnemy::Model
	IL_33a7: ldfld bool Enemy::StunImmune
	IL_33ac: brtrue.s IL_33e9

	// 			<selectedEnemies>5__3[<i>5__46].Stunned += selectedCard.CurrentStun + <bonusStun>5__15 + <extraStun>5__41;
	IL_33ae: ldarg.0
	IL_33af: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_33b4: ldarg.0
	IL_33b5: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_33ba: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_33bf: dup
	IL_33c0: ldfld int32 InGameEnemy::Stunned
	IL_33c5: ldarg.0
	IL_33c6: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_33cb: callvirt instance int32 InGameCard::get_CurrentStun()
	IL_33d0: ldarg.0
	IL_33d1: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusStun>5__15'
	IL_33d6: add
	IL_33d7: ldarg.0
	IL_33d8: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_33dd: add
	IL_33de: add
	IL_33df: stfld int32 InGameEnemy::Stunned
	// 		else if ((bool)gamePlayer.TextPrefabs.EnemyStunned && selectedCard.CurrentStun + <bonusStun>5__15 + <extraStun>5__41 > 0)
	IL_33e4: br IL_3487

	IL_33e9: ldloc.1
	IL_33ea: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_33ef: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_33f4: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_33f9: brfalse IL_3487

	IL_33fe: ldarg.0
	IL_33ff: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_3404: callvirt instance int32 InGameCard::get_CurrentStun()
	IL_3409: ldarg.0
	IL_340a: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusStun>5__15'
	IL_340f: add
	IL_3410: ldarg.0
	IL_3411: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_3416: add
	IL_3417: ldc.i4.0
	IL_3418: ble.s IL_3487

	// 			gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Immune!", <selectedEnemies>5__3[<i>5__46].transform.position - new Vector3(0f, <selectedEnemies>5__3[<i>5__46].Graphics.Height / 1.5f, 0f)));
	IL_341a: ldloc.1
	IL_341b: ldloc.1
	IL_341c: ldloc.1
	IL_341d: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_3422: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_3427: ldstr "Immune!"
	IL_342c: ldarg.0
	IL_342d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3432: ldarg.0
	IL_3433: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3438: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_343d: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_3442: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_3447: ldc.r4 0.0
	IL_344c: ldarg.0
	IL_344d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3452: ldarg.0
	IL_3453: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3458: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_345d: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_3462: callvirt instance float32 EnemyGraphics::get_Height()
	IL_3467: ldc.r4 1.5
	IL_346c: div
	IL_346d: ldc.r4 0.0
	IL_3472: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_3477: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_347c: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_3481: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3486: pop

	// 		if (!<selectedEnemies>5__3[<i>5__46].Model.UnawareImmune)
	IL_3487: ldarg.0
	IL_3488: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_348d: ldarg.0
	IL_348e: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3493: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3498: ldfld class Enemy InGameEnemy::Model
	IL_349d: ldfld bool Enemy::UnawareImmune
	IL_34a2: brtrue.s IL_350f

	// 			<selectedEnemies>5__3[<i>5__46].Unaware += selectedCard.CurrentUnawareness + <bonusUnawareness>5__16;
	IL_34a4: ldarg.0
	IL_34a5: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_34aa: ldarg.0
	IL_34ab: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_34b0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_34b5: dup
	IL_34b6: ldfld int32 InGameEnemy::Unaware
	IL_34bb: ldarg.0
	IL_34bc: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_34c1: callvirt instance int32 InGameCard::get_CurrentUnawareness()
	IL_34c6: ldarg.0
	IL_34c7: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusUnawareness>5__16'
	IL_34cc: add
	IL_34cd: add
	IL_34ce: stfld int32 InGameEnemy::Unaware
	// 			<selectedEnemies>5__3[<i>5__46].Unaware = Mathf.Clamp(<selectedEnemies>5__3[<i>5__46].Unaware, 0, 10000);
	IL_34d3: ldarg.0
	IL_34d4: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_34d9: ldarg.0
	IL_34da: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_34df: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_34e4: ldarg.0
	IL_34e5: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_34ea: ldarg.0
	IL_34eb: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_34f0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_34f5: ldfld int32 InGameEnemy::Unaware
	IL_34fa: ldc.i4.0
	IL_34fb: ldc.i4 10000
	IL_3500: call int32 [UnityEngine.CoreModule]UnityEngine.Mathf::Clamp(int32, int32, int32)
	IL_3505: stfld int32 InGameEnemy::Unaware
	// 		else if ((bool)gamePlayer.TextPrefabs.EnemyStunned && selectedCard.CurrentUnawareness + <bonusUnawareness>5__16 > 0)
	IL_350a: br IL_35a6

	IL_350f: ldloc.1
	IL_3510: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_3515: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_351a: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_351f: brfalse IL_35a6

	IL_3524: ldarg.0
	IL_3525: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_352a: callvirt instance int32 InGameCard::get_CurrentUnawareness()
	IL_352f: ldarg.0
	IL_3530: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusUnawareness>5__16'
	IL_3535: add
	IL_3536: ldc.i4.0
	IL_3537: ble.s IL_35a6

	// 			gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Immune!", <selectedEnemies>5__3[<i>5__46].transform.position - new Vector3(0f, <selectedEnemies>5__3[<i>5__46].Graphics.Height / 1.5f, 0f)));
	IL_3539: ldloc.1
	IL_353a: ldloc.1
	IL_353b: ldloc.1
	IL_353c: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_3541: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_3546: ldstr "Immune!"
	IL_354b: ldarg.0
	IL_354c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3551: ldarg.0
	IL_3552: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3557: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_355c: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_3561: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_3566: ldc.r4 0.0
	IL_356b: ldarg.0
	IL_356c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3571: ldarg.0
	IL_3572: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3577: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_357c: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_3581: callvirt instance float32 EnemyGraphics::get_Height()
	IL_3586: ldc.r4 1.5
	IL_358b: div
	IL_358c: ldc.r4 0.0
	IL_3591: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_3596: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_359b: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_35a0: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_35a5: pop

	// 		if (selectedCard.CurrentDistance + <bonusDistance>5__17 >= 0)
	IL_35a6: ldarg.0
	IL_35a7: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_35ac: callvirt instance int32 InGameCard::get_CurrentDistance()
	IL_35b1: ldarg.0
	IL_35b2: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDistance>5__17'
	IL_35b7: add
	IL_35b8: ldc.i4.0
	IL_35b9: blt.s IL_35ec

	// 			<selectedEnemies>5__3[<i>5__46].RangeStunned += selectedCard.CurrentDistance + <bonusDistance>5__17;
	IL_35bb: ldarg.0
	IL_35bc: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_35c1: ldarg.0
	IL_35c2: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_35c7: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_35cc: dup
	IL_35cd: ldfld int32 InGameEnemy::RangeStunned
	IL_35d2: ldarg.0
	IL_35d3: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_35d8: callvirt instance int32 InGameCard::get_CurrentDistance()
	IL_35dd: ldarg.0
	IL_35de: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDistance>5__17'
	IL_35e3: add
	IL_35e4: add
	IL_35e5: stfld int32 InGameEnemy::RangeStunned
	// 			<selectedEnemies>5__3[<i>5__46].RangeStunned = 0;
	IL_35ea: br.s IL_3603

	IL_35ec: ldarg.0
	IL_35ed: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_35f2: ldarg.0
	IL_35f3: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_35f8: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_35fd: ldc.i4.0
	IL_35fe: stfld int32 InGameEnemy::RangeStunned

	// 		if ((!<cardIsRanged>5__8 || selectedCard.Model.RangedAttackIsMelee) && <selectedEnemies>5__3[<i>5__46].CurrentDamageOnContact != 0 && !<cardHasNoContact>5__9)
	IL_3603: ldarg.0
	IL_3604: ldfld bool GamePlayer/'<PlayCard>d__194'::'<cardIsRanged>5__8'
	IL_3609: brfalse.s IL_3620

	IL_360b: ldarg.0
	IL_360c: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_3611: ldfld class Card InGameCard::Model
	IL_3616: ldfld bool Card::RangedAttackIsMelee
	IL_361b: brfalse IL_36e9

	// (no C# code)
	IL_3620: ldarg.0
	IL_3621: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3626: ldarg.0
	IL_3627: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_362c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3631: ldfld int32 InGameEnemy::CurrentDamageOnContact
	IL_3636: brfalse IL_36e9

	// 			gamePlayer.Stats.CurrentHP -= <selectedEnemies>5__3[<i>5__46].CurrentDamageOnContact;
	IL_363b: ldarg.0
	IL_363c: ldfld bool GamePlayer/'<PlayCard>d__194'::'<cardHasNoContact>5__9'
	IL_3641: brtrue IL_36e9

	IL_3646: ldloc.1
	IL_3647: ldfld class PlayerStats GamePlayer::Stats
	IL_364c: dup
	IL_364d: ldfld int32 PlayerStats::CurrentHP
	IL_3652: ldarg.0
	IL_3653: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3658: ldarg.0
	IL_3659: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_365e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3663: ldfld int32 InGameEnemy::CurrentDamageOnContact
	IL_3668: sub
	IL_3669: stfld int32 PlayerStats::CurrentHP
	// 			gamePlayer.StartCoroutine(gamePlayer.PlayHealthChangeFeedback(<selectedEnemies>5__3[<i>5__46].CurrentDamageOnContact, positive: false, 0, noCard: false, <selectedEnemies>5__3[<i>5__46].transform.position - new Vector3(0f, <selectedEnemies>5__3[<i>5__46].Graphics.Height, 0f), gamePlayer.Stats.CurrentHP));
	IL_366e: ldloc.1
	IL_366f: ldloc.1
	IL_3670: ldarg.0
	IL_3671: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3676: ldarg.0
	IL_3677: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_367c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3681: ldfld int32 InGameEnemy::CurrentDamageOnContact
	IL_3686: ldc.i4.0
	IL_3687: ldc.i4.0
	IL_3688: ldc.i4.0
	IL_3689: ldarg.0
	IL_368a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_368f: ldarg.0
	IL_3690: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3695: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_369a: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_369f: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_36a4: ldc.r4 0.0
	IL_36a9: ldarg.0
	IL_36aa: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_36af: ldarg.0
	IL_36b0: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_36b5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_36ba: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_36bf: callvirt instance float32 EnemyGraphics::get_Height()
	IL_36c4: ldc.r4 0.0
	IL_36c9: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_36ce: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_36d3: ldloc.1
	IL_36d4: ldfld class PlayerStats GamePlayer::Stats
	IL_36d9: ldfld int32 PlayerStats::CurrentHP
	IL_36de: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayHealthChangeFeedback(int32, bool, int32, bool, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, int32)
	IL_36e3: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_36e8: pop

	// 		if (<enemyEffects>5__33.Count > 0)
	IL_36e9: ldarg.0
	IL_36ea: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<enemyEffects>5__33'
	IL_36ef: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::get_Count()
	IL_36f4: ldc.i4.0
	IL_36f5: ble IL_3b93

	// 			<displayedMessages>5__47 = 0;
	IL_36fa: ldarg.0
	IL_36fb: ldc.i4.0
	IL_36fc: stfld int32 GamePlayer/'<PlayCard>d__194'::'<displayedMessages>5__47'
	// 			<j>5__48 = 0;
	IL_3701: ldarg.0
	IL_3702: ldc.i4.0
	IL_3703: stfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'
	// 			goto IL_3b5d;
	IL_3708: br IL_3b5d

	// 			if (Random.Range(0, 100) < <enemyEffects>5__33[<j>5__48].ChanceToTrigger)
	IL_370d: ldc.i4.0
	IL_370e: ldc.i4.s 100
	IL_3710: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
	IL_3715: ldarg.0
	IL_3716: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<enemyEffects>5__33'
	IL_371b: ldarg.0
	IL_371c: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'
	IL_3721: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::get_Item(int32)
	IL_3726: ldfld int32 EnemyEffect::ChanceToTrigger
	IL_372b: bge IL_3b4b

	// 				if (<selectedEnemies>5__3[<i>5__46].Model.Immune(<enemyEffects>5__33[<j>5__48].EffectType))
	IL_3730: ldarg.0
	IL_3731: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3736: ldarg.0
	IL_3737: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_373c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3741: ldfld class Enemy InGameEnemy::Model
	IL_3746: ldarg.0
	IL_3747: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<enemyEffects>5__33'
	IL_374c: ldarg.0
	IL_374d: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'
	IL_3752: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::get_Item(int32)
	IL_3757: ldfld class CardCastingType EnemyEffect::EffectType
	IL_375c: callvirt instance bool Enemy::Immune(class CardCastingType)
	IL_3761: brfalse.s IL_37d5

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Immune!", <selectedEnemies>5__3[<i>5__46].transform.position - new Vector3(0f, <selectedEnemies>5__3[<i>5__46].Graphics.Height / 1.5f, 0f)));
	IL_3763: ldloc.1
	IL_3764: ldloc.1
	IL_3765: ldloc.1
	IL_3766: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_376b: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_3770: ldstr "Immune!"
	IL_3775: ldarg.0
	IL_3776: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_377b: ldarg.0
	IL_377c: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3781: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3786: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_378b: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_3790: ldc.r4 0.0
	IL_3795: ldarg.0
	IL_3796: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_379b: ldarg.0
	IL_379c: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_37a1: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_37a6: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_37ab: callvirt instance float32 EnemyGraphics::get_Height()
	IL_37b0: ldc.r4 1.5
	IL_37b5: div
	IL_37b6: ldc.r4 0.0
	IL_37bb: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_37c0: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_37c5: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_37ca: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_37cf: pop
	// 					if (<enemyEffects>5__33[<j>5__48].Duration > 0)
	IL_37d0: br IL_3b4b

	IL_37d5: ldarg.0
	IL_37d6: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<enemyEffects>5__33'
	IL_37db: ldarg.0
	IL_37dc: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'
	IL_37e1: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::get_Item(int32)
	IL_37e6: ldfld int32 EnemyEffect::Duration
	IL_37eb: ldc.i4.0
	IL_37ec: ble.s IL_382b

	// 						<selectedEnemies>5__3[<i>5__46].AddEffect(<enemyEffects>5__33[<j>5__48], <enemyEffects>5__33[<j>5__48].EffectName);
	IL_37ee: ldarg.0
	IL_37ef: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_37f4: ldarg.0
	IL_37f5: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_37fa: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_37ff: ldarg.0
	IL_3800: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<enemyEffects>5__33'
	IL_3805: ldarg.0
	IL_3806: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'
	IL_380b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::get_Item(int32)
	IL_3810: ldarg.0
	IL_3811: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<enemyEffects>5__33'
	IL_3816: ldarg.0
	IL_3817: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'
	IL_381c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::get_Item(int32)
	IL_3821: ldfld string EnemyEffect::EffectName
	IL_3826: callvirt instance void InGameEnemy::AddEffect(class EnemyEffect, string)

	// 					if ((bool)gamePlayer.TextPrefabs.EnemySpecial)
	IL_382b: ldloc.1
	IL_382c: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_3831: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_3836: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_383b: brfalse IL_38cd

	// 						gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, <enemyEffects>5__33[<j>5__48].InGameName, <selectedEnemies>5__3[<i>5__46].transform.position - new Vector3(0f, <selectedEnemies>5__3[<i>5__46].Graphics.Height / 1.5f + gamePlayer.effectsTextYOffset * (float)<displayedMessages>5__47, 0f)));
	IL_3840: ldloc.1
	IL_3841: ldloc.1
	IL_3842: ldloc.1
	IL_3843: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_3848: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_384d: ldarg.0
	IL_384e: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<enemyEffects>5__33'
	IL_3853: ldarg.0
	IL_3854: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'
	IL_3859: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::get_Item(int32)
	IL_385e: ldfld string EnemyEffect::InGameName
	IL_3863: ldarg.0
	IL_3864: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3869: ldarg.0
	IL_386a: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_386f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3874: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_3879: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_387e: ldc.r4 0.0
	IL_3883: ldarg.0
	IL_3884: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3889: ldarg.0
	IL_388a: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_388f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3894: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_3899: callvirt instance float32 EnemyGraphics::get_Height()
	IL_389e: ldc.r4 1.5
	IL_38a3: div
	IL_38a4: ldloc.1
	IL_38a5: ldfld float32 GamePlayer::effectsTextYOffset
	IL_38aa: ldarg.0
	IL_38ab: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<displayedMessages>5__47'
	IL_38b0: conv.r4
	IL_38b1: mul
	IL_38b2: add
	IL_38b3: ldc.r4 0.0
	IL_38b8: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_38bd: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_38c2: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_38c7: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_38cc: pop

	// 					<displayedMessages>5__47++;
	IL_38cd: ldarg.0
	IL_38ce: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<displayedMessages>5__47'
	IL_38d3: stloc.s 35
	// 					if (<enemyEffects>5__33[<j>5__48].DirectDamage != 0)
	IL_38d5: ldarg.0
	IL_38d6: ldloc.s 35
	IL_38d8: ldc.i4.1
	IL_38d9: add
	IL_38da: stfld int32 GamePlayer/'<PlayCard>d__194'::'<displayedMessages>5__47'
	IL_38df: ldarg.0
	IL_38e0: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<enemyEffects>5__33'
	IL_38e5: ldarg.0
	IL_38e6: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'
	IL_38eb: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::get_Item(int32)
	IL_38f0: ldfld int32 EnemyEffect::DirectDamage
	IL_38f5: brfalse IL_3b4b

	// 						int num70 = Random.Range(0, 100);
	IL_38fa: ldc.i4.0
	IL_38fb: ldc.i4.s 100
	IL_38fd: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
	// 						int currentHP3 = <selectedEnemies>5__3[<i>5__46].CurrentHP;
	IL_3902: ldarg.0
	IL_3903: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3908: ldarg.0
	IL_3909: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_390e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3913: ldfld int32 InGameEnemy::CurrentHP
	IL_3918: stloc.s 36
	// 						if (num70 < <enemyEffects>5__33[<j>5__48].ChanceToCrit)
	IL_391a: ldarg.0
	IL_391b: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<enemyEffects>5__33'
	IL_3920: ldarg.0
	IL_3921: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'
	IL_3926: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::get_Item(int32)
	IL_392b: ldfld int32 EnemyEffect::ChanceToCrit
	IL_3930: bge IL_3a44

	// 							<selectedEnemies>5__3[<i>5__46].CurrentHP -= <enemyEffects>5__33[<j>5__48].DirectDamage * 2 + ((<sensitivityDamage>5__43 == 0) ? <selectedEnemies>5__3[<i>5__46].CurrentDamageSensitivity : 0);
	IL_3935: ldarg.0
	IL_3936: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_393b: ldarg.0
	IL_393c: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3941: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3946: dup
	IL_3947: ldfld int32 InGameEnemy::CurrentHP
	IL_394c: ldarg.0
	IL_394d: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<enemyEffects>5__33'
	IL_3952: ldarg.0
	IL_3953: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'
	IL_3958: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::get_Item(int32)
	IL_395d: ldfld int32 EnemyEffect::DirectDamage
	IL_3962: ldc.i4.2
	IL_3963: mul
	IL_3964: ldarg.0
	IL_3965: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_396a: brfalse.s IL_396f

	IL_396c: ldc.i4.0
	IL_396d: br.s IL_3985

	IL_396f: ldarg.0
	IL_3970: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3975: ldarg.0
	IL_3976: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_397b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3980: ldfld int32 InGameEnemy::CurrentDamageSensitivity

	IL_3985: add
	IL_3986: sub
	IL_3987: stfld int32 InGameEnemy::CurrentHP
	// 							<totalDmg>5__42[<i>5__46] += <enemyEffects>5__33[<j>5__48].DirectDamage * 2 + ((<sensitivityDamage>5__43 == 0) ? <selectedEnemies>5__3[<i>5__46].CurrentDamageSensitivity : 0);
	IL_398c: ldarg.0
	IL_398d: ldfld int32[] GamePlayer/'<PlayCard>d__194'::'<totalDmg>5__42'
	IL_3992: ldarg.0
	IL_3993: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3998: ldelema [netstandard]System.Int32
	IL_399d: dup
	IL_399e: ldind.i4
	IL_399f: ldarg.0
	IL_39a0: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<enemyEffects>5__33'
	IL_39a5: ldarg.0
	IL_39a6: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'
	IL_39ab: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::get_Item(int32)
	IL_39b0: ldfld int32 EnemyEffect::DirectDamage
	IL_39b5: ldc.i4.2
	IL_39b6: mul
	IL_39b7: ldarg.0
	IL_39b8: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_39bd: brfalse.s IL_39c2

	IL_39bf: ldc.i4.0
	IL_39c0: br.s IL_39d8

	IL_39c2: ldarg.0
	IL_39c3: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_39c8: ldarg.0
	IL_39c9: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_39ce: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_39d3: ldfld int32 InGameEnemy::CurrentDamageSensitivity

	IL_39d8: add
	IL_39d9: add
	IL_39da: stind.i4
	// 							if (<selectedEnemies>5__3[<i>5__46].Stunned == 0)
	IL_39db: ldarg.0
	IL_39dc: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_39e1: ldarg.0
	IL_39e2: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_39e7: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_39ec: ldfld int32 InGameEnemy::Stunned
	IL_39f1: brtrue.s IL_3a0a

	// 								<selectedEnemies>5__3[<i>5__46].Unaware = 0;
	IL_39f3: ldarg.0
	IL_39f4: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_39f9: ldarg.0
	IL_39fa: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_39ff: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3a04: ldc.i4.0
	IL_3a05: stfld int32 InGameEnemy::Unaware

	// 							<>2__current = gamePlayer.StartCoroutine(gamePlayer.ApplyOnHealthChangeSpecials(<selectedEnemies>5__3[<i>5__46], currentHP3));
	IL_3a0a: ldarg.0
	IL_3a0b: ldloc.1
	IL_3a0c: ldloc.1
	IL_3a0d: ldarg.0
	IL_3a0e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3a13: ldarg.0
	IL_3a14: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3a19: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3a1e: ldloc.s 36
	IL_3a20: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::ApplyOnHealthChangeSpecials(class InGameEnemy, int32)
	IL_3a25: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3a2a: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 							<>1__state = 8;
	IL_3a2f: ldarg.0
	IL_3a30: ldc.i4.8
	IL_3a31: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 							return true;
	IL_3a36: ldc.i4.1
	IL_3a37: ret

	// 		<>1__state = -1;
	IL_3a38: ldarg.0
	IL_3a39: ldc.i4.m1
	IL_3a3a: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		goto IL_3b4b;
	IL_3a3f: br IL_3b4b

	// 						<selectedEnemies>5__3[<i>5__46].CurrentHP -= <enemyEffects>5__33[<j>5__48].DirectDamage + ((<sensitivityDamage>5__43 == 0) ? <selectedEnemies>5__3[<i>5__46].CurrentDamageSensitivity : 0);
	IL_3a44: ldarg.0
	IL_3a45: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3a4a: ldarg.0
	IL_3a4b: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3a50: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3a55: dup
	IL_3a56: ldfld int32 InGameEnemy::CurrentHP
	IL_3a5b: ldarg.0
	IL_3a5c: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<enemyEffects>5__33'
	IL_3a61: ldarg.0
	IL_3a62: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'
	IL_3a67: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::get_Item(int32)
	IL_3a6c: ldfld int32 EnemyEffect::DirectDamage
	IL_3a71: ldarg.0
	IL_3a72: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_3a77: brfalse.s IL_3a7c

	IL_3a79: ldc.i4.0
	IL_3a7a: br.s IL_3a92

	IL_3a7c: ldarg.0
	IL_3a7d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3a82: ldarg.0
	IL_3a83: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3a88: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3a8d: ldfld int32 InGameEnemy::CurrentDamageSensitivity

	IL_3a92: add
	IL_3a93: sub
	IL_3a94: stfld int32 InGameEnemy::CurrentHP
	// 						<totalDmg>5__42[<i>5__46] += <enemyEffects>5__33[<j>5__48].DirectDamage + ((<sensitivityDamage>5__43 == 0) ? <selectedEnemies>5__3[<i>5__46].CurrentDamageSensitivity : 0);
	IL_3a99: ldarg.0
	IL_3a9a: ldfld int32[] GamePlayer/'<PlayCard>d__194'::'<totalDmg>5__42'
	IL_3a9f: ldarg.0
	IL_3aa0: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3aa5: ldelema [netstandard]System.Int32
	IL_3aaa: dup
	IL_3aab: ldind.i4
	IL_3aac: ldarg.0
	IL_3aad: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<enemyEffects>5__33'
	IL_3ab2: ldarg.0
	IL_3ab3: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'
	IL_3ab8: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::get_Item(int32)
	IL_3abd: ldfld int32 EnemyEffect::DirectDamage
	IL_3ac2: ldarg.0
	IL_3ac3: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_3ac8: brfalse.s IL_3acd

	IL_3aca: ldc.i4.0
	IL_3acb: br.s IL_3ae3

	IL_3acd: ldarg.0
	IL_3ace: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3ad3: ldarg.0
	IL_3ad4: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3ad9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3ade: ldfld int32 InGameEnemy::CurrentDamageSensitivity

	IL_3ae3: add
	IL_3ae4: add
	IL_3ae5: stind.i4
	// 						if (<selectedEnemies>5__3[<i>5__46].Stunned == 0)
	IL_3ae6: ldarg.0
	IL_3ae7: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3aec: ldarg.0
	IL_3aed: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3af2: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3af7: ldfld int32 InGameEnemy::Stunned
	IL_3afc: brtrue.s IL_3b15

	// 							<selectedEnemies>5__3[<i>5__46].Unaware = 0;
	IL_3afe: ldarg.0
	IL_3aff: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3b04: ldarg.0
	IL_3b05: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3b0a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3b0f: ldc.i4.0
	IL_3b10: stfld int32 InGameEnemy::Unaware

	// 						<>2__current = gamePlayer.StartCoroutine(gamePlayer.ApplyOnHealthChangeSpecials(<selectedEnemies>5__3[<i>5__46], currentHP3));
	IL_3b15: ldarg.0
	IL_3b16: ldloc.1
	IL_3b17: ldloc.1
	IL_3b18: ldarg.0
	IL_3b19: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3b1e: ldarg.0
	IL_3b1f: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3b24: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3b29: ldloc.s 36
	IL_3b2b: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::ApplyOnHealthChangeSpecials(class InGameEnemy, int32)
	IL_3b30: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3b35: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 						<>1__state = 9;
	IL_3b3a: ldarg.0
	IL_3b3b: ldc.i4.s 9
	IL_3b3d: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 						return true;
	IL_3b42: ldc.i4.1
	IL_3b43: ret

	// 		<>1__state = -1;
	IL_3b44: ldarg.0
	IL_3b45: ldc.i4.m1
	IL_3b46: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'

	// 		<j>5__48++;
	IL_3b4b: ldarg.0
	IL_3b4c: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'
	IL_3b51: stloc.s 35
	// 		if (<j>5__48 < <enemyEffects>5__33.Count)
	IL_3b53: ldarg.0
	IL_3b54: ldloc.s 35
	IL_3b56: ldc.i4.1
	IL_3b57: add
	IL_3b58: stfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'

	IL_3b5d: ldarg.0
	IL_3b5e: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'
	IL_3b63: ldarg.0
	IL_3b64: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<enemyEffects>5__33'
	IL_3b69: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::get_Count()
	IL_3b6e: blt IL_370d

	// 		goto IL_3b93;
	IL_3b73: br.s IL_3b93

	// 			<selectedEnemies>5__3[<i>5__46].CurrentDodges--;
	IL_3b75: ldarg.0
	IL_3b76: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3b7b: ldarg.0
	IL_3b7c: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3b81: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3b86: dup
	IL_3b87: ldfld int32 InGameEnemy::CurrentDodges
	IL_3b8c: ldc.i4.1
	IL_3b8d: sub
	IL_3b8e: stfld int32 InGameEnemy::CurrentDodges

	// 		if (<selectedEnemies>5__3[<i>5__46].CurrentHP < 0)
	IL_3b93: ldarg.0
	IL_3b94: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3b99: ldarg.0
	IL_3b9a: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3b9f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3ba4: ldfld int32 InGameEnemy::CurrentHP
	IL_3ba9: ldc.i4.0
	IL_3baa: bge.s IL_3c01

	// 			<selectedEnemies>5__3[<i>5__46].CurrentHP = 0;
	IL_3bac: ldarg.0
	IL_3bad: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3bb2: ldarg.0
	IL_3bb3: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3bb8: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3bbd: ldc.i4.0
	IL_3bbe: stfld int32 InGameEnemy::CurrentHP
	// 			if (<selectedEnemies>5__3[<i>5__46].Model == gamePlayer.NymphEnemy && <healthBeforeAttack>5__44 > 0)
	IL_3bc3: ldarg.0
	IL_3bc4: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3bc9: ldarg.0
	IL_3bca: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3bcf: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3bd4: ldfld class Enemy InGameEnemy::Model
	IL_3bd9: ldloc.1
	IL_3bda: ldfld class Enemy GamePlayer::NymphEnemy
	IL_3bdf: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_3be4: brfalse.s IL_3c01

	IL_3be6: ldarg.0
	IL_3be7: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<healthBeforeAttack>5__44'
	IL_3bec: ldc.i4.0
	IL_3bed: ble.s IL_3c01

	// 				GameVarManager.ChangeVarValue(gamePlayer.NymphDeathCount.VarID, 1, updateEffects: false);
	IL_3bef: ldloc.1
	IL_3bf0: ldfld class GameVar GamePlayer::NymphDeathCount
	IL_3bf5: ldfld string GameVar::VarID
	IL_3bfa: ldc.i4.1
	IL_3bfb: ldc.i4.0
	IL_3bfc: call void GameVarManager::ChangeVarValue(string, int32, bool)

	// 		<i>5__46++;
	IL_3c01: ldarg.0
	IL_3c02: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3c07: stloc.s 35
	// 		if (<i>5__46 < <selectedEnemies>5__3.Count)
	IL_3c09: ldarg.0
	IL_3c0a: ldloc.s 35
	IL_3c0c: ldc.i4.1
	IL_3c0d: add
	IL_3c0e: stfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'

	IL_3c13: ldarg.0
	IL_3c14: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3c19: ldarg.0
	IL_3c1a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3c1f: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_3c24: blt IL_2fff

	// 		if ((bool)<currentAnimation>5__6)
	IL_3c29: ldarg.0
	IL_3c2a: ldfld class AnimatedEffect GamePlayer/'<PlayCard>d__194'::'<currentAnimation>5__6'
	IL_3c2f: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_3c34: brfalse IL_3ce6

	// 			bool flag8 = false;
	IL_3c39: ldc.i4.0
	IL_3c3a: stloc.s 37
	// 			for (int num60 = 0; num60 < <selectedEnemies>5__3.Count; num60++)
	IL_3c3c: ldc.i4.0
	IL_3c3d: stloc.s 38
	// 				if (!<dodged>5__40[num60])
	IL_3c3f: br.s IL_3c7f
	// loop start (head: IL_3c7f)
		IL_3c41: ldarg.0
		IL_3c42: ldfld bool[] GamePlayer/'<PlayCard>d__194'::'<dodged>5__40'
		IL_3c47: ldloc.s 38
		IL_3c49: ldelem.u1
		IL_3c4a: brtrue.s IL_3c79

		// 					gamePlayer.StartCoroutine(gamePlayer.PlayAnim(<currentAnimation>5__6, <selectedEnemies>5__3[num60].Graphics.AnimEffectPos));
		IL_3c4c: ldloc.1
		IL_3c4d: ldloc.1
		IL_3c4e: ldarg.0
		IL_3c4f: ldfld class AnimatedEffect GamePlayer/'<PlayCard>d__194'::'<currentAnimation>5__6'
		IL_3c54: ldarg.0
		IL_3c55: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
		IL_3c5a: ldloc.s 38
		IL_3c5c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_3c61: ldfld class EnemyGraphics InGameEnemy::Graphics
		IL_3c66: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 EnemyGraphics::get_AnimEffectPos()
		IL_3c6b: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayAnim(class AnimatedEffect, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
		IL_3c70: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
		IL_3c75: pop
		// 					flag8 = true;
		IL_3c76: ldc.i4.1
		IL_3c77: stloc.s 37

		// 			for (int num60 = 0; num60 < <selectedEnemies>5__3.Count; num60++)
		IL_3c79: ldloc.s 38
		IL_3c7b: ldc.i4.1
		IL_3c7c: add
		IL_3c7d: stloc.s 38

		// 			for (int num60 = 0; num60 < <selectedEnemies>5__3.Count; num60++)
		IL_3c7f: ldloc.s 38
		IL_3c81: ldarg.0
		IL_3c82: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
		IL_3c87: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
		IL_3c8c: blt.s IL_3c41
	// end loop

	// 			if (flag8)
	IL_3c8e: ldloc.s 37
	IL_3c90: brfalse.s IL_3cb6

	// 				<>2__current = new WaitForSeconds(gamePlayer.CardTravellingTime);
	IL_3c92: ldarg.0
	IL_3c93: ldloc.1
	IL_3c94: ldfld float32 GamePlayer::CardTravellingTime
	IL_3c99: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_3c9e: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 				<>1__state = 10;
	IL_3ca3: ldarg.0
	IL_3ca4: ldc.i4.s 10
	IL_3ca6: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 				return true;
	IL_3cab: ldc.i4.1
	IL_3cac: ret

	// 		<>1__state = -1;
	IL_3cad: ldarg.0
	IL_3cae: ldc.i4.m1
	IL_3caf: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		goto IL_3ce6;
	IL_3cb4: br.s IL_3ce6

	// 			if (gamePlayer.draggedOnEnemy)
	IL_3cb6: ldloc.1
	IL_3cb7: ldfld bool GamePlayer::draggedOnEnemy
	IL_3cbc: brfalse.s IL_3ce6

	// 				<>2__current = new WaitForSeconds(gamePlayer.CardTravellingTime / 2f);
	IL_3cbe: ldarg.0
	IL_3cbf: ldloc.1
	IL_3cc0: ldfld float32 GamePlayer::CardTravellingTime
	IL_3cc5: ldc.r4 2
	IL_3cca: div
	IL_3ccb: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_3cd0: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 				<>1__state = 11;
	IL_3cd5: ldarg.0
	IL_3cd6: ldc.i4.s 11
	IL_3cd8: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 				return true;
	IL_3cdd: ldc.i4.1
	IL_3cde: ret

	// 		<>1__state = -1;
	IL_3cdf: ldarg.0
	IL_3ce0: ldc.i4.m1
	IL_3ce1: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'

	// 		<i>5__46 = 0;
	IL_3ce6: ldarg.0
	IL_3ce7: ldc.i4.0
	IL_3ce8: stfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	// 		goto IL_3ff1;
	IL_3ced: br IL_3ff1

	// 			if (<i>5__46 == <selectedEnemies>5__3.Count - 1)
	IL_3cf2: ldarg.0
	IL_3cf3: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3cf8: ldarg.0
	IL_3cf9: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3cfe: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_3d03: ldc.i4.1
	IL_3d04: sub
	IL_3d05: bne.un IL_3e8d

	// 				if (!<dodged>5__40[<i>5__46])
	IL_3d0a: ldarg.0
	IL_3d0b: ldfld bool[] GamePlayer/'<PlayCard>d__194'::'<dodged>5__40'
	IL_3d10: ldarg.0
	IL_3d11: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3d16: ldelem.u1
	IL_3d17: brtrue.s IL_3d92

	// 					gamePlayer.StartCoroutine(CardAnimations.Shake(<selectedEnemies>5__3[<i>5__46].gameObject, 0.3f, 0.02f, 0.3f));
	IL_3d19: ldloc.1
	IL_3d1a: ldarg.0
	IL_3d1b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3d20: ldarg.0
	IL_3d21: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3d26: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3d2b: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_3d30: ldc.r4 0.3
	IL_3d35: ldc.r4 0.02
	IL_3d3a: ldc.r4 0.3
	IL_3d3f: call class [netstandard]System.Collections.IEnumerator CardAnimations::Shake(class [UnityEngine.CoreModule]UnityEngine.GameObject, float32, float32, float32)
	IL_3d44: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3d49: pop
	// 					<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayEnemyHealthChangeFeedback(<totalDmg>5__42[<i>5__46], positive: false, <selectedEnemies>5__3[<i>5__46], null));
	IL_3d4a: ldarg.0
	IL_3d4b: ldloc.1
	IL_3d4c: ldloc.1
	IL_3d4d: ldarg.0
	IL_3d4e: ldfld int32[] GamePlayer/'<PlayCard>d__194'::'<totalDmg>5__42'
	IL_3d53: ldarg.0
	IL_3d54: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3d59: ldelem.i4
	IL_3d5a: ldc.i4.0
	IL_3d5b: ldarg.0
	IL_3d5c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3d61: ldarg.0
	IL_3d62: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3d67: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3d6c: ldnull
	IL_3d6d: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayEnemyHealthChangeFeedback(int32, bool, class InGameEnemy, class [UnityEngine.ParticleSystemModule]UnityEngine.ParticleSystem)
	IL_3d72: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3d77: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 					<>1__state = 12;
	IL_3d7c: ldarg.0
	IL_3d7d: ldc.i4.s 12
	IL_3d7f: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 					return true;
	IL_3d84: ldc.i4.1
	IL_3d85: ret

	// 		<>1__state = -1;
	IL_3d86: ldarg.0
	IL_3d87: ldc.i4.m1
	IL_3d88: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		goto IL_3fdf;
	IL_3d8d: br IL_3fdf

	// 				if ((bool)gamePlayer.SoundObjects.EnemyDodge)
	IL_3d92: ldloc.1
	IL_3d93: ldfld class GameSounds GamePlayer::SoundObjects
	IL_3d98: ldfld class RandomSoundPlay GameSounds::EnemyDodge
	IL_3d9d: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_3da2: brfalse.s IL_3db4

	// 					gamePlayer.SoundObjects.EnemyDodge.PlaySound();
	IL_3da4: ldloc.1
	IL_3da5: ldfld class GameSounds GamePlayer::SoundObjects
	IL_3daa: ldfld class RandomSoundPlay GameSounds::EnemyDodge
	IL_3daf: callvirt instance void RandomSoundPlay::PlaySound()

	// 				gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.PlayerDodge, "Dodged!", <selectedEnemies>5__3[<i>5__46].transform.position - Vector3.up * <selectedEnemies>5__3[<i>5__46].Graphics.UnscaledHeight));
	IL_3db4: ldloc.1
	IL_3db5: ldloc.1
	IL_3db6: ldloc.1
	IL_3db7: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_3dbc: ldfld class AnimatedText TextObjects::PlayerDodge
	IL_3dc1: ldstr "Dodged!"
	IL_3dc6: ldarg.0
	IL_3dc7: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3dcc: ldarg.0
	IL_3dcd: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3dd2: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3dd7: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_3ddc: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_3de1: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_up()
	IL_3de6: ldarg.0
	IL_3de7: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3dec: ldarg.0
	IL_3ded: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3df2: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3df7: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_3dfc: callvirt instance float32 EnemyGraphics::get_UnscaledHeight()
	IL_3e01: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Multiply(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_3e06: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_3e0b: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_3e10: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3e15: pop
	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.BackAndForth(<selectedEnemies>5__3[<i>5__46].gameObject, <selectedEnemies>5__3[<i>5__46].transform.position + new Vector3(0f, 1f, 0f), gamePlayer.CardTravellingTime));
	IL_3e16: ldarg.0
	IL_3e17: ldloc.1
	IL_3e18: ldarg.0
	IL_3e19: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3e1e: ldarg.0
	IL_3e1f: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3e24: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3e29: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_3e2e: ldarg.0
	IL_3e2f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3e34: ldarg.0
	IL_3e35: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3e3a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3e3f: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_3e44: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_3e49: ldc.r4 0.0
	IL_3e4e: ldc.r4 1
	IL_3e53: ldc.r4 0.0
	IL_3e58: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_3e5d: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_3e62: ldloc.1
	IL_3e63: ldfld float32 GamePlayer::CardTravellingTime
	IL_3e68: call class [netstandard]System.Collections.IEnumerator CardAnimations::BackAndForth(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_3e6d: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3e72: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 				<>1__state = 13;
	IL_3e77: ldarg.0
	IL_3e78: ldc.i4.s 13
	IL_3e7a: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 				return true;
	IL_3e7f: ldc.i4.1
	IL_3e80: ret

	// 		<>1__state = -1;
	IL_3e81: ldarg.0
	IL_3e82: ldc.i4.m1
	IL_3e83: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		goto IL_3fdf;
	IL_3e88: br IL_3fdf

	// 			if (!<dodged>5__40[<i>5__46])
	IL_3e8d: ldarg.0
	IL_3e8e: ldfld bool[] GamePlayer/'<PlayCard>d__194'::'<dodged>5__40'
	IL_3e93: ldarg.0
	IL_3e94: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3e99: ldelem.u1
	IL_3e9a: brtrue.s IL_3eff

	// 				gamePlayer.StartCoroutine(CardAnimations.Shake(<selectedEnemies>5__3[<i>5__46].gameObject, 0.3f, 0.02f, 0.3f));
	IL_3e9c: ldloc.1
	IL_3e9d: ldarg.0
	IL_3e9e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3ea3: ldarg.0
	IL_3ea4: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3ea9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3eae: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_3eb3: ldc.r4 0.3
	IL_3eb8: ldc.r4 0.02
	IL_3ebd: ldc.r4 0.3
	IL_3ec2: call class [netstandard]System.Collections.IEnumerator CardAnimations::Shake(class [UnityEngine.CoreModule]UnityEngine.GameObject, float32, float32, float32)
	IL_3ec7: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3ecc: pop
	// 				gamePlayer.StartCoroutine(gamePlayer.PlayEnemyHealthChangeFeedback(<totalDmg>5__42[<i>5__46], positive: false, <selectedEnemies>5__3[<i>5__46], null));
	IL_3ecd: ldloc.1
	IL_3ece: ldloc.1
	IL_3ecf: ldarg.0
	IL_3ed0: ldfld int32[] GamePlayer/'<PlayCard>d__194'::'<totalDmg>5__42'
	IL_3ed5: ldarg.0
	IL_3ed6: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3edb: ldelem.i4
	IL_3edc: ldc.i4.0
	IL_3edd: ldarg.0
	IL_3ede: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3ee3: ldarg.0
	IL_3ee4: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3ee9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3eee: ldnull
	IL_3eef: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayEnemyHealthChangeFeedback(int32, bool, class InGameEnemy, class [UnityEngine.ParticleSystemModule]UnityEngine.ParticleSystem)
	IL_3ef4: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3ef9: pop
	// 				if ((bool)gamePlayer.SoundObjects.EnemyDodge)
	IL_3efa: br IL_3fdf

	IL_3eff: ldloc.1
	IL_3f00: ldfld class GameSounds GamePlayer::SoundObjects
	IL_3f05: ldfld class RandomSoundPlay GameSounds::EnemyDodge
	IL_3f0a: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_3f0f: brfalse.s IL_3f21

	// 					gamePlayer.SoundObjects.EnemyDodge.PlaySound();
	IL_3f11: ldloc.1
	IL_3f12: ldfld class GameSounds GamePlayer::SoundObjects
	IL_3f17: ldfld class RandomSoundPlay GameSounds::EnemyDodge
	IL_3f1c: callvirt instance void RandomSoundPlay::PlaySound()

	// 				gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.PlayerDodge, "Dodged!", <selectedEnemies>5__3[<i>5__46].transform.position - Vector3.up * <selectedEnemies>5__3[<i>5__46].Graphics.UnscaledHeight));
	IL_3f21: ldloc.1
	IL_3f22: ldloc.1
	IL_3f23: ldloc.1
	IL_3f24: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_3f29: ldfld class AnimatedText TextObjects::PlayerDodge
	IL_3f2e: ldstr "Dodged!"
	IL_3f33: ldarg.0
	IL_3f34: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3f39: ldarg.0
	IL_3f3a: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3f3f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3f44: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_3f49: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_3f4e: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_up()
	IL_3f53: ldarg.0
	IL_3f54: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3f59: ldarg.0
	IL_3f5a: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3f5f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3f64: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_3f69: callvirt instance float32 EnemyGraphics::get_UnscaledHeight()
	IL_3f6e: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Multiply(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_3f73: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_3f78: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_3f7d: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3f82: pop
	// 				gamePlayer.StartCoroutine(CardAnimations.BackAndForth(<selectedEnemies>5__3[<i>5__46].gameObject, <selectedEnemies>5__3[<i>5__46].transform.position + new Vector3(0f, 1f, 0f), gamePlayer.CardTravellingTime));
	IL_3f83: ldloc.1
	IL_3f84: ldarg.0
	IL_3f85: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3f8a: ldarg.0
	IL_3f8b: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3f90: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3f95: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_3f9a: ldarg.0
	IL_3f9b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3fa0: ldarg.0
	IL_3fa1: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3fa6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_3fab: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_3fb0: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_3fb5: ldc.r4 0.0
	IL_3fba: ldc.r4 1
	IL_3fbf: ldc.r4 0.0
	IL_3fc4: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_3fc9: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_3fce: ldloc.1
	IL_3fcf: ldfld float32 GamePlayer::CardTravellingTime
	IL_3fd4: call class [netstandard]System.Collections.IEnumerator CardAnimations::BackAndForth(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_3fd9: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3fde: pop

	// 		<i>5__46++;
	IL_3fdf: ldarg.0
	IL_3fe0: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3fe5: stloc.s 35
	// 		if (<i>5__46 < <selectedEnemies>5__3.Count)
	IL_3fe7: ldarg.0
	IL_3fe8: ldloc.s 35
	IL_3fea: ldc.i4.1
	IL_3feb: add
	IL_3fec: stfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'

	IL_3ff1: ldarg.0
	IL_3ff2: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_3ff7: ldarg.0
	IL_3ff8: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_3ffd: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_4002: blt IL_3cf2

	// 		<i>5__46 = 0;
	IL_4007: ldarg.0
	IL_4008: ldc.i4.0
	IL_4009: stfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	// 		goto IL_4057;
	IL_400e: br.s IL_4057

	// 			<>2__current = gamePlayer.StartCoroutine(gamePlayer.ActivateOnHealthChangeSpecials(<selectedEnemies>5__3[<i>5__46]));
	IL_4010: ldarg.0
	IL_4011: ldloc.1
	IL_4012: ldloc.1
	IL_4013: ldarg.0
	IL_4014: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_4019: ldarg.0
	IL_401a: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_401f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_4024: ldc.i4.0
	IL_4025: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::ActivateOnHealthChangeSpecials(class InGameEnemy, bool)
	IL_402a: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_402f: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 			<>1__state = 14;
	IL_4034: ldarg.0
	IL_4035: ldc.i4.s 14
	IL_4037: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 			return true;
	IL_403c: ldc.i4.1
	IL_403d: ret

	// 		<>1__state = -1;
	IL_403e: ldarg.0
	IL_403f: ldc.i4.m1
	IL_4040: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		<i>5__46++;
	IL_4045: ldarg.0
	IL_4046: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_404b: stloc.s 35
	// 		if (<i>5__46 < <selectedEnemies>5__3.Count)
	IL_404d: ldarg.0
	IL_404e: ldloc.s 35
	IL_4050: ldc.i4.1
	IL_4051: add
	IL_4052: stfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'

	IL_4057: ldarg.0
	IL_4058: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_405d: ldarg.0
	IL_405e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_4063: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_4068: blt.s IL_4010

	// 		flag4 = false;
	IL_406a: ldc.i4.0
	IL_406b: stloc.s 33
	// 		<doOnKillEffects>5__45 = false;
	IL_406d: ldarg.0
	IL_406e: ldc.i4.0
	IL_406f: stfld bool GamePlayer/'<PlayCard>d__194'::'<doOnKillEffects>5__45'
	// 		<i>5__46 = 0;
	IL_4074: ldarg.0
	IL_4075: ldc.i4.0
	IL_4076: stfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	// 		goto IL_4e42;
	IL_407b: br IL_4e42

	// 			if (<selectedEnemies>5__3[<i>5__46].CurrentHP == 0)
	IL_4080: ldarg.0
	IL_4081: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_4086: ldarg.0
	IL_4087: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_408c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_4091: ldfld int32 InGameEnemy::CurrentHP
	IL_4096: brtrue IL_4e30

	// 				<doOnKillEffects>5__45 = false;
	IL_409b: ldarg.0
	IL_409c: ldc.i4.0
	IL_409d: stfld bool GamePlayer/'<PlayCard>d__194'::'<doOnKillEffects>5__45'
	// 				if ((bool)gamePlayer.currentProj)
	IL_40a2: ldloc.1
	IL_40a3: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_40a8: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_40ad: brfalse.s IL_40c4

	// 					gamePlayer.currentProj.GetComponent<Animator>().SetTrigger("Pass");
	IL_40af: ldloc.1
	IL_40b0: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_40b5: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.GameObject::GetComponent<class [UnityEngine.AnimationModule]UnityEngine.Animator>()
	IL_40ba: ldstr "Pass"
	IL_40bf: callvirt instance void [UnityEngine.AnimationModule]UnityEngine.Animator::SetTrigger(string)

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.ApplyOnDeathSpecials(<selectedEnemies>5__3[<i>5__46]));
	IL_40c4: ldarg.0
	IL_40c5: ldloc.1
	IL_40c6: ldloc.1
	IL_40c7: ldarg.0
	IL_40c8: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_40cd: ldarg.0
	IL_40ce: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_40d3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_40d8: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::ApplyOnDeathSpecials(class InGameEnemy)
	IL_40dd: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_40e2: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 				<>1__state = 15;
	IL_40e7: ldarg.0
	IL_40e8: ldc.i4.s 15
	IL_40ea: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 				return true;
	IL_40ef: ldc.i4.1
	IL_40f0: ret

	// 		<>1__state = -1;
	IL_40f1: ldarg.0
	IL_40f2: ldc.i4.m1
	IL_40f3: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		if ((bool)<selectedEnemies>5__3[<i>5__46])
	IL_40f8: ldarg.0
	IL_40f9: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_40fe: ldarg.0
	IL_40ff: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_4104: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_4109: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_410e: brfalse IL_4543

	// 			if (<selectedEnemies>5__3[<i>5__46].Model.OnDeathAddedStats != null && <selectedEnemies>5__3[<i>5__46].Model.OnDeathAddedStats.Length != 0)
	IL_4113: ldarg.0
	IL_4114: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_4119: ldarg.0
	IL_411a: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_411f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_4124: ldfld class Enemy InGameEnemy::Model
	IL_4129: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
	IL_412e: brfalse IL_42ad

	IL_4133: ldarg.0
	IL_4134: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_4139: ldarg.0
	IL_413a: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_413f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_4144: ldfld class Enemy InGameEnemy::Model
	IL_4149: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
	IL_414e: ldlen
	IL_414f: brfalse IL_42ad

	// 				<doOnKillEffects>5__45 = true;
	IL_4154: ldarg.0
	IL_4155: ldc.i4.1
	IL_4156: stfld bool GamePlayer/'<PlayCard>d__194'::'<doOnKillEffects>5__45'
	// 				for (int num26 = 0; num26 < <selectedEnemies>5__3[<i>5__46].Model.OnDeathAddedStats.Length; num26++)
	IL_415b: ldc.i4.0
	IL_415c: stloc.s 39
	// 					for (int num27 = 0; num27 < gamePlayer.Stats.Specials.Count; num27++)
	IL_415e: br IL_4289
	// loop start (head: IL_4289)
		IL_4163: ldc.i4.0
		IL_4164: stloc.s 40
		// 						if (gamePlayer.Stats.Specials[num27].Model == <selectedEnemies>5__3[<i>5__46].Model.OnDeathAddedStats[num26].Stat)
		IL_4166: br IL_426c
		// loop start (head: IL_426c)
			IL_416b: ldloc.1
			IL_416c: ldfld class PlayerStats GamePlayer::Stats
			IL_4171: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_4176: ldloc.s 40
			IL_4178: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_417d: ldfld class SpecialStat InGameSpecialStat::Model
			IL_4182: ldarg.0
			IL_4183: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
			IL_4188: ldarg.0
			IL_4189: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
			IL_418e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
			IL_4193: ldfld class Enemy InGameEnemy::Model
			IL_4198: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
			IL_419d: ldloc.s 39
			IL_419f: ldelem.ref
			IL_41a0: ldfld class SpecialStat SpecialStatEffect::Stat
			IL_41a5: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_41aa: brfalse IL_4266

			// 							gamePlayer.Stats.Specials[num27].ChangeValue(<selectedEnemies>5__3[<i>5__46].Model.OnDeathAddedStats[num26].Effect);
			IL_41af: ldloc.1
			IL_41b0: ldfld class PlayerStats GamePlayer::Stats
			IL_41b5: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_41ba: ldloc.s 40
			IL_41bc: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_41c1: ldarg.0
			IL_41c2: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
			IL_41c7: ldarg.0
			IL_41c8: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
			IL_41cd: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
			IL_41d2: ldfld class Enemy InGameEnemy::Model
			IL_41d7: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
			IL_41dc: ldloc.s 39
			IL_41de: ldelem.ref
			IL_41df: ldfld int32 SpecialStatEffect::Effect
			IL_41e4: callvirt instance void InGameSpecialStat::ChangeValue(int32)
			// 							gamePlayer.StartCoroutine(gamePlayer.PlaySpecialStatChangeFeedback(<selectedEnemies>5__3[<i>5__46].Model.OnDeathAddedStats[num26].Effect, positive: true, gamePlayer.Stats.Specials[num27], <selectedEnemies>5__3[<i>5__46].transform.position - Vector3.up * gamePlayer.spaceBetweenXPandStats * (num26 + 1)));
			IL_41e9: ldloc.1
			IL_41ea: ldloc.1
			IL_41eb: ldarg.0
			IL_41ec: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
			IL_41f1: ldarg.0
			IL_41f2: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
			IL_41f7: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
			IL_41fc: ldfld class Enemy InGameEnemy::Model
			IL_4201: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
			IL_4206: ldloc.s 39
			IL_4208: ldelem.ref
			IL_4209: ldfld int32 SpecialStatEffect::Effect
			IL_420e: ldc.i4.1
			IL_420f: ldloc.1
			IL_4210: ldfld class PlayerStats GamePlayer::Stats
			IL_4215: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_421a: ldloc.s 40
			IL_421c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_4221: ldarg.0
			IL_4222: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
			IL_4227: ldarg.0
			IL_4228: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
			IL_422d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
			IL_4232: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
			IL_4237: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
			IL_423c: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_up()
			IL_4241: ldloc.1
			IL_4242: ldfld float32 GamePlayer::spaceBetweenXPandStats
			IL_4247: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Multiply(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
			IL_424c: ldloc.s 39
			IL_424e: ldc.i4.1
			IL_424f: add
			IL_4250: conv.r4
			IL_4251: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Multiply(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
			IL_4256: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
			IL_425b: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlaySpecialStatChangeFeedback(int32, bool, class InGameSpecialStat, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
			IL_4260: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
			IL_4265: pop

			// 					for (int num27 = 0; num27 < gamePlayer.Stats.Specials.Count; num27++)
			IL_4266: ldloc.s 40
			IL_4268: ldc.i4.1
			IL_4269: add
			IL_426a: stloc.s 40

			// 					for (int num27 = 0; num27 < gamePlayer.Stats.Specials.Count; num27++)
			IL_426c: ldloc.s 40
			IL_426e: ldloc.1
			IL_426f: ldfld class PlayerStats GamePlayer::Stats
			IL_4274: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_4279: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
			IL_427e: blt IL_416b
		// end loop

		// 				for (int num26 = 0; num26 < <selectedEnemies>5__3[<i>5__46].Model.OnDeathAddedStats.Length; num26++)
		IL_4283: ldloc.s 39
		IL_4285: ldc.i4.1
		IL_4286: add
		IL_4287: stloc.s 39

		// 				for (int num26 = 0; num26 < <selectedEnemies>5__3[<i>5__46].Model.OnDeathAddedStats.Length; num26++)
		IL_4289: ldloc.s 39
		IL_428b: ldarg.0
		IL_428c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
		IL_4291: ldarg.0
		IL_4292: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
		IL_4297: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_429c: ldfld class Enemy InGameEnemy::Model
		IL_42a1: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
		IL_42a6: ldlen
		IL_42a7: conv.i4
		IL_42a8: blt IL_4163
	// end loop

	// 			<selectedEnemies>5__3[<i>5__46].OnDeathHiddenVarEffects();
	IL_42ad: ldarg.0
	IL_42ae: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_42b3: ldarg.0
	IL_42b4: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_42b9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_42be: callvirt instance void InGameEnemy::OnDeathHiddenVarEffects()
	// 			<selectedEnemies>5__3[<i>5__46].OnDeathAchievementUnlocks();
	IL_42c3: ldarg.0
	IL_42c4: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_42c9: ldarg.0
	IL_42ca: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_42cf: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_42d4: callvirt instance void InGameEnemy::OnDeathAchievementUnlocks()
	// 			if (!<selectedEnemies>5__3[<i>5__46].HasGivenXP && gamePlayer.EnemiesGiveXP)
	IL_42d9: ldarg.0
	IL_42da: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_42df: ldarg.0
	IL_42e0: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_42e5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_42ea: ldfld bool InGameEnemy::HasGivenXP
	IL_42ef: brtrue IL_4425

	IL_42f4: ldloc.1
	IL_42f5: ldfld bool GamePlayer::EnemiesGiveXP
	IL_42fa: brfalse IL_4425

	// 				<selectedEnemies>5__3[<i>5__46].HasGivenXP = true;
	IL_42ff: ldarg.0
	IL_4300: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_4305: ldarg.0
	IL_4306: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_430b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_4310: ldc.i4.1
	IL_4311: stfld bool InGameEnemy::HasGivenXP
	// 				if (gamePlayer.CurrentRoom.CurrentEnemies.Count == 1 || gamePlayer.WillLevelUp(<selectedEnemies>5__3[<i>5__46].Model.ExperienceGained))
	IL_4316: ldloc.1
	IL_4317: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_431c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_4321: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_4326: ldc.i4.1
	IL_4327: beq.s IL_434f

	IL_4329: ldloc.1
	IL_432a: ldarg.0
	IL_432b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_4330: ldarg.0
	IL_4331: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_4336: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_433b: ldfld class Enemy InGameEnemy::Model
	IL_4340: ldfld int32 Enemy::ExperienceGained
	IL_4345: call instance bool GamePlayer::WillLevelUp(int32)
	IL_434a: brfalse IL_43e2

	// 					<selectedEnemies>5__3[<i>5__46].Graphics.StartCoroutine(<selectedEnemies>5__3[<i>5__46].Graphics.Die(gore: true));
	IL_434f: ldarg.0
	IL_4350: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_4355: ldarg.0
	IL_4356: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_435b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_4360: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_4365: ldarg.0
	IL_4366: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_436b: ldarg.0
	IL_436c: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_4371: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_4376: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_437b: ldc.i4.1
	IL_437c: callvirt instance class [netstandard]System.Collections.IEnumerator EnemyGraphics::Die(bool)
	IL_4381: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_4386: pop
	// 					<>2__current = gamePlayer.StartCoroutine(gamePlayer.GetXP(<selectedEnemies>5__3[<i>5__46].Model.ExperienceGained, <selectedEnemies>5__3[<i>5__46].transform.position));
	IL_4387: ldarg.0
	IL_4388: ldloc.1
	IL_4389: ldloc.1
	IL_438a: ldarg.0
	IL_438b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_4390: ldarg.0
	IL_4391: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_4396: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_439b: ldfld class Enemy InGameEnemy::Model
	IL_43a0: ldfld int32 Enemy::ExperienceGained
	IL_43a5: ldarg.0
	IL_43a6: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_43ab: ldarg.0
	IL_43ac: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_43b1: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_43b6: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_43bb: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_43c0: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::GetXP(int32, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_43c5: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_43ca: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 					<>1__state = 16;
	IL_43cf: ldarg.0
	IL_43d0: ldc.i4.s 16
	IL_43d2: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 					return true;
	IL_43d7: ldc.i4.1
	IL_43d8: ret

	// 		<>1__state = -1;
	IL_43d9: ldarg.0
	IL_43da: ldc.i4.m1
	IL_43db: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		goto IL_4425;
	IL_43e0: br.s IL_4425

	// 				gamePlayer.StartCoroutine(gamePlayer.GetXP(<selectedEnemies>5__3[<i>5__46].Model.ExperienceGained, <selectedEnemies>5__3[<i>5__46].transform.position));
	IL_43e2: ldloc.1
	IL_43e3: ldloc.1
	IL_43e4: ldarg.0
	IL_43e5: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_43ea: ldarg.0
	IL_43eb: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_43f0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_43f5: ldfld class Enemy InGameEnemy::Model
	IL_43fa: ldfld int32 Enemy::ExperienceGained
	IL_43ff: ldarg.0
	IL_4400: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_4405: ldarg.0
	IL_4406: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_440b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_4410: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_4415: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_441a: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::GetXP(int32, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_441f: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_4424: pop

	// 		if (!<selectedEnemies>5__3[<i>5__46].HasGivenGold)
	IL_4425: ldarg.0
	IL_4426: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_442b: ldarg.0
	IL_442c: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_4431: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_4436: ldfld bool InGameEnemy::HasGivenGold
	IL_443b: brtrue IL_4543

	// 			<selectedEnemies>5__3[<i>5__46].HasGivenGold = true;
	IL_4440: ldarg.0
	IL_4441: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_4446: ldarg.0
	IL_4447: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_444c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_4451: ldc.i4.1
	IL_4452: stfld bool InGameEnemy::HasGivenGold
	// 			if (gamePlayer.CurrentRoom.CurrentEnemies.Count == 1)
	IL_4457: ldloc.1
	IL_4458: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_445d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_4462: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_4467: ldc.i4.1
	IL_4468: bne.un IL_4500

	// 				<selectedEnemies>5__3[<i>5__46].Graphics.StartCoroutine(<selectedEnemies>5__3[<i>5__46].Graphics.Die(gore: true));
	IL_446d: ldarg.0
	IL_446e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_4473: ldarg.0
	IL_4474: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_4479: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_447e: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_4483: ldarg.0
	IL_4484: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_4489: ldarg.0
	IL_448a: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_448f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_4494: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_4499: ldc.i4.1
	IL_449a: callvirt instance class [netstandard]System.Collections.IEnumerator EnemyGraphics::Die(bool)
	IL_449f: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_44a4: pop
	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.GetGold(<selectedEnemies>5__3[<i>5__46].Model.GoldAmt, <selectedEnemies>5__3[<i>5__46].transform.position));
	IL_44a5: ldarg.0
	IL_44a6: ldloc.1
	IL_44a7: ldloc.1
	IL_44a8: ldarg.0
	IL_44a9: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_44ae: ldarg.0
	IL_44af: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_44b4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_44b9: ldfld class Enemy InGameEnemy::Model
	IL_44be: callvirt instance int32 Enemy::get_GoldAmt()
	IL_44c3: ldarg.0
	IL_44c4: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_44c9: ldarg.0
	IL_44ca: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_44cf: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_44d4: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_44d9: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_44de: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::GetGold(int32, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_44e3: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_44e8: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 				<>1__state = 17;
	IL_44ed: ldarg.0
	IL_44ee: ldc.i4.s 17
	IL_44f0: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 				return true;
	IL_44f5: ldc.i4.1
	IL_44f6: ret

	// 		<>1__state = -1;
	IL_44f7: ldarg.0
	IL_44f8: ldc.i4.m1
	IL_44f9: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		goto IL_4543;
	IL_44fe: br.s IL_4543

	// 			gamePlayer.StartCoroutine(gamePlayer.GetGold(<selectedEnemies>5__3[<i>5__46].Model.GoldAmt, <selectedEnemies>5__3[<i>5__46].transform.position));
	IL_4500: ldloc.1
	IL_4501: ldloc.1
	IL_4502: ldarg.0
	IL_4503: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_4508: ldarg.0
	IL_4509: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_450e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_4513: ldfld class Enemy InGameEnemy::Model
	IL_4518: callvirt instance int32 Enemy::get_GoldAmt()
	IL_451d: ldarg.0
	IL_451e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_4523: ldarg.0
	IL_4524: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_4529: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_452e: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_4533: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_4538: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::GetGold(int32, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_453d: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_4542: pop

	// 		flag4 = true;
	IL_4543: ldc.i4.1
	IL_4544: stloc.s 33
	// 		gamePlayer.CurrentRoom.CurrentEnemies.Remove(<selectedEnemies>5__3[<i>5__46]);
	IL_4546: ldloc.1
	IL_4547: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_454c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_4551: ldarg.0
	IL_4552: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_4557: ldarg.0
	IL_4558: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_455d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_4562: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Remove(!0)
	IL_4567: pop
	// 		if ((bool)<selectedEnemies>5__3[<i>5__46])
	IL_4568: ldarg.0
	IL_4569: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_456e: ldarg.0
	IL_456f: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_4574: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_4579: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_457e: brfalse.s IL_45b2

	// 			<selectedEnemies>5__3[<i>5__46].Killed = true;
	IL_4580: ldarg.0
	IL_4581: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_4586: ldarg.0
	IL_4587: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_458c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_4591: ldc.i4.1
	IL_4592: callvirt instance void InGameEnemy::set_Killed(bool)
	// 			Object.Destroy(<selectedEnemies>5__3[<i>5__46].gameObject);
	IL_4597: ldarg.0
	IL_4598: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_459d: ldarg.0
	IL_459e: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_45a3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_45a8: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_45ad: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

	// 		gamePlayer.enemiesKilled++;
	IL_45b2: ldloc.1
	IL_45b3: ldloc.1
	IL_45b4: ldfld int32 GamePlayer::enemiesKilled
	IL_45b9: ldc.i4.1
	IL_45ba: add
	IL_45bb: stfld int32 GamePlayer::enemiesKilled
	// 		if (<doOnKillEffects>5__45)
	IL_45c0: ldarg.0
	IL_45c1: ldfld bool GamePlayer/'<PlayCard>d__194'::'<doOnKillEffects>5__45'
	IL_45c6: brfalse IL_4e30

	// 			if (Random.Range(0, 100) < selectedCard.Model.OnKill.ChanceToTrigger)
	IL_45cb: ldc.i4.0
	IL_45cc: ldc.i4.s 100
	IL_45ce: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
	IL_45d3: ldarg.0
	IL_45d4: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_45d9: ldfld class Card InGameCard::Model
	IL_45de: ldfld class OnKillEffects Card::OnKill
	IL_45e3: ldfld int32 OnKillEffects::ChanceToTrigger
	IL_45e8: bge IL_49ff

	// 				if (selectedCard.Model.OnKill.RegainedHP != 0)
	IL_45ed: ldarg.0
	IL_45ee: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_45f3: ldfld class Card InGameCard::Model
	IL_45f8: ldfld class OnKillEffects Card::OnKill
	IL_45fd: ldfld int32 OnKillEffects::RegainedHP
	IL_4602: brfalse.s IL_4626

	// 					<bonusRegainedHealth>5__18 += selectedCard.Model.OnKill.RegainedHP;
	IL_4604: ldarg.0
	IL_4605: ldarg.0
	IL_4606: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusRegainedHealth>5__18'
	IL_460b: ldarg.0
	IL_460c: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_4611: ldfld class Card InGameCard::Model
	IL_4616: ldfld class OnKillEffects Card::OnKill
	IL_461b: ldfld int32 OnKillEffects::RegainedHP
	IL_4620: add
	IL_4621: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusRegainedHealth>5__18'

	// 				if (selectedCard.Model.OnKill.RegainedStamina != 0)
	IL_4626: ldarg.0
	IL_4627: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_462c: ldfld class Card InGameCard::Model
	IL_4631: ldfld class OnKillEffects Card::OnKill
	IL_4636: ldfld int32 OnKillEffects::RegainedStamina
	IL_463b: brfalse.s IL_465f

	// 					<bonusRegainedStamina>5__19 += selectedCard.Model.OnKill.RegainedStamina;
	IL_463d: ldarg.0
	IL_463e: ldarg.0
	IL_463f: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusRegainedStamina>5__19'
	IL_4644: ldarg.0
	IL_4645: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_464a: ldfld class Card InGameCard::Model
	IL_464f: ldfld class OnKillEffects Card::OnKill
	IL_4654: ldfld int32 OnKillEffects::RegainedStamina
	IL_4659: add
	IL_465a: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusRegainedStamina>5__19'

	// 				if (selectedCard.Model.OnKill.EarnedGold > 0)
	IL_465f: ldarg.0
	IL_4660: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_4665: ldfld class Card InGameCard::Model
	IL_466a: ldfld class OnKillEffects Card::OnKill
	IL_466f: ldfld int32 OnKillEffects::EarnedGold
	IL_4674: ldc.i4.0
	IL_4675: ble.s IL_4699

	// 					<bonusEarnedGold>5__20 += selectedCard.Model.OnKill.EarnedGold;
	IL_4677: ldarg.0
	IL_4678: ldarg.0
	IL_4679: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusEarnedGold>5__20'
	IL_467e: ldarg.0
	IL_467f: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_4684: ldfld class Card InGameCard::Model
	IL_4689: ldfld class OnKillEffects Card::OnKill
	IL_468e: ldfld int32 OnKillEffects::EarnedGold
	IL_4693: add
	IL_4694: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusEarnedGold>5__20'

	// 				if (selectedCard.Model.OnKill.RegainedSpecialStats.Length != 0)
	IL_4699: ldarg.0
	IL_469a: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_469f: ldfld class Card InGameCard::Model
	IL_46a4: ldfld class OnKillEffects Card::OnKill
	IL_46a9: ldfld class SpecialStatEffect[] OnKillEffects::RegainedSpecialStats
	IL_46ae: ldlen
	IL_46af: brfalse IL_4769

	// 					for (int num29 = 0; num29 < selectedCard.Model.OnKill.RegainedSpecialStats.Length; num29++)
	IL_46b4: ldc.i4.0
	IL_46b5: stloc.s 41
	// 						for (int num30 = 0; num30 < <specialEffects>5__30.Count; num30++)
	IL_46b7: br IL_474b
	// loop start (head: IL_474b)
		IL_46bc: ldc.i4.0
		IL_46bd: stloc.s 42
		// 							if (selectedCard.Model.OnKill.RegainedSpecialStats[num29].Stat == <specialEffects>5__30[num30].Stat)
		IL_46bf: br.s IL_4733
		// loop start (head: IL_4733)
			IL_46c1: ldarg.0
			IL_46c2: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_46c7: ldfld class Card InGameCard::Model
			IL_46cc: ldfld class OnKillEffects Card::OnKill
			IL_46d1: ldfld class SpecialStatEffect[] OnKillEffects::RegainedSpecialStats
			IL_46d6: ldloc.s 41
			IL_46d8: ldelem.ref
			IL_46d9: ldfld class SpecialStat SpecialStatEffect::Stat
			IL_46de: ldarg.0
			IL_46df: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
			IL_46e4: ldloc.s 42
			IL_46e6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Item(int32)
			IL_46eb: ldfld class SpecialStat SpecialStatEffect::Stat
			IL_46f0: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_46f5: brfalse.s IL_472d

			// 								<specialEffects>5__30[num30].Effect += selectedCard.Model.OnKill.RegainedSpecialStats[num29].Effect;
			IL_46f7: ldarg.0
			IL_46f8: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
			IL_46fd: ldloc.s 42
			IL_46ff: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Item(int32)
			IL_4704: dup
			IL_4705: ldfld int32 SpecialStatEffect::Effect
			IL_470a: ldarg.0
			IL_470b: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_4710: ldfld class Card InGameCard::Model
			IL_4715: ldfld class OnKillEffects Card::OnKill
			IL_471a: ldfld class SpecialStatEffect[] OnKillEffects::RegainedSpecialStats
			IL_471f: ldloc.s 41
			IL_4721: ldelem.ref
			IL_4722: ldfld int32 SpecialStatEffect::Effect
			IL_4727: add
			IL_4728: stfld int32 SpecialStatEffect::Effect

			// 						for (int num30 = 0; num30 < <specialEffects>5__30.Count; num30++)
			IL_472d: ldloc.s 42
			IL_472f: ldc.i4.1
			IL_4730: add
			IL_4731: stloc.s 42

			// 						for (int num30 = 0; num30 < <specialEffects>5__30.Count; num30++)
			IL_4733: ldloc.s 42
			IL_4735: ldarg.0
			IL_4736: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
			IL_473b: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Count()
			IL_4740: blt IL_46c1
		// end loop

		// 					for (int num29 = 0; num29 < selectedCard.Model.OnKill.RegainedSpecialStats.Length; num29++)
		IL_4745: ldloc.s 41
		IL_4747: ldc.i4.1
		IL_4748: add
		IL_4749: stloc.s 41

		// 					for (int num29 = 0; num29 < selectedCard.Model.OnKill.RegainedSpecialStats.Length; num29++)
		IL_474b: ldloc.s 41
		IL_474d: ldarg.0
		IL_474e: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_4753: ldfld class Card InGameCard::Model
		IL_4758: ldfld class OnKillEffects Card::OnKill
		IL_475d: ldfld class SpecialStatEffect[] OnKillEffects::RegainedSpecialStats
		IL_4762: ldlen
		IL_4763: conv.i4
		IL_4764: blt IL_46bc
	// end loop

	// 				if (selectedCard.Model.OnKill.HiddenVariablesEffects != null && selectedCard.Model.OnKill.HiddenVariablesEffects.Length != 0)
	IL_4769: ldarg.0
	IL_476a: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_476f: ldfld class Card InGameCard::Model
	IL_4774: ldfld class OnKillEffects Card::OnKill
	IL_4779: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
	IL_477e: brfalse IL_49c5

	IL_4783: ldarg.0
	IL_4784: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_4789: ldfld class Card InGameCard::Model
	IL_478e: ldfld class OnKillEffects Card::OnKill
	IL_4793: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
	IL_4798: ldlen
	IL_4799: brfalse IL_49c5

	// 					for (int num31 = 0; num31 < selectedCard.Model.OnKill.HiddenVariablesEffects.Length; num31++)
	IL_479e: ldc.i4.0
	IL_479f: stloc.s 43
	// 						if (!selectedCard.Model.OnKill.HiddenVariablesEffects[num31].Variable || (!selectedCard.Model.OnKill.HiddenVariablesEffects[num31].Variable.UpdateConditions.VariableIsUpdated && !selectedCard.Model.OnKill.HiddenVariablesEffects[num31].ForceModification))
	IL_47a1: br IL_49a7
	// loop start (head: IL_49a7)
		IL_47a6: ldarg.0
		IL_47a7: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_47ac: ldfld class Card InGameCard::Model
		IL_47b1: ldfld class OnKillEffects Card::OnKill
		IL_47b6: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
		IL_47bb: ldloc.s 43
		IL_47bd: ldelem.ref
		IL_47be: ldfld class GameVar HiddenVarEffect::Variable
		IL_47c3: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_47c8: brfalse IL_49a1

		IL_47cd: ldarg.0
		IL_47ce: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_47d3: ldfld class Card InGameCard::Model
		IL_47d8: ldfld class OnKillEffects Card::OnKill
		IL_47dd: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
		IL_47e2: ldloc.s 43
		IL_47e4: ldelem.ref
		IL_47e5: ldfld class GameVar HiddenVarEffect::Variable
		IL_47ea: ldfld class VarConditions GameVar::UpdateConditions
		IL_47ef: callvirt instance bool VarConditions::get_VariableIsUpdated()
		IL_47f4: brtrue.s IL_4818

		// 						if (<hiddenVarEffects>5__32.Count == 0)
		IL_47f6: ldarg.0
		IL_47f7: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_47fc: ldfld class Card InGameCard::Model
		IL_4801: ldfld class OnKillEffects Card::OnKill
		IL_4806: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
		IL_480b: ldloc.s 43
		IL_480d: ldelem.ref
		IL_480e: ldfld bool HiddenVarEffect::ForceModification
		IL_4813: brfalse IL_49a1

		IL_4818: ldarg.0
		IL_4819: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
		IL_481e: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
		IL_4823: brtrue.s IL_486f

		// 							<hiddenVarEffects>5__32.Add(new HiddenVarEffect());
		IL_4825: ldarg.0
		IL_4826: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
		IL_482b: newobj instance void HiddenVarEffect::.ctor()
		IL_4830: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::Add(!0)
		// 							<hiddenVarEffects>5__32[<hiddenVarEffects>5__32.Count - 1].Variable = selectedCard.Model.OnKill.HiddenVariablesEffects[num31].Variable;
		IL_4835: ldarg.0
		IL_4836: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
		IL_483b: ldarg.0
		IL_483c: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
		IL_4841: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
		IL_4846: ldc.i4.1
		IL_4847: sub
		IL_4848: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
		IL_484d: ldarg.0
		IL_484e: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_4853: ldfld class Card InGameCard::Model
		IL_4858: ldfld class OnKillEffects Card::OnKill
		IL_485d: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
		IL_4862: ldloc.s 43
		IL_4864: ldelem.ref
		IL_4865: ldfld class GameVar HiddenVarEffect::Variable
		IL_486a: stfld class GameVar HiddenVarEffect::Variable

		// 						for (int num32 = 0; num32 < <hiddenVarEffects>5__32.Count; num32++)
		IL_486f: ldc.i4.0
		IL_4870: stloc.s 44
		// 							if (selectedCard.Model.OnKill.HiddenVariablesEffects[num31].Variable == <hiddenVarEffects>5__32[num32].Variable)
		IL_4872: br IL_498f
		// loop start (head: IL_498f)
			IL_4877: ldarg.0
			IL_4878: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_487d: ldfld class Card InGameCard::Model
			IL_4882: ldfld class OnKillEffects Card::OnKill
			IL_4887: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
			IL_488c: ldloc.s 43
			IL_488e: ldelem.ref
			IL_488f: ldfld class GameVar HiddenVarEffect::Variable
			IL_4894: ldarg.0
			IL_4895: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_489a: ldloc.s 44
			IL_489c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
			IL_48a1: ldfld class GameVar HiddenVarEffect::Variable
			IL_48a6: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_48ab: brfalse.s IL_48e8

			// 								<hiddenVarEffects>5__32[num32].Effect += selectedCard.Model.OnKill.HiddenVariablesEffects[num31].ComputeEffect();
			IL_48ad: ldarg.0
			IL_48ae: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_48b3: ldloc.s 44
			IL_48b5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
			IL_48ba: dup
			IL_48bb: ldfld int32 HiddenVarEffect::Effect
			IL_48c0: ldarg.0
			IL_48c1: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_48c6: ldfld class Card InGameCard::Model
			IL_48cb: ldfld class OnKillEffects Card::OnKill
			IL_48d0: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
			IL_48d5: ldloc.s 43
			IL_48d7: ldelem.ref
			IL_48d8: callvirt instance int32 HiddenVarEffect::ComputeEffect()
			IL_48dd: add
			IL_48de: stfld int32 HiddenVarEffect::Effect
			// 								break;
			IL_48e3: br IL_49a1

			// 							if (num32 == <hiddenVarEffects>5__32.Count - 1)
			IL_48e8: ldloc.s 44
			IL_48ea: ldarg.0
			IL_48eb: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_48f0: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
			IL_48f5: ldc.i4.1
			IL_48f6: sub
			IL_48f7: bne.un IL_4989

			// 								<hiddenVarEffects>5__32.Add(new HiddenVarEffect());
			IL_48fc: ldarg.0
			IL_48fd: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_4902: newobj instance void HiddenVarEffect::.ctor()
			IL_4907: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::Add(!0)
			// 								<hiddenVarEffects>5__32[<hiddenVarEffects>5__32.Count - 1].Variable = selectedCard.Model.OnKill.HiddenVariablesEffects[num31].Variable;
			IL_490c: ldarg.0
			IL_490d: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_4912: ldarg.0
			IL_4913: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_4918: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
			IL_491d: ldc.i4.1
			IL_491e: sub
			IL_491f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
			IL_4924: ldarg.0
			IL_4925: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_492a: ldfld class Card InGameCard::Model
			IL_492f: ldfld class OnKillEffects Card::OnKill
			IL_4934: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
			IL_4939: ldloc.s 43
			IL_493b: ldelem.ref
			IL_493c: ldfld class GameVar HiddenVarEffect::Variable
			IL_4941: stfld class GameVar HiddenVarEffect::Variable
			// 								<hiddenVarEffects>5__32[<hiddenVarEffects>5__32.Count - 1].Effect += selectedCard.Model.OnKill.HiddenVariablesEffects[num31].ComputeEffect();
			IL_4946: ldarg.0
			IL_4947: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_494c: ldarg.0
			IL_494d: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_4952: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
			IL_4957: ldc.i4.1
			IL_4958: sub
			IL_4959: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
			IL_495e: dup
			IL_495f: ldfld int32 HiddenVarEffect::Effect
			IL_4964: ldarg.0
			IL_4965: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_496a: ldfld class Card InGameCard::Model
			IL_496f: ldfld class OnKillEffects Card::OnKill
			IL_4974: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
			IL_4979: ldloc.s 43
			IL_497b: ldelem.ref
			IL_497c: callvirt instance int32 HiddenVarEffect::ComputeEffect()
			IL_4981: add
			IL_4982: stfld int32 HiddenVarEffect::Effect
			// 								break;
			IL_4987: br.s IL_49a1

			// 						for (int num32 = 0; num32 < <hiddenVarEffects>5__32.Count; num32++)
			IL_4989: ldloc.s 44
			IL_498b: ldc.i4.1
			IL_498c: add
			IL_498d: stloc.s 44

			// 						for (int num32 = 0; num32 < <hiddenVarEffects>5__32.Count; num32++)
			IL_498f: ldloc.s 44
			IL_4991: ldarg.0
			IL_4992: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_4997: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
			IL_499c: blt IL_4877
		// end loop

		// 					for (int num31 = 0; num31 < selectedCard.Model.OnKill.HiddenVariablesEffects.Length; num31++)
		IL_49a1: ldloc.s 43
		IL_49a3: ldc.i4.1
		IL_49a4: add
		IL_49a5: stloc.s 43

		// 					for (int num31 = 0; num31 < selectedCard.Model.OnKill.HiddenVariablesEffects.Length; num31++)
		IL_49a7: ldloc.s 43
		IL_49a9: ldarg.0
		IL_49aa: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_49af: ldfld class Card InGameCard::Model
		IL_49b4: ldfld class OnKillEffects Card::OnKill
		IL_49b9: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
		IL_49be: ldlen
		IL_49bf: conv.i4
		IL_49c0: blt IL_47a6
	// end loop

	// 				if (selectedCard.Model.OnKill.DrawnCards > 0)
	IL_49c5: ldarg.0
	IL_49c6: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_49cb: ldfld class Card InGameCard::Model
	IL_49d0: ldfld class OnKillEffects Card::OnKill
	IL_49d5: ldfld int32 OnKillEffects::DrawnCards
	IL_49da: ldc.i4.0
	IL_49db: ble.s IL_49ff

	// 					<bonusDrawnCards>5__21 += selectedCard.Model.OnKill.DrawnCards;
	IL_49dd: ldarg.0
	IL_49de: ldarg.0
	IL_49df: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDrawnCards>5__21'
	IL_49e4: ldarg.0
	IL_49e5: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_49ea: ldfld class Card InGameCard::Model
	IL_49ef: ldfld class OnKillEffects Card::OnKill
	IL_49f4: ldfld int32 OnKillEffects::DrawnCards
	IL_49f9: add
	IL_49fa: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDrawnCards>5__21'

	// 			if (<onKillEffects>5__29.Count > 0)
	IL_49ff: ldarg.0
	IL_4a00: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
	IL_4a05: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Count()
	IL_4a0a: ldc.i4.0
	IL_4a0b: ble IL_4e30

	// 				for (int num33 = 0; num33 < <onKillEffects>5__29.Count; num33++)
	IL_4a10: ldc.i4.0
	IL_4a11: stloc.s 45
	// 					if (Random.Range(0, 100) >= <onKillEffects>5__29[num33].ChanceToTrigger)
	IL_4a13: br IL_4e1e
	// loop start (head: IL_4e1e)
		IL_4a18: ldc.i4.0
		IL_4a19: ldc.i4.s 100
		IL_4a1b: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
		IL_4a20: ldarg.0
		IL_4a21: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
		IL_4a26: ldloc.s 45
		IL_4a28: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
		IL_4a2d: ldfld int32 OnKillEffects::ChanceToTrigger
		IL_4a32: bge IL_4e18

		// 					if (<onKillEffects>5__29[num33].RegainedHP != 0)
		IL_4a37: ldarg.0
		IL_4a38: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
		IL_4a3d: ldloc.s 45
		IL_4a3f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
		IL_4a44: ldfld int32 OnKillEffects::RegainedHP
		IL_4a49: brfalse.s IL_4a6a

		// 						<bonusRegainedHealth>5__18 += <onKillEffects>5__29[num33].RegainedHP;
		IL_4a4b: ldarg.0
		IL_4a4c: ldarg.0
		IL_4a4d: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusRegainedHealth>5__18'
		IL_4a52: ldarg.0
		IL_4a53: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
		IL_4a58: ldloc.s 45
		IL_4a5a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
		IL_4a5f: ldfld int32 OnKillEffects::RegainedHP
		IL_4a64: add
		IL_4a65: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusRegainedHealth>5__18'

		// 					if (<onKillEffects>5__29[num33].RegainedStamina != 0)
		IL_4a6a: ldarg.0
		IL_4a6b: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
		IL_4a70: ldloc.s 45
		IL_4a72: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
		IL_4a77: ldfld int32 OnKillEffects::RegainedStamina
		IL_4a7c: brfalse.s IL_4a9d

		// 						<bonusRegainedStamina>5__19 += <onKillEffects>5__29[num33].RegainedStamina;
		IL_4a7e: ldarg.0
		IL_4a7f: ldarg.0
		IL_4a80: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusRegainedStamina>5__19'
		IL_4a85: ldarg.0
		IL_4a86: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
		IL_4a8b: ldloc.s 45
		IL_4a8d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
		IL_4a92: ldfld int32 OnKillEffects::RegainedStamina
		IL_4a97: add
		IL_4a98: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusRegainedStamina>5__19'

		// 					if (<onKillEffects>5__29[num33].EarnedGold > 0)
		IL_4a9d: ldarg.0
		IL_4a9e: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
		IL_4aa3: ldloc.s 45
		IL_4aa5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
		IL_4aaa: ldfld int32 OnKillEffects::EarnedGold
		IL_4aaf: ldc.i4.0
		IL_4ab0: ble.s IL_4ad1

		// 						<bonusEarnedGold>5__20 += <onKillEffects>5__29[num33].EarnedGold;
		IL_4ab2: ldarg.0
		IL_4ab3: ldarg.0
		IL_4ab4: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusEarnedGold>5__20'
		IL_4ab9: ldarg.0
		IL_4aba: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
		IL_4abf: ldloc.s 45
		IL_4ac1: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
		IL_4ac6: ldfld int32 OnKillEffects::EarnedGold
		IL_4acb: add
		IL_4acc: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusEarnedGold>5__20'

		// 					if (<onKillEffects>5__29[num33].RegainedSpecialStats != null && <onKillEffects>5__29[num33].RegainedSpecialStats.Length != 0)
		IL_4ad1: ldarg.0
		IL_4ad2: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
		IL_4ad7: ldloc.s 45
		IL_4ad9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
		IL_4ade: ldfld class SpecialStatEffect[] OnKillEffects::RegainedSpecialStats
		IL_4ae3: brfalse IL_4ba9

		IL_4ae8: ldarg.0
		IL_4ae9: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
		IL_4aee: ldloc.s 45
		IL_4af0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
		IL_4af5: ldfld class SpecialStatEffect[] OnKillEffects::RegainedSpecialStats
		IL_4afa: ldlen
		IL_4afb: brfalse IL_4ba9

		// 						for (int num34 = 0; num34 < <onKillEffects>5__29[num33].RegainedSpecialStats.Length; num34++)
		IL_4b00: ldc.i4.0
		IL_4b01: stloc.s 46
		// 							for (int num35 = 0; num35 < <specialEffects>5__30.Count; num35++)
		IL_4b03: br IL_4b8e
		// loop start (head: IL_4b8e)
			IL_4b08: ldc.i4.0
			IL_4b09: stloc.s 47
			// 								if (<onKillEffects>5__29[num33].RegainedSpecialStats[num34].Stat == <specialEffects>5__30[num35].Stat)
			IL_4b0b: br.s IL_4b79
			// loop start (head: IL_4b79)
				IL_4b0d: ldarg.0
				IL_4b0e: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
				IL_4b13: ldloc.s 45
				IL_4b15: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
				IL_4b1a: ldfld class SpecialStatEffect[] OnKillEffects::RegainedSpecialStats
				IL_4b1f: ldloc.s 46
				IL_4b21: ldelem.ref
				IL_4b22: ldfld class SpecialStat SpecialStatEffect::Stat
				IL_4b27: ldarg.0
				IL_4b28: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
				IL_4b2d: ldloc.s 47
				IL_4b2f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Item(int32)
				IL_4b34: ldfld class SpecialStat SpecialStatEffect::Stat
				IL_4b39: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
				IL_4b3e: brfalse.s IL_4b73

				// 									<specialEffects>5__30[num35].Effect += <onKillEffects>5__29[num33].RegainedSpecialStats[num34].Effect;
				IL_4b40: ldarg.0
				IL_4b41: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
				IL_4b46: ldloc.s 47
				IL_4b48: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Item(int32)
				IL_4b4d: dup
				IL_4b4e: ldfld int32 SpecialStatEffect::Effect
				IL_4b53: ldarg.0
				IL_4b54: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
				IL_4b59: ldloc.s 45
				IL_4b5b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
				IL_4b60: ldfld class SpecialStatEffect[] OnKillEffects::RegainedSpecialStats
				IL_4b65: ldloc.s 46
				IL_4b67: ldelem.ref
				IL_4b68: ldfld int32 SpecialStatEffect::Effect
				IL_4b6d: add
				IL_4b6e: stfld int32 SpecialStatEffect::Effect

				// 							for (int num35 = 0; num35 < <specialEffects>5__30.Count; num35++)
				IL_4b73: ldloc.s 47
				IL_4b75: ldc.i4.1
				IL_4b76: add
				IL_4b77: stloc.s 47

				// 							for (int num35 = 0; num35 < <specialEffects>5__30.Count; num35++)
				IL_4b79: ldloc.s 47
				IL_4b7b: ldarg.0
				IL_4b7c: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
				IL_4b81: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Count()
				IL_4b86: blt.s IL_4b0d
			// end loop

			// 						for (int num34 = 0; num34 < <onKillEffects>5__29[num33].RegainedSpecialStats.Length; num34++)
			IL_4b88: ldloc.s 46
			IL_4b8a: ldc.i4.1
			IL_4b8b: add
			IL_4b8c: stloc.s 46

			// 						for (int num34 = 0; num34 < <onKillEffects>5__29[num33].RegainedSpecialStats.Length; num34++)
			IL_4b8e: ldloc.s 46
			IL_4b90: ldarg.0
			IL_4b91: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
			IL_4b96: ldloc.s 45
			IL_4b98: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
			IL_4b9d: ldfld class SpecialStatEffect[] OnKillEffects::RegainedSpecialStats
			IL_4ba2: ldlen
			IL_4ba3: conv.i4
			IL_4ba4: blt IL_4b08
		// end loop

		// 					if (<onKillEffects>5__29[num33].HiddenVariablesEffects != null && <onKillEffects>5__29[num33].HiddenVariablesEffects.Length != 0)
		IL_4ba9: ldarg.0
		IL_4baa: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
		IL_4baf: ldloc.s 45
		IL_4bb1: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
		IL_4bb6: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
		IL_4bbb: brfalse IL_4de4

		IL_4bc0: ldarg.0
		IL_4bc1: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
		IL_4bc6: ldloc.s 45
		IL_4bc8: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
		IL_4bcd: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
		IL_4bd2: ldlen
		IL_4bd3: brfalse IL_4de4

		// 						for (int num36 = 0; num36 < <onKillEffects>5__29[num33].HiddenVariablesEffects.Length; num36++)
		IL_4bd8: ldc.i4.0
		IL_4bd9: stloc.s 48
		// 							if (!<onKillEffects>5__29[num33].HiddenVariablesEffects[num36].Variable || (!<onKillEffects>5__29[num33].HiddenVariablesEffects[num36].Variable.UpdateConditions.VariableIsUpdated && !<onKillEffects>5__29[num33].HiddenVariablesEffects[num36].ForceModification))
		IL_4bdb: br IL_4dc9
		// loop start (head: IL_4dc9)
			IL_4be0: ldarg.0
			IL_4be1: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
			IL_4be6: ldloc.s 45
			IL_4be8: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
			IL_4bed: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
			IL_4bf2: ldloc.s 48
			IL_4bf4: ldelem.ref
			IL_4bf5: ldfld class GameVar HiddenVarEffect::Variable
			IL_4bfa: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_4bff: brfalse IL_4dc3

			IL_4c04: ldarg.0
			IL_4c05: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
			IL_4c0a: ldloc.s 45
			IL_4c0c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
			IL_4c11: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
			IL_4c16: ldloc.s 48
			IL_4c18: ldelem.ref
			IL_4c19: ldfld class GameVar HiddenVarEffect::Variable
			IL_4c1e: ldfld class VarConditions GameVar::UpdateConditions
			IL_4c23: callvirt instance bool VarConditions::get_VariableIsUpdated()
			IL_4c28: brtrue.s IL_4c49

			// 							if (<hiddenVarEffects>5__32.Count == 0)
			IL_4c2a: ldarg.0
			IL_4c2b: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
			IL_4c30: ldloc.s 45
			IL_4c32: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
			IL_4c37: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
			IL_4c3c: ldloc.s 48
			IL_4c3e: ldelem.ref
			IL_4c3f: ldfld bool HiddenVarEffect::ForceModification
			IL_4c44: brfalse IL_4dc3

			IL_4c49: ldarg.0
			IL_4c4a: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_4c4f: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
			IL_4c54: brtrue.s IL_4c9d

			// 								<hiddenVarEffects>5__32.Add(new HiddenVarEffect());
			IL_4c56: ldarg.0
			IL_4c57: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_4c5c: newobj instance void HiddenVarEffect::.ctor()
			IL_4c61: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::Add(!0)
			// 								<hiddenVarEffects>5__32[<hiddenVarEffects>5__32.Count - 1].Variable = <onKillEffects>5__29[num33].HiddenVariablesEffects[num36].Variable;
			IL_4c66: ldarg.0
			IL_4c67: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_4c6c: ldarg.0
			IL_4c6d: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_4c72: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
			IL_4c77: ldc.i4.1
			IL_4c78: sub
			IL_4c79: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
			IL_4c7e: ldarg.0
			IL_4c7f: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
			IL_4c84: ldloc.s 45
			IL_4c86: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
			IL_4c8b: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
			IL_4c90: ldloc.s 48
			IL_4c92: ldelem.ref
			IL_4c93: ldfld class GameVar HiddenVarEffect::Variable
			IL_4c98: stfld class GameVar HiddenVarEffect::Variable

			// 							for (int num37 = 0; num37 < <hiddenVarEffects>5__32.Count; num37++)
			IL_4c9d: ldc.i4.0
			IL_4c9e: stloc.s 49
			// 								if (<onKillEffects>5__29[num33].HiddenVariablesEffects[num36].Variable == <hiddenVarEffects>5__32[num37].Variable)
			IL_4ca0: br IL_4db1
			// loop start (head: IL_4db1)
				IL_4ca5: ldarg.0
				IL_4ca6: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
				IL_4cab: ldloc.s 45
				IL_4cad: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
				IL_4cb2: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
				IL_4cb7: ldloc.s 48
				IL_4cb9: ldelem.ref
				IL_4cba: ldfld class GameVar HiddenVarEffect::Variable
				IL_4cbf: ldarg.0
				IL_4cc0: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
				IL_4cc5: ldloc.s 49
				IL_4cc7: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
				IL_4ccc: ldfld class GameVar HiddenVarEffect::Variable
				IL_4cd1: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
				IL_4cd6: brfalse.s IL_4d10

				// 									<hiddenVarEffects>5__32[num37].Effect += <onKillEffects>5__29[num33].HiddenVariablesEffects[num36].ComputeEffect();
				IL_4cd8: ldarg.0
				IL_4cd9: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
				IL_4cde: ldloc.s 49
				IL_4ce0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
				IL_4ce5: dup
				IL_4ce6: ldfld int32 HiddenVarEffect::Effect
				IL_4ceb: ldarg.0
				IL_4cec: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
				IL_4cf1: ldloc.s 45
				IL_4cf3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
				IL_4cf8: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
				IL_4cfd: ldloc.s 48
				IL_4cff: ldelem.ref
				IL_4d00: callvirt instance int32 HiddenVarEffect::ComputeEffect()
				IL_4d05: add
				IL_4d06: stfld int32 HiddenVarEffect::Effect
				// 									break;
				IL_4d0b: br IL_4dc3

				// 								if (num37 == <hiddenVarEffects>5__32.Count - 1)
				IL_4d10: ldloc.s 49
				IL_4d12: ldarg.0
				IL_4d13: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
				IL_4d18: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
				IL_4d1d: ldc.i4.1
				IL_4d1e: sub
				IL_4d1f: bne.un IL_4dab

				// 									<hiddenVarEffects>5__32.Add(new HiddenVarEffect());
				IL_4d24: ldarg.0
				IL_4d25: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
				IL_4d2a: newobj instance void HiddenVarEffect::.ctor()
				IL_4d2f: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::Add(!0)
				// 									<hiddenVarEffects>5__32[<hiddenVarEffects>5__32.Count - 1].Variable = <onKillEffects>5__29[num33].HiddenVariablesEffects[num36].Variable;
				IL_4d34: ldarg.0
				IL_4d35: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
				IL_4d3a: ldarg.0
				IL_4d3b: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
				IL_4d40: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
				IL_4d45: ldc.i4.1
				IL_4d46: sub
				IL_4d47: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
				IL_4d4c: ldarg.0
				IL_4d4d: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
				IL_4d52: ldloc.s 45
				IL_4d54: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
				IL_4d59: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
				IL_4d5e: ldloc.s 48
				IL_4d60: ldelem.ref
				IL_4d61: ldfld class GameVar HiddenVarEffect::Variable
				IL_4d66: stfld class GameVar HiddenVarEffect::Variable
				// 									<hiddenVarEffects>5__32[<hiddenVarEffects>5__32.Count - 1].Effect += <onKillEffects>5__29[num33].HiddenVariablesEffects[num36].ComputeEffect();
				IL_4d6b: ldarg.0
				IL_4d6c: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
				IL_4d71: ldarg.0
				IL_4d72: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
				IL_4d77: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
				IL_4d7c: ldc.i4.1
				IL_4d7d: sub
				IL_4d7e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
				IL_4d83: dup
				IL_4d84: ldfld int32 HiddenVarEffect::Effect
				IL_4d89: ldarg.0
				IL_4d8a: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
				IL_4d8f: ldloc.s 45
				IL_4d91: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
				IL_4d96: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
				IL_4d9b: ldloc.s 48
				IL_4d9d: ldelem.ref
				IL_4d9e: callvirt instance int32 HiddenVarEffect::ComputeEffect()
				IL_4da3: add
				IL_4da4: stfld int32 HiddenVarEffect::Effect
				// 									break;
				IL_4da9: br.s IL_4dc3

				// 							for (int num37 = 0; num37 < <hiddenVarEffects>5__32.Count; num37++)
				IL_4dab: ldloc.s 49
				IL_4dad: ldc.i4.1
				IL_4dae: add
				IL_4daf: stloc.s 49

				// 							for (int num37 = 0; num37 < <hiddenVarEffects>5__32.Count; num37++)
				IL_4db1: ldloc.s 49
				IL_4db3: ldarg.0
				IL_4db4: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
				IL_4db9: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
				IL_4dbe: blt IL_4ca5
			// end loop

			// 						for (int num36 = 0; num36 < <onKillEffects>5__29[num33].HiddenVariablesEffects.Length; num36++)
			IL_4dc3: ldloc.s 48
			IL_4dc5: ldc.i4.1
			IL_4dc6: add
			IL_4dc7: stloc.s 48

			// 						for (int num36 = 0; num36 < <onKillEffects>5__29[num33].HiddenVariablesEffects.Length; num36++)
			IL_4dc9: ldloc.s 48
			IL_4dcb: ldarg.0
			IL_4dcc: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
			IL_4dd1: ldloc.s 45
			IL_4dd3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
			IL_4dd8: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
			IL_4ddd: ldlen
			IL_4dde: conv.i4
			IL_4ddf: blt IL_4be0
		// end loop

		// 					if (<onKillEffects>5__29[num33].DrawnCards > 0)
		IL_4de4: ldarg.0
		IL_4de5: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
		IL_4dea: ldloc.s 45
		IL_4dec: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
		IL_4df1: ldfld int32 OnKillEffects::DrawnCards
		IL_4df6: ldc.i4.0
		IL_4df7: ble.s IL_4e18

		// 						<bonusDrawnCards>5__21 += <onKillEffects>5__29[num33].DrawnCards;
		IL_4df9: ldarg.0
		IL_4dfa: ldarg.0
		IL_4dfb: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDrawnCards>5__21'
		IL_4e00: ldarg.0
		IL_4e01: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
		IL_4e06: ldloc.s 45
		IL_4e08: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
		IL_4e0d: ldfld int32 OnKillEffects::DrawnCards
		IL_4e12: add
		IL_4e13: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDrawnCards>5__21'

		// 				for (int num33 = 0; num33 < <onKillEffects>5__29.Count; num33++)
		IL_4e18: ldloc.s 45
		IL_4e1a: ldc.i4.1
		IL_4e1b: add
		IL_4e1c: stloc.s 45

		// 				for (int num33 = 0; num33 < <onKillEffects>5__29.Count; num33++)
		IL_4e1e: ldloc.s 45
		IL_4e20: ldarg.0
		IL_4e21: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
		IL_4e26: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Count()
		IL_4e2b: blt IL_4a18
	// end loop

	// 		<i>5__46++;
	IL_4e30: ldarg.0
	IL_4e31: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_4e36: stloc.s 35
	// 		if (<i>5__46 < <selectedEnemies>5__3.Count)
	IL_4e38: ldarg.0
	IL_4e39: ldloc.s 35
	IL_4e3b: ldc.i4.1
	IL_4e3c: add
	IL_4e3d: stfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'

	IL_4e42: ldarg.0
	IL_4e43: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_4e48: ldarg.0
	IL_4e49: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
	IL_4e4e: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_4e53: blt IL_4080

	// 		if (flag4)
	IL_4e58: ldloc.s 33
	IL_4e5a: brfalse IL_4f3c

	// 			<i>5__46 = 0;
	IL_4e5f: ldarg.0
	IL_4e60: ldc.i4.0
	IL_4e61: stfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	// 			goto IL_4f21;
	IL_4e66: br IL_4f21

	// 			if (<i>5__46 == gamePlayer.CurrentRoom.CurrentEnemies.Count - 1)
	IL_4e6b: ldarg.0
	IL_4e6c: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_4e71: ldloc.1
	IL_4e72: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_4e77: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_4e7c: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_4e81: ldc.i4.1
	IL_4e82: sub
	IL_4e83: bne.un.s IL_4ed6

	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.CurrentRoom.CurrentEnemies[<i>5__46].gameObject, gamePlayer.CalculateEnemyPos(<i>5__46), gamePlayer.CardTravellingTime));
	IL_4e85: ldarg.0
	IL_4e86: ldloc.1
	IL_4e87: ldloc.1
	IL_4e88: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_4e8d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_4e92: ldarg.0
	IL_4e93: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_4e98: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_4e9d: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_4ea2: ldloc.1
	IL_4ea3: ldarg.0
	IL_4ea4: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_4ea9: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_4eae: ldloc.1
	IL_4eaf: ldfld float32 GamePlayer::CardTravellingTime
	IL_4eb4: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_4eb9: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_4ebe: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 				<>1__state = 18;
	IL_4ec3: ldarg.0
	IL_4ec4: ldc.i4.s 18
	IL_4ec6: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 				return true;
	IL_4ecb: ldc.i4.1
	IL_4ecc: ret

	// 		<>1__state = -1;
	IL_4ecd: ldarg.0
	IL_4ece: ldc.i4.m1
	IL_4ecf: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		goto IL_4f0f;
	IL_4ed4: br.s IL_4f0f

	// 			gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.CurrentRoom.CurrentEnemies[<i>5__46].gameObject, gamePlayer.CalculateEnemyPos(<i>5__46), gamePlayer.CardTravellingTime));
	IL_4ed6: ldloc.1
	IL_4ed7: ldloc.1
	IL_4ed8: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_4edd: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_4ee2: ldarg.0
	IL_4ee3: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_4ee8: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_4eed: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_4ef2: ldloc.1
	IL_4ef3: ldarg.0
	IL_4ef4: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_4ef9: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_4efe: ldloc.1
	IL_4eff: ldfld float32 GamePlayer::CardTravellingTime
	IL_4f04: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_4f09: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_4f0e: pop

	// 		<i>5__46++;
	IL_4f0f: ldarg.0
	IL_4f10: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_4f15: stloc.s 35
	// 		if (<i>5__46 < gamePlayer.CurrentRoom.CurrentEnemies.Count)
	IL_4f17: ldarg.0
	IL_4f18: ldloc.s 35
	IL_4f1a: ldc.i4.1
	IL_4f1b: add
	IL_4f1c: stfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'

	IL_4f21: ldarg.0
	IL_4f22: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_4f27: ldloc.1
	IL_4f28: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_4f2d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_4f32: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_4f37: blt IL_4e6b

	// 		<dodged>5__40 = null;
	IL_4f3c: ldarg.0
	IL_4f3d: ldnull
	IL_4f3e: stfld bool[] GamePlayer/'<PlayCard>d__194'::'<dodged>5__40'
	// 		<totalDmg>5__42 = null;
	IL_4f43: ldarg.0
	IL_4f44: ldnull
	IL_4f45: stfld int32[] GamePlayer/'<PlayCard>d__194'::'<totalDmg>5__42'

	// 		if (<currentSecondaryTargets>5__36 != null && gamePlayer.CurrentRoom.CurrentEnemies.Count >= 1 && Random.Range(0, 100) < <currentSecondaryTargets>5__36.ChanceToTrigger && (!<currentSecondaryTargets>5__36.TriggerOnlyOnImpact | <impactedPrimaryTarget>5__39))
	IL_4f4a: ldarg.0
	IL_4f4b: ldfld class SecondaryTarget GamePlayer/'<PlayCard>d__194'::'<currentSecondaryTargets>5__36'
	IL_4f50: brfalse IL_790e

	IL_4f55: ldloc.1
	IL_4f56: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_4f5b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_4f60: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_4f65: ldc.i4.1
	IL_4f66: blt IL_790e

	IL_4f6b: ldc.i4.0
	IL_4f6c: ldc.i4.s 100
	IL_4f6e: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
	IL_4f73: ldarg.0
	IL_4f74: ldfld class SecondaryTarget GamePlayer/'<PlayCard>d__194'::'<currentSecondaryTargets>5__36'
	IL_4f79: ldfld int32 SecondaryTarget::ChanceToTrigger
	IL_4f7e: bge IL_790e

	IL_4f83: ldarg.0
	IL_4f84: ldfld class SecondaryTarget GamePlayer/'<PlayCard>d__194'::'<currentSecondaryTargets>5__36'
	IL_4f89: ldfld bool SecondaryTarget::TriggerOnlyOnImpact
	IL_4f8e: ldc.i4.0
	IL_4f8f: ceq
	IL_4f91: ldarg.0
	IL_4f92: ldfld bool GamePlayer/'<PlayCard>d__194'::'<impactedPrimaryTarget>5__39'
	IL_4f97: or
	IL_4f98: brfalse IL_790e

	// 			<secondaryTargets>5__49 = new List<InGameEnemy>();
	IL_4f9d: ldarg.0
	IL_4f9e: newobj instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::.ctor()
	IL_4fa3: stfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	// 			if (selectedCard.Model.Targeting == TargetTypes.OneEnemy || selectedCard.Model.Targeting == TargetTypes.Self || selectedCard.Model.Targeting == TargetTypes.RandomEnemy || selectedCard.Model.Targeting == TargetTypes.Attacker)
	IL_4fa8: ldarg.0
	IL_4fa9: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_4fae: ldfld class Card InGameCard::Model
	IL_4fb3: ldfld valuetype TargetTypes Card::Targeting
	IL_4fb8: ldc.i4.1
	IL_4fb9: beq.s IL_4ff6

	IL_4fbb: ldarg.0
	IL_4fbc: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_4fc1: ldfld class Card InGameCard::Model
	IL_4fc6: ldfld valuetype TargetTypes Card::Targeting
	IL_4fcb: brfalse.s IL_4ff6

	// (no C# code)
	IL_4fcd: ldarg.0
	IL_4fce: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_4fd3: ldfld class Card InGameCard::Model
	IL_4fd8: ldfld valuetype TargetTypes Card::Targeting
	IL_4fdd: ldc.i4.2
	IL_4fde: beq.s IL_4ff6

	// 				bool flag3 = false;
	IL_4fe0: ldarg.0
	IL_4fe1: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_4fe6: ldfld class Card InGameCard::Model
	IL_4feb: ldfld valuetype TargetTypes Card::Targeting
	IL_4ff0: ldc.i4.5
	IL_4ff1: bne.un IL_572a

	IL_4ff6: ldc.i4.0
	IL_4ff7: stloc.s 50
	// 				if (gamePlayer.CurrentRoom.CurrentEnemies.Count > 0)
	IL_4ff9: ldloc.1
	IL_4ffa: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_4fff: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_5004: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_5009: ldc.i4.0
	IL_500a: ble.s IL_508a

	// 					if (!<cardIsRanged>5__8)
	IL_500c: ldarg.0
	IL_500d: ldfld bool GamePlayer/'<PlayCard>d__194'::'<cardIsRanged>5__8'
	IL_5012: brtrue.s IL_5087

	// 						for (int l = 0; l < gamePlayer.CurrentRoom.CurrentEnemies.Count; l++)
	IL_5014: ldc.i4.0
	IL_5015: stloc.s 51
	// 							if ((<selectedEnemies>5__3.Count <= 0 || !(gamePlayer.CurrentRoom.CurrentEnemies[l] == <selectedEnemies>5__3[0])) && gamePlayer.CurrentRoom.CurrentEnemies[l].RangeStunned <= 0)
	IL_5017: br.s IL_5071
	// loop start (head: IL_5071)
		IL_5019: ldarg.0
		IL_501a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
		IL_501f: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
		IL_5024: ldc.i4.0
		IL_5025: ble.s IL_504c

		IL_5027: ldloc.1
		IL_5028: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_502d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_5032: ldloc.s 51
		IL_5034: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_5039: ldarg.0
		IL_503a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
		IL_503f: ldc.i4.0
		IL_5040: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_5045: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_504a: brtrue.s IL_506b

		// 								flag3 = true;
		IL_504c: ldloc.1
		IL_504d: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_5052: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_5057: ldloc.s 51
		IL_5059: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_505e: ldfld int32 InGameEnemy::RangeStunned
		IL_5063: ldc.i4.0
		IL_5064: bgt.s IL_506b

		IL_5066: ldc.i4.1
		IL_5067: stloc.s 50
		// 								break;
		IL_5069: br.s IL_508a

		// 						for (int l = 0; l < gamePlayer.CurrentRoom.CurrentEnemies.Count; l++)
		IL_506b: ldloc.s 51
		IL_506d: ldc.i4.1
		IL_506e: add
		IL_506f: stloc.s 51

		// 						for (int l = 0; l < gamePlayer.CurrentRoom.CurrentEnemies.Count; l++)
		IL_5071: ldloc.s 51
		IL_5073: ldloc.1
		IL_5074: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_5079: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_507e: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
		IL_5083: blt.s IL_5019
	// end loop

	// 						flag3 = true;
	IL_5085: br.s IL_508a

	IL_5087: ldc.i4.1
	IL_5088: stloc.s 50

	// 				if (flag3)
	IL_508a: ldloc.s 50
	IL_508c: brfalse IL_561d

	// 					switch (<currentSecondaryTargets>5__36.Targeting)
	IL_5091: ldarg.0
	IL_5092: ldfld class SecondaryTarget GamePlayer/'<PlayCard>d__194'::'<currentSecondaryTargets>5__36'
	IL_5097: ldfld valuetype SecondaryTargetTypes SecondaryTarget::Targeting
	IL_509c: stloc.s 53
	// 						goto IL_5744;
	IL_509e: ldloc.s 53
	IL_50a0: switch (IL_50ba, IL_54df, IL_5230, IL_5373)

	IL_50b5: br IL_5744

	// 					gamePlayer.Pointer.SetEnemiesActive(enemiesActive: true);
	IL_50ba: ldloc.1
	IL_50bb: ldfld class CardPointer GamePlayer::Pointer
	IL_50c0: ldc.i4.1
	IL_50c1: callvirt instance void CardPointer::SetEnemiesActive(bool)
	// 					if ((bool)gamePlayer.SelectTargetText)
	IL_50c6: ldloc.1
	IL_50c7: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_50cc: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_50d1: brfalse IL_521b

	// 						gamePlayer.SelectTargetText.SetActive(value: true);
	IL_50d6: ldloc.1
	IL_50d7: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_50dc: ldc.i4.1
	IL_50dd: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// 						if (QuitOnBack.isOnAndroid)
	IL_50e2: ldsfld bool QuitOnBack::isOnAndroid
	IL_50e7: brfalse IL_521b

	// 							gamePlayer.selectTargetTrueText.text = "Tap on a target";
	IL_50ec: ldloc.1
	IL_50ed: ldfld class [UnityEngine.UI]UnityEngine.UI.Text GamePlayer::selectTargetTrueText
	IL_50f2: ldstr "Tap on a target"
	IL_50f7: callvirt instance void [UnityEngine.UI]UnityEngine.UI.Text::set_text(string)
	// 							gamePlayer.AlignDragText(1);
	IL_50fc: ldloc.1
	IL_50fd: ldc.i4.1
	IL_50fe: call instance void GamePlayer::AlignDragText(int32)
	// 					goto IL_521b;
	IL_5103: br IL_521b

	// 			if ((Input.GetMouseButtonDown(0) && !QuitOnBack.isOnAndroid) || (QuitOnBack.isOnAndroid && Input.GetMouseButtonUp(0) && MobileInput.Tap) || gamePlayer.draggedOnEnemy)
	IL_5108: ldc.i4.0
	IL_5109: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButtonDown(int32)
	IL_510e: brfalse.s IL_5117

	IL_5110: ldsfld bool QuitOnBack::isOnAndroid
	IL_5115: brfalse.s IL_5138

	// (no C# code)
	IL_5117: ldsfld bool QuitOnBack::isOnAndroid
	IL_511c: brfalse.s IL_512d

	IL_511e: ldc.i4.0
	IL_511f: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButtonUp(int32)
	IL_5124: brfalse.s IL_512d

	IL_5126: call bool MobileInput::get_Tap()
	IL_512b: brtrue.s IL_5138

	// 				if ((bool)gamePlayer.Pointer.SelectedEnemy)
	IL_512d: ldloc.1
	IL_512e: ldfld bool GamePlayer::draggedOnEnemy
	IL_5133: brfalse IL_5203

	IL_5138: ldloc.1
	IL_5139: ldfld class CardPointer GamePlayer::Pointer
	IL_513e: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_5143: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_5148: brfalse IL_51fc

	// 					if (gamePlayer.Pointer.SelectedEnemy.RangeStunned > 0)
	IL_514d: ldloc.1
	IL_514e: ldfld class CardPointer GamePlayer::Pointer
	IL_5153: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_5158: ldfld int32 InGameEnemy::RangeStunned
	IL_515d: ldc.i4.0
	IL_515e: ble IL_51e6

	// 						if (<cardIsRanged>5__8)
	IL_5163: ldarg.0
	IL_5164: ldfld bool GamePlayer/'<PlayCard>d__194'::'<cardIsRanged>5__8'
	IL_5169: brfalse.s IL_5183

	// 							<secondaryTargets>5__49.Add(gamePlayer.Pointer.SelectedEnemy);
	IL_516b: ldarg.0
	IL_516c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5171: ldloc.1
	IL_5172: ldfld class CardPointer GamePlayer::Pointer
	IL_5177: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_517c: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)
	// 							gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Distant!", gamePlayer.Pointer.SelectedEnemy.transform.position - new Vector3(0f, gamePlayer.Pointer.SelectedEnemy.Graphics.Height / 1.5f, 0f)));
	IL_5181: br.s IL_51fc

	IL_5183: ldloc.1
	IL_5184: ldloc.1
	IL_5185: ldloc.1
	IL_5186: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_518b: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_5190: ldstr "Distant!"
	IL_5195: ldloc.1
	IL_5196: ldfld class CardPointer GamePlayer::Pointer
	IL_519b: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_51a0: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_51a5: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_51aa: ldc.r4 0.0
	IL_51af: ldloc.1
	IL_51b0: ldfld class CardPointer GamePlayer::Pointer
	IL_51b5: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_51ba: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_51bf: callvirt instance float32 EnemyGraphics::get_Height()
	IL_51c4: ldc.r4 1.5
	IL_51c9: div
	IL_51ca: ldc.r4 0.0
	IL_51cf: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_51d4: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_51d9: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_51de: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_51e3: pop
	// 						<secondaryTargets>5__49.Add(gamePlayer.Pointer.SelectedEnemy);
	IL_51e4: br.s IL_51fc

	IL_51e6: ldarg.0
	IL_51e7: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_51ec: ldloc.1
	IL_51ed: ldfld class CardPointer GamePlayer::Pointer
	IL_51f2: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_51f7: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)

	// 				gamePlayer.draggedOnEnemy = false;
	IL_51fc: ldloc.1
	IL_51fd: ldc.i4.0
	IL_51fe: stfld bool GamePlayer::draggedOnEnemy

	// 			<>2__current = null;
	IL_5203: ldarg.0
	IL_5204: ldnull
	IL_5205: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 			<>1__state = 19;
	IL_520a: ldarg.0
	IL_520b: ldc.i4.s 19
	IL_520d: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 			return true;
	IL_5212: ldc.i4.1
	IL_5213: ret

	// 		<>1__state = -1;
	IL_5214: ldarg.0
	IL_5215: ldc.i4.m1
	IL_5216: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'

	// 		if (<secondaryTargets>5__49.Count == 0)
	IL_521b: ldarg.0
	IL_521c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5221: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_5226: brfalse IL_5108

	// 		goto IL_5744;
	IL_522b: br IL_5744

	// 						for (int num4 = 0; num4 < gamePlayer.CurrentRoom.CurrentEnemies.Count; num4++)
	IL_5230: ldc.i4.0
	IL_5231: stloc.s 54
	// 							if (<selectedEnemies>5__3.Contains(gamePlayer.CurrentRoom.CurrentEnemies[num4]) || !<previousEnemies>5__5.Contains(gamePlayer.CurrentRoom.CurrentEnemies[num4]))
	IL_5233: br IL_5357
	// loop start (head: IL_5357)
		IL_5238: ldarg.0
		IL_5239: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
		IL_523e: ldloc.1
		IL_523f: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_5244: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_5249: ldloc.s 54
		IL_524b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_5250: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Contains(!0)
		IL_5255: brtrue IL_5351

		IL_525a: ldarg.0
		IL_525b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<previousEnemies>5__5'
		IL_5260: ldloc.1
		IL_5261: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_5266: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_526b: ldloc.s 54
		IL_526d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_5272: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Contains(!0)
		IL_5277: brfalse IL_5351

		// 							if (gamePlayer.CurrentRoom.CurrentEnemies[num4].RangeStunned > 0)
		IL_527c: ldloc.1
		IL_527d: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_5282: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_5287: ldloc.s 54
		IL_5289: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_528e: ldfld int32 InGameEnemy::RangeStunned
		IL_5293: ldc.i4.0
		IL_5294: ble IL_5334

		// 								if (<cardIsRanged>5__8)
		IL_5299: ldarg.0
		IL_529a: ldfld bool GamePlayer/'<PlayCard>d__194'::'<cardIsRanged>5__8'
		IL_529f: brfalse.s IL_52c3

		// 									<secondaryTargets>5__49.Add(gamePlayer.CurrentRoom.CurrentEnemies[num4]);
		IL_52a1: ldarg.0
		IL_52a2: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
		IL_52a7: ldloc.1
		IL_52a8: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_52ad: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_52b2: ldloc.s 54
		IL_52b4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_52b9: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)
		// 									gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Distant!", gamePlayer.CurrentRoom.CurrentEnemies[num4].transform.position - new Vector3(0f, gamePlayer.CurrentRoom.CurrentEnemies[num4].Graphics.Height / 1.5f, 0f)));
		IL_52be: br IL_5351

		IL_52c3: ldloc.1
		IL_52c4: ldloc.1
		IL_52c5: ldloc.1
		IL_52c6: ldfld class TextObjects GamePlayer::TextPrefabs
		IL_52cb: ldfld class AnimatedText TextObjects::EnemyStunned
		IL_52d0: ldstr "Distant!"
		IL_52d5: ldloc.1
		IL_52d6: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_52db: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_52e0: ldloc.s 54
		IL_52e2: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_52e7: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
		IL_52ec: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
		IL_52f1: ldc.r4 0.0
		IL_52f6: ldloc.1
		IL_52f7: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_52fc: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_5301: ldloc.s 54
		IL_5303: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_5308: ldfld class EnemyGraphics InGameEnemy::Graphics
		IL_530d: callvirt instance float32 EnemyGraphics::get_Height()
		IL_5312: ldc.r4 1.5
		IL_5317: div
		IL_5318: ldc.r4 0.0
		IL_531d: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
		IL_5322: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
		IL_5327: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
		IL_532c: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
		IL_5331: pop
		// 								<secondaryTargets>5__49.Add(gamePlayer.CurrentRoom.CurrentEnemies[num4]);
		IL_5332: br.s IL_5351

		IL_5334: ldarg.0
		IL_5335: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
		IL_533a: ldloc.1
		IL_533b: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_5340: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_5345: ldloc.s 54
		IL_5347: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_534c: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)

		// 						for (int num4 = 0; num4 < gamePlayer.CurrentRoom.CurrentEnemies.Count; num4++)
		IL_5351: ldloc.s 54
		IL_5353: ldc.i4.1
		IL_5354: add
		IL_5355: stloc.s 54

		// 						for (int num4 = 0; num4 < gamePlayer.CurrentRoom.CurrentEnemies.Count; num4++)
		IL_5357: ldloc.s 54
		IL_5359: ldloc.1
		IL_535a: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_535f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_5364: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
		IL_5369: blt IL_5238
	// end loop

	// 						goto IL_5744;
	IL_536e: br IL_5744

	// 		if ((bool)<adjacentEnemies>5__4[0])
	IL_5373: ldarg.0
	IL_5374: ldfld class InGameEnemy[] GamePlayer/'<PlayCard>d__194'::'<adjacentEnemies>5__4'
	IL_5379: ldc.i4.0
	IL_537a: ldelem.ref
	IL_537b: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_5380: brfalse IL_5422

	// 			if (<adjacentEnemies>5__4[0].RangeStunned > 0)
	IL_5385: ldarg.0
	IL_5386: ldfld class InGameEnemy[] GamePlayer/'<PlayCard>d__194'::'<adjacentEnemies>5__4'
	IL_538b: ldc.i4.0
	IL_538c: ldelem.ref
	IL_538d: ldfld int32 InGameEnemy::RangeStunned
	IL_5392: ldc.i4.0
	IL_5393: ble.s IL_540f

	// 				if (<cardIsRanged>5__8)
	IL_5395: ldarg.0
	IL_5396: ldfld bool GamePlayer/'<PlayCard>d__194'::'<cardIsRanged>5__8'
	IL_539b: brfalse.s IL_53b2

	// 					<secondaryTargets>5__49.Add(<adjacentEnemies>5__4[0]);
	IL_539d: ldarg.0
	IL_539e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_53a3: ldarg.0
	IL_53a4: ldfld class InGameEnemy[] GamePlayer/'<PlayCard>d__194'::'<adjacentEnemies>5__4'
	IL_53a9: ldc.i4.0
	IL_53aa: ldelem.ref
	IL_53ab: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)
	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Distant!", <adjacentEnemies>5__4[0].transform.position - new Vector3(0f, <adjacentEnemies>5__4[0].Graphics.Height / 1.5f, 0f)));
	IL_53b0: br.s IL_5422

	IL_53b2: ldloc.1
	IL_53b3: ldloc.1
	IL_53b4: ldloc.1
	IL_53b5: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_53ba: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_53bf: ldstr "Distant!"
	IL_53c4: ldarg.0
	IL_53c5: ldfld class InGameEnemy[] GamePlayer/'<PlayCard>d__194'::'<adjacentEnemies>5__4'
	IL_53ca: ldc.i4.0
	IL_53cb: ldelem.ref
	IL_53cc: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_53d1: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_53d6: ldc.r4 0.0
	IL_53db: ldarg.0
	IL_53dc: ldfld class InGameEnemy[] GamePlayer/'<PlayCard>d__194'::'<adjacentEnemies>5__4'
	IL_53e1: ldc.i4.0
	IL_53e2: ldelem.ref
	IL_53e3: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_53e8: callvirt instance float32 EnemyGraphics::get_Height()
	IL_53ed: ldc.r4 1.5
	IL_53f2: div
	IL_53f3: ldc.r4 0.0
	IL_53f8: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_53fd: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_5402: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_5407: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_540c: pop
	// 				<secondaryTargets>5__49.Add(<adjacentEnemies>5__4[0]);
	IL_540d: br.s IL_5422

	IL_540f: ldarg.0
	IL_5410: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5415: ldarg.0
	IL_5416: ldfld class InGameEnemy[] GamePlayer/'<PlayCard>d__194'::'<adjacentEnemies>5__4'
	IL_541b: ldc.i4.0
	IL_541c: ldelem.ref
	IL_541d: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)

	// 		if ((bool)<adjacentEnemies>5__4[1])
	IL_5422: ldarg.0
	IL_5423: ldfld class InGameEnemy[] GamePlayer/'<PlayCard>d__194'::'<adjacentEnemies>5__4'
	IL_5428: ldc.i4.1
	IL_5429: ldelem.ref
	IL_542a: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_542f: brfalse IL_5744

	// 			if (<adjacentEnemies>5__4[1].RangeStunned > 0)
	IL_5434: ldarg.0
	IL_5435: ldfld class InGameEnemy[] GamePlayer/'<PlayCard>d__194'::'<adjacentEnemies>5__4'
	IL_543a: ldc.i4.1
	IL_543b: ldelem.ref
	IL_543c: ldfld int32 InGameEnemy::RangeStunned
	IL_5441: ldc.i4.0
	IL_5442: ble IL_54c7

	// 				if (<cardIsRanged>5__8)
	IL_5447: ldarg.0
	IL_5448: ldfld bool GamePlayer/'<PlayCard>d__194'::'<cardIsRanged>5__8'
	IL_544d: brfalse.s IL_5467

	// 					<secondaryTargets>5__49.Add(<adjacentEnemies>5__4[1]);
	IL_544f: ldarg.0
	IL_5450: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5455: ldarg.0
	IL_5456: ldfld class InGameEnemy[] GamePlayer/'<PlayCard>d__194'::'<adjacentEnemies>5__4'
	IL_545b: ldc.i4.1
	IL_545c: ldelem.ref
	IL_545d: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)
	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Distant!", <adjacentEnemies>5__4[1].transform.position - new Vector3(0f, <adjacentEnemies>5__4[1].Graphics.Height / 1.5f, 0f)));
	IL_5462: br IL_5744

	IL_5467: ldloc.1
	IL_5468: ldloc.1
	IL_5469: ldloc.1
	IL_546a: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_546f: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_5474: ldstr "Distant!"
	IL_5479: ldarg.0
	IL_547a: ldfld class InGameEnemy[] GamePlayer/'<PlayCard>d__194'::'<adjacentEnemies>5__4'
	IL_547f: ldc.i4.1
	IL_5480: ldelem.ref
	IL_5481: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_5486: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_548b: ldc.r4 0.0
	IL_5490: ldarg.0
	IL_5491: ldfld class InGameEnemy[] GamePlayer/'<PlayCard>d__194'::'<adjacentEnemies>5__4'
	IL_5496: ldc.i4.1
	IL_5497: ldelem.ref
	IL_5498: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_549d: callvirt instance float32 EnemyGraphics::get_Height()
	IL_54a2: ldc.r4 1.5
	IL_54a7: div
	IL_54a8: ldc.r4 0.0
	IL_54ad: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_54b2: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_54b7: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_54bc: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_54c1: pop
	// 				<secondaryTargets>5__49.Add(<adjacentEnemies>5__4[1]);
	IL_54c2: br IL_5744

	IL_54c7: ldarg.0
	IL_54c8: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_54cd: ldarg.0
	IL_54ce: ldfld class InGameEnemy[] GamePlayer/'<PlayCard>d__194'::'<adjacentEnemies>5__4'
	IL_54d3: ldc.i4.1
	IL_54d4: ldelem.ref
	IL_54d5: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)
	// 		goto IL_5744;
	IL_54da: br IL_5744

	// 						List<InGameEnemy> list = new List<InGameEnemy>();
	IL_54df: newobj instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::.ctor()
	IL_54e4: stloc.s 52
	// 						for (int m = 0; m < gamePlayer.CurrentRoom.CurrentEnemies.Count; m++)
	IL_54e6: ldc.i4.0
	IL_54e7: stloc.s 55
	// 							if ((<selectedEnemies>5__3.Count > 0 && gamePlayer.CurrentRoom.CurrentEnemies[m] == <selectedEnemies>5__3[0]) || !<previousEnemies>5__5.Contains(gamePlayer.CurrentRoom.CurrentEnemies[m]))
	IL_54e9: br IL_559c
	// loop start (head: IL_559c)
		IL_54ee: ldarg.0
		IL_54ef: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
		IL_54f4: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
		IL_54f9: ldc.i4.0
		IL_54fa: ble.s IL_5521

		IL_54fc: ldloc.1
		IL_54fd: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_5502: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_5507: ldloc.s 55
		IL_5509: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_550e: ldarg.0
		IL_550f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
		IL_5514: ldc.i4.0
		IL_5515: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_551a: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_551f: brtrue.s IL_5596

		// 							if (gamePlayer.CurrentRoom.CurrentEnemies[m].RangeStunned > 0)
		IL_5521: ldarg.0
		IL_5522: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<previousEnemies>5__5'
		IL_5527: ldloc.1
		IL_5528: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_552d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_5532: ldloc.s 55
		IL_5534: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_5539: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Contains(!0)
		IL_553e: brfalse.s IL_5596

		IL_5540: ldloc.1
		IL_5541: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_5546: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_554b: ldloc.s 55
		IL_554d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_5552: ldfld int32 InGameEnemy::RangeStunned
		IL_5557: ldc.i4.0
		IL_5558: ble.s IL_557d

		// 								if (<cardIsRanged>5__8)
		IL_555a: ldarg.0
		IL_555b: ldfld bool GamePlayer/'<PlayCard>d__194'::'<cardIsRanged>5__8'
		IL_5560: brfalse.s IL_5596

		// 									list.Add(gamePlayer.CurrentRoom.CurrentEnemies[m]);
		IL_5562: ldloc.s 52
		IL_5564: ldloc.1
		IL_5565: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_556a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_556f: ldloc.s 55
		IL_5571: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_5576: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)
		// 								list.Add(gamePlayer.CurrentRoom.CurrentEnemies[m]);
		IL_557b: br.s IL_5596

		IL_557d: ldloc.s 52
		IL_557f: ldloc.1
		IL_5580: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_5585: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_558a: ldloc.s 55
		IL_558c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_5591: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)

		// 						for (int m = 0; m < gamePlayer.CurrentRoom.CurrentEnemies.Count; m++)
		IL_5596: ldloc.s 55
		IL_5598: ldc.i4.1
		IL_5599: add
		IL_559a: stloc.s 55

		// 						for (int m = 0; m < gamePlayer.CurrentRoom.CurrentEnemies.Count; m++)
		IL_559c: ldloc.s 55
		IL_559e: ldloc.1
		IL_559f: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_55a4: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_55a9: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
		IL_55ae: blt IL_54ee
	// end loop

	// 						for (int n = 0; n < <currentSecondaryTargets>5__36.RandomTargetsAmount; n++)
	IL_55b3: ldc.i4.0
	IL_55b4: stloc.s 56
	// 							if (list.Count == 0)
	IL_55b6: br.s IL_5609
	// loop start (head: IL_5609)
		IL_55b8: ldloc.s 52
		IL_55ba: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
		IL_55bf: brfalse IL_5744

		// 							<secondaryTargets>5__49.Add(list[Random.Range(0, list.Count)]);
		IL_55c4: ldarg.0
		IL_55c5: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
		IL_55ca: ldloc.s 52
		IL_55cc: ldc.i4.0
		IL_55cd: ldloc.s 52
		IL_55cf: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
		IL_55d4: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
		IL_55d9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_55de: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)
		// 							list.Remove(<secondaryTargets>5__49[<secondaryTargets>5__49.Count - 1]);
		IL_55e3: ldloc.s 52
		IL_55e5: ldarg.0
		IL_55e6: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
		IL_55eb: ldarg.0
		IL_55ec: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
		IL_55f1: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
		IL_55f6: ldc.i4.1
		IL_55f7: sub
		IL_55f8: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_55fd: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Remove(!0)
		IL_5602: pop
		// 						for (int n = 0; n < <currentSecondaryTargets>5__36.RandomTargetsAmount; n++)
		IL_5603: ldloc.s 56
		IL_5605: ldc.i4.1
		IL_5606: add
		IL_5607: stloc.s 56

		// 						for (int n = 0; n < <currentSecondaryTargets>5__36.RandomTargetsAmount; n++)
		IL_5609: ldloc.s 56
		IL_560b: ldarg.0
		IL_560c: ldfld class SecondaryTarget GamePlayer/'<PlayCard>d__194'::'<currentSecondaryTargets>5__36'
		IL_5611: ldfld int32 SecondaryTarget::RandomTargetsAmount
		IL_5616: blt.s IL_55b8
	// end loop

	// 						goto IL_5744;
	IL_5618: br IL_5744

	// 				if (gamePlayer.CurrentRoom.CurrentEnemies.Count == 0)
	IL_561d: ldloc.1
	IL_561e: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_5623: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_5628: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_562d: brtrue.s IL_5661

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.NotEnoughStat, "No visible target!", gamePlayer.EnemiesPos.transform.position));
	IL_562f: ldloc.1
	IL_5630: ldloc.1
	IL_5631: ldloc.1
	IL_5632: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_5637: ldfld class AnimatedText TextObjects::NotEnoughStat
	IL_563c: ldstr "No visible target!"
	IL_5641: ldloc.1
	IL_5642: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::EnemiesPos
	IL_5647: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_564c: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_5651: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_5656: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_565b: pop
	// 					for (int num5 = 0; num5 < gamePlayer.CurrentRoom.CurrentEnemies.Count; num5++)
	IL_565c: br IL_5744

	IL_5661: ldc.i4.0
	IL_5662: stloc.s 57
	// 						if (<selectedEnemies>5__3.Count <= 0 || !(gamePlayer.CurrentRoom.CurrentEnemies[num5] == <selectedEnemies>5__3[0]))
	IL_5664: br IL_5711
	// loop start (head: IL_5711)
		IL_5669: ldarg.0
		IL_566a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
		IL_566f: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
		IL_5674: ldc.i4.0
		IL_5675: ble.s IL_569c

		IL_5677: ldloc.1
		IL_5678: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_567d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_5682: ldloc.s 57
		IL_5684: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_5689: ldarg.0
		IL_568a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<selectedEnemies>5__3'
		IL_568f: ldc.i4.0
		IL_5690: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_5695: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_569a: brtrue.s IL_570b

		// 							gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Distant!", gamePlayer.CurrentRoom.CurrentEnemies[num5].transform.position - new Vector3(0f, gamePlayer.CurrentRoom.CurrentEnemies[num5].Graphics.Height / 1.5f, 0f)));
		IL_569c: ldloc.1
		IL_569d: ldloc.1
		IL_569e: ldloc.1
		IL_569f: ldfld class TextObjects GamePlayer::TextPrefabs
		IL_56a4: ldfld class AnimatedText TextObjects::EnemyStunned
		IL_56a9: ldstr "Distant!"
		IL_56ae: ldloc.1
		IL_56af: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_56b4: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_56b9: ldloc.s 57
		IL_56bb: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_56c0: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
		IL_56c5: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
		IL_56ca: ldc.r4 0.0
		IL_56cf: ldloc.1
		IL_56d0: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_56d5: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_56da: ldloc.s 57
		IL_56dc: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_56e1: ldfld class EnemyGraphics InGameEnemy::Graphics
		IL_56e6: callvirt instance float32 EnemyGraphics::get_Height()
		IL_56eb: ldc.r4 1.5
		IL_56f0: div
		IL_56f1: ldc.r4 0.0
		IL_56f6: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
		IL_56fb: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
		IL_5700: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
		IL_5705: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
		IL_570a: pop

		// 					for (int num5 = 0; num5 < gamePlayer.CurrentRoom.CurrentEnemies.Count; num5++)
		IL_570b: ldloc.s 57
		IL_570d: ldc.i4.1
		IL_570e: add
		IL_570f: stloc.s 57

		// 					for (int num5 = 0; num5 < gamePlayer.CurrentRoom.CurrentEnemies.Count; num5++)
		IL_5711: ldloc.s 57
		IL_5713: ldloc.1
		IL_5714: ldfld class InGameRoom GamePlayer::CurrentRoom
		IL_5719: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
		IL_571e: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
		IL_5723: blt IL_5669
	// end loop

	// 			goto IL_5744;
	IL_5728: br.s IL_5744

	// 				Debug.LogError(selectedCard.name + ": can't have a secondary target if the primary target is not a 'One Enemy', 'Self', 'Attacker' or 'Random Enemy'");
	IL_572a: ldarg.0
	IL_572b: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_5730: callvirt instance string [UnityEngine.CoreModule]UnityEngine.Object::get_name()
	IL_5735: ldstr ": can't have a secondary target if the primary target is not a 'One Enemy', 'Self', 'Attacker' or 'Random Enemy'"
	IL_573a: call string [netstandard]System.String::Concat(string, string)
	IL_573f: call void [UnityEngine.CoreModule]UnityEngine.Debug::LogError(object)

	// 		if ((bool)gamePlayer.SelectTargetText)
	IL_5744: ldloc.1
	IL_5745: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_574a: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_574f: brfalse.s IL_575d

	// 			gamePlayer.SelectTargetText.SetActive(value: false);
	IL_5751: ldloc.1
	IL_5752: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_5757: ldc.i4.0
	IL_5758: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)

	// 		if (<secondaryTargets>5__49.Count > 0 && (selectedCard.CurrentAltDamage + <bonusAltDamage>5__23 + <bonusAltDamageIfStunned>5__24 + <bonusAltDamageIfDistant>5__25 + <currentSecondaryTargets>5__36.ExtraDamageIfStunned + <currentSecondaryTargets>5__36.ExtraDamageIfDistant > 0 || selectedCard.CurrentAltStun + <bonusAltStun>5__26 + <currentSecondaryTargets>5__36.ExtraStunIfDistant > 0 || <secondaryEnemyEffects>5__34.Count > 0 || selectedCard.CurrentAltDistance + <bonusAltDistance>5__28 != 0 || selectedCard.CurrentAltUnaware + <bonusAltUnaware>5__27 > 0))
	IL_575d: ldarg.0
	IL_575e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5763: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_5768: ldc.i4.0
	IL_5769: ble IL_7907

	IL_576e: ldarg.0
	IL_576f: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_5774: callvirt instance int32 InGameCard::get_CurrentAltDamage()
	IL_5779: ldarg.0
	IL_577a: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDamage>5__23'
	IL_577f: add
	IL_5780: ldarg.0
	IL_5781: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDamageIfStunned>5__24'
	IL_5786: add
	IL_5787: ldarg.0
	IL_5788: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDamageIfDistant>5__25'
	IL_578d: add
	IL_578e: ldarg.0
	IL_578f: ldfld class SecondaryTarget GamePlayer/'<PlayCard>d__194'::'<currentSecondaryTargets>5__36'
	IL_5794: ldfld int32 SecondaryTarget::ExtraDamageIfStunned
	IL_5799: add
	IL_579a: ldarg.0
	IL_579b: ldfld class SecondaryTarget GamePlayer/'<PlayCard>d__194'::'<currentSecondaryTargets>5__36'
	IL_57a0: ldfld int32 SecondaryTarget::ExtraDamageIfDistant
	IL_57a5: add
	IL_57a6: ldc.i4.0
	IL_57a7: bgt.s IL_5804

	IL_57a9: ldarg.0
	IL_57aa: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_57af: callvirt instance int32 InGameCard::get_CurrentAltStun()
	IL_57b4: ldarg.0
	IL_57b5: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltStun>5__26'
	IL_57ba: add
	IL_57bb: ldarg.0
	IL_57bc: ldfld class SecondaryTarget GamePlayer/'<PlayCard>d__194'::'<currentSecondaryTargets>5__36'
	IL_57c1: ldfld int32 SecondaryTarget::ExtraStunIfDistant
	IL_57c6: add
	IL_57c7: ldc.i4.0
	IL_57c8: bgt.s IL_5804

	IL_57ca: ldarg.0
	IL_57cb: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<secondaryEnemyEffects>5__34'
	IL_57d0: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::get_Count()
	IL_57d5: ldc.i4.0
	IL_57d6: bgt.s IL_5804

	IL_57d8: ldarg.0
	IL_57d9: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_57de: callvirt instance int32 InGameCard::get_CurrentAltDistance()
	IL_57e3: ldarg.0
	IL_57e4: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDistance>5__28'
	IL_57e9: add
	IL_57ea: brtrue.s IL_5804

	// 			<dodged>5__40 = new bool[<secondaryTargets>5__49.Count];
	IL_57ec: ldarg.0
	IL_57ed: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_57f2: callvirt instance int32 InGameCard::get_CurrentAltUnaware()
	IL_57f7: ldarg.0
	IL_57f8: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltUnaware>5__27'
	IL_57fd: add
	IL_57fe: ldc.i4.0
	IL_57ff: ble IL_7907

	IL_5804: ldarg.0
	IL_5805: ldarg.0
	IL_5806: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_580b: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_5810: newarr [netstandard]System.Boolean
	IL_5815: stfld bool[] GamePlayer/'<PlayCard>d__194'::'<dodged>5__40'
	// 			int num46 = 0;
	IL_581a: ldc.i4.0
	IL_581b: stloc.s 58
	// 			<healthBeforeAttack>5__44 = 0;
	IL_581d: ldarg.0
	IL_581e: ldc.i4.0
	IL_581f: stfld int32 GamePlayer/'<PlayCard>d__194'::'<healthBeforeAttack>5__44'
	// 			<totalDmg>5__42 = new int[<secondaryTargets>5__49.Count];
	IL_5824: ldarg.0
	IL_5825: ldarg.0
	IL_5826: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_582b: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_5830: newarr [netstandard]System.Int32
	IL_5835: stfld int32[] GamePlayer/'<PlayCard>d__194'::'<totalDmg>5__42'
	// 			<sensitivityDamage>5__43 = 0;
	IL_583a: ldarg.0
	IL_583b: ldc.i4.0
	IL_583c: stfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	// 			<extraStun>5__41 = 0;
	IL_5841: ldarg.0
	IL_5842: ldc.i4.0
	IL_5843: stfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	// 			<i>5__46 = 0;
	IL_5848: ldarg.0
	IL_5849: ldc.i4.0
	IL_584a: stfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	// 			goto IL_64bf;
	IL_584f: br IL_64bf

	// 			<dodged>5__40[<i>5__46] = false;
	IL_5854: ldarg.0
	IL_5855: ldfld bool[] GamePlayer/'<PlayCard>d__194'::'<dodged>5__40'
	IL_585a: ldarg.0
	IL_585b: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5860: ldc.i4.0
	IL_5861: stelem.i1
	// 			<extraStun>5__41 = <secondaryTargets>5__49[<i>5__46].CurrentHP;
	IL_5862: ldarg.0
	IL_5863: ldarg.0
	IL_5864: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5869: ldarg.0
	IL_586a: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_586f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5874: ldfld int32 InGameEnemy::CurrentHP
	IL_5879: stfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	// 			int num46 = ((<secondaryTargets>5__49[<i>5__46].Stunned > 0 || <secondaryTargets>5__49[<i>5__46].Unaware > 0) ? (<currentSecondaryTargets>5__36.ExtraDamageIfStunned + <bonusAltDamageIfStunned>5__24) : 0);
	IL_587e: ldarg.0
	IL_587f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5884: ldarg.0
	IL_5885: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_588a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_588f: ldfld int32 InGameEnemy::Stunned
	IL_5894: ldc.i4.0
	IL_5895: bgt.s IL_58b3

	IL_5897: ldarg.0
	IL_5898: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_589d: ldarg.0
	IL_589e: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_58a3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_58a8: ldfld int32 InGameEnemy::Unaware
	IL_58ad: ldc.i4.0
	IL_58ae: bgt.s IL_58b3

	IL_58b0: ldc.i4.0
	IL_58b1: br.s IL_58c5

	// 			if (<secondaryTargets>5__49[<i>5__46].RangeStunned > 0)
	IL_58b3: ldarg.0
	IL_58b4: ldfld class SecondaryTarget GamePlayer/'<PlayCard>d__194'::'<currentSecondaryTargets>5__36'
	IL_58b9: ldfld int32 SecondaryTarget::ExtraDamageIfStunned
	IL_58be: ldarg.0
	IL_58bf: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDamageIfStunned>5__24'
	IL_58c4: add

	IL_58c5: stloc.s 58
	IL_58c7: ldarg.0
	IL_58c8: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_58cd: ldarg.0
	IL_58ce: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_58d3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_58d8: ldfld int32 InGameEnemy::RangeStunned
	IL_58dd: ldc.i4.0
	IL_58de: ble.s IL_5908

	// 				num46 += <currentSecondaryTargets>5__36.ExtraDamageIfDistant + <bonusAltDamageIfDistant>5__25;
	IL_58e0: ldloc.s 58
	IL_58e2: ldarg.0
	IL_58e3: ldfld class SecondaryTarget GamePlayer/'<PlayCard>d__194'::'<currentSecondaryTargets>5__36'
	IL_58e8: ldfld int32 SecondaryTarget::ExtraDamageIfDistant
	IL_58ed: ldarg.0
	IL_58ee: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDamageIfDistant>5__25'
	IL_58f3: add
	IL_58f4: add
	IL_58f5: stloc.s 58
	// 				<healthBeforeAttack>5__44 = <currentSecondaryTargets>5__36.ExtraStunIfDistant;
	IL_58f7: ldarg.0
	IL_58f8: ldarg.0
	IL_58f9: ldfld class SecondaryTarget GamePlayer/'<PlayCard>d__194'::'<currentSecondaryTargets>5__36'
	IL_58fe: ldfld int32 SecondaryTarget::ExtraStunIfDistant
	IL_5903: stfld int32 GamePlayer/'<PlayCard>d__194'::'<healthBeforeAttack>5__44'

	// 			<sensitivityDamage>5__43 = ((selectedCard.CurrentAltDamage + <bonusAltDamage>5__23 + num46 > 0) ? <secondaryTargets>5__49[<i>5__46].CurrentDamageSensitivity : 0);
	IL_5908: ldarg.0
	IL_5909: ldarg.0
	IL_590a: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_590f: callvirt instance int32 InGameCard::get_CurrentAltDamage()
	IL_5914: ldarg.0
	IL_5915: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDamage>5__23'
	IL_591a: add
	IL_591b: ldloc.s 58
	IL_591d: add
	IL_591e: ldc.i4.0
	IL_591f: bgt.s IL_5924

	IL_5921: ldc.i4.0
	IL_5922: br.s IL_593a

	IL_5924: ldarg.0
	IL_5925: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_592a: ldarg.0
	IL_592b: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5930: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5935: ldfld int32 InGameEnemy::CurrentDamageSensitivity

	IL_593a: stfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	// 			if (!selectedCard.Model.Undodgeable && !<bonusUndodgeable>5__22 && !<currentSecondaryTargets>5__36.Undodgeable)
	IL_593f: ldarg.0
	IL_5940: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_5945: ldfld class Card InGameCard::Model
	IL_594a: ldfld bool Card::Undodgeable
	IL_594f: brtrue.s IL_59d0

	IL_5951: ldarg.0
	IL_5952: ldfld bool GamePlayer/'<PlayCard>d__194'::'<bonusUndodgeable>5__22'
	IL_5957: brtrue.s IL_59d0

	// 				<dodged>5__40[<i>5__46] = <secondaryTargets>5__49[<i>5__46].CurrentDodges > 0 && <secondaryTargets>5__49[<i>5__46].Stunned == 0 && <secondaryTargets>5__49[<i>5__46].Unaware == 0 && <currentSecondaryTargets>5__36.Targeting != SecondaryTargetTypes.AllEnemies;
	IL_5959: ldarg.0
	IL_595a: ldfld class SecondaryTarget GamePlayer/'<PlayCard>d__194'::'<currentSecondaryTargets>5__36'
	IL_595f: ldfld bool SecondaryTarget::Undodgeable
	IL_5964: brtrue.s IL_59d0

	IL_5966: ldarg.0
	IL_5967: ldfld bool[] GamePlayer/'<PlayCard>d__194'::'<dodged>5__40'
	IL_596c: ldarg.0
	IL_596d: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5972: ldarg.0
	IL_5973: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5978: ldarg.0
	IL_5979: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_597e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5983: ldfld int32 InGameEnemy::CurrentDodges
	IL_5988: ldc.i4.0
	IL_5989: ble.s IL_59ce

	IL_598b: ldarg.0
	IL_598c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5991: ldarg.0
	IL_5992: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5997: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_599c: ldfld int32 InGameEnemy::Stunned
	IL_59a1: brtrue.s IL_59ce

	IL_59a3: ldarg.0
	IL_59a4: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_59a9: ldarg.0
	IL_59aa: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_59af: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_59b4: ldfld int32 InGameEnemy::Unaware
	IL_59b9: brtrue.s IL_59ce

	IL_59bb: ldarg.0
	IL_59bc: ldfld class SecondaryTarget GamePlayer/'<PlayCard>d__194'::'<currentSecondaryTargets>5__36'
	IL_59c1: ldfld valuetype SecondaryTargetTypes SecondaryTarget::Targeting
	IL_59c6: ldc.i4.2
	IL_59c7: ceq
	IL_59c9: ldc.i4.0
	IL_59ca: ceq
	IL_59cc: br.s IL_59cf

	IL_59ce: ldc.i4.0

	IL_59cf: stelem.i1

	// 			if (!<dodged>5__40[<i>5__46])
	IL_59d0: ldarg.0
	IL_59d1: ldfld bool[] GamePlayer/'<PlayCard>d__194'::'<dodged>5__40'
	IL_59d6: ldarg.0
	IL_59d7: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_59dc: ldelem.u1
	IL_59dd: brtrue IL_63ee

	// 				if (<secondaryTargets>5__49[<i>5__46].Stunned == 0 && selectedCard.CurrentAltDamage + <bonusAltDamage>5__23 + num46 > 0)
	IL_59e2: ldarg.0
	IL_59e3: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_59e8: ldarg.0
	IL_59e9: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_59ee: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_59f3: ldfld int32 InGameEnemy::Stunned
	IL_59f8: brtrue.s IL_5a73

	IL_59fa: ldarg.0
	IL_59fb: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_5a00: callvirt instance int32 InGameCard::get_CurrentAltDamage()
	IL_5a05: ldarg.0
	IL_5a06: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDamage>5__23'
	IL_5a0b: add
	IL_5a0c: ldloc.s 58
	IL_5a0e: add
	IL_5a0f: ldc.i4.0
	IL_5a10: ble.s IL_5a73

	// 					if (selectedCard.CurrentAltStun + <bonusAltStun>5__26 == 0)
	IL_5a12: ldarg.0
	IL_5a13: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_5a18: callvirt instance int32 InGameCard::get_CurrentAltStun()
	IL_5a1d: ldarg.0
	IL_5a1e: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltStun>5__26'
	IL_5a23: add
	IL_5a24: brtrue.s IL_5a3f

	// 						<secondaryTargets>5__49[<i>5__46].Unaware = 0;
	IL_5a26: ldarg.0
	IL_5a27: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5a2c: ldarg.0
	IL_5a2d: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5a32: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5a37: ldc.i4.0
	IL_5a38: stfld int32 InGameEnemy::Unaware
	// 					else if (<secondaryTargets>5__49[<i>5__46].Model.StunImmune)
	IL_5a3d: br.s IL_5a73

	IL_5a3f: ldarg.0
	IL_5a40: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5a45: ldarg.0
	IL_5a46: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5a4b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5a50: ldfld class Enemy InGameEnemy::Model
	IL_5a55: ldfld bool Enemy::StunImmune
	IL_5a5a: brfalse.s IL_5a73

	// 						<secondaryTargets>5__49[<i>5__46].Unaware = 0;
	IL_5a5c: ldarg.0
	IL_5a5d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5a62: ldarg.0
	IL_5a63: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5a68: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5a6d: ldc.i4.0
	IL_5a6e: stfld int32 InGameEnemy::Unaware

	// 				if (selectedCard.CurrentAltDamage + <bonusAltDamage>5__23 + num46 + <sensitivityDamage>5__43 > <secondaryTargets>5__49[<i>5__46].CurrentArmor - (selectedCard.CurrentArmorPiercing + <bonusArmorPiercing>5__14))
	IL_5a73: ldarg.0
	IL_5a74: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_5a79: callvirt instance int32 InGameCard::get_CurrentAltDamage()
	IL_5a7e: ldarg.0
	IL_5a7f: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDamage>5__23'
	IL_5a84: add
	IL_5a85: ldloc.s 58
	IL_5a87: add
	IL_5a88: ldarg.0
	IL_5a89: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_5a8e: add
	IL_5a8f: ldarg.0
	IL_5a90: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5a95: ldarg.0
	IL_5a96: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5a9b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5aa0: ldfld int32 InGameEnemy::CurrentArmor
	IL_5aa5: ldarg.0
	IL_5aa6: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_5aab: callvirt instance int32 InGameCard::get_CurrentArmorPiercing()
	IL_5ab0: ldarg.0
	IL_5ab1: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusArmorPiercing>5__14'
	IL_5ab6: add
	IL_5ab7: sub
	IL_5ab8: ble IL_5bd9

	// 					<totalDmg>5__42[<i>5__46] = selectedCard.CurrentAltDamage + <bonusAltDamage>5__23 + num46 + <sensitivityDamage>5__43 - Mathf.Clamp(<secondaryTargets>5__49[<i>5__46].CurrentArmor - (selectedCard.CurrentArmorPiercing + <bonusArmorPiercing>5__14), 0, 1000);
	IL_5abd: ldarg.0
	IL_5abe: ldfld int32[] GamePlayer/'<PlayCard>d__194'::'<totalDmg>5__42'
	IL_5ac3: ldarg.0
	IL_5ac4: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5ac9: ldarg.0
	IL_5aca: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_5acf: callvirt instance int32 InGameCard::get_CurrentAltDamage()
	IL_5ad4: ldarg.0
	IL_5ad5: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDamage>5__23'
	IL_5ada: add
	IL_5adb: ldloc.s 58
	IL_5add: add
	IL_5ade: ldarg.0
	IL_5adf: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_5ae4: add
	IL_5ae5: ldarg.0
	IL_5ae6: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5aeb: ldarg.0
	IL_5aec: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5af1: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5af6: ldfld int32 InGameEnemy::CurrentArmor
	IL_5afb: ldarg.0
	IL_5afc: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_5b01: callvirt instance int32 InGameCard::get_CurrentArmorPiercing()
	IL_5b06: ldarg.0
	IL_5b07: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusArmorPiercing>5__14'
	IL_5b0c: add
	IL_5b0d: sub
	IL_5b0e: ldc.i4.0
	IL_5b0f: ldc.i4 1000
	IL_5b14: call int32 [UnityEngine.CoreModule]UnityEngine.Mathf::Clamp(int32, int32, int32)
	IL_5b19: sub
	IL_5b1a: stelem.i4
	// 					int currentHP = <secondaryTargets>5__49[<i>5__46].CurrentHP;
	IL_5b1b: ldarg.0
	IL_5b1c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5b21: ldarg.0
	IL_5b22: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5b27: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5b2c: ldfld int32 InGameEnemy::CurrentHP
	IL_5b31: stloc.s 60
	// 					<secondaryTargets>5__49[<i>5__46].CurrentHP -= selectedCard.CurrentAltDamage + <bonusAltDamage>5__23 + num46 + <sensitivityDamage>5__43 - Mathf.Clamp(<secondaryTargets>5__49[<i>5__46].CurrentArmor - (selectedCard.CurrentArmorPiercing + <bonusArmorPiercing>5__14), 0, 1000);
	IL_5b33: ldarg.0
	IL_5b34: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5b39: ldarg.0
	IL_5b3a: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5b3f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5b44: dup
	IL_5b45: ldfld int32 InGameEnemy::CurrentHP
	IL_5b4a: ldarg.0
	IL_5b4b: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_5b50: callvirt instance int32 InGameCard::get_CurrentAltDamage()
	IL_5b55: ldarg.0
	IL_5b56: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDamage>5__23'
	IL_5b5b: add
	IL_5b5c: ldloc.s 58
	IL_5b5e: add
	IL_5b5f: ldarg.0
	IL_5b60: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_5b65: add
	IL_5b66: ldarg.0
	IL_5b67: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5b6c: ldarg.0
	IL_5b6d: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5b72: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5b77: ldfld int32 InGameEnemy::CurrentArmor
	IL_5b7c: ldarg.0
	IL_5b7d: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_5b82: callvirt instance int32 InGameCard::get_CurrentArmorPiercing()
	IL_5b87: ldarg.0
	IL_5b88: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusArmorPiercing>5__14'
	IL_5b8d: add
	IL_5b8e: sub
	IL_5b8f: ldc.i4.0
	IL_5b90: ldc.i4 1000
	IL_5b95: call int32 [UnityEngine.CoreModule]UnityEngine.Mathf::Clamp(int32, int32, int32)
	IL_5b9a: sub
	IL_5b9b: sub
	IL_5b9c: stfld int32 InGameEnemy::CurrentHP
	// 					<>2__current = gamePlayer.StartCoroutine(gamePlayer.ApplyOnHealthChangeSpecials(<secondaryTargets>5__49[<i>5__46], currentHP));
	IL_5ba1: ldarg.0
	IL_5ba2: ldloc.1
	IL_5ba3: ldloc.1
	IL_5ba4: ldarg.0
	IL_5ba5: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5baa: ldarg.0
	IL_5bab: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5bb0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5bb5: ldloc.s 60
	IL_5bb7: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::ApplyOnHealthChangeSpecials(class InGameEnemy, int32)
	IL_5bbc: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_5bc1: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 					<>1__state = 20;
	IL_5bc6: ldarg.0
	IL_5bc7: ldc.i4.s 20
	IL_5bc9: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 					return true;
	IL_5bce: ldc.i4.1
	IL_5bcf: ret

	// 		<>1__state = -1;
	IL_5bd0: ldarg.0
	IL_5bd1: ldc.i4.m1
	IL_5bd2: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		goto IL_5be7;
	IL_5bd7: br.s IL_5be7

	// 				<totalDmg>5__42[<i>5__46] = 0;
	IL_5bd9: ldarg.0
	IL_5bda: ldfld int32[] GamePlayer/'<PlayCard>d__194'::'<totalDmg>5__42'
	IL_5bdf: ldarg.0
	IL_5be0: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5be5: ldc.i4.0
	IL_5be6: stelem.i4

	// 		if (!<secondaryTargets>5__49[<i>5__46].Model.StunImmune)
	IL_5be7: ldarg.0
	IL_5be8: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5bed: ldarg.0
	IL_5bee: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5bf3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5bf8: ldfld class Enemy InGameEnemy::Model
	IL_5bfd: ldfld bool Enemy::StunImmune
	IL_5c02: brtrue.s IL_5c3f

	// 			<secondaryTargets>5__49[<i>5__46].Stunned += selectedCard.CurrentAltStun + <bonusAltStun>5__26 + <healthBeforeAttack>5__44;
	IL_5c04: ldarg.0
	IL_5c05: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5c0a: ldarg.0
	IL_5c0b: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5c10: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5c15: dup
	IL_5c16: ldfld int32 InGameEnemy::Stunned
	IL_5c1b: ldarg.0
	IL_5c1c: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_5c21: callvirt instance int32 InGameCard::get_CurrentAltStun()
	IL_5c26: ldarg.0
	IL_5c27: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltStun>5__26'
	IL_5c2c: add
	IL_5c2d: ldarg.0
	IL_5c2e: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<healthBeforeAttack>5__44'
	IL_5c33: add
	IL_5c34: add
	IL_5c35: stfld int32 InGameEnemy::Stunned
	// 		else if ((bool)gamePlayer.TextPrefabs.EnemyStunned && selectedCard.CurrentAltStun + <bonusAltStun>5__26 + <healthBeforeAttack>5__44 > 0)
	IL_5c3a: br IL_5cdd

	IL_5c3f: ldloc.1
	IL_5c40: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_5c45: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_5c4a: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_5c4f: brfalse IL_5cdd

	IL_5c54: ldarg.0
	IL_5c55: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_5c5a: callvirt instance int32 InGameCard::get_CurrentAltStun()
	IL_5c5f: ldarg.0
	IL_5c60: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltStun>5__26'
	IL_5c65: add
	IL_5c66: ldarg.0
	IL_5c67: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<healthBeforeAttack>5__44'
	IL_5c6c: add
	IL_5c6d: ldc.i4.0
	IL_5c6e: ble.s IL_5cdd

	// 			gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Immune!", <secondaryTargets>5__49[<i>5__46].transform.position - new Vector3(0f, <secondaryTargets>5__49[<i>5__46].Graphics.Height / 1.5f, 0f)));
	IL_5c70: ldloc.1
	IL_5c71: ldloc.1
	IL_5c72: ldloc.1
	IL_5c73: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_5c78: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_5c7d: ldstr "Immune!"
	IL_5c82: ldarg.0
	IL_5c83: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5c88: ldarg.0
	IL_5c89: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5c8e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5c93: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_5c98: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_5c9d: ldc.r4 0.0
	IL_5ca2: ldarg.0
	IL_5ca3: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5ca8: ldarg.0
	IL_5ca9: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5cae: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5cb3: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_5cb8: callvirt instance float32 EnemyGraphics::get_Height()
	IL_5cbd: ldc.r4 1.5
	IL_5cc2: div
	IL_5cc3: ldc.r4 0.0
	IL_5cc8: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_5ccd: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_5cd2: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_5cd7: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_5cdc: pop

	// 		if (!<secondaryTargets>5__49[<i>5__46].Model.UnawareImmune)
	IL_5cdd: ldarg.0
	IL_5cde: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5ce3: ldarg.0
	IL_5ce4: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5ce9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5cee: ldfld class Enemy InGameEnemy::Model
	IL_5cf3: ldfld bool Enemy::UnawareImmune
	IL_5cf8: brtrue.s IL_5d65

	// 			<secondaryTargets>5__49[<i>5__46].Unaware += selectedCard.CurrentAltUnaware + <bonusAltUnaware>5__27;
	IL_5cfa: ldarg.0
	IL_5cfb: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5d00: ldarg.0
	IL_5d01: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5d06: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5d0b: dup
	IL_5d0c: ldfld int32 InGameEnemy::Unaware
	IL_5d11: ldarg.0
	IL_5d12: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_5d17: callvirt instance int32 InGameCard::get_CurrentAltUnaware()
	IL_5d1c: ldarg.0
	IL_5d1d: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltUnaware>5__27'
	IL_5d22: add
	IL_5d23: add
	IL_5d24: stfld int32 InGameEnemy::Unaware
	// 			<secondaryTargets>5__49[<i>5__46].Unaware = Mathf.Clamp(<secondaryTargets>5__49[<i>5__46].Unaware, 0, 10000);
	IL_5d29: ldarg.0
	IL_5d2a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5d2f: ldarg.0
	IL_5d30: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5d35: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5d3a: ldarg.0
	IL_5d3b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5d40: ldarg.0
	IL_5d41: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5d46: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5d4b: ldfld int32 InGameEnemy::Unaware
	IL_5d50: ldc.i4.0
	IL_5d51: ldc.i4 10000
	IL_5d56: call int32 [UnityEngine.CoreModule]UnityEngine.Mathf::Clamp(int32, int32, int32)
	IL_5d5b: stfld int32 InGameEnemy::Unaware
	// 		else if ((bool)gamePlayer.TextPrefabs.EnemyStunned && selectedCard.CurrentAltUnaware + <bonusAltUnaware>5__27 > 0)
	IL_5d60: br IL_5dfc

	IL_5d65: ldloc.1
	IL_5d66: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_5d6b: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_5d70: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_5d75: brfalse IL_5dfc

	IL_5d7a: ldarg.0
	IL_5d7b: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_5d80: callvirt instance int32 InGameCard::get_CurrentAltUnaware()
	IL_5d85: ldarg.0
	IL_5d86: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltUnaware>5__27'
	IL_5d8b: add
	IL_5d8c: ldc.i4.0
	IL_5d8d: ble.s IL_5dfc

	// 			gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Immune!", <secondaryTargets>5__49[<i>5__46].transform.position - new Vector3(0f, <secondaryTargets>5__49[<i>5__46].Graphics.Height / 1.5f, 0f)));
	IL_5d8f: ldloc.1
	IL_5d90: ldloc.1
	IL_5d91: ldloc.1
	IL_5d92: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_5d97: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_5d9c: ldstr "Immune!"
	IL_5da1: ldarg.0
	IL_5da2: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5da7: ldarg.0
	IL_5da8: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5dad: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5db2: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_5db7: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_5dbc: ldc.r4 0.0
	IL_5dc1: ldarg.0
	IL_5dc2: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5dc7: ldarg.0
	IL_5dc8: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5dcd: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5dd2: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_5dd7: callvirt instance float32 EnemyGraphics::get_Height()
	IL_5ddc: ldc.r4 1.5
	IL_5de1: div
	IL_5de2: ldc.r4 0.0
	IL_5de7: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_5dec: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_5df1: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_5df6: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_5dfb: pop

	// 		if (<secondaryTargets>5__49[<i>5__46].RangeStunned + selectedCard.CurrentAltDistance + <bonusAltDistance>5__28 >= 0)
	IL_5dfc: ldarg.0
	IL_5dfd: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5e02: ldarg.0
	IL_5e03: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5e08: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5e0d: ldfld int32 InGameEnemy::RangeStunned
	IL_5e12: ldarg.0
	IL_5e13: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_5e18: callvirt instance int32 InGameCard::get_CurrentAltDistance()
	IL_5e1d: add
	IL_5e1e: ldarg.0
	IL_5e1f: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDistance>5__28'
	IL_5e24: add
	IL_5e25: ldc.i4.0
	IL_5e26: blt.s IL_5e59

	// 			<secondaryTargets>5__49[<i>5__46].RangeStunned += selectedCard.CurrentAltDistance + <bonusAltDistance>5__28;
	IL_5e28: ldarg.0
	IL_5e29: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5e2e: ldarg.0
	IL_5e2f: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5e34: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5e39: dup
	IL_5e3a: ldfld int32 InGameEnemy::RangeStunned
	IL_5e3f: ldarg.0
	IL_5e40: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_5e45: callvirt instance int32 InGameCard::get_CurrentAltDistance()
	IL_5e4a: ldarg.0
	IL_5e4b: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusAltDistance>5__28'
	IL_5e50: add
	IL_5e51: add
	IL_5e52: stfld int32 InGameEnemy::RangeStunned
	// 			<secondaryTargets>5__49[<i>5__46].RangeStunned = 0;
	IL_5e57: br.s IL_5e70

	IL_5e59: ldarg.0
	IL_5e5a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5e5f: ldarg.0
	IL_5e60: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5e65: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5e6a: ldc.i4.0
	IL_5e6b: stfld int32 InGameEnemy::RangeStunned

	// 		if ((!<cardIsRanged>5__8 || selectedCard.Model.RangedAttackIsMelee) && <secondaryTargets>5__49[<i>5__46].CurrentDamageOnContact != 0 && !<cardHasNoContact>5__9 && !<currentSecondaryTargets>5__36.NoContact)
	IL_5e70: ldarg.0
	IL_5e71: ldfld bool GamePlayer/'<PlayCard>d__194'::'<cardIsRanged>5__8'
	IL_5e76: brfalse.s IL_5e8d

	IL_5e78: ldarg.0
	IL_5e79: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_5e7e: ldfld class Card InGameCard::Model
	IL_5e83: ldfld bool Card::RangedAttackIsMelee
	IL_5e88: brfalse IL_5f61

	// (no C# code)
	IL_5e8d: ldarg.0
	IL_5e8e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5e93: ldarg.0
	IL_5e94: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5e99: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5e9e: ldfld int32 InGameEnemy::CurrentDamageOnContact
	IL_5ea3: brfalse IL_5f61

	IL_5ea8: ldarg.0
	IL_5ea9: ldfld bool GamePlayer/'<PlayCard>d__194'::'<cardHasNoContact>5__9'
	IL_5eae: brtrue IL_5f61

	// 			gamePlayer.Stats.CurrentHP -= <secondaryTargets>5__49[<i>5__46].CurrentDamageOnContact;
	IL_5eb3: ldarg.0
	IL_5eb4: ldfld class SecondaryTarget GamePlayer/'<PlayCard>d__194'::'<currentSecondaryTargets>5__36'
	IL_5eb9: ldfld bool SecondaryTarget::NoContact
	IL_5ebe: brtrue IL_5f61

	IL_5ec3: ldloc.1
	IL_5ec4: ldfld class PlayerStats GamePlayer::Stats
	IL_5ec9: dup
	IL_5eca: ldfld int32 PlayerStats::CurrentHP
	IL_5ecf: ldarg.0
	IL_5ed0: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5ed5: ldarg.0
	IL_5ed6: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5edb: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5ee0: ldfld int32 InGameEnemy::CurrentDamageOnContact
	IL_5ee5: sub
	IL_5ee6: stfld int32 PlayerStats::CurrentHP
	// 			gamePlayer.StartCoroutine(gamePlayer.PlayHealthChangeFeedback(<secondaryTargets>5__49[<i>5__46].CurrentDamageOnContact, positive: false, 0, noCard: false, <secondaryTargets>5__49[<i>5__46].transform.position - Vector3.up * <secondaryTargets>5__49[<i>5__46].Graphics.Height, gamePlayer.Stats.CurrentHP));
	IL_5eeb: ldloc.1
	IL_5eec: ldloc.1
	IL_5eed: ldarg.0
	IL_5eee: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5ef3: ldarg.0
	IL_5ef4: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5ef9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5efe: ldfld int32 InGameEnemy::CurrentDamageOnContact
	IL_5f03: ldc.i4.0
	IL_5f04: ldc.i4.0
	IL_5f05: ldc.i4.0
	IL_5f06: ldarg.0
	IL_5f07: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5f0c: ldarg.0
	IL_5f0d: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5f12: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5f17: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_5f1c: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_5f21: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_up()
	IL_5f26: ldarg.0
	IL_5f27: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5f2c: ldarg.0
	IL_5f2d: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5f32: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5f37: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_5f3c: callvirt instance float32 EnemyGraphics::get_Height()
	IL_5f41: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Multiply(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_5f46: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_5f4b: ldloc.1
	IL_5f4c: ldfld class PlayerStats GamePlayer::Stats
	IL_5f51: ldfld int32 PlayerStats::CurrentHP
	IL_5f56: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayHealthChangeFeedback(int32, bool, int32, bool, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, int32)
	IL_5f5b: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_5f60: pop

	// 		if (<secondaryEnemyEffects>5__34.Count > 0)
	IL_5f61: ldarg.0
	IL_5f62: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<secondaryEnemyEffects>5__34'
	IL_5f67: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::get_Count()
	IL_5f6c: ldc.i4.0
	IL_5f6d: ble IL_640c

	// 			<displayedMessages>5__47 = 0;
	IL_5f72: ldarg.0
	IL_5f73: ldc.i4.0
	IL_5f74: stfld int32 GamePlayer/'<PlayCard>d__194'::'<displayedMessages>5__47'
	// 			<j>5__48 = 0;
	IL_5f79: ldarg.0
	IL_5f7a: ldc.i4.0
	IL_5f7b: stfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'
	// 			goto IL_63d6;
	IL_5f80: br IL_63d6

	// 			if (Random.Range(0, 100) < <secondaryEnemyEffects>5__34[<j>5__48].ChanceToTrigger)
	IL_5f85: ldc.i4.0
	IL_5f86: ldc.i4.s 100
	IL_5f88: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
	IL_5f8d: ldarg.0
	IL_5f8e: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<secondaryEnemyEffects>5__34'
	IL_5f93: ldarg.0
	IL_5f94: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'
	IL_5f99: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::get_Item(int32)
	IL_5f9e: ldfld int32 EnemyEffect::ChanceToTrigger
	IL_5fa3: bge IL_63c4

	// 				if (<secondaryTargets>5__49[<i>5__46].Model.Immune(<secondaryEnemyEffects>5__34[<j>5__48].EffectType))
	IL_5fa8: ldarg.0
	IL_5fa9: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5fae: ldarg.0
	IL_5faf: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5fb4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5fb9: ldfld class Enemy InGameEnemy::Model
	IL_5fbe: ldarg.0
	IL_5fbf: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<secondaryEnemyEffects>5__34'
	IL_5fc4: ldarg.0
	IL_5fc5: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'
	IL_5fca: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::get_Item(int32)
	IL_5fcf: ldfld class CardCastingType EnemyEffect::EffectType
	IL_5fd4: callvirt instance bool Enemy::Immune(class CardCastingType)
	IL_5fd9: brfalse.s IL_604d

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Immune!", <secondaryTargets>5__49[<i>5__46].transform.position - new Vector3(0f, <secondaryTargets>5__49[<i>5__46].Graphics.Height / 1.5f, 0f)));
	IL_5fdb: ldloc.1
	IL_5fdc: ldloc.1
	IL_5fdd: ldloc.1
	IL_5fde: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_5fe3: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_5fe8: ldstr "Immune!"
	IL_5fed: ldarg.0
	IL_5fee: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_5ff3: ldarg.0
	IL_5ff4: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_5ff9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5ffe: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_6003: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_6008: ldc.r4 0.0
	IL_600d: ldarg.0
	IL_600e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6013: ldarg.0
	IL_6014: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6019: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_601e: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_6023: callvirt instance float32 EnemyGraphics::get_Height()
	IL_6028: ldc.r4 1.5
	IL_602d: div
	IL_602e: ldc.r4 0.0
	IL_6033: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_6038: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_603d: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_6042: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_6047: pop
	// 					if (<secondaryEnemyEffects>5__34[<j>5__48].Duration > 0)
	IL_6048: br IL_63c4

	IL_604d: ldarg.0
	IL_604e: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<secondaryEnemyEffects>5__34'
	IL_6053: ldarg.0
	IL_6054: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'
	IL_6059: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::get_Item(int32)
	IL_605e: ldfld int32 EnemyEffect::Duration
	IL_6063: ldc.i4.0
	IL_6064: ble.s IL_60a3

	// 						<secondaryTargets>5__49[<i>5__46].AddEffect(<secondaryEnemyEffects>5__34[<j>5__48], <secondaryEnemyEffects>5__34[<j>5__48].EffectName);
	IL_6066: ldarg.0
	IL_6067: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_606c: ldarg.0
	IL_606d: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6072: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6077: ldarg.0
	IL_6078: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<secondaryEnemyEffects>5__34'
	IL_607d: ldarg.0
	IL_607e: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'
	IL_6083: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::get_Item(int32)
	IL_6088: ldarg.0
	IL_6089: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<secondaryEnemyEffects>5__34'
	IL_608e: ldarg.0
	IL_608f: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'
	IL_6094: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::get_Item(int32)
	IL_6099: ldfld string EnemyEffect::EffectName
	IL_609e: callvirt instance void InGameEnemy::AddEffect(class EnemyEffect, string)

	// 					if ((bool)gamePlayer.TextPrefabs.EnemySpecial)
	IL_60a3: ldloc.1
	IL_60a4: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_60a9: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_60ae: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_60b3: brfalse IL_6145

	// 						gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, <secondaryEnemyEffects>5__34[<j>5__48].InGameName, <secondaryTargets>5__49[<i>5__46].transform.position - new Vector3(0f, <secondaryTargets>5__49[<i>5__46].Graphics.Height / 1.5f + gamePlayer.effectsTextYOffset * (float)<displayedMessages>5__47, 0f)));
	IL_60b8: ldloc.1
	IL_60b9: ldloc.1
	IL_60ba: ldloc.1
	IL_60bb: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_60c0: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_60c5: ldarg.0
	IL_60c6: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<secondaryEnemyEffects>5__34'
	IL_60cb: ldarg.0
	IL_60cc: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'
	IL_60d1: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::get_Item(int32)
	IL_60d6: ldfld string EnemyEffect::InGameName
	IL_60db: ldarg.0
	IL_60dc: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_60e1: ldarg.0
	IL_60e2: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_60e7: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_60ec: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_60f1: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_60f6: ldc.r4 0.0
	IL_60fb: ldarg.0
	IL_60fc: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6101: ldarg.0
	IL_6102: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6107: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_610c: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_6111: callvirt instance float32 EnemyGraphics::get_Height()
	IL_6116: ldc.r4 1.5
	IL_611b: div
	IL_611c: ldloc.1
	IL_611d: ldfld float32 GamePlayer::effectsTextYOffset
	IL_6122: ldarg.0
	IL_6123: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<displayedMessages>5__47'
	IL_6128: conv.r4
	IL_6129: mul
	IL_612a: add
	IL_612b: ldc.r4 0.0
	IL_6130: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_6135: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_613a: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_613f: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_6144: pop

	// 					<displayedMessages>5__47++;
	IL_6145: ldarg.0
	IL_6146: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<displayedMessages>5__47'
	IL_614b: stloc.s 35
	// 					if (<secondaryEnemyEffects>5__34[<j>5__48].DirectDamage != 0)
	IL_614d: ldarg.0
	IL_614e: ldloc.s 35
	IL_6150: ldc.i4.1
	IL_6151: add
	IL_6152: stfld int32 GamePlayer/'<PlayCard>d__194'::'<displayedMessages>5__47'
	IL_6157: ldarg.0
	IL_6158: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<secondaryEnemyEffects>5__34'
	IL_615d: ldarg.0
	IL_615e: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'
	IL_6163: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::get_Item(int32)
	IL_6168: ldfld int32 EnemyEffect::DirectDamage
	IL_616d: brfalse IL_63c4

	// 						int num71 = Random.Range(0, 100);
	IL_6172: ldc.i4.0
	IL_6173: ldc.i4.s 100
	IL_6175: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
	// 						int currentHP4 = <secondaryTargets>5__49[<i>5__46].CurrentHP;
	IL_617a: ldarg.0
	IL_617b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6180: ldarg.0
	IL_6181: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6186: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_618b: ldfld int32 InGameEnemy::CurrentHP
	IL_6190: stloc.s 61
	// 						if (num71 < <secondaryEnemyEffects>5__34[<j>5__48].ChanceToCrit)
	IL_6192: ldarg.0
	IL_6193: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<secondaryEnemyEffects>5__34'
	IL_6198: ldarg.0
	IL_6199: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'
	IL_619e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::get_Item(int32)
	IL_61a3: ldfld int32 EnemyEffect::ChanceToCrit
	IL_61a8: bge IL_62bd

	// 							<secondaryTargets>5__49[<i>5__46].CurrentHP -= <secondaryEnemyEffects>5__34[<j>5__48].DirectDamage * 2 + ((<sensitivityDamage>5__43 == 0) ? <secondaryTargets>5__49[<i>5__46].CurrentDamageSensitivity : 0);
	IL_61ad: ldarg.0
	IL_61ae: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_61b3: ldarg.0
	IL_61b4: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_61b9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_61be: dup
	IL_61bf: ldfld int32 InGameEnemy::CurrentHP
	IL_61c4: ldarg.0
	IL_61c5: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<secondaryEnemyEffects>5__34'
	IL_61ca: ldarg.0
	IL_61cb: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'
	IL_61d0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::get_Item(int32)
	IL_61d5: ldfld int32 EnemyEffect::DirectDamage
	IL_61da: ldc.i4.2
	IL_61db: mul
	IL_61dc: ldarg.0
	IL_61dd: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_61e2: brfalse.s IL_61e7

	IL_61e4: ldc.i4.0
	IL_61e5: br.s IL_61fd

	IL_61e7: ldarg.0
	IL_61e8: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_61ed: ldarg.0
	IL_61ee: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_61f3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_61f8: ldfld int32 InGameEnemy::CurrentDamageSensitivity

	IL_61fd: add
	IL_61fe: sub
	IL_61ff: stfld int32 InGameEnemy::CurrentHP
	// 							<totalDmg>5__42[<i>5__46] += <secondaryEnemyEffects>5__34[<j>5__48].DirectDamage * 2 + ((<sensitivityDamage>5__43 == 0) ? <secondaryTargets>5__49[<i>5__46].CurrentDamageSensitivity : 0);
	IL_6204: ldarg.0
	IL_6205: ldfld int32[] GamePlayer/'<PlayCard>d__194'::'<totalDmg>5__42'
	IL_620a: ldarg.0
	IL_620b: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6210: ldelema [netstandard]System.Int32
	IL_6215: dup
	IL_6216: ldind.i4
	IL_6217: ldarg.0
	IL_6218: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<secondaryEnemyEffects>5__34'
	IL_621d: ldarg.0
	IL_621e: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'
	IL_6223: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::get_Item(int32)
	IL_6228: ldfld int32 EnemyEffect::DirectDamage
	IL_622d: ldc.i4.2
	IL_622e: mul
	IL_622f: ldarg.0
	IL_6230: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_6235: brfalse.s IL_623a

	IL_6237: ldc.i4.0
	IL_6238: br.s IL_6250

	IL_623a: ldarg.0
	IL_623b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6240: ldarg.0
	IL_6241: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6246: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_624b: ldfld int32 InGameEnemy::CurrentDamageSensitivity

	IL_6250: add
	IL_6251: add
	IL_6252: stind.i4
	// 							if (<secondaryTargets>5__49[<i>5__46].Stunned == 0)
	IL_6253: ldarg.0
	IL_6254: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6259: ldarg.0
	IL_625a: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_625f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6264: ldfld int32 InGameEnemy::Stunned
	IL_6269: brtrue.s IL_6282

	// 								<secondaryTargets>5__49[<i>5__46].Unaware = 0;
	IL_626b: ldarg.0
	IL_626c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6271: ldarg.0
	IL_6272: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6277: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_627c: ldc.i4.0
	IL_627d: stfld int32 InGameEnemy::Unaware

	// 							<>2__current = gamePlayer.StartCoroutine(gamePlayer.ApplyOnHealthChangeSpecials(<secondaryTargets>5__49[<i>5__46], currentHP4));
	IL_6282: ldarg.0
	IL_6283: ldloc.1
	IL_6284: ldloc.1
	IL_6285: ldarg.0
	IL_6286: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_628b: ldarg.0
	IL_628c: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6291: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6296: ldloc.s 61
	IL_6298: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::ApplyOnHealthChangeSpecials(class InGameEnemy, int32)
	IL_629d: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_62a2: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 							<>1__state = 21;
	IL_62a7: ldarg.0
	IL_62a8: ldc.i4.s 21
	IL_62aa: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 							return true;
	IL_62af: ldc.i4.1
	IL_62b0: ret

	// 		<>1__state = -1;
	IL_62b1: ldarg.0
	IL_62b2: ldc.i4.m1
	IL_62b3: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		goto IL_63c4;
	IL_62b8: br IL_63c4

	// 						<secondaryTargets>5__49[<i>5__46].CurrentHP -= <secondaryEnemyEffects>5__34[<j>5__48].DirectDamage + ((<sensitivityDamage>5__43 == 0) ? <secondaryTargets>5__49[<i>5__46].CurrentDamageSensitivity : 0);
	IL_62bd: ldarg.0
	IL_62be: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_62c3: ldarg.0
	IL_62c4: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_62c9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_62ce: dup
	IL_62cf: ldfld int32 InGameEnemy::CurrentHP
	IL_62d4: ldarg.0
	IL_62d5: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<secondaryEnemyEffects>5__34'
	IL_62da: ldarg.0
	IL_62db: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'
	IL_62e0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::get_Item(int32)
	IL_62e5: ldfld int32 EnemyEffect::DirectDamage
	IL_62ea: ldarg.0
	IL_62eb: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_62f0: brfalse.s IL_62f5

	IL_62f2: ldc.i4.0
	IL_62f3: br.s IL_630b

	IL_62f5: ldarg.0
	IL_62f6: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_62fb: ldarg.0
	IL_62fc: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6301: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6306: ldfld int32 InGameEnemy::CurrentDamageSensitivity

	IL_630b: add
	IL_630c: sub
	IL_630d: stfld int32 InGameEnemy::CurrentHP
	// 						<totalDmg>5__42[<i>5__46] += <secondaryEnemyEffects>5__34[<j>5__48].DirectDamage + ((<sensitivityDamage>5__43 == 0) ? <secondaryTargets>5__49[<i>5__46].CurrentDamageSensitivity : 0);
	IL_6312: ldarg.0
	IL_6313: ldfld int32[] GamePlayer/'<PlayCard>d__194'::'<totalDmg>5__42'
	IL_6318: ldarg.0
	IL_6319: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_631e: ldelema [netstandard]System.Int32
	IL_6323: dup
	IL_6324: ldind.i4
	IL_6325: ldarg.0
	IL_6326: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<secondaryEnemyEffects>5__34'
	IL_632b: ldarg.0
	IL_632c: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'
	IL_6331: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::get_Item(int32)
	IL_6336: ldfld int32 EnemyEffect::DirectDamage
	IL_633b: ldarg.0
	IL_633c: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_6341: brfalse.s IL_6346

	IL_6343: ldc.i4.0
	IL_6344: br.s IL_635c

	IL_6346: ldarg.0
	IL_6347: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_634c: ldarg.0
	IL_634d: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6352: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6357: ldfld int32 InGameEnemy::CurrentDamageSensitivity

	IL_635c: add
	IL_635d: add
	IL_635e: stind.i4
	// 						if (<secondaryTargets>5__49[<i>5__46].Stunned == 0)
	IL_635f: ldarg.0
	IL_6360: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6365: ldarg.0
	IL_6366: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_636b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6370: ldfld int32 InGameEnemy::Stunned
	IL_6375: brtrue.s IL_638e

	// 							<secondaryTargets>5__49[<i>5__46].Unaware = 0;
	IL_6377: ldarg.0
	IL_6378: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_637d: ldarg.0
	IL_637e: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6383: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6388: ldc.i4.0
	IL_6389: stfld int32 InGameEnemy::Unaware

	// 						<>2__current = gamePlayer.StartCoroutine(gamePlayer.ApplyOnHealthChangeSpecials(<secondaryTargets>5__49[<i>5__46], currentHP4));
	IL_638e: ldarg.0
	IL_638f: ldloc.1
	IL_6390: ldloc.1
	IL_6391: ldarg.0
	IL_6392: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6397: ldarg.0
	IL_6398: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_639d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_63a2: ldloc.s 61
	IL_63a4: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::ApplyOnHealthChangeSpecials(class InGameEnemy, int32)
	IL_63a9: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_63ae: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 						<>1__state = 22;
	IL_63b3: ldarg.0
	IL_63b4: ldc.i4.s 22
	IL_63b6: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 						return true;
	IL_63bb: ldc.i4.1
	IL_63bc: ret

	// 		<>1__state = -1;
	IL_63bd: ldarg.0
	IL_63be: ldc.i4.m1
	IL_63bf: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'

	// 		<j>5__48++;
	IL_63c4: ldarg.0
	IL_63c5: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'
	IL_63ca: stloc.s 35
	// 		if (<j>5__48 < <secondaryEnemyEffects>5__34.Count)
	IL_63cc: ldarg.0
	IL_63cd: ldloc.s 35
	IL_63cf: ldc.i4.1
	IL_63d0: add
	IL_63d1: stfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'

	IL_63d6: ldarg.0
	IL_63d7: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<j>5__48'
	IL_63dc: ldarg.0
	IL_63dd: ldfld class [netstandard]System.Collections.Generic.List`1<class EnemyEffect> GamePlayer/'<PlayCard>d__194'::'<secondaryEnemyEffects>5__34'
	IL_63e2: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class EnemyEffect>::get_Count()
	IL_63e7: blt IL_5f85

	// 		goto IL_640c;
	IL_63ec: br.s IL_640c

	// 			<secondaryTargets>5__49[<i>5__46].CurrentDodges--;
	IL_63ee: ldarg.0
	IL_63ef: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_63f4: ldarg.0
	IL_63f5: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_63fa: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_63ff: dup
	IL_6400: ldfld int32 InGameEnemy::CurrentDodges
	IL_6405: ldc.i4.1
	IL_6406: sub
	IL_6407: stfld int32 InGameEnemy::CurrentDodges

	// 		if (<secondaryTargets>5__49[<i>5__46].CurrentHP < 0)
	IL_640c: ldarg.0
	IL_640d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6412: ldarg.0
	IL_6413: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6418: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_641d: ldfld int32 InGameEnemy::CurrentHP
	IL_6422: ldc.i4.0
	IL_6423: bge IL_64ad

	// 			<secondaryTargets>5__49[<i>5__46].CurrentHP = 0;
	IL_6428: ldarg.0
	IL_6429: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_642e: ldarg.0
	IL_642f: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6434: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6439: ldc.i4.0
	IL_643a: stfld int32 InGameEnemy::CurrentHP
	// 			if (<secondaryTargets>5__49[<i>5__46].CurrentHP < 0)
	IL_643f: ldarg.0
	IL_6440: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6445: ldarg.0
	IL_6446: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_644b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6450: ldfld int32 InGameEnemy::CurrentHP
	IL_6455: ldc.i4.0
	IL_6456: bge.s IL_64ad

	// 				<secondaryTargets>5__49[<i>5__46].CurrentHP = 0;
	IL_6458: ldarg.0
	IL_6459: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_645e: ldarg.0
	IL_645f: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6464: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6469: ldc.i4.0
	IL_646a: stfld int32 InGameEnemy::CurrentHP
	// 				if (<secondaryTargets>5__49[<i>5__46].Model == gamePlayer.NymphEnemy && <extraStun>5__41 > 0)
	IL_646f: ldarg.0
	IL_6470: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6475: ldarg.0
	IL_6476: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_647b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6480: ldfld class Enemy InGameEnemy::Model
	IL_6485: ldloc.1
	IL_6486: ldfld class Enemy GamePlayer::NymphEnemy
	IL_648b: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_6490: brfalse.s IL_64ad

	IL_6492: ldarg.0
	IL_6493: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_6498: ldc.i4.0
	IL_6499: ble.s IL_64ad

	// 					GameVarManager.ChangeVarValue(gamePlayer.NymphDeathCount.VarID, 1, updateEffects: false);
	IL_649b: ldloc.1
	IL_649c: ldfld class GameVar GamePlayer::NymphDeathCount
	IL_64a1: ldfld string GameVar::VarID
	IL_64a6: ldc.i4.1
	IL_64a7: ldc.i4.0
	IL_64a8: call void GameVarManager::ChangeVarValue(string, int32, bool)

	// 		<i>5__46++;
	IL_64ad: ldarg.0
	IL_64ae: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_64b3: stloc.s 35
	// 		if (<i>5__46 < <secondaryTargets>5__49.Count)
	IL_64b5: ldarg.0
	IL_64b6: ldloc.s 35
	IL_64b8: ldc.i4.1
	IL_64b9: add
	IL_64ba: stfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'

	IL_64bf: ldarg.0
	IL_64c0: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_64c5: ldarg.0
	IL_64c6: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_64cb: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_64d0: blt IL_5854

	// 		if ((bool)<currentSecondaryTargets>5__36.CustomSound && (bool)gamePlayer.SoundObjects.UseCard)
	IL_64d5: ldarg.0
	IL_64d6: ldfld class SecondaryTarget GamePlayer/'<PlayCard>d__194'::'<currentSecondaryTargets>5__36'
	IL_64db: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioClip SecondaryTarget::CustomSound
	IL_64e0: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_64e5: brfalse.s IL_6514

	IL_64e7: ldloc.1
	IL_64e8: ldfld class GameSounds GamePlayer::SoundObjects
	IL_64ed: ldfld class RandomSoundPlay GameSounds::UseCard
	IL_64f2: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_64f7: brfalse.s IL_6514

	// 			gamePlayer.SoundObjects.UseCard.PlaySound(<currentSecondaryTargets>5__36.CustomSound);
	IL_64f9: ldloc.1
	IL_64fa: ldfld class GameSounds GamePlayer::SoundObjects
	IL_64ff: ldfld class RandomSoundPlay GameSounds::UseCard
	IL_6504: ldarg.0
	IL_6505: ldfld class SecondaryTarget GamePlayer/'<PlayCard>d__194'::'<currentSecondaryTargets>5__36'
	IL_650a: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioClip SecondaryTarget::CustomSound
	IL_650f: callvirt instance void RandomSoundPlay::PlaySound(class [UnityEngine.AudioModule]UnityEngine.AudioClip)

	// 		if ((bool)<currentSecondaryTargets>5__36.CustomAnimation)
	IL_6514: ldarg.0
	IL_6515: ldfld class SecondaryTarget GamePlayer/'<PlayCard>d__194'::'<currentSecondaryTargets>5__36'
	IL_651a: ldfld class AnimatedEffect SecondaryTarget::CustomAnimation
	IL_651f: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_6524: brfalse IL_65e6

	// 			bool flag6 = false;
	IL_6529: ldc.i4.0
	IL_652a: stloc.s 62
	// 			for (int num47 = 0; num47 < <secondaryTargets>5__49.Count; num47++)
	IL_652c: ldc.i4.0
	IL_652d: stloc.s 63
	// 				if (!<dodged>5__40[num47])
	IL_652f: br.s IL_6574
	// loop start (head: IL_6574)
		IL_6531: ldarg.0
		IL_6532: ldfld bool[] GamePlayer/'<PlayCard>d__194'::'<dodged>5__40'
		IL_6537: ldloc.s 63
		IL_6539: ldelem.u1
		IL_653a: brtrue.s IL_656e

		// 					gamePlayer.StartCoroutine(gamePlayer.PlayAnim(<currentSecondaryTargets>5__36.CustomAnimation, <secondaryTargets>5__49[num47].Graphics.AnimEffectPos));
		IL_653c: ldloc.1
		IL_653d: ldloc.1
		IL_653e: ldarg.0
		IL_653f: ldfld class SecondaryTarget GamePlayer/'<PlayCard>d__194'::'<currentSecondaryTargets>5__36'
		IL_6544: ldfld class AnimatedEffect SecondaryTarget::CustomAnimation
		IL_6549: ldarg.0
		IL_654a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
		IL_654f: ldloc.s 63
		IL_6551: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_6556: ldfld class EnemyGraphics InGameEnemy::Graphics
		IL_655b: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 EnemyGraphics::get_AnimEffectPos()
		IL_6560: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayAnim(class AnimatedEffect, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
		IL_6565: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
		IL_656a: pop
		// 					flag6 = true;
		IL_656b: ldc.i4.1
		IL_656c: stloc.s 62

		// 			for (int num47 = 0; num47 < <secondaryTargets>5__49.Count; num47++)
		IL_656e: ldloc.s 63
		IL_6570: ldc.i4.1
		IL_6571: add
		IL_6572: stloc.s 63

		// 			for (int num47 = 0; num47 < <secondaryTargets>5__49.Count; num47++)
		IL_6574: ldloc.s 63
		IL_6576: ldarg.0
		IL_6577: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
		IL_657c: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
		IL_6581: blt.s IL_6531
	// end loop

	// 			if (flag6)
	IL_6583: ldloc.s 62
	IL_6585: brfalse.s IL_65ae

	// 				<>2__current = new WaitForSeconds(gamePlayer.CardTravellingTime);
	IL_6587: ldarg.0
	IL_6588: ldloc.1
	IL_6589: ldfld float32 GamePlayer::CardTravellingTime
	IL_658e: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_6593: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 				<>1__state = 23;
	IL_6598: ldarg.0
	IL_6599: ldc.i4.s 23
	IL_659b: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 				return true;
	IL_65a0: ldc.i4.1
	IL_65a1: ret

	// 		<>1__state = -1;
	IL_65a2: ldarg.0
	IL_65a3: ldc.i4.m1
	IL_65a4: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		goto IL_66a3;
	IL_65a9: br IL_66a3

	// 			if (gamePlayer.draggedOnEnemy)
	IL_65ae: ldloc.1
	IL_65af: ldfld bool GamePlayer::draggedOnEnemy
	IL_65b4: brfalse IL_66a3

	// 				<>2__current = new WaitForSeconds(gamePlayer.CardTravellingTime / 2f);
	IL_65b9: ldarg.0
	IL_65ba: ldloc.1
	IL_65bb: ldfld float32 GamePlayer::CardTravellingTime
	IL_65c0: ldc.r4 2
	IL_65c5: div
	IL_65c6: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_65cb: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 				<>1__state = 24;
	IL_65d0: ldarg.0
	IL_65d1: ldc.i4.s 24
	IL_65d3: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 				return true;
	IL_65d8: ldc.i4.1
	IL_65d9: ret

	// 		<>1__state = -1;
	IL_65da: ldarg.0
	IL_65db: ldc.i4.m1
	IL_65dc: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		goto IL_66a3;
	IL_65e1: br IL_66a3

	// 		else if ((bool)<currentAnimation>5__6)
	IL_65e6: ldarg.0
	IL_65e7: ldfld class AnimatedEffect GamePlayer/'<PlayCard>d__194'::'<currentAnimation>5__6'
	IL_65ec: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_65f1: brfalse IL_66a3

	// 			bool flag7 = false;
	IL_65f6: ldc.i4.0
	IL_65f7: stloc.s 64
	// 			for (int num48 = 0; num48 < <secondaryTargets>5__49.Count; num48++)
	IL_65f9: ldc.i4.0
	IL_65fa: stloc.s 65
	// 				if (!<dodged>5__40[num48])
	IL_65fc: br.s IL_663c
	// loop start (head: IL_663c)
		IL_65fe: ldarg.0
		IL_65ff: ldfld bool[] GamePlayer/'<PlayCard>d__194'::'<dodged>5__40'
		IL_6604: ldloc.s 65
		IL_6606: ldelem.u1
		IL_6607: brtrue.s IL_6636

		// 					gamePlayer.StartCoroutine(gamePlayer.PlayAnim(<currentAnimation>5__6, <secondaryTargets>5__49[num48].Graphics.AnimEffectPos));
		IL_6609: ldloc.1
		IL_660a: ldloc.1
		IL_660b: ldarg.0
		IL_660c: ldfld class AnimatedEffect GamePlayer/'<PlayCard>d__194'::'<currentAnimation>5__6'
		IL_6611: ldarg.0
		IL_6612: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
		IL_6617: ldloc.s 65
		IL_6619: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_661e: ldfld class EnemyGraphics InGameEnemy::Graphics
		IL_6623: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 EnemyGraphics::get_AnimEffectPos()
		IL_6628: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayAnim(class AnimatedEffect, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
		IL_662d: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
		IL_6632: pop
		// 					flag7 = true;
		IL_6633: ldc.i4.1
		IL_6634: stloc.s 64

		// 			for (int num48 = 0; num48 < <secondaryTargets>5__49.Count; num48++)
		IL_6636: ldloc.s 65
		IL_6638: ldc.i4.1
		IL_6639: add
		IL_663a: stloc.s 65

		// 			for (int num48 = 0; num48 < <secondaryTargets>5__49.Count; num48++)
		IL_663c: ldloc.s 65
		IL_663e: ldarg.0
		IL_663f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
		IL_6644: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
		IL_6649: blt.s IL_65fe
	// end loop

	// 			if (flag7)
	IL_664b: ldloc.s 64
	IL_664d: brfalse.s IL_6673

	// 				<>2__current = new WaitForSeconds(gamePlayer.CardTravellingTime);
	IL_664f: ldarg.0
	IL_6650: ldloc.1
	IL_6651: ldfld float32 GamePlayer::CardTravellingTime
	IL_6656: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_665b: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 				<>1__state = 25;
	IL_6660: ldarg.0
	IL_6661: ldc.i4.s 25
	IL_6663: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 				return true;
	IL_6668: ldc.i4.1
	IL_6669: ret

	// 		<>1__state = -1;
	IL_666a: ldarg.0
	IL_666b: ldc.i4.m1
	IL_666c: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		goto IL_66a3;
	IL_6671: br.s IL_66a3

	// 			if (gamePlayer.draggedOnEnemy)
	IL_6673: ldloc.1
	IL_6674: ldfld bool GamePlayer::draggedOnEnemy
	IL_6679: brfalse.s IL_66a3

	// 				<>2__current = new WaitForSeconds(gamePlayer.CardTravellingTime / 2f);
	IL_667b: ldarg.0
	IL_667c: ldloc.1
	IL_667d: ldfld float32 GamePlayer::CardTravellingTime
	IL_6682: ldc.r4 2
	IL_6687: div
	IL_6688: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_668d: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 				<>1__state = 26;
	IL_6692: ldarg.0
	IL_6693: ldc.i4.s 26
	IL_6695: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 				return true;
	IL_669a: ldc.i4.1
	IL_669b: ret

	// 		<>1__state = -1;
	IL_669c: ldarg.0
	IL_669d: ldc.i4.m1
	IL_669e: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'

	// 		<i>5__46 = 0;
	IL_66a3: ldarg.0
	IL_66a4: ldc.i4.0
	IL_66a5: stfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	// 		goto IL_69ae;
	IL_66aa: br IL_69ae

	// 			if (<i>5__46 == <secondaryTargets>5__49.Count - 1)
	IL_66af: ldarg.0
	IL_66b0: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_66b5: ldarg.0
	IL_66b6: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_66bb: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_66c0: ldc.i4.1
	IL_66c1: sub
	IL_66c2: bne.un IL_684a

	// 				if (!<dodged>5__40[<i>5__46])
	IL_66c7: ldarg.0
	IL_66c8: ldfld bool[] GamePlayer/'<PlayCard>d__194'::'<dodged>5__40'
	IL_66cd: ldarg.0
	IL_66ce: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_66d3: ldelem.u1
	IL_66d4: brtrue.s IL_674f

	// 					gamePlayer.StartCoroutine(CardAnimations.Shake(<secondaryTargets>5__49[<i>5__46].gameObject, 0.3f, 0.02f, 0.3f));
	IL_66d6: ldloc.1
	IL_66d7: ldarg.0
	IL_66d8: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_66dd: ldarg.0
	IL_66de: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_66e3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_66e8: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_66ed: ldc.r4 0.3
	IL_66f2: ldc.r4 0.02
	IL_66f7: ldc.r4 0.3
	IL_66fc: call class [netstandard]System.Collections.IEnumerator CardAnimations::Shake(class [UnityEngine.CoreModule]UnityEngine.GameObject, float32, float32, float32)
	IL_6701: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_6706: pop
	// 					<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayEnemyHealthChangeFeedback(<totalDmg>5__42[<i>5__46], positive: false, <secondaryTargets>5__49[<i>5__46], null));
	IL_6707: ldarg.0
	IL_6708: ldloc.1
	IL_6709: ldloc.1
	IL_670a: ldarg.0
	IL_670b: ldfld int32[] GamePlayer/'<PlayCard>d__194'::'<totalDmg>5__42'
	IL_6710: ldarg.0
	IL_6711: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6716: ldelem.i4
	IL_6717: ldc.i4.0
	IL_6718: ldarg.0
	IL_6719: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_671e: ldarg.0
	IL_671f: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6724: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6729: ldnull
	IL_672a: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayEnemyHealthChangeFeedback(int32, bool, class InGameEnemy, class [UnityEngine.ParticleSystemModule]UnityEngine.ParticleSystem)
	IL_672f: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_6734: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 					<>1__state = 27;
	IL_6739: ldarg.0
	IL_673a: ldc.i4.s 27
	IL_673c: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 					return true;
	IL_6741: ldc.i4.1
	IL_6742: ret

	// 		<>1__state = -1;
	IL_6743: ldarg.0
	IL_6744: ldc.i4.m1
	IL_6745: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		goto IL_699c;
	IL_674a: br IL_699c

	// 				if ((bool)gamePlayer.SoundObjects.EnemyDodge)
	IL_674f: ldloc.1
	IL_6750: ldfld class GameSounds GamePlayer::SoundObjects
	IL_6755: ldfld class RandomSoundPlay GameSounds::EnemyDodge
	IL_675a: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_675f: brfalse.s IL_6771

	// 					gamePlayer.SoundObjects.EnemyDodge.PlaySound();
	IL_6761: ldloc.1
	IL_6762: ldfld class GameSounds GamePlayer::SoundObjects
	IL_6767: ldfld class RandomSoundPlay GameSounds::EnemyDodge
	IL_676c: callvirt instance void RandomSoundPlay::PlaySound()

	// 				gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.PlayerDodge, "Dodged!", <secondaryTargets>5__49[<i>5__46].transform.position - Vector3.up * <secondaryTargets>5__49[<i>5__46].Graphics.UnscaledHeight));
	IL_6771: ldloc.1
	IL_6772: ldloc.1
	IL_6773: ldloc.1
	IL_6774: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_6779: ldfld class AnimatedText TextObjects::PlayerDodge
	IL_677e: ldstr "Dodged!"
	IL_6783: ldarg.0
	IL_6784: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6789: ldarg.0
	IL_678a: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_678f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6794: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_6799: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_679e: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_up()
	IL_67a3: ldarg.0
	IL_67a4: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_67a9: ldarg.0
	IL_67aa: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_67af: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_67b4: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_67b9: callvirt instance float32 EnemyGraphics::get_UnscaledHeight()
	IL_67be: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Multiply(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_67c3: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_67c8: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_67cd: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_67d2: pop
	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.BackAndForth(<secondaryTargets>5__49[<i>5__46].gameObject, <secondaryTargets>5__49[<i>5__46].transform.position + new Vector3(0f, 1f, 0f), gamePlayer.CardTravellingTime));
	IL_67d3: ldarg.0
	IL_67d4: ldloc.1
	IL_67d5: ldarg.0
	IL_67d6: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_67db: ldarg.0
	IL_67dc: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_67e1: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_67e6: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_67eb: ldarg.0
	IL_67ec: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_67f1: ldarg.0
	IL_67f2: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_67f7: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_67fc: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_6801: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_6806: ldc.r4 0.0
	IL_680b: ldc.r4 1
	IL_6810: ldc.r4 0.0
	IL_6815: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_681a: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_681f: ldloc.1
	IL_6820: ldfld float32 GamePlayer::CardTravellingTime
	IL_6825: call class [netstandard]System.Collections.IEnumerator CardAnimations::BackAndForth(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_682a: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_682f: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 				<>1__state = 28;
	IL_6834: ldarg.0
	IL_6835: ldc.i4.s 28
	IL_6837: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 				return true;
	IL_683c: ldc.i4.1
	IL_683d: ret

	// 		<>1__state = -1;
	IL_683e: ldarg.0
	IL_683f: ldc.i4.m1
	IL_6840: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		goto IL_699c;
	IL_6845: br IL_699c

	// 			if (!<dodged>5__40[<i>5__46])
	IL_684a: ldarg.0
	IL_684b: ldfld bool[] GamePlayer/'<PlayCard>d__194'::'<dodged>5__40'
	IL_6850: ldarg.0
	IL_6851: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6856: ldelem.u1
	IL_6857: brtrue.s IL_68bc

	// 				gamePlayer.StartCoroutine(CardAnimations.Shake(<secondaryTargets>5__49[<i>5__46].gameObject, 0.3f, 0.02f, 0.3f));
	IL_6859: ldloc.1
	IL_685a: ldarg.0
	IL_685b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6860: ldarg.0
	IL_6861: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6866: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_686b: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_6870: ldc.r4 0.3
	IL_6875: ldc.r4 0.02
	IL_687a: ldc.r4 0.3
	IL_687f: call class [netstandard]System.Collections.IEnumerator CardAnimations::Shake(class [UnityEngine.CoreModule]UnityEngine.GameObject, float32, float32, float32)
	IL_6884: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_6889: pop
	// 				gamePlayer.StartCoroutine(gamePlayer.PlayEnemyHealthChangeFeedback(<totalDmg>5__42[<i>5__46], positive: false, <secondaryTargets>5__49[<i>5__46], null));
	IL_688a: ldloc.1
	IL_688b: ldloc.1
	IL_688c: ldarg.0
	IL_688d: ldfld int32[] GamePlayer/'<PlayCard>d__194'::'<totalDmg>5__42'
	IL_6892: ldarg.0
	IL_6893: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6898: ldelem.i4
	IL_6899: ldc.i4.0
	IL_689a: ldarg.0
	IL_689b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_68a0: ldarg.0
	IL_68a1: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_68a6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_68ab: ldnull
	IL_68ac: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayEnemyHealthChangeFeedback(int32, bool, class InGameEnemy, class [UnityEngine.ParticleSystemModule]UnityEngine.ParticleSystem)
	IL_68b1: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_68b6: pop
	// 				if ((bool)gamePlayer.SoundObjects.EnemyDodge)
	IL_68b7: br IL_699c

	IL_68bc: ldloc.1
	IL_68bd: ldfld class GameSounds GamePlayer::SoundObjects
	IL_68c2: ldfld class RandomSoundPlay GameSounds::EnemyDodge
	IL_68c7: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_68cc: brfalse.s IL_68de

	// 					gamePlayer.SoundObjects.EnemyDodge.PlaySound();
	IL_68ce: ldloc.1
	IL_68cf: ldfld class GameSounds GamePlayer::SoundObjects
	IL_68d4: ldfld class RandomSoundPlay GameSounds::EnemyDodge
	IL_68d9: callvirt instance void RandomSoundPlay::PlaySound()

	// 				gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.PlayerDodge, "Dodged!", <secondaryTargets>5__49[<i>5__46].transform.position - Vector3.up * <secondaryTargets>5__49[<i>5__46].Graphics.UnscaledHeight));
	IL_68de: ldloc.1
	IL_68df: ldloc.1
	IL_68e0: ldloc.1
	IL_68e1: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_68e6: ldfld class AnimatedText TextObjects::PlayerDodge
	IL_68eb: ldstr "Dodged!"
	IL_68f0: ldarg.0
	IL_68f1: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_68f6: ldarg.0
	IL_68f7: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_68fc: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6901: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_6906: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_690b: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_up()
	IL_6910: ldarg.0
	IL_6911: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6916: ldarg.0
	IL_6917: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_691c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6921: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_6926: callvirt instance float32 EnemyGraphics::get_UnscaledHeight()
	IL_692b: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Multiply(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_6930: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_6935: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_693a: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_693f: pop
	// 				gamePlayer.StartCoroutine(CardAnimations.BackAndForth(<secondaryTargets>5__49[<i>5__46].gameObject, <secondaryTargets>5__49[<i>5__46].transform.position + new Vector3(0f, 1f, 0f), gamePlayer.CardTravellingTime));
	IL_6940: ldloc.1
	IL_6941: ldarg.0
	IL_6942: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6947: ldarg.0
	IL_6948: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_694d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6952: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_6957: ldarg.0
	IL_6958: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_695d: ldarg.0
	IL_695e: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6963: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6968: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_696d: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_6972: ldc.r4 0.0
	IL_6977: ldc.r4 1
	IL_697c: ldc.r4 0.0
	IL_6981: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_6986: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_698b: ldloc.1
	IL_698c: ldfld float32 GamePlayer::CardTravellingTime
	IL_6991: call class [netstandard]System.Collections.IEnumerator CardAnimations::BackAndForth(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_6996: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_699b: pop

	// 		<i>5__46++;
	IL_699c: ldarg.0
	IL_699d: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_69a2: stloc.s 35
	// 		if (<i>5__46 < <secondaryTargets>5__49.Count)
	IL_69a4: ldarg.0
	IL_69a5: ldloc.s 35
	IL_69a7: ldc.i4.1
	IL_69a8: add
	IL_69a9: stfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'

	IL_69ae: ldarg.0
	IL_69af: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_69b4: ldarg.0
	IL_69b5: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_69ba: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_69bf: blt IL_66af

	// 		<i>5__46 = 0;
	IL_69c4: ldarg.0
	IL_69c5: ldc.i4.0
	IL_69c6: stfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	// 		goto IL_6a14;
	IL_69cb: br.s IL_6a14

	// 			<>2__current = gamePlayer.StartCoroutine(gamePlayer.ActivateOnHealthChangeSpecials(<secondaryTargets>5__49[<i>5__46]));
	IL_69cd: ldarg.0
	IL_69ce: ldloc.1
	IL_69cf: ldloc.1
	IL_69d0: ldarg.0
	IL_69d1: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_69d6: ldarg.0
	IL_69d7: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_69dc: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_69e1: ldc.i4.0
	IL_69e2: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::ActivateOnHealthChangeSpecials(class InGameEnemy, bool)
	IL_69e7: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_69ec: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 			<>1__state = 29;
	IL_69f1: ldarg.0
	IL_69f2: ldc.i4.s 29
	IL_69f4: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 			return true;
	IL_69f9: ldc.i4.1
	IL_69fa: ret

	// 		<>1__state = -1;
	IL_69fb: ldarg.0
	IL_69fc: ldc.i4.m1
	IL_69fd: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		<i>5__46++;
	IL_6a02: ldarg.0
	IL_6a03: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6a08: stloc.s 35
	// 		if (<i>5__46 < <secondaryTargets>5__49.Count)
	IL_6a0a: ldarg.0
	IL_6a0b: ldloc.s 35
	IL_6a0d: ldc.i4.1
	IL_6a0e: add
	IL_6a0f: stfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'

	IL_6a14: ldarg.0
	IL_6a15: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6a1a: ldarg.0
	IL_6a1b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6a20: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_6a25: blt.s IL_69cd

	// 		flag5 = false;
	IL_6a27: ldc.i4.0
	IL_6a28: stloc.s 59
	// 		<doOnKillEffects>5__45 = false;
	IL_6a2a: ldarg.0
	IL_6a2b: ldc.i4.0
	IL_6a2c: stfld bool GamePlayer/'<PlayCard>d__194'::'<doOnKillEffects>5__45'
	// 		<i>5__46 = 0;
	IL_6a31: ldarg.0
	IL_6a32: ldc.i4.0
	IL_6a33: stfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	// 		goto IL_77ff;
	IL_6a38: br IL_77ff

	// 			if (<secondaryTargets>5__49[<i>5__46].CurrentHP == 0)
	IL_6a3d: ldarg.0
	IL_6a3e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6a43: ldarg.0
	IL_6a44: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6a49: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6a4e: ldfld int32 InGameEnemy::CurrentHP
	IL_6a53: brtrue IL_77ed

	// 				<doOnKillEffects>5__45 = false;
	IL_6a58: ldarg.0
	IL_6a59: ldc.i4.0
	IL_6a5a: stfld bool GamePlayer/'<PlayCard>d__194'::'<doOnKillEffects>5__45'
	// 				if ((bool)gamePlayer.currentProj)
	IL_6a5f: ldloc.1
	IL_6a60: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_6a65: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_6a6a: brfalse.s IL_6a81

	// 					gamePlayer.currentProj.GetComponent<Animator>().SetTrigger("Pass");
	IL_6a6c: ldloc.1
	IL_6a6d: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_6a72: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.GameObject::GetComponent<class [UnityEngine.AnimationModule]UnityEngine.Animator>()
	IL_6a77: ldstr "Pass"
	IL_6a7c: callvirt instance void [UnityEngine.AnimationModule]UnityEngine.Animator::SetTrigger(string)

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.ApplyOnDeathSpecials(<secondaryTargets>5__49[<i>5__46]));
	IL_6a81: ldarg.0
	IL_6a82: ldloc.1
	IL_6a83: ldloc.1
	IL_6a84: ldarg.0
	IL_6a85: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6a8a: ldarg.0
	IL_6a8b: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6a90: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6a95: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::ApplyOnDeathSpecials(class InGameEnemy)
	IL_6a9a: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_6a9f: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 				<>1__state = 30;
	IL_6aa4: ldarg.0
	IL_6aa5: ldc.i4.s 30
	IL_6aa7: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 				return true;
	IL_6aac: ldc.i4.1
	IL_6aad: ret

	// 		<>1__state = -1;
	IL_6aae: ldarg.0
	IL_6aaf: ldc.i4.m1
	IL_6ab0: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		if ((bool)<secondaryTargets>5__49[<i>5__46])
	IL_6ab5: ldarg.0
	IL_6ab6: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6abb: ldarg.0
	IL_6abc: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6ac1: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6ac6: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_6acb: brfalse IL_6f00

	// 			if (<secondaryTargets>5__49[<i>5__46].Model.OnDeathAddedStats != null && <secondaryTargets>5__49[<i>5__46].Model.OnDeathAddedStats.Length != 0)
	IL_6ad0: ldarg.0
	IL_6ad1: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6ad6: ldarg.0
	IL_6ad7: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6adc: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6ae1: ldfld class Enemy InGameEnemy::Model
	IL_6ae6: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
	IL_6aeb: brfalse IL_6c6a

	IL_6af0: ldarg.0
	IL_6af1: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6af6: ldarg.0
	IL_6af7: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6afc: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6b01: ldfld class Enemy InGameEnemy::Model
	IL_6b06: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
	IL_6b0b: ldlen
	IL_6b0c: brfalse IL_6c6a

	// 				<doOnKillEffects>5__45 = true;
	IL_6b11: ldarg.0
	IL_6b12: ldc.i4.1
	IL_6b13: stfld bool GamePlayer/'<PlayCard>d__194'::'<doOnKillEffects>5__45'
	// 				for (int num56 = 0; num56 < <secondaryTargets>5__49[<i>5__46].Model.OnDeathAddedStats.Length; num56++)
	IL_6b18: ldc.i4.0
	IL_6b19: stloc.s 66
	// 					for (int num57 = 0; num57 < gamePlayer.Stats.Specials.Count; num57++)
	IL_6b1b: br IL_6c46
	// loop start (head: IL_6c46)
		IL_6b20: ldc.i4.0
		IL_6b21: stloc.s 67
		// 						if (gamePlayer.Stats.Specials[num57].Model == <secondaryTargets>5__49[<i>5__46].Model.OnDeathAddedStats[num56].Stat)
		IL_6b23: br IL_6c29
		// loop start (head: IL_6c29)
			IL_6b28: ldloc.1
			IL_6b29: ldfld class PlayerStats GamePlayer::Stats
			IL_6b2e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_6b33: ldloc.s 67
			IL_6b35: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_6b3a: ldfld class SpecialStat InGameSpecialStat::Model
			IL_6b3f: ldarg.0
			IL_6b40: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
			IL_6b45: ldarg.0
			IL_6b46: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
			IL_6b4b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
			IL_6b50: ldfld class Enemy InGameEnemy::Model
			IL_6b55: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
			IL_6b5a: ldloc.s 66
			IL_6b5c: ldelem.ref
			IL_6b5d: ldfld class SpecialStat SpecialStatEffect::Stat
			IL_6b62: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_6b67: brfalse IL_6c23

			// 							gamePlayer.Stats.Specials[num57].ChangeValue(<secondaryTargets>5__49[<i>5__46].Model.OnDeathAddedStats[num56].Effect);
			IL_6b6c: ldloc.1
			IL_6b6d: ldfld class PlayerStats GamePlayer::Stats
			IL_6b72: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_6b77: ldloc.s 67
			IL_6b79: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_6b7e: ldarg.0
			IL_6b7f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
			IL_6b84: ldarg.0
			IL_6b85: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
			IL_6b8a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
			IL_6b8f: ldfld class Enemy InGameEnemy::Model
			IL_6b94: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
			IL_6b99: ldloc.s 66
			IL_6b9b: ldelem.ref
			IL_6b9c: ldfld int32 SpecialStatEffect::Effect
			IL_6ba1: callvirt instance void InGameSpecialStat::ChangeValue(int32)
			// 							gamePlayer.StartCoroutine(gamePlayer.PlaySpecialStatChangeFeedback(<secondaryTargets>5__49[<i>5__46].Model.OnDeathAddedStats[num56].Effect, positive: true, gamePlayer.Stats.Specials[num57], <secondaryTargets>5__49[<i>5__46].transform.position - Vector3.up * gamePlayer.spaceBetweenXPandStats * (num56 + 1)));
			IL_6ba6: ldloc.1
			IL_6ba7: ldloc.1
			IL_6ba8: ldarg.0
			IL_6ba9: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
			IL_6bae: ldarg.0
			IL_6baf: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
			IL_6bb4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
			IL_6bb9: ldfld class Enemy InGameEnemy::Model
			IL_6bbe: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
			IL_6bc3: ldloc.s 66
			IL_6bc5: ldelem.ref
			IL_6bc6: ldfld int32 SpecialStatEffect::Effect
			IL_6bcb: ldc.i4.1
			IL_6bcc: ldloc.1
			IL_6bcd: ldfld class PlayerStats GamePlayer::Stats
			IL_6bd2: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_6bd7: ldloc.s 67
			IL_6bd9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_6bde: ldarg.0
			IL_6bdf: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
			IL_6be4: ldarg.0
			IL_6be5: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
			IL_6bea: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
			IL_6bef: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
			IL_6bf4: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
			IL_6bf9: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_up()
			IL_6bfe: ldloc.1
			IL_6bff: ldfld float32 GamePlayer::spaceBetweenXPandStats
			IL_6c04: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Multiply(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
			IL_6c09: ldloc.s 66
			IL_6c0b: ldc.i4.1
			IL_6c0c: add
			IL_6c0d: conv.r4
			IL_6c0e: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Multiply(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
			IL_6c13: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
			IL_6c18: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlaySpecialStatChangeFeedback(int32, bool, class InGameSpecialStat, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
			IL_6c1d: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
			IL_6c22: pop

			// 					for (int num57 = 0; num57 < gamePlayer.Stats.Specials.Count; num57++)
			IL_6c23: ldloc.s 67
			IL_6c25: ldc.i4.1
			IL_6c26: add
			IL_6c27: stloc.s 67

			// 					for (int num57 = 0; num57 < gamePlayer.Stats.Specials.Count; num57++)
			IL_6c29: ldloc.s 67
			IL_6c2b: ldloc.1
			IL_6c2c: ldfld class PlayerStats GamePlayer::Stats
			IL_6c31: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_6c36: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
			IL_6c3b: blt IL_6b28
		// end loop

		// 				for (int num56 = 0; num56 < <secondaryTargets>5__49[<i>5__46].Model.OnDeathAddedStats.Length; num56++)
		IL_6c40: ldloc.s 66
		IL_6c42: ldc.i4.1
		IL_6c43: add
		IL_6c44: stloc.s 66

		// 				for (int num56 = 0; num56 < <secondaryTargets>5__49[<i>5__46].Model.OnDeathAddedStats.Length; num56++)
		IL_6c46: ldloc.s 66
		IL_6c48: ldarg.0
		IL_6c49: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
		IL_6c4e: ldarg.0
		IL_6c4f: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
		IL_6c54: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_6c59: ldfld class Enemy InGameEnemy::Model
		IL_6c5e: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
		IL_6c63: ldlen
		IL_6c64: conv.i4
		IL_6c65: blt IL_6b20
	// end loop

	// 			<secondaryTargets>5__49[<i>5__46].OnDeathHiddenVarEffects();
	IL_6c6a: ldarg.0
	IL_6c6b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6c70: ldarg.0
	IL_6c71: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6c76: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6c7b: callvirt instance void InGameEnemy::OnDeathHiddenVarEffects()
	// 			<secondaryTargets>5__49[<i>5__46].OnDeathAchievementUnlocks();
	IL_6c80: ldarg.0
	IL_6c81: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6c86: ldarg.0
	IL_6c87: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6c8c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6c91: callvirt instance void InGameEnemy::OnDeathAchievementUnlocks()
	// 			if (!<secondaryTargets>5__49[<i>5__46].HasGivenXP && gamePlayer.EnemiesGiveXP)
	IL_6c96: ldarg.0
	IL_6c97: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6c9c: ldarg.0
	IL_6c9d: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6ca2: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6ca7: ldfld bool InGameEnemy::HasGivenXP
	IL_6cac: brtrue IL_6de2

	IL_6cb1: ldloc.1
	IL_6cb2: ldfld bool GamePlayer::EnemiesGiveXP
	IL_6cb7: brfalse IL_6de2

	// 				<secondaryTargets>5__49[<i>5__46].HasGivenXP = true;
	IL_6cbc: ldarg.0
	IL_6cbd: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6cc2: ldarg.0
	IL_6cc3: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6cc8: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6ccd: ldc.i4.1
	IL_6cce: stfld bool InGameEnemy::HasGivenXP
	// 				if (gamePlayer.CurrentRoom.CurrentEnemies.Count == 1 || gamePlayer.WillLevelUp(<secondaryTargets>5__49[<i>5__46].Model.ExperienceGained))
	IL_6cd3: ldloc.1
	IL_6cd4: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_6cd9: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_6cde: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_6ce3: ldc.i4.1
	IL_6ce4: beq.s IL_6d0c

	IL_6ce6: ldloc.1
	IL_6ce7: ldarg.0
	IL_6ce8: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6ced: ldarg.0
	IL_6cee: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6cf3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6cf8: ldfld class Enemy InGameEnemy::Model
	IL_6cfd: ldfld int32 Enemy::ExperienceGained
	IL_6d02: call instance bool GamePlayer::WillLevelUp(int32)
	IL_6d07: brfalse IL_6d9f

	// 					<secondaryTargets>5__49[<i>5__46].Graphics.StartCoroutine(<secondaryTargets>5__49[<i>5__46].Graphics.Die(gore: true));
	IL_6d0c: ldarg.0
	IL_6d0d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6d12: ldarg.0
	IL_6d13: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6d18: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6d1d: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_6d22: ldarg.0
	IL_6d23: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6d28: ldarg.0
	IL_6d29: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6d2e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6d33: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_6d38: ldc.i4.1
	IL_6d39: callvirt instance class [netstandard]System.Collections.IEnumerator EnemyGraphics::Die(bool)
	IL_6d3e: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_6d43: pop
	// 					<>2__current = gamePlayer.StartCoroutine(gamePlayer.GetXP(<secondaryTargets>5__49[<i>5__46].Model.ExperienceGained, <secondaryTargets>5__49[<i>5__46].transform.position));
	IL_6d44: ldarg.0
	IL_6d45: ldloc.1
	IL_6d46: ldloc.1
	IL_6d47: ldarg.0
	IL_6d48: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6d4d: ldarg.0
	IL_6d4e: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6d53: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6d58: ldfld class Enemy InGameEnemy::Model
	IL_6d5d: ldfld int32 Enemy::ExperienceGained
	IL_6d62: ldarg.0
	IL_6d63: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6d68: ldarg.0
	IL_6d69: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6d6e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6d73: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_6d78: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_6d7d: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::GetXP(int32, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_6d82: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_6d87: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 					<>1__state = 31;
	IL_6d8c: ldarg.0
	IL_6d8d: ldc.i4.s 31
	IL_6d8f: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 					return true;
	IL_6d94: ldc.i4.1
	IL_6d95: ret

	// 		<>1__state = -1;
	IL_6d96: ldarg.0
	IL_6d97: ldc.i4.m1
	IL_6d98: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		goto IL_6de2;
	IL_6d9d: br.s IL_6de2

	// 				gamePlayer.StartCoroutine(gamePlayer.GetXP(<secondaryTargets>5__49[<i>5__46].Model.ExperienceGained, <secondaryTargets>5__49[<i>5__46].transform.position));
	IL_6d9f: ldloc.1
	IL_6da0: ldloc.1
	IL_6da1: ldarg.0
	IL_6da2: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6da7: ldarg.0
	IL_6da8: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6dad: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6db2: ldfld class Enemy InGameEnemy::Model
	IL_6db7: ldfld int32 Enemy::ExperienceGained
	IL_6dbc: ldarg.0
	IL_6dbd: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6dc2: ldarg.0
	IL_6dc3: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6dc8: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6dcd: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_6dd2: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_6dd7: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::GetXP(int32, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_6ddc: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_6de1: pop

	// 		if (!<secondaryTargets>5__49[<i>5__46].HasGivenGold)
	IL_6de2: ldarg.0
	IL_6de3: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6de8: ldarg.0
	IL_6de9: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6dee: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6df3: ldfld bool InGameEnemy::HasGivenGold
	IL_6df8: brtrue IL_6f00

	// 			<secondaryTargets>5__49[<i>5__46].HasGivenGold = true;
	IL_6dfd: ldarg.0
	IL_6dfe: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6e03: ldarg.0
	IL_6e04: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6e09: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6e0e: ldc.i4.1
	IL_6e0f: stfld bool InGameEnemy::HasGivenGold
	// 			if (gamePlayer.CurrentRoom.CurrentEnemies.Count == 1)
	IL_6e14: ldloc.1
	IL_6e15: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_6e1a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_6e1f: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_6e24: ldc.i4.1
	IL_6e25: bne.un IL_6ebd

	// 				<secondaryTargets>5__49[<i>5__46].Graphics.StartCoroutine(<secondaryTargets>5__49[<i>5__46].Graphics.Die(gore: true));
	IL_6e2a: ldarg.0
	IL_6e2b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6e30: ldarg.0
	IL_6e31: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6e36: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6e3b: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_6e40: ldarg.0
	IL_6e41: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6e46: ldarg.0
	IL_6e47: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6e4c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6e51: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_6e56: ldc.i4.1
	IL_6e57: callvirt instance class [netstandard]System.Collections.IEnumerator EnemyGraphics::Die(bool)
	IL_6e5c: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_6e61: pop
	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.GetGold(<secondaryTargets>5__49[<i>5__46].Model.GoldAmt, <secondaryTargets>5__49[<i>5__46].transform.position));
	IL_6e62: ldarg.0
	IL_6e63: ldloc.1
	IL_6e64: ldloc.1
	IL_6e65: ldarg.0
	IL_6e66: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6e6b: ldarg.0
	IL_6e6c: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6e71: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6e76: ldfld class Enemy InGameEnemy::Model
	IL_6e7b: callvirt instance int32 Enemy::get_GoldAmt()
	IL_6e80: ldarg.0
	IL_6e81: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6e86: ldarg.0
	IL_6e87: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6e8c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6e91: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_6e96: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_6e9b: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::GetGold(int32, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_6ea0: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_6ea5: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 				<>1__state = 32;
	IL_6eaa: ldarg.0
	IL_6eab: ldc.i4.s 32
	IL_6ead: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 				return true;
	IL_6eb2: ldc.i4.1
	IL_6eb3: ret

	// 		<>1__state = -1;
	IL_6eb4: ldarg.0
	IL_6eb5: ldc.i4.m1
	IL_6eb6: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		goto IL_6f00;
	IL_6ebb: br.s IL_6f00

	// 			gamePlayer.StartCoroutine(gamePlayer.GetGold(<secondaryTargets>5__49[<i>5__46].Model.GoldAmt, <secondaryTargets>5__49[<i>5__46].transform.position));
	IL_6ebd: ldloc.1
	IL_6ebe: ldloc.1
	IL_6ebf: ldarg.0
	IL_6ec0: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6ec5: ldarg.0
	IL_6ec6: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6ecb: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6ed0: ldfld class Enemy InGameEnemy::Model
	IL_6ed5: callvirt instance int32 Enemy::get_GoldAmt()
	IL_6eda: ldarg.0
	IL_6edb: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6ee0: ldarg.0
	IL_6ee1: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6ee6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6eeb: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_6ef0: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_6ef5: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::GetGold(int32, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_6efa: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_6eff: pop

	// 		flag5 = true;
	IL_6f00: ldc.i4.1
	IL_6f01: stloc.s 59
	// 		gamePlayer.CurrentRoom.CurrentEnemies.Remove(<secondaryTargets>5__49[<i>5__46]);
	IL_6f03: ldloc.1
	IL_6f04: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_6f09: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_6f0e: ldarg.0
	IL_6f0f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6f14: ldarg.0
	IL_6f15: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6f1a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6f1f: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Remove(!0)
	IL_6f24: pop
	// 		if ((bool)<secondaryTargets>5__49[<i>5__46])
	IL_6f25: ldarg.0
	IL_6f26: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6f2b: ldarg.0
	IL_6f2c: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6f31: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6f36: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_6f3b: brfalse.s IL_6f6f

	// 			<secondaryTargets>5__49[<i>5__46].Killed = true;
	IL_6f3d: ldarg.0
	IL_6f3e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6f43: ldarg.0
	IL_6f44: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6f49: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6f4e: ldc.i4.1
	IL_6f4f: callvirt instance void InGameEnemy::set_Killed(bool)
	// 			Object.Destroy(<secondaryTargets>5__49[<i>5__46].gameObject);
	IL_6f54: ldarg.0
	IL_6f55: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_6f5a: ldarg.0
	IL_6f5b: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_6f60: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6f65: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_6f6a: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

	// 		gamePlayer.enemiesKilled++;
	IL_6f6f: ldloc.1
	IL_6f70: ldloc.1
	IL_6f71: ldfld int32 GamePlayer::enemiesKilled
	IL_6f76: ldc.i4.1
	IL_6f77: add
	IL_6f78: stfld int32 GamePlayer::enemiesKilled
	// 		if (<doOnKillEffects>5__45)
	IL_6f7d: ldarg.0
	IL_6f7e: ldfld bool GamePlayer/'<PlayCard>d__194'::'<doOnKillEffects>5__45'
	IL_6f83: brfalse IL_77ed

	// 			if (Random.Range(0, 100) < selectedCard.Model.OnKill.ChanceToTrigger)
	IL_6f88: ldc.i4.0
	IL_6f89: ldc.i4.s 100
	IL_6f8b: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
	IL_6f90: ldarg.0
	IL_6f91: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_6f96: ldfld class Card InGameCard::Model
	IL_6f9b: ldfld class OnKillEffects Card::OnKill
	IL_6fa0: ldfld int32 OnKillEffects::ChanceToTrigger
	IL_6fa5: bge IL_73bc

	// 				if (selectedCard.Model.OnKill.RegainedHP != 0)
	IL_6faa: ldarg.0
	IL_6fab: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_6fb0: ldfld class Card InGameCard::Model
	IL_6fb5: ldfld class OnKillEffects Card::OnKill
	IL_6fba: ldfld int32 OnKillEffects::RegainedHP
	IL_6fbf: brfalse.s IL_6fe3

	// 					<bonusRegainedHealth>5__18 += selectedCard.Model.OnKill.RegainedHP;
	IL_6fc1: ldarg.0
	IL_6fc2: ldarg.0
	IL_6fc3: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusRegainedHealth>5__18'
	IL_6fc8: ldarg.0
	IL_6fc9: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_6fce: ldfld class Card InGameCard::Model
	IL_6fd3: ldfld class OnKillEffects Card::OnKill
	IL_6fd8: ldfld int32 OnKillEffects::RegainedHP
	IL_6fdd: add
	IL_6fde: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusRegainedHealth>5__18'

	// 				if (selectedCard.Model.OnKill.RegainedStamina != 0)
	IL_6fe3: ldarg.0
	IL_6fe4: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_6fe9: ldfld class Card InGameCard::Model
	IL_6fee: ldfld class OnKillEffects Card::OnKill
	IL_6ff3: ldfld int32 OnKillEffects::RegainedStamina
	IL_6ff8: brfalse.s IL_701c

	// 					<bonusRegainedStamina>5__19 += selectedCard.Model.OnKill.RegainedStamina;
	IL_6ffa: ldarg.0
	IL_6ffb: ldarg.0
	IL_6ffc: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusRegainedStamina>5__19'
	IL_7001: ldarg.0
	IL_7002: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_7007: ldfld class Card InGameCard::Model
	IL_700c: ldfld class OnKillEffects Card::OnKill
	IL_7011: ldfld int32 OnKillEffects::RegainedStamina
	IL_7016: add
	IL_7017: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusRegainedStamina>5__19'

	// 				if (selectedCard.Model.OnKill.EarnedGold > 0)
	IL_701c: ldarg.0
	IL_701d: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_7022: ldfld class Card InGameCard::Model
	IL_7027: ldfld class OnKillEffects Card::OnKill
	IL_702c: ldfld int32 OnKillEffects::EarnedGold
	IL_7031: ldc.i4.0
	IL_7032: ble.s IL_7056

	// 					<bonusEarnedGold>5__20 += selectedCard.Model.OnKill.EarnedGold;
	IL_7034: ldarg.0
	IL_7035: ldarg.0
	IL_7036: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusEarnedGold>5__20'
	IL_703b: ldarg.0
	IL_703c: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_7041: ldfld class Card InGameCard::Model
	IL_7046: ldfld class OnKillEffects Card::OnKill
	IL_704b: ldfld int32 OnKillEffects::EarnedGold
	IL_7050: add
	IL_7051: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusEarnedGold>5__20'

	// 				if (selectedCard.Model.OnKill.RegainedSpecialStats.Length != 0)
	IL_7056: ldarg.0
	IL_7057: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_705c: ldfld class Card InGameCard::Model
	IL_7061: ldfld class OnKillEffects Card::OnKill
	IL_7066: ldfld class SpecialStatEffect[] OnKillEffects::RegainedSpecialStats
	IL_706b: ldlen
	IL_706c: brfalse IL_7126

	// 					for (int num61 = 0; num61 < selectedCard.Model.OnKill.RegainedSpecialStats.Length; num61++)
	IL_7071: ldc.i4.0
	IL_7072: stloc.s 68
	// 						for (int num62 = 0; num62 < <specialEffects>5__30.Count; num62++)
	IL_7074: br IL_7108
	// loop start (head: IL_7108)
		IL_7079: ldc.i4.0
		IL_707a: stloc.s 69
		// 							if (selectedCard.Model.OnKill.RegainedSpecialStats[num61].Stat == <specialEffects>5__30[num62].Stat)
		IL_707c: br.s IL_70f0
		// loop start (head: IL_70f0)
			IL_707e: ldarg.0
			IL_707f: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_7084: ldfld class Card InGameCard::Model
			IL_7089: ldfld class OnKillEffects Card::OnKill
			IL_708e: ldfld class SpecialStatEffect[] OnKillEffects::RegainedSpecialStats
			IL_7093: ldloc.s 68
			IL_7095: ldelem.ref
			IL_7096: ldfld class SpecialStat SpecialStatEffect::Stat
			IL_709b: ldarg.0
			IL_709c: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
			IL_70a1: ldloc.s 69
			IL_70a3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Item(int32)
			IL_70a8: ldfld class SpecialStat SpecialStatEffect::Stat
			IL_70ad: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_70b2: brfalse.s IL_70ea

			// 								<specialEffects>5__30[num62].Effect += selectedCard.Model.OnKill.RegainedSpecialStats[num61].Effect;
			IL_70b4: ldarg.0
			IL_70b5: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
			IL_70ba: ldloc.s 69
			IL_70bc: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Item(int32)
			IL_70c1: dup
			IL_70c2: ldfld int32 SpecialStatEffect::Effect
			IL_70c7: ldarg.0
			IL_70c8: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_70cd: ldfld class Card InGameCard::Model
			IL_70d2: ldfld class OnKillEffects Card::OnKill
			IL_70d7: ldfld class SpecialStatEffect[] OnKillEffects::RegainedSpecialStats
			IL_70dc: ldloc.s 68
			IL_70de: ldelem.ref
			IL_70df: ldfld int32 SpecialStatEffect::Effect
			IL_70e4: add
			IL_70e5: stfld int32 SpecialStatEffect::Effect

			// 						for (int num62 = 0; num62 < <specialEffects>5__30.Count; num62++)
			IL_70ea: ldloc.s 69
			IL_70ec: ldc.i4.1
			IL_70ed: add
			IL_70ee: stloc.s 69

			// 						for (int num62 = 0; num62 < <specialEffects>5__30.Count; num62++)
			IL_70f0: ldloc.s 69
			IL_70f2: ldarg.0
			IL_70f3: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
			IL_70f8: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Count()
			IL_70fd: blt IL_707e
		// end loop

		// 					for (int num61 = 0; num61 < selectedCard.Model.OnKill.RegainedSpecialStats.Length; num61++)
		IL_7102: ldloc.s 68
		IL_7104: ldc.i4.1
		IL_7105: add
		IL_7106: stloc.s 68

		// 					for (int num61 = 0; num61 < selectedCard.Model.OnKill.RegainedSpecialStats.Length; num61++)
		IL_7108: ldloc.s 68
		IL_710a: ldarg.0
		IL_710b: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_7110: ldfld class Card InGameCard::Model
		IL_7115: ldfld class OnKillEffects Card::OnKill
		IL_711a: ldfld class SpecialStatEffect[] OnKillEffects::RegainedSpecialStats
		IL_711f: ldlen
		IL_7120: conv.i4
		IL_7121: blt IL_7079
	// end loop

	// 				if (selectedCard.Model.OnKill.HiddenVariablesEffects != null && selectedCard.Model.OnKill.HiddenVariablesEffects.Length != 0)
	IL_7126: ldarg.0
	IL_7127: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_712c: ldfld class Card InGameCard::Model
	IL_7131: ldfld class OnKillEffects Card::OnKill
	IL_7136: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
	IL_713b: brfalse IL_7382

	IL_7140: ldarg.0
	IL_7141: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_7146: ldfld class Card InGameCard::Model
	IL_714b: ldfld class OnKillEffects Card::OnKill
	IL_7150: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
	IL_7155: ldlen
	IL_7156: brfalse IL_7382

	// 					for (int num63 = 0; num63 < selectedCard.Model.OnKill.HiddenVariablesEffects.Length; num63++)
	IL_715b: ldc.i4.0
	IL_715c: stloc.s 70
	// 						if (!selectedCard.Model.OnKill.HiddenVariablesEffects[num63].Variable || (!selectedCard.Model.OnKill.HiddenVariablesEffects[num63].Variable.UpdateConditions.VariableIsUpdated && !selectedCard.Model.OnKill.HiddenVariablesEffects[num63].ForceModification))
	IL_715e: br IL_7364
	// loop start (head: IL_7364)
		IL_7163: ldarg.0
		IL_7164: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_7169: ldfld class Card InGameCard::Model
		IL_716e: ldfld class OnKillEffects Card::OnKill
		IL_7173: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
		IL_7178: ldloc.s 70
		IL_717a: ldelem.ref
		IL_717b: ldfld class GameVar HiddenVarEffect::Variable
		IL_7180: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_7185: brfalse IL_735e

		IL_718a: ldarg.0
		IL_718b: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_7190: ldfld class Card InGameCard::Model
		IL_7195: ldfld class OnKillEffects Card::OnKill
		IL_719a: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
		IL_719f: ldloc.s 70
		IL_71a1: ldelem.ref
		IL_71a2: ldfld class GameVar HiddenVarEffect::Variable
		IL_71a7: ldfld class VarConditions GameVar::UpdateConditions
		IL_71ac: callvirt instance bool VarConditions::get_VariableIsUpdated()
		IL_71b1: brtrue.s IL_71d5

		// 						if (<hiddenVarEffects>5__32.Count == 0)
		IL_71b3: ldarg.0
		IL_71b4: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_71b9: ldfld class Card InGameCard::Model
		IL_71be: ldfld class OnKillEffects Card::OnKill
		IL_71c3: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
		IL_71c8: ldloc.s 70
		IL_71ca: ldelem.ref
		IL_71cb: ldfld bool HiddenVarEffect::ForceModification
		IL_71d0: brfalse IL_735e

		IL_71d5: ldarg.0
		IL_71d6: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
		IL_71db: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
		IL_71e0: brtrue.s IL_722c

		// 							<hiddenVarEffects>5__32.Add(new HiddenVarEffect());
		IL_71e2: ldarg.0
		IL_71e3: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
		IL_71e8: newobj instance void HiddenVarEffect::.ctor()
		IL_71ed: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::Add(!0)
		// 							<hiddenVarEffects>5__32[<hiddenVarEffects>5__32.Count - 1].Variable = selectedCard.Model.OnKill.HiddenVariablesEffects[num63].Variable;
		IL_71f2: ldarg.0
		IL_71f3: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
		IL_71f8: ldarg.0
		IL_71f9: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
		IL_71fe: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
		IL_7203: ldc.i4.1
		IL_7204: sub
		IL_7205: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
		IL_720a: ldarg.0
		IL_720b: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_7210: ldfld class Card InGameCard::Model
		IL_7215: ldfld class OnKillEffects Card::OnKill
		IL_721a: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
		IL_721f: ldloc.s 70
		IL_7221: ldelem.ref
		IL_7222: ldfld class GameVar HiddenVarEffect::Variable
		IL_7227: stfld class GameVar HiddenVarEffect::Variable

		// 						for (int num64 = 0; num64 < <hiddenVarEffects>5__32.Count; num64++)
		IL_722c: ldc.i4.0
		IL_722d: stloc.s 71
		// 							if (selectedCard.Model.OnKill.HiddenVariablesEffects[num63].Variable == <hiddenVarEffects>5__32[num64].Variable)
		IL_722f: br IL_734c
		// loop start (head: IL_734c)
			IL_7234: ldarg.0
			IL_7235: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_723a: ldfld class Card InGameCard::Model
			IL_723f: ldfld class OnKillEffects Card::OnKill
			IL_7244: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
			IL_7249: ldloc.s 70
			IL_724b: ldelem.ref
			IL_724c: ldfld class GameVar HiddenVarEffect::Variable
			IL_7251: ldarg.0
			IL_7252: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_7257: ldloc.s 71
			IL_7259: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
			IL_725e: ldfld class GameVar HiddenVarEffect::Variable
			IL_7263: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_7268: brfalse.s IL_72a5

			// 								<hiddenVarEffects>5__32[num64].Effect += selectedCard.Model.OnKill.HiddenVariablesEffects[num63].ComputeEffect();
			IL_726a: ldarg.0
			IL_726b: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_7270: ldloc.s 71
			IL_7272: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
			IL_7277: dup
			IL_7278: ldfld int32 HiddenVarEffect::Effect
			IL_727d: ldarg.0
			IL_727e: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_7283: ldfld class Card InGameCard::Model
			IL_7288: ldfld class OnKillEffects Card::OnKill
			IL_728d: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
			IL_7292: ldloc.s 70
			IL_7294: ldelem.ref
			IL_7295: callvirt instance int32 HiddenVarEffect::ComputeEffect()
			IL_729a: add
			IL_729b: stfld int32 HiddenVarEffect::Effect
			// 								break;
			IL_72a0: br IL_735e

			// 							if (num64 == <hiddenVarEffects>5__32.Count - 1)
			IL_72a5: ldloc.s 71
			IL_72a7: ldarg.0
			IL_72a8: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_72ad: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
			IL_72b2: ldc.i4.1
			IL_72b3: sub
			IL_72b4: bne.un IL_7346

			// 								<hiddenVarEffects>5__32.Add(new HiddenVarEffect());
			IL_72b9: ldarg.0
			IL_72ba: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_72bf: newobj instance void HiddenVarEffect::.ctor()
			IL_72c4: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::Add(!0)
			// 								<hiddenVarEffects>5__32[<hiddenVarEffects>5__32.Count - 1].Variable = selectedCard.Model.OnKill.HiddenVariablesEffects[num63].Variable;
			IL_72c9: ldarg.0
			IL_72ca: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_72cf: ldarg.0
			IL_72d0: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_72d5: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
			IL_72da: ldc.i4.1
			IL_72db: sub
			IL_72dc: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
			IL_72e1: ldarg.0
			IL_72e2: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_72e7: ldfld class Card InGameCard::Model
			IL_72ec: ldfld class OnKillEffects Card::OnKill
			IL_72f1: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
			IL_72f6: ldloc.s 70
			IL_72f8: ldelem.ref
			IL_72f9: ldfld class GameVar HiddenVarEffect::Variable
			IL_72fe: stfld class GameVar HiddenVarEffect::Variable
			// 								<hiddenVarEffects>5__32[<hiddenVarEffects>5__32.Count - 1].Effect += selectedCard.Model.OnKill.HiddenVariablesEffects[num63].ComputeEffect();
			IL_7303: ldarg.0
			IL_7304: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_7309: ldarg.0
			IL_730a: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_730f: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
			IL_7314: ldc.i4.1
			IL_7315: sub
			IL_7316: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
			IL_731b: dup
			IL_731c: ldfld int32 HiddenVarEffect::Effect
			IL_7321: ldarg.0
			IL_7322: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_7327: ldfld class Card InGameCard::Model
			IL_732c: ldfld class OnKillEffects Card::OnKill
			IL_7331: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
			IL_7336: ldloc.s 70
			IL_7338: ldelem.ref
			IL_7339: callvirt instance int32 HiddenVarEffect::ComputeEffect()
			IL_733e: add
			IL_733f: stfld int32 HiddenVarEffect::Effect
			// 								break;
			IL_7344: br.s IL_735e

			// 						for (int num64 = 0; num64 < <hiddenVarEffects>5__32.Count; num64++)
			IL_7346: ldloc.s 71
			IL_7348: ldc.i4.1
			IL_7349: add
			IL_734a: stloc.s 71

			// 						for (int num64 = 0; num64 < <hiddenVarEffects>5__32.Count; num64++)
			IL_734c: ldloc.s 71
			IL_734e: ldarg.0
			IL_734f: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_7354: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
			IL_7359: blt IL_7234
		// end loop

		// 					for (int num63 = 0; num63 < selectedCard.Model.OnKill.HiddenVariablesEffects.Length; num63++)
		IL_735e: ldloc.s 70
		IL_7360: ldc.i4.1
		IL_7361: add
		IL_7362: stloc.s 70

		// 					for (int num63 = 0; num63 < selectedCard.Model.OnKill.HiddenVariablesEffects.Length; num63++)
		IL_7364: ldloc.s 70
		IL_7366: ldarg.0
		IL_7367: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_736c: ldfld class Card InGameCard::Model
		IL_7371: ldfld class OnKillEffects Card::OnKill
		IL_7376: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
		IL_737b: ldlen
		IL_737c: conv.i4
		IL_737d: blt IL_7163
	// end loop

	// 				if (selectedCard.Model.OnKill.DrawnCards > 0)
	IL_7382: ldarg.0
	IL_7383: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_7388: ldfld class Card InGameCard::Model
	IL_738d: ldfld class OnKillEffects Card::OnKill
	IL_7392: ldfld int32 OnKillEffects::DrawnCards
	IL_7397: ldc.i4.0
	IL_7398: ble.s IL_73bc

	// 					<bonusDrawnCards>5__21 += selectedCard.Model.OnKill.DrawnCards;
	IL_739a: ldarg.0
	IL_739b: ldarg.0
	IL_739c: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDrawnCards>5__21'
	IL_73a1: ldarg.0
	IL_73a2: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_73a7: ldfld class Card InGameCard::Model
	IL_73ac: ldfld class OnKillEffects Card::OnKill
	IL_73b1: ldfld int32 OnKillEffects::DrawnCards
	IL_73b6: add
	IL_73b7: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDrawnCards>5__21'

	// 			if (<onKillEffects>5__29.Count > 0)
	IL_73bc: ldarg.0
	IL_73bd: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
	IL_73c2: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Count()
	IL_73c7: ldc.i4.0
	IL_73c8: ble IL_77ed

	// 				for (int num65 = 0; num65 < <onKillEffects>5__29.Count; num65++)
	IL_73cd: ldc.i4.0
	IL_73ce: stloc.s 72
	// 					if (Random.Range(0, 100) >= <onKillEffects>5__29[num65].ChanceToTrigger)
	IL_73d0: br IL_77db
	// loop start (head: IL_77db)
		IL_73d5: ldc.i4.0
		IL_73d6: ldc.i4.s 100
		IL_73d8: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
		IL_73dd: ldarg.0
		IL_73de: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
		IL_73e3: ldloc.s 72
		IL_73e5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
		IL_73ea: ldfld int32 OnKillEffects::ChanceToTrigger
		IL_73ef: bge IL_77d5

		// 					if (<onKillEffects>5__29[num65].RegainedHP != 0)
		IL_73f4: ldarg.0
		IL_73f5: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
		IL_73fa: ldloc.s 72
		IL_73fc: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
		IL_7401: ldfld int32 OnKillEffects::RegainedHP
		IL_7406: brfalse.s IL_7427

		// 						<bonusRegainedHealth>5__18 += <onKillEffects>5__29[num65].RegainedHP;
		IL_7408: ldarg.0
		IL_7409: ldarg.0
		IL_740a: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusRegainedHealth>5__18'
		IL_740f: ldarg.0
		IL_7410: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
		IL_7415: ldloc.s 72
		IL_7417: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
		IL_741c: ldfld int32 OnKillEffects::RegainedHP
		IL_7421: add
		IL_7422: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusRegainedHealth>5__18'

		// 					if (<onKillEffects>5__29[num65].RegainedStamina != 0)
		IL_7427: ldarg.0
		IL_7428: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
		IL_742d: ldloc.s 72
		IL_742f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
		IL_7434: ldfld int32 OnKillEffects::RegainedStamina
		IL_7439: brfalse.s IL_745a

		// 						<bonusRegainedStamina>5__19 += <onKillEffects>5__29[num65].RegainedStamina;
		IL_743b: ldarg.0
		IL_743c: ldarg.0
		IL_743d: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusRegainedStamina>5__19'
		IL_7442: ldarg.0
		IL_7443: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
		IL_7448: ldloc.s 72
		IL_744a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
		IL_744f: ldfld int32 OnKillEffects::RegainedStamina
		IL_7454: add
		IL_7455: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusRegainedStamina>5__19'

		// 					if (<onKillEffects>5__29[num65].EarnedGold > 0)
		IL_745a: ldarg.0
		IL_745b: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
		IL_7460: ldloc.s 72
		IL_7462: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
		IL_7467: ldfld int32 OnKillEffects::EarnedGold
		IL_746c: ldc.i4.0
		IL_746d: ble.s IL_748e

		// 						<bonusRegainedStamina>5__19 += <onKillEffects>5__29[num65].EarnedGold;
		IL_746f: ldarg.0
		IL_7470: ldarg.0
		IL_7471: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusRegainedStamina>5__19'
		IL_7476: ldarg.0
		IL_7477: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
		IL_747c: ldloc.s 72
		IL_747e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
		IL_7483: ldfld int32 OnKillEffects::EarnedGold
		IL_7488: add
		IL_7489: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusRegainedStamina>5__19'

		// 					if (<onKillEffects>5__29[num65].RegainedSpecialStats != null && <onKillEffects>5__29[num65].RegainedSpecialStats.Length != 0)
		IL_748e: ldarg.0
		IL_748f: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
		IL_7494: ldloc.s 72
		IL_7496: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
		IL_749b: ldfld class SpecialStatEffect[] OnKillEffects::RegainedSpecialStats
		IL_74a0: brfalse IL_7566

		IL_74a5: ldarg.0
		IL_74a6: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
		IL_74ab: ldloc.s 72
		IL_74ad: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
		IL_74b2: ldfld class SpecialStatEffect[] OnKillEffects::RegainedSpecialStats
		IL_74b7: ldlen
		IL_74b8: brfalse IL_7566

		// 						for (int num66 = 0; num66 < <onKillEffects>5__29[num65].RegainedSpecialStats.Length; num66++)
		IL_74bd: ldc.i4.0
		IL_74be: stloc.s 73
		// 							for (int num67 = 0; num67 < <specialEffects>5__30.Count; num67++)
		IL_74c0: br IL_754b
		// loop start (head: IL_754b)
			IL_74c5: ldc.i4.0
			IL_74c6: stloc.s 74
			// 								if (<onKillEffects>5__29[num65].RegainedSpecialStats[num66].Stat == <specialEffects>5__30[num67].Stat)
			IL_74c8: br.s IL_7536
			// loop start (head: IL_7536)
				IL_74ca: ldarg.0
				IL_74cb: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
				IL_74d0: ldloc.s 72
				IL_74d2: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
				IL_74d7: ldfld class SpecialStatEffect[] OnKillEffects::RegainedSpecialStats
				IL_74dc: ldloc.s 73
				IL_74de: ldelem.ref
				IL_74df: ldfld class SpecialStat SpecialStatEffect::Stat
				IL_74e4: ldarg.0
				IL_74e5: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
				IL_74ea: ldloc.s 74
				IL_74ec: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Item(int32)
				IL_74f1: ldfld class SpecialStat SpecialStatEffect::Stat
				IL_74f6: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
				IL_74fb: brfalse.s IL_7530

				// 									<specialEffects>5__30[num67].Effect += <onKillEffects>5__29[num65].RegainedSpecialStats[num66].Effect;
				IL_74fd: ldarg.0
				IL_74fe: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
				IL_7503: ldloc.s 74
				IL_7505: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Item(int32)
				IL_750a: dup
				IL_750b: ldfld int32 SpecialStatEffect::Effect
				IL_7510: ldarg.0
				IL_7511: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
				IL_7516: ldloc.s 72
				IL_7518: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
				IL_751d: ldfld class SpecialStatEffect[] OnKillEffects::RegainedSpecialStats
				IL_7522: ldloc.s 73
				IL_7524: ldelem.ref
				IL_7525: ldfld int32 SpecialStatEffect::Effect
				IL_752a: add
				IL_752b: stfld int32 SpecialStatEffect::Effect

				// 							for (int num67 = 0; num67 < <specialEffects>5__30.Count; num67++)
				IL_7530: ldloc.s 74
				IL_7532: ldc.i4.1
				IL_7533: add
				IL_7534: stloc.s 74

				// 							for (int num67 = 0; num67 < <specialEffects>5__30.Count; num67++)
				IL_7536: ldloc.s 74
				IL_7538: ldarg.0
				IL_7539: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
				IL_753e: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Count()
				IL_7543: blt.s IL_74ca
			// end loop

			// 						for (int num66 = 0; num66 < <onKillEffects>5__29[num65].RegainedSpecialStats.Length; num66++)
			IL_7545: ldloc.s 73
			IL_7547: ldc.i4.1
			IL_7548: add
			IL_7549: stloc.s 73

			// 						for (int num66 = 0; num66 < <onKillEffects>5__29[num65].RegainedSpecialStats.Length; num66++)
			IL_754b: ldloc.s 73
			IL_754d: ldarg.0
			IL_754e: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
			IL_7553: ldloc.s 72
			IL_7555: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
			IL_755a: ldfld class SpecialStatEffect[] OnKillEffects::RegainedSpecialStats
			IL_755f: ldlen
			IL_7560: conv.i4
			IL_7561: blt IL_74c5
		// end loop

		// 					if (<onKillEffects>5__29[num65].HiddenVariablesEffects != null && <onKillEffects>5__29[num65].HiddenVariablesEffects.Length != 0)
		IL_7566: ldarg.0
		IL_7567: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
		IL_756c: ldloc.s 72
		IL_756e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
		IL_7573: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
		IL_7578: brfalse IL_77a1

		IL_757d: ldarg.0
		IL_757e: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
		IL_7583: ldloc.s 72
		IL_7585: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
		IL_758a: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
		IL_758f: ldlen
		IL_7590: brfalse IL_77a1

		// 						for (int num68 = 0; num68 < <onKillEffects>5__29[num65].HiddenVariablesEffects.Length; num68++)
		IL_7595: ldc.i4.0
		IL_7596: stloc.s 75
		// 							if (!<onKillEffects>5__29[num65].HiddenVariablesEffects[num68].Variable || (!<onKillEffects>5__29[num65].HiddenVariablesEffects[num68].Variable.UpdateConditions.VariableIsUpdated && !<onKillEffects>5__29[num65].HiddenVariablesEffects[num68].ForceModification))
		IL_7598: br IL_7786
		// loop start (head: IL_7786)
			IL_759d: ldarg.0
			IL_759e: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
			IL_75a3: ldloc.s 72
			IL_75a5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
			IL_75aa: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
			IL_75af: ldloc.s 75
			IL_75b1: ldelem.ref
			IL_75b2: ldfld class GameVar HiddenVarEffect::Variable
			IL_75b7: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_75bc: brfalse IL_7780

			IL_75c1: ldarg.0
			IL_75c2: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
			IL_75c7: ldloc.s 72
			IL_75c9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
			IL_75ce: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
			IL_75d3: ldloc.s 75
			IL_75d5: ldelem.ref
			IL_75d6: ldfld class GameVar HiddenVarEffect::Variable
			IL_75db: ldfld class VarConditions GameVar::UpdateConditions
			IL_75e0: callvirt instance bool VarConditions::get_VariableIsUpdated()
			IL_75e5: brtrue.s IL_7606

			// 							if (<hiddenVarEffects>5__32.Count == 0)
			IL_75e7: ldarg.0
			IL_75e8: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
			IL_75ed: ldloc.s 72
			IL_75ef: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
			IL_75f4: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
			IL_75f9: ldloc.s 75
			IL_75fb: ldelem.ref
			IL_75fc: ldfld bool HiddenVarEffect::ForceModification
			IL_7601: brfalse IL_7780

			IL_7606: ldarg.0
			IL_7607: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_760c: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
			IL_7611: brtrue.s IL_765a

			// 								<hiddenVarEffects>5__32.Add(new HiddenVarEffect());
			IL_7613: ldarg.0
			IL_7614: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_7619: newobj instance void HiddenVarEffect::.ctor()
			IL_761e: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::Add(!0)
			// 								<hiddenVarEffects>5__32[<hiddenVarEffects>5__32.Count - 1].Variable = <onKillEffects>5__29[num65].HiddenVariablesEffects[num68].Variable;
			IL_7623: ldarg.0
			IL_7624: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_7629: ldarg.0
			IL_762a: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_762f: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
			IL_7634: ldc.i4.1
			IL_7635: sub
			IL_7636: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
			IL_763b: ldarg.0
			IL_763c: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
			IL_7641: ldloc.s 72
			IL_7643: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
			IL_7648: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
			IL_764d: ldloc.s 75
			IL_764f: ldelem.ref
			IL_7650: ldfld class GameVar HiddenVarEffect::Variable
			IL_7655: stfld class GameVar HiddenVarEffect::Variable

			// 							for (int num69 = 0; num69 < <hiddenVarEffects>5__32.Count; num69++)
			IL_765a: ldc.i4.0
			IL_765b: stloc.s 76
			// 								if (<onKillEffects>5__29[num65].HiddenVariablesEffects[num68].Variable == <hiddenVarEffects>5__32[num69].Variable)
			IL_765d: br IL_776e
			// loop start (head: IL_776e)
				IL_7662: ldarg.0
				IL_7663: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
				IL_7668: ldloc.s 72
				IL_766a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
				IL_766f: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
				IL_7674: ldloc.s 75
				IL_7676: ldelem.ref
				IL_7677: ldfld class GameVar HiddenVarEffect::Variable
				IL_767c: ldarg.0
				IL_767d: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
				IL_7682: ldloc.s 76
				IL_7684: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
				IL_7689: ldfld class GameVar HiddenVarEffect::Variable
				IL_768e: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
				IL_7693: brfalse.s IL_76cd

				// 									<hiddenVarEffects>5__32[num69].Effect += <onKillEffects>5__29[num65].HiddenVariablesEffects[num68].ComputeEffect();
				IL_7695: ldarg.0
				IL_7696: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
				IL_769b: ldloc.s 76
				IL_769d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
				IL_76a2: dup
				IL_76a3: ldfld int32 HiddenVarEffect::Effect
				IL_76a8: ldarg.0
				IL_76a9: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
				IL_76ae: ldloc.s 72
				IL_76b0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
				IL_76b5: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
				IL_76ba: ldloc.s 75
				IL_76bc: ldelem.ref
				IL_76bd: callvirt instance int32 HiddenVarEffect::ComputeEffect()
				IL_76c2: add
				IL_76c3: stfld int32 HiddenVarEffect::Effect
				// 									break;
				IL_76c8: br IL_7780

				// 								if (num69 == <hiddenVarEffects>5__32.Count - 1)
				IL_76cd: ldloc.s 76
				IL_76cf: ldarg.0
				IL_76d0: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
				IL_76d5: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
				IL_76da: ldc.i4.1
				IL_76db: sub
				IL_76dc: bne.un IL_7768

				// 									<hiddenVarEffects>5__32.Add(new HiddenVarEffect());
				IL_76e1: ldarg.0
				IL_76e2: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
				IL_76e7: newobj instance void HiddenVarEffect::.ctor()
				IL_76ec: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::Add(!0)
				// 									<hiddenVarEffects>5__32[<hiddenVarEffects>5__32.Count - 1].Variable = <onKillEffects>5__29[num65].HiddenVariablesEffects[num68].Variable;
				IL_76f1: ldarg.0
				IL_76f2: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
				IL_76f7: ldarg.0
				IL_76f8: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
				IL_76fd: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
				IL_7702: ldc.i4.1
				IL_7703: sub
				IL_7704: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
				IL_7709: ldarg.0
				IL_770a: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
				IL_770f: ldloc.s 72
				IL_7711: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
				IL_7716: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
				IL_771b: ldloc.s 75
				IL_771d: ldelem.ref
				IL_771e: ldfld class GameVar HiddenVarEffect::Variable
				IL_7723: stfld class GameVar HiddenVarEffect::Variable
				// 									<hiddenVarEffects>5__32[<hiddenVarEffects>5__32.Count - 1].Effect += <onKillEffects>5__29[num65].HiddenVariablesEffects[num68].ComputeEffect();
				IL_7728: ldarg.0
				IL_7729: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
				IL_772e: ldarg.0
				IL_772f: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
				IL_7734: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
				IL_7739: ldc.i4.1
				IL_773a: sub
				IL_773b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
				IL_7740: dup
				IL_7741: ldfld int32 HiddenVarEffect::Effect
				IL_7746: ldarg.0
				IL_7747: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
				IL_774c: ldloc.s 72
				IL_774e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
				IL_7753: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
				IL_7758: ldloc.s 75
				IL_775a: ldelem.ref
				IL_775b: callvirt instance int32 HiddenVarEffect::ComputeEffect()
				IL_7760: add
				IL_7761: stfld int32 HiddenVarEffect::Effect
				// 									break;
				IL_7766: br.s IL_7780

				// 							for (int num69 = 0; num69 < <hiddenVarEffects>5__32.Count; num69++)
				IL_7768: ldloc.s 76
				IL_776a: ldc.i4.1
				IL_776b: add
				IL_776c: stloc.s 76

				// 							for (int num69 = 0; num69 < <hiddenVarEffects>5__32.Count; num69++)
				IL_776e: ldloc.s 76
				IL_7770: ldarg.0
				IL_7771: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
				IL_7776: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
				IL_777b: blt IL_7662
			// end loop

			// 						for (int num68 = 0; num68 < <onKillEffects>5__29[num65].HiddenVariablesEffects.Length; num68++)
			IL_7780: ldloc.s 75
			IL_7782: ldc.i4.1
			IL_7783: add
			IL_7784: stloc.s 75

			// 						for (int num68 = 0; num68 < <onKillEffects>5__29[num65].HiddenVariablesEffects.Length; num68++)
			IL_7786: ldloc.s 75
			IL_7788: ldarg.0
			IL_7789: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
			IL_778e: ldloc.s 72
			IL_7790: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
			IL_7795: ldfld class HiddenVarEffect[] OnKillEffects::HiddenVariablesEffects
			IL_779a: ldlen
			IL_779b: conv.i4
			IL_779c: blt IL_759d
		// end loop

		// 					if (<onKillEffects>5__29[num65].DrawnCards > 0)
		IL_77a1: ldarg.0
		IL_77a2: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
		IL_77a7: ldloc.s 72
		IL_77a9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
		IL_77ae: ldfld int32 OnKillEffects::DrawnCards
		IL_77b3: ldc.i4.0
		IL_77b4: ble.s IL_77d5

		// 						<bonusDrawnCards>5__21 += <onKillEffects>5__29[num65].DrawnCards;
		IL_77b6: ldarg.0
		IL_77b7: ldarg.0
		IL_77b8: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDrawnCards>5__21'
		IL_77bd: ldarg.0
		IL_77be: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
		IL_77c3: ldloc.s 72
		IL_77c5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Item(int32)
		IL_77ca: ldfld int32 OnKillEffects::DrawnCards
		IL_77cf: add
		IL_77d0: stfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDrawnCards>5__21'

		// 				for (int num65 = 0; num65 < <onKillEffects>5__29.Count; num65++)
		IL_77d5: ldloc.s 72
		IL_77d7: ldc.i4.1
		IL_77d8: add
		IL_77d9: stloc.s 72

		// 				for (int num65 = 0; num65 < <onKillEffects>5__29.Count; num65++)
		IL_77db: ldloc.s 72
		IL_77dd: ldarg.0
		IL_77de: ldfld class [netstandard]System.Collections.Generic.List`1<class OnKillEffects> GamePlayer/'<PlayCard>d__194'::'<onKillEffects>5__29'
		IL_77e3: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class OnKillEffects>::get_Count()
		IL_77e8: blt IL_73d5
	// end loop

	// 		<i>5__46++;
	IL_77ed: ldarg.0
	IL_77ee: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_77f3: stloc.s 35
	// 		if (<i>5__46 < <secondaryTargets>5__49.Count)
	IL_77f5: ldarg.0
	IL_77f6: ldloc.s 35
	IL_77f8: ldc.i4.1
	IL_77f9: add
	IL_77fa: stfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'

	IL_77ff: ldarg.0
	IL_7800: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_7805: ldarg.0
	IL_7806: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'
	IL_780b: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_7810: blt IL_6a3d

	// 		if (flag5)
	IL_7815: ldloc.s 59
	IL_7817: brfalse IL_78f9

	// 			<i>5__46 = 0;
	IL_781c: ldarg.0
	IL_781d: ldc.i4.0
	IL_781e: stfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	// 			goto IL_78de;
	IL_7823: br IL_78de

	// 			if (<i>5__46 == gamePlayer.CurrentRoom.CurrentEnemies.Count - 1)
	IL_7828: ldarg.0
	IL_7829: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_782e: ldloc.1
	IL_782f: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7834: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7839: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_783e: ldc.i4.1
	IL_783f: sub
	IL_7840: bne.un.s IL_7893

	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.CurrentRoom.CurrentEnemies[<i>5__46].gameObject, gamePlayer.CalculateEnemyPos(<i>5__46), gamePlayer.CardTravellingTime));
	IL_7842: ldarg.0
	IL_7843: ldloc.1
	IL_7844: ldloc.1
	IL_7845: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_784a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_784f: ldarg.0
	IL_7850: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_7855: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_785a: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_785f: ldloc.1
	IL_7860: ldarg.0
	IL_7861: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_7866: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_786b: ldloc.1
	IL_786c: ldfld float32 GamePlayer::CardTravellingTime
	IL_7871: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_7876: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_787b: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 				<>1__state = 33;
	IL_7880: ldarg.0
	IL_7881: ldc.i4.s 33
	IL_7883: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 				return true;
	IL_7888: ldc.i4.1
	IL_7889: ret

	// 		<>1__state = -1;
	IL_788a: ldarg.0
	IL_788b: ldc.i4.m1
	IL_788c: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		goto IL_78cc;
	IL_7891: br.s IL_78cc

	// 			gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.CurrentRoom.CurrentEnemies[<i>5__46].gameObject, gamePlayer.CalculateEnemyPos(<i>5__46), gamePlayer.CardTravellingTime));
	IL_7893: ldloc.1
	IL_7894: ldloc.1
	IL_7895: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_789a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_789f: ldarg.0
	IL_78a0: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_78a5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_78aa: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_78af: ldloc.1
	IL_78b0: ldarg.0
	IL_78b1: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_78b6: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_78bb: ldloc.1
	IL_78bc: ldfld float32 GamePlayer::CardTravellingTime
	IL_78c1: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_78c6: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_78cb: pop

	// 		<i>5__46++;
	IL_78cc: ldarg.0
	IL_78cd: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_78d2: stloc.s 35
	// 		if (<i>5__46 < gamePlayer.CurrentRoom.CurrentEnemies.Count)
	IL_78d4: ldarg.0
	IL_78d5: ldloc.s 35
	IL_78d7: ldc.i4.1
	IL_78d8: add
	IL_78d9: stfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'

	IL_78de: ldarg.0
	IL_78df: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<i>5__46'
	IL_78e4: ldloc.1
	IL_78e5: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_78ea: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_78ef: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_78f4: blt IL_7828

	// 		<dodged>5__40 = null;
	IL_78f9: ldarg.0
	IL_78fa: ldnull
	IL_78fb: stfld bool[] GamePlayer/'<PlayCard>d__194'::'<dodged>5__40'
	// 		<totalDmg>5__42 = null;
	IL_7900: ldarg.0
	IL_7901: ldnull
	IL_7902: stfld int32[] GamePlayer/'<PlayCard>d__194'::'<totalDmg>5__42'

	// 		<secondaryTargets>5__49 = null;
	IL_7907: ldarg.0
	IL_7908: ldnull
	IL_7909: stfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<PlayCard>d__194'::'<secondaryTargets>5__49'

	// 		if (selectedCard.Model.Targeting == TargetTypes.Self)
	IL_790e: ldarg.0
	IL_790f: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_7914: ldfld class Card InGameCard::Model
	IL_7919: ldfld valuetype TargetTypes Card::Targeting
	IL_791e: brtrue IL_7a96

	// 			int absorbedAmt = selectedCard.CurrentDamage + <bonusDamage>5__11 - gamePlayer.TotalDamageTaken(selectedCard.CurrentDamage + <bonusDamage>5__11, selectedCard.CurrentArmorPiercing);
	IL_7923: ldarg.0
	IL_7924: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_7929: callvirt instance int32 InGameCard::get_CurrentDamage()
	IL_792e: ldarg.0
	IL_792f: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDamage>5__11'
	IL_7934: add
	IL_7935: ldloc.1
	IL_7936: ldarg.0
	IL_7937: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_793c: callvirt instance int32 InGameCard::get_CurrentDamage()
	IL_7941: ldarg.0
	IL_7942: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDamage>5__11'
	IL_7947: add
	IL_7948: ldarg.0
	IL_7949: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_794e: callvirt instance int32 InGameCard::get_CurrentArmorPiercing()
	IL_7953: call instance int32 GamePlayer::TotalDamageTaken(int32, int32)
	IL_7958: sub
	IL_7959: stloc.s 77
	// 			gamePlayer.Stats.CurrentHP -= gamePlayer.TotalDamageTaken(selectedCard.CurrentDamage + <bonusDamage>5__11, selectedCard.CurrentArmorPiercing);
	IL_795b: ldloc.1
	IL_795c: ldfld class PlayerStats GamePlayer::Stats
	IL_7961: dup
	IL_7962: ldfld int32 PlayerStats::CurrentHP
	IL_7967: ldloc.1
	IL_7968: ldarg.0
	IL_7969: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_796e: callvirt instance int32 InGameCard::get_CurrentDamage()
	IL_7973: ldarg.0
	IL_7974: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDamage>5__11'
	IL_7979: add
	IL_797a: ldarg.0
	IL_797b: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_7980: callvirt instance int32 InGameCard::get_CurrentArmorPiercing()
	IL_7985: call instance int32 GamePlayer::TotalDamageTaken(int32, int32)
	IL_798a: sub
	IL_798b: stfld int32 PlayerStats::CurrentHP
	// 			gamePlayer.StartCoroutine(gamePlayer.PlayHealthChangeFeedback(gamePlayer.TotalDamageTaken(selectedCard.CurrentDamage + <bonusDamage>5__11, selectedCard.CurrentArmorPiercing), positive: false, absorbedAmt, noCard: false, gamePlayer.PlayedCardPos.position, gamePlayer.Stats.CurrentHP));
	IL_7990: ldloc.1
	IL_7991: ldloc.1
	IL_7992: ldloc.1
	IL_7993: ldarg.0
	IL_7994: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_7999: callvirt instance int32 InGameCard::get_CurrentDamage()
	IL_799e: ldarg.0
	IL_799f: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDamage>5__11'
	IL_79a4: add
	IL_79a5: ldarg.0
	IL_79a6: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_79ab: callvirt instance int32 InGameCard::get_CurrentArmorPiercing()
	IL_79b0: call instance int32 GamePlayer::TotalDamageTaken(int32, int32)
	IL_79b5: ldc.i4.0
	IL_79b6: ldloc.s 77
	IL_79b8: ldc.i4.0
	IL_79b9: ldloc.1
	IL_79ba: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_79bf: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_79c4: ldloc.1
	IL_79c5: ldfld class PlayerStats GamePlayer::Stats
	IL_79ca: ldfld int32 PlayerStats::CurrentHP
	IL_79cf: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayHealthChangeFeedback(int32, bool, int32, bool, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, int32)
	IL_79d4: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_79d9: pop
	// 			if (selectedCard.CurrentStun > 0)
	IL_79da: ldarg.0
	IL_79db: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_79e0: callvirt instance int32 InGameCard::get_CurrentStun()
	IL_79e5: ldc.i4.0
	IL_79e6: ble IL_7a96

	// 				List<InGameCard> list2 = new List<InGameCard>();
	IL_79eb: newobj instance void class [netstandard]System.Collections.Generic.List`1<class InGameCard>::.ctor()
	IL_79f0: stloc.s 78
	// 				list2.AddRange(gamePlayer.PlayerHand);
	IL_79f2: ldloc.s 78
	IL_79f4: ldloc.1
	IL_79f5: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_79fa: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameCard>::AddRange(class [netstandard]System.Collections.Generic.IEnumerable`1<!0>)
	// 				if (!specialUse)
	IL_79ff: ldarg.0
	IL_7a00: ldfld bool GamePlayer/'<PlayCard>d__194'::specialUse
	IL_7a05: brtrue.s IL_7a15

	// 					list2.Remove(selectedCard);
	IL_7a07: ldloc.s 78
	IL_7a09: ldarg.0
	IL_7a0a: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_7a0f: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameCard>::Remove(!0)
	IL_7a14: pop

	// 				if (list2.Count > 0)
	IL_7a15: ldloc.s 78
	IL_7a17: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_7a1c: ldc.i4.0
	IL_7a1d: ble.s IL_7a96

	// 					int index = Random.Range(0, gamePlayer.PlayerHand.Count);
	IL_7a1f: ldc.i4.0
	IL_7a20: ldloc.1
	IL_7a21: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_7a26: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_7a2b: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
	IL_7a30: stloc.s 79
	// 					gamePlayer.PlayerHand[index].transform.position = gamePlayer.DeckPos.position;
	IL_7a32: ldloc.1
	IL_7a33: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_7a38: ldloc.s 79
	IL_7a3a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_7a3f: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_7a44: ldloc.1
	IL_7a45: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::DeckPos
	IL_7a4a: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_7a4f: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 					gamePlayer.PlayerHand[index].Graphics.gameObject.SetActive(value: false);
	IL_7a54: ldloc.1
	IL_7a55: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_7a5a: ldloc.s 79
	IL_7a5c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_7a61: ldfld class CardGraphics InGameCard::Graphics
	IL_7a66: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_7a6b: ldc.i4.0
	IL_7a6c: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// 					gamePlayer.PlayedCards.Add(gamePlayer.PlayerHand[index]);
	IL_7a71: ldloc.1
	IL_7a72: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayedCards
	IL_7a77: ldloc.1
	IL_7a78: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_7a7d: ldloc.s 79
	IL_7a7f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_7a84: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameCard>::Add(!0)
	// 					gamePlayer.PlayerHand.RemoveAt(index);
	IL_7a89: ldloc.1
	IL_7a8a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_7a8f: ldloc.s 79
	IL_7a91: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameCard>::RemoveAt(int32)

	// 		if (selectedCard.Model.CancelledCardEffects != null && selectedCard.Model.CancelledCardEffects.Length != 0)
	IL_7a96: ldarg.0
	IL_7a97: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_7a9c: ldfld class Card InGameCard::Model
	IL_7aa1: ldfld class Card[] Card::CancelledCardEffects
	IL_7aa6: brfalse.s IL_7b14

	IL_7aa8: ldarg.0
	IL_7aa9: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_7aae: ldfld class Card InGameCard::Model
	IL_7ab3: ldfld class Card[] Card::CancelledCardEffects
	IL_7ab8: ldlen
	IL_7ab9: brfalse.s IL_7b14

	// 			for (int num6 = 0; num6 < selectedCard.Model.CancelledCardEffects.Length; num6++)
	IL_7abb: ldc.i4.0
	IL_7abc: stloc.s 80
	// 				if ((bool)selectedCard.Model.CancelledCardEffects[num6])
	IL_7abe: br.s IL_7afe
	// loop start (head: IL_7afe)
		IL_7ac0: ldarg.0
		IL_7ac1: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_7ac6: ldfld class Card InGameCard::Model
		IL_7acb: ldfld class Card[] Card::CancelledCardEffects
		IL_7ad0: ldloc.s 80
		IL_7ad2: ldelem.ref
		IL_7ad3: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_7ad8: brfalse.s IL_7af8

		// 					gamePlayer.RemoveEffectsFrom(selectedCard.Model.CancelledCardEffects[num6].name);
		IL_7ada: ldloc.1
		IL_7adb: ldarg.0
		IL_7adc: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_7ae1: ldfld class Card InGameCard::Model
		IL_7ae6: ldfld class Card[] Card::CancelledCardEffects
		IL_7aeb: ldloc.s 80
		IL_7aed: ldelem.ref
		IL_7aee: callvirt instance string [UnityEngine.CoreModule]UnityEngine.Object::get_name()
		IL_7af3: call instance void GamePlayer::RemoveEffectsFrom(string)

		// 			for (int num6 = 0; num6 < selectedCard.Model.CancelledCardEffects.Length; num6++)
		IL_7af8: ldloc.s 80
		IL_7afa: ldc.i4.1
		IL_7afb: add
		IL_7afc: stloc.s 80

		// 			for (int num6 = 0; num6 < selectedCard.Model.CancelledCardEffects.Length; num6++)
		IL_7afe: ldloc.s 80
		IL_7b00: ldarg.0
		IL_7b01: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_7b06: ldfld class Card InGameCard::Model
		IL_7b0b: ldfld class Card[] Card::CancelledCardEffects
		IL_7b10: ldlen
		IL_7b11: conv.i4
		IL_7b12: blt.s IL_7ac0
	// end loop

	// 		if (<cancelledCardEffects>5__35.Count > 0)
	IL_7b14: ldarg.0
	IL_7b15: ldfld class [netstandard]System.Collections.Generic.List`1<class Card> GamePlayer/'<PlayCard>d__194'::'<cancelledCardEffects>5__35'
	IL_7b1a: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class Card>::get_Count()
	IL_7b1f: ldc.i4.0
	IL_7b20: ble.s IL_7b68

	// 			for (int num7 = 0; num7 < <cancelledCardEffects>5__35.Count; num7++)
	IL_7b22: ldc.i4.0
	IL_7b23: stloc.s 81
	// 				if ((bool)<cancelledCardEffects>5__35[num7])
	IL_7b25: br.s IL_7b59
	// loop start (head: IL_7b59)
		IL_7b27: ldarg.0
		IL_7b28: ldfld class [netstandard]System.Collections.Generic.List`1<class Card> GamePlayer/'<PlayCard>d__194'::'<cancelledCardEffects>5__35'
		IL_7b2d: ldloc.s 81
		IL_7b2f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class Card>::get_Item(int32)
		IL_7b34: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_7b39: brfalse.s IL_7b53

		// 					gamePlayer.RemoveEffectsFrom(<cancelledCardEffects>5__35[num7].name);
		IL_7b3b: ldloc.1
		IL_7b3c: ldarg.0
		IL_7b3d: ldfld class [netstandard]System.Collections.Generic.List`1<class Card> GamePlayer/'<PlayCard>d__194'::'<cancelledCardEffects>5__35'
		IL_7b42: ldloc.s 81
		IL_7b44: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class Card>::get_Item(int32)
		IL_7b49: callvirt instance string [UnityEngine.CoreModule]UnityEngine.Object::get_name()
		IL_7b4e: call instance void GamePlayer::RemoveEffectsFrom(string)

		// 			for (int num7 = 0; num7 < <cancelledCardEffects>5__35.Count; num7++)
		IL_7b53: ldloc.s 81
		IL_7b55: ldc.i4.1
		IL_7b56: add
		IL_7b57: stloc.s 81

		// 			for (int num7 = 0; num7 < <cancelledCardEffects>5__35.Count; num7++)
		IL_7b59: ldloc.s 81
		IL_7b5b: ldarg.0
		IL_7b5c: ldfld class [netstandard]System.Collections.Generic.List`1<class Card> GamePlayer/'<PlayCard>d__194'::'<cancelledCardEffects>5__35'
		IL_7b61: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class Card>::get_Count()
		IL_7b66: blt.s IL_7b27
	// end loop

	// 		if (selectedCard.Model.CancelledEnemyEffects != null && selectedCard.Model.CancelledEnemyEffects.Length != 0)
	IL_7b68: ldarg.0
	IL_7b69: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_7b6e: ldfld class Card InGameCard::Model
	IL_7b73: ldfld class Enemy[] Card::CancelledEnemyEffects
	IL_7b78: brfalse.s IL_7be6

	IL_7b7a: ldarg.0
	IL_7b7b: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_7b80: ldfld class Card InGameCard::Model
	IL_7b85: ldfld class Enemy[] Card::CancelledEnemyEffects
	IL_7b8a: ldlen
	IL_7b8b: brfalse.s IL_7be6

	// 			for (int num8 = 0; num8 < selectedCard.Model.CancelledEnemyEffects.Length; num8++)
	IL_7b8d: ldc.i4.0
	IL_7b8e: stloc.s 82
	// 				if ((bool)selectedCard.Model.CancelledEnemyEffects[num8])
	IL_7b90: br.s IL_7bd0
	// loop start (head: IL_7bd0)
		IL_7b92: ldarg.0
		IL_7b93: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_7b98: ldfld class Card InGameCard::Model
		IL_7b9d: ldfld class Enemy[] Card::CancelledEnemyEffects
		IL_7ba2: ldloc.s 82
		IL_7ba4: ldelem.ref
		IL_7ba5: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_7baa: brfalse.s IL_7bca

		// 					gamePlayer.RemoveEffectsFrom(selectedCard.Model.CancelledEnemyEffects[num8].name);
		IL_7bac: ldloc.1
		IL_7bad: ldarg.0
		IL_7bae: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_7bb3: ldfld class Card InGameCard::Model
		IL_7bb8: ldfld class Enemy[] Card::CancelledEnemyEffects
		IL_7bbd: ldloc.s 82
		IL_7bbf: ldelem.ref
		IL_7bc0: callvirt instance string [UnityEngine.CoreModule]UnityEngine.Object::get_name()
		IL_7bc5: call instance void GamePlayer::RemoveEffectsFrom(string)

		// 			for (int num8 = 0; num8 < selectedCard.Model.CancelledEnemyEffects.Length; num8++)
		IL_7bca: ldloc.s 82
		IL_7bcc: ldc.i4.1
		IL_7bcd: add
		IL_7bce: stloc.s 82

		// 			for (int num8 = 0; num8 < selectedCard.Model.CancelledEnemyEffects.Length; num8++)
		IL_7bd0: ldloc.s 82
		IL_7bd2: ldarg.0
		IL_7bd3: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_7bd8: ldfld class Card InGameCard::Model
		IL_7bdd: ldfld class Enemy[] Card::CancelledEnemyEffects
		IL_7be2: ldlen
		IL_7be3: conv.i4
		IL_7be4: blt.s IL_7b92
	// end loop

	// 		specialEffectsGraphics = null;
	IL_7be6: ldnull
	IL_7be7: stloc.2
	// 		if (selectedCard.Model.CardEffects.Length != 0)
	IL_7be8: ldarg.0
	IL_7be9: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_7bee: ldfld class Card InGameCard::Model
	IL_7bf3: ldfld class CardEffect[] Card::CardEffects
	IL_7bf8: ldlen
	IL_7bf9: brfalse IL_7f51

	// 			int num9 = 0;
	IL_7bfe: ldc.i4.0
	IL_7bff: stloc.s 83
	// 			for (int num10 = 0; num10 < selectedCard.Model.CardEffects.Length; num10++)
	IL_7c01: ldc.i4.0
	IL_7c02: stloc.s 84
	// 				if (selectedCard.Model.CardEffects[num10].WorkOnlyOnImpact && !<impactedEnemy>5__38)
	IL_7c04: br IL_7f38
	// loop start (head: IL_7f38)
		IL_7c09: ldarg.0
		IL_7c0a: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_7c0f: ldfld class Card InGameCard::Model
		IL_7c14: ldfld class CardEffect[] Card::CardEffects
		IL_7c19: ldloc.s 84
		IL_7c1b: ldelem.ref
		IL_7c1c: ldfld bool CardEffect::WorkOnlyOnImpact
		IL_7c21: brfalse.s IL_7c2e

		IL_7c23: ldarg.0
		IL_7c24: ldfld bool GamePlayer/'<PlayCard>d__194'::'<impactedEnemy>5__38'
		IL_7c29: brfalse IL_7f32

		// 				num9 = 0;
		IL_7c2e: ldc.i4.0
		IL_7c2f: stloc.s 83
		// 				if (selectedCard.Model.CardEffects[num10].DurationPerSpecialStat > 0 && selectedCard.Model.SpecialCosts.Length != 0)
		IL_7c31: ldarg.0
		IL_7c32: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_7c37: ldfld class Card InGameCard::Model
		IL_7c3c: ldfld class CardEffect[] Card::CardEffects
		IL_7c41: ldloc.s 84
		IL_7c43: ldelem.ref
		IL_7c44: ldfld int32 CardEffect::DurationPerSpecialStat
		IL_7c49: ldc.i4.0
		IL_7c4a: ble IL_7d25

		IL_7c4f: ldarg.0
		IL_7c50: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_7c55: ldfld class Card InGameCard::Model
		IL_7c5a: ldfld class SpecialStatCost[] Card::SpecialCosts
		IL_7c5f: ldlen
		IL_7c60: brfalse IL_7d25

		// 					for (int num11 = 0; num11 < gamePlayer.Stats.Specials.Count; num11++)
		IL_7c65: ldc.i4.0
		IL_7c66: stloc.s 85
		// 						if (!(gamePlayer.Stats.Specials[num11].Model != selectedCard.Model.SpecialCosts[0].Stat) && gamePlayer.Stats.Specials[num11].CurrentValue > <specialCosts>5__31[num11].StatCost)
		IL_7c68: br IL_7d0e
		// loop start (head: IL_7d0e)
			IL_7c6d: ldloc.1
			IL_7c6e: ldfld class PlayerStats GamePlayer::Stats
			IL_7c73: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_7c78: ldloc.s 85
			IL_7c7a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_7c7f: ldfld class SpecialStat InGameSpecialStat::Model
			IL_7c84: ldarg.0
			IL_7c85: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_7c8a: ldfld class Card InGameCard::Model
			IL_7c8f: ldfld class SpecialStatCost[] Card::SpecialCosts
			IL_7c94: ldc.i4.0
			IL_7c95: ldelem.ref
			IL_7c96: ldfld class SpecialStat SpecialStatCost::Stat
			IL_7c9b: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_7ca0: brtrue.s IL_7d08

			IL_7ca2: ldloc.1
			IL_7ca3: ldfld class PlayerStats GamePlayer::Stats
			IL_7ca8: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_7cad: ldloc.s 85
			IL_7caf: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_7cb4: callvirt instance int32 InGameSpecialStat::get_CurrentValue()
			IL_7cb9: ldarg.0
			IL_7cba: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost> GamePlayer/'<PlayCard>d__194'::'<specialCosts>5__31'
			IL_7cbf: ldloc.s 85
			IL_7cc1: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost>::get_Item(int32)
			IL_7cc6: ldfld int32 SpecialStatCost::StatCost
			IL_7ccb: ble.s IL_7d08

			// 							num9 = gamePlayer.Stats.Specials[num11].CurrentValue * selectedCard.Model.CardEffects[num10].DurationPerSpecialStat;
			IL_7ccd: ldloc.1
			IL_7cce: ldfld class PlayerStats GamePlayer::Stats
			IL_7cd3: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_7cd8: ldloc.s 85
			IL_7cda: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_7cdf: callvirt instance int32 InGameSpecialStat::get_CurrentValue()
			IL_7ce4: ldarg.0
			IL_7ce5: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_7cea: ldfld class Card InGameCard::Model
			IL_7cef: ldfld class CardEffect[] Card::CardEffects
			IL_7cf4: ldloc.s 84
			IL_7cf6: ldelem.ref
			IL_7cf7: ldfld int32 CardEffect::DurationPerSpecialStat
			IL_7cfc: mul
			IL_7cfd: stloc.s 83
			// 							<spendAllSpecialStat>5__37 = true;
			IL_7cff: ldarg.0
			IL_7d00: ldc.i4.1
			IL_7d01: stfld bool GamePlayer/'<PlayCard>d__194'::'<spendAllSpecialStat>5__37'
			// 							break;
			IL_7d06: br.s IL_7d25

			// 					for (int num11 = 0; num11 < gamePlayer.Stats.Specials.Count; num11++)
			IL_7d08: ldloc.s 85
			IL_7d0a: ldc.i4.1
			IL_7d0b: add
			IL_7d0c: stloc.s 85

			// 					for (int num11 = 0; num11 < gamePlayer.Stats.Specials.Count; num11++)
			IL_7d0e: ldloc.s 85
			IL_7d10: ldloc.1
			IL_7d11: ldfld class PlayerStats GamePlayer::Stats
			IL_7d16: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_7d1b: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
			IL_7d20: blt IL_7c6d
		// end loop

		// 				if (!gamePlayer.CanAddCardEffect(selectedCard.Model.name + "_" + num10, selectedCard.Model.CardEffects[num10].Duration + num9))
		IL_7d25: ldloc.1
		IL_7d26: ldarg.0
		IL_7d27: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_7d2c: ldfld class Card InGameCard::Model
		IL_7d31: callvirt instance string [UnityEngine.CoreModule]UnityEngine.Object::get_name()
		IL_7d36: ldstr "_"
		IL_7d3b: ldloca.s 84
		IL_7d3d: call instance string [netstandard]System.Int32::ToString()
		IL_7d42: call string [netstandard]System.String::Concat(string, string, string)
		IL_7d47: ldarg.0
		IL_7d48: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_7d4d: ldfld class Card InGameCard::Model
		IL_7d52: ldfld class CardEffect[] Card::CardEffects
		IL_7d57: ldloc.s 84
		IL_7d59: ldelem.ref
		IL_7d5a: ldfld int32 CardEffect::Duration
		IL_7d5f: ldloc.s 83
		IL_7d61: add
		IL_7d62: call instance bool GamePlayer::CanAddCardEffect(string, int32)
		IL_7d67: brfalse IL_7f32

		// 				if (selectedCard.Model.CardEffects[num10].Exclusive && gamePlayer.CurrentCardEffects.Count > 0)
		IL_7d6c: ldarg.0
		IL_7d6d: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_7d72: ldfld class Card InGameCard::Model
		IL_7d77: ldfld class CardEffect[] Card::CardEffects
		IL_7d7c: ldloc.s 84
		IL_7d7e: ldelem.ref
		IL_7d7f: ldfld bool CardEffect::Exclusive
		IL_7d84: brfalse IL_7e2a

		IL_7d89: ldloc.1
		IL_7d8a: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_7d8f: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Count()
		IL_7d94: ldc.i4.0
		IL_7d95: ble IL_7e2a

		// 					for (int num12 = gamePlayer.CurrentCardEffects.Count - 1; num12 >= 0; num12--)
		IL_7d9a: ldloc.1
		IL_7d9b: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_7da0: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Count()
		IL_7da5: ldc.i4.1
		IL_7da6: sub
		IL_7da7: stloc.s 86
		// 						if (gamePlayer.CurrentCardEffects[num12].Exclusive)
		IL_7da9: br.s IL_7e25
		// loop start (head: IL_7e25)
			IL_7dab: ldloc.1
			IL_7dac: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
			IL_7db1: ldloc.s 86
			IL_7db3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
			IL_7db8: ldfld bool CardEffect::Exclusive
			IL_7dbd: brfalse.s IL_7e1f

			// 							if ((bool)gamePlayer.CurrentCardEffects[num12].AssociatedFeedback)
			IL_7dbf: ldloc.1
			IL_7dc0: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
			IL_7dc5: ldloc.s 86
			IL_7dc7: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
			IL_7dcc: ldfld class SpecialEffectsGraphics CardEffect::AssociatedFeedback
			IL_7dd1: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_7dd6: brfalse.s IL_7e12

			// 								gamePlayer.CurrentEffectVisuals.Remove(gamePlayer.CurrentCardEffects[num12].AssociatedFeedback);
			IL_7dd8: ldloc.1
			IL_7dd9: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
			IL_7dde: ldloc.1
			IL_7ddf: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
			IL_7de4: ldloc.s 86
			IL_7de6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
			IL_7deb: ldfld class SpecialEffectsGraphics CardEffect::AssociatedFeedback
			IL_7df0: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Remove(!0)
			IL_7df5: pop
			// 								Object.Destroy(gamePlayer.CurrentCardEffects[num12].AssociatedFeedback.gameObject);
			IL_7df6: ldloc.1
			IL_7df7: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
			IL_7dfc: ldloc.s 86
			IL_7dfe: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
			IL_7e03: ldfld class SpecialEffectsGraphics CardEffect::AssociatedFeedback
			IL_7e08: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
			IL_7e0d: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

			// 							gamePlayer.CurrentCardEffects.RemoveAt(num12);
			IL_7e12: ldloc.1
			IL_7e13: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
			IL_7e18: ldloc.s 86
			IL_7e1a: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class CardEffect>::RemoveAt(int32)

			// 					for (int num12 = gamePlayer.CurrentCardEffects.Count - 1; num12 >= 0; num12--)
			IL_7e1f: ldloc.s 86
			IL_7e21: ldc.i4.1
			IL_7e22: sub
			IL_7e23: stloc.s 86

			// 					for (int num12 = gamePlayer.CurrentCardEffects.Count - 1; num12 >= 0; num12--)
			IL_7e25: ldloc.s 86
			IL_7e27: ldc.i4.0
			IL_7e28: bge.s IL_7dab
		// end loop

		// 				gamePlayer.CurrentCardEffects.Add(selectedCard.Model.CardEffects[num10].CopyWithName(selectedCard.Model.CardEffects[num10].EffectName));
		IL_7e2a: ldloc.1
		IL_7e2b: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_7e30: ldarg.0
		IL_7e31: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_7e36: ldfld class Card InGameCard::Model
		IL_7e3b: ldfld class CardEffect[] Card::CardEffects
		IL_7e40: ldloc.s 84
		IL_7e42: ldelem.ref
		IL_7e43: ldarg.0
		IL_7e44: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_7e49: ldfld class Card InGameCard::Model
		IL_7e4e: ldfld class CardEffect[] Card::CardEffects
		IL_7e53: ldloc.s 84
		IL_7e55: ldelem.ref
		IL_7e56: ldfld string CardEffect::EffectName
		IL_7e5b: callvirt instance class CardEffect CardEffect::CopyWithName(string)
		IL_7e60: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class CardEffect>::Add(!0)
		// 				gamePlayer.CurrentCardEffects[gamePlayer.CurrentCardEffects.Count - 1].Duration += num9;
		IL_7e65: ldloc.1
		IL_7e66: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_7e6b: ldloc.1
		IL_7e6c: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_7e71: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Count()
		IL_7e76: ldc.i4.1
		IL_7e77: sub
		IL_7e78: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_7e7d: dup
		IL_7e7e: ldfld int32 CardEffect::Duration
		IL_7e83: ldloc.s 83
		IL_7e85: add
		IL_7e86: stfld int32 CardEffect::Duration
		// 				if ((bool)gamePlayer.CurrentCardEffects[gamePlayer.CurrentCardEffects.Count - 1].Icon)
		IL_7e8b: ldloc.1
		IL_7e8c: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_7e91: ldloc.1
		IL_7e92: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_7e97: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Count()
		IL_7e9c: ldc.i4.1
		IL_7e9d: sub
		IL_7e9e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_7ea3: ldfld class [UnityEngine.CoreModule]UnityEngine.Sprite CardEffect::Icon
		IL_7ea8: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_7ead: brfalse IL_7f32

		// 					specialEffectsGraphics = Object.Instantiate(gamePlayer.EffectPrefab);
		IL_7eb2: ldloc.1
		IL_7eb3: ldfld class SpecialEffectsGraphics GamePlayer::EffectPrefab
		IL_7eb8: call !!0 [UnityEngine.CoreModule]UnityEngine.Object::Instantiate<class SpecialEffectsGraphics>(!!0)
		IL_7ebd: stloc.2
		// 					gamePlayer.CurrentEffectVisuals.Add(specialEffectsGraphics);
		IL_7ebe: ldloc.1
		IL_7ebf: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
		IL_7ec4: ldloc.2
		IL_7ec5: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Add(!0)
		// 					specialEffectsGraphics.transform.SetParent(gamePlayer.EffectsCardPos);
		IL_7eca: ldloc.2
		IL_7ecb: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
		IL_7ed0: ldloc.1
		IL_7ed1: ldfld class [UnityEngine.CoreModule]UnityEngine.RectTransform GamePlayer::EffectsCardPos
		IL_7ed6: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::SetParent(class [UnityEngine.CoreModule]UnityEngine.Transform)
		// 					specialEffectsGraphics.transform.SetAsFirstSibling();
		IL_7edb: ldloc.2
		IL_7edc: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
		IL_7ee1: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::SetAsFirstSibling()
		// 					specialEffectsGraphics.transform.localScale = Vector3.one;
		IL_7ee6: ldloc.2
		IL_7ee7: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
		IL_7eec: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_one()
		IL_7ef1: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_localScale(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
		// 					gamePlayer.CurrentCardEffects[gamePlayer.CurrentCardEffects.Count - 1].AssociatedFeedback = specialEffectsGraphics;
		IL_7ef6: ldloc.1
		IL_7ef7: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_7efc: ldloc.1
		IL_7efd: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_7f02: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Count()
		IL_7f07: ldc.i4.1
		IL_7f08: sub
		IL_7f09: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_7f0e: ldloc.2
		IL_7f0f: stfld class SpecialEffectsGraphics CardEffect::AssociatedFeedback
		// 					specialEffectsGraphics.Init(gamePlayer.CurrentCardEffects[gamePlayer.CurrentCardEffects.Count - 1]);
		IL_7f14: ldloc.2
		IL_7f15: ldloc.1
		IL_7f16: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_7f1b: ldloc.1
		IL_7f1c: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_7f21: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Count()
		IL_7f26: ldc.i4.1
		IL_7f27: sub
		IL_7f28: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_7f2d: callvirt instance void SpecialEffectsGraphics::Init(class CardEffect)

		// 			for (int num10 = 0; num10 < selectedCard.Model.CardEffects.Length; num10++)
		IL_7f32: ldloc.s 84
		IL_7f34: ldc.i4.1
		IL_7f35: add
		IL_7f36: stloc.s 84

		// 			for (int num10 = 0; num10 < selectedCard.Model.CardEffects.Length; num10++)
		IL_7f38: ldloc.s 84
		IL_7f3a: ldarg.0
		IL_7f3b: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_7f40: ldfld class Card InGameCard::Model
		IL_7f45: ldfld class CardEffect[] Card::CardEffects
		IL_7f4a: ldlen
		IL_7f4b: conv.i4
		IL_7f4c: blt IL_7c09
	// end loop

	// 		if (gamePlayer.LastPlayedCard != null && gamePlayer.IsOnChain && selectedCard.Model.ChainCardEffects.Length != 0)
	IL_7f51: ldloc.1
	IL_7f52: ldfld class Card GamePlayer::LastPlayedCard
	IL_7f57: ldnull
	IL_7f58: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_7f5d: brfalse IL_82d6

	IL_7f62: ldloc.1
	IL_7f63: call instance bool GamePlayer::get_IsOnChain()
	IL_7f68: brfalse IL_82d6

	// 			int num13 = 0;
	IL_7f6d: ldarg.0
	IL_7f6e: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_7f73: ldfld class Card InGameCard::Model
	IL_7f78: ldfld class CardEffect[] Card::ChainCardEffects
	IL_7f7d: ldlen
	IL_7f7e: brfalse IL_82d6

	IL_7f83: ldc.i4.0
	IL_7f84: stloc.s 87
	// 			for (int num14 = 0; num14 < selectedCard.Model.ChainCardEffects.Length; num14++)
	IL_7f86: ldc.i4.0
	IL_7f87: stloc.s 88
	// 				if (selectedCard.Model.ChainCardEffects[num14].WorkOnlyOnImpact && !<impactedEnemy>5__38)
	IL_7f89: br IL_82bd
	// loop start (head: IL_82bd)
		IL_7f8e: ldarg.0
		IL_7f8f: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_7f94: ldfld class Card InGameCard::Model
		IL_7f99: ldfld class CardEffect[] Card::ChainCardEffects
		IL_7f9e: ldloc.s 88
		IL_7fa0: ldelem.ref
		IL_7fa1: ldfld bool CardEffect::WorkOnlyOnImpact
		IL_7fa6: brfalse.s IL_7fb3

		IL_7fa8: ldarg.0
		IL_7fa9: ldfld bool GamePlayer/'<PlayCard>d__194'::'<impactedEnemy>5__38'
		IL_7fae: brfalse IL_82b7

		// 				num13 = 0;
		IL_7fb3: ldc.i4.0
		IL_7fb4: stloc.s 87
		// 				if (selectedCard.Model.ChainCardEffects[num14].DurationPerSpecialStat > 0 && selectedCard.Model.SpecialCosts.Length != 0)
		IL_7fb6: ldarg.0
		IL_7fb7: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_7fbc: ldfld class Card InGameCard::Model
		IL_7fc1: ldfld class CardEffect[] Card::ChainCardEffects
		IL_7fc6: ldloc.s 88
		IL_7fc8: ldelem.ref
		IL_7fc9: ldfld int32 CardEffect::DurationPerSpecialStat
		IL_7fce: ldc.i4.0
		IL_7fcf: ble IL_80aa

		IL_7fd4: ldarg.0
		IL_7fd5: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_7fda: ldfld class Card InGameCard::Model
		IL_7fdf: ldfld class SpecialStatCost[] Card::SpecialCosts
		IL_7fe4: ldlen
		IL_7fe5: brfalse IL_80aa

		// 					for (int num15 = 0; num15 < gamePlayer.Stats.Specials.Count; num15++)
		IL_7fea: ldc.i4.0
		IL_7feb: stloc.s 89
		// 						if (!(gamePlayer.Stats.Specials[num15].Model != selectedCard.Model.SpecialCosts[0].Stat) && gamePlayer.Stats.Specials[num15].CurrentValue > <specialCosts>5__31[num15].StatCost)
		IL_7fed: br IL_8093
		// loop start (head: IL_8093)
			IL_7ff2: ldloc.1
			IL_7ff3: ldfld class PlayerStats GamePlayer::Stats
			IL_7ff8: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_7ffd: ldloc.s 89
			IL_7fff: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_8004: ldfld class SpecialStat InGameSpecialStat::Model
			IL_8009: ldarg.0
			IL_800a: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_800f: ldfld class Card InGameCard::Model
			IL_8014: ldfld class SpecialStatCost[] Card::SpecialCosts
			IL_8019: ldc.i4.0
			IL_801a: ldelem.ref
			IL_801b: ldfld class SpecialStat SpecialStatCost::Stat
			IL_8020: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_8025: brtrue.s IL_808d

			IL_8027: ldloc.1
			IL_8028: ldfld class PlayerStats GamePlayer::Stats
			IL_802d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_8032: ldloc.s 89
			IL_8034: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_8039: callvirt instance int32 InGameSpecialStat::get_CurrentValue()
			IL_803e: ldarg.0
			IL_803f: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost> GamePlayer/'<PlayCard>d__194'::'<specialCosts>5__31'
			IL_8044: ldloc.s 89
			IL_8046: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost>::get_Item(int32)
			IL_804b: ldfld int32 SpecialStatCost::StatCost
			IL_8050: ble.s IL_808d

			// 							num13 = gamePlayer.Stats.Specials[num15].CurrentValue * selectedCard.Model.ChainCardEffects[num14].DurationPerSpecialStat;
			IL_8052: ldloc.1
			IL_8053: ldfld class PlayerStats GamePlayer::Stats
			IL_8058: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_805d: ldloc.s 89
			IL_805f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_8064: callvirt instance int32 InGameSpecialStat::get_CurrentValue()
			IL_8069: ldarg.0
			IL_806a: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_806f: ldfld class Card InGameCard::Model
			IL_8074: ldfld class CardEffect[] Card::ChainCardEffects
			IL_8079: ldloc.s 88
			IL_807b: ldelem.ref
			IL_807c: ldfld int32 CardEffect::DurationPerSpecialStat
			IL_8081: mul
			IL_8082: stloc.s 87
			// 							<spendAllSpecialStat>5__37 = true;
			IL_8084: ldarg.0
			IL_8085: ldc.i4.1
			IL_8086: stfld bool GamePlayer/'<PlayCard>d__194'::'<spendAllSpecialStat>5__37'
			// 							break;
			IL_808b: br.s IL_80aa

			// 					for (int num15 = 0; num15 < gamePlayer.Stats.Specials.Count; num15++)
			IL_808d: ldloc.s 89
			IL_808f: ldc.i4.1
			IL_8090: add
			IL_8091: stloc.s 89

			// 					for (int num15 = 0; num15 < gamePlayer.Stats.Specials.Count; num15++)
			IL_8093: ldloc.s 89
			IL_8095: ldloc.1
			IL_8096: ldfld class PlayerStats GamePlayer::Stats
			IL_809b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_80a0: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
			IL_80a5: blt IL_7ff2
		// end loop

		// 				if (!gamePlayer.CanAddCardEffect(selectedCard.Model.name + "_CHAIN_" + num14, selectedCard.Model.ChainCardEffects[num14].Duration + num13))
		IL_80aa: ldloc.1
		IL_80ab: ldarg.0
		IL_80ac: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_80b1: ldfld class Card InGameCard::Model
		IL_80b6: callvirt instance string [UnityEngine.CoreModule]UnityEngine.Object::get_name()
		IL_80bb: ldstr "_CHAIN_"
		IL_80c0: ldloca.s 88
		IL_80c2: call instance string [netstandard]System.Int32::ToString()
		IL_80c7: call string [netstandard]System.String::Concat(string, string, string)
		IL_80cc: ldarg.0
		IL_80cd: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_80d2: ldfld class Card InGameCard::Model
		IL_80d7: ldfld class CardEffect[] Card::ChainCardEffects
		IL_80dc: ldloc.s 88
		IL_80de: ldelem.ref
		IL_80df: ldfld int32 CardEffect::Duration
		IL_80e4: ldloc.s 87
		IL_80e6: add
		IL_80e7: call instance bool GamePlayer::CanAddCardEffect(string, int32)
		IL_80ec: brfalse IL_82b7

		// 				if (selectedCard.Model.ChainCardEffects[num14].Exclusive && gamePlayer.CurrentCardEffects.Count > 0)
		IL_80f1: ldarg.0
		IL_80f2: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_80f7: ldfld class Card InGameCard::Model
		IL_80fc: ldfld class CardEffect[] Card::ChainCardEffects
		IL_8101: ldloc.s 88
		IL_8103: ldelem.ref
		IL_8104: ldfld bool CardEffect::Exclusive
		IL_8109: brfalse IL_81af

		IL_810e: ldloc.1
		IL_810f: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_8114: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Count()
		IL_8119: ldc.i4.0
		IL_811a: ble IL_81af

		// 					for (int num16 = gamePlayer.CurrentCardEffects.Count - 1; num16 >= 0; num16--)
		IL_811f: ldloc.1
		IL_8120: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_8125: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Count()
		IL_812a: ldc.i4.1
		IL_812b: sub
		IL_812c: stloc.s 90
		// 						if (gamePlayer.CurrentCardEffects[num16].Exclusive)
		IL_812e: br.s IL_81aa
		// loop start (head: IL_81aa)
			IL_8130: ldloc.1
			IL_8131: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
			IL_8136: ldloc.s 90
			IL_8138: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
			IL_813d: ldfld bool CardEffect::Exclusive
			IL_8142: brfalse.s IL_81a4

			// 							if ((bool)gamePlayer.CurrentCardEffects[num16].AssociatedFeedback)
			IL_8144: ldloc.1
			IL_8145: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
			IL_814a: ldloc.s 90
			IL_814c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
			IL_8151: ldfld class SpecialEffectsGraphics CardEffect::AssociatedFeedback
			IL_8156: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_815b: brfalse.s IL_8197

			// 								gamePlayer.CurrentEffectVisuals.Remove(gamePlayer.CurrentCardEffects[num16].AssociatedFeedback);
			IL_815d: ldloc.1
			IL_815e: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
			IL_8163: ldloc.1
			IL_8164: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
			IL_8169: ldloc.s 90
			IL_816b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
			IL_8170: ldfld class SpecialEffectsGraphics CardEffect::AssociatedFeedback
			IL_8175: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Remove(!0)
			IL_817a: pop
			// 								Object.Destroy(gamePlayer.CurrentCardEffects[num16].AssociatedFeedback.gameObject);
			IL_817b: ldloc.1
			IL_817c: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
			IL_8181: ldloc.s 90
			IL_8183: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
			IL_8188: ldfld class SpecialEffectsGraphics CardEffect::AssociatedFeedback
			IL_818d: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
			IL_8192: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

			// 							gamePlayer.CurrentCardEffects.RemoveAt(num16);
			IL_8197: ldloc.1
			IL_8198: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
			IL_819d: ldloc.s 90
			IL_819f: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class CardEffect>::RemoveAt(int32)

			// 					for (int num16 = gamePlayer.CurrentCardEffects.Count - 1; num16 >= 0; num16--)
			IL_81a4: ldloc.s 90
			IL_81a6: ldc.i4.1
			IL_81a7: sub
			IL_81a8: stloc.s 90

			// 					for (int num16 = gamePlayer.CurrentCardEffects.Count - 1; num16 >= 0; num16--)
			IL_81aa: ldloc.s 90
			IL_81ac: ldc.i4.0
			IL_81ad: bge.s IL_8130
		// end loop

		// 				gamePlayer.CurrentCardEffects.Add(selectedCard.Model.ChainCardEffects[num14].CopyWithName(selectedCard.Model.ChainCardEffects[num14].EffectName));
		IL_81af: ldloc.1
		IL_81b0: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_81b5: ldarg.0
		IL_81b6: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_81bb: ldfld class Card InGameCard::Model
		IL_81c0: ldfld class CardEffect[] Card::ChainCardEffects
		IL_81c5: ldloc.s 88
		IL_81c7: ldelem.ref
		IL_81c8: ldarg.0
		IL_81c9: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_81ce: ldfld class Card InGameCard::Model
		IL_81d3: ldfld class CardEffect[] Card::ChainCardEffects
		IL_81d8: ldloc.s 88
		IL_81da: ldelem.ref
		IL_81db: ldfld string CardEffect::EffectName
		IL_81e0: callvirt instance class CardEffect CardEffect::CopyWithName(string)
		IL_81e5: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class CardEffect>::Add(!0)
		// 				gamePlayer.CurrentCardEffects[gamePlayer.CurrentCardEffects.Count - 1].Duration += num13;
		IL_81ea: ldloc.1
		IL_81eb: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_81f0: ldloc.1
		IL_81f1: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_81f6: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Count()
		IL_81fb: ldc.i4.1
		IL_81fc: sub
		IL_81fd: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_8202: dup
		IL_8203: ldfld int32 CardEffect::Duration
		IL_8208: ldloc.s 87
		IL_820a: add
		IL_820b: stfld int32 CardEffect::Duration
		// 				if ((bool)gamePlayer.CurrentCardEffects[gamePlayer.CurrentCardEffects.Count - 1].Icon)
		IL_8210: ldloc.1
		IL_8211: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_8216: ldloc.1
		IL_8217: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_821c: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Count()
		IL_8221: ldc.i4.1
		IL_8222: sub
		IL_8223: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_8228: ldfld class [UnityEngine.CoreModule]UnityEngine.Sprite CardEffect::Icon
		IL_822d: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_8232: brfalse IL_82b7

		// 					specialEffectsGraphics = Object.Instantiate(gamePlayer.EffectPrefab);
		IL_8237: ldloc.1
		IL_8238: ldfld class SpecialEffectsGraphics GamePlayer::EffectPrefab
		IL_823d: call !!0 [UnityEngine.CoreModule]UnityEngine.Object::Instantiate<class SpecialEffectsGraphics>(!!0)
		IL_8242: stloc.2
		// 					gamePlayer.CurrentEffectVisuals.Add(specialEffectsGraphics);
		IL_8243: ldloc.1
		IL_8244: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
		IL_8249: ldloc.2
		IL_824a: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Add(!0)
		// 					specialEffectsGraphics.transform.SetParent(gamePlayer.EffectsCardPos);
		IL_824f: ldloc.2
		IL_8250: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
		IL_8255: ldloc.1
		IL_8256: ldfld class [UnityEngine.CoreModule]UnityEngine.RectTransform GamePlayer::EffectsCardPos
		IL_825b: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::SetParent(class [UnityEngine.CoreModule]UnityEngine.Transform)
		// 					specialEffectsGraphics.transform.SetAsFirstSibling();
		IL_8260: ldloc.2
		IL_8261: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
		IL_8266: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::SetAsFirstSibling()
		// 					specialEffectsGraphics.transform.localScale = Vector3.one;
		IL_826b: ldloc.2
		IL_826c: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
		IL_8271: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_one()
		IL_8276: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_localScale(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
		// 					gamePlayer.CurrentCardEffects[gamePlayer.CurrentCardEffects.Count - 1].AssociatedFeedback = specialEffectsGraphics;
		IL_827b: ldloc.1
		IL_827c: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_8281: ldloc.1
		IL_8282: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_8287: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Count()
		IL_828c: ldc.i4.1
		IL_828d: sub
		IL_828e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_8293: ldloc.2
		IL_8294: stfld class SpecialEffectsGraphics CardEffect::AssociatedFeedback
		// 					specialEffectsGraphics.Init(gamePlayer.CurrentCardEffects[gamePlayer.CurrentCardEffects.Count - 1]);
		IL_8299: ldloc.2
		IL_829a: ldloc.1
		IL_829b: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_82a0: ldloc.1
		IL_82a1: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_82a6: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Count()
		IL_82ab: ldc.i4.1
		IL_82ac: sub
		IL_82ad: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_82b2: callvirt instance void SpecialEffectsGraphics::Init(class CardEffect)

		// 			for (int num14 = 0; num14 < selectedCard.Model.ChainCardEffects.Length; num14++)
		IL_82b7: ldloc.s 88
		IL_82b9: ldc.i4.1
		IL_82ba: add
		IL_82bb: stloc.s 88

		// 			for (int num14 = 0; num14 < selectedCard.Model.ChainCardEffects.Length; num14++)
		IL_82bd: ldloc.s 88
		IL_82bf: ldarg.0
		IL_82c0: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_82c5: ldfld class Card InGameCard::Model
		IL_82ca: ldfld class CardEffect[] Card::ChainCardEffects
		IL_82cf: ldlen
		IL_82d0: conv.i4
		IL_82d1: blt IL_7f8e
	// end loop

	// 		if (selectedCard.Model.SelfEffects.Length != 0)
	IL_82d6: ldarg.0
	IL_82d7: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_82dc: ldfld class Card InGameCard::Model
	IL_82e1: ldfld class SelfEffect[] Card::SelfEffects
	IL_82e6: ldlen
	IL_82e7: brfalse IL_868e

	// 			int num17 = 0;
	IL_82ec: ldc.i4.0
	IL_82ed: stloc.s 91
	// 			for (int num18 = 0; num18 < selectedCard.Model.SelfEffects.Length; num18++)
	IL_82ef: ldc.i4.0
	IL_82f0: stloc.s 92
	// 				if ((selectedCard.Model.SelfEffects[num18].WorkOnlyOnImpact && !<impactedEnemy>5__38) || Random.Range(0, 100) >= selectedCard.Model.SelfEffects[num18].ChanceToAppear)
	IL_82f2: br IL_8675
	// loop start (head: IL_8675)
		IL_82f7: ldarg.0
		IL_82f8: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_82fd: ldfld class Card InGameCard::Model
		IL_8302: ldfld class SelfEffect[] Card::SelfEffects
		IL_8307: ldloc.s 92
		IL_8309: ldelem.ref
		IL_830a: ldfld bool SelfEffect::WorkOnlyOnImpact
		IL_830f: brfalse.s IL_831c

		IL_8311: ldarg.0
		IL_8312: ldfld bool GamePlayer/'<PlayCard>d__194'::'<impactedEnemy>5__38'
		IL_8317: brfalse IL_866f

		// 				num17 = 0;
		IL_831c: ldc.i4.0
		IL_831d: ldc.i4.s 100
		IL_831f: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
		IL_8324: ldarg.0
		IL_8325: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_832a: ldfld class Card InGameCard::Model
		IL_832f: ldfld class SelfEffect[] Card::SelfEffects
		IL_8334: ldloc.s 92
		IL_8336: ldelem.ref
		IL_8337: ldfld int32 SelfEffect::ChanceToAppear
		IL_833c: bge IL_866f

		IL_8341: ldc.i4.0
		IL_8342: stloc.s 91
		// 				if (selectedCard.Model.SelfEffects[num18].DurationPerSpecialStat > 0 && selectedCard.Model.SpecialCosts.Length != 0)
		IL_8344: ldarg.0
		IL_8345: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_834a: ldfld class Card InGameCard::Model
		IL_834f: ldfld class SelfEffect[] Card::SelfEffects
		IL_8354: ldloc.s 92
		IL_8356: ldelem.ref
		IL_8357: ldfld int32 SelfEffect::DurationPerSpecialStat
		IL_835c: ldc.i4.0
		IL_835d: ble IL_8438

		IL_8362: ldarg.0
		IL_8363: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_8368: ldfld class Card InGameCard::Model
		IL_836d: ldfld class SpecialStatCost[] Card::SpecialCosts
		IL_8372: ldlen
		IL_8373: brfalse IL_8438

		// 					for (int num19 = 0; num19 < gamePlayer.Stats.Specials.Count; num19++)
		IL_8378: ldc.i4.0
		IL_8379: stloc.s 93
		// 						if (!(gamePlayer.Stats.Specials[num19].Model != selectedCard.Model.SpecialCosts[0].Stat) && gamePlayer.Stats.Specials[num19].CurrentValue > <specialCosts>5__31[num19].StatCost)
		IL_837b: br IL_8421
		// loop start (head: IL_8421)
			IL_8380: ldloc.1
			IL_8381: ldfld class PlayerStats GamePlayer::Stats
			IL_8386: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_838b: ldloc.s 93
			IL_838d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_8392: ldfld class SpecialStat InGameSpecialStat::Model
			IL_8397: ldarg.0
			IL_8398: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_839d: ldfld class Card InGameCard::Model
			IL_83a2: ldfld class SpecialStatCost[] Card::SpecialCosts
			IL_83a7: ldc.i4.0
			IL_83a8: ldelem.ref
			IL_83a9: ldfld class SpecialStat SpecialStatCost::Stat
			IL_83ae: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_83b3: brtrue.s IL_841b

			IL_83b5: ldloc.1
			IL_83b6: ldfld class PlayerStats GamePlayer::Stats
			IL_83bb: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_83c0: ldloc.s 93
			IL_83c2: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_83c7: callvirt instance int32 InGameSpecialStat::get_CurrentValue()
			IL_83cc: ldarg.0
			IL_83cd: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost> GamePlayer/'<PlayCard>d__194'::'<specialCosts>5__31'
			IL_83d2: ldloc.s 93
			IL_83d4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost>::get_Item(int32)
			IL_83d9: ldfld int32 SpecialStatCost::StatCost
			IL_83de: ble.s IL_841b

			// 							num17 = gamePlayer.Stats.Specials[num19].CurrentValue * selectedCard.Model.SelfEffects[num18].DurationPerSpecialStat;
			IL_83e0: ldloc.1
			IL_83e1: ldfld class PlayerStats GamePlayer::Stats
			IL_83e6: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_83eb: ldloc.s 93
			IL_83ed: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_83f2: callvirt instance int32 InGameSpecialStat::get_CurrentValue()
			IL_83f7: ldarg.0
			IL_83f8: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_83fd: ldfld class Card InGameCard::Model
			IL_8402: ldfld class SelfEffect[] Card::SelfEffects
			IL_8407: ldloc.s 92
			IL_8409: ldelem.ref
			IL_840a: ldfld int32 SelfEffect::DurationPerSpecialStat
			IL_840f: mul
			IL_8410: stloc.s 91
			// 							<spendAllSpecialStat>5__37 = true;
			IL_8412: ldarg.0
			IL_8413: ldc.i4.1
			IL_8414: stfld bool GamePlayer/'<PlayCard>d__194'::'<spendAllSpecialStat>5__37'
			// 							break;
			IL_8419: br.s IL_8438

			// 					for (int num19 = 0; num19 < gamePlayer.Stats.Specials.Count; num19++)
			IL_841b: ldloc.s 93
			IL_841d: ldc.i4.1
			IL_841e: add
			IL_841f: stloc.s 93

			// 					for (int num19 = 0; num19 < gamePlayer.Stats.Specials.Count; num19++)
			IL_8421: ldloc.s 93
			IL_8423: ldloc.1
			IL_8424: ldfld class PlayerStats GamePlayer::Stats
			IL_8429: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_842e: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
			IL_8433: blt IL_8380
		// end loop

		// 				if (!gamePlayer.CanAddSelfEffect(selectedCard.Model.name + "_" + num18, selectedCard.Model.SelfEffects[num18].Duration + num17))
		IL_8438: ldloc.1
		IL_8439: ldarg.0
		IL_843a: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_843f: ldfld class Card InGameCard::Model
		IL_8444: callvirt instance string [UnityEngine.CoreModule]UnityEngine.Object::get_name()
		IL_8449: ldstr "_"
		IL_844e: ldloca.s 92
		IL_8450: call instance string [netstandard]System.Int32::ToString()
		IL_8455: call string [netstandard]System.String::Concat(string, string, string)
		IL_845a: ldarg.0
		IL_845b: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_8460: ldfld class Card InGameCard::Model
		IL_8465: ldfld class SelfEffect[] Card::SelfEffects
		IL_846a: ldloc.s 92
		IL_846c: ldelem.ref
		IL_846d: ldfld int32 SelfEffect::Duration
		IL_8472: ldloc.s 91
		IL_8474: add
		IL_8475: call instance bool GamePlayer::CanAddSelfEffect(string, int32)
		IL_847a: brfalse IL_866f

		// 				if (selectedCard.Model.SelfEffects[num18].Exclusive && gamePlayer.CurrentSelfEffects.Count > 0)
		IL_847f: ldarg.0
		IL_8480: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_8485: ldfld class Card InGameCard::Model
		IL_848a: ldfld class SelfEffect[] Card::SelfEffects
		IL_848f: ldloc.s 92
		IL_8491: ldelem.ref
		IL_8492: ldfld bool SelfEffect::Exclusive
		IL_8497: brfalse IL_8567

		IL_849c: ldloc.1
		IL_849d: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_84a2: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
		IL_84a7: ldc.i4.0
		IL_84a8: ble IL_8567

		// 					for (int num20 = gamePlayer.CurrentSelfEffects.Count - 1; num20 >= 0; num20--)
		IL_84ad: ldloc.1
		IL_84ae: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_84b3: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
		IL_84b8: ldc.i4.1
		IL_84b9: sub
		IL_84ba: stloc.s 94
		// 						if (gamePlayer.CurrentSelfEffects[num20].Exclusive)
		IL_84bc: br IL_855f
		// loop start (head: IL_855f)
			IL_84c1: ldloc.1
			IL_84c2: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
			IL_84c7: ldloc.s 94
			IL_84c9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
			IL_84ce: ldfld bool SelfEffect::Exclusive
			IL_84d3: brfalse IL_8559

			// 							if ((bool)gamePlayer.CurrentSelfEffects[num20].AssociatedFeedback)
			IL_84d8: ldloc.1
			IL_84d9: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
			IL_84de: ldloc.s 94
			IL_84e0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
			IL_84e5: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
			IL_84ea: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_84ef: brfalse.s IL_854c

			// 								Debug.Log(gamePlayer.CurrentSelfEffects[num20].EffectName + " - Removing because the effect is exclusive");
			IL_84f1: ldloc.1
			IL_84f2: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
			IL_84f7: ldloc.s 94
			IL_84f9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
			IL_84fe: ldfld string SelfEffect::EffectName
			IL_8503: ldstr " - Removing because the effect is exclusive"
			IL_8508: call string [netstandard]System.String::Concat(string, string)
			IL_850d: call void [UnityEngine.CoreModule]UnityEngine.Debug::Log(object)
			// 								gamePlayer.CurrentEffectVisuals.Remove(gamePlayer.CurrentSelfEffects[num20].AssociatedFeedback);
			IL_8512: ldloc.1
			IL_8513: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
			IL_8518: ldloc.1
			IL_8519: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
			IL_851e: ldloc.s 94
			IL_8520: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
			IL_8525: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
			IL_852a: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Remove(!0)
			IL_852f: pop
			// 								Object.Destroy(gamePlayer.CurrentSelfEffects[num20].AssociatedFeedback.gameObject);
			IL_8530: ldloc.1
			IL_8531: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
			IL_8536: ldloc.s 94
			IL_8538: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
			IL_853d: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
			IL_8542: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
			IL_8547: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

			// 							gamePlayer.CurrentSelfEffects.RemoveAt(num20);
			IL_854c: ldloc.1
			IL_854d: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
			IL_8552: ldloc.s 94
			IL_8554: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::RemoveAt(int32)

			// 					for (int num20 = gamePlayer.CurrentSelfEffects.Count - 1; num20 >= 0; num20--)
			IL_8559: ldloc.s 94
			IL_855b: ldc.i4.1
			IL_855c: sub
			IL_855d: stloc.s 94

			// 					for (int num20 = gamePlayer.CurrentSelfEffects.Count - 1; num20 >= 0; num20--)
			IL_855f: ldloc.s 94
			IL_8561: ldc.i4.0
			IL_8562: bge IL_84c1
		// end loop

		// 				gamePlayer.CurrentSelfEffects.Add(selectedCard.Model.SelfEffects[num18].CopyWithName(selectedCard.Model.SelfEffects[num18].EffectName));
		IL_8567: ldloc.1
		IL_8568: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_856d: ldarg.0
		IL_856e: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_8573: ldfld class Card InGameCard::Model
		IL_8578: ldfld class SelfEffect[] Card::SelfEffects
		IL_857d: ldloc.s 92
		IL_857f: ldelem.ref
		IL_8580: ldarg.0
		IL_8581: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_8586: ldfld class Card InGameCard::Model
		IL_858b: ldfld class SelfEffect[] Card::SelfEffects
		IL_8590: ldloc.s 92
		IL_8592: ldelem.ref
		IL_8593: ldfld string SelfEffect::EffectName
		IL_8598: callvirt instance class SelfEffect SelfEffect::CopyWithName(string)
		IL_859d: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::Add(!0)
		// 				gamePlayer.CurrentSelfEffects[gamePlayer.CurrentSelfEffects.Count - 1].Duration += num17;
		IL_85a2: ldloc.1
		IL_85a3: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_85a8: ldloc.1
		IL_85a9: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_85ae: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
		IL_85b3: ldc.i4.1
		IL_85b4: sub
		IL_85b5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_85ba: dup
		IL_85bb: ldfld int32 SelfEffect::Duration
		IL_85c0: ldloc.s 91
		IL_85c2: add
		IL_85c3: stfld int32 SelfEffect::Duration
		// 				if ((bool)gamePlayer.CurrentSelfEffects[gamePlayer.CurrentSelfEffects.Count - 1].Icon)
		IL_85c8: ldloc.1
		IL_85c9: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_85ce: ldloc.1
		IL_85cf: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_85d4: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
		IL_85d9: ldc.i4.1
		IL_85da: sub
		IL_85db: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_85e0: ldfld class [UnityEngine.CoreModule]UnityEngine.Sprite SelfEffect::Icon
		IL_85e5: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_85ea: brfalse IL_866f

		// 					specialEffectsGraphics = Object.Instantiate(gamePlayer.EffectPrefab);
		IL_85ef: ldloc.1
		IL_85f0: ldfld class SpecialEffectsGraphics GamePlayer::EffectPrefab
		IL_85f5: call !!0 [UnityEngine.CoreModule]UnityEngine.Object::Instantiate<class SpecialEffectsGraphics>(!!0)
		IL_85fa: stloc.2
		// 					gamePlayer.CurrentEffectVisuals.Add(specialEffectsGraphics);
		IL_85fb: ldloc.1
		IL_85fc: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
		IL_8601: ldloc.2
		IL_8602: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Add(!0)
		// 					specialEffectsGraphics.transform.SetParent(gamePlayer.EffectsCardPos);
		IL_8607: ldloc.2
		IL_8608: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
		IL_860d: ldloc.1
		IL_860e: ldfld class [UnityEngine.CoreModule]UnityEngine.RectTransform GamePlayer::EffectsCardPos
		IL_8613: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::SetParent(class [UnityEngine.CoreModule]UnityEngine.Transform)
		// 					specialEffectsGraphics.transform.SetAsFirstSibling();
		IL_8618: ldloc.2
		IL_8619: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
		IL_861e: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::SetAsFirstSibling()
		// 					specialEffectsGraphics.transform.localScale = Vector3.one;
		IL_8623: ldloc.2
		IL_8624: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
		IL_8629: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_one()
		IL_862e: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_localScale(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
		// 					gamePlayer.CurrentSelfEffects[gamePlayer.CurrentSelfEffects.Count - 1].AssociatedFeedback = specialEffectsGraphics;
		IL_8633: ldloc.1
		IL_8634: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_8639: ldloc.1
		IL_863a: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_863f: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
		IL_8644: ldc.i4.1
		IL_8645: sub
		IL_8646: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_864b: ldloc.2
		IL_864c: stfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		// 					specialEffectsGraphics.Init(gamePlayer.CurrentSelfEffects[gamePlayer.CurrentSelfEffects.Count - 1]);
		IL_8651: ldloc.2
		IL_8652: ldloc.1
		IL_8653: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_8658: ldloc.1
		IL_8659: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_865e: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
		IL_8663: ldc.i4.1
		IL_8664: sub
		IL_8665: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_866a: callvirt instance void SpecialEffectsGraphics::Init(class SelfEffect)

		// 			for (int num18 = 0; num18 < selectedCard.Model.SelfEffects.Length; num18++)
		IL_866f: ldloc.s 92
		IL_8671: ldc.i4.1
		IL_8672: add
		IL_8673: stloc.s 92

		// 			for (int num18 = 0; num18 < selectedCard.Model.SelfEffects.Length; num18++)
		IL_8675: ldloc.s 92
		IL_8677: ldarg.0
		IL_8678: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_867d: ldfld class Card InGameCard::Model
		IL_8682: ldfld class SelfEffect[] Card::SelfEffects
		IL_8687: ldlen
		IL_8688: conv.i4
		IL_8689: blt IL_82f7
	// end loop

	// 		if (gamePlayer.LastPlayedCard != null && gamePlayer.IsOnChain && selectedCard.Model.ChainSelfEffects.Length != 0)
	IL_868e: ldloc.1
	IL_868f: ldfld class Card GamePlayer::LastPlayedCard
	IL_8694: ldnull
	IL_8695: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_869a: brfalse IL_8a3d

	IL_869f: ldloc.1
	IL_86a0: call instance bool GamePlayer::get_IsOnChain()
	IL_86a5: brfalse IL_8a3d

	// 			int num21 = 0;
	IL_86aa: ldarg.0
	IL_86ab: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_86b0: ldfld class Card InGameCard::Model
	IL_86b5: ldfld class SelfEffect[] Card::ChainSelfEffects
	IL_86ba: ldlen
	IL_86bb: brfalse IL_8a3d

	IL_86c0: ldc.i4.0
	IL_86c1: stloc.s 95
	// 			for (int num22 = 0; num22 < selectedCard.Model.ChainSelfEffects.Length; num22++)
	IL_86c3: ldc.i4.0
	IL_86c4: stloc.s 96
	// 				if (selectedCard.Model.ChainSelfEffects[num22].WorkOnlyOnImpact && !<impactedEnemy>5__38)
	IL_86c6: br IL_8a24
	// loop start (head: IL_8a24)
		IL_86cb: ldarg.0
		IL_86cc: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_86d1: ldfld class Card InGameCard::Model
		IL_86d6: ldfld class SelfEffect[] Card::ChainSelfEffects
		IL_86db: ldloc.s 96
		IL_86dd: ldelem.ref
		IL_86de: ldfld bool SelfEffect::WorkOnlyOnImpact
		IL_86e3: brfalse.s IL_86f0

		IL_86e5: ldarg.0
		IL_86e6: ldfld bool GamePlayer/'<PlayCard>d__194'::'<impactedEnemy>5__38'
		IL_86eb: brfalse IL_8a1e

		// 				num21 = 0;
		IL_86f0: ldc.i4.0
		IL_86f1: stloc.s 95
		// 				if (selectedCard.Model.ChainSelfEffects[num22].DurationPerSpecialStat > 0 && selectedCard.Model.SpecialCosts.Length != 0)
		IL_86f3: ldarg.0
		IL_86f4: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_86f9: ldfld class Card InGameCard::Model
		IL_86fe: ldfld class SelfEffect[] Card::ChainSelfEffects
		IL_8703: ldloc.s 96
		IL_8705: ldelem.ref
		IL_8706: ldfld int32 SelfEffect::DurationPerSpecialStat
		IL_870b: ldc.i4.0
		IL_870c: ble IL_87e7

		IL_8711: ldarg.0
		IL_8712: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_8717: ldfld class Card InGameCard::Model
		IL_871c: ldfld class SpecialStatCost[] Card::SpecialCosts
		IL_8721: ldlen
		IL_8722: brfalse IL_87e7

		// 					for (int num23 = 0; num23 < gamePlayer.Stats.Specials.Count; num23++)
		IL_8727: ldc.i4.0
		IL_8728: stloc.s 97
		// 						if (!(gamePlayer.Stats.Specials[num23].Model != selectedCard.Model.SpecialCosts[0].Stat) && gamePlayer.Stats.Specials[num23].CurrentValue > <specialCosts>5__31[num23].StatCost)
		IL_872a: br IL_87d0
		// loop start (head: IL_87d0)
			IL_872f: ldloc.1
			IL_8730: ldfld class PlayerStats GamePlayer::Stats
			IL_8735: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_873a: ldloc.s 97
			IL_873c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_8741: ldfld class SpecialStat InGameSpecialStat::Model
			IL_8746: ldarg.0
			IL_8747: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_874c: ldfld class Card InGameCard::Model
			IL_8751: ldfld class SpecialStatCost[] Card::SpecialCosts
			IL_8756: ldc.i4.0
			IL_8757: ldelem.ref
			IL_8758: ldfld class SpecialStat SpecialStatCost::Stat
			IL_875d: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_8762: brtrue.s IL_87ca

			IL_8764: ldloc.1
			IL_8765: ldfld class PlayerStats GamePlayer::Stats
			IL_876a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_876f: ldloc.s 97
			IL_8771: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_8776: callvirt instance int32 InGameSpecialStat::get_CurrentValue()
			IL_877b: ldarg.0
			IL_877c: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost> GamePlayer/'<PlayCard>d__194'::'<specialCosts>5__31'
			IL_8781: ldloc.s 97
			IL_8783: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost>::get_Item(int32)
			IL_8788: ldfld int32 SpecialStatCost::StatCost
			IL_878d: ble.s IL_87ca

			// 							num21 = gamePlayer.Stats.Specials[num23].CurrentValue * selectedCard.Model.ChainSelfEffects[num22].DurationPerSpecialStat;
			IL_878f: ldloc.1
			IL_8790: ldfld class PlayerStats GamePlayer::Stats
			IL_8795: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_879a: ldloc.s 97
			IL_879c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_87a1: callvirt instance int32 InGameSpecialStat::get_CurrentValue()
			IL_87a6: ldarg.0
			IL_87a7: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_87ac: ldfld class Card InGameCard::Model
			IL_87b1: ldfld class SelfEffect[] Card::ChainSelfEffects
			IL_87b6: ldloc.s 96
			IL_87b8: ldelem.ref
			IL_87b9: ldfld int32 SelfEffect::DurationPerSpecialStat
			IL_87be: mul
			IL_87bf: stloc.s 95
			// 							<spendAllSpecialStat>5__37 = true;
			IL_87c1: ldarg.0
			IL_87c2: ldc.i4.1
			IL_87c3: stfld bool GamePlayer/'<PlayCard>d__194'::'<spendAllSpecialStat>5__37'
			// 							break;
			IL_87c8: br.s IL_87e7

			// 					for (int num23 = 0; num23 < gamePlayer.Stats.Specials.Count; num23++)
			IL_87ca: ldloc.s 97
			IL_87cc: ldc.i4.1
			IL_87cd: add
			IL_87ce: stloc.s 97

			// 					for (int num23 = 0; num23 < gamePlayer.Stats.Specials.Count; num23++)
			IL_87d0: ldloc.s 97
			IL_87d2: ldloc.1
			IL_87d3: ldfld class PlayerStats GamePlayer::Stats
			IL_87d8: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_87dd: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
			IL_87e2: blt IL_872f
		// end loop

		// 				if (!gamePlayer.CanAddSelfEffect(selectedCard.Model.name + "_CHAIN_" + num22, selectedCard.Model.ChainSelfEffects[num22].Duration + num21))
		IL_87e7: ldloc.1
		IL_87e8: ldarg.0
		IL_87e9: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_87ee: ldfld class Card InGameCard::Model
		IL_87f3: callvirt instance string [UnityEngine.CoreModule]UnityEngine.Object::get_name()
		IL_87f8: ldstr "_CHAIN_"
		IL_87fd: ldloca.s 96
		IL_87ff: call instance string [netstandard]System.Int32::ToString()
		IL_8804: call string [netstandard]System.String::Concat(string, string, string)
		IL_8809: ldarg.0
		IL_880a: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_880f: ldfld class Card InGameCard::Model
		IL_8814: ldfld class SelfEffect[] Card::ChainSelfEffects
		IL_8819: ldloc.s 96
		IL_881b: ldelem.ref
		IL_881c: ldfld int32 SelfEffect::Duration
		IL_8821: ldloc.s 95
		IL_8823: add
		IL_8824: call instance bool GamePlayer::CanAddSelfEffect(string, int32)
		IL_8829: brfalse IL_8a1e

		// 				if (selectedCard.Model.ChainSelfEffects[num22].Exclusive && gamePlayer.CurrentSelfEffects.Count > 0)
		IL_882e: ldarg.0
		IL_882f: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_8834: ldfld class Card InGameCard::Model
		IL_8839: ldfld class SelfEffect[] Card::ChainSelfEffects
		IL_883e: ldloc.s 96
		IL_8840: ldelem.ref
		IL_8841: ldfld bool SelfEffect::Exclusive
		IL_8846: brfalse IL_8916

		IL_884b: ldloc.1
		IL_884c: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_8851: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
		IL_8856: ldc.i4.0
		IL_8857: ble IL_8916

		// 					for (int num24 = gamePlayer.CurrentSelfEffects.Count - 1; num24 >= 0; num24--)
		IL_885c: ldloc.1
		IL_885d: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_8862: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
		IL_8867: ldc.i4.1
		IL_8868: sub
		IL_8869: stloc.s 98
		// 						if (gamePlayer.CurrentSelfEffects[num24].Exclusive)
		IL_886b: br IL_890e
		// loop start (head: IL_890e)
			IL_8870: ldloc.1
			IL_8871: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
			IL_8876: ldloc.s 98
			IL_8878: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
			IL_887d: ldfld bool SelfEffect::Exclusive
			IL_8882: brfalse IL_8908

			// 							if ((bool)gamePlayer.CurrentSelfEffects[num24].AssociatedFeedback)
			IL_8887: ldloc.1
			IL_8888: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
			IL_888d: ldloc.s 98
			IL_888f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
			IL_8894: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
			IL_8899: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_889e: brfalse.s IL_88fb

			// 								Debug.Log(gamePlayer.CurrentSelfEffects[num24].EffectName + " - Removing (on chain) because the effect is exclusive");
			IL_88a0: ldloc.1
			IL_88a1: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
			IL_88a6: ldloc.s 98
			IL_88a8: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
			IL_88ad: ldfld string SelfEffect::EffectName
			IL_88b2: ldstr " - Removing (on chain) because the effect is exclusive"
			IL_88b7: call string [netstandard]System.String::Concat(string, string)
			IL_88bc: call void [UnityEngine.CoreModule]UnityEngine.Debug::Log(object)
			// 								gamePlayer.CurrentEffectVisuals.Remove(gamePlayer.CurrentSelfEffects[num24].AssociatedFeedback);
			IL_88c1: ldloc.1
			IL_88c2: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
			IL_88c7: ldloc.1
			IL_88c8: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
			IL_88cd: ldloc.s 98
			IL_88cf: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
			IL_88d4: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
			IL_88d9: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Remove(!0)
			IL_88de: pop
			// 								Object.Destroy(gamePlayer.CurrentSelfEffects[num24].AssociatedFeedback.gameObject);
			IL_88df: ldloc.1
			IL_88e0: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
			IL_88e5: ldloc.s 98
			IL_88e7: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
			IL_88ec: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
			IL_88f1: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
			IL_88f6: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

			// 							gamePlayer.CurrentSelfEffects.RemoveAt(num24);
			IL_88fb: ldloc.1
			IL_88fc: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
			IL_8901: ldloc.s 98
			IL_8903: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::RemoveAt(int32)

			// 					for (int num24 = gamePlayer.CurrentSelfEffects.Count - 1; num24 >= 0; num24--)
			IL_8908: ldloc.s 98
			IL_890a: ldc.i4.1
			IL_890b: sub
			IL_890c: stloc.s 98

			// 					for (int num24 = gamePlayer.CurrentSelfEffects.Count - 1; num24 >= 0; num24--)
			IL_890e: ldloc.s 98
			IL_8910: ldc.i4.0
			IL_8911: bge IL_8870
		// end loop

		// 				gamePlayer.CurrentSelfEffects.Add(selectedCard.Model.ChainSelfEffects[num22].CopyWithName(selectedCard.Model.ChainSelfEffects[num22].EffectName));
		IL_8916: ldloc.1
		IL_8917: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_891c: ldarg.0
		IL_891d: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_8922: ldfld class Card InGameCard::Model
		IL_8927: ldfld class SelfEffect[] Card::ChainSelfEffects
		IL_892c: ldloc.s 96
		IL_892e: ldelem.ref
		IL_892f: ldarg.0
		IL_8930: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_8935: ldfld class Card InGameCard::Model
		IL_893a: ldfld class SelfEffect[] Card::ChainSelfEffects
		IL_893f: ldloc.s 96
		IL_8941: ldelem.ref
		IL_8942: ldfld string SelfEffect::EffectName
		IL_8947: callvirt instance class SelfEffect SelfEffect::CopyWithName(string)
		IL_894c: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::Add(!0)
		// 				gamePlayer.CurrentSelfEffects[gamePlayer.CurrentSelfEffects.Count - 1].Duration += num21;
		IL_8951: ldloc.1
		IL_8952: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_8957: ldloc.1
		IL_8958: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_895d: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
		IL_8962: ldc.i4.1
		IL_8963: sub
		IL_8964: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_8969: dup
		IL_896a: ldfld int32 SelfEffect::Duration
		IL_896f: ldloc.s 95
		IL_8971: add
		IL_8972: stfld int32 SelfEffect::Duration
		// 				if ((bool)gamePlayer.CurrentSelfEffects[gamePlayer.CurrentSelfEffects.Count - 1].Icon)
		IL_8977: ldloc.1
		IL_8978: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_897d: ldloc.1
		IL_897e: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_8983: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
		IL_8988: ldc.i4.1
		IL_8989: sub
		IL_898a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_898f: ldfld class [UnityEngine.CoreModule]UnityEngine.Sprite SelfEffect::Icon
		IL_8994: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_8999: brfalse IL_8a1e

		// 					specialEffectsGraphics = Object.Instantiate(gamePlayer.EffectPrefab);
		IL_899e: ldloc.1
		IL_899f: ldfld class SpecialEffectsGraphics GamePlayer::EffectPrefab
		IL_89a4: call !!0 [UnityEngine.CoreModule]UnityEngine.Object::Instantiate<class SpecialEffectsGraphics>(!!0)
		IL_89a9: stloc.2
		// 					gamePlayer.CurrentEffectVisuals.Add(specialEffectsGraphics);
		IL_89aa: ldloc.1
		IL_89ab: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
		IL_89b0: ldloc.2
		IL_89b1: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Add(!0)
		// 					specialEffectsGraphics.transform.SetParent(gamePlayer.EffectsCardPos);
		IL_89b6: ldloc.2
		IL_89b7: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
		IL_89bc: ldloc.1
		IL_89bd: ldfld class [UnityEngine.CoreModule]UnityEngine.RectTransform GamePlayer::EffectsCardPos
		IL_89c2: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::SetParent(class [UnityEngine.CoreModule]UnityEngine.Transform)
		// 					specialEffectsGraphics.transform.SetAsFirstSibling();
		IL_89c7: ldloc.2
		IL_89c8: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
		IL_89cd: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::SetAsFirstSibling()
		// 					specialEffectsGraphics.transform.localScale = Vector3.one;
		IL_89d2: ldloc.2
		IL_89d3: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
		IL_89d8: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_one()
		IL_89dd: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_localScale(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
		// 					gamePlayer.CurrentSelfEffects[gamePlayer.CurrentSelfEffects.Count - 1].AssociatedFeedback = specialEffectsGraphics;
		IL_89e2: ldloc.1
		IL_89e3: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_89e8: ldloc.1
		IL_89e9: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_89ee: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
		IL_89f3: ldc.i4.1
		IL_89f4: sub
		IL_89f5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_89fa: ldloc.2
		IL_89fb: stfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		// 					specialEffectsGraphics.Init(gamePlayer.CurrentSelfEffects[gamePlayer.CurrentSelfEffects.Count - 1]);
		IL_8a00: ldloc.2
		IL_8a01: ldloc.1
		IL_8a02: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_8a07: ldloc.1
		IL_8a08: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_8a0d: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
		IL_8a12: ldc.i4.1
		IL_8a13: sub
		IL_8a14: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_8a19: callvirt instance void SpecialEffectsGraphics::Init(class SelfEffect)

		// 			for (int num22 = 0; num22 < selectedCard.Model.ChainSelfEffects.Length; num22++)
		IL_8a1e: ldloc.s 96
		IL_8a20: ldc.i4.1
		IL_8a21: add
		IL_8a22: stloc.s 96

		// 			for (int num22 = 0; num22 < selectedCard.Model.ChainSelfEffects.Length; num22++)
		IL_8a24: ldloc.s 96
		IL_8a26: ldarg.0
		IL_8a27: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_8a2c: ldfld class Card InGameCard::Model
		IL_8a31: ldfld class SelfEffect[] Card::ChainSelfEffects
		IL_8a36: ldlen
		IL_8a37: conv.i4
		IL_8a38: blt IL_86cb
	// end loop

	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.RemoveInRunEffects(selectedCard.Model.RemovedInRunEffects));
	IL_8a3d: ldarg.0
	IL_8a3e: ldloc.1
	IL_8a3f: ldloc.1
	IL_8a40: ldarg.0
	IL_8a41: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_8a46: ldfld class Card InGameCard::Model
	IL_8a4b: ldfld class PassiveEquipment[] Card::RemovedInRunEffects
	IL_8a50: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::RemoveInRunEffects(class PassiveEquipment[])
	IL_8a55: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_8a5a: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 		<>1__state = 34;
	IL_8a5f: ldarg.0
	IL_8a60: ldc.i4.s 34
	IL_8a62: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		return true;
	IL_8a67: ldc.i4.1
	IL_8a68: ret

	// 		<>1__state = -1;
	IL_8a69: ldarg.0
	IL_8a6a: ldc.i4.m1
	IL_8a6b: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		if (<specialEffects>5__30.Count > gamePlayer.Stats.Specials.Count)
	IL_8a70: ldarg.0
	IL_8a71: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
	IL_8a76: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Count()
	IL_8a7b: ldloc.1
	IL_8a7c: ldfld class PlayerStats GamePlayer::Stats
	IL_8a81: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_8a86: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
	IL_8a8b: ble IL_8b29

	// 			bool flag = true;
	IL_8a90: ldc.i4.1
	IL_8a91: stloc.s 99
	// 			for (int num2 = <specialEffects>5__30.Count - 1; num2 >= 0; num2--)
	IL_8a93: ldarg.0
	IL_8a94: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
	IL_8a99: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Count()
	IL_8a9e: ldc.i4.1
	IL_8a9f: sub
	IL_8aa0: stloc.s 100
	// 				flag = true;
	IL_8aa2: br.s IL_8b1f
	// loop start (head: IL_8b1f)
		IL_8aa4: ldc.i4.1
		IL_8aa5: stloc.s 99
		// 				for (int i = 0; i < gamePlayer.Stats.Specials.Count; i++)
		IL_8aa7: ldc.i4.0
		IL_8aa8: stloc.s 101
		// 					if (gamePlayer.Stats.Specials[i].Model == <specialEffects>5__30[num2].Stat)
		IL_8aaa: br.s IL_8ae7
		// loop start (head: IL_8ae7)
			IL_8aac: ldloc.1
			IL_8aad: ldfld class PlayerStats GamePlayer::Stats
			IL_8ab2: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_8ab7: ldloc.s 101
			IL_8ab9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_8abe: ldfld class SpecialStat InGameSpecialStat::Model
			IL_8ac3: ldarg.0
			IL_8ac4: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
			IL_8ac9: ldloc.s 100
			IL_8acb: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Item(int32)
			IL_8ad0: ldfld class SpecialStat SpecialStatEffect::Stat
			IL_8ad5: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_8ada: brfalse.s IL_8ae1

			// 						flag = false;
			IL_8adc: ldc.i4.0
			IL_8add: stloc.s 99
			// 						break;
			IL_8adf: br.s IL_8afb

			// 				for (int i = 0; i < gamePlayer.Stats.Specials.Count; i++)
			IL_8ae1: ldloc.s 101
			IL_8ae3: ldc.i4.1
			IL_8ae4: add
			IL_8ae5: stloc.s 101

			// 				for (int i = 0; i < gamePlayer.Stats.Specials.Count; i++)
			IL_8ae7: ldloc.s 101
			IL_8ae9: ldloc.1
			IL_8aea: ldfld class PlayerStats GamePlayer::Stats
			IL_8aef: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_8af4: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
			IL_8af9: blt.s IL_8aac
		// end loop

		// 				if (flag)
		IL_8afb: ldloc.s 99
		IL_8afd: brfalse.s IL_8b19

		// 					<specialEffects>5__30.RemoveAt(num2);
		IL_8aff: ldarg.0
		IL_8b00: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
		IL_8b05: ldloc.s 100
		IL_8b07: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::RemoveAt(int32)
		// 					<specialCosts>5__31.RemoveAt(num2);
		IL_8b0c: ldarg.0
		IL_8b0d: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost> GamePlayer/'<PlayCard>d__194'::'<specialCosts>5__31'
		IL_8b12: ldloc.s 100
		IL_8b14: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost>::RemoveAt(int32)

		// 			for (int num2 = <specialEffects>5__30.Count - 1; num2 >= 0; num2--)
		IL_8b19: ldloc.s 100
		IL_8b1b: ldc.i4.1
		IL_8b1c: sub
		IL_8b1d: stloc.s 100

		// 			for (int num2 = <specialEffects>5__30.Count - 1; num2 >= 0; num2--)
		IL_8b1f: ldloc.s 100
		IL_8b21: ldc.i4.0
		IL_8b22: bge.s IL_8aa4
	// end loop

	// 		else if (<specialEffects>5__30.Count < gamePlayer.Stats.Specials.Count)
	IL_8b24: br IL_8c66

	IL_8b29: ldarg.0
	IL_8b2a: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
	IL_8b2f: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Count()
	IL_8b34: ldloc.1
	IL_8b35: ldfld class PlayerStats GamePlayer::Stats
	IL_8b3a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_8b3f: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
	IL_8b44: bge IL_8c66

	// 			bool flag2 = true;
	IL_8b49: ldc.i4.1
	IL_8b4a: stloc.s 102
	// 			for (int j = 0; j < gamePlayer.Stats.Specials.Count; j++)
	IL_8b4c: ldc.i4.0
	IL_8b4d: stloc.s 103
	// 				flag2 = true;
	IL_8b4f: br IL_8c4f
	// loop start (head: IL_8c4f)
		IL_8b54: ldc.i4.1
		IL_8b55: stloc.s 102
		// 				for (int k = 0; k < <specialEffects>5__30.Count; k++)
		IL_8b57: ldc.i4.0
		IL_8b58: stloc.s 104
		// 					if (<specialEffects>5__30[k].Stat == gamePlayer.Stats.Specials[j].Model)
		IL_8b5a: br.s IL_8b97
		// loop start (head: IL_8b97)
			IL_8b5c: ldarg.0
			IL_8b5d: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
			IL_8b62: ldloc.s 104
			IL_8b64: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Item(int32)
			IL_8b69: ldfld class SpecialStat SpecialStatEffect::Stat
			IL_8b6e: ldloc.1
			IL_8b6f: ldfld class PlayerStats GamePlayer::Stats
			IL_8b74: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_8b79: ldloc.s 103
			IL_8b7b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_8b80: ldfld class SpecialStat InGameSpecialStat::Model
			IL_8b85: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_8b8a: brfalse.s IL_8b91

			// 						flag2 = false;
			IL_8b8c: ldc.i4.0
			IL_8b8d: stloc.s 102
			// 						break;
			IL_8b8f: br.s IL_8ba6

			// 				for (int k = 0; k < <specialEffects>5__30.Count; k++)
			IL_8b91: ldloc.s 104
			IL_8b93: ldc.i4.1
			IL_8b94: add
			IL_8b95: stloc.s 104

			// 				for (int k = 0; k < <specialEffects>5__30.Count; k++)
			IL_8b97: ldloc.s 104
			IL_8b99: ldarg.0
			IL_8b9a: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
			IL_8b9f: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Count()
			IL_8ba4: blt.s IL_8b5c
		// end loop

		// 				if (flag2)
		IL_8ba6: ldloc.s 102
		IL_8ba8: brfalse IL_8c49

		// 					<specialEffects>5__30.Insert(j, new SpecialStatEffect());
		IL_8bad: ldarg.0
		IL_8bae: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
		IL_8bb3: ldloc.s 103
		IL_8bb5: newobj instance void SpecialStatEffect::.ctor()
		IL_8bba: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::Insert(int32, !0)
		// 					<specialCosts>5__31.Insert(j, new SpecialStatCost());
		IL_8bbf: ldarg.0
		IL_8bc0: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost> GamePlayer/'<PlayCard>d__194'::'<specialCosts>5__31'
		IL_8bc5: ldloc.s 103
		IL_8bc7: newobj instance void SpecialStatCost::.ctor()
		IL_8bcc: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost>::Insert(int32, !0)
		// 					<specialEffects>5__30[j].Stat = gamePlayer.Stats.Specials[j].Model;
		IL_8bd1: ldarg.0
		IL_8bd2: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
		IL_8bd7: ldloc.s 103
		IL_8bd9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Item(int32)
		IL_8bde: ldloc.1
		IL_8bdf: ldfld class PlayerStats GamePlayer::Stats
		IL_8be4: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
		IL_8be9: ldloc.s 103
		IL_8beb: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
		IL_8bf0: ldfld class SpecialStat InGameSpecialStat::Model
		IL_8bf5: stfld class SpecialStat SpecialStatEffect::Stat
		// 					<specialEffects>5__30[j].Effect = 0;
		IL_8bfa: ldarg.0
		IL_8bfb: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
		IL_8c00: ldloc.s 103
		IL_8c02: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Item(int32)
		IL_8c07: ldc.i4.0
		IL_8c08: stfld int32 SpecialStatEffect::Effect
		// 					<specialCosts>5__31[j].Stat = gamePlayer.Stats.Specials[j].Model;
		IL_8c0d: ldarg.0
		IL_8c0e: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost> GamePlayer/'<PlayCard>d__194'::'<specialCosts>5__31'
		IL_8c13: ldloc.s 103
		IL_8c15: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost>::get_Item(int32)
		IL_8c1a: ldloc.1
		IL_8c1b: ldfld class PlayerStats GamePlayer::Stats
		IL_8c20: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
		IL_8c25: ldloc.s 103
		IL_8c27: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
		IL_8c2c: ldfld class SpecialStat InGameSpecialStat::Model
		IL_8c31: stfld class SpecialStat SpecialStatCost::Stat
		// 					<specialCosts>5__31[j].StatCost = 0;
		IL_8c36: ldarg.0
		IL_8c37: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost> GamePlayer/'<PlayCard>d__194'::'<specialCosts>5__31'
		IL_8c3c: ldloc.s 103
		IL_8c3e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost>::get_Item(int32)
		IL_8c43: ldc.i4.0
		IL_8c44: stfld int32 SpecialStatCost::StatCost

		// 			for (int j = 0; j < gamePlayer.Stats.Specials.Count; j++)
		IL_8c49: ldloc.s 103
		IL_8c4b: ldc.i4.1
		IL_8c4c: add
		IL_8c4d: stloc.s 103

		// 			for (int j = 0; j < gamePlayer.Stats.Specials.Count; j++)
		IL_8c4f: ldloc.s 103
		IL_8c51: ldloc.1
		IL_8c52: ldfld class PlayerStats GamePlayer::Stats
		IL_8c57: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
		IL_8c5c: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
		IL_8c61: blt IL_8b54
	// end loop

	// 		if (selectedCard.Model.DetectHiddenEnemies && !gamePlayer.CurrentRoom.DetectionActive)
	IL_8c66: ldarg.0
	IL_8c67: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_8c6c: ldfld class Card InGameCard::Model
	IL_8c71: ldfld bool Card::DetectHiddenEnemies
	IL_8c76: brfalse IL_8d57

	IL_8c7b: ldloc.1
	IL_8c7c: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8c81: ldfld bool InGameRoom::DetectionActive
	IL_8c86: brtrue IL_8d57

	// 			if (!gamePlayer.willDetectEnemy)
	IL_8c8b: ldloc.1
	IL_8c8c: call instance bool GamePlayer::get_willDetectEnemy()
	IL_8c91: brtrue.s IL_8cde

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.NoEnemiesDetected, selectedCard.Model.NoEnemiesDetected, gamePlayer.PlayedCardPos.position));
	IL_8c93: ldarg.0
	IL_8c94: ldloc.1
	IL_8c95: ldloc.1
	IL_8c96: ldloc.1
	IL_8c97: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_8c9c: ldfld class AnimatedText TextObjects::NoEnemiesDetected
	IL_8ca1: ldarg.0
	IL_8ca2: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_8ca7: ldfld class Card InGameCard::Model
	IL_8cac: ldfld string Card::NoEnemiesDetected
	IL_8cb1: ldloc.1
	IL_8cb2: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_8cb7: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_8cbc: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_8cc1: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_8cc6: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 				<>1__state = 35;
	IL_8ccb: ldarg.0
	IL_8ccc: ldc.i4.s 35
	IL_8cce: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 				return true;
	IL_8cd3: ldc.i4.1
	IL_8cd4: ret

	// 		<>1__state = -1;
	IL_8cd5: ldarg.0
	IL_8cd6: ldc.i4.m1
	IL_8cd7: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		goto IL_8d27;
	IL_8cdc: br.s IL_8d27

	// 			<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemiesDetected, selectedCard.Model.EnemiesDetected, gamePlayer.PlayedCardPos.position));
	IL_8cde: ldarg.0
	IL_8cdf: ldloc.1
	IL_8ce0: ldloc.1
	IL_8ce1: ldloc.1
	IL_8ce2: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_8ce7: ldfld class AnimatedText TextObjects::EnemiesDetected
	IL_8cec: ldarg.0
	IL_8ced: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_8cf2: ldfld class Card InGameCard::Model
	IL_8cf7: ldfld string Card::EnemiesDetected
	IL_8cfc: ldloc.1
	IL_8cfd: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_8d02: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_8d07: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_8d0c: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_8d11: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 			<>1__state = 36;
	IL_8d16: ldarg.0
	IL_8d17: ldc.i4.s 36
	IL_8d19: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 			return true;
	IL_8d1e: ldc.i4.1
	IL_8d1f: ret

	// 		<>1__state = -1;
	IL_8d20: ldarg.0
	IL_8d21: ldc.i4.m1
	IL_8d22: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'

	// 		gamePlayer.CurrentRoom.DetectionActive = true;
	IL_8d27: ldloc.1
	IL_8d28: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8d2d: ldc.i4.1
	IL_8d2e: stfld bool InGameRoom::DetectionActive
	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.SpawnHiddenEnemies(detected: true));
	IL_8d33: ldarg.0
	IL_8d34: ldloc.1
	IL_8d35: ldloc.1
	IL_8d36: ldc.i4.1
	IL_8d37: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::SpawnHiddenEnemies(bool)
	IL_8d3c: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_8d41: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 		<>1__state = 37;
	IL_8d46: ldarg.0
	IL_8d47: ldc.i4.s 37
	IL_8d49: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		return true;
	IL_8d4e: ldc.i4.1
	IL_8d4f: ret

	// 		<>1__state = -1;
	IL_8d50: ldarg.0
	IL_8d51: ldc.i4.m1
	IL_8d52: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'

	// 		if (selectedCard.CurrentStaminaCost + <bonusStaminaCost>5__10 > 0)
	IL_8d57: ldarg.0
	IL_8d58: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_8d5d: callvirt instance int32 InGameCard::get_CurrentStaminaCost()
	IL_8d62: ldarg.0
	IL_8d63: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusStaminaCost>5__10'
	IL_8d68: add
	IL_8d69: ldc.i4.0
	IL_8d6a: ble IL_8e09

	// 			gamePlayer.Stats.CurrentStamina -= selectedCard.CurrentStaminaCost + <bonusStaminaCost>5__10;
	IL_8d6f: ldloc.1
	IL_8d70: ldfld class PlayerStats GamePlayer::Stats
	IL_8d75: dup
	IL_8d76: ldfld int32 PlayerStats::CurrentStamina
	IL_8d7b: ldarg.0
	IL_8d7c: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_8d81: callvirt instance int32 InGameCard::get_CurrentStaminaCost()
	IL_8d86: ldarg.0
	IL_8d87: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusStaminaCost>5__10'
	IL_8d8c: add
	IL_8d8d: sub
	IL_8d8e: stfld int32 PlayerStats::CurrentStamina
	// 			gamePlayer.StartCoroutine(gamePlayer.PlayStaminaChangeFeedback(selectedCard.CurrentStaminaCost + <bonusStaminaCost>5__10, positive: false, selectedCard.Graphics.EffectsOriginPos.position, gamePlayer.Stats.CurrentStamina));
	IL_8d93: ldloc.1
	IL_8d94: ldloc.1
	IL_8d95: ldarg.0
	IL_8d96: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_8d9b: callvirt instance int32 InGameCard::get_CurrentStaminaCost()
	IL_8da0: ldarg.0
	IL_8da1: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusStaminaCost>5__10'
	IL_8da6: add
	IL_8da7: ldc.i4.0
	IL_8da8: ldarg.0
	IL_8da9: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_8dae: ldfld class CardGraphics InGameCard::Graphics
	IL_8db3: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform CardGraphics::EffectsOriginPos
	IL_8db8: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_8dbd: ldloc.1
	IL_8dbe: ldfld class PlayerStats GamePlayer::Stats
	IL_8dc3: ldfld int32 PlayerStats::CurrentStamina
	IL_8dc8: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayStaminaChangeFeedback(int32, bool, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, int32)
	IL_8dcd: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_8dd2: pop
	// 			if (selectedCard.CurrentStaminaCost + <bonusStaminaCost>5__10 > 0)
	IL_8dd3: ldarg.0
	IL_8dd4: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_8dd9: callvirt instance int32 InGameCard::get_CurrentStaminaCost()
	IL_8dde: ldarg.0
	IL_8ddf: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusStaminaCost>5__10'
	IL_8de4: add
	IL_8de5: ldc.i4.0
	IL_8de6: ble.s IL_8e09

	// 				<>2__current = new WaitForSeconds(0.3f);
	IL_8de8: ldarg.0
	IL_8de9: ldc.r4 0.3
	IL_8dee: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_8df3: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 				<>1__state = 38;
	IL_8df8: ldarg.0
	IL_8df9: ldc.i4.s 38
	IL_8dfb: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 				return true;
	IL_8e00: ldc.i4.1
	IL_8e01: ret

	// 		<>1__state = -1;
	IL_8e02: ldarg.0
	IL_8e03: ldc.i4.m1
	IL_8e04: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'

	// 		if (selectedCard.CurrentGoldCost > 0)
	IL_8e09: ldarg.0
	IL_8e0a: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_8e0f: callvirt instance int32 InGameCard::get_CurrentGoldCost()
	IL_8e14: ldc.i4.0
	IL_8e15: ble.s IL_8e92

	// 			gamePlayer.ChosenBuild.CurrentGold -= selectedCard.CurrentGoldCost;
	IL_8e17: ldloc.1
	IL_8e18: ldfld class CharacterBuild GamePlayer::ChosenBuild
	IL_8e1d: dup
	IL_8e1e: ldfld int32 CharacterBuild::CurrentGold
	IL_8e23: ldarg.0
	IL_8e24: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_8e29: callvirt instance int32 InGameCard::get_CurrentGoldCost()
	IL_8e2e: sub
	IL_8e2f: stfld int32 CharacterBuild::CurrentGold
	// 			gamePlayer.StartCoroutine(gamePlayer.PlayGoldChangeFeedback(selectedCard.CurrentGoldCost, gamePlayer.Stats.Graphics.Gold.transform.position, gamePlayer.ChosenBuild.CurrentGold));
	IL_8e34: ldloc.1
	IL_8e35: ldloc.1
	IL_8e36: ldarg.0
	IL_8e37: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_8e3c: callvirt instance int32 InGameCard::get_CurrentGoldCost()
	IL_8e41: ldloc.1
	IL_8e42: ldfld class PlayerStats GamePlayer::Stats
	IL_8e47: ldfld class PlayerStatsGraphics PlayerStats::Graphics
	IL_8e4c: ldfld class [UnityEngine.UI]UnityEngine.UI.Text PlayerStatsGraphics::Gold
	IL_8e51: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_8e56: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_8e5b: ldloc.1
	IL_8e5c: ldfld class CharacterBuild GamePlayer::ChosenBuild
	IL_8e61: ldfld int32 CharacterBuild::CurrentGold
	IL_8e66: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayGoldChangeFeedback(int32, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, int32)
	IL_8e6b: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_8e70: pop
	// 			<>2__current = new WaitForSeconds(0.3f);
	IL_8e71: ldarg.0
	IL_8e72: ldc.r4 0.3
	IL_8e77: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_8e7c: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 			<>1__state = 39;
	IL_8e81: ldarg.0
	IL_8e82: ldc.i4.s 39
	IL_8e84: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 			return true;
	IL_8e89: ldc.i4.1
	IL_8e8a: ret

	// 		<>1__state = -1;
	IL_8e8b: ldarg.0
	IL_8e8c: ldc.i4.m1
	IL_8e8d: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'

	// 		<extraStun>5__41 = 0;
	IL_8e92: ldarg.0
	IL_8e93: ldc.i4.0
	IL_8e94: stfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	// 		goto IL_917c;
	IL_8e99: br IL_917c

	// 			if (gamePlayer.Stats.Specials[<extraStun>5__41].Model.IsSpent)
	IL_8e9e: ldloc.1
	IL_8e9f: ldfld class PlayerStats GamePlayer::Stats
	IL_8ea4: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_8ea9: ldarg.0
	IL_8eaa: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_8eaf: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_8eb4: ldfld class SpecialStat InGameSpecialStat::Model
	IL_8eb9: ldfld bool SpecialStat::IsSpent
	IL_8ebe: brfalse IL_916a

	// 				if (selectedCard.Model.SpecialCosts.Length != 0)
	IL_8ec3: ldarg.0
	IL_8ec4: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_8ec9: ldfld class Card InGameCard::Model
	IL_8ece: ldfld class SpecialStatCost[] Card::SpecialCosts
	IL_8ed3: ldlen
	IL_8ed4: brfalse IL_90ae

	// 					if (gamePlayer.Stats.Specials[<extraStun>5__41].Model == selectedCard.Model.SpecialCosts[0].Stat && ((selectedCard.Model.DamagePerSpecialCharge > 0) | <spendAllSpecialStat>5__37))
	IL_8ed9: ldloc.1
	IL_8eda: ldfld class PlayerStats GamePlayer::Stats
	IL_8edf: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_8ee4: ldarg.0
	IL_8ee5: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_8eea: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_8eef: ldfld class SpecialStat InGameSpecialStat::Model
	IL_8ef4: ldarg.0
	IL_8ef5: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_8efa: ldfld class Card InGameCard::Model
	IL_8eff: ldfld class SpecialStatCost[] Card::SpecialCosts
	IL_8f04: ldc.i4.0
	IL_8f05: ldelem.ref
	IL_8f06: ldfld class SpecialStat SpecialStatCost::Stat
	IL_8f0b: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_8f10: brfalse IL_8fea

	IL_8f15: ldarg.0
	IL_8f16: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_8f1b: ldfld class Card InGameCard::Model
	IL_8f20: ldfld int32 Card::DamagePerSpecialCharge
	IL_8f25: ldc.i4.0
	IL_8f26: cgt
	IL_8f28: ldarg.0
	IL_8f29: ldfld bool GamePlayer/'<PlayCard>d__194'::'<spendAllSpecialStat>5__37'
	IL_8f2e: or
	IL_8f2f: brfalse IL_8fea

	// 						int currentValue = gamePlayer.Stats.Specials[<extraStun>5__41].CurrentValue;
	IL_8f34: ldloc.1
	IL_8f35: ldfld class PlayerStats GamePlayer::Stats
	IL_8f3a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_8f3f: ldarg.0
	IL_8f40: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_8f45: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_8f4a: callvirt instance int32 InGameSpecialStat::get_CurrentValue()
	IL_8f4f: stloc.s 105
	// 						gamePlayer.Stats.Specials[<extraStun>5__41].ChangeValue(-gamePlayer.Stats.Specials[<extraStun>5__41].CurrentValue);
	IL_8f51: ldloc.1
	IL_8f52: ldfld class PlayerStats GamePlayer::Stats
	IL_8f57: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_8f5c: ldarg.0
	IL_8f5d: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_8f62: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_8f67: ldloc.1
	IL_8f68: ldfld class PlayerStats GamePlayer::Stats
	IL_8f6d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_8f72: ldarg.0
	IL_8f73: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_8f78: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_8f7d: callvirt instance int32 InGameSpecialStat::get_CurrentValue()
	IL_8f82: neg
	IL_8f83: callvirt instance void InGameSpecialStat::ChangeValue(int32)
	// 						gamePlayer.StartCoroutine(gamePlayer.PlaySpecialStatChangeFeedback(-currentValue, positive: true, gamePlayer.Stats.Specials[<extraStun>5__41], selectedCard.Graphics.EffectsOriginPos.position));
	IL_8f88: ldloc.1
	IL_8f89: ldloc.1
	IL_8f8a: ldloc.s 105
	IL_8f8c: neg
	IL_8f8d: ldc.i4.1
	IL_8f8e: ldloc.1
	IL_8f8f: ldfld class PlayerStats GamePlayer::Stats
	IL_8f94: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_8f99: ldarg.0
	IL_8f9a: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_8f9f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_8fa4: ldarg.0
	IL_8fa5: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_8faa: ldfld class CardGraphics InGameCard::Graphics
	IL_8faf: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform CardGraphics::EffectsOriginPos
	IL_8fb4: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_8fb9: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlaySpecialStatChangeFeedback(int32, bool, class InGameSpecialStat, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_8fbe: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_8fc3: pop
	// 						<>2__current = new WaitForSeconds(0.3f);
	IL_8fc4: ldarg.0
	IL_8fc5: ldc.r4 0.3
	IL_8fca: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_8fcf: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 						<>1__state = 40;
	IL_8fd4: ldarg.0
	IL_8fd5: ldc.i4.s 40
	IL_8fd7: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 						return true;
	IL_8fdc: ldc.i4.1
	IL_8fdd: ret

	// 		<>1__state = -1;
	IL_8fde: ldarg.0
	IL_8fdf: ldc.i4.m1
	IL_8fe0: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		goto IL_916a;
	IL_8fe5: br IL_916a

	// 					gamePlayer.Stats.Specials[<extraStun>5__41].ChangeValue(-<specialCosts>5__31[<extraStun>5__41].StatCost);
	IL_8fea: ldloc.1
	IL_8feb: ldfld class PlayerStats GamePlayer::Stats
	IL_8ff0: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_8ff5: ldarg.0
	IL_8ff6: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_8ffb: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_9000: ldarg.0
	IL_9001: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost> GamePlayer/'<PlayCard>d__194'::'<specialCosts>5__31'
	IL_9006: ldarg.0
	IL_9007: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_900c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost>::get_Item(int32)
	IL_9011: ldfld int32 SpecialStatCost::StatCost
	IL_9016: neg
	IL_9017: callvirt instance void InGameSpecialStat::ChangeValue(int32)
	// 					gamePlayer.StartCoroutine(gamePlayer.PlaySpecialStatChangeFeedback(-<specialCosts>5__31[<extraStun>5__41].StatCost, positive: true, gamePlayer.Stats.Specials[<extraStun>5__41], selectedCard.Graphics.EffectsOriginPos.position));
	IL_901c: ldloc.1
	IL_901d: ldloc.1
	IL_901e: ldarg.0
	IL_901f: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost> GamePlayer/'<PlayCard>d__194'::'<specialCosts>5__31'
	IL_9024: ldarg.0
	IL_9025: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_902a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost>::get_Item(int32)
	IL_902f: ldfld int32 SpecialStatCost::StatCost
	IL_9034: neg
	IL_9035: ldc.i4.1
	IL_9036: ldloc.1
	IL_9037: ldfld class PlayerStats GamePlayer::Stats
	IL_903c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_9041: ldarg.0
	IL_9042: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_9047: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_904c: ldarg.0
	IL_904d: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_9052: ldfld class CardGraphics InGameCard::Graphics
	IL_9057: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform CardGraphics::EffectsOriginPos
	IL_905c: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_9061: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlaySpecialStatChangeFeedback(int32, bool, class InGameSpecialStat, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_9066: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_906b: pop
	// 					if (<specialCosts>5__31[<extraStun>5__41].StatCost > 0)
	IL_906c: ldarg.0
	IL_906d: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost> GamePlayer/'<PlayCard>d__194'::'<specialCosts>5__31'
	IL_9072: ldarg.0
	IL_9073: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_9078: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost>::get_Item(int32)
	IL_907d: ldfld int32 SpecialStatCost::StatCost
	IL_9082: ldc.i4.0
	IL_9083: ble IL_916a

	// 						<>2__current = new WaitForSeconds(0.3f);
	IL_9088: ldarg.0
	IL_9089: ldc.r4 0.3
	IL_908e: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_9093: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 						<>1__state = 41;
	IL_9098: ldarg.0
	IL_9099: ldc.i4.s 41
	IL_909b: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 						return true;
	IL_90a0: ldc.i4.1
	IL_90a1: ret

	// 		<>1__state = -1;
	IL_90a2: ldarg.0
	IL_90a3: ldc.i4.m1
	IL_90a4: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		goto IL_916a;
	IL_90a9: br IL_916a

	// 					gamePlayer.Stats.Specials[<extraStun>5__41].ChangeValue(-<specialCosts>5__31[<extraStun>5__41].StatCost);
	IL_90ae: ldloc.1
	IL_90af: ldfld class PlayerStats GamePlayer::Stats
	IL_90b4: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_90b9: ldarg.0
	IL_90ba: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_90bf: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_90c4: ldarg.0
	IL_90c5: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost> GamePlayer/'<PlayCard>d__194'::'<specialCosts>5__31'
	IL_90ca: ldarg.0
	IL_90cb: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_90d0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost>::get_Item(int32)
	IL_90d5: ldfld int32 SpecialStatCost::StatCost
	IL_90da: neg
	IL_90db: callvirt instance void InGameSpecialStat::ChangeValue(int32)
	// 					gamePlayer.StartCoroutine(gamePlayer.PlaySpecialStatChangeFeedback(-<specialCosts>5__31[<extraStun>5__41].StatCost, positive: true, gamePlayer.Stats.Specials[<extraStun>5__41], selectedCard.Graphics.EffectsOriginPos.position));
	IL_90e0: ldloc.1
	IL_90e1: ldloc.1
	IL_90e2: ldarg.0
	IL_90e3: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost> GamePlayer/'<PlayCard>d__194'::'<specialCosts>5__31'
	IL_90e8: ldarg.0
	IL_90e9: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_90ee: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost>::get_Item(int32)
	IL_90f3: ldfld int32 SpecialStatCost::StatCost
	IL_90f8: neg
	IL_90f9: ldc.i4.1
	IL_90fa: ldloc.1
	IL_90fb: ldfld class PlayerStats GamePlayer::Stats
	IL_9100: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_9105: ldarg.0
	IL_9106: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_910b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_9110: ldarg.0
	IL_9111: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_9116: ldfld class CardGraphics InGameCard::Graphics
	IL_911b: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform CardGraphics::EffectsOriginPos
	IL_9120: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_9125: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlaySpecialStatChangeFeedback(int32, bool, class InGameSpecialStat, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_912a: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_912f: pop
	// 					if (<specialCosts>5__31[<extraStun>5__41].StatCost > 0)
	IL_9130: ldarg.0
	IL_9131: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost> GamePlayer/'<PlayCard>d__194'::'<specialCosts>5__31'
	IL_9136: ldarg.0
	IL_9137: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_913c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost>::get_Item(int32)
	IL_9141: ldfld int32 SpecialStatCost::StatCost
	IL_9146: ldc.i4.0
	IL_9147: ble.s IL_916a

	// 						<>2__current = new WaitForSeconds(0.3f);
	IL_9149: ldarg.0
	IL_914a: ldc.r4 0.3
	IL_914f: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_9154: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 						<>1__state = 42;
	IL_9159: ldarg.0
	IL_915a: ldc.i4.s 42
	IL_915c: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 						return true;
	IL_9161: ldc.i4.1
	IL_9162: ret

	// 		<>1__state = -1;
	IL_9163: ldarg.0
	IL_9164: ldc.i4.m1
	IL_9165: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'

	// 		<extraStun>5__41++;
	IL_916a: ldarg.0
	IL_916b: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_9170: stloc.s 35
	// 		if (<extraStun>5__41 < <specialCosts>5__31.Count)
	IL_9172: ldarg.0
	IL_9173: ldloc.s 35
	IL_9175: ldc.i4.1
	IL_9176: add
	IL_9177: stfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'

	IL_917c: ldarg.0
	IL_917d: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_9182: ldarg.0
	IL_9183: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost> GamePlayer/'<PlayCard>d__194'::'<specialCosts>5__31'
	IL_9188: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SpecialStatCost>::get_Count()
	IL_918d: blt IL_8e9e

	// 		gamePlayer.CurePoison(selectedCard.Model.CuredPoisons);
	IL_9192: ldloc.1
	IL_9193: ldarg.0
	IL_9194: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_9199: ldfld class Card InGameCard::Model
	IL_919e: ldfld valuetype AntidoteType Card::CuredPoisons
	IL_91a3: call instance void GamePlayer::CurePoison(valuetype AntidoteType)
	// 		num25 = 0;
	IL_91a8: ldc.i4.0
	IL_91a9: stloc.3
	// 		if (selectedCard.Model.HealOnlyOnImpact)
	IL_91aa: ldarg.0
	IL_91ab: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_91b0: ldfld class Card InGameCard::Model
	IL_91b5: ldfld bool Card::HealOnlyOnImpact
	IL_91ba: brfalse.s IL_91d4

	// 			if (<impactedEnemy>5__38)
	IL_91bc: ldarg.0
	IL_91bd: ldfld bool GamePlayer/'<PlayCard>d__194'::'<impactedEnemy>5__38'
	IL_91c2: brfalse.s IL_91e2

	// 				num25 += selectedCard.CurrentRegainedHP;
	IL_91c4: ldloc.3
	IL_91c5: ldarg.0
	IL_91c6: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_91cb: callvirt instance int32 InGameCard::get_CurrentRegainedHP()
	IL_91d0: add
	IL_91d1: stloc.3
	// 			num25 += selectedCard.CurrentRegainedHP;
	IL_91d2: br.s IL_91e2

	IL_91d4: ldloc.3
	IL_91d5: ldarg.0
	IL_91d6: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_91db: callvirt instance int32 InGameCard::get_CurrentRegainedHP()
	IL_91e0: add
	IL_91e1: stloc.3

	// 		if (num25 + <bonusRegainedHealth>5__18 != 0)
	IL_91e2: ldloc.3
	IL_91e3: ldarg.0
	IL_91e4: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusRegainedHealth>5__18'
	IL_91e9: add
	IL_91ea: brfalse.s IL_925f

	// 			gamePlayer.Stats.CurrentHP += num25 + <bonusRegainedHealth>5__18;
	IL_91ec: ldloc.1
	IL_91ed: ldfld class PlayerStats GamePlayer::Stats
	IL_91f2: dup
	IL_91f3: ldfld int32 PlayerStats::CurrentHP
	IL_91f8: ldloc.3
	IL_91f9: ldarg.0
	IL_91fa: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusRegainedHealth>5__18'
	IL_91ff: add
	IL_9200: add
	IL_9201: stfld int32 PlayerStats::CurrentHP
	// 			gamePlayer.StartCoroutine(gamePlayer.PlayHealthChangeFeedback(num25 + <bonusRegainedHealth>5__18, positive: true, 0, noCard: false, selectedCard.Graphics.EffectsOriginPos.position, gamePlayer.Stats.CurrentHP));
	IL_9206: ldloc.1
	IL_9207: ldloc.1
	IL_9208: ldloc.3
	IL_9209: ldarg.0
	IL_920a: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusRegainedHealth>5__18'
	IL_920f: add
	IL_9210: ldc.i4.1
	IL_9211: ldc.i4.0
	IL_9212: ldc.i4.0
	IL_9213: ldarg.0
	IL_9214: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_9219: ldfld class CardGraphics InGameCard::Graphics
	IL_921e: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform CardGraphics::EffectsOriginPos
	IL_9223: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_9228: ldloc.1
	IL_9229: ldfld class PlayerStats GamePlayer::Stats
	IL_922e: ldfld int32 PlayerStats::CurrentHP
	IL_9233: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayHealthChangeFeedback(int32, bool, int32, bool, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, int32)
	IL_9238: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_923d: pop
	// 			<>2__current = new WaitForSeconds(0.3f);
	IL_923e: ldarg.0
	IL_923f: ldc.r4 0.3
	IL_9244: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_9249: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 			<>1__state = 43;
	IL_924e: ldarg.0
	IL_924f: ldc.i4.s 43
	IL_9251: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 			return true;
	IL_9256: ldc.i4.1
	IL_9257: ret

	// 		<>1__state = -1;
	IL_9258: ldarg.0
	IL_9259: ldc.i4.m1
	IL_925a: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'

	// 		num28 = 0;
	IL_925f: ldc.i4.0
	IL_9260: stloc.s 4
	// 		if (selectedCard.Model.RegainStaminaOnlyOnImpact)
	IL_9262: ldarg.0
	IL_9263: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_9268: ldfld class Card InGameCard::Model
	IL_926d: ldfld bool Card::RegainStaminaOnlyOnImpact
	IL_9272: brfalse.s IL_928b

	// 			if (<impactedEnemy>5__38)
	IL_9274: ldarg.0
	IL_9275: ldfld bool GamePlayer/'<PlayCard>d__194'::'<impactedEnemy>5__38'
	IL_927a: brfalse.s IL_9298

	// 				num28 = selectedCard.CurrentRegainedStamina;
	IL_927c: ldarg.0
	IL_927d: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_9282: callvirt instance int32 InGameCard::get_CurrentRegainedStamina()
	IL_9287: stloc.s 4
	// 			num28 = selectedCard.CurrentRegainedStamina;
	IL_9289: br.s IL_9298

	IL_928b: ldarg.0
	IL_928c: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_9291: callvirt instance int32 InGameCard::get_CurrentRegainedStamina()
	IL_9296: stloc.s 4

	// 		if (num28 + <bonusRegainedStamina>5__19 > 0)
	IL_9298: ldloc.s 4
	IL_929a: ldarg.0
	IL_929b: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusRegainedStamina>5__19'
	IL_92a0: add
	IL_92a1: ldc.i4.0
	IL_92a2: ble.s IL_9317

	// 			gamePlayer.Stats.CurrentStamina += num28 + <bonusRegainedStamina>5__19;
	IL_92a4: ldloc.1
	IL_92a5: ldfld class PlayerStats GamePlayer::Stats
	IL_92aa: dup
	IL_92ab: ldfld int32 PlayerStats::CurrentStamina
	IL_92b0: ldloc.s 4
	IL_92b2: ldarg.0
	IL_92b3: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusRegainedStamina>5__19'
	IL_92b8: add
	IL_92b9: add
	IL_92ba: stfld int32 PlayerStats::CurrentStamina
	// 			gamePlayer.StartCoroutine(gamePlayer.PlayStaminaChangeFeedback(num28 + <bonusRegainedStamina>5__19, positive: true, selectedCard.Graphics.EffectsOriginPos.position, gamePlayer.Stats.CurrentStamina));
	IL_92bf: ldloc.1
	IL_92c0: ldloc.1
	IL_92c1: ldloc.s 4
	IL_92c3: ldarg.0
	IL_92c4: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusRegainedStamina>5__19'
	IL_92c9: add
	IL_92ca: ldc.i4.1
	IL_92cb: ldarg.0
	IL_92cc: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_92d1: ldfld class CardGraphics InGameCard::Graphics
	IL_92d6: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform CardGraphics::EffectsOriginPos
	IL_92db: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_92e0: ldloc.1
	IL_92e1: ldfld class PlayerStats GamePlayer::Stats
	IL_92e6: ldfld int32 PlayerStats::CurrentStamina
	IL_92eb: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayStaminaChangeFeedback(int32, bool, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, int32)
	IL_92f0: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_92f5: pop
	// 			<>2__current = new WaitForSeconds(0.3f);
	IL_92f6: ldarg.0
	IL_92f7: ldc.r4 0.3
	IL_92fc: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_9301: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 			<>1__state = 44;
	IL_9306: ldarg.0
	IL_9307: ldc.i4.s 44
	IL_9309: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 			return true;
	IL_930e: ldc.i4.1
	IL_930f: ret

	// 		<>1__state = -1;
	IL_9310: ldarg.0
	IL_9311: ldc.i4.m1
	IL_9312: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'

	// 		if (selectedCard.EarnedGold + <bonusEarnedGold>5__20 > 0)
	IL_9317: ldarg.0
	IL_9318: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_931d: callvirt instance int32 InGameCard::get_EarnedGold()
	IL_9322: ldarg.0
	IL_9323: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusEarnedGold>5__20'
	IL_9328: add
	IL_9329: ldc.i4.0
	IL_932a: ble.s IL_9381

	// 			gamePlayer.StartCoroutine(gamePlayer.GetGold(selectedCard.EarnedGold + <bonusEarnedGold>5__20, selectedCard.Graphics.EffectsOriginPos.position));
	IL_932c: ldloc.1
	IL_932d: ldloc.1
	IL_932e: ldarg.0
	IL_932f: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_9334: callvirt instance int32 InGameCard::get_EarnedGold()
	IL_9339: ldarg.0
	IL_933a: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusEarnedGold>5__20'
	IL_933f: add
	IL_9340: ldarg.0
	IL_9341: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_9346: ldfld class CardGraphics InGameCard::Graphics
	IL_934b: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform CardGraphics::EffectsOriginPos
	IL_9350: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_9355: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::GetGold(int32, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_935a: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_935f: pop
	// 			<>2__current = new WaitForSeconds(0.3f);
	IL_9360: ldarg.0
	IL_9361: ldc.r4 0.3
	IL_9366: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_936b: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 			<>1__state = 45;
	IL_9370: ldarg.0
	IL_9371: ldc.i4.s 45
	IL_9373: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 			return true;
	IL_9378: ldc.i4.1
	IL_9379: ret

	// 		<>1__state = -1;
	IL_937a: ldarg.0
	IL_937b: ldc.i4.m1
	IL_937c: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'

	// 		if (selectedCard.Model.EarnedXP > 0)
	IL_9381: ldarg.0
	IL_9382: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_9387: ldfld class Card InGameCard::Model
	IL_938c: ldfld int32 Card::EarnedXP
	IL_9391: ldc.i4.0
	IL_9392: ble.s IL_93e7

	// 			gamePlayer.StartCoroutine(gamePlayer.GetXP(selectedCard.Model.EarnedXP, selectedCard.Graphics.EffectsOriginPos.position));
	IL_9394: ldloc.1
	IL_9395: ldloc.1
	IL_9396: ldarg.0
	IL_9397: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_939c: ldfld class Card InGameCard::Model
	IL_93a1: ldfld int32 Card::EarnedXP
	IL_93a6: ldarg.0
	IL_93a7: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_93ac: ldfld class CardGraphics InGameCard::Graphics
	IL_93b1: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform CardGraphics::EffectsOriginPos
	IL_93b6: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_93bb: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::GetXP(int32, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_93c0: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_93c5: pop
	// 			<>2__current = new WaitForSeconds(0.3f);
	IL_93c6: ldarg.0
	IL_93c7: ldc.r4 0.3
	IL_93cc: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_93d1: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 			<>1__state = 46;
	IL_93d6: ldarg.0
	IL_93d7: ldc.i4.s 46
	IL_93d9: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 			return true;
	IL_93de: ldc.i4.1
	IL_93df: ret

	// 		<>1__state = -1;
	IL_93e0: ldarg.0
	IL_93e1: ldc.i4.m1
	IL_93e2: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'

	// 		if (selectedCard.Model.SpecialStatsEffects.Length != 0)
	IL_93e7: ldarg.0
	IL_93e8: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_93ed: ldfld class Card InGameCard::Model
	IL_93f2: ldfld class ChanceSpecialStatEffect[] Card::SpecialStatsEffects
	IL_93f7: ldlen
	IL_93f8: brfalse IL_94f4

	// 			int num40 = 0;
	IL_93fd: ldc.i4.0
	IL_93fe: stloc.s 106
	// 			for (int num41 = 0; num41 < <specialEffects>5__30.Count; num41++)
	IL_9400: ldc.i4.0
	IL_9401: stloc.s 107
	// 				for (int num42 = 0; num42 < selectedCard.Model.SpecialStatsEffects.Length; num42++)
	IL_9403: br IL_94e2
	// loop start (head: IL_94e2)
		IL_9408: ldc.i4.0
		IL_9409: stloc.s 108
		// 					if (!selectedCard.Model.SpecialStatsEffects[num42].WorkOnlyOnImpact || <impactedEnemy>5__38)
		IL_940b: br IL_94c3
		// loop start (head: IL_94c3)
			IL_9410: ldarg.0
			IL_9411: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_9416: ldfld class Card InGameCard::Model
			IL_941b: ldfld class ChanceSpecialStatEffect[] Card::SpecialStatsEffects
			IL_9420: ldloc.s 108
			IL_9422: ldelem.ref
			IL_9423: ldfld bool ChanceSpecialStatEffect::WorkOnlyOnImpact
			IL_9428: brfalse.s IL_9435

			IL_942a: ldarg.0
			IL_942b: ldfld bool GamePlayer/'<PlayCard>d__194'::'<impactedEnemy>5__38'
			IL_9430: brfalse IL_94bd

			// 						num40 = Random.Range(0, 100);
			IL_9435: ldc.i4.0
			IL_9436: ldc.i4.s 100
			IL_9438: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
			IL_943d: stloc.s 106
			// 						if (<specialEffects>5__30[num41].Stat == selectedCard.Model.SpecialStatsEffects[num42].Stat && num40 < selectedCard.Model.SpecialStatsEffects[num42].ChanceToHappen)
			IL_943f: ldarg.0
			IL_9440: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
			IL_9445: ldloc.s 107
			IL_9447: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Item(int32)
			IL_944c: ldfld class SpecialStat SpecialStatEffect::Stat
			IL_9451: ldarg.0
			IL_9452: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_9457: ldfld class Card InGameCard::Model
			IL_945c: ldfld class ChanceSpecialStatEffect[] Card::SpecialStatsEffects
			IL_9461: ldloc.s 108
			IL_9463: ldelem.ref
			IL_9464: ldfld class SpecialStat ChanceSpecialStatEffect::Stat
			IL_9469: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_946e: brfalse.s IL_94bd

			IL_9470: ldloc.s 106
			IL_9472: ldarg.0
			IL_9473: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_9478: ldfld class Card InGameCard::Model
			IL_947d: ldfld class ChanceSpecialStatEffect[] Card::SpecialStatsEffects
			IL_9482: ldloc.s 108
			IL_9484: ldelem.ref
			IL_9485: ldfld int32 ChanceSpecialStatEffect::ChanceToHappen
			IL_948a: bge.s IL_94bd

			// 							<specialEffects>5__30[num41].Effect += selectedCard.Model.SpecialStatsEffects[num42].Effect;
			IL_948c: ldarg.0
			IL_948d: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
			IL_9492: ldloc.s 107
			IL_9494: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Item(int32)
			IL_9499: dup
			IL_949a: ldfld int32 SpecialStatEffect::Effect
			IL_949f: ldarg.0
			IL_94a0: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_94a5: ldfld class Card InGameCard::Model
			IL_94aa: ldfld class ChanceSpecialStatEffect[] Card::SpecialStatsEffects
			IL_94af: ldloc.s 108
			IL_94b1: ldelem.ref
			IL_94b2: ldfld int32 ChanceSpecialStatEffect::Effect
			IL_94b7: add
			IL_94b8: stfld int32 SpecialStatEffect::Effect

			// 				for (int num42 = 0; num42 < selectedCard.Model.SpecialStatsEffects.Length; num42++)
			IL_94bd: ldloc.s 108
			IL_94bf: ldc.i4.1
			IL_94c0: add
			IL_94c1: stloc.s 108

			// 				for (int num42 = 0; num42 < selectedCard.Model.SpecialStatsEffects.Length; num42++)
			IL_94c3: ldloc.s 108
			IL_94c5: ldarg.0
			IL_94c6: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_94cb: ldfld class Card InGameCard::Model
			IL_94d0: ldfld class ChanceSpecialStatEffect[] Card::SpecialStatsEffects
			IL_94d5: ldlen
			IL_94d6: conv.i4
			IL_94d7: blt IL_9410
		// end loop

		// 			for (int num41 = 0; num41 < <specialEffects>5__30.Count; num41++)
		IL_94dc: ldloc.s 107
		IL_94de: ldc.i4.1
		IL_94df: add
		IL_94e0: stloc.s 107

		// 			for (int num41 = 0; num41 < <specialEffects>5__30.Count; num41++)
		IL_94e2: ldloc.s 107
		IL_94e4: ldarg.0
		IL_94e5: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
		IL_94ea: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Count()
		IL_94ef: blt IL_9408
	// end loop

	// 		if (gamePlayer.LastPlayedCard != null && gamePlayer.IsOnChain && selectedCard.Model.ChainSpecialStatsEffects.Length != 0)
	IL_94f4: ldloc.1
	IL_94f5: ldfld class Card GamePlayer::LastPlayedCard
	IL_94fa: ldnull
	IL_94fb: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_9500: brfalse IL_961d

	IL_9505: ldloc.1
	IL_9506: call instance bool GamePlayer::get_IsOnChain()
	IL_950b: brfalse IL_961d

	// 			int num43 = 0;
	IL_9510: ldarg.0
	IL_9511: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_9516: ldfld class Card InGameCard::Model
	IL_951b: ldfld class ChanceSpecialStatEffect[] Card::ChainSpecialStatsEffects
	IL_9520: ldlen
	IL_9521: brfalse IL_961d

	IL_9526: ldc.i4.0
	IL_9527: stloc.s 109
	// 			for (int num44 = 0; num44 < <specialEffects>5__30.Count; num44++)
	IL_9529: ldc.i4.0
	IL_952a: stloc.s 110
	// 				for (int num45 = 0; num45 < selectedCard.Model.ChainSpecialStatsEffects.Length; num45++)
	IL_952c: br IL_960b
	// loop start (head: IL_960b)
		IL_9531: ldc.i4.0
		IL_9532: stloc.s 111
		// 					if (!selectedCard.Model.ChainSpecialStatsEffects[num45].WorkOnlyOnImpact || <impactedEnemy>5__38)
		IL_9534: br IL_95ec
		// loop start (head: IL_95ec)
			IL_9539: ldarg.0
			IL_953a: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_953f: ldfld class Card InGameCard::Model
			IL_9544: ldfld class ChanceSpecialStatEffect[] Card::ChainSpecialStatsEffects
			IL_9549: ldloc.s 111
			IL_954b: ldelem.ref
			IL_954c: ldfld bool ChanceSpecialStatEffect::WorkOnlyOnImpact
			IL_9551: brfalse.s IL_955e

			IL_9553: ldarg.0
			IL_9554: ldfld bool GamePlayer/'<PlayCard>d__194'::'<impactedEnemy>5__38'
			IL_9559: brfalse IL_95e6

			// 						num43 = Random.Range(0, 100);
			IL_955e: ldc.i4.0
			IL_955f: ldc.i4.s 100
			IL_9561: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
			IL_9566: stloc.s 109
			// 						if (<specialEffects>5__30[num44].Stat == selectedCard.Model.ChainSpecialStatsEffects[num45].Stat && num43 < selectedCard.Model.ChainSpecialStatsEffects[num45].ChanceToHappen)
			IL_9568: ldarg.0
			IL_9569: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
			IL_956e: ldloc.s 110
			IL_9570: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Item(int32)
			IL_9575: ldfld class SpecialStat SpecialStatEffect::Stat
			IL_957a: ldarg.0
			IL_957b: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_9580: ldfld class Card InGameCard::Model
			IL_9585: ldfld class ChanceSpecialStatEffect[] Card::ChainSpecialStatsEffects
			IL_958a: ldloc.s 111
			IL_958c: ldelem.ref
			IL_958d: ldfld class SpecialStat ChanceSpecialStatEffect::Stat
			IL_9592: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_9597: brfalse.s IL_95e6

			IL_9599: ldloc.s 109
			IL_959b: ldarg.0
			IL_959c: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_95a1: ldfld class Card InGameCard::Model
			IL_95a6: ldfld class ChanceSpecialStatEffect[] Card::ChainSpecialStatsEffects
			IL_95ab: ldloc.s 111
			IL_95ad: ldelem.ref
			IL_95ae: ldfld int32 ChanceSpecialStatEffect::ChanceToHappen
			IL_95b3: bge.s IL_95e6

			// 							<specialEffects>5__30[num44].Effect += selectedCard.Model.ChainSpecialStatsEffects[num45].Effect;
			IL_95b5: ldarg.0
			IL_95b6: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
			IL_95bb: ldloc.s 110
			IL_95bd: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Item(int32)
			IL_95c2: dup
			IL_95c3: ldfld int32 SpecialStatEffect::Effect
			IL_95c8: ldarg.0
			IL_95c9: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_95ce: ldfld class Card InGameCard::Model
			IL_95d3: ldfld class ChanceSpecialStatEffect[] Card::ChainSpecialStatsEffects
			IL_95d8: ldloc.s 111
			IL_95da: ldelem.ref
			IL_95db: ldfld int32 ChanceSpecialStatEffect::Effect
			IL_95e0: add
			IL_95e1: stfld int32 SpecialStatEffect::Effect

			// 				for (int num45 = 0; num45 < selectedCard.Model.ChainSpecialStatsEffects.Length; num45++)
			IL_95e6: ldloc.s 111
			IL_95e8: ldc.i4.1
			IL_95e9: add
			IL_95ea: stloc.s 111

			// 				for (int num45 = 0; num45 < selectedCard.Model.ChainSpecialStatsEffects.Length; num45++)
			IL_95ec: ldloc.s 111
			IL_95ee: ldarg.0
			IL_95ef: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_95f4: ldfld class Card InGameCard::Model
			IL_95f9: ldfld class ChanceSpecialStatEffect[] Card::ChainSpecialStatsEffects
			IL_95fe: ldlen
			IL_95ff: conv.i4
			IL_9600: blt IL_9539
		// end loop

		// 			for (int num44 = 0; num44 < <specialEffects>5__30.Count; num44++)
		IL_9605: ldloc.s 110
		IL_9607: ldc.i4.1
		IL_9608: add
		IL_9609: stloc.s 110

		// 			for (int num44 = 0; num44 < <specialEffects>5__30.Count; num44++)
		IL_960b: ldloc.s 110
		IL_960d: ldarg.0
		IL_960e: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
		IL_9613: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Count()
		IL_9618: blt IL_9531
	// end loop

	// 		<extraStun>5__41 = 0;
	IL_961d: ldarg.0
	IL_961e: ldc.i4.0
	IL_961f: stfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	// 		goto IL_96f4;
	IL_9624: br IL_96f4

	// 			gamePlayer.Stats.Specials[<extraStun>5__41].ChangeValue(<specialEffects>5__30[<extraStun>5__41].Effect);
	IL_9629: ldloc.1
	IL_962a: ldfld class PlayerStats GamePlayer::Stats
	IL_962f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_9634: ldarg.0
	IL_9635: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_963a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_963f: ldarg.0
	IL_9640: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
	IL_9645: ldarg.0
	IL_9646: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_964b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Item(int32)
	IL_9650: ldfld int32 SpecialStatEffect::Effect
	IL_9655: callvirt instance void InGameSpecialStat::ChangeValue(int32)
	// 			gamePlayer.StartCoroutine(gamePlayer.PlaySpecialStatChangeFeedback(<specialEffects>5__30[<extraStun>5__41].Effect, positive: true, gamePlayer.Stats.Specials[<extraStun>5__41], selectedCard.Graphics.EffectsOriginPos.position));
	IL_965a: ldloc.1
	IL_965b: ldloc.1
	IL_965c: ldarg.0
	IL_965d: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
	IL_9662: ldarg.0
	IL_9663: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_9668: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Item(int32)
	IL_966d: ldfld int32 SpecialStatEffect::Effect
	IL_9672: ldc.i4.1
	IL_9673: ldloc.1
	IL_9674: ldfld class PlayerStats GamePlayer::Stats
	IL_9679: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_967e: ldarg.0
	IL_967f: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_9684: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_9689: ldarg.0
	IL_968a: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_968f: ldfld class CardGraphics InGameCard::Graphics
	IL_9694: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform CardGraphics::EffectsOriginPos
	IL_9699: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_969e: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlaySpecialStatChangeFeedback(int32, bool, class InGameSpecialStat, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_96a3: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_96a8: pop
	// 			if (<specialEffects>5__30[<extraStun>5__41].Effect != 0)
	IL_96a9: ldarg.0
	IL_96aa: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
	IL_96af: ldarg.0
	IL_96b0: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_96b5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Item(int32)
	IL_96ba: ldfld int32 SpecialStatEffect::Effect
	IL_96bf: brfalse.s IL_96e2

	// 				<>2__current = new WaitForSeconds(0.3f);
	IL_96c1: ldarg.0
	IL_96c2: ldc.r4 0.3
	IL_96c7: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_96cc: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 				<>1__state = 47;
	IL_96d1: ldarg.0
	IL_96d2: ldc.i4.s 47
	IL_96d4: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 				return true;
	IL_96d9: ldc.i4.1
	IL_96da: ret

	// 		<>1__state = -1;
	IL_96db: ldarg.0
	IL_96dc: ldc.i4.m1
	IL_96dd: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'

	// 		<extraStun>5__41++;
	IL_96e2: ldarg.0
	IL_96e3: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_96e8: stloc.s 35
	// 		if (<extraStun>5__41 < <specialEffects>5__30.Count)
	IL_96ea: ldarg.0
	IL_96eb: ldloc.s 35
	IL_96ed: ldc.i4.1
	IL_96ee: add
	IL_96ef: stfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'

	IL_96f4: ldarg.0
	IL_96f5: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_96fa: ldarg.0
	IL_96fb: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect> GamePlayer/'<PlayCard>d__194'::'<specialEffects>5__30'
	IL_9700: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SpecialStatEffect>::get_Count()
	IL_9705: blt IL_9629

	// 		if (selectedCard.Model.HiddenVariablesEffects != null && selectedCard.Model.HiddenVariablesEffects.Length != 0)
	IL_970a: ldarg.0
	IL_970b: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_9710: ldfld class Card InGameCard::Model
	IL_9715: ldfld class ChanceHiddenVarEffect[] Card::HiddenVariablesEffects
	IL_971a: brfalse IL_9962

	IL_971f: ldarg.0
	IL_9720: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_9725: ldfld class Card InGameCard::Model
	IL_972a: ldfld class ChanceHiddenVarEffect[] Card::HiddenVariablesEffects
	IL_972f: ldlen
	IL_9730: brfalse IL_9962

	// 			for (int num49 = 0; num49 < selectedCard.Model.HiddenVariablesEffects.Length; num49++)
	IL_9735: ldc.i4.0
	IL_9736: stloc.s 112
	// 				if (!selectedCard.Model.HiddenVariablesEffects[num49].Variable || (!selectedCard.Model.HiddenVariablesEffects[num49].Variable.UpdateConditions.VariableIsUpdated && !selectedCard.Model.HiddenVariablesEffects[num49].ForceModification) || (Random.Range(0, 100) >= selectedCard.Model.HiddenVariablesEffects[num49].ChanceToHappen && selectedCard.Model.HiddenVariablesEffects[num49].RandomChance))
	IL_9738: br IL_9949
	// loop start (head: IL_9949)
		IL_973d: ldarg.0
		IL_973e: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_9743: ldfld class Card InGameCard::Model
		IL_9748: ldfld class ChanceHiddenVarEffect[] Card::HiddenVariablesEffects
		IL_974d: ldloc.s 112
		IL_974f: ldelem.ref
		IL_9750: ldfld class GameVar ChanceHiddenVarEffect::Variable
		IL_9755: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_975a: brfalse IL_9943

		IL_975f: ldarg.0
		IL_9760: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_9765: ldfld class Card InGameCard::Model
		IL_976a: ldfld class ChanceHiddenVarEffect[] Card::HiddenVariablesEffects
		IL_976f: ldloc.s 112
		IL_9771: ldelem.ref
		IL_9772: ldfld class GameVar ChanceHiddenVarEffect::Variable
		IL_9777: ldfld class VarConditions GameVar::UpdateConditions
		IL_977c: callvirt instance bool VarConditions::get_VariableIsUpdated()
		IL_9781: brtrue.s IL_97a0

		// (no C# code)
		IL_9783: ldarg.0
		IL_9784: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_9789: ldfld class Card InGameCard::Model
		IL_978e: ldfld class ChanceHiddenVarEffect[] Card::HiddenVariablesEffects
		IL_9793: ldloc.s 112
		IL_9795: ldelem.ref
		IL_9796: ldfld bool ChanceHiddenVarEffect::ForceModification
		IL_979b: brfalse IL_9943

		IL_97a0: ldc.i4.0
		IL_97a1: ldc.i4.s 100
		IL_97a3: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
		IL_97a8: ldarg.0
		IL_97a9: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_97ae: ldfld class Card InGameCard::Model
		IL_97b3: ldfld class ChanceHiddenVarEffect[] Card::HiddenVariablesEffects
		IL_97b8: ldloc.s 112
		IL_97ba: ldelem.ref
		IL_97bb: ldfld int32 ChanceHiddenVarEffect::ChanceToHappen
		IL_97c0: blt.s IL_97df

		// 				if (<hiddenVarEffects>5__32.Count == 0)
		IL_97c2: ldarg.0
		IL_97c3: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_97c8: ldfld class Card InGameCard::Model
		IL_97cd: ldfld class ChanceHiddenVarEffect[] Card::HiddenVariablesEffects
		IL_97d2: ldloc.s 112
		IL_97d4: ldelem.ref
		IL_97d5: ldfld bool ChanceHiddenVarEffect::RandomChance
		IL_97da: brtrue IL_9943

		IL_97df: ldarg.0
		IL_97e0: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
		IL_97e5: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
		IL_97ea: brtrue.s IL_9825

		// 					<hiddenVarEffects>5__32.Add(new HiddenVarEffect());
		IL_97ec: ldarg.0
		IL_97ed: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
		IL_97f2: newobj instance void HiddenVarEffect::.ctor()
		IL_97f7: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::Add(!0)
		// 					<hiddenVarEffects>5__32[0].Variable = selectedCard.Model.HiddenVariablesEffects[num49].Variable;
		IL_97fc: ldarg.0
		IL_97fd: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
		IL_9802: ldc.i4.0
		IL_9803: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
		IL_9808: ldarg.0
		IL_9809: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_980e: ldfld class Card InGameCard::Model
		IL_9813: ldfld class ChanceHiddenVarEffect[] Card::HiddenVariablesEffects
		IL_9818: ldloc.s 112
		IL_981a: ldelem.ref
		IL_981b: ldfld class GameVar ChanceHiddenVarEffect::Variable
		IL_9820: stfld class GameVar HiddenVarEffect::Variable

		// 				for (int num50 = 0; num50 < <hiddenVarEffects>5__32.Count; num50++)
		IL_9825: ldc.i4.0
		IL_9826: stloc.s 113
		// 					if (<hiddenVarEffects>5__32[num50].Variable == selectedCard.Model.HiddenVariablesEffects[num49].Variable)
		IL_9828: br IL_9931
		// loop start (head: IL_9931)
			IL_982d: ldarg.0
			IL_982e: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_9833: ldloc.s 113
			IL_9835: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
			IL_983a: ldfld class GameVar HiddenVarEffect::Variable
			IL_983f: ldarg.0
			IL_9840: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_9845: ldfld class Card InGameCard::Model
			IL_984a: ldfld class ChanceHiddenVarEffect[] Card::HiddenVariablesEffects
			IL_984f: ldloc.s 112
			IL_9851: ldelem.ref
			IL_9852: ldfld class GameVar ChanceHiddenVarEffect::Variable
			IL_9857: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_985c: brfalse.s IL_9894

			// 						<hiddenVarEffects>5__32[num50].Effect += selectedCard.Model.HiddenVariablesEffects[num49].ComputeEffect();
			IL_985e: ldarg.0
			IL_985f: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_9864: ldloc.s 113
			IL_9866: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
			IL_986b: dup
			IL_986c: ldfld int32 HiddenVarEffect::Effect
			IL_9871: ldarg.0
			IL_9872: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_9877: ldfld class Card InGameCard::Model
			IL_987c: ldfld class ChanceHiddenVarEffect[] Card::HiddenVariablesEffects
			IL_9881: ldloc.s 112
			IL_9883: ldelem.ref
			IL_9884: callvirt instance int32 ChanceHiddenVarEffect::ComputeEffect()
			IL_9889: add
			IL_988a: stfld int32 HiddenVarEffect::Effect
			// 						break;
			IL_988f: br IL_9943

			// 					if (num50 == <hiddenVarEffects>5__32.Count - 1)
			IL_9894: ldloc.s 113
			IL_9896: ldarg.0
			IL_9897: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_989c: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
			IL_98a1: ldc.i4.1
			IL_98a2: sub
			IL_98a3: bne.un IL_992b

			// 						<hiddenVarEffects>5__32.Add(new HiddenVarEffect());
			IL_98a8: ldarg.0
			IL_98a9: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_98ae: newobj instance void HiddenVarEffect::.ctor()
			IL_98b3: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::Add(!0)
			// 						<hiddenVarEffects>5__32[<hiddenVarEffects>5__32.Count - 1].Variable = selectedCard.Model.HiddenVariablesEffects[num49].Variable;
			IL_98b8: ldarg.0
			IL_98b9: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_98be: ldarg.0
			IL_98bf: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_98c4: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
			IL_98c9: ldc.i4.1
			IL_98ca: sub
			IL_98cb: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
			IL_98d0: ldarg.0
			IL_98d1: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_98d6: ldfld class Card InGameCard::Model
			IL_98db: ldfld class ChanceHiddenVarEffect[] Card::HiddenVariablesEffects
			IL_98e0: ldloc.s 112
			IL_98e2: ldelem.ref
			IL_98e3: ldfld class GameVar ChanceHiddenVarEffect::Variable
			IL_98e8: stfld class GameVar HiddenVarEffect::Variable
			// 						<hiddenVarEffects>5__32[<hiddenVarEffects>5__32.Count - 1].Effect += selectedCard.Model.HiddenVariablesEffects[num49].ComputeEffect();
			IL_98ed: ldarg.0
			IL_98ee: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_98f3: ldarg.0
			IL_98f4: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_98f9: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
			IL_98fe: ldc.i4.1
			IL_98ff: sub
			IL_9900: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
			IL_9905: dup
			IL_9906: ldfld int32 HiddenVarEffect::Effect
			IL_990b: ldarg.0
			IL_990c: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_9911: ldfld class Card InGameCard::Model
			IL_9916: ldfld class ChanceHiddenVarEffect[] Card::HiddenVariablesEffects
			IL_991b: ldloc.s 112
			IL_991d: ldelem.ref
			IL_991e: callvirt instance int32 ChanceHiddenVarEffect::ComputeEffect()
			IL_9923: add
			IL_9924: stfld int32 HiddenVarEffect::Effect
			// 						break;
			IL_9929: br.s IL_9943

			// 				for (int num50 = 0; num50 < <hiddenVarEffects>5__32.Count; num50++)
			IL_992b: ldloc.s 113
			IL_992d: ldc.i4.1
			IL_992e: add
			IL_992f: stloc.s 113

			// 				for (int num50 = 0; num50 < <hiddenVarEffects>5__32.Count; num50++)
			IL_9931: ldloc.s 113
			IL_9933: ldarg.0
			IL_9934: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_9939: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
			IL_993e: blt IL_982d
		// end loop

		// 			for (int num49 = 0; num49 < selectedCard.Model.HiddenVariablesEffects.Length; num49++)
		IL_9943: ldloc.s 112
		IL_9945: ldc.i4.1
		IL_9946: add
		IL_9947: stloc.s 112

		// 			for (int num49 = 0; num49 < selectedCard.Model.HiddenVariablesEffects.Length; num49++)
		IL_9949: ldloc.s 112
		IL_994b: ldarg.0
		IL_994c: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_9951: ldfld class Card InGameCard::Model
		IL_9956: ldfld class ChanceHiddenVarEffect[] Card::HiddenVariablesEffects
		IL_995b: ldlen
		IL_995c: conv.i4
		IL_995d: blt IL_973d
	// end loop

	// 		if (gamePlayer.LastPlayedCard != null && selectedCard.Model.ChainHiddenVariablesEffects != null && gamePlayer.IsOnChain && selectedCard.Model.ChainHiddenVariablesEffects.Length != 0)
	IL_9962: ldloc.1
	IL_9963: ldfld class Card GamePlayer::LastPlayedCard
	IL_9968: ldnull
	IL_9969: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_996e: brfalse IL_9bd6

	IL_9973: ldarg.0
	IL_9974: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_9979: ldfld class Card InGameCard::Model
	IL_997e: ldfld class ChanceHiddenVarEffect[] Card::ChainHiddenVariablesEffects
	IL_9983: brfalse IL_9bd6

	// (no C# code)
	IL_9988: ldloc.1
	IL_9989: call instance bool GamePlayer::get_IsOnChain()
	IL_998e: brfalse IL_9bd6

	// 			for (int num51 = 0; num51 < selectedCard.Model.ChainHiddenVariablesEffects.Length; num51++)
	IL_9993: ldarg.0
	IL_9994: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_9999: ldfld class Card InGameCard::Model
	IL_999e: ldfld class ChanceHiddenVarEffect[] Card::ChainHiddenVariablesEffects
	IL_99a3: ldlen
	IL_99a4: brfalse IL_9bd6

	IL_99a9: ldc.i4.0
	IL_99aa: stloc.s 114
	// 				if (!selectedCard.Model.ChainHiddenVariablesEffects[num51].Variable || (!selectedCard.Model.ChainHiddenVariablesEffects[num51].Variable.UpdateConditions.VariableIsUpdated && !selectedCard.Model.ChainHiddenVariablesEffects[num51].ForceModification) || (Random.Range(0, 100) >= selectedCard.Model.ChainHiddenVariablesEffects[num51].ChanceToHappen && selectedCard.Model.ChainHiddenVariablesEffects[num51].RandomChance))
	IL_99ac: br IL_9bbd
	// loop start (head: IL_9bbd)
		IL_99b1: ldarg.0
		IL_99b2: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_99b7: ldfld class Card InGameCard::Model
		IL_99bc: ldfld class ChanceHiddenVarEffect[] Card::ChainHiddenVariablesEffects
		IL_99c1: ldloc.s 114
		IL_99c3: ldelem.ref
		IL_99c4: ldfld class GameVar ChanceHiddenVarEffect::Variable
		IL_99c9: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_99ce: brfalse IL_9bb7

		IL_99d3: ldarg.0
		IL_99d4: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_99d9: ldfld class Card InGameCard::Model
		IL_99de: ldfld class ChanceHiddenVarEffect[] Card::ChainHiddenVariablesEffects
		IL_99e3: ldloc.s 114
		IL_99e5: ldelem.ref
		IL_99e6: ldfld class GameVar ChanceHiddenVarEffect::Variable
		IL_99eb: ldfld class VarConditions GameVar::UpdateConditions
		IL_99f0: callvirt instance bool VarConditions::get_VariableIsUpdated()
		IL_99f5: brtrue.s IL_9a14

		// (no C# code)
		IL_99f7: ldarg.0
		IL_99f8: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_99fd: ldfld class Card InGameCard::Model
		IL_9a02: ldfld class ChanceHiddenVarEffect[] Card::ChainHiddenVariablesEffects
		IL_9a07: ldloc.s 114
		IL_9a09: ldelem.ref
		IL_9a0a: ldfld bool ChanceHiddenVarEffect::ForceModification
		IL_9a0f: brfalse IL_9bb7

		IL_9a14: ldc.i4.0
		IL_9a15: ldc.i4.s 100
		IL_9a17: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
		IL_9a1c: ldarg.0
		IL_9a1d: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_9a22: ldfld class Card InGameCard::Model
		IL_9a27: ldfld class ChanceHiddenVarEffect[] Card::ChainHiddenVariablesEffects
		IL_9a2c: ldloc.s 114
		IL_9a2e: ldelem.ref
		IL_9a2f: ldfld int32 ChanceHiddenVarEffect::ChanceToHappen
		IL_9a34: blt.s IL_9a53

		// 				if (<hiddenVarEffects>5__32.Count == 0)
		IL_9a36: ldarg.0
		IL_9a37: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_9a3c: ldfld class Card InGameCard::Model
		IL_9a41: ldfld class ChanceHiddenVarEffect[] Card::ChainHiddenVariablesEffects
		IL_9a46: ldloc.s 114
		IL_9a48: ldelem.ref
		IL_9a49: ldfld bool ChanceHiddenVarEffect::RandomChance
		IL_9a4e: brtrue IL_9bb7

		IL_9a53: ldarg.0
		IL_9a54: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
		IL_9a59: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
		IL_9a5e: brtrue.s IL_9a99

		// 					<hiddenVarEffects>5__32.Add(new HiddenVarEffect());
		IL_9a60: ldarg.0
		IL_9a61: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
		IL_9a66: newobj instance void HiddenVarEffect::.ctor()
		IL_9a6b: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::Add(!0)
		// 					<hiddenVarEffects>5__32[0].Variable = selectedCard.Model.ChainHiddenVariablesEffects[num51].Variable;
		IL_9a70: ldarg.0
		IL_9a71: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
		IL_9a76: ldc.i4.0
		IL_9a77: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
		IL_9a7c: ldarg.0
		IL_9a7d: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_9a82: ldfld class Card InGameCard::Model
		IL_9a87: ldfld class ChanceHiddenVarEffect[] Card::ChainHiddenVariablesEffects
		IL_9a8c: ldloc.s 114
		IL_9a8e: ldelem.ref
		IL_9a8f: ldfld class GameVar ChanceHiddenVarEffect::Variable
		IL_9a94: stfld class GameVar HiddenVarEffect::Variable

		// 				for (int num52 = 0; num52 < <hiddenVarEffects>5__32.Count; num52++)
		IL_9a99: ldc.i4.0
		IL_9a9a: stloc.s 115
		// 					if (<hiddenVarEffects>5__32[num52].Variable == selectedCard.Model.ChainHiddenVariablesEffects[num51].Variable)
		IL_9a9c: br IL_9ba5
		// loop start (head: IL_9ba5)
			IL_9aa1: ldarg.0
			IL_9aa2: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_9aa7: ldloc.s 115
			IL_9aa9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
			IL_9aae: ldfld class GameVar HiddenVarEffect::Variable
			IL_9ab3: ldarg.0
			IL_9ab4: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_9ab9: ldfld class Card InGameCard::Model
			IL_9abe: ldfld class ChanceHiddenVarEffect[] Card::ChainHiddenVariablesEffects
			IL_9ac3: ldloc.s 114
			IL_9ac5: ldelem.ref
			IL_9ac6: ldfld class GameVar ChanceHiddenVarEffect::Variable
			IL_9acb: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_9ad0: brfalse.s IL_9b08

			// 						<hiddenVarEffects>5__32[num52].Effect += selectedCard.Model.ChainHiddenVariablesEffects[num51].ComputeEffect();
			IL_9ad2: ldarg.0
			IL_9ad3: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_9ad8: ldloc.s 115
			IL_9ada: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
			IL_9adf: dup
			IL_9ae0: ldfld int32 HiddenVarEffect::Effect
			IL_9ae5: ldarg.0
			IL_9ae6: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_9aeb: ldfld class Card InGameCard::Model
			IL_9af0: ldfld class ChanceHiddenVarEffect[] Card::ChainHiddenVariablesEffects
			IL_9af5: ldloc.s 114
			IL_9af7: ldelem.ref
			IL_9af8: callvirt instance int32 ChanceHiddenVarEffect::ComputeEffect()
			IL_9afd: add
			IL_9afe: stfld int32 HiddenVarEffect::Effect
			// 						break;
			IL_9b03: br IL_9bb7

			// 					if (num52 == <hiddenVarEffects>5__32.Count - 1)
			IL_9b08: ldloc.s 115
			IL_9b0a: ldarg.0
			IL_9b0b: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_9b10: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
			IL_9b15: ldc.i4.1
			IL_9b16: sub
			IL_9b17: bne.un IL_9b9f

			// 						<hiddenVarEffects>5__32.Add(new HiddenVarEffect());
			IL_9b1c: ldarg.0
			IL_9b1d: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_9b22: newobj instance void HiddenVarEffect::.ctor()
			IL_9b27: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::Add(!0)
			// 						<hiddenVarEffects>5__32[<hiddenVarEffects>5__32.Count - 1].Variable = selectedCard.Model.ChainHiddenVariablesEffects[num51].Variable;
			IL_9b2c: ldarg.0
			IL_9b2d: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_9b32: ldarg.0
			IL_9b33: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_9b38: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
			IL_9b3d: ldc.i4.1
			IL_9b3e: sub
			IL_9b3f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
			IL_9b44: ldarg.0
			IL_9b45: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_9b4a: ldfld class Card InGameCard::Model
			IL_9b4f: ldfld class ChanceHiddenVarEffect[] Card::ChainHiddenVariablesEffects
			IL_9b54: ldloc.s 114
			IL_9b56: ldelem.ref
			IL_9b57: ldfld class GameVar ChanceHiddenVarEffect::Variable
			IL_9b5c: stfld class GameVar HiddenVarEffect::Variable
			// 						<hiddenVarEffects>5__32[<hiddenVarEffects>5__32.Count - 1].Effect += selectedCard.Model.ChainHiddenVariablesEffects[num51].ComputeEffect();
			IL_9b61: ldarg.0
			IL_9b62: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_9b67: ldarg.0
			IL_9b68: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_9b6d: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
			IL_9b72: ldc.i4.1
			IL_9b73: sub
			IL_9b74: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
			IL_9b79: dup
			IL_9b7a: ldfld int32 HiddenVarEffect::Effect
			IL_9b7f: ldarg.0
			IL_9b80: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
			IL_9b85: ldfld class Card InGameCard::Model
			IL_9b8a: ldfld class ChanceHiddenVarEffect[] Card::ChainHiddenVariablesEffects
			IL_9b8f: ldloc.s 114
			IL_9b91: ldelem.ref
			IL_9b92: callvirt instance int32 ChanceHiddenVarEffect::ComputeEffect()
			IL_9b97: add
			IL_9b98: stfld int32 HiddenVarEffect::Effect
			// 						break;
			IL_9b9d: br.s IL_9bb7

			// 				for (int num52 = 0; num52 < <hiddenVarEffects>5__32.Count; num52++)
			IL_9b9f: ldloc.s 115
			IL_9ba1: ldc.i4.1
			IL_9ba2: add
			IL_9ba3: stloc.s 115

			// 				for (int num52 = 0; num52 < <hiddenVarEffects>5__32.Count; num52++)
			IL_9ba5: ldloc.s 115
			IL_9ba7: ldarg.0
			IL_9ba8: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
			IL_9bad: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
			IL_9bb2: blt IL_9aa1
		// end loop

		// 			for (int num51 = 0; num51 < selectedCard.Model.ChainHiddenVariablesEffects.Length; num51++)
		IL_9bb7: ldloc.s 114
		IL_9bb9: ldc.i4.1
		IL_9bba: add
		IL_9bbb: stloc.s 114

		// 			for (int num51 = 0; num51 < selectedCard.Model.ChainHiddenVariablesEffects.Length; num51++)
		IL_9bbd: ldloc.s 114
		IL_9bbf: ldarg.0
		IL_9bc0: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_9bc5: ldfld class Card InGameCard::Model
		IL_9bca: ldfld class ChanceHiddenVarEffect[] Card::ChainHiddenVariablesEffects
		IL_9bcf: ldlen
		IL_9bd0: conv.i4
		IL_9bd1: blt IL_99b1
	// end loop

	// 		for (int num53 = 0; num53 < <hiddenVarEffects>5__32.Count; num53++)
	IL_9bd6: ldc.i4.0
	IL_9bd7: stloc.s 116
	// 			GameVarManager.ChangeVarValue(<hiddenVarEffects>5__32[num53].Variable.VarID, <hiddenVarEffects>5__32[num53].Effect, updateEffects: true);
	IL_9bd9: br.s IL_9c10
	// loop start (head: IL_9c10)
		IL_9bdb: ldarg.0
		IL_9bdc: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
		IL_9be1: ldloc.s 116
		IL_9be3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
		IL_9be8: ldfld class GameVar HiddenVarEffect::Variable
		IL_9bed: ldfld string GameVar::VarID
		IL_9bf2: ldarg.0
		IL_9bf3: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
		IL_9bf8: ldloc.s 116
		IL_9bfa: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Item(int32)
		IL_9bff: ldfld int32 HiddenVarEffect::Effect
		IL_9c04: ldc.i4.1
		IL_9c05: call void GameVarManager::ChangeVarValue(string, int32, bool)
		// 		for (int num53 = 0; num53 < <hiddenVarEffects>5__32.Count; num53++)
		IL_9c0a: ldloc.s 116
		IL_9c0c: ldc.i4.1
		IL_9c0d: add
		IL_9c0e: stloc.s 116

		// 		for (int num53 = 0; num53 < <hiddenVarEffects>5__32.Count; num53++)
		IL_9c10: ldloc.s 116
		IL_9c12: ldarg.0
		IL_9c13: ldfld class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect> GamePlayer/'<PlayCard>d__194'::'<hiddenVarEffects>5__32'
		IL_9c18: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class HiddenVarEffect>::get_Count()
		IL_9c1d: blt.s IL_9bdb
	// end loop

	// 		if (selectedCard.Model.SummonedEnemies != null && selectedCard.Model.SummonedEnemies.Length != 0)
	IL_9c1f: ldarg.0
	IL_9c20: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_9c25: ldfld class Card InGameCard::Model
	IL_9c2a: ldfld class Enemy[] Card::SummonedEnemies
	IL_9c2f: brfalse IL_a407

	IL_9c34: ldarg.0
	IL_9c35: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_9c3a: ldfld class Card InGameCard::Model
	IL_9c3f: ldfld class Enemy[] Card::SummonedEnemies
	IL_9c44: ldlen
	IL_9c45: brfalse IL_a407

	// 			<extraStun>5__41 = gamePlayer.CurrentRoom.CurrentEnemies.Count / 2;
	IL_9c4a: ldarg.0
	IL_9c4b: ldloc.1
	IL_9c4c: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_9c51: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_9c56: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_9c5b: ldc.i4.2
	IL_9c5c: div
	IL_9c5d: stfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	// 			if (selectedCard.Model.SummonRandomOrder)
	IL_9c62: ldarg.0
	IL_9c63: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_9c68: ldfld class Card InGameCard::Model
	IL_9c6d: ldfld bool Card::SummonRandomOrder
	IL_9c72: brfalse IL_9f3f

	// 				List<Enemy> list4 = new List<Enemy>();
	IL_9c77: newobj instance void class [netstandard]System.Collections.Generic.List`1<class Enemy>::.ctor()
	IL_9c7c: stloc.s 117
	// 				list4.AddRange(selectedCard.Model.SummonedEnemies);
	IL_9c7e: ldloc.s 117
	IL_9c80: ldarg.0
	IL_9c81: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_9c86: ldfld class Card InGameCard::Model
	IL_9c8b: ldfld class Enemy[] Card::SummonedEnemies
	IL_9c90: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class Enemy>::AddRange(class [netstandard]System.Collections.Generic.IEnumerable`1<!0>)
	// 				<randomizedList>5__50 = new List<Enemy>();
	IL_9c95: ldarg.0
	IL_9c96: newobj instance void class [netstandard]System.Collections.Generic.List`1<class Enemy>::.ctor()
	IL_9c9b: stfld class [netstandard]System.Collections.Generic.List`1<class Enemy> GamePlayer/'<PlayCard>d__194'::'<randomizedList>5__50'
	// 				int index2 = Random.Range(0, list4.Count);
	IL_9ca0: ldc.i4.0
	IL_9ca1: ldloc.s 117
	IL_9ca3: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class Enemy>::get_Count()
	IL_9ca8: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
	IL_9cad: stloc.s 118
	// 				for (int num54 = 0; num54 < selectedCard.Model.SummonedEnemies.Length; num54++)
	IL_9caf: ldc.i4.0
	IL_9cb0: stloc.s 119
	// 					<randomizedList>5__50.Add(list4[index2]);
	IL_9cb2: br.s IL_9ce6
	// loop start (head: IL_9ce6)
		IL_9cb4: ldarg.0
		IL_9cb5: ldfld class [netstandard]System.Collections.Generic.List`1<class Enemy> GamePlayer/'<PlayCard>d__194'::'<randomizedList>5__50'
		IL_9cba: ldloc.s 117
		IL_9cbc: ldloc.s 118
		IL_9cbe: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class Enemy>::get_Item(int32)
		IL_9cc3: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class Enemy>::Add(!0)
		// 					list4.RemoveAt(index2);
		IL_9cc8: ldloc.s 117
		IL_9cca: ldloc.s 118
		IL_9ccc: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class Enemy>::RemoveAt(int32)
		// 					index2 = Random.Range(0, list4.Count);
		IL_9cd1: ldc.i4.0
		IL_9cd2: ldloc.s 117
		IL_9cd4: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class Enemy>::get_Count()
		IL_9cd9: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
		IL_9cde: stloc.s 118
		// 				for (int num54 = 0; num54 < selectedCard.Model.SummonedEnemies.Length; num54++)
		IL_9ce0: ldloc.s 119
		IL_9ce2: ldc.i4.1
		IL_9ce3: add
		IL_9ce4: stloc.s 119

		// 				for (int num54 = 0; num54 < selectedCard.Model.SummonedEnemies.Length; num54++)
		IL_9ce6: ldloc.s 119
		IL_9ce8: ldarg.0
		IL_9ce9: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_9cee: ldfld class Card InGameCard::Model
		IL_9cf3: ldfld class Enemy[] Card::SummonedEnemies
		IL_9cf8: ldlen
		IL_9cf9: conv.i4
		IL_9cfa: blt.s IL_9cb4
	// end loop

	// 				<sensitivityDamage>5__43 = 0;
	IL_9cfc: ldarg.0
	IL_9cfd: ldc.i4.0
	IL_9cfe: stfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	// 				goto IL_9f1d;
	IL_9d03: br IL_9f1d

	// 		if (<sensitivityDamage>5__43 < <randomizedList>5__50.Count && gamePlayer.CanSummon(selfDestruct: false, priority: false, 0))
	IL_9d08: ldloc.1
	IL_9d09: ldc.i4.0
	IL_9d0a: ldc.i4.0
	IL_9d0b: ldc.i4.0
	IL_9d0c: call instance bool GamePlayer::CanSummon(bool, bool, int32)
	IL_9d11: brfalse IL_9f33

	// 			if ((bool)<randomizedList>5__50[<sensitivityDamage>5__43])
	IL_9d16: ldarg.0
	IL_9d17: ldfld class [netstandard]System.Collections.Generic.List`1<class Enemy> GamePlayer/'<PlayCard>d__194'::'<randomizedList>5__50'
	IL_9d1c: ldarg.0
	IL_9d1d: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_9d22: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class Enemy>::get_Item(int32)
	IL_9d27: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_9d2c: brfalse IL_9f0b

	// 				gamePlayer.CurrentRoom.CurrentEnemies.Insert(<extraStun>5__41, <randomizedList>5__50[<sensitivityDamage>5__43].Spawn());
	IL_9d31: ldloc.1
	IL_9d32: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_9d37: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_9d3c: ldarg.0
	IL_9d3d: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_9d42: ldarg.0
	IL_9d43: ldfld class [netstandard]System.Collections.Generic.List`1<class Enemy> GamePlayer/'<PlayCard>d__194'::'<randomizedList>5__50'
	IL_9d48: ldarg.0
	IL_9d49: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_9d4e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class Enemy>::get_Item(int32)
	IL_9d53: callvirt instance class InGameEnemy Enemy::Spawn()
	IL_9d58: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Insert(int32, !0)
	// 				gamePlayer.CurrentRoom.CurrentEnemies[<extraStun>5__41].transform.position = gamePlayer.EnemiesPos.position;
	IL_9d5d: ldloc.1
	IL_9d5e: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_9d63: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_9d68: ldarg.0
	IL_9d69: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_9d6e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_9d73: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_9d78: ldloc.1
	IL_9d79: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::EnemiesPos
	IL_9d7e: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_9d83: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 				gamePlayer.CurrentRoom.CurrentEnemies[<extraStun>5__41].RangeStunned += gamePlayer.CurrentRoom.CurrentEnemies[<extraStun>5__41].Model.StartsDistant;
	IL_9d88: ldloc.1
	IL_9d89: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_9d8e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_9d93: ldarg.0
	IL_9d94: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_9d99: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_9d9e: dup
	IL_9d9f: ldfld int32 InGameEnemy::RangeStunned
	IL_9da4: ldloc.1
	IL_9da5: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_9daa: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_9daf: ldarg.0
	IL_9db0: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_9db5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_9dba: ldfld class Enemy InGameEnemy::Model
	IL_9dbf: ldfld int32 Enemy::StartsDistant
	IL_9dc4: add
	IL_9dc5: stfld int32 InGameEnemy::RangeStunned
	// 				if (gamePlayer.CurrentRoom.CurrentEnemies[<extraStun>5__41].RangeStunned < 0)
	IL_9dca: ldloc.1
	IL_9dcb: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_9dd0: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_9dd5: ldarg.0
	IL_9dd6: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_9ddb: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_9de0: ldfld int32 InGameEnemy::RangeStunned
	IL_9de5: ldc.i4.0
	IL_9de6: bge.s IL_9e04

	// 					gamePlayer.CurrentRoom.CurrentEnemies[<extraStun>5__41].RangeStunned = 0;
	IL_9de8: ldloc.1
	IL_9de9: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_9dee: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_9df3: ldarg.0
	IL_9df4: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_9df9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_9dfe: ldc.i4.0
	IL_9dff: stfld int32 InGameEnemy::RangeStunned

	// 				<healthBeforeAttack>5__44 = 0;
	IL_9e04: ldarg.0
	IL_9e05: ldc.i4.0
	IL_9e06: stfld int32 GamePlayer/'<PlayCard>d__194'::'<healthBeforeAttack>5__44'
	// 				goto IL_9ede;
	IL_9e0b: br IL_9ede

	// 			if (<healthBeforeAttack>5__44 == gamePlayer.CurrentRoom.CurrentEnemies.Count - 1)
	IL_9e10: ldarg.0
	IL_9e11: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<healthBeforeAttack>5__44'
	IL_9e16: ldloc.1
	IL_9e17: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_9e1c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_9e21: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_9e26: ldc.i4.1
	IL_9e27: sub
	IL_9e28: bne.un.s IL_9e93

	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].gameObject, gamePlayer.CalculateEnemyPos(gamePlayer.CurrentRoom.CurrentEnemies.Count - 1), gamePlayer.CardTravellingTime));
	IL_9e2a: ldarg.0
	IL_9e2b: ldloc.1
	IL_9e2c: ldloc.1
	IL_9e2d: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_9e32: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_9e37: ldloc.1
	IL_9e38: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_9e3d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_9e42: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_9e47: ldc.i4.1
	IL_9e48: sub
	IL_9e49: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_9e4e: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_9e53: ldloc.1
	IL_9e54: ldloc.1
	IL_9e55: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_9e5a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_9e5f: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_9e64: ldc.i4.1
	IL_9e65: sub
	IL_9e66: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_9e6b: ldloc.1
	IL_9e6c: ldfld float32 GamePlayer::CardTravellingTime
	IL_9e71: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_9e76: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_9e7b: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 				<>1__state = 48;
	IL_9e80: ldarg.0
	IL_9e81: ldc.i4.s 48
	IL_9e83: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 				return true;
	IL_9e88: ldc.i4.1
	IL_9e89: ret

	// 		<>1__state = -1;
	IL_9e8a: ldarg.0
	IL_9e8b: ldc.i4.m1
	IL_9e8c: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		goto IL_9ecc;
	IL_9e91: br.s IL_9ecc

	// 			gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.CurrentRoom.CurrentEnemies[<healthBeforeAttack>5__44].gameObject, gamePlayer.CalculateEnemyPos(<healthBeforeAttack>5__44), gamePlayer.CardTravellingTime));
	IL_9e93: ldloc.1
	IL_9e94: ldloc.1
	IL_9e95: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_9e9a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_9e9f: ldarg.0
	IL_9ea0: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<healthBeforeAttack>5__44'
	IL_9ea5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_9eaa: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_9eaf: ldloc.1
	IL_9eb0: ldarg.0
	IL_9eb1: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<healthBeforeAttack>5__44'
	IL_9eb6: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_9ebb: ldloc.1
	IL_9ebc: ldfld float32 GamePlayer::CardTravellingTime
	IL_9ec1: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_9ec6: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_9ecb: pop

	// 		<healthBeforeAttack>5__44++;
	IL_9ecc: ldarg.0
	IL_9ecd: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<healthBeforeAttack>5__44'
	IL_9ed2: stloc.s 35
	// 		if (<healthBeforeAttack>5__44 < gamePlayer.CurrentRoom.CurrentEnemies.Count)
	IL_9ed4: ldarg.0
	IL_9ed5: ldloc.s 35
	IL_9ed7: ldc.i4.1
	IL_9ed8: add
	IL_9ed9: stfld int32 GamePlayer/'<PlayCard>d__194'::'<healthBeforeAttack>5__44'

	IL_9ede: ldarg.0
	IL_9edf: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<healthBeforeAttack>5__44'
	IL_9ee4: ldloc.1
	IL_9ee5: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_9eea: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_9eef: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_9ef4: blt IL_9e10

	// 		<extraStun>5__41++;
	IL_9ef9: ldarg.0
	IL_9efa: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_9eff: stloc.s 35
	// 		<sensitivityDamage>5__43++;
	IL_9f01: ldarg.0
	IL_9f02: ldloc.s 35
	IL_9f04: ldc.i4.1
	IL_9f05: add
	IL_9f06: stfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'

	IL_9f0b: ldarg.0
	IL_9f0c: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_9f11: stloc.s 35
	// (no C# code)
	IL_9f13: ldarg.0
	IL_9f14: ldloc.s 35
	IL_9f16: ldc.i4.1
	IL_9f17: add
	IL_9f18: stfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'

	// 		<randomizedList>5__50 = null;
	IL_9f1d: ldarg.0
	IL_9f1e: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_9f23: ldarg.0
	IL_9f24: ldfld class [netstandard]System.Collections.Generic.List`1<class Enemy> GamePlayer/'<PlayCard>d__194'::'<randomizedList>5__50'
	IL_9f29: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class Enemy>::get_Count()
	IL_9f2e: blt IL_9d08

	IL_9f33: ldarg.0
	IL_9f34: ldnull
	IL_9f35: stfld class [netstandard]System.Collections.Generic.List`1<class Enemy> GamePlayer/'<PlayCard>d__194'::'<randomizedList>5__50'
	// 		goto IL_a401;
	IL_9f3a: br IL_a401

	// 			if (selectedCard.Model.RandomizedSummon <= 0)
	IL_9f3f: ldarg.0
	IL_9f40: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_9f45: ldfld class Card InGameCard::Model
	IL_9f4a: ldfld int32 Card::RandomizedSummon
	IL_9f4f: ldc.i4.0
	IL_9f50: bgt IL_a1a4

	// 				<sensitivityDamage>5__43 = 0;
	IL_9f55: ldarg.0
	IL_9f56: ldc.i4.0
	IL_9f57: stfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	// 				goto IL_a182;
	IL_9f5c: br IL_a182

	// 		if (<sensitivityDamage>5__43 < selectedCard.Model.SummonedEnemies.Length && gamePlayer.CanSummon(selfDestruct: false, priority: false, 0))
	IL_9f61: ldloc.1
	IL_9f62: ldc.i4.0
	IL_9f63: ldc.i4.0
	IL_9f64: ldc.i4.0
	IL_9f65: call instance bool GamePlayer::CanSummon(bool, bool, int32)
	IL_9f6a: brfalse IL_a401

	// 			if ((bool)selectedCard.Model.SummonedEnemies[<sensitivityDamage>5__43])
	IL_9f6f: ldarg.0
	IL_9f70: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_9f75: ldfld class Card InGameCard::Model
	IL_9f7a: ldfld class Enemy[] Card::SummonedEnemies
	IL_9f7f: ldarg.0
	IL_9f80: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_9f85: ldelem.ref
	IL_9f86: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_9f8b: brfalse IL_a170

	// 				gamePlayer.CurrentRoom.CurrentEnemies.Insert(<extraStun>5__41, selectedCard.Model.SummonedEnemies[<sensitivityDamage>5__43].Spawn());
	IL_9f90: ldloc.1
	IL_9f91: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_9f96: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_9f9b: ldarg.0
	IL_9f9c: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_9fa1: ldarg.0
	IL_9fa2: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_9fa7: ldfld class Card InGameCard::Model
	IL_9fac: ldfld class Enemy[] Card::SummonedEnemies
	IL_9fb1: ldarg.0
	IL_9fb2: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_9fb7: ldelem.ref
	IL_9fb8: callvirt instance class InGameEnemy Enemy::Spawn()
	IL_9fbd: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Insert(int32, !0)
	// 				gamePlayer.CurrentRoom.CurrentEnemies[<extraStun>5__41].transform.position = gamePlayer.EnemiesPos.position;
	IL_9fc2: ldloc.1
	IL_9fc3: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_9fc8: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_9fcd: ldarg.0
	IL_9fce: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_9fd3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_9fd8: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_9fdd: ldloc.1
	IL_9fde: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::EnemiesPos
	IL_9fe3: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_9fe8: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 				gamePlayer.CurrentRoom.CurrentEnemies[<extraStun>5__41].RangeStunned += gamePlayer.CurrentRoom.CurrentEnemies[<extraStun>5__41].Model.StartsDistant;
	IL_9fed: ldloc.1
	IL_9fee: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_9ff3: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_9ff8: ldarg.0
	IL_9ff9: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_9ffe: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_a003: dup
	IL_a004: ldfld int32 InGameEnemy::RangeStunned
	IL_a009: ldloc.1
	IL_a00a: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_a00f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_a014: ldarg.0
	IL_a015: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_a01a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_a01f: ldfld class Enemy InGameEnemy::Model
	IL_a024: ldfld int32 Enemy::StartsDistant
	IL_a029: add
	IL_a02a: stfld int32 InGameEnemy::RangeStunned
	// 				if (gamePlayer.CurrentRoom.CurrentEnemies[<extraStun>5__41].RangeStunned < 0)
	IL_a02f: ldloc.1
	IL_a030: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_a035: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_a03a: ldarg.0
	IL_a03b: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_a040: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_a045: ldfld int32 InGameEnemy::RangeStunned
	IL_a04a: ldc.i4.0
	IL_a04b: bge.s IL_a069

	// 					gamePlayer.CurrentRoom.CurrentEnemies[<extraStun>5__41].RangeStunned = 0;
	IL_a04d: ldloc.1
	IL_a04e: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_a053: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_a058: ldarg.0
	IL_a059: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_a05e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_a063: ldc.i4.0
	IL_a064: stfld int32 InGameEnemy::RangeStunned

	// 				<healthBeforeAttack>5__44 = 0;
	IL_a069: ldarg.0
	IL_a06a: ldc.i4.0
	IL_a06b: stfld int32 GamePlayer/'<PlayCard>d__194'::'<healthBeforeAttack>5__44'
	// 				goto IL_a143;
	IL_a070: br IL_a143

	// 			if (<healthBeforeAttack>5__44 == gamePlayer.CurrentRoom.CurrentEnemies.Count - 1)
	IL_a075: ldarg.0
	IL_a076: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<healthBeforeAttack>5__44'
	IL_a07b: ldloc.1
	IL_a07c: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_a081: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_a086: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_a08b: ldc.i4.1
	IL_a08c: sub
	IL_a08d: bne.un.s IL_a0f8

	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].gameObject, gamePlayer.CalculateEnemyPos(gamePlayer.CurrentRoom.CurrentEnemies.Count - 1), gamePlayer.CardTravellingTime));
	IL_a08f: ldarg.0
	IL_a090: ldloc.1
	IL_a091: ldloc.1
	IL_a092: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_a097: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_a09c: ldloc.1
	IL_a09d: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_a0a2: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_a0a7: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_a0ac: ldc.i4.1
	IL_a0ad: sub
	IL_a0ae: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_a0b3: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_a0b8: ldloc.1
	IL_a0b9: ldloc.1
	IL_a0ba: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_a0bf: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_a0c4: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_a0c9: ldc.i4.1
	IL_a0ca: sub
	IL_a0cb: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_a0d0: ldloc.1
	IL_a0d1: ldfld float32 GamePlayer::CardTravellingTime
	IL_a0d6: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_a0db: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_a0e0: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 				<>1__state = 49;
	IL_a0e5: ldarg.0
	IL_a0e6: ldc.i4.s 49
	IL_a0e8: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 				return true;
	IL_a0ed: ldc.i4.1
	IL_a0ee: ret

	// 		<>1__state = -1;
	IL_a0ef: ldarg.0
	IL_a0f0: ldc.i4.m1
	IL_a0f1: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		goto IL_a131;
	IL_a0f6: br.s IL_a131

	// 			gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.CurrentRoom.CurrentEnemies[<healthBeforeAttack>5__44].gameObject, gamePlayer.CalculateEnemyPos(<healthBeforeAttack>5__44), gamePlayer.CardTravellingTime));
	IL_a0f8: ldloc.1
	IL_a0f9: ldloc.1
	IL_a0fa: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_a0ff: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_a104: ldarg.0
	IL_a105: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<healthBeforeAttack>5__44'
	IL_a10a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_a10f: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_a114: ldloc.1
	IL_a115: ldarg.0
	IL_a116: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<healthBeforeAttack>5__44'
	IL_a11b: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_a120: ldloc.1
	IL_a121: ldfld float32 GamePlayer::CardTravellingTime
	IL_a126: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_a12b: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_a130: pop

	// 		<healthBeforeAttack>5__44++;
	IL_a131: ldarg.0
	IL_a132: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<healthBeforeAttack>5__44'
	IL_a137: stloc.s 35
	// 		if (<healthBeforeAttack>5__44 < gamePlayer.CurrentRoom.CurrentEnemies.Count)
	IL_a139: ldarg.0
	IL_a13a: ldloc.s 35
	IL_a13c: ldc.i4.1
	IL_a13d: add
	IL_a13e: stfld int32 GamePlayer/'<PlayCard>d__194'::'<healthBeforeAttack>5__44'

	IL_a143: ldarg.0
	IL_a144: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<healthBeforeAttack>5__44'
	IL_a149: ldloc.1
	IL_a14a: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_a14f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_a154: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_a159: blt IL_a075

	// 		<extraStun>5__41++;
	IL_a15e: ldarg.0
	IL_a15f: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_a164: stloc.s 35
	// 		<sensitivityDamage>5__43++;
	IL_a166: ldarg.0
	IL_a167: ldloc.s 35
	IL_a169: ldc.i4.1
	IL_a16a: add
	IL_a16b: stfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'

	IL_a170: ldarg.0
	IL_a171: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_a176: stloc.s 35
	// (no C# code)
	IL_a178: ldarg.0
	IL_a179: ldloc.s 35
	IL_a17b: ldc.i4.1
	IL_a17c: add
	IL_a17d: stfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'

	// 		goto IL_a401;
	IL_a182: ldarg.0
	IL_a183: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_a188: ldarg.0
	IL_a189: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_a18e: ldfld class Card InGameCard::Model
	IL_a193: ldfld class Enemy[] Card::SummonedEnemies
	IL_a198: ldlen
	IL_a199: conv.i4
	IL_a19a: blt IL_9f61

	IL_a19f: br IL_a401

	// 			int num55 = -1;
	IL_a1a4: ldc.i4.m1
	IL_a1a5: stloc.s 120
	// 			<sensitivityDamage>5__43 = 0;
	IL_a1a7: ldarg.0
	IL_a1a8: ldc.i4.0
	IL_a1a9: stfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	// 			goto IL_a3e6;
	IL_a1ae: br IL_a3e6

	// 		if (<sensitivityDamage>5__43 < selectedCard.Model.RandomizedSummon && gamePlayer.CanSummon(selfDestruct: false, priority: false, 0))
	IL_a1b3: ldloc.1
	IL_a1b4: ldc.i4.0
	IL_a1b5: ldc.i4.0
	IL_a1b6: ldc.i4.0
	IL_a1b7: call instance bool GamePlayer::CanSummon(bool, bool, int32)
	IL_a1bc: brfalse IL_a401

	// 			int num55 = Random.Range(0, selectedCard.Model.SummonedEnemies.Length);
	IL_a1c1: ldc.i4.0
	IL_a1c2: ldarg.0
	IL_a1c3: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_a1c8: ldfld class Card InGameCard::Model
	IL_a1cd: ldfld class Enemy[] Card::SummonedEnemies
	IL_a1d2: ldlen
	IL_a1d3: conv.i4
	IL_a1d4: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
	IL_a1d9: stloc.s 120
	// 			if ((bool)selectedCard.Model.SummonedEnemies[num55])
	IL_a1db: ldarg.0
	IL_a1dc: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_a1e1: ldfld class Card InGameCard::Model
	IL_a1e6: ldfld class Enemy[] Card::SummonedEnemies
	IL_a1eb: ldloc.s 120
	IL_a1ed: ldelem.ref
	IL_a1ee: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_a1f3: brfalse IL_a3d4

	// 				gamePlayer.CurrentRoom.CurrentEnemies.Insert(<extraStun>5__41, selectedCard.Model.SummonedEnemies[num55].Spawn());
	IL_a1f8: ldloc.1
	IL_a1f9: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_a1fe: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_a203: ldarg.0
	IL_a204: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_a209: ldarg.0
	IL_a20a: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_a20f: ldfld class Card InGameCard::Model
	IL_a214: ldfld class Enemy[] Card::SummonedEnemies
	IL_a219: ldloc.s 120
	IL_a21b: ldelem.ref
	IL_a21c: callvirt instance class InGameEnemy Enemy::Spawn()
	IL_a221: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Insert(int32, !0)
	// 				gamePlayer.CurrentRoom.CurrentEnemies[<extraStun>5__41].transform.position = gamePlayer.EnemiesPos.position;
	IL_a226: ldloc.1
	IL_a227: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_a22c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_a231: ldarg.0
	IL_a232: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_a237: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_a23c: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_a241: ldloc.1
	IL_a242: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::EnemiesPos
	IL_a247: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_a24c: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 				gamePlayer.CurrentRoom.CurrentEnemies[<extraStun>5__41].RangeStunned += gamePlayer.CurrentRoom.CurrentEnemies[<extraStun>5__41].Model.StartsDistant;
	IL_a251: ldloc.1
	IL_a252: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_a257: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_a25c: ldarg.0
	IL_a25d: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_a262: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_a267: dup
	IL_a268: ldfld int32 InGameEnemy::RangeStunned
	IL_a26d: ldloc.1
	IL_a26e: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_a273: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_a278: ldarg.0
	IL_a279: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_a27e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_a283: ldfld class Enemy InGameEnemy::Model
	IL_a288: ldfld int32 Enemy::StartsDistant
	IL_a28d: add
	IL_a28e: stfld int32 InGameEnemy::RangeStunned
	// 				if (gamePlayer.CurrentRoom.CurrentEnemies[<extraStun>5__41].RangeStunned < 0)
	IL_a293: ldloc.1
	IL_a294: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_a299: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_a29e: ldarg.0
	IL_a29f: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_a2a4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_a2a9: ldfld int32 InGameEnemy::RangeStunned
	IL_a2ae: ldc.i4.0
	IL_a2af: bge.s IL_a2cd

	// 					gamePlayer.CurrentRoom.CurrentEnemies[<extraStun>5__41].RangeStunned = 0;
	IL_a2b1: ldloc.1
	IL_a2b2: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_a2b7: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_a2bc: ldarg.0
	IL_a2bd: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_a2c2: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_a2c7: ldc.i4.0
	IL_a2c8: stfld int32 InGameEnemy::RangeStunned

	// 				<healthBeforeAttack>5__44 = 0;
	IL_a2cd: ldarg.0
	IL_a2ce: ldc.i4.0
	IL_a2cf: stfld int32 GamePlayer/'<PlayCard>d__194'::'<healthBeforeAttack>5__44'
	// 				goto IL_a3a7;
	IL_a2d4: br IL_a3a7

	// 			if (<healthBeforeAttack>5__44 == gamePlayer.CurrentRoom.CurrentEnemies.Count - 1)
	IL_a2d9: ldarg.0
	IL_a2da: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<healthBeforeAttack>5__44'
	IL_a2df: ldloc.1
	IL_a2e0: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_a2e5: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_a2ea: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_a2ef: ldc.i4.1
	IL_a2f0: sub
	IL_a2f1: bne.un.s IL_a35c

	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].gameObject, gamePlayer.CalculateEnemyPos(gamePlayer.CurrentRoom.CurrentEnemies.Count - 1), gamePlayer.CardTravellingTime));
	IL_a2f3: ldarg.0
	IL_a2f4: ldloc.1
	IL_a2f5: ldloc.1
	IL_a2f6: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_a2fb: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_a300: ldloc.1
	IL_a301: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_a306: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_a30b: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_a310: ldc.i4.1
	IL_a311: sub
	IL_a312: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_a317: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_a31c: ldloc.1
	IL_a31d: ldloc.1
	IL_a31e: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_a323: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_a328: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_a32d: ldc.i4.1
	IL_a32e: sub
	IL_a32f: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_a334: ldloc.1
	IL_a335: ldfld float32 GamePlayer::CardTravellingTime
	IL_a33a: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_a33f: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_a344: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 				<>1__state = 50;
	IL_a349: ldarg.0
	IL_a34a: ldc.i4.s 50
	IL_a34c: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 				return true;
	IL_a351: ldc.i4.1
	IL_a352: ret

	// 		<>1__state = -1;
	IL_a353: ldarg.0
	IL_a354: ldc.i4.m1
	IL_a355: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		goto IL_a395;
	IL_a35a: br.s IL_a395

	// 			gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.CurrentRoom.CurrentEnemies[<healthBeforeAttack>5__44].gameObject, gamePlayer.CalculateEnemyPos(<healthBeforeAttack>5__44), gamePlayer.CardTravellingTime));
	IL_a35c: ldloc.1
	IL_a35d: ldloc.1
	IL_a35e: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_a363: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_a368: ldarg.0
	IL_a369: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<healthBeforeAttack>5__44'
	IL_a36e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_a373: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_a378: ldloc.1
	IL_a379: ldarg.0
	IL_a37a: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<healthBeforeAttack>5__44'
	IL_a37f: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_a384: ldloc.1
	IL_a385: ldfld float32 GamePlayer::CardTravellingTime
	IL_a38a: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_a38f: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_a394: pop

	// 		<healthBeforeAttack>5__44++;
	IL_a395: ldarg.0
	IL_a396: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<healthBeforeAttack>5__44'
	IL_a39b: stloc.s 35
	// 		if (<healthBeforeAttack>5__44 < gamePlayer.CurrentRoom.CurrentEnemies.Count)
	IL_a39d: ldarg.0
	IL_a39e: ldloc.s 35
	IL_a3a0: ldc.i4.1
	IL_a3a1: add
	IL_a3a2: stfld int32 GamePlayer/'<PlayCard>d__194'::'<healthBeforeAttack>5__44'

	IL_a3a7: ldarg.0
	IL_a3a8: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<healthBeforeAttack>5__44'
	IL_a3ad: ldloc.1
	IL_a3ae: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_a3b3: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_a3b8: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_a3bd: blt IL_a2d9

	// 		<extraStun>5__41++;
	IL_a3c2: ldarg.0
	IL_a3c3: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_a3c8: stloc.s 35
	// 		<sensitivityDamage>5__43++;
	IL_a3ca: ldarg.0
	IL_a3cb: ldloc.s 35
	IL_a3cd: ldc.i4.1
	IL_a3ce: add
	IL_a3cf: stfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'

	IL_a3d4: ldarg.0
	IL_a3d5: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_a3da: stloc.s 35
	// (no C# code)
	IL_a3dc: ldarg.0
	IL_a3dd: ldloc.s 35
	IL_a3df: ldc.i4.1
	IL_a3e0: add
	IL_a3e1: stfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'

	// 		gamePlayer.UpdateEnemySupports();
	IL_a3e6: ldarg.0
	IL_a3e7: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_a3ec: ldarg.0
	IL_a3ed: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_a3f2: ldfld class Card InGameCard::Model
	IL_a3f7: ldfld int32 Card::RandomizedSummon
	IL_a3fc: blt IL_a1b3

	IL_a401: ldloc.1
	IL_a402: call instance void GamePlayer::UpdateEnemySupports()

	// 		if (selectedCard.Model.ShopOpening != null && selectedCard.Model.ShopOpening.Length != 0)
	IL_a407: ldarg.0
	IL_a408: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_a40d: ldfld class Card InGameCard::Model
	IL_a412: ldfld class Room[] Card::ShopOpening
	IL_a417: brfalse.s IL_a460

	IL_a419: ldarg.0
	IL_a41a: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_a41f: ldfld class Card InGameCard::Model
	IL_a424: ldfld class Room[] Card::ShopOpening
	IL_a429: ldlen
	IL_a42a: brfalse.s IL_a460

	// 			gamePlayer.CurrentRoom.EndRoomShop = selectedCard.Model.ShopOpening[Random.Range(0, selectedCard.Model.ShopOpening.Length)];
	IL_a42c: ldloc.1
	IL_a42d: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_a432: ldarg.0
	IL_a433: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_a438: ldfld class Card InGameCard::Model
	IL_a43d: ldfld class Room[] Card::ShopOpening
	IL_a442: ldc.i4.0
	IL_a443: ldarg.0
	IL_a444: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_a449: ldfld class Card InGameCard::Model
	IL_a44e: ldfld class Room[] Card::ShopOpening
	IL_a453: ldlen
	IL_a454: conv.i4
	IL_a455: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
	IL_a45a: ldelem.ref
	IL_a45b: stfld class Room InGameRoom::EndRoomShop

	// 		if ((bool)selectedCard.Model.ChangeMusic)
	IL_a460: ldarg.0
	IL_a461: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_a466: ldfld class Card InGameCard::Model
	IL_a46b: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioClip Card::ChangeMusic
	IL_a470: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_a475: brfalse IL_a545

	// 			if (gamePlayer.musicCrossfadeDummy.isPlaying)
	IL_a47a: ldloc.1
	IL_a47b: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioSource GamePlayer::musicCrossfadeDummy
	IL_a480: callvirt instance bool [UnityEngine.AudioModule]UnityEngine.AudioSource::get_isPlaying()
	IL_a485: brfalse.s IL_a4e2

	// 				if (gamePlayer.musicCrossfadeDummy.clip != selectedCard.Model.ChangeMusic)
	IL_a487: ldloc.1
	IL_a488: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioSource GamePlayer::musicCrossfadeDummy
	IL_a48d: callvirt instance class [UnityEngine.AudioModule]UnityEngine.AudioClip [UnityEngine.AudioModule]UnityEngine.AudioSource::get_clip()
	IL_a492: ldarg.0
	IL_a493: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_a498: ldfld class Card InGameCard::Model
	IL_a49d: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioClip Card::ChangeMusic
	IL_a4a2: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_a4a7: brfalse.s IL_a4c8

	// 					gamePlayer.StartCoroutine(gamePlayer.CrossfadeMusic(selectedCard.Model.ChangeMusic));
	IL_a4a9: ldloc.1
	IL_a4aa: ldloc.1
	IL_a4ab: ldarg.0
	IL_a4ac: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_a4b1: ldfld class Card InGameCard::Model
	IL_a4b6: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioClip Card::ChangeMusic
	IL_a4bb: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::CrossfadeMusic(class [UnityEngine.AudioModule]UnityEngine.AudioClip)
	IL_a4c0: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_a4c5: pop
	// 					gamePlayer.StartCoroutine(gamePlayer.MusicFadeIn(gamePlayer.musicCrossfadeDummy, 1f));
	IL_a4c6: br.s IL_a545

	IL_a4c8: ldloc.1
	IL_a4c9: ldloc.1
	IL_a4ca: ldloc.1
	IL_a4cb: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioSource GamePlayer::musicCrossfadeDummy
	IL_a4d0: ldc.r4 1
	IL_a4d5: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::MusicFadeIn(class [UnityEngine.AudioModule]UnityEngine.AudioSource, float32)
	IL_a4da: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_a4df: pop
	// 			else if (gamePlayer.SoundObjects.Music.clip != selectedCard.Model.ChangeMusic)
	IL_a4e0: br.s IL_a545

	IL_a4e2: ldloc.1
	IL_a4e3: ldfld class GameSounds GamePlayer::SoundObjects
	IL_a4e8: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioSource GameSounds::Music
	IL_a4ed: callvirt instance class [UnityEngine.AudioModule]UnityEngine.AudioClip [UnityEngine.AudioModule]UnityEngine.AudioSource::get_clip()
	IL_a4f2: ldarg.0
	IL_a4f3: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_a4f8: ldfld class Card InGameCard::Model
	IL_a4fd: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioClip Card::ChangeMusic
	IL_a502: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_a507: brfalse.s IL_a528

	// 				gamePlayer.StartCoroutine(gamePlayer.CrossfadeMusic(selectedCard.Model.ChangeMusic));
	IL_a509: ldloc.1
	IL_a50a: ldloc.1
	IL_a50b: ldarg.0
	IL_a50c: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_a511: ldfld class Card InGameCard::Model
	IL_a516: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioClip Card::ChangeMusic
	IL_a51b: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::CrossfadeMusic(class [UnityEngine.AudioModule]UnityEngine.AudioClip)
	IL_a520: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_a525: pop
	// 				gamePlayer.StartCoroutine(gamePlayer.MusicFadeIn(gamePlayer.SoundObjects.Music, 1f));
	IL_a526: br.s IL_a545

	IL_a528: ldloc.1
	IL_a529: ldloc.1
	IL_a52a: ldloc.1
	IL_a52b: ldfld class GameSounds GamePlayer::SoundObjects
	IL_a530: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioSource GameSounds::Music
	IL_a535: ldc.r4 1
	IL_a53a: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::MusicFadeIn(class [UnityEngine.AudioModule]UnityEngine.AudioSource, float32)
	IL_a53f: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_a544: pop

	// 		if (!specialUse)
	IL_a545: ldarg.0
	IL_a546: ldfld bool GamePlayer/'<PlayCard>d__194'::specialUse
	IL_a54b: brtrue IL_a747

	// 			gamePlayer.PlayerHand.Remove(selectedCard);
	IL_a550: ldloc.1
	IL_a551: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_a556: ldarg.0
	IL_a557: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_a55c: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameCard>::Remove(!0)
	IL_a561: pop
	// 			selectedCard.transform.position = gamePlayer.DeckPos.position;
	IL_a562: ldarg.0
	IL_a563: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_a568: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_a56d: ldloc.1
	IL_a56e: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::DeckPos
	IL_a573: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_a578: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 			selectedCard.Graphics.gameObject.SetActive(value: false);
	IL_a57d: ldarg.0
	IL_a57e: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_a583: ldfld class CardGraphics InGameCard::Graphics
	IL_a588: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_a58d: ldc.i4.0
	IL_a58e: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// 			gamePlayer.PlayedCards.Add(selectedCard);
	IL_a593: ldloc.1
	IL_a594: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayedCards
	IL_a599: ldarg.0
	IL_a59a: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_a59f: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameCard>::Add(!0)
	// 			<extraStun>5__41 = 0;
	IL_a5a4: ldarg.0
	IL_a5a5: ldc.i4.0
	IL_a5a6: stfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	// 			if (selectedCard.Model.DrawOnlyOnImpact)
	IL_a5ab: ldarg.0
	IL_a5ac: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_a5b1: ldfld class Card InGameCard::Model
	IL_a5b6: ldfld bool Card::DrawOnlyOnImpact
	IL_a5bb: brfalse.s IL_a5d8

	// 				if (<impactedEnemy>5__38)
	IL_a5bd: ldarg.0
	IL_a5be: ldfld bool GamePlayer/'<PlayCard>d__194'::'<impactedEnemy>5__38'
	IL_a5c3: brfalse.s IL_a5e9

	// 					<extraStun>5__41 = selectedCard.CurrentDrawnCards;
	IL_a5c5: ldarg.0
	IL_a5c6: ldarg.0
	IL_a5c7: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_a5cc: callvirt instance int32 InGameCard::get_CurrentDrawnCards()
	IL_a5d1: stfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	// 				<extraStun>5__41 = selectedCard.CurrentDrawnCards;
	IL_a5d6: br.s IL_a5e9

	IL_a5d8: ldarg.0
	IL_a5d9: ldarg.0
	IL_a5da: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_a5df: callvirt instance int32 InGameCard::get_CurrentDrawnCards()
	IL_a5e4: stfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'

	// 			if (<extraStun>5__41 + <bonusDrawnCards>5__21 > 0)
	IL_a5e9: ldarg.0
	IL_a5ea: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_a5ef: ldarg.0
	IL_a5f0: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDrawnCards>5__21'
	IL_a5f5: add
	IL_a5f6: ldc.i4.0
	IL_a5f7: ble.s IL_a668

	// 				<sensitivityDamage>5__43 = 0;
	IL_a5f9: ldarg.0
	IL_a5fa: ldc.i4.0
	IL_a5fb: stfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	// 				goto IL_a64e;
	IL_a600: br.s IL_a64e

	// 		if (<sensitivityDamage>5__43 < <extraStun>5__41 + <bonusDrawnCards>5__21 && gamePlayer.PlayerHand.Count != gamePlayer.MaxHandSize)
	IL_a602: ldloc.1
	IL_a603: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_a608: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_a60d: ldloc.1
	IL_a60e: ldfld int32 GamePlayer::MaxHandSize
	IL_a613: beq IL_a80e

	// 			<>2__current = gamePlayer.StartCoroutine(gamePlayer.DrawCard(sort: true));
	IL_a618: ldarg.0
	IL_a619: ldloc.1
	IL_a61a: ldloc.1
	IL_a61b: ldc.i4.1
	IL_a61c: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::DrawCard(bool)
	IL_a621: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_a626: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 			<>1__state = 51;
	IL_a62b: ldarg.0
	IL_a62c: ldc.i4.s 51
	IL_a62e: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 			return true;
	IL_a633: ldc.i4.1
	IL_a634: ret

	// 		<>1__state = -1;
	IL_a635: ldarg.0
	IL_a636: ldc.i4.m1
	IL_a637: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		<sensitivityDamage>5__43++;
	IL_a63c: ldarg.0
	IL_a63d: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_a642: stloc.s 35
	// (no C# code)
	IL_a644: ldarg.0
	IL_a645: ldloc.s 35
	IL_a647: ldc.i4.1
	IL_a648: add
	IL_a649: stfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'

	// 		goto IL_a80e;
	IL_a64e: ldarg.0
	IL_a64f: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_a654: ldarg.0
	IL_a655: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_a65a: ldarg.0
	IL_a65b: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDrawnCards>5__21'
	IL_a660: add
	IL_a661: blt.s IL_a602

	IL_a663: br IL_a80e

	// 			if (gamePlayer.PlayerHand.Count > 0)
	IL_a668: ldloc.1
	IL_a669: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_a66e: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_a673: ldc.i4.0
	IL_a674: ble IL_a80e

	// 				<sensitivityDamage>5__43 = 0;
	IL_a679: ldarg.0
	IL_a67a: ldc.i4.0
	IL_a67b: stfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	// 				goto IL_a72c;
	IL_a680: br IL_a72c

	// 			if (<sensitivityDamage>5__43 == gamePlayer.PlayerHand.Count - 1)
	IL_a685: ldarg.0
	IL_a686: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_a68b: ldloc.1
	IL_a68c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_a691: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_a696: ldc.i4.1
	IL_a697: sub
	IL_a698: bne.un.s IL_a6e6

	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.PlayerHand[<sensitivityDamage>5__43].gameObject, gamePlayer.CalculateCardPos(<sensitivityDamage>5__43), gamePlayer.CardTravellingTime));
	IL_a69a: ldarg.0
	IL_a69b: ldloc.1
	IL_a69c: ldloc.1
	IL_a69d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_a6a2: ldarg.0
	IL_a6a3: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_a6a8: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_a6ad: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_a6b2: ldloc.1
	IL_a6b3: ldarg.0
	IL_a6b4: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_a6b9: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_a6be: ldloc.1
	IL_a6bf: ldfld float32 GamePlayer::CardTravellingTime
	IL_a6c4: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_a6c9: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_a6ce: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 				<>1__state = 52;
	IL_a6d3: ldarg.0
	IL_a6d4: ldc.i4.s 52
	IL_a6d6: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 				return true;
	IL_a6db: ldc.i4.1
	IL_a6dc: ret

	// 		<>1__state = -1;
	IL_a6dd: ldarg.0
	IL_a6de: ldc.i4.m1
	IL_a6df: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		goto IL_a71a;
	IL_a6e4: br.s IL_a71a

	// 			gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.PlayerHand[<sensitivityDamage>5__43].gameObject, gamePlayer.CalculateCardPos(<sensitivityDamage>5__43), gamePlayer.CardTravellingTime));
	IL_a6e6: ldloc.1
	IL_a6e7: ldloc.1
	IL_a6e8: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_a6ed: ldarg.0
	IL_a6ee: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_a6f3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_a6f8: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_a6fd: ldloc.1
	IL_a6fe: ldarg.0
	IL_a6ff: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_a704: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_a709: ldloc.1
	IL_a70a: ldfld float32 GamePlayer::CardTravellingTime
	IL_a70f: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_a714: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_a719: pop

	// 		<sensitivityDamage>5__43++;
	IL_a71a: ldarg.0
	IL_a71b: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_a720: stloc.s 35
	// 		if (<sensitivityDamage>5__43 < gamePlayer.PlayerHand.Count)
	IL_a722: ldarg.0
	IL_a723: ldloc.s 35
	IL_a725: ldc.i4.1
	IL_a726: add
	IL_a727: stfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'

	IL_a72c: ldarg.0
	IL_a72d: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_a732: ldloc.1
	IL_a733: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_a738: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_a73d: blt IL_a685

	// 		goto IL_a80e;
	IL_a742: br IL_a80e

	// 		<extraStun>5__41 = 0;
	IL_a747: ldarg.0
	IL_a748: ldc.i4.0
	IL_a749: stfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	// 		if (selectedCard.Model.DrawOnlyOnImpact)
	IL_a74e: ldarg.0
	IL_a74f: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_a754: ldfld class Card InGameCard::Model
	IL_a759: ldfld bool Card::DrawOnlyOnImpact
	IL_a75e: brfalse.s IL_a77b

	// 			if (<impactedEnemy>5__38)
	IL_a760: ldarg.0
	IL_a761: ldfld bool GamePlayer/'<PlayCard>d__194'::'<impactedEnemy>5__38'
	IL_a766: brfalse.s IL_a78c

	// 				<extraStun>5__41 = selectedCard.CurrentDrawnCards;
	IL_a768: ldarg.0
	IL_a769: ldarg.0
	IL_a76a: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_a76f: callvirt instance int32 InGameCard::get_CurrentDrawnCards()
	IL_a774: stfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	// 			<extraStun>5__41 = selectedCard.CurrentDrawnCards;
	IL_a779: br.s IL_a78c

	IL_a77b: ldarg.0
	IL_a77c: ldarg.0
	IL_a77d: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_a782: callvirt instance int32 InGameCard::get_CurrentDrawnCards()
	IL_a787: stfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'

	// 		if (<extraStun>5__41 + <bonusDrawnCards>5__21 > 0)
	IL_a78c: ldarg.0
	IL_a78d: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_a792: ldarg.0
	IL_a793: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDrawnCards>5__21'
	IL_a798: add
	IL_a799: ldc.i4.0
	IL_a79a: ble.s IL_a803

	// 			<sensitivityDamage>5__43 = 0;
	IL_a79c: ldarg.0
	IL_a79d: ldc.i4.0
	IL_a79e: stfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	// 			goto IL_a7ee;
	IL_a7a3: br.s IL_a7ee

	// 		if (<sensitivityDamage>5__43 < <extraStun>5__41 + <bonusDrawnCards>5__21 && gamePlayer.PlayerHand.Count != gamePlayer.MaxHandSize)
	IL_a7a5: ldloc.1
	IL_a7a6: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_a7ab: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_a7b0: ldloc.1
	IL_a7b1: ldfld int32 GamePlayer::MaxHandSize
	IL_a7b6: beq.s IL_a803

	// 			<>2__current = gamePlayer.StartCoroutine(gamePlayer.DrawCard(sort: true));
	IL_a7b8: ldarg.0
	IL_a7b9: ldloc.1
	IL_a7ba: ldloc.1
	IL_a7bb: ldc.i4.1
	IL_a7bc: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::DrawCard(bool)
	IL_a7c1: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_a7c6: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 			<>1__state = 53;
	IL_a7cb: ldarg.0
	IL_a7cc: ldc.i4.s 53
	IL_a7ce: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 			return true;
	IL_a7d3: ldc.i4.1
	IL_a7d4: ret

	// 		<>1__state = -1;
	IL_a7d5: ldarg.0
	IL_a7d6: ldc.i4.m1
	IL_a7d7: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		<sensitivityDamage>5__43++;
	IL_a7dc: ldarg.0
	IL_a7dd: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_a7e2: stloc.s 35
	// (no C# code)
	IL_a7e4: ldarg.0
	IL_a7e5: ldloc.s 35
	IL_a7e7: ldc.i4.1
	IL_a7e8: add
	IL_a7e9: stfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'

	// 		gamePlayer.Stats.UpdateItemUsesGraphics();
	IL_a7ee: ldarg.0
	IL_a7ef: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<sensitivityDamage>5__43'
	IL_a7f4: ldarg.0
	IL_a7f5: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_a7fa: ldarg.0
	IL_a7fb: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<bonusDrawnCards>5__21'
	IL_a800: add
	IL_a801: blt.s IL_a7a5

	IL_a803: ldloc.1
	IL_a804: ldfld class PlayerStats GamePlayer::Stats
	IL_a809: callvirt instance void PlayerStats::UpdateItemUsesGraphics()

	// 		if (selectedCard.Model.ShufflesDeck)
	IL_a80e: ldarg.0
	IL_a80f: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_a814: ldfld class Card InGameCard::Model
	IL_a819: ldfld bool Card::ShufflesDeck
	IL_a81e: brfalse IL_a907

	// 			gamePlayer.PlayerDeck.AddRange(gamePlayer.PlayedCards);
	IL_a823: ldloc.1
	IL_a824: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerDeck
	IL_a829: ldloc.1
	IL_a82a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayedCards
	IL_a82f: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameCard>::AddRange(class [netstandard]System.Collections.Generic.IEnumerable`1<!0>)
	// 			gamePlayer.PlayerDeck.AddRange(gamePlayer.PlayerHand);
	IL_a834: ldloc.1
	IL_a835: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerDeck
	IL_a83a: ldloc.1
	IL_a83b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_a840: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameCard>::AddRange(class [netstandard]System.Collections.Generic.IEnumerable`1<!0>)
	// 			for (int num58 = 0; num58 < gamePlayer.PlayerHand.Count; num58++)
	IL_a845: ldc.i4.0
	IL_a846: stloc.s 121
	// 				gamePlayer.PlayerHand[num58].transform.position = gamePlayer.DeckPos.position;
	IL_a848: br.s IL_a88f
	// loop start (head: IL_a88f)
		IL_a84a: ldloc.1
		IL_a84b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
		IL_a850: ldloc.s 121
		IL_a852: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
		IL_a857: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
		IL_a85c: ldloc.1
		IL_a85d: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::DeckPos
		IL_a862: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
		IL_a867: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
		// 				gamePlayer.PlayerHand[num58].Graphics.gameObject.SetActive(value: false);
		IL_a86c: ldloc.1
		IL_a86d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
		IL_a872: ldloc.s 121
		IL_a874: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
		IL_a879: ldfld class CardGraphics InGameCard::Graphics
		IL_a87e: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
		IL_a883: ldc.i4.0
		IL_a884: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
		// 			for (int num58 = 0; num58 < gamePlayer.PlayerHand.Count; num58++)
		IL_a889: ldloc.s 121
		IL_a88b: ldc.i4.1
		IL_a88c: add
		IL_a88d: stloc.s 121

		// 			for (int num58 = 0; num58 < gamePlayer.PlayerHand.Count; num58++)
		IL_a88f: ldloc.s 121
		IL_a891: ldloc.1
		IL_a892: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
		IL_a897: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
		IL_a89c: blt.s IL_a84a
	// end loop

	// 			gamePlayer.PlayerHand.Clear();
	IL_a89e: ldloc.1
	IL_a89f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_a8a4: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameCard>::Clear()
	// 			gamePlayer.PlayedCards.Clear();
	IL_a8a9: ldloc.1
	IL_a8aa: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayedCards
	IL_a8af: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameCard>::Clear()
	// 			gamePlayer.ShuffleDeck();
	IL_a8b4: ldloc.1
	IL_a8b5: call instance void GamePlayer::ShuffleDeck()
	// 			<extraStun>5__41 = 0;
	IL_a8ba: ldarg.0
	IL_a8bb: ldc.i4.0
	IL_a8bc: stfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	// 			goto IL_a8f9;
	IL_a8c1: br.s IL_a8f9

	// 			<>2__current = gamePlayer.StartCoroutine(gamePlayer.DrawCard(sort: true));
	IL_a8c3: ldarg.0
	IL_a8c4: ldloc.1
	IL_a8c5: ldloc.1
	IL_a8c6: ldc.i4.1
	IL_a8c7: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::DrawCard(bool)
	IL_a8cc: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_a8d1: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 			<>1__state = 54;
	IL_a8d6: ldarg.0
	IL_a8d7: ldc.i4.s 54
	IL_a8d9: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 			return true;
	IL_a8de: ldc.i4.1
	IL_a8df: ret

	// 		<>1__state = -1;
	IL_a8e0: ldarg.0
	IL_a8e1: ldc.i4.m1
	IL_a8e2: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 		<extraStun>5__41++;
	IL_a8e7: ldarg.0
	IL_a8e8: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_a8ed: stloc.s 35
	// 		if (<extraStun>5__41 < gamePlayer.MaxHandSize)
	IL_a8ef: ldarg.0
	IL_a8f0: ldloc.s 35
	IL_a8f2: ldc.i4.1
	IL_a8f3: add
	IL_a8f4: stfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'

	IL_a8f9: ldarg.0
	IL_a8fa: ldfld int32 GamePlayer/'<PlayCard>d__194'::'<extraStun>5__41'
	IL_a8ff: ldloc.1
	IL_a900: ldfld int32 GamePlayer::MaxHandSize
	IL_a905: blt.s IL_a8c3

	// 		if (!ignoreChain)
	IL_a907: ldarg.0
	IL_a908: ldfld bool GamePlayer/'<PlayCard>d__194'::ignoreChain
	IL_a90d: brtrue.s IL_a92c

	// 			gamePlayer.SecondToLastPlayedCard = gamePlayer.LastPlayedCard;
	IL_a90f: ldloc.1
	IL_a910: ldloc.1
	IL_a911: ldfld class Card GamePlayer::LastPlayedCard
	IL_a916: stfld class Card GamePlayer::SecondToLastPlayedCard
	// 			gamePlayer.LastPlayedCard = selectedCard.Model;
	IL_a91b: ldloc.1
	IL_a91c: ldarg.0
	IL_a91d: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_a922: ldfld class Card InGameCard::Model
	IL_a927: stfld class Card GamePlayer::LastPlayedCard

	// 		gamePlayer.UpdateEnemySupports();
	IL_a92c: ldloc.1
	IL_a92d: call instance void GamePlayer::UpdateEnemySupports()
	// 		gamePlayer.tracking.UseCard(selectedCard);
	IL_a932: ldloc.1
	IL_a933: ldfld class GameTrackingData GamePlayer::tracking
	IL_a938: ldarg.0
	IL_a939: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_a93e: callvirt instance void GameTrackingData::UseCard(class InGameCard)
	// 		if (gamePlayer.TutorialSetup.TutorialActive)
	IL_a943: ldloc.1
	IL_a944: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_a949: ldfld bool TutorialObjects::TutorialActive
	IL_a94e: brfalse IL_aaa4

	// 			if (gamePlayer.TutorialSetup.TutorialStep == 1)
	IL_a953: ldloc.1
	IL_a954: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_a959: ldfld int32 TutorialObjects::TutorialStep
	IL_a95e: ldc.i4.1
	IL_a95f: bne.un.s IL_a99f

	// 				gamePlayer.TutorialSetup.Chain.SetActive(value: true);
	IL_a961: ldloc.1
	IL_a962: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_a967: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject TutorialObjects::Chain
	IL_a96c: ldc.i4.1
	IL_a96d: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// 				goto IL_a98c;
	IL_a972: br.s IL_a98c

	// 			<>2__current = null;
	IL_a974: ldarg.0
	IL_a975: ldnull
	IL_a976: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 			<>1__state = 55;
	IL_a97b: ldarg.0
	IL_a97c: ldc.i4.s 55
	IL_a97e: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 			return true;
	IL_a983: ldc.i4.1
	IL_a984: ret

	// 		<>1__state = -1;
	IL_a985: ldarg.0
	IL_a986: ldc.i4.m1
	IL_a987: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'

	// 		if (gamePlayer.TutorialSetup.TutorialStep == 1)
	IL_a98c: ldloc.1
	IL_a98d: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_a992: ldfld int32 TutorialObjects::TutorialStep
	IL_a997: ldc.i4.1
	IL_a998: beq.s IL_a974

	// 		goto IL_aaa4;
	IL_a99a: br IL_aaa4

	// 			if (gamePlayer.TutorialSetup.TutorialStep == 2)
	IL_a99f: ldloc.1
	IL_a9a0: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_a9a5: ldfld int32 TutorialObjects::TutorialStep
	IL_a9aa: ldc.i4.2
	IL_a9ab: bne.un.s IL_a9eb

	// 				gamePlayer.TutorialSetup.Stamina.SetActive(value: true);
	IL_a9ad: ldloc.1
	IL_a9ae: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_a9b3: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject TutorialObjects::Stamina
	IL_a9b8: ldc.i4.1
	IL_a9b9: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// 				goto IL_a9d8;
	IL_a9be: br.s IL_a9d8

	// 			<>2__current = null;
	IL_a9c0: ldarg.0
	IL_a9c1: ldnull
	IL_a9c2: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 			<>1__state = 56;
	IL_a9c7: ldarg.0
	IL_a9c8: ldc.i4.s 56
	IL_a9ca: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 			return true;
	IL_a9cf: ldc.i4.1
	IL_a9d0: ret

	// 		<>1__state = -1;
	IL_a9d1: ldarg.0
	IL_a9d2: ldc.i4.m1
	IL_a9d3: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'

	// 		if (gamePlayer.TutorialSetup.TutorialStep == 2)
	IL_a9d8: ldloc.1
	IL_a9d9: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_a9de: ldfld int32 TutorialObjects::TutorialStep
	IL_a9e3: ldc.i4.2
	IL_a9e4: beq.s IL_a9c0

	// 		goto IL_aaa4;
	IL_a9e6: br IL_aaa4

	// 			if (gamePlayer.TutorialSetup.TutorialStep == 7)
	IL_a9eb: ldloc.1
	IL_a9ec: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_a9f1: ldfld int32 TutorialObjects::TutorialStep
	IL_a9f6: ldc.i4.7
	IL_a9f7: bne.un IL_aaa4

	// 				gamePlayer.TutorialSetup.Effects.SetActive(value: true);
	IL_a9fc: ldloc.1
	IL_a9fd: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_aa02: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject TutorialObjects::Effects
	IL_aa07: ldc.i4.1
	IL_aa08: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// 				goto IL_aa27;
	IL_aa0d: br.s IL_aa27

	// 			<>2__current = null;
	IL_aa0f: ldarg.0
	IL_aa10: ldnull
	IL_aa11: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 			<>1__state = 57;
	IL_aa16: ldarg.0
	IL_aa17: ldc.i4.s 57
	IL_aa19: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 			return true;
	IL_aa1e: ldc.i4.1
	IL_aa1f: ret

	// 		<>1__state = -1;
	IL_aa20: ldarg.0
	IL_aa21: ldc.i4.m1
	IL_aa22: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'

	// 		if (gamePlayer.TutorialSetup.TutorialStep == 7)
	IL_aa27: ldloc.1
	IL_aa28: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_aa2d: ldfld int32 TutorialObjects::TutorialStep
	IL_aa32: ldc.i4.7
	IL_aa33: beq.s IL_aa0f

	// 		gamePlayer.TutorialSetup.End.SetActive(value: true);
	IL_aa35: ldloc.1
	IL_aa36: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_aa3b: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject TutorialObjects::End
	IL_aa40: ldc.i4.1
	IL_aa41: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// 		goto IL_aa60;
	IL_aa46: br.s IL_aa60

	// 			<>2__current = null;
	IL_aa48: ldarg.0
	IL_aa49: ldnull
	IL_aa4a: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 			<>1__state = 58;
	IL_aa4f: ldarg.0
	IL_aa50: ldc.i4.s 58
	IL_aa52: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 			return true;
	IL_aa57: ldc.i4.1
	IL_aa58: ret

	// 		<>1__state = -1;
	IL_aa59: ldarg.0
	IL_aa5a: ldc.i4.m1
	IL_aa5b: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'

	// 		if (gamePlayer.TutorialSetup.TutorialStep == 8)
	IL_aa60: ldloc.1
	IL_aa61: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_aa66: ldfld int32 TutorialObjects::TutorialStep
	IL_aa6b: ldc.i4.8
	IL_aa6c: beq.s IL_aa48

	// 		gamePlayer.Stats.Graphics.EndTurnButton.GetComponent<Button>().interactable = true;
	IL_aa6e: ldloc.1
	IL_aa6f: ldfld class PlayerStats GamePlayer::Stats
	IL_aa74: ldfld class PlayerStatsGraphics PlayerStats::Graphics
	IL_aa79: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject PlayerStatsGraphics::EndTurnButton
	IL_aa7e: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.GameObject::GetComponent<class [UnityEngine.UI]UnityEngine.UI.Button>()
	IL_aa83: ldc.i4.1
	IL_aa84: callvirt instance void [UnityEngine.UI]UnityEngine.UI.Selectable::set_interactable(bool)
	// 		gamePlayer.DiscardCardPos.Find("Canvas/DiscardBlocker").gameObject.SetActive(value: false);
	IL_aa89: ldloc.1
	IL_aa8a: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::DiscardCardPos
	IL_aa8f: ldstr "Canvas/DiscardBlocker"
	IL_aa94: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Transform::Find(string)
	IL_aa99: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_aa9e: ldc.i4.0
	IL_aa9f: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)

	// 		if (gamePlayer.CurrentRoom.DetectionActive)
	IL_aaa4: ldloc.1
	IL_aaa5: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_aaaa: ldfld bool InGameRoom::DetectionActive
	IL_aaaf: brfalse.s IL_aad5

	// 			<>2__current = gamePlayer.StartCoroutine(gamePlayer.SpawnHiddenEnemies(detected: true));
	IL_aab1: ldarg.0
	IL_aab2: ldloc.1
	IL_aab3: ldloc.1
	IL_aab4: ldc.i4.1
	IL_aab5: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::SpawnHiddenEnemies(bool)
	IL_aaba: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_aabf: stfld object GamePlayer/'<PlayCard>d__194'::'<>2__current'
	// 			<>1__state = 59;
	IL_aac4: ldarg.0
	IL_aac5: ldc.i4.s 59
	IL_aac7: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'
	// 			return true;
	IL_aacc: ldc.i4.1
	IL_aacd: ret

	// 			<>1__state = -1;
	IL_aace: ldarg.0
	IL_aacf: ldc.i4.m1
	IL_aad0: stfld int32 GamePlayer/'<PlayCard>d__194'::'<>1__state'

	// 	if (<prevStage>5__2 == GameStage.TurnBeginning)
	IL_aad5: ldarg.0
	IL_aad6: ldfld valuetype GameStage GamePlayer/'<PlayCard>d__194'::'<prevStage>5__2'
	IL_aadb: ldc.i4.1
	IL_aadc: bne.un.s IL_aae7

	// 		gamePlayer.CurrentStage = GameStage.TurnBeginning;
	IL_aade: ldloc.1
	IL_aadf: ldc.i4.1
	IL_aae0: stfld valuetype GameStage GamePlayer::CurrentStage
	// 	else if (<prevStage>5__2 == GameStage.EnemyTurn)
	IL_aae5: br.s IL_ab18

	IL_aae7: ldarg.0
	IL_aae8: ldfld valuetype GameStage GamePlayer/'<PlayCard>d__194'::'<prevStage>5__2'
	IL_aaed: ldc.i4.4
	IL_aaee: bne.un.s IL_aaf9

	// 		gamePlayer.CurrentStage = GameStage.EnemyTurn;
	IL_aaf0: ldloc.1
	IL_aaf1: ldc.i4.4
	IL_aaf2: stfld valuetype GameStage GamePlayer::CurrentStage
	// 		gamePlayer.Pointer.SetCardsActive(cardsActive: true);
	IL_aaf7: br.s IL_ab18

	IL_aaf9: ldloc.1
	IL_aafa: ldfld class CardPointer GamePlayer::Pointer
	IL_aaff: ldc.i4.1
	IL_ab00: callvirt instance void CardPointer::SetCardsActive(bool)
	// 		gamePlayer.Pointer.SetEnemiesActive(enemiesActive: true);
	IL_ab05: ldloc.1
	IL_ab06: ldfld class CardPointer GamePlayer::Pointer
	IL_ab0b: ldc.i4.1
	IL_ab0c: callvirt instance void CardPointer::SetEnemiesActive(bool)
	// 		gamePlayer.CurrentStage = GameStage.PickCard;
	IL_ab11: ldloc.1
	IL_ab12: ldc.i4.2
	IL_ab13: stfld valuetype GameStage GamePlayer::CurrentStage

	// 	if (selectedCard.Model.TriggeredAchievementConditions != null && selectedCard.Model.TriggeredAchievementConditions.Length != 0)
	IL_ab18: ldarg.0
	IL_ab19: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_ab1e: ldfld class Card InGameCard::Model
	IL_ab23: ldfld class SteamAchievementCondition[] Card::TriggeredAchievementConditions
	IL_ab28: brfalse.s IL_ab90

	IL_ab2a: ldarg.0
	IL_ab2b: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
	IL_ab30: ldfld class Card InGameCard::Model
	IL_ab35: ldfld class SteamAchievementCondition[] Card::TriggeredAchievementConditions
	IL_ab3a: ldlen
	IL_ab3b: brfalse.s IL_ab90

	// 		for (int num93 = 0; num93 < selectedCard.Model.TriggeredAchievementConditions.Length; num93++)
	IL_ab3d: ldc.i4.0
	IL_ab3e: stloc.s 122
	// 			if ((bool)selectedCard.Model.TriggeredAchievementConditions[num93])
	IL_ab40: br.s IL_ab7a
	// loop start (head: IL_ab7a)
		IL_ab42: ldarg.0
		IL_ab43: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_ab48: ldfld class Card InGameCard::Model
		IL_ab4d: ldfld class SteamAchievementCondition[] Card::TriggeredAchievementConditions
		IL_ab52: ldloc.s 122
		IL_ab54: ldelem.ref
		IL_ab55: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_ab5a: brfalse.s IL_ab74

		// 				selectedCard.Model.TriggeredAchievementConditions[num93].Activate();
		IL_ab5c: ldarg.0
		IL_ab5d: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_ab62: ldfld class Card InGameCard::Model
		IL_ab67: ldfld class SteamAchievementCondition[] Card::TriggeredAchievementConditions
		IL_ab6c: ldloc.s 122
		IL_ab6e: ldelem.ref
		IL_ab6f: callvirt instance void SteamAchievementCondition::Activate()

		// 		for (int num93 = 0; num93 < selectedCard.Model.TriggeredAchievementConditions.Length; num93++)
		IL_ab74: ldloc.s 122
		IL_ab76: ldc.i4.1
		IL_ab77: add
		IL_ab78: stloc.s 122

		// 		for (int num93 = 0; num93 < selectedCard.Model.TriggeredAchievementConditions.Length; num93++)
		IL_ab7a: ldloc.s 122
		IL_ab7c: ldarg.0
		IL_ab7d: ldfld class InGameCard GamePlayer/'<PlayCard>d__194'::selectedCard
		IL_ab82: ldfld class Card InGameCard::Model
		IL_ab87: ldfld class SteamAchievementCondition[] Card::TriggeredAchievementConditions
		IL_ab8c: ldlen
		IL_ab8d: conv.i4
		IL_ab8e: blt.s IL_ab42
	// end loop

	// 	if ((gamePlayer.CurrentRoom.CurrentEnemies.Count > 0 || gamePlayer.CurrentRoom.DynamicHiddenEnemies.Count > 0) && !gamePlayer.playingInitialCards && !gamePlayer.TutorialSetup.TutorialActive)
	IL_ab90: ldloc.1
	IL_ab91: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_ab96: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_ab9b: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_aba0: ldc.i4.0
	IL_aba1: bgt.s IL_abb6

	IL_aba3: ldloc.1
	IL_aba4: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_aba9: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::DynamicHiddenEnemies
	IL_abae: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_abb3: ldc.i4.0
	IL_abb4: ble.s IL_abd3

	IL_abb6: ldloc.1
	IL_abb7: ldfld bool GamePlayer::playingInitialCards
	IL_abbc: brtrue.s IL_abd3

	// 		gamePlayer.SaveGame(GameOver: false, newSave: true);
	IL_abbe: ldloc.1
	IL_abbf: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_abc4: ldfld bool TutorialObjects::TutorialActive
	IL_abc9: brtrue.s IL_abd3

	IL_abcb: ldloc.1
	IL_abcc: ldc.i4.0
	IL_abcd: ldc.i4.1
	IL_abce: call instance void GamePlayer::SaveGame(bool, bool)

	// 	return false;
	IL_abd3: ldc.i4.0
	IL_abd4: ret
} // end of method '<PlayCard>d__194'::MoveNext
