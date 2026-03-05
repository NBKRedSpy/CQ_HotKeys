.method private final hidebysig newslot virtual 
	instance bool MoveNext () cil managed 
{
	.override method instance bool [netstandard]System.Collections.IEnumerator::MoveNext()
	// Method begins at RVA 0x48f98
	// Header size: 12
	// Code size: 39410 (0x99f2)
	.maxstack 10
	.locals init (
		[0] int32,
		[1] class GamePlayer,
		[2] int32,
		[3] valuetype EnemySpecialAnimation,
		[4] int32,
		[5] bool,
		[6] int32,
		[7] int32,
		[8] int32,
		[9] int32,
		[10] int32,
		[11] int32,
		[12] int32,
		[13] int32,
		[14] int32,
		[15] int32,
		[16] int32,
		[17] int32,
		[18] class SelfEffect,
		[19] class SpecialEffectsGraphics,
		[20] int32,
		[21] int32,
		[22] int32,
		[23] class SelfEffect,
		[24] class SpecialEffectsGraphics,
		[25] valuetype TargetTypes,
		[26] int32,
		[27] int32,
		[28] class SelfEffect,
		[29] class SpecialEffectsGraphics,
		[30] int32,
		[31] int32,
		[32] int32,
		[33] int32,
		[34] int32,
		[35] class SpecialEffectsGraphics,
		[36] int32,
		[37] int32,
		[38] class SpecialEffectsGraphics,
		[39] bool,
		[40] int32,
		[41] class EnemyEffect,
		[42] int32,
		[43] int32,
		[44] class [netstandard]System.Collections.Generic.List`1<class Enemy>,
		[45] int32,
		[46] int32,
		[47] int32,
		[48] int32
	)

	// 	int num = <>1__state;
	IL_0000: ldarg.0
	IL_0001: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	IL_0006: stloc.0
	// 	GamePlayer gamePlayer = <>4__this;
	IL_0007: ldarg.0
	IL_0008: ldfld class GamePlayer GamePlayer/'<ActivateEnemySpecial>d__204'::'<>4__this'
	IL_000d: stloc.1
	// 	switch (num)
	IL_000e: ldloc.0
	IL_000f: switch (IL_015a, IL_071a, IL_08e3, IL_0a54, IL_0a97, IL_0ada, IL_0b16, IL_0c16, IL_0c70, IL_0cd6, IL_10dc, IL_11f5, IL_1257, IL_1481, IL_1544, IL_1669, IL_1905, IL_221b, IL_236a, IL_246d, IL_25d1, IL_2655, IL_27ab, IL_2e9e, IL_2fed, IL_30ea, IL_321c, IL_330c, IL_36ba, IL_37bc, IL_38f1, IL_39fa, IL_3b0b, IL_3beb, IL_3c95, IL_3d2f, IL_4325, IL_4474, IL_4571, IL_46de, IL_48c3, IL_4a8d, IL_4bee, IL_4c32, IL_4c80, IL_4cbd, IL_4dbe, IL_4e19, IL_4e7f, IL_502a, IL_50ff, IL_528f, IL_5b8e, IL_5c55, IL_5dfe, IL_639d, IL_64c3, IL_65a7, IL_6888, IL_69a6, IL_6b04, IL_6c94, IL_6ef9, IL_7a2c, IL_7ab3, IL_7bb8, IL_7c3e, IL_7e34, IL_8980, IL_8a07, IL_8b0c, IL_8b92, IL_8dea, IL_8f34, IL_9079, IL_91be, IL_92d4, IL_9539, IL_961d, IL_9731, IL_9920)

	// 		return false;
	IL_0158: ldc.i4.0
	IL_0159: ret

	// 		<>1__state = -1;
	IL_015a: ldarg.0
	IL_015b: ldc.i4.m1
	IL_015c: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		if (!enemy)
	IL_0161: ldarg.0
	IL_0162: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0167: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_016c: brtrue.s IL_0170

	// 			return false;
	IL_016e: ldc.i4.0
	IL_016f: ret

	// 		if (Random.Range(0, 100) >= enemy.Model.Specials[specialIndex].ChanceToTrigger)
	IL_0170: ldc.i4.0
	IL_0171: ldc.i4.s 100
	IL_0173: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
	IL_0178: ldarg.0
	IL_0179: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_017e: ldfld class Enemy InGameEnemy::Model
	IL_0183: ldfld class EnemySpecial[] Enemy::Specials
	IL_0188: ldarg.0
	IL_0189: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_018e: ldelem.ref
	IL_018f: ldfld int32 EnemySpecial::ChanceToTrigger
	IL_0194: blt.s IL_019f

	// 			gamePlayer.EnemySpecialHappened = false;
	IL_0196: ldloc.1
	IL_0197: ldc.i4.0
	IL_0198: stfld bool GamePlayer::EnemySpecialHappened
	// 			return false;
	IL_019d: ldc.i4.0
	IL_019e: ret

	// 		gamePlayer.EnemySpecialHappened = true;
	IL_019f: ldloc.1
	IL_01a0: ldc.i4.1
	IL_01a1: stfld bool GamePlayer::EnemySpecialHappened
	// 		<prevStage>5__2 = gamePlayer.CurrentStage;
	IL_01a6: ldarg.0
	IL_01a7: ldloc.1
	IL_01a8: ldfld valuetype GameStage GamePlayer::CurrentStage
	IL_01ad: stfld valuetype GameStage GamePlayer/'<ActivateEnemySpecial>d__204'::'<prevStage>5__2'
	// 		<prevEndTurnButton>5__3 = gamePlayer.Stats.Graphics.EndTurnButtonText.text;
	IL_01b2: ldarg.0
	IL_01b3: ldloc.1
	IL_01b4: ldfld class PlayerStats GamePlayer::Stats
	IL_01b9: ldfld class PlayerStatsGraphics PlayerStats::Graphics
	IL_01be: ldfld class [UnityEngine.UI]UnityEngine.UI.Text PlayerStatsGraphics::EndTurnButtonText
	IL_01c3: callvirt instance string [UnityEngine.UI]UnityEngine.UI.Text::get_text()
	IL_01c8: stfld string GamePlayer/'<ActivateEnemySpecial>d__204'::'<prevEndTurnButton>5__3'
	// 		<enemyPos>5__4 = enemy.transform.position;
	IL_01cd: ldarg.0
	IL_01ce: ldarg.0
	IL_01cf: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_01d4: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_01d9: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_01de: stfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyPos>5__4'
	// 		<enemyIndex>5__5 = gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(enemy);
	IL_01e3: ldarg.0
	IL_01e4: ldloc.1
	IL_01e5: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_01ea: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_01ef: ldarg.0
	IL_01f0: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_01f5: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_01fa: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	// 		<attackingListEnemyIndex>5__6 = gamePlayer.currentEnemies.IndexOf(enemy);
	IL_01ff: ldarg.0
	IL_0200: ldloc.1
	IL_0201: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_0206: ldarg.0
	IL_0207: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_020c: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_0211: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<attackingListEnemyIndex>5__6'
	// 		<enemyUnaware>5__7 = enemy.Unaware;
	IL_0216: ldarg.0
	IL_0217: ldarg.0
	IL_0218: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_021d: ldfld int32 InGameEnemy::Unaware
	IL_0222: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyUnaware>5__7'
	// 		<enemyDistance>5__8 = enemy.RangeStunned;
	IL_0227: ldarg.0
	IL_0228: ldarg.0
	IL_0229: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_022e: ldfld int32 InGameEnemy::RangeStunned
	IL_0233: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyDistance>5__8'
	// 		<prevPlayerHP>5__9 = gamePlayer.Stats.CurrentHP;
	IL_0238: ldarg.0
	IL_0239: ldloc.1
	IL_023a: ldfld class PlayerStats GamePlayer::Stats
	IL_023f: ldfld int32 PlayerStats::CurrentHP
	IL_0244: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<prevPlayerHP>5__9'
	// 		<normalLoot>5__10 = new List<InRunLoot>();
	IL_0249: ldarg.0
	IL_024a: newobj instance void class [netstandard]System.Collections.Generic.List`1<class InRunLoot>::.ctor()
	IL_024f: stfld class [netstandard]System.Collections.Generic.List`1<class InRunLoot> GamePlayer/'<ActivateEnemySpecial>d__204'::'<normalLoot>5__10'
	// 		<onImpactLoot>5__11 = new List<InRunLoot>();
	IL_0254: ldarg.0
	IL_0255: newobj instance void class [netstandard]System.Collections.Generic.List`1<class InRunLoot>::.ctor()
	IL_025a: stfld class [netstandard]System.Collections.Generic.List`1<class InRunLoot> GamePlayer/'<ActivateEnemySpecial>d__204'::'<onImpactLoot>5__11'
	// 		if (enemy.Model.Specials[specialIndex].UnlockedInRunLoot != null && enemy.Model.Specials[specialIndex].UnlockedInRunLoot.Length != 0)
	IL_025f: ldarg.0
	IL_0260: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0265: ldfld class Enemy InGameEnemy::Model
	IL_026a: ldfld class EnemySpecial[] Enemy::Specials
	IL_026f: ldarg.0
	IL_0270: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_0275: ldelem.ref
	IL_0276: ldfld class InRunLoot[] EnemySpecial::UnlockedInRunLoot
	IL_027b: brfalse IL_0347

	IL_0280: ldarg.0
	IL_0281: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0286: ldfld class Enemy InGameEnemy::Model
	IL_028b: ldfld class EnemySpecial[] Enemy::Specials
	IL_0290: ldarg.0
	IL_0291: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_0296: ldelem.ref
	IL_0297: ldfld class InRunLoot[] EnemySpecial::UnlockedInRunLoot
	IL_029c: ldlen
	IL_029d: brfalse IL_0347

	// 			for (int n = 0; n < enemy.Model.Specials[specialIndex].UnlockedInRunLoot.Length; n++)
	IL_02a2: ldc.i4.0
	IL_02a3: stloc.2
	// 				if (enemy.Model.Specials[specialIndex].UnlockedInRunLoot[n].OnImpactOnly)
	IL_02a4: br.s IL_0323
	// loop start (head: IL_0323)
		IL_02a6: ldarg.0
		IL_02a7: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_02ac: ldfld class Enemy InGameEnemy::Model
		IL_02b1: ldfld class EnemySpecial[] Enemy::Specials
		IL_02b6: ldarg.0
		IL_02b7: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_02bc: ldelem.ref
		IL_02bd: ldfld class InRunLoot[] EnemySpecial::UnlockedInRunLoot
		IL_02c2: ldloc.2
		IL_02c3: ldelem.ref
		IL_02c4: ldfld bool InRunLoot::OnImpactOnly
		IL_02c9: brfalse.s IL_02f6

		// 					<onImpactLoot>5__11.Add(enemy.Model.Specials[specialIndex].UnlockedInRunLoot[n]);
		IL_02cb: ldarg.0
		IL_02cc: ldfld class [netstandard]System.Collections.Generic.List`1<class InRunLoot> GamePlayer/'<ActivateEnemySpecial>d__204'::'<onImpactLoot>5__11'
		IL_02d1: ldarg.0
		IL_02d2: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_02d7: ldfld class Enemy InGameEnemy::Model
		IL_02dc: ldfld class EnemySpecial[] Enemy::Specials
		IL_02e1: ldarg.0
		IL_02e2: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_02e7: ldelem.ref
		IL_02e8: ldfld class InRunLoot[] EnemySpecial::UnlockedInRunLoot
		IL_02ed: ldloc.2
		IL_02ee: ldelem.ref
		IL_02ef: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InRunLoot>::Add(!0)
		// 					<normalLoot>5__10.Add(enemy.Model.Specials[specialIndex].UnlockedInRunLoot[n]);
		IL_02f4: br.s IL_031f

		IL_02f6: ldarg.0
		IL_02f7: ldfld class [netstandard]System.Collections.Generic.List`1<class InRunLoot> GamePlayer/'<ActivateEnemySpecial>d__204'::'<normalLoot>5__10'
		IL_02fc: ldarg.0
		IL_02fd: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_0302: ldfld class Enemy InGameEnemy::Model
		IL_0307: ldfld class EnemySpecial[] Enemy::Specials
		IL_030c: ldarg.0
		IL_030d: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_0312: ldelem.ref
		IL_0313: ldfld class InRunLoot[] EnemySpecial::UnlockedInRunLoot
		IL_0318: ldloc.2
		IL_0319: ldelem.ref
		IL_031a: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InRunLoot>::Add(!0)

		// 			for (int n = 0; n < enemy.Model.Specials[specialIndex].UnlockedInRunLoot.Length; n++)
		IL_031f: ldloc.2
		IL_0320: ldc.i4.1
		IL_0321: add
		IL_0322: stloc.2

		// 			for (int n = 0; n < enemy.Model.Specials[specialIndex].UnlockedInRunLoot.Length; n++)
		IL_0323: ldloc.2
		IL_0324: ldarg.0
		IL_0325: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_032a: ldfld class Enemy InGameEnemy::Model
		IL_032f: ldfld class EnemySpecial[] Enemy::Specials
		IL_0334: ldarg.0
		IL_0335: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_033a: ldelem.ref
		IL_033b: ldfld class InRunLoot[] EnemySpecial::UnlockedInRunLoot
		IL_0340: ldlen
		IL_0341: conv.i4
		IL_0342: blt IL_02a6
	// end loop

	// 		if (enemy.Model.Specials[specialIndex].Distance != 0 && (enemy.Model.Specials[specialIndex].TargetIncludesSelf || enemy.Model.Specials[specialIndex].Targets == EnemySpecialTarget.Self))
	IL_0347: ldarg.0
	IL_0348: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_034d: ldfld class Enemy InGameEnemy::Model
	IL_0352: ldfld class EnemySpecial[] Enemy::Specials
	IL_0357: ldarg.0
	IL_0358: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_035d: ldelem.ref
	IL_035e: ldfld int32 EnemySpecial::Distance
	IL_0363: brfalse.s IL_03da

	IL_0365: ldarg.0
	IL_0366: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_036b: ldfld class Enemy InGameEnemy::Model
	IL_0370: ldfld class EnemySpecial[] Enemy::Specials
	IL_0375: ldarg.0
	IL_0376: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_037b: ldelem.ref
	IL_037c: ldfld bool EnemySpecial::TargetIncludesSelf
	IL_0381: brtrue.s IL_03a1

	// (no C# code)
	IL_0383: ldarg.0
	IL_0384: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0389: ldfld class Enemy InGameEnemy::Model
	IL_038e: ldfld class EnemySpecial[] Enemy::Specials
	IL_0393: ldarg.0
	IL_0394: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_0399: ldelem.ref
	IL_039a: ldfld valuetype EnemySpecialTarget EnemySpecial::Targets
	IL_039f: brtrue.s IL_03da

	// 			<enemyDistance>5__8 += enemy.Model.Specials[specialIndex].Distance;
	IL_03a1: ldarg.0
	IL_03a2: ldarg.0
	IL_03a3: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyDistance>5__8'
	IL_03a8: ldarg.0
	IL_03a9: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_03ae: ldfld class Enemy InGameEnemy::Model
	IL_03b3: ldfld class EnemySpecial[] Enemy::Specials
	IL_03b8: ldarg.0
	IL_03b9: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_03be: ldelem.ref
	IL_03bf: ldfld int32 EnemySpecial::Distance
	IL_03c4: add
	IL_03c5: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyDistance>5__8'
	// 			if (<enemyDistance>5__8 < 0)
	IL_03ca: ldarg.0
	IL_03cb: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyDistance>5__8'
	IL_03d0: ldc.i4.0
	IL_03d1: bge.s IL_03da

	// 				<enemyDistance>5__8 = 0;
	IL_03d3: ldarg.0
	IL_03d4: ldc.i4.0
	IL_03d5: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyDistance>5__8'

	// 		gamePlayer.SpecialEffectCanceled = false;
	IL_03da: ldloc.1
	IL_03db: ldc.i4.0
	IL_03dc: stfld bool GamePlayer::SpecialEffectCanceled
	// 		enemy.CurrentSpecialAttack = specialIndex;
	IL_03e1: ldarg.0
	IL_03e2: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_03e7: ldarg.0
	IL_03e8: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_03ed: stfld int32 InGameEnemy::CurrentSpecialAttack
	// 		<directDamage>5__12 = (enemy.Model.Specials[specialIndex].AffectedByWeaken ? Mathf.Clamp(enemy.Model.Specials[specialIndex].DirectDamageToPlayer - enemy.CurrentWeakeningEffect, 0, 1000) : enemy.Model.Specials[specialIndex].DirectDamageToPlayer);
	IL_03f2: ldarg.0
	IL_03f3: ldarg.0
	IL_03f4: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_03f9: ldfld class Enemy InGameEnemy::Model
	IL_03fe: ldfld class EnemySpecial[] Enemy::Specials
	IL_0403: ldarg.0
	IL_0404: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_0409: ldelem.ref
	IL_040a: ldfld bool EnemySpecial::AffectedByWeaken
	IL_040f: brtrue.s IL_042f

	IL_0411: ldarg.0
	IL_0412: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0417: ldfld class Enemy InGameEnemy::Model
	IL_041c: ldfld class EnemySpecial[] Enemy::Specials
	IL_0421: ldarg.0
	IL_0422: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_0427: ldelem.ref
	IL_0428: ldfld int32 EnemySpecial::DirectDamageToPlayer
	IL_042d: br.s IL_0462

	IL_042f: ldarg.0
	IL_0430: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0435: ldfld class Enemy InGameEnemy::Model
	IL_043a: ldfld class EnemySpecial[] Enemy::Specials
	IL_043f: ldarg.0
	IL_0440: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_0445: ldelem.ref
	IL_0446: ldfld int32 EnemySpecial::DirectDamageToPlayer
	IL_044b: ldarg.0
	IL_044c: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0451: ldfld int32 InGameEnemy::CurrentWeakeningEffect
	IL_0456: sub
	IL_0457: ldc.i4.0
	IL_0458: ldc.i4 1000
	IL_045d: call int32 [UnityEngine.CoreModule]UnityEngine.Mathf::Clamp(int32, int32, int32)

	IL_0462: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<directDamage>5__12'
	// 		if (enemy.Model.Specials[specialIndex].DirectDamageToPlayer > 0 && <directDamage>5__12 <= 0)
	IL_0467: ldarg.0
	IL_0468: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_046d: ldfld class Enemy InGameEnemy::Model
	IL_0472: ldfld class EnemySpecial[] Enemy::Specials
	IL_0477: ldarg.0
	IL_0478: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_047d: ldelem.ref
	IL_047e: ldfld int32 EnemySpecial::DirectDamageToPlayer
	IL_0483: ldc.i4.0
	IL_0484: ble.s IL_04b0

	IL_0486: ldarg.0
	IL_0487: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<directDamage>5__12'
	IL_048c: ldc.i4.0
	IL_048d: bgt.s IL_04b0

	// 			gamePlayer.EnemySpecialHappened = false;
	IL_048f: ldloc.1
	IL_0490: ldc.i4.0
	IL_0491: stfld bool GamePlayer::EnemySpecialHappened
	// 			gamePlayer.CurrentStage = <prevStage>5__2;
	IL_0496: ldloc.1
	IL_0497: ldarg.0
	IL_0498: ldfld valuetype GameStage GamePlayer/'<ActivateEnemySpecial>d__204'::'<prevStage>5__2'
	IL_049d: stfld valuetype GameStage GamePlayer::CurrentStage
	// 			enemy.CurrentSpecialAttack = -1;
	IL_04a2: ldarg.0
	IL_04a3: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_04a8: ldc.i4.m1
	IL_04a9: stfld int32 InGameEnemy::CurrentSpecialAttack
	// 			return false;
	IL_04ae: ldc.i4.0
	IL_04af: ret

	// 		if ((<directDamage>5__12 > 0 || enemy.Model.Specials[specialIndex].StunPlayer || enemy.Specials[specialIndex].DamageOverTimeToPlayer.Duration > 0 || enemy.Model.Specials[specialIndex].DirectStaminaDrain > 0) && (<enemyDistance>5__8 <= 0 || enemy.Model.Specials[specialIndex].Ranged))
	IL_04b0: ldarg.0
	IL_04b1: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<directDamage>5__12'
	IL_04b6: ldc.i4.0
	IL_04b7: bgt.s IL_0518

	IL_04b9: ldarg.0
	IL_04ba: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_04bf: ldfld class Enemy InGameEnemy::Model
	IL_04c4: ldfld class EnemySpecial[] Enemy::Specials
	IL_04c9: ldarg.0
	IL_04ca: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_04cf: ldelem.ref
	IL_04d0: ldfld bool EnemySpecial::StunPlayer
	IL_04d5: brtrue.s IL_0518

	// (no C# code)
	IL_04d7: ldarg.0
	IL_04d8: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_04dd: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_04e2: ldarg.0
	IL_04e3: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_04e8: ldelem.ref
	IL_04e9: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToPlayer
	IL_04ee: ldfld int32 DamageOverTimeEffect::Duration
	IL_04f3: ldc.i4.0
	IL_04f4: bgt.s IL_0518

	IL_04f6: ldarg.0
	IL_04f7: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_04fc: ldfld class Enemy InGameEnemy::Model
	IL_0501: ldfld class EnemySpecial[] Enemy::Specials
	IL_0506: ldarg.0
	IL_0507: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_050c: ldelem.ref
	IL_050d: ldfld int32 EnemySpecial::DirectStaminaDrain
	IL_0512: ldc.i4.0
	IL_0513: ble IL_46ea

	IL_0518: ldarg.0
	IL_0519: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyDistance>5__8'
	IL_051e: ldc.i4.0
	IL_051f: ble.s IL_0542

	// 			if (enemy.Model.Specials[specialIndex].IsDialog && (bool)gamePlayer.TextPrefabs.EnemyDialog)
	IL_0521: ldarg.0
	IL_0522: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0527: ldfld class Enemy InGameEnemy::Model
	IL_052c: ldfld class EnemySpecial[] Enemy::Specials
	IL_0531: ldarg.0
	IL_0532: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_0537: ldelem.ref
	IL_0538: ldfld bool EnemySpecial::Ranged
	IL_053d: brfalse IL_46ea

	IL_0542: ldarg.0
	IL_0543: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0548: ldfld class Enemy InGameEnemy::Model
	IL_054d: ldfld class EnemySpecial[] Enemy::Specials
	IL_0552: ldarg.0
	IL_0553: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_0558: ldelem.ref
	IL_0559: ldfld bool EnemySpecial::IsDialog
	IL_055e: brfalse IL_07c1

	IL_0563: ldloc.1
	IL_0564: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_0569: ldfld class AnimatedText TextObjects::EnemyDialog
	IL_056e: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0573: brfalse IL_07c1

	// 				if ((bool)gamePlayer.SoundObjects.EnemyDialog && (bool)enemy.Model.Specials[specialIndex].DialogSound)
	IL_0578: ldloc.1
	IL_0579: ldfld class GameSounds GamePlayer::SoundObjects
	IL_057e: ldfld class RandomSoundPlay GameSounds::EnemyDialog
	IL_0583: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0588: brfalse.s IL_05d9

	IL_058a: ldarg.0
	IL_058b: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0590: ldfld class Enemy InGameEnemy::Model
	IL_0595: ldfld class EnemySpecial[] Enemy::Specials
	IL_059a: ldarg.0
	IL_059b: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_05a0: ldelem.ref
	IL_05a1: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioClip EnemySpecial::DialogSound
	IL_05a6: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_05ab: brfalse.s IL_05d9

	// 					gamePlayer.SoundObjects.EnemyDialog.PlaySound(enemy.Model.Specials[specialIndex].DialogSound);
	IL_05ad: ldloc.1
	IL_05ae: ldfld class GameSounds GamePlayer::SoundObjects
	IL_05b3: ldfld class RandomSoundPlay GameSounds::EnemyDialog
	IL_05b8: ldarg.0
	IL_05b9: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_05be: ldfld class Enemy InGameEnemy::Model
	IL_05c3: ldfld class EnemySpecial[] Enemy::Specials
	IL_05c8: ldarg.0
	IL_05c9: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_05ce: ldelem.ref
	IL_05cf: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioClip EnemySpecial::DialogSound
	IL_05d4: callvirt instance void RandomSoundPlay::PlaySound(class [UnityEngine.AudioModule]UnityEngine.AudioClip)

	// 				gamePlayer.StartCoroutine(CardAnimations.RepeatedPulses(enemy.gameObject, 1.15f, 0.25f, 5, skippable: true));
	IL_05d9: ldloc.1
	IL_05da: ldarg.0
	IL_05db: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_05e0: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_05e5: ldc.r4 1.15
	IL_05ea: ldc.r4 0.25
	IL_05ef: ldc.i4.5
	IL_05f0: ldc.i4.1
	IL_05f1: call class [netstandard]System.Collections.IEnumerator CardAnimations::RepeatedPulses(class [UnityEngine.CoreModule]UnityEngine.GameObject, float32, float32, int32, bool)
	IL_05f6: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_05fb: pop
	// 				if (enemy.Model.Specials[specialIndex].QuickAnimation)
	IL_05fc: ldarg.0
	IL_05fd: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0602: ldfld class Enemy InGameEnemy::Model
	IL_0607: ldfld class EnemySpecial[] Enemy::Specials
	IL_060c: ldarg.0
	IL_060d: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_0612: ldelem.ref
	IL_0613: ldfld bool EnemySpecial::QuickAnimation
	IL_0618: brfalse.s IL_068d

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayTextSkippable(gamePlayer.TextPrefabs.EnemyDialog, enemy.Model.Specials[specialIndex].InGameName, enemy.transform.position - new Vector3(0f, enemy.Graphics.Height / 1.5f, 0f)));
	IL_061a: ldloc.1
	IL_061b: ldloc.1
	IL_061c: ldloc.1
	IL_061d: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_0622: ldfld class AnimatedText TextObjects::EnemyDialog
	IL_0627: ldarg.0
	IL_0628: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_062d: ldfld class Enemy InGameEnemy::Model
	IL_0632: ldfld class EnemySpecial[] Enemy::Specials
	IL_0637: ldarg.0
	IL_0638: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_063d: ldelem.ref
	IL_063e: ldfld string EnemySpecial::InGameName
	IL_0643: ldarg.0
	IL_0644: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0649: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_064e: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_0653: ldc.r4 0.0
	IL_0658: ldarg.0
	IL_0659: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_065e: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_0663: callvirt instance float32 EnemyGraphics::get_Height()
	IL_0668: ldc.r4 1.5
	IL_066d: div
	IL_066e: ldc.r4 0.0
	IL_0673: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_0678: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_067d: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayTextSkippable(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_0682: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0687: pop
	// 					goto IL_0721;
	IL_0688: br IL_0721

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayDialog(enemy.Model.Specials[specialIndex].InGameName, enemy.transform.position - new Vector3(0f, enemy.Graphics.UnscaledHeight / 1.5f, 0f), enemy.Model.Specials[specialIndex].DialogDuration));
	IL_068d: ldarg.0
	IL_068e: ldloc.1
	IL_068f: ldloc.1
	IL_0690: ldarg.0
	IL_0691: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0696: ldfld class Enemy InGameEnemy::Model
	IL_069b: ldfld class EnemySpecial[] Enemy::Specials
	IL_06a0: ldarg.0
	IL_06a1: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_06a6: ldelem.ref
	IL_06a7: ldfld string EnemySpecial::InGameName
	IL_06ac: ldarg.0
	IL_06ad: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_06b2: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_06b7: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_06bc: ldc.r4 0.0
	IL_06c1: ldarg.0
	IL_06c2: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_06c7: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_06cc: callvirt instance float32 EnemyGraphics::get_UnscaledHeight()
	IL_06d1: ldc.r4 1.5
	IL_06d6: div
	IL_06d7: ldc.r4 0.0
	IL_06dc: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_06e1: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_06e6: ldarg.0
	IL_06e7: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_06ec: ldfld class Enemy InGameEnemy::Model
	IL_06f1: ldfld class EnemySpecial[] Enemy::Specials
	IL_06f6: ldarg.0
	IL_06f7: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_06fc: ldelem.ref
	IL_06fd: ldfld float32 EnemySpecial::DialogDuration
	IL_0702: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayDialog(string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_0707: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_070c: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 1;
	IL_0711: ldarg.0
	IL_0712: ldc.i4.1
	IL_0713: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_0718: ldc.i4.1
	IL_0719: ret

	// 		<>1__state = -1;
	IL_071a: ldarg.0
	IL_071b: ldc.i4.m1
	IL_071c: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'

	// 		if ((bool)gamePlayer.SoundObjects.EnemySpecial)
	IL_0721: ldloc.1
	IL_0722: ldfld class GameSounds GamePlayer::SoundObjects
	IL_0727: ldfld class RandomSoundPlay GameSounds::EnemySpecial
	IL_072c: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0731: brfalse IL_095d

	// 			if ((bool)enemy.Model.Specials[specialIndex].SoundEffect)
	IL_0736: ldarg.0
	IL_0737: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_073c: ldfld class Enemy InGameEnemy::Model
	IL_0741: ldfld class EnemySpecial[] Enemy::Specials
	IL_0746: ldarg.0
	IL_0747: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_074c: ldelem.ref
	IL_074d: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioClip EnemySpecial::SoundEffect
	IL_0752: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0757: brfalse.s IL_078a

	// 				gamePlayer.SoundObjects.EnemySpecial.PlaySound(enemy.Model.Specials[specialIndex].SoundEffect);
	IL_0759: ldloc.1
	IL_075a: ldfld class GameSounds GamePlayer::SoundObjects
	IL_075f: ldfld class RandomSoundPlay GameSounds::EnemySpecial
	IL_0764: ldarg.0
	IL_0765: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_076a: ldfld class Enemy InGameEnemy::Model
	IL_076f: ldfld class EnemySpecial[] Enemy::Specials
	IL_0774: ldarg.0
	IL_0775: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_077a: ldelem.ref
	IL_077b: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioClip EnemySpecial::SoundEffect
	IL_0780: callvirt instance void RandomSoundPlay::PlaySound(class [UnityEngine.AudioModule]UnityEngine.AudioClip)
	// 			else if (enemy.Model.Specials[specialIndex].Animation != EnemySpecialAnimation.None)
	IL_0785: br IL_095d

	IL_078a: ldarg.0
	IL_078b: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0790: ldfld class Enemy InGameEnemy::Model
	IL_0795: ldfld class EnemySpecial[] Enemy::Specials
	IL_079a: ldarg.0
	IL_079b: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_07a0: ldelem.ref
	IL_07a1: ldfld valuetype EnemySpecialAnimation EnemySpecial::Animation
	IL_07a6: ldc.i4.4
	IL_07a7: beq IL_095d

	// 				gamePlayer.SoundObjects.EnemySpecial.PlaySound();
	IL_07ac: ldloc.1
	IL_07ad: ldfld class GameSounds GamePlayer::SoundObjects
	IL_07b2: ldfld class RandomSoundPlay GameSounds::EnemySpecial
	IL_07b7: callvirt instance void RandomSoundPlay::PlaySound()
	// 		goto IL_095d;
	IL_07bc: br IL_095d

	// 			if ((bool)gamePlayer.TextPrefabs.EnemySpecial)
	IL_07c1: ldloc.1
	IL_07c2: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_07c7: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_07cc: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_07d1: brfalse IL_095d

	// 				if (enemy.Model.Specials[specialIndex].QuickAnimation)
	IL_07d6: ldarg.0
	IL_07d7: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_07dc: ldfld class Enemy InGameEnemy::Model
	IL_07e1: ldfld class EnemySpecial[] Enemy::Specials
	IL_07e6: ldarg.0
	IL_07e7: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_07ec: ldelem.ref
	IL_07ed: ldfld bool EnemySpecial::QuickAnimation
	IL_07f2: brfalse.s IL_0867

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, enemy.Model.Specials[specialIndex].InGameName, enemy.transform.position - new Vector3(0f, enemy.Graphics.Height / 1.5f, 0f)));
	IL_07f4: ldloc.1
	IL_07f5: ldloc.1
	IL_07f6: ldloc.1
	IL_07f7: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_07fc: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_0801: ldarg.0
	IL_0802: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0807: ldfld class Enemy InGameEnemy::Model
	IL_080c: ldfld class EnemySpecial[] Enemy::Specials
	IL_0811: ldarg.0
	IL_0812: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_0817: ldelem.ref
	IL_0818: ldfld string EnemySpecial::InGameName
	IL_081d: ldarg.0
	IL_081e: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0823: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_0828: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_082d: ldc.r4 0.0
	IL_0832: ldarg.0
	IL_0833: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0838: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_083d: callvirt instance float32 EnemyGraphics::get_Height()
	IL_0842: ldc.r4 1.5
	IL_0847: div
	IL_0848: ldc.r4 0.0
	IL_084d: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_0852: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_0857: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_085c: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0861: pop
	// 					goto IL_08ea;
	IL_0862: br IL_08ea

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, enemy.Model.Specials[specialIndex].InGameName, enemy.transform.position - new Vector3(0f, enemy.Graphics.Height / 1.5f, 0f)));
	IL_0867: ldarg.0
	IL_0868: ldloc.1
	IL_0869: ldloc.1
	IL_086a: ldloc.1
	IL_086b: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_0870: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_0875: ldarg.0
	IL_0876: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_087b: ldfld class Enemy InGameEnemy::Model
	IL_0880: ldfld class EnemySpecial[] Enemy::Specials
	IL_0885: ldarg.0
	IL_0886: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_088b: ldelem.ref
	IL_088c: ldfld string EnemySpecial::InGameName
	IL_0891: ldarg.0
	IL_0892: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0897: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_089c: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_08a1: ldc.r4 0.0
	IL_08a6: ldarg.0
	IL_08a7: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_08ac: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_08b1: callvirt instance float32 EnemyGraphics::get_Height()
	IL_08b6: ldc.r4 1.5
	IL_08bb: div
	IL_08bc: ldc.r4 0.0
	IL_08c1: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_08c6: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_08cb: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_08d0: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_08d5: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 2;
	IL_08da: ldarg.0
	IL_08db: ldc.i4.2
	IL_08dc: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_08e1: ldc.i4.1
	IL_08e2: ret

	// 		<>1__state = -1;
	IL_08e3: ldarg.0
	IL_08e4: ldc.i4.m1
	IL_08e5: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'

	// 		if ((bool)gamePlayer.SoundObjects.EnemySpecial)
	IL_08ea: ldloc.1
	IL_08eb: ldfld class GameSounds GamePlayer::SoundObjects
	IL_08f0: ldfld class RandomSoundPlay GameSounds::EnemySpecial
	IL_08f5: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_08fa: brfalse.s IL_095d

	// 			if ((bool)enemy.Model.Specials[specialIndex].SoundEffect)
	IL_08fc: ldarg.0
	IL_08fd: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0902: ldfld class Enemy InGameEnemy::Model
	IL_0907: ldfld class EnemySpecial[] Enemy::Specials
	IL_090c: ldarg.0
	IL_090d: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_0912: ldelem.ref
	IL_0913: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioClip EnemySpecial::SoundEffect
	IL_0918: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_091d: brfalse.s IL_094d

	// 				gamePlayer.SoundObjects.EnemySpecial.PlaySound(enemy.Model.Specials[specialIndex].SoundEffect);
	IL_091f: ldloc.1
	IL_0920: ldfld class GameSounds GamePlayer::SoundObjects
	IL_0925: ldfld class RandomSoundPlay GameSounds::EnemySpecial
	IL_092a: ldarg.0
	IL_092b: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0930: ldfld class Enemy InGameEnemy::Model
	IL_0935: ldfld class EnemySpecial[] Enemy::Specials
	IL_093a: ldarg.0
	IL_093b: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_0940: ldelem.ref
	IL_0941: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioClip EnemySpecial::SoundEffect
	IL_0946: callvirt instance void RandomSoundPlay::PlaySound(class [UnityEngine.AudioModule]UnityEngine.AudioClip)
	// 				gamePlayer.SoundObjects.EnemySpecial.PlaySound();
	IL_094b: br.s IL_095d

	IL_094d: ldloc.1
	IL_094e: ldfld class GameSounds GamePlayer::SoundObjects
	IL_0953: ldfld class RandomSoundPlay GameSounds::EnemySpecial
	IL_0958: callvirt instance void RandomSoundPlay::PlaySound()

	// 		if (<enemyIndex>5__5 < gamePlayer.CurrentRoom.CurrentEnemies.Count && <enemyIndex>5__5 >= 0)
	IL_095d: ldarg.0
	IL_095e: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_0963: ldloc.1
	IL_0964: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0969: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_096e: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_0973: bge IL_0c1d

	IL_0978: ldarg.0
	IL_0979: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_097e: ldc.i4.0
	IL_097f: blt IL_0c1d

	// 			switch (enemy.Specials[specialIndex].Animation)
	IL_0984: ldarg.0
	IL_0985: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_098a: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_098f: ldarg.0
	IL_0990: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_0995: ldelem.ref
	IL_0996: ldfld valuetype EnemySpecialAnimation EnemySpecial::Animation
	IL_099b: stloc.3
	// (no C# code)
	IL_099c: ldloc.3
	IL_099d: switch (IL_09b7, IL_0aa3, IL_0ae6, IL_0b22)

	// 				enemy.Graphics.attacking = true;
	IL_09b2: br IL_0c1d

	IL_09b7: ldarg.0
	IL_09b8: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_09bd: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_09c2: ldc.i4.1
	IL_09c3: stfld bool EnemyGraphics::attacking
	// 				if (enemy.transform.position != gamePlayer.CalculateEnemyPos(<enemyIndex>5__5) - new Vector3(0f, 1f, 0f))
	IL_09c8: ldarg.0
	IL_09c9: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_09ce: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_09d3: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_09d8: ldloc.1
	IL_09d9: ldarg.0
	IL_09da: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_09df: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_09e4: ldc.r4 0.0
	IL_09e9: ldc.r4 1
	IL_09ee: ldc.r4 0.0
	IL_09f3: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_09f8: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_09fd: call bool [UnityEngine.CoreModule]UnityEngine.Vector3::op_Inequality(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_0a02: brfalse.s IL_0a60

	// 					<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(enemy.gameObject, gamePlayer.CalculateEnemyPos(<enemyIndex>5__5) - new Vector3(0f, 1f, 0f), gamePlayer.CardTravellingTime));
	IL_0a04: ldarg.0
	IL_0a05: ldloc.1
	IL_0a06: ldarg.0
	IL_0a07: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0a0c: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_0a11: ldloc.1
	IL_0a12: ldarg.0
	IL_0a13: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_0a18: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_0a1d: ldc.r4 0.0
	IL_0a22: ldc.r4 1
	IL_0a27: ldc.r4 0.0
	IL_0a2c: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_0a31: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_0a36: ldloc.1
	IL_0a37: ldfld float32 GamePlayer::CardTravellingTime
	IL_0a3c: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_0a41: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0a46: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 					<>1__state = 3;
	IL_0a4b: ldarg.0
	IL_0a4c: ldc.i4.3
	IL_0a4d: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 					return true;
	IL_0a52: ldc.i4.1
	IL_0a53: ret

	// 		<>1__state = -1;
	IL_0a54: ldarg.0
	IL_0a55: ldc.i4.m1
	IL_0a56: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_0c1d;
	IL_0a5b: br IL_0c1d

	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.BackAndForth(enemy.gameObject, gamePlayer.CalculateEnemyPos(<enemyIndex>5__5), gamePlayer.CardTravellingTime));
	IL_0a60: ldarg.0
	IL_0a61: ldloc.1
	IL_0a62: ldarg.0
	IL_0a63: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0a68: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_0a6d: ldloc.1
	IL_0a6e: ldarg.0
	IL_0a6f: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_0a74: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_0a79: ldloc.1
	IL_0a7a: ldfld float32 GamePlayer::CardTravellingTime
	IL_0a7f: call class [netstandard]System.Collections.IEnumerator CardAnimations::BackAndForth(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_0a84: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0a89: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 4;
	IL_0a8e: ldarg.0
	IL_0a8f: ldc.i4.4
	IL_0a90: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_0a95: ldc.i4.1
	IL_0a96: ret

	// 		<>1__state = -1;
	IL_0a97: ldarg.0
	IL_0a98: ldc.i4.m1
	IL_0a99: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_0c1d;
	IL_0a9e: br IL_0c1d

	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.BackAndForth(enemy.gameObject, gamePlayer.CalculateEnemyPos(<enemyIndex>5__5), gamePlayer.CardTravellingTime));
	IL_0aa3: ldarg.0
	IL_0aa4: ldloc.1
	IL_0aa5: ldarg.0
	IL_0aa6: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0aab: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_0ab0: ldloc.1
	IL_0ab1: ldarg.0
	IL_0ab2: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_0ab7: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_0abc: ldloc.1
	IL_0abd: ldfld float32 GamePlayer::CardTravellingTime
	IL_0ac2: call class [netstandard]System.Collections.IEnumerator CardAnimations::BackAndForth(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_0ac7: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0acc: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 5;
	IL_0ad1: ldarg.0
	IL_0ad2: ldc.i4.5
	IL_0ad3: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_0ad8: ldc.i4.1
	IL_0ad9: ret

	// 		<>1__state = -1;
	IL_0ada: ldarg.0
	IL_0adb: ldc.i4.m1
	IL_0adc: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_0c1d;
	IL_0ae1: br IL_0c1d

	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.Pulse(enemy.gameObject, 1.5f, gamePlayer.CardTravellingTime));
	IL_0ae6: ldarg.0
	IL_0ae7: ldloc.1
	IL_0ae8: ldarg.0
	IL_0ae9: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0aee: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_0af3: ldc.r4 1.5
	IL_0af8: ldloc.1
	IL_0af9: ldfld float32 GamePlayer::CardTravellingTime
	IL_0afe: call class [netstandard]System.Collections.IEnumerator CardAnimations::Pulse(class [UnityEngine.CoreModule]UnityEngine.GameObject, float32, float32)
	IL_0b03: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0b08: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 6;
	IL_0b0d: ldarg.0
	IL_0b0e: ldc.i4.6
	IL_0b0f: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_0b14: ldc.i4.1
	IL_0b15: ret

	// 		<>1__state = -1;
	IL_0b16: ldarg.0
	IL_0b17: ldc.i4.m1
	IL_0b18: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_0c1d;
	IL_0b1d: br IL_0c1d

	// 				if ((bool)gamePlayer.currentProj)
	IL_0b22: ldloc.1
	IL_0b23: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_0b28: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0b2d: brfalse.s IL_0b44

	// 					gamePlayer.currentProj.GetComponent<Animator>().SetTrigger("Pass");
	IL_0b2f: ldloc.1
	IL_0b30: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_0b35: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.GameObject::GetComponent<class [UnityEngine.AnimationModule]UnityEngine.Animator>()
	IL_0b3a: ldstr "Pass"
	IL_0b3f: callvirt instance void [UnityEngine.AnimationModule]UnityEngine.Animator::SetTrigger(string)

	// 				gamePlayer.currentProj = Object.Instantiate(gamePlayer.ProjectilePrefab);
	IL_0b44: ldloc.1
	IL_0b45: ldloc.1
	IL_0b46: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::ProjectilePrefab
	IL_0b4b: call !!0 [UnityEngine.CoreModule]UnityEngine.Object::Instantiate<class [UnityEngine.CoreModule]UnityEngine.GameObject>(!!0)
	IL_0b50: stfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	// 				gamePlayer.currentProj.transform.position = enemy.transform.position;
	IL_0b55: ldloc.1
	IL_0b56: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_0b5b: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.GameObject::get_transform()
	IL_0b60: ldarg.0
	IL_0b61: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0b66: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_0b6b: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_0b70: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 				if ((bool)enemy.Specials[specialIndex].ProjectileSprite)
	IL_0b75: ldarg.0
	IL_0b76: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0b7b: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_0b80: ldarg.0
	IL_0b81: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_0b86: ldelem.ref
	IL_0b87: ldfld class [UnityEngine.CoreModule]UnityEngine.Sprite EnemySpecial::ProjectileSprite
	IL_0b8c: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0b91: brfalse.s IL_0bba

	// 					gamePlayer.currentProj.GetComponentInChildren<Image>().sprite = enemy.Specials[specialIndex].ProjectileSprite;
	IL_0b93: ldloc.1
	IL_0b94: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_0b99: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.GameObject::GetComponentInChildren<class [UnityEngine.UI]UnityEngine.UI.Image>()
	IL_0b9e: ldarg.0
	IL_0b9f: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0ba4: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_0ba9: ldarg.0
	IL_0baa: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_0baf: ldelem.ref
	IL_0bb0: ldfld class [UnityEngine.CoreModule]UnityEngine.Sprite EnemySpecial::ProjectileSprite
	IL_0bb5: callvirt instance void [UnityEngine.UI]UnityEngine.UI.Image::set_sprite(class [UnityEngine.CoreModule]UnityEngine.Sprite)

	// 				gamePlayer.currentProj.GetComponent<Animator>().SetBool("Rotating", enemy.Specials[specialIndex].RotatingProjectile);
	IL_0bba: ldloc.1
	IL_0bbb: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_0bc0: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.GameObject::GetComponent<class [UnityEngine.AnimationModule]UnityEngine.Animator>()
	IL_0bc5: ldstr "Rotating"
	IL_0bca: ldarg.0
	IL_0bcb: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0bd0: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_0bd5: ldarg.0
	IL_0bd6: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_0bdb: ldelem.ref
	IL_0bdc: ldfld bool EnemySpecial::RotatingProjectile
	IL_0be1: callvirt instance void [UnityEngine.AnimationModule]UnityEngine.Animator::SetBool(string, bool)
	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.Pulse(enemy.gameObject, 1.5f, gamePlayer.CardTravellingTime));
	IL_0be6: ldarg.0
	IL_0be7: ldloc.1
	IL_0be8: ldarg.0
	IL_0be9: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0bee: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_0bf3: ldc.r4 1.5
	IL_0bf8: ldloc.1
	IL_0bf9: ldfld float32 GamePlayer::CardTravellingTime
	IL_0bfe: call class [netstandard]System.Collections.IEnumerator CardAnimations::Pulse(class [UnityEngine.CoreModule]UnityEngine.GameObject, float32, float32)
	IL_0c03: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0c08: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 7;
	IL_0c0d: ldarg.0
	IL_0c0e: ldc.i4.7
	IL_0c0f: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_0c14: ldc.i4.1
	IL_0c15: ret

	// 		<>1__state = -1;
	IL_0c16: ldarg.0
	IL_0c17: ldc.i4.m1
	IL_0c18: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'

	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.AddLootFromEnemy(enemy.Model.Specials[specialIndex].UnlockedLoot, enemy.Model.Specials[specialIndex].UpgradeMessage));
	IL_0c1d: ldarg.0
	IL_0c1e: ldloc.1
	IL_0c1f: ldloc.1
	IL_0c20: ldarg.0
	IL_0c21: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0c26: ldfld class Enemy InGameEnemy::Model
	IL_0c2b: ldfld class EnemySpecial[] Enemy::Specials
	IL_0c30: ldarg.0
	IL_0c31: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_0c36: ldelem.ref
	IL_0c37: ldfld class LootPack[] EnemySpecial::UnlockedLoot
	IL_0c3c: ldarg.0
	IL_0c3d: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0c42: ldfld class Enemy InGameEnemy::Model
	IL_0c47: ldfld class EnemySpecial[] Enemy::Specials
	IL_0c4c: ldarg.0
	IL_0c4d: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_0c52: ldelem.ref
	IL_0c53: ldfld string EnemySpecial::UpgradeMessage
	IL_0c58: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::AddLootFromEnemy(class LootPack[], string)
	IL_0c5d: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0c62: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 		<>1__state = 8;
	IL_0c67: ldarg.0
	IL_0c68: ldc.i4.8
	IL_0c69: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		return true;
	IL_0c6e: ldc.i4.1
	IL_0c6f: ret

	// 		<>1__state = -1;
	IL_0c70: ldarg.0
	IL_0c71: ldc.i4.m1
	IL_0c72: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.AddInRunLoot(<normalLoot>5__10.ToArray(), enemy.Model.Specials[specialIndex].RuleForInRunLoot, enemy.Model.Specials[specialIndex].RandomInRunAmt));
	IL_0c77: ldarg.0
	IL_0c78: ldloc.1
	IL_0c79: ldloc.1
	IL_0c7a: ldarg.0
	IL_0c7b: ldfld class [netstandard]System.Collections.Generic.List`1<class InRunLoot> GamePlayer/'<ActivateEnemySpecial>d__204'::'<normalLoot>5__10'
	IL_0c80: callvirt instance !0[] class [netstandard]System.Collections.Generic.List`1<class InRunLoot>::ToArray()
	IL_0c85: ldarg.0
	IL_0c86: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0c8b: ldfld class Enemy InGameEnemy::Model
	IL_0c90: ldfld class EnemySpecial[] Enemy::Specials
	IL_0c95: ldarg.0
	IL_0c96: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_0c9b: ldelem.ref
	IL_0c9c: ldfld valuetype LootRule EnemySpecial::RuleForInRunLoot
	IL_0ca1: ldarg.0
	IL_0ca2: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0ca7: ldfld class Enemy InGameEnemy::Model
	IL_0cac: ldfld class EnemySpecial[] Enemy::Specials
	IL_0cb1: ldarg.0
	IL_0cb2: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_0cb7: ldelem.ref
	IL_0cb8: ldfld int32 EnemySpecial::RandomInRunAmt
	IL_0cbd: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::AddInRunLoot(class InRunLoot[], valuetype LootRule, int32)
	IL_0cc2: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0cc7: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 		<>1__state = 9;
	IL_0ccc: ldarg.0
	IL_0ccd: ldc.i4.s 9
	IL_0ccf: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		return true;
	IL_0cd4: ldc.i4.1
	IL_0cd5: ret

	// 		<>1__state = -1;
	IL_0cd6: ldarg.0
	IL_0cd7: ldc.i4.m1
	IL_0cd8: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		if (enemy.Model.Specials[specialIndex].HighlightEndturn)
	IL_0cdd: ldarg.0
	IL_0cde: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0ce3: ldfld class Enemy InGameEnemy::Model
	IL_0ce8: ldfld class EnemySpecial[] Enemy::Specials
	IL_0ced: ldarg.0
	IL_0cee: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_0cf3: ldelem.ref
	IL_0cf4: ldfld bool EnemySpecial::HighlightEndturn
	IL_0cf9: brfalse.s IL_0d02

	// 			gamePlayer.highlightFromEnemy = true;
	IL_0cfb: ldloc.1
	IL_0cfc: ldc.i4.1
	IL_0cfd: stfld bool GamePlayer::highlightFromEnemy

	// 		if (enemy.Model.Specials[specialIndex].Distance != 0 && (enemy.Model.Specials[specialIndex].TargetIncludesSelf || enemy.Model.Specials[specialIndex].Targets == EnemySpecialTarget.Self))
	IL_0d02: ldarg.0
	IL_0d03: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0d08: ldfld class Enemy InGameEnemy::Model
	IL_0d0d: ldfld class EnemySpecial[] Enemy::Specials
	IL_0d12: ldarg.0
	IL_0d13: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_0d18: ldelem.ref
	IL_0d19: ldfld int32 EnemySpecial::Distance
	IL_0d1e: brfalse IL_0da7

	IL_0d23: ldarg.0
	IL_0d24: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0d29: ldfld class Enemy InGameEnemy::Model
	IL_0d2e: ldfld class EnemySpecial[] Enemy::Specials
	IL_0d33: ldarg.0
	IL_0d34: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_0d39: ldelem.ref
	IL_0d3a: ldfld bool EnemySpecial::TargetIncludesSelf
	IL_0d3f: brtrue.s IL_0d5f

	// 			enemy.RangeStunned += enemy.Model.Specials[specialIndex].Distance;
	IL_0d41: ldarg.0
	IL_0d42: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0d47: ldfld class Enemy InGameEnemy::Model
	IL_0d4c: ldfld class EnemySpecial[] Enemy::Specials
	IL_0d51: ldarg.0
	IL_0d52: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_0d57: ldelem.ref
	IL_0d58: ldfld valuetype EnemySpecialTarget EnemySpecial::Targets
	IL_0d5d: brtrue.s IL_0da7

	IL_0d5f: ldarg.0
	IL_0d60: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0d65: dup
	IL_0d66: ldfld int32 InGameEnemy::RangeStunned
	IL_0d6b: ldarg.0
	IL_0d6c: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0d71: ldfld class Enemy InGameEnemy::Model
	IL_0d76: ldfld class EnemySpecial[] Enemy::Specials
	IL_0d7b: ldarg.0
	IL_0d7c: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_0d81: ldelem.ref
	IL_0d82: ldfld int32 EnemySpecial::Distance
	IL_0d87: add
	IL_0d88: stfld int32 InGameEnemy::RangeStunned
	// 			if (enemy.RangeStunned < 0)
	IL_0d8d: ldarg.0
	IL_0d8e: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0d93: ldfld int32 InGameEnemy::RangeStunned
	IL_0d98: ldc.i4.0
	IL_0d99: bge.s IL_0da7

	// 				enemy.RangeStunned = 0;
	IL_0d9b: ldarg.0
	IL_0d9c: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0da1: ldc.i4.0
	IL_0da2: stfld int32 InGameEnemy::RangeStunned

	// 		if (gamePlayer.CurrentSelfEffects.Count > 0)
	IL_0da7: ldloc.1
	IL_0da8: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_0dad: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_0db2: ldc.i4.0
	IL_0db3: ble IL_0e46

	// 			for (int num7 = 0; num7 < gamePlayer.CurrentSelfEffects.Count; num7++)
	IL_0db8: ldc.i4.0
	IL_0db9: stloc.s 4
	// 				if (gamePlayer.CurrentSelfEffects[num7].DurationType == SelfEffectDurationTypes.Hits)
	IL_0dbb: br.s IL_0e34
	// loop start (head: IL_0e34)
		IL_0dbd: ldloc.1
		IL_0dbe: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_0dc3: ldloc.s 4
		IL_0dc5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_0dca: ldfld valuetype SelfEffectDurationTypes SelfEffect::DurationType
		IL_0dcf: ldc.i4.1
		IL_0dd0: bne.un.s IL_0e2e

		// 					gamePlayer.CurrentSelfEffects[num7].Duration--;
		IL_0dd2: ldloc.1
		IL_0dd3: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_0dd8: ldloc.s 4
		IL_0dda: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_0ddf: dup
		IL_0de0: ldfld int32 SelfEffect::Duration
		IL_0de5: ldc.i4.1
		IL_0de6: sub
		IL_0de7: stfld int32 SelfEffect::Duration
		// 					if ((bool)gamePlayer.CurrentSelfEffects[num7].AssociatedFeedback)
		IL_0dec: ldloc.1
		IL_0ded: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_0df2: ldloc.s 4
		IL_0df4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_0df9: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_0dfe: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_0e03: brfalse.s IL_0e2e

		// 						gamePlayer.CurrentSelfEffects[num7].AssociatedFeedback.UpdateDuration(gamePlayer.CurrentSelfEffects[num7].Duration);
		IL_0e05: ldloc.1
		IL_0e06: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_0e0b: ldloc.s 4
		IL_0e0d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_0e12: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_0e17: ldloc.1
		IL_0e18: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_0e1d: ldloc.s 4
		IL_0e1f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_0e24: ldfld int32 SelfEffect::Duration
		IL_0e29: callvirt instance void SpecialEffectsGraphics::UpdateDuration(int32)

		// 			for (int num7 = 0; num7 < gamePlayer.CurrentSelfEffects.Count; num7++)
		IL_0e2e: ldloc.s 4
		IL_0e30: ldc.i4.1
		IL_0e31: add
		IL_0e32: stloc.s 4

		// 			for (int num7 = 0; num7 < gamePlayer.CurrentSelfEffects.Count; num7++)
		IL_0e34: ldloc.s 4
		IL_0e36: ldloc.1
		IL_0e37: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_0e3c: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
		IL_0e41: blt IL_0dbd
	// end loop

	// 		if (gamePlayer.CurrentSelfEffects.Count > 0 && enemy.Model.Specials[specialIndex].Trigger != SpecialTriggerings.OnDeath)
	IL_0e46: ldloc.1
	IL_0e47: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_0e4c: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_0e51: ldc.i4.0
	IL_0e52: ble IL_1c2d

	IL_0e57: ldarg.0
	IL_0e58: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_0e5d: ldfld class Enemy InGameEnemy::Model
	IL_0e62: ldfld class EnemySpecial[] Enemy::Specials
	IL_0e67: ldarg.0
	IL_0e68: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_0e6d: ldelem.ref
	IL_0e6e: ldfld valuetype SpecialTriggerings EnemySpecial::Trigger
	IL_0e73: brfalse IL_1c2d

	// 			<totalDmg>5__13 = 0;
	IL_0e78: ldarg.0
	IL_0e79: ldc.i4.0
	IL_0e7a: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	// 			<dmgSources>5__14 = "";
	IL_0e7f: ldarg.0
	IL_0e80: ldstr ""
	IL_0e85: stfld string GamePlayer/'<ActivateEnemySpecial>d__204'::'<dmgSources>5__14'
	// 			bool flag2 = false;
	IL_0e8a: ldc.i4.0
	IL_0e8b: stloc.s 5
	// 			for (int num8 = 0; num8 < gamePlayer.CurrentSelfEffects.Count; num8++)
	IL_0e8d: ldc.i4.0
	IL_0e8e: stloc.s 6
	// 				if ((enemy.Model.Specials[specialIndex].Ranged || enemy.Model.Specials[specialIndex].NoContact) && !gamePlayer.CurrentSelfEffects[num8].RangedDmgOnContact)
	IL_0e90: br IL_1041
	// loop start (head: IL_1041)
		IL_0e95: ldarg.0
		IL_0e96: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_0e9b: ldfld class Enemy InGameEnemy::Model
		IL_0ea0: ldfld class EnemySpecial[] Enemy::Specials
		IL_0ea5: ldarg.0
		IL_0ea6: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_0eab: ldelem.ref
		IL_0eac: ldfld bool EnemySpecial::Ranged
		IL_0eb1: brtrue.s IL_0ed1

		IL_0eb3: ldarg.0
		IL_0eb4: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_0eb9: ldfld class Enemy InGameEnemy::Model
		IL_0ebe: ldfld class EnemySpecial[] Enemy::Specials
		IL_0ec3: ldarg.0
		IL_0ec4: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_0ec9: ldelem.ref
		IL_0eca: ldfld bool EnemySpecial::NoContact
		IL_0ecf: brfalse.s IL_0ee8

		// 				if (gamePlayer.CurrentSelfEffects[num8].DamageOnContact > 0)
		IL_0ed1: ldloc.1
		IL_0ed2: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_0ed7: ldloc.s 6
		IL_0ed9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_0ede: ldfld bool SelfEffect::RangedDmgOnContact
		IL_0ee3: brfalse IL_103b

		IL_0ee8: ldloc.1
		IL_0ee9: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_0eee: ldloc.s 6
		IL_0ef0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_0ef5: ldfld int32 SelfEffect::DamageOnContact
		IL_0efa: ldc.i4.0
		IL_0efb: ble IL_101c

		// 					if ((bool)gamePlayer.CurrentSelfEffects[num8].AssociatedFeedback)
		IL_0f00: ldloc.1
		IL_0f01: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_0f06: ldloc.s 6
		IL_0f08: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_0f0d: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_0f12: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_0f17: brfalse.s IL_0f30

		// 						gamePlayer.CurrentSelfEffects[num8].AssociatedFeedback.Highlight();
		IL_0f19: ldloc.1
		IL_0f1a: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_0f1f: ldloc.s 6
		IL_0f21: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_0f26: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_0f2b: callvirt instance void SpecialEffectsGraphics::Highlight()

		// 					if (<dmgSources>5__14 == "")
		IL_0f30: ldarg.0
		IL_0f31: ldfld string GamePlayer/'<ActivateEnemySpecial>d__204'::'<dmgSources>5__14'
		IL_0f36: ldstr ""
		IL_0f3b: call bool [netstandard]System.String::op_Equality(string, string)
		IL_0f40: brfalse.s IL_0f67

		// 						<dmgSources>5__14 += gamePlayer.CurrentSelfEffects[num8].InGameName;
		IL_0f42: ldarg.0
		IL_0f43: ldarg.0
		IL_0f44: ldfld string GamePlayer/'<ActivateEnemySpecial>d__204'::'<dmgSources>5__14'
		IL_0f49: ldloc.1
		IL_0f4a: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_0f4f: ldloc.s 6
		IL_0f51: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_0f56: ldfld string SelfEffect::InGameName
		IL_0f5b: call string [netstandard]System.String::Concat(string, string)
		IL_0f60: stfld string GamePlayer/'<ActivateEnemySpecial>d__204'::'<dmgSources>5__14'
		// 						<dmgSources>5__14 = <dmgSources>5__14 + "\n" + gamePlayer.CurrentSelfEffects[num8].InGameName;
		IL_0f65: br.s IL_0f8f

		IL_0f67: ldarg.0
		IL_0f68: ldarg.0
		IL_0f69: ldfld string GamePlayer/'<ActivateEnemySpecial>d__204'::'<dmgSources>5__14'
		IL_0f6e: ldstr "\n"
		IL_0f73: ldloc.1
		IL_0f74: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_0f79: ldloc.s 6
		IL_0f7b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_0f80: ldfld string SelfEffect::InGameName
		IL_0f85: call string [netstandard]System.String::Concat(string, string, string)
		IL_0f8a: stfld string GamePlayer/'<ActivateEnemySpecial>d__204'::'<dmgSources>5__14'

		// 					if ((bool)gamePlayer.CurrentSelfEffects[num8].DamageOnContactSound && !flag2)
		IL_0f8f: ldloc.1
		IL_0f90: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_0f95: ldloc.s 6
		IL_0f97: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_0f9c: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioClip SelfEffect::DamageOnContactSound
		IL_0fa1: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_0fa6: brfalse.s IL_0fd1

		IL_0fa8: ldloc.s 5
		IL_0faa: brtrue.s IL_0fd1

		// 						gamePlayer.SoundObjects.UseCard.PlaySound(gamePlayer.CurrentSelfEffects[num8].DamageOnContactSound);
		IL_0fac: ldloc.1
		IL_0fad: ldfld class GameSounds GamePlayer::SoundObjects
		IL_0fb2: ldfld class RandomSoundPlay GameSounds::UseCard
		IL_0fb7: ldloc.1
		IL_0fb8: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_0fbd: ldloc.s 6
		IL_0fbf: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_0fc4: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioClip SelfEffect::DamageOnContactSound
		IL_0fc9: callvirt instance void RandomSoundPlay::PlaySound(class [UnityEngine.AudioModule]UnityEngine.AudioClip)
		// 						flag2 = true;
		IL_0fce: ldc.i4.1
		IL_0fcf: stloc.s 5

		// 					if ((bool)gamePlayer.CurrentSelfEffects[num8].DamageOnContactParticles)
		IL_0fd1: ldloc.1
		IL_0fd2: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_0fd7: ldloc.s 6
		IL_0fd9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_0fde: ldfld class [UnityEngine.ParticleSystemModule]UnityEngine.ParticleSystem SelfEffect::DamageOnContactParticles
		IL_0fe3: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_0fe8: brfalse.s IL_101c

		// 						Object.Instantiate(gamePlayer.CurrentSelfEffects[num8].DamageOnContactParticles, enemy.Graphics.DamageFeedbackPos.position, Quaternion.identity);
		IL_0fea: ldloc.1
		IL_0feb: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_0ff0: ldloc.s 6
		IL_0ff2: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_0ff7: ldfld class [UnityEngine.ParticleSystemModule]UnityEngine.ParticleSystem SelfEffect::DamageOnContactParticles
		IL_0ffc: ldarg.0
		IL_0ffd: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_1002: ldfld class EnemyGraphics InGameEnemy::Graphics
		IL_1007: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform EnemyGraphics::get_DamageFeedbackPos()
		IL_100c: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
		IL_1011: call valuetype [UnityEngine.CoreModule]UnityEngine.Quaternion [UnityEngine.CoreModule]UnityEngine.Quaternion::get_identity()
		IL_1016: call !!0 [UnityEngine.CoreModule]UnityEngine.Object::Instantiate<class [UnityEngine.ParticleSystemModule]UnityEngine.ParticleSystem>(!!0, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Quaternion)
		IL_101b: pop

		// 				<totalDmg>5__13 += gamePlayer.CurrentSelfEffects[num8].DamageOnContact;
		IL_101c: ldarg.0
		IL_101d: ldarg.0
		IL_101e: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
		IL_1023: ldloc.1
		IL_1024: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1029: ldloc.s 6
		IL_102b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_1030: ldfld int32 SelfEffect::DamageOnContact
		IL_1035: add
		IL_1036: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'

		// 			for (int num8 = 0; num8 < gamePlayer.CurrentSelfEffects.Count; num8++)
		IL_103b: ldloc.s 6
		IL_103d: ldc.i4.1
		IL_103e: add
		IL_103f: stloc.s 6

		// 			for (int num8 = 0; num8 < gamePlayer.CurrentSelfEffects.Count; num8++)
		IL_1041: ldloc.s 6
		IL_1043: ldloc.1
		IL_1044: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1049: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
		IL_104e: blt IL_0e95
	// end loop

	// 			if (<totalDmg>5__13 > 0)
	IL_1053: ldarg.0
	IL_1054: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_1059: ldc.i4.0
	IL_105a: ble.s IL_1074

	// 				<totalDmg>5__13 += enemy.CurrentDamageSensitivity;
	IL_105c: ldarg.0
	IL_105d: ldarg.0
	IL_105e: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_1063: ldarg.0
	IL_1064: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1069: ldfld int32 InGameEnemy::CurrentDamageSensitivity
	IL_106e: add
	IL_106f: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'

	// 			if (<totalDmg>5__13 > enemy.CurrentArmor)
	IL_1074: ldarg.0
	IL_1075: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_107a: ldarg.0
	IL_107b: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1080: ldfld int32 InGameEnemy::CurrentArmor
	IL_1085: ble.s IL_10e3

	// 				int currentHP2 = enemy.CurrentHP;
	IL_1087: ldarg.0
	IL_1088: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_108d: ldfld int32 InGameEnemy::CurrentHP
	IL_1092: stloc.s 7
	// 				enemy.CurrentHP -= <totalDmg>5__13 - enemy.CurrentArmor;
	IL_1094: ldarg.0
	IL_1095: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_109a: dup
	IL_109b: ldfld int32 InGameEnemy::CurrentHP
	IL_10a0: ldarg.0
	IL_10a1: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_10a6: ldarg.0
	IL_10a7: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_10ac: ldfld int32 InGameEnemy::CurrentArmor
	IL_10b1: sub
	IL_10b2: sub
	IL_10b3: stfld int32 InGameEnemy::CurrentHP
	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.ApplyOnHealthChangeSpecials(enemy, currentHP2));
	IL_10b8: ldarg.0
	IL_10b9: ldloc.1
	IL_10ba: ldloc.1
	IL_10bb: ldarg.0
	IL_10bc: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_10c1: ldloc.s 7
	IL_10c3: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::ApplyOnHealthChangeSpecials(class InGameEnemy, int32)
	IL_10c8: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_10cd: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 10;
	IL_10d2: ldarg.0
	IL_10d3: ldc.i4.s 10
	IL_10d5: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_10da: ldc.i4.1
	IL_10db: ret

	// 		<>1__state = -1;
	IL_10dc: ldarg.0
	IL_10dd: ldc.i4.m1
	IL_10de: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'

	// 		if (enemy.CurrentHP < 0)
	IL_10e3: ldarg.0
	IL_10e4: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_10e9: ldfld int32 InGameEnemy::CurrentHP
	IL_10ee: ldc.i4.0
	IL_10ef: bge.s IL_10fd

	// 			enemy.CurrentHP = 0;
	IL_10f1: ldarg.0
	IL_10f2: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_10f7: ldc.i4.0
	IL_10f8: stfld int32 InGameEnemy::CurrentHP

	// 		if (<totalDmg>5__13 > 0)
	IL_10fd: ldarg.0
	IL_10fe: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_1103: ldc.i4.0
	IL_1104: ble IL_11fc

	// 			if ((bool)gamePlayer.TextPrefabs.PlayerDamageOnContact)
	IL_1109: ldloc.1
	IL_110a: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_110f: ldfld class AnimatedText TextObjects::PlayerDamageOnContact
	IL_1114: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1119: brfalse.s IL_1181

	// 				gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.PlayerDamageOnContact, <dmgSources>5__14, enemy.transform.position - new Vector3(0f, enemy.Graphics.Height, 0f) + Vector3.up * 0.6f));
	IL_111b: ldloc.1
	IL_111c: ldloc.1
	IL_111d: ldloc.1
	IL_111e: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_1123: ldfld class AnimatedText TextObjects::PlayerDamageOnContact
	IL_1128: ldarg.0
	IL_1129: ldfld string GamePlayer/'<ActivateEnemySpecial>d__204'::'<dmgSources>5__14'
	IL_112e: ldarg.0
	IL_112f: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1134: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_1139: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_113e: ldc.r4 0.0
	IL_1143: ldarg.0
	IL_1144: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1149: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_114e: callvirt instance float32 EnemyGraphics::get_Height()
	IL_1153: ldc.r4 0.0
	IL_1158: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_115d: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_1162: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_up()
	IL_1167: ldc.r4 0.6
	IL_116c: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Multiply(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_1171: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_1176: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_117b: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_1180: pop

	// 			gamePlayer.StartCoroutine(CardAnimations.Shake(enemy.gameObject, 0.3f, 0.02f, 0.3f));
	IL_1181: ldloc.1
	IL_1182: ldarg.0
	IL_1183: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1188: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_118d: ldc.r4 0.3
	IL_1192: ldc.r4 0.02
	IL_1197: ldc.r4 0.3
	IL_119c: call class [netstandard]System.Collections.IEnumerator CardAnimations::Shake(class [UnityEngine.CoreModule]UnityEngine.GameObject, float32, float32, float32)
	IL_11a1: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_11a6: pop
	// 			<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayEnemyHealthChangeFeedback((<totalDmg>5__13 - enemy.CurrentArmor > 0) ? (<totalDmg>5__13 - enemy.CurrentArmor) : 0, positive: false, enemy, null));
	IL_11a7: ldarg.0
	IL_11a8: ldloc.1
	IL_11a9: ldloc.1
	IL_11aa: ldarg.0
	IL_11ab: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_11b0: ldarg.0
	IL_11b1: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_11b6: ldfld int32 InGameEnemy::CurrentArmor
	IL_11bb: sub
	IL_11bc: ldc.i4.0
	IL_11bd: bgt.s IL_11c2

	IL_11bf: ldc.i4.0
	IL_11c0: br.s IL_11d4

	IL_11c2: ldarg.0
	IL_11c3: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_11c8: ldarg.0
	IL_11c9: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_11ce: ldfld int32 InGameEnemy::CurrentArmor
	IL_11d3: sub

	IL_11d4: ldc.i4.0
	IL_11d5: ldarg.0
	IL_11d6: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_11db: ldnull
	IL_11dc: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayEnemyHealthChangeFeedback(int32, bool, class InGameEnemy, class [UnityEngine.ParticleSystemModule]UnityEngine.ParticleSystem)
	IL_11e1: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_11e6: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 			<>1__state = 11;
	IL_11eb: ldarg.0
	IL_11ec: ldc.i4.s 11
	IL_11ee: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 			return true;
	IL_11f3: ldc.i4.1
	IL_11f4: ret

	// 		<>1__state = -1;
	IL_11f5: ldarg.0
	IL_11f6: ldc.i4.m1
	IL_11f7: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'

	// 		<reposition>5__15 = false;
	IL_11fc: ldarg.0
	IL_11fd: ldc.i4.0
	IL_11fe: stfld bool GamePlayer/'<ActivateEnemySpecial>d__204'::'<reposition>5__15'
	// 		if (enemy.CurrentHP == 0)
	IL_1203: ldarg.0
	IL_1204: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1209: ldfld int32 InGameEnemy::CurrentHP
	IL_120e: brtrue IL_15f0

	// 			if ((bool)gamePlayer.currentProj)
	IL_1213: ldloc.1
	IL_1214: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_1219: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_121e: brfalse.s IL_1235

	// 				gamePlayer.currentProj.GetComponent<Animator>().SetTrigger("Pass");
	IL_1220: ldloc.1
	IL_1221: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_1226: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.GameObject::GetComponent<class [UnityEngine.AnimationModule]UnityEngine.Animator>()
	IL_122b: ldstr "Pass"
	IL_1230: callvirt instance void [UnityEngine.AnimationModule]UnityEngine.Animator::SetTrigger(string)

	// 			<>2__current = gamePlayer.StartCoroutine(gamePlayer.ApplyOnDeathSpecials(enemy));
	IL_1235: ldarg.0
	IL_1236: ldloc.1
	IL_1237: ldloc.1
	IL_1238: ldarg.0
	IL_1239: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_123e: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::ApplyOnDeathSpecials(class InGameEnemy)
	IL_1243: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_1248: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 			<>1__state = 12;
	IL_124d: ldarg.0
	IL_124e: ldc.i4.s 12
	IL_1250: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 			return true;
	IL_1255: ldc.i4.1
	IL_1256: ret

	// 		<>1__state = -1;
	IL_1257: ldarg.0
	IL_1258: ldc.i4.m1
	IL_1259: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		<reposition>5__15 = true;
	IL_125e: ldarg.0
	IL_125f: ldc.i4.1
	IL_1260: stfld bool GamePlayer/'<ActivateEnemySpecial>d__204'::'<reposition>5__15'
	// 		if ((bool)enemy)
	IL_1265: ldarg.0
	IL_1266: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_126b: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1270: brfalse IL_157a

	// 			if (enemy.Model.OnDeathAddedStats != null && enemy.Model.OnDeathAddedStats.Length != 0)
	IL_1275: ldarg.0
	IL_1276: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_127b: ldfld class Enemy InGameEnemy::Model
	IL_1280: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
	IL_1285: brfalse IL_13bb

	IL_128a: ldarg.0
	IL_128b: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1290: ldfld class Enemy InGameEnemy::Model
	IL_1295: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
	IL_129a: ldlen
	IL_129b: brfalse IL_13bb

	// 				for (int l = 0; l < enemy.Model.OnDeathAddedStats.Length; l++)
	IL_12a0: ldc.i4.0
	IL_12a1: stloc.s 8
	// 					for (int m = 0; m < gamePlayer.Stats.Specials.Count; m++)
	IL_12a3: br IL_13a2
	// loop start (head: IL_13a2)
		IL_12a8: ldc.i4.0
		IL_12a9: stloc.s 9
		// 						if (gamePlayer.Stats.Specials[m].Model == enemy.Model.OnDeathAddedStats[l].Stat)
		IL_12ab: br IL_1385
		// loop start (head: IL_1385)
			IL_12b0: ldloc.1
			IL_12b1: ldfld class PlayerStats GamePlayer::Stats
			IL_12b6: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_12bb: ldloc.s 9
			IL_12bd: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_12c2: ldfld class SpecialStat InGameSpecialStat::Model
			IL_12c7: ldarg.0
			IL_12c8: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
			IL_12cd: ldfld class Enemy InGameEnemy::Model
			IL_12d2: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
			IL_12d7: ldloc.s 8
			IL_12d9: ldelem.ref
			IL_12da: ldfld class SpecialStat SpecialStatEffect::Stat
			IL_12df: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_12e4: brfalse IL_137f

			// 							gamePlayer.Stats.Specials[m].ChangeValue(enemy.Model.OnDeathAddedStats[l].Effect);
			IL_12e9: ldloc.1
			IL_12ea: ldfld class PlayerStats GamePlayer::Stats
			IL_12ef: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_12f4: ldloc.s 9
			IL_12f6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_12fb: ldarg.0
			IL_12fc: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
			IL_1301: ldfld class Enemy InGameEnemy::Model
			IL_1306: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
			IL_130b: ldloc.s 8
			IL_130d: ldelem.ref
			IL_130e: ldfld int32 SpecialStatEffect::Effect
			IL_1313: callvirt instance void InGameSpecialStat::ChangeValue(int32)
			// 							gamePlayer.StartCoroutine(gamePlayer.PlaySpecialStatChangeFeedback(enemy.Model.OnDeathAddedStats[l].Effect, positive: true, gamePlayer.Stats.Specials[m], enemy.transform.position - Vector3.up * gamePlayer.spaceBetweenXPandStats * (l + 1)));
			IL_1318: ldloc.1
			IL_1319: ldloc.1
			IL_131a: ldarg.0
			IL_131b: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
			IL_1320: ldfld class Enemy InGameEnemy::Model
			IL_1325: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
			IL_132a: ldloc.s 8
			IL_132c: ldelem.ref
			IL_132d: ldfld int32 SpecialStatEffect::Effect
			IL_1332: ldc.i4.1
			IL_1333: ldloc.1
			IL_1334: ldfld class PlayerStats GamePlayer::Stats
			IL_1339: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_133e: ldloc.s 9
			IL_1340: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_1345: ldarg.0
			IL_1346: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
			IL_134b: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
			IL_1350: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
			IL_1355: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_up()
			IL_135a: ldloc.1
			IL_135b: ldfld float32 GamePlayer::spaceBetweenXPandStats
			IL_1360: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Multiply(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
			IL_1365: ldloc.s 8
			IL_1367: ldc.i4.1
			IL_1368: add
			IL_1369: conv.r4
			IL_136a: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Multiply(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
			IL_136f: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
			IL_1374: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlaySpecialStatChangeFeedback(int32, bool, class InGameSpecialStat, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
			IL_1379: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
			IL_137e: pop

			// 					for (int m = 0; m < gamePlayer.Stats.Specials.Count; m++)
			IL_137f: ldloc.s 9
			IL_1381: ldc.i4.1
			IL_1382: add
			IL_1383: stloc.s 9

			// 					for (int m = 0; m < gamePlayer.Stats.Specials.Count; m++)
			IL_1385: ldloc.s 9
			IL_1387: ldloc.1
			IL_1388: ldfld class PlayerStats GamePlayer::Stats
			IL_138d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_1392: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
			IL_1397: blt IL_12b0
		// end loop

		// 				for (int l = 0; l < enemy.Model.OnDeathAddedStats.Length; l++)
		IL_139c: ldloc.s 8
		IL_139e: ldc.i4.1
		IL_139f: add
		IL_13a0: stloc.s 8

		// 				for (int l = 0; l < enemy.Model.OnDeathAddedStats.Length; l++)
		IL_13a2: ldloc.s 8
		IL_13a4: ldarg.0
		IL_13a5: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_13aa: ldfld class Enemy InGameEnemy::Model
		IL_13af: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
		IL_13b4: ldlen
		IL_13b5: conv.i4
		IL_13b6: blt IL_12a8
	// end loop

	// 			enemy.OnDeathHiddenVarEffects();
	IL_13bb: ldarg.0
	IL_13bc: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_13c1: callvirt instance void InGameEnemy::OnDeathHiddenVarEffects()
	// 			enemy.OnDeathAchievementUnlocks();
	IL_13c6: ldarg.0
	IL_13c7: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_13cc: callvirt instance void InGameEnemy::OnDeathAchievementUnlocks()
	// 			if (!enemy.HasGivenXP && gamePlayer.EnemiesGiveXP)
	IL_13d1: ldarg.0
	IL_13d2: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_13d7: ldfld bool InGameEnemy::HasGivenXP
	IL_13dc: brtrue IL_14b7

	IL_13e1: ldloc.1
	IL_13e2: ldfld bool GamePlayer::EnemiesGiveXP
	IL_13e7: brfalse IL_14b7

	// 				enemy.HasGivenXP = true;
	IL_13ec: ldarg.0
	IL_13ed: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_13f2: ldc.i4.1
	IL_13f3: stfld bool InGameEnemy::HasGivenXP
	// 				if (gamePlayer.CurrentRoom.CurrentEnemies.Count == 1 || gamePlayer.WillLevelUp(enemy.Model.ExperienceGained))
	IL_13f8: ldloc.1
	IL_13f9: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_13fe: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_1403: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_1408: ldc.i4.1
	IL_1409: beq.s IL_1423

	IL_140b: ldloc.1
	IL_140c: ldarg.0
	IL_140d: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1412: ldfld class Enemy InGameEnemy::Model
	IL_1417: ldfld int32 Enemy::ExperienceGained
	IL_141c: call instance bool GamePlayer::WillLevelUp(int32)
	IL_1421: brfalse.s IL_148a

	// 					enemy.Graphics.StartCoroutine(enemy.Graphics.Die(gore: true));
	IL_1423: ldarg.0
	IL_1424: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1429: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_142e: ldarg.0
	IL_142f: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1434: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_1439: ldc.i4.1
	IL_143a: callvirt instance class [netstandard]System.Collections.IEnumerator EnemyGraphics::Die(bool)
	IL_143f: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_1444: pop
	// 					<>2__current = gamePlayer.StartCoroutine(gamePlayer.GetXP(enemy.Model.ExperienceGained, enemy.transform.position));
	IL_1445: ldarg.0
	IL_1446: ldloc.1
	IL_1447: ldloc.1
	IL_1448: ldarg.0
	IL_1449: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_144e: ldfld class Enemy InGameEnemy::Model
	IL_1453: ldfld int32 Enemy::ExperienceGained
	IL_1458: ldarg.0
	IL_1459: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_145e: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_1463: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_1468: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::GetXP(int32, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_146d: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_1472: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 					<>1__state = 13;
	IL_1477: ldarg.0
	IL_1478: ldc.i4.s 13
	IL_147a: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 					return true;
	IL_147f: ldc.i4.1
	IL_1480: ret

	// 		<>1__state = -1;
	IL_1481: ldarg.0
	IL_1482: ldc.i4.m1
	IL_1483: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_14b7;
	IL_1488: br.s IL_14b7

	// 				gamePlayer.StartCoroutine(gamePlayer.GetXP(enemy.Model.ExperienceGained, enemy.transform.position));
	IL_148a: ldloc.1
	IL_148b: ldloc.1
	IL_148c: ldarg.0
	IL_148d: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1492: ldfld class Enemy InGameEnemy::Model
	IL_1497: ldfld int32 Enemy::ExperienceGained
	IL_149c: ldarg.0
	IL_149d: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_14a2: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_14a7: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_14ac: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::GetXP(int32, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_14b1: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_14b6: pop

	// 		if (!enemy.HasGivenGold)
	IL_14b7: ldarg.0
	IL_14b8: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_14bd: ldfld bool InGameEnemy::HasGivenGold
	IL_14c2: brtrue IL_157a

	// 			enemy.HasGivenGold = true;
	IL_14c7: ldarg.0
	IL_14c8: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_14cd: ldc.i4.1
	IL_14ce: stfld bool InGameEnemy::HasGivenGold
	// 			if (gamePlayer.CurrentRoom.CurrentEnemies.Count == 1)
	IL_14d3: ldloc.1
	IL_14d4: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_14d9: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_14de: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_14e3: ldc.i4.1
	IL_14e4: bne.un.s IL_154d

	// 				enemy.Graphics.StartCoroutine(enemy.Graphics.Die(gore: true));
	IL_14e6: ldarg.0
	IL_14e7: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_14ec: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_14f1: ldarg.0
	IL_14f2: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_14f7: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_14fc: ldc.i4.1
	IL_14fd: callvirt instance class [netstandard]System.Collections.IEnumerator EnemyGraphics::Die(bool)
	IL_1502: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_1507: pop
	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.GetGold(enemy.Model.GoldAmt, enemy.transform.position));
	IL_1508: ldarg.0
	IL_1509: ldloc.1
	IL_150a: ldloc.1
	IL_150b: ldarg.0
	IL_150c: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1511: ldfld class Enemy InGameEnemy::Model
	IL_1516: callvirt instance int32 Enemy::get_GoldAmt()
	IL_151b: ldarg.0
	IL_151c: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1521: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_1526: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_152b: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::GetGold(int32, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_1530: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_1535: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 14;
	IL_153a: ldarg.0
	IL_153b: ldc.i4.s 14
	IL_153d: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_1542: ldc.i4.1
	IL_1543: ret

	// 		<>1__state = -1;
	IL_1544: ldarg.0
	IL_1545: ldc.i4.m1
	IL_1546: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_157a;
	IL_154b: br.s IL_157a

	// 			gamePlayer.StartCoroutine(gamePlayer.GetGold(enemy.Model.GoldAmt, enemy.transform.position));
	IL_154d: ldloc.1
	IL_154e: ldloc.1
	IL_154f: ldarg.0
	IL_1550: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1555: ldfld class Enemy InGameEnemy::Model
	IL_155a: callvirt instance int32 Enemy::get_GoldAmt()
	IL_155f: ldarg.0
	IL_1560: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1565: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_156a: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_156f: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::GetGold(int32, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_1574: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_1579: pop

	// 		gamePlayer.CurrentRoom.CurrentEnemies.Remove(enemy);
	IL_157a: ldloc.1
	IL_157b: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_1580: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_1585: ldarg.0
	IL_1586: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_158b: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Remove(!0)
	IL_1590: pop
	// 		if ((bool)enemy)
	IL_1591: ldarg.0
	IL_1592: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1597: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_159c: brfalse.s IL_15ba

	// 			enemy.Killed = true;
	IL_159e: ldarg.0
	IL_159f: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_15a4: ldc.i4.1
	IL_15a5: callvirt instance void InGameEnemy::set_Killed(bool)
	// 			Object.Destroy(enemy.gameObject);
	IL_15aa: ldarg.0
	IL_15ab: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_15b0: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_15b5: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

	// 		gamePlayer.enemiesKilled++;
	IL_15ba: ldloc.1
	IL_15bb: ldloc.1
	IL_15bc: ldfld int32 GamePlayer::enemiesKilled
	IL_15c1: ldc.i4.1
	IL_15c2: add
	IL_15c3: stfld int32 GamePlayer::enemiesKilled
	// 		gamePlayer.UpdateEnemySupports();
	IL_15c8: ldloc.1
	IL_15c9: call instance void GamePlayer::UpdateEnemySupports()
	// 		if ((bool)gamePlayer.currentProj)
	IL_15ce: ldloc.1
	IL_15cf: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_15d4: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_15d9: brfalse.s IL_15f0

	// 			gamePlayer.currentProj.GetComponent<Animator>().SetTrigger("Pass");
	IL_15db: ldloc.1
	IL_15dc: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_15e1: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.GameObject::GetComponent<class [UnityEngine.AnimationModule]UnityEngine.Animator>()
	IL_15e6: ldstr "Pass"
	IL_15eb: callvirt instance void [UnityEngine.AnimationModule]UnityEngine.Animator::SetTrigger(string)

	// 		if (<reposition>5__15)
	IL_15f0: ldarg.0
	IL_15f1: ldfld bool GamePlayer/'<ActivateEnemySpecial>d__204'::'<reposition>5__15'
	IL_15f6: brfalse IL_16d8

	// 			<k>5__16 = 0;
	IL_15fb: ldarg.0
	IL_15fc: ldc.i4.0
	IL_15fd: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	// 			goto IL_16bd;
	IL_1602: br IL_16bd

	// 			if (<k>5__16 == gamePlayer.CurrentRoom.CurrentEnemies.Count - 1)
	IL_1607: ldarg.0
	IL_1608: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_160d: ldloc.1
	IL_160e: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_1613: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_1618: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_161d: ldc.i4.1
	IL_161e: sub
	IL_161f: bne.un.s IL_1672

	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.CurrentRoom.CurrentEnemies[<k>5__16].gameObject, gamePlayer.CalculateEnemyPos(<k>5__16), gamePlayer.CardTravellingTime));
	IL_1621: ldarg.0
	IL_1622: ldloc.1
	IL_1623: ldloc.1
	IL_1624: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_1629: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_162e: ldarg.0
	IL_162f: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_1634: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_1639: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_163e: ldloc.1
	IL_163f: ldarg.0
	IL_1640: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_1645: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_164a: ldloc.1
	IL_164b: ldfld float32 GamePlayer::CardTravellingTime
	IL_1650: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_1655: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_165a: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 15;
	IL_165f: ldarg.0
	IL_1660: ldc.i4.s 15
	IL_1662: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_1667: ldc.i4.1
	IL_1668: ret

	// 		<>1__state = -1;
	IL_1669: ldarg.0
	IL_166a: ldc.i4.m1
	IL_166b: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_16ab;
	IL_1670: br.s IL_16ab

	// 			gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.CurrentRoom.CurrentEnemies[<k>5__16].gameObject, gamePlayer.CalculateEnemyPos(<k>5__16), gamePlayer.CardTravellingTime));
	IL_1672: ldloc.1
	IL_1673: ldloc.1
	IL_1674: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_1679: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_167e: ldarg.0
	IL_167f: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_1684: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_1689: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_168e: ldloc.1
	IL_168f: ldarg.0
	IL_1690: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_1695: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_169a: ldloc.1
	IL_169b: ldfld float32 GamePlayer::CardTravellingTime
	IL_16a0: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_16a5: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_16aa: pop

	// 		<k>5__16++;
	IL_16ab: ldarg.0
	IL_16ac: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_16b1: stloc.s 10
	// 		if (<k>5__16 < gamePlayer.CurrentRoom.CurrentEnemies.Count)
	IL_16b3: ldarg.0
	IL_16b4: ldloc.s 10
	IL_16b6: ldc.i4.1
	IL_16b7: add
	IL_16b8: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'

	IL_16bd: ldarg.0
	IL_16be: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_16c3: ldloc.1
	IL_16c4: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_16c9: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_16ce: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_16d3: blt IL_1607

	// 		if (!enemy)
	IL_16d8: ldarg.0
	IL_16d9: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_16de: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_16e3: brtrue IL_17dd

	// 			if ((bool)gamePlayer.currentProj)
	IL_16e8: ldloc.1
	IL_16e9: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_16ee: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_16f3: brfalse.s IL_170a

	// 				gamePlayer.currentProj.GetComponent<Animator>().SetTrigger("Pass");
	IL_16f5: ldloc.1
	IL_16f6: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_16fb: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.GameObject::GetComponent<class [UnityEngine.AnimationModule]UnityEngine.Animator>()
	IL_1700: ldstr "Pass"
	IL_1705: callvirt instance void [UnityEngine.AnimationModule]UnityEngine.Animator::SetTrigger(string)

	// 			for (int num4 = gamePlayer.CurrentSelfEffects.Count - 1; num4 >= 0; num4--)
	IL_170a: ldloc.1
	IL_170b: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_1710: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_1715: ldc.i4.1
	IL_1716: sub
	IL_1717: stloc.s 11
	// 				if (gamePlayer.CurrentSelfEffects[num4].DurationType != SelfEffectDurationTypes.Turns && gamePlayer.CurrentSelfEffects[num4].Duration == 0)
	IL_1719: br IL_17d3
	// loop start (head: IL_17d3)
		IL_171e: ldloc.1
		IL_171f: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1724: ldloc.s 11
		IL_1726: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_172b: ldfld valuetype SelfEffectDurationTypes SelfEffect::DurationType
		IL_1730: brfalse IL_17cd

		IL_1735: ldloc.1
		IL_1736: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_173b: ldloc.s 11
		IL_173d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_1742: ldfld int32 SelfEffect::Duration
		IL_1747: brtrue IL_17cd

		// 					if ((bool)gamePlayer.CurrentSelfEffects[num4].AssociatedFeedback)
		IL_174c: ldloc.1
		IL_174d: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1752: ldloc.s 11
		IL_1754: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_1759: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_175e: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_1763: brfalse.s IL_17c0

		// 						Debug.Log(gamePlayer.CurrentSelfEffects[num4].EffectName + " - Removing during enemy special because the effect has duration 0");
		IL_1765: ldloc.1
		IL_1766: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_176b: ldloc.s 11
		IL_176d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_1772: ldfld string SelfEffect::EffectName
		IL_1777: ldstr " - Removing during enemy special because the effect has duration 0"
		IL_177c: call string [netstandard]System.String::Concat(string, string)
		IL_1781: call void [UnityEngine.CoreModule]UnityEngine.Debug::Log(object)
		// 						gamePlayer.CurrentEffectVisuals.Remove(gamePlayer.CurrentSelfEffects[num4].AssociatedFeedback);
		IL_1786: ldloc.1
		IL_1787: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
		IL_178c: ldloc.1
		IL_178d: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1792: ldloc.s 11
		IL_1794: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_1799: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_179e: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Remove(!0)
		IL_17a3: pop
		// 						Object.Destroy(gamePlayer.CurrentSelfEffects[num4].AssociatedFeedback.gameObject);
		IL_17a4: ldloc.1
		IL_17a5: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_17aa: ldloc.s 11
		IL_17ac: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_17b1: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_17b6: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
		IL_17bb: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

		// 					gamePlayer.CurrentSelfEffects.RemoveAt(num4);
		IL_17c0: ldloc.1
		IL_17c1: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_17c6: ldloc.s 11
		IL_17c8: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::RemoveAt(int32)

		// 			for (int num4 = gamePlayer.CurrentSelfEffects.Count - 1; num4 >= 0; num4--)
		IL_17cd: ldloc.s 11
		IL_17cf: ldc.i4.1
		IL_17d0: sub
		IL_17d1: stloc.s 11

		// 			for (int num4 = gamePlayer.CurrentSelfEffects.Count - 1; num4 >= 0; num4--)
		IL_17d3: ldloc.s 11
		IL_17d5: ldc.i4.0
		IL_17d6: bge IL_171e
	// end loop

	// 			return false;
	IL_17db: ldc.i4.0
	IL_17dc: ret

	// 		if (enemy.CurrentHP == 0)
	IL_17dd: ldarg.0
	IL_17de: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_17e3: ldfld int32 InGameEnemy::CurrentHP
	IL_17e8: brtrue IL_18e2

	// 			if ((bool)gamePlayer.currentProj)
	IL_17ed: ldloc.1
	IL_17ee: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_17f3: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_17f8: brfalse.s IL_180f

	// 				gamePlayer.currentProj.GetComponent<Animator>().SetTrigger("Pass");
	IL_17fa: ldloc.1
	IL_17fb: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_1800: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.GameObject::GetComponent<class [UnityEngine.AnimationModule]UnityEngine.Animator>()
	IL_1805: ldstr "Pass"
	IL_180a: callvirt instance void [UnityEngine.AnimationModule]UnityEngine.Animator::SetTrigger(string)

	// 			for (int num5 = gamePlayer.CurrentSelfEffects.Count - 1; num5 >= 0; num5--)
	IL_180f: ldloc.1
	IL_1810: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_1815: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_181a: ldc.i4.1
	IL_181b: sub
	IL_181c: stloc.s 12
	// 				if (gamePlayer.CurrentSelfEffects[num5].DurationType != SelfEffectDurationTypes.Turns && gamePlayer.CurrentSelfEffects[num5].Duration == 0)
	IL_181e: br IL_18d8
	// loop start (head: IL_18d8)
		IL_1823: ldloc.1
		IL_1824: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1829: ldloc.s 12
		IL_182b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_1830: ldfld valuetype SelfEffectDurationTypes SelfEffect::DurationType
		IL_1835: brfalse IL_18d2

		IL_183a: ldloc.1
		IL_183b: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1840: ldloc.s 12
		IL_1842: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_1847: ldfld int32 SelfEffect::Duration
		IL_184c: brtrue IL_18d2

		// 					if ((bool)gamePlayer.CurrentSelfEffects[num5].AssociatedFeedback)
		IL_1851: ldloc.1
		IL_1852: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1857: ldloc.s 12
		IL_1859: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_185e: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_1863: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_1868: brfalse.s IL_18c5

		// 						Debug.Log(gamePlayer.CurrentSelfEffects[num5].EffectName + " - Removing during enemy special because the effect has duration 0");
		IL_186a: ldloc.1
		IL_186b: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1870: ldloc.s 12
		IL_1872: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_1877: ldfld string SelfEffect::EffectName
		IL_187c: ldstr " - Removing during enemy special because the effect has duration 0"
		IL_1881: call string [netstandard]System.String::Concat(string, string)
		IL_1886: call void [UnityEngine.CoreModule]UnityEngine.Debug::Log(object)
		// 						gamePlayer.CurrentEffectVisuals.Remove(gamePlayer.CurrentSelfEffects[num5].AssociatedFeedback);
		IL_188b: ldloc.1
		IL_188c: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
		IL_1891: ldloc.1
		IL_1892: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1897: ldloc.s 12
		IL_1899: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_189e: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_18a3: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Remove(!0)
		IL_18a8: pop
		// 						Object.Destroy(gamePlayer.CurrentSelfEffects[num5].AssociatedFeedback.gameObject);
		IL_18a9: ldloc.1
		IL_18aa: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_18af: ldloc.s 12
		IL_18b1: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_18b6: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_18bb: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
		IL_18c0: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

		// 					gamePlayer.CurrentSelfEffects.RemoveAt(num5);
		IL_18c5: ldloc.1
		IL_18c6: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_18cb: ldloc.s 12
		IL_18cd: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::RemoveAt(int32)

		// 			for (int num5 = gamePlayer.CurrentSelfEffects.Count - 1; num5 >= 0; num5--)
		IL_18d2: ldloc.s 12
		IL_18d4: ldc.i4.1
		IL_18d5: sub
		IL_18d6: stloc.s 12

		// 			for (int num5 = gamePlayer.CurrentSelfEffects.Count - 1; num5 >= 0; num5--)
		IL_18d8: ldloc.s 12
		IL_18da: ldc.i4.0
		IL_18db: bge IL_1823
	// end loop

	// 			return false;
	IL_18e0: ldc.i4.0
	IL_18e1: ret

	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.ActivateOnHealthChangeSpecials(enemy));
	IL_18e2: ldarg.0
	IL_18e3: ldloc.1
	IL_18e4: ldloc.1
	IL_18e5: ldarg.0
	IL_18e6: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_18eb: ldc.i4.0
	IL_18ec: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::ActivateOnHealthChangeSpecials(class InGameEnemy, bool)
	IL_18f1: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_18f6: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 		<>1__state = 16;
	IL_18fb: ldarg.0
	IL_18fc: ldc.i4.s 16
	IL_18fe: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		return true;
	IL_1903: ldc.i4.1
	IL_1904: ret

	// 		<>1__state = -1;
	IL_1905: ldarg.0
	IL_1906: ldc.i4.m1
	IL_1907: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		if (!enemy)
	IL_190c: ldarg.0
	IL_190d: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1912: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1917: brtrue IL_1a11

	// 			if ((bool)gamePlayer.currentProj)
	IL_191c: ldloc.1
	IL_191d: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_1922: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1927: brfalse.s IL_193e

	// 				gamePlayer.currentProj.GetComponent<Animator>().SetTrigger("Pass");
	IL_1929: ldloc.1
	IL_192a: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_192f: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.GameObject::GetComponent<class [UnityEngine.AnimationModule]UnityEngine.Animator>()
	IL_1934: ldstr "Pass"
	IL_1939: callvirt instance void [UnityEngine.AnimationModule]UnityEngine.Animator::SetTrigger(string)

	// 			for (int num19 = gamePlayer.CurrentSelfEffects.Count - 1; num19 >= 0; num19--)
	IL_193e: ldloc.1
	IL_193f: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_1944: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_1949: ldc.i4.1
	IL_194a: sub
	IL_194b: stloc.s 13
	// 				if (gamePlayer.CurrentSelfEffects[num19].DurationType != SelfEffectDurationTypes.Turns && gamePlayer.CurrentSelfEffects[num19].Duration == 0)
	IL_194d: br IL_1a07
	// loop start (head: IL_1a07)
		IL_1952: ldloc.1
		IL_1953: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1958: ldloc.s 13
		IL_195a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_195f: ldfld valuetype SelfEffectDurationTypes SelfEffect::DurationType
		IL_1964: brfalse IL_1a01

		IL_1969: ldloc.1
		IL_196a: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_196f: ldloc.s 13
		IL_1971: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_1976: ldfld int32 SelfEffect::Duration
		IL_197b: brtrue IL_1a01

		// 					if ((bool)gamePlayer.CurrentSelfEffects[num19].AssociatedFeedback)
		IL_1980: ldloc.1
		IL_1981: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1986: ldloc.s 13
		IL_1988: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_198d: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_1992: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_1997: brfalse.s IL_19f4

		// 						Debug.Log(gamePlayer.CurrentSelfEffects[num19].EffectName + " - Removing during enemy special because the effect has duration 0");
		IL_1999: ldloc.1
		IL_199a: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_199f: ldloc.s 13
		IL_19a1: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_19a6: ldfld string SelfEffect::EffectName
		IL_19ab: ldstr " - Removing during enemy special because the effect has duration 0"
		IL_19b0: call string [netstandard]System.String::Concat(string, string)
		IL_19b5: call void [UnityEngine.CoreModule]UnityEngine.Debug::Log(object)
		// 						gamePlayer.CurrentEffectVisuals.Remove(gamePlayer.CurrentSelfEffects[num19].AssociatedFeedback);
		IL_19ba: ldloc.1
		IL_19bb: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
		IL_19c0: ldloc.1
		IL_19c1: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_19c6: ldloc.s 13
		IL_19c8: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_19cd: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_19d2: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Remove(!0)
		IL_19d7: pop
		// 						Object.Destroy(gamePlayer.CurrentSelfEffects[num19].AssociatedFeedback.gameObject);
		IL_19d8: ldloc.1
		IL_19d9: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_19de: ldloc.s 13
		IL_19e0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_19e5: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_19ea: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
		IL_19ef: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

		// 					gamePlayer.CurrentSelfEffects.RemoveAt(num19);
		IL_19f4: ldloc.1
		IL_19f5: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_19fa: ldloc.s 13
		IL_19fc: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::RemoveAt(int32)

		// 			for (int num19 = gamePlayer.CurrentSelfEffects.Count - 1; num19 >= 0; num19--)
		IL_1a01: ldloc.s 13
		IL_1a03: ldc.i4.1
		IL_1a04: sub
		IL_1a05: stloc.s 13

		// 			for (int num19 = gamePlayer.CurrentSelfEffects.Count - 1; num19 >= 0; num19--)
		IL_1a07: ldloc.s 13
		IL_1a09: ldc.i4.0
		IL_1a0a: bge IL_1952
	// end loop

	// 			return false;
	IL_1a0f: ldc.i4.0
	IL_1a10: ret

	// 		if (enemy.CurrentHP == 0)
	IL_1a11: ldarg.0
	IL_1a12: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1a17: ldfld int32 InGameEnemy::CurrentHP
	IL_1a1c: brtrue IL_1b16

	// 			if ((bool)gamePlayer.currentProj)
	IL_1a21: ldloc.1
	IL_1a22: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_1a27: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1a2c: brfalse.s IL_1a43

	// 				gamePlayer.currentProj.GetComponent<Animator>().SetTrigger("Pass");
	IL_1a2e: ldloc.1
	IL_1a2f: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_1a34: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.GameObject::GetComponent<class [UnityEngine.AnimationModule]UnityEngine.Animator>()
	IL_1a39: ldstr "Pass"
	IL_1a3e: callvirt instance void [UnityEngine.AnimationModule]UnityEngine.Animator::SetTrigger(string)

	// 			for (int num20 = gamePlayer.CurrentSelfEffects.Count - 1; num20 >= 0; num20--)
	IL_1a43: ldloc.1
	IL_1a44: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_1a49: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_1a4e: ldc.i4.1
	IL_1a4f: sub
	IL_1a50: stloc.s 14
	// 				if (gamePlayer.CurrentSelfEffects[num20].DurationType != SelfEffectDurationTypes.Turns && gamePlayer.CurrentSelfEffects[num20].Duration == 0)
	IL_1a52: br IL_1b0c
	// loop start (head: IL_1b0c)
		IL_1a57: ldloc.1
		IL_1a58: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1a5d: ldloc.s 14
		IL_1a5f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_1a64: ldfld valuetype SelfEffectDurationTypes SelfEffect::DurationType
		IL_1a69: brfalse IL_1b06

		IL_1a6e: ldloc.1
		IL_1a6f: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1a74: ldloc.s 14
		IL_1a76: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_1a7b: ldfld int32 SelfEffect::Duration
		IL_1a80: brtrue IL_1b06

		// 					if ((bool)gamePlayer.CurrentSelfEffects[num20].AssociatedFeedback)
		IL_1a85: ldloc.1
		IL_1a86: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1a8b: ldloc.s 14
		IL_1a8d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_1a92: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_1a97: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_1a9c: brfalse.s IL_1af9

		// 						Debug.Log(gamePlayer.CurrentSelfEffects[num20].EffectName + " - Removing during enemy special because the effect has duration 0");
		IL_1a9e: ldloc.1
		IL_1a9f: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1aa4: ldloc.s 14
		IL_1aa6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_1aab: ldfld string SelfEffect::EffectName
		IL_1ab0: ldstr " - Removing during enemy special because the effect has duration 0"
		IL_1ab5: call string [netstandard]System.String::Concat(string, string)
		IL_1aba: call void [UnityEngine.CoreModule]UnityEngine.Debug::Log(object)
		// 						gamePlayer.CurrentEffectVisuals.Remove(gamePlayer.CurrentSelfEffects[num20].AssociatedFeedback);
		IL_1abf: ldloc.1
		IL_1ac0: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
		IL_1ac5: ldloc.1
		IL_1ac6: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1acb: ldloc.s 14
		IL_1acd: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_1ad2: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_1ad7: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Remove(!0)
		IL_1adc: pop
		// 						Object.Destroy(gamePlayer.CurrentSelfEffects[num20].AssociatedFeedback.gameObject);
		IL_1add: ldloc.1
		IL_1ade: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1ae3: ldloc.s 14
		IL_1ae5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_1aea: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_1aef: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
		IL_1af4: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

		// 					gamePlayer.CurrentSelfEffects.RemoveAt(num20);
		IL_1af9: ldloc.1
		IL_1afa: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1aff: ldloc.s 14
		IL_1b01: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::RemoveAt(int32)

		// 			for (int num20 = gamePlayer.CurrentSelfEffects.Count - 1; num20 >= 0; num20--)
		IL_1b06: ldloc.s 14
		IL_1b08: ldc.i4.1
		IL_1b09: sub
		IL_1b0a: stloc.s 14

		// 			for (int num20 = gamePlayer.CurrentSelfEffects.Count - 1; num20 >= 0; num20--)
		IL_1b0c: ldloc.s 14
		IL_1b0e: ldc.i4.0
		IL_1b0f: bge IL_1a57
	// end loop

	// 			return false;
	IL_1b14: ldc.i4.0
	IL_1b15: ret

	// 		if (gamePlayer.CurrentRoom.DynamicHiddenEnemies.Contains(enemy))
	IL_1b16: ldloc.1
	IL_1b17: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_1b1c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::DynamicHiddenEnemies
	IL_1b21: ldarg.0
	IL_1b22: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1b27: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Contains(!0)
	IL_1b2c: brfalse IL_1c26

	// 			if ((bool)gamePlayer.currentProj)
	IL_1b31: ldloc.1
	IL_1b32: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_1b37: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1b3c: brfalse.s IL_1b53

	// 				gamePlayer.currentProj.GetComponent<Animator>().SetTrigger("Pass");
	IL_1b3e: ldloc.1
	IL_1b3f: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_1b44: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.GameObject::GetComponent<class [UnityEngine.AnimationModule]UnityEngine.Animator>()
	IL_1b49: ldstr "Pass"
	IL_1b4e: callvirt instance void [UnityEngine.AnimationModule]UnityEngine.Animator::SetTrigger(string)

	// 			for (int num21 = gamePlayer.CurrentSelfEffects.Count - 1; num21 >= 0; num21--)
	IL_1b53: ldloc.1
	IL_1b54: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_1b59: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_1b5e: ldc.i4.1
	IL_1b5f: sub
	IL_1b60: stloc.s 15
	// 				if (gamePlayer.CurrentSelfEffects[num21].DurationType != SelfEffectDurationTypes.Turns && gamePlayer.CurrentSelfEffects[num21].Duration == 0)
	IL_1b62: br IL_1c1c
	// loop start (head: IL_1c1c)
		IL_1b67: ldloc.1
		IL_1b68: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1b6d: ldloc.s 15
		IL_1b6f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_1b74: ldfld valuetype SelfEffectDurationTypes SelfEffect::DurationType
		IL_1b79: brfalse IL_1c16

		IL_1b7e: ldloc.1
		IL_1b7f: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1b84: ldloc.s 15
		IL_1b86: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_1b8b: ldfld int32 SelfEffect::Duration
		IL_1b90: brtrue IL_1c16

		// 					if ((bool)gamePlayer.CurrentSelfEffects[num21].AssociatedFeedback)
		IL_1b95: ldloc.1
		IL_1b96: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1b9b: ldloc.s 15
		IL_1b9d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_1ba2: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_1ba7: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_1bac: brfalse.s IL_1c09

		// 						Debug.Log(gamePlayer.CurrentSelfEffects[num21].EffectName + " - Removing during enemy special because the effect has duration 0");
		IL_1bae: ldloc.1
		IL_1baf: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1bb4: ldloc.s 15
		IL_1bb6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_1bbb: ldfld string SelfEffect::EffectName
		IL_1bc0: ldstr " - Removing during enemy special because the effect has duration 0"
		IL_1bc5: call string [netstandard]System.String::Concat(string, string)
		IL_1bca: call void [UnityEngine.CoreModule]UnityEngine.Debug::Log(object)
		// 						gamePlayer.CurrentEffectVisuals.Remove(gamePlayer.CurrentSelfEffects[num21].AssociatedFeedback);
		IL_1bcf: ldloc.1
		IL_1bd0: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
		IL_1bd5: ldloc.1
		IL_1bd6: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1bdb: ldloc.s 15
		IL_1bdd: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_1be2: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_1be7: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Remove(!0)
		IL_1bec: pop
		// 						Object.Destroy(gamePlayer.CurrentSelfEffects[num21].AssociatedFeedback.gameObject);
		IL_1bed: ldloc.1
		IL_1bee: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1bf3: ldloc.s 15
		IL_1bf5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_1bfa: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_1bff: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
		IL_1c04: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

		// 					gamePlayer.CurrentSelfEffects.RemoveAt(num21);
		IL_1c09: ldloc.1
		IL_1c0a: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1c0f: ldloc.s 15
		IL_1c11: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::RemoveAt(int32)

		// 			for (int num21 = gamePlayer.CurrentSelfEffects.Count - 1; num21 >= 0; num21--)
		IL_1c16: ldloc.s 15
		IL_1c18: ldc.i4.1
		IL_1c19: sub
		IL_1c1a: stloc.s 15

		// 			for (int num21 = gamePlayer.CurrentSelfEffects.Count - 1; num21 >= 0; num21--)
		IL_1c1c: ldloc.s 15
		IL_1c1e: ldc.i4.0
		IL_1c1f: bge IL_1b67
	// end loop

	// 			return false;
	IL_1c24: ldc.i4.0
	IL_1c25: ret

	// 		<dmgSources>5__14 = null;
	IL_1c26: ldarg.0
	IL_1c27: ldnull
	IL_1c28: stfld string GamePlayer/'<ActivateEnemySpecial>d__204'::'<dmgSources>5__14'

	// 		if (!enemy.Model.Specials[specialIndex].CanBeDefendedAgainst)
	IL_1c2d: ldarg.0
	IL_1c2e: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1c33: ldfld class Enemy InGameEnemy::Model
	IL_1c38: ldfld class EnemySpecial[] Enemy::Specials
	IL_1c3d: ldarg.0
	IL_1c3e: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_1c43: ldelem.ref
	IL_1c44: ldfld bool EnemySpecial::CanBeDefendedAgainst
	IL_1c49: brtrue IL_2479

	// 			if (gamePlayer.CurrentSelfEffects.Count > 0)
	IL_1c4e: ldloc.1
	IL_1c4f: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_1c54: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_1c59: ldc.i4.0
	IL_1c5a: ble IL_1ced

	// 				for (int num11 = 0; num11 < gamePlayer.CurrentSelfEffects.Count; num11++)
	IL_1c5f: ldc.i4.0
	IL_1c60: stloc.s 17
	// 					if (gamePlayer.CurrentSelfEffects[num11].DurationType == SelfEffectDurationTypes.HitsOnlyWhenNotDefending)
	IL_1c62: br.s IL_1cdb
	// loop start (head: IL_1cdb)
		IL_1c64: ldloc.1
		IL_1c65: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1c6a: ldloc.s 17
		IL_1c6c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_1c71: ldfld valuetype SelfEffectDurationTypes SelfEffect::DurationType
		IL_1c76: ldc.i4.2
		IL_1c77: bne.un.s IL_1cd5

		// 						gamePlayer.CurrentSelfEffects[num11].Duration--;
		IL_1c79: ldloc.1
		IL_1c7a: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1c7f: ldloc.s 17
		IL_1c81: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_1c86: dup
		IL_1c87: ldfld int32 SelfEffect::Duration
		IL_1c8c: ldc.i4.1
		IL_1c8d: sub
		IL_1c8e: stfld int32 SelfEffect::Duration
		// 						if ((bool)gamePlayer.CurrentSelfEffects[num11].AssociatedFeedback)
		IL_1c93: ldloc.1
		IL_1c94: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1c99: ldloc.s 17
		IL_1c9b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_1ca0: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_1ca5: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_1caa: brfalse.s IL_1cd5

		// 							gamePlayer.CurrentSelfEffects[num11].AssociatedFeedback.UpdateDuration(gamePlayer.CurrentSelfEffects[num11].Duration);
		IL_1cac: ldloc.1
		IL_1cad: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1cb2: ldloc.s 17
		IL_1cb4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_1cb9: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_1cbe: ldloc.1
		IL_1cbf: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1cc4: ldloc.s 17
		IL_1cc6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_1ccb: ldfld int32 SelfEffect::Duration
		IL_1cd0: callvirt instance void SpecialEffectsGraphics::UpdateDuration(int32)

		// 				for (int num11 = 0; num11 < gamePlayer.CurrentSelfEffects.Count; num11++)
		IL_1cd5: ldloc.s 17
		IL_1cd7: ldc.i4.1
		IL_1cd8: add
		IL_1cd9: stloc.s 17

		// 				for (int num11 = 0; num11 < gamePlayer.CurrentSelfEffects.Count; num11++)
		IL_1cdb: ldloc.s 17
		IL_1cdd: ldloc.1
		IL_1cde: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_1ce3: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
		IL_1ce8: blt IL_1c64
	// end loop

	// 			int absorbedAmt2 = <directDamage>5__12 - gamePlayer.TotalDamageTaken(<directDamage>5__12, enemy.Model.Specials[specialIndex].DirectArmorPiercing);
	IL_1ced: ldarg.0
	IL_1cee: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<directDamage>5__12'
	IL_1cf3: ldloc.1
	IL_1cf4: ldarg.0
	IL_1cf5: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<directDamage>5__12'
	IL_1cfa: ldarg.0
	IL_1cfb: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1d00: ldfld class Enemy InGameEnemy::Model
	IL_1d05: ldfld class EnemySpecial[] Enemy::Specials
	IL_1d0a: ldarg.0
	IL_1d0b: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_1d10: ldelem.ref
	IL_1d11: ldfld int32 EnemySpecial::DirectArmorPiercing
	IL_1d16: call instance int32 GamePlayer::TotalDamageTaken(int32, int32)
	IL_1d1b: sub
	IL_1d1c: stloc.s 16
	// 			gamePlayer.Stats.CurrentHP -= gamePlayer.TotalDamageTaken(<directDamage>5__12, enemy.Model.Specials[specialIndex].DirectArmorPiercing);
	IL_1d1e: ldloc.1
	IL_1d1f: ldfld class PlayerStats GamePlayer::Stats
	IL_1d24: dup
	IL_1d25: ldfld int32 PlayerStats::CurrentHP
	IL_1d2a: ldloc.1
	IL_1d2b: ldarg.0
	IL_1d2c: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<directDamage>5__12'
	IL_1d31: ldarg.0
	IL_1d32: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1d37: ldfld class Enemy InGameEnemy::Model
	IL_1d3c: ldfld class EnemySpecial[] Enemy::Specials
	IL_1d41: ldarg.0
	IL_1d42: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_1d47: ldelem.ref
	IL_1d48: ldfld int32 EnemySpecial::DirectArmorPiercing
	IL_1d4d: call instance int32 GamePlayer::TotalDamageTaken(int32, int32)
	IL_1d52: sub
	IL_1d53: stfld int32 PlayerStats::CurrentHP
	// 			gamePlayer.StartCoroutine(gamePlayer.PlayHealthChangeFeedback(gamePlayer.TotalDamageTaken(<directDamage>5__12, enemy.Model.Specials[specialIndex].DirectArmorPiercing), positive: false, absorbedAmt2, noCard: true, enemy.transform.position - Vector3.up * enemy.Graphics.Height, gamePlayer.Stats.CurrentHP));
	IL_1d58: ldloc.1
	IL_1d59: ldloc.1
	IL_1d5a: ldloc.1
	IL_1d5b: ldarg.0
	IL_1d5c: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<directDamage>5__12'
	IL_1d61: ldarg.0
	IL_1d62: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1d67: ldfld class Enemy InGameEnemy::Model
	IL_1d6c: ldfld class EnemySpecial[] Enemy::Specials
	IL_1d71: ldarg.0
	IL_1d72: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_1d77: ldelem.ref
	IL_1d78: ldfld int32 EnemySpecial::DirectArmorPiercing
	IL_1d7d: call instance int32 GamePlayer::TotalDamageTaken(int32, int32)
	IL_1d82: ldc.i4.0
	IL_1d83: ldloc.s 16
	IL_1d85: ldc.i4.1
	IL_1d86: ldarg.0
	IL_1d87: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1d8c: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_1d91: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_1d96: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_up()
	IL_1d9b: ldarg.0
	IL_1d9c: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1da1: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_1da6: callvirt instance float32 EnemyGraphics::get_Height()
	IL_1dab: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Multiply(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_1db0: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_1db5: ldloc.1
	IL_1db6: ldfld class PlayerStats GamePlayer::Stats
	IL_1dbb: ldfld int32 PlayerStats::CurrentHP
	IL_1dc0: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayHealthChangeFeedback(int32, bool, int32, bool, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, int32)
	IL_1dc5: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_1dca: pop
	// 			if (gamePlayer.TotalDamageTaken(<directDamage>5__12, enemy.Model.Specials[specialIndex].DirectArmorPiercing) > 0 || enemy.Model.Specials[specialIndex].DirectDamageToPlayer == 0)
	IL_1dcb: ldloc.1
	IL_1dcc: ldarg.0
	IL_1dcd: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<directDamage>5__12'
	IL_1dd2: ldarg.0
	IL_1dd3: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1dd8: ldfld class Enemy InGameEnemy::Model
	IL_1ddd: ldfld class EnemySpecial[] Enemy::Specials
	IL_1de2: ldarg.0
	IL_1de3: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_1de8: ldelem.ref
	IL_1de9: ldfld int32 EnemySpecial::DirectArmorPiercing
	IL_1dee: call instance int32 GamePlayer::TotalDamageTaken(int32, int32)
	IL_1df3: ldc.i4.0
	IL_1df4: bgt.s IL_1e17

	IL_1df6: ldarg.0
	IL_1df7: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1dfc: ldfld class Enemy InGameEnemy::Model
	IL_1e01: ldfld class EnemySpecial[] Enemy::Specials
	IL_1e06: ldarg.0
	IL_1e07: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_1e0c: ldelem.ref
	IL_1e0d: ldfld int32 EnemySpecial::DirectDamageToPlayer
	IL_1e12: brtrue IL_1eaf

	// 				gamePlayer.Stats.CurrentStamina -= enemy.Model.Specials[specialIndex].DirectStaminaDrain;
	IL_1e17: ldloc.1
	IL_1e18: ldfld class PlayerStats GamePlayer::Stats
	IL_1e1d: dup
	IL_1e1e: ldfld int32 PlayerStats::CurrentStamina
	IL_1e23: ldarg.0
	IL_1e24: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1e29: ldfld class Enemy InGameEnemy::Model
	IL_1e2e: ldfld class EnemySpecial[] Enemy::Specials
	IL_1e33: ldarg.0
	IL_1e34: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_1e39: ldelem.ref
	IL_1e3a: ldfld int32 EnemySpecial::DirectStaminaDrain
	IL_1e3f: sub
	IL_1e40: stfld int32 PlayerStats::CurrentStamina
	// 				gamePlayer.StartCoroutine(gamePlayer.PlayStaminaChangeFeedback(enemy.Model.Specials[specialIndex].DirectStaminaDrain, positive: false, enemy.transform.position - Vector3.up * (enemy.Graphics.Height + 1f), gamePlayer.Stats.CurrentStamina));
	IL_1e45: ldloc.1
	IL_1e46: ldloc.1
	IL_1e47: ldarg.0
	IL_1e48: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1e4d: ldfld class Enemy InGameEnemy::Model
	IL_1e52: ldfld class EnemySpecial[] Enemy::Specials
	IL_1e57: ldarg.0
	IL_1e58: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_1e5d: ldelem.ref
	IL_1e5e: ldfld int32 EnemySpecial::DirectStaminaDrain
	IL_1e63: ldc.i4.0
	IL_1e64: ldarg.0
	IL_1e65: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1e6a: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_1e6f: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_1e74: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_up()
	IL_1e79: ldarg.0
	IL_1e7a: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1e7f: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_1e84: callvirt instance float32 EnemyGraphics::get_Height()
	IL_1e89: ldc.r4 1
	IL_1e8e: add
	IL_1e8f: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Multiply(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_1e94: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_1e99: ldloc.1
	IL_1e9a: ldfld class PlayerStats GamePlayer::Stats
	IL_1e9f: ldfld int32 PlayerStats::CurrentStamina
	IL_1ea4: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayStaminaChangeFeedback(int32, bool, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, int32)
	IL_1ea9: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_1eae: pop

	// 			if (enemy.Model.Specials[specialIndex].DamageOverTimeToPlayer.Duration > 0 && gamePlayer.TotalDamageTaken(<directDamage>5__12, enemy.Model.Specials[specialIndex].DirectArmorPiercing) > 0)
	IL_1eaf: ldarg.0
	IL_1eb0: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1eb5: ldfld class Enemy InGameEnemy::Model
	IL_1eba: ldfld class EnemySpecial[] Enemy::Specials
	IL_1ebf: ldarg.0
	IL_1ec0: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_1ec5: ldelem.ref
	IL_1ec6: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToPlayer
	IL_1ecb: ldfld int32 DamageOverTimeEffect::Duration
	IL_1ed0: ldc.i4.0
	IL_1ed1: ble IL_2126

	IL_1ed6: ldloc.1
	IL_1ed7: ldarg.0
	IL_1ed8: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<directDamage>5__12'
	IL_1edd: ldarg.0
	IL_1ede: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1ee3: ldfld class Enemy InGameEnemy::Model
	IL_1ee8: ldfld class EnemySpecial[] Enemy::Specials
	IL_1eed: ldarg.0
	IL_1eee: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_1ef3: ldelem.ref
	IL_1ef4: ldfld int32 EnemySpecial::DirectArmorPiercing
	IL_1ef9: call instance int32 GamePlayer::TotalDamageTaken(int32, int32)
	IL_1efe: ldc.i4.0
	IL_1eff: ble IL_2126

	// 				SelfEffect selfEffect2 = new SelfEffect();
	IL_1f04: newobj instance void SelfEffect::.ctor()
	IL_1f09: stloc.s 18
	// 				selfEffect2.Duration = enemy.Model.Specials[specialIndex].DamageOverTimeToPlayer.Duration;
	IL_1f0b: ldloc.s 18
	IL_1f0d: ldarg.0
	IL_1f0e: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1f13: ldfld class Enemy InGameEnemy::Model
	IL_1f18: ldfld class EnemySpecial[] Enemy::Specials
	IL_1f1d: ldarg.0
	IL_1f1e: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_1f23: ldelem.ref
	IL_1f24: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToPlayer
	IL_1f29: ldfld int32 DamageOverTimeEffect::Duration
	IL_1f2e: stfld int32 SelfEffect::Duration
	// 				selfEffect2.RegenHP = -enemy.Model.Specials[specialIndex].DamageOverTimeToPlayer.DamagePerTurn;
	IL_1f33: ldloc.s 18
	IL_1f35: ldarg.0
	IL_1f36: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1f3b: ldfld class Enemy InGameEnemy::Model
	IL_1f40: ldfld class EnemySpecial[] Enemy::Specials
	IL_1f45: ldarg.0
	IL_1f46: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_1f4b: ldelem.ref
	IL_1f4c: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToPlayer
	IL_1f51: ldfld int32 DamageOverTimeEffect::DamagePerTurn
	IL_1f56: neg
	IL_1f57: stfld int32 SelfEffect::RegenHP
	// 				selfEffect2.InGameName = enemy.Model.Specials[specialIndex].DamageOverTimeToPlayer.EffectName;
	IL_1f5c: ldloc.s 18
	IL_1f5e: ldarg.0
	IL_1f5f: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1f64: ldfld class Enemy InGameEnemy::Model
	IL_1f69: ldfld class EnemySpecial[] Enemy::Specials
	IL_1f6e: ldarg.0
	IL_1f6f: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_1f74: ldelem.ref
	IL_1f75: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToPlayer
	IL_1f7a: ldfld string DamageOverTimeEffect::EffectName
	IL_1f7f: stfld string SelfEffect::InGameName
	// 				selfEffect2.EffectName = enemy.Model.name + "_" + specialIndex;
	IL_1f84: ldloc.s 18
	IL_1f86: ldarg.0
	IL_1f87: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1f8c: ldfld class Enemy InGameEnemy::Model
	IL_1f91: callvirt instance string [UnityEngine.CoreModule]UnityEngine.Object::get_name()
	IL_1f96: ldstr "_"
	IL_1f9b: ldarg.0
	IL_1f9c: ldflda int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_1fa1: call instance string [netstandard]System.Int32::ToString()
	IL_1fa6: call string [netstandard]System.String::Concat(string, string, string)
	IL_1fab: stfld string SelfEffect::EffectName
	// 				selfEffect2.Stacks = enemy.Model.Specials[specialIndex].DamageOverTimeToPlayer.Stacks;
	IL_1fb0: ldloc.s 18
	IL_1fb2: ldarg.0
	IL_1fb3: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1fb8: ldfld class Enemy InGameEnemy::Model
	IL_1fbd: ldfld class EnemySpecial[] Enemy::Specials
	IL_1fc2: ldarg.0
	IL_1fc3: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_1fc8: ldelem.ref
	IL_1fc9: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToPlayer
	IL_1fce: ldfld bool DamageOverTimeEffect::Stacks
	IL_1fd3: stfld bool SelfEffect::Stacks
	// 				selfEffect2.StackLimit = enemy.Model.Specials[specialIndex].DamageOverTimeToPlayer.StackLimit;
	IL_1fd8: ldloc.s 18
	IL_1fda: ldarg.0
	IL_1fdb: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_1fe0: ldfld class Enemy InGameEnemy::Model
	IL_1fe5: ldfld class EnemySpecial[] Enemy::Specials
	IL_1fea: ldarg.0
	IL_1feb: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_1ff0: ldelem.ref
	IL_1ff1: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToPlayer
	IL_1ff6: ldfld int32 DamageOverTimeEffect::StackLimit
	IL_1ffb: stfld int32 SelfEffect::StackLimit
	// 				selfEffect2.Icon = enemy.Model.Specials[specialIndex].DamageOverTimeToPlayer.Icon;
	IL_2000: ldloc.s 18
	IL_2002: ldarg.0
	IL_2003: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_2008: ldfld class Enemy InGameEnemy::Model
	IL_200d: ldfld class EnemySpecial[] Enemy::Specials
	IL_2012: ldarg.0
	IL_2013: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_2018: ldelem.ref
	IL_2019: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToPlayer
	IL_201e: ldfld class [UnityEngine.CoreModule]UnityEngine.Sprite DamageOverTimeEffect::Icon
	IL_2023: stfld class [UnityEngine.CoreModule]UnityEngine.Sprite SelfEffect::Icon
	// 				selfEffect2.ComingFromEnemy = true;
	IL_2028: ldloc.s 18
	IL_202a: ldc.i4.1
	IL_202b: stfld bool SelfEffect::ComingFromEnemy
	// 				selfEffect2.Description = "Inflicts [DAMAGE] " + Mathf.Abs(selfEffect2.RegenHP) + " for " + selfEffect2.Duration + " turns.";
	IL_2030: ldloc.s 18
	IL_2032: ldc.i4.5
	IL_2033: newarr [netstandard]System.String
	IL_2038: dup
	IL_2039: ldc.i4.0
	IL_203a: ldstr "Inflicts [DAMAGE] "
	IL_203f: stelem.ref
	IL_2040: dup
	IL_2041: ldc.i4.1
	IL_2042: ldloc.s 18
	IL_2044: ldfld int32 SelfEffect::RegenHP
	IL_2049: call int32 [UnityEngine.CoreModule]UnityEngine.Mathf::Abs(int32)
	IL_204e: stloc.s 10
	IL_2050: ldloca.s 10
	IL_2052: call instance string [netstandard]System.Int32::ToString()
	IL_2057: stelem.ref
	IL_2058: dup
	IL_2059: ldc.i4.2
	IL_205a: ldstr " for "
	IL_205f: stelem.ref
	IL_2060: dup
	IL_2061: ldc.i4.3
	IL_2062: ldloc.s 18
	IL_2064: ldflda int32 SelfEffect::Duration
	IL_2069: call instance string [netstandard]System.Int32::ToString()
	IL_206e: stelem.ref
	IL_206f: dup
	IL_2070: ldc.i4.4
	IL_2071: ldstr " turns."
	IL_2076: stelem.ref
	IL_2077: call string [netstandard]System.String::Concat(string[])
	IL_207c: stfld string SelfEffect::Description
	// 				if (gamePlayer.CanAddSelfEffect(selfEffect2.EffectName, selfEffect2.Duration))
	IL_2081: ldloc.1
	IL_2082: ldloc.s 18
	IL_2084: ldfld string SelfEffect::EffectName
	IL_2089: ldloc.s 18
	IL_208b: ldfld int32 SelfEffect::Duration
	IL_2090: call instance bool GamePlayer::CanAddSelfEffect(string, int32)
	IL_2095: brfalse IL_2126

	// 					gamePlayer.CurrentSelfEffects.Add(selfEffect2);
	IL_209a: ldloc.1
	IL_209b: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_20a0: ldloc.s 18
	IL_20a2: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::Add(!0)
	// 					if ((bool)selfEffect2.Icon)
	IL_20a7: ldloc.s 18
	IL_20a9: ldfld class [UnityEngine.CoreModule]UnityEngine.Sprite SelfEffect::Icon
	IL_20ae: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_20b3: brfalse.s IL_2126

	// 						SpecialEffectsGraphics specialEffectsGraphics2 = Object.Instantiate(gamePlayer.EffectPrefab);
	IL_20b5: ldloc.1
	IL_20b6: ldfld class SpecialEffectsGraphics GamePlayer::EffectPrefab
	IL_20bb: call !!0 [UnityEngine.CoreModule]UnityEngine.Object::Instantiate<class SpecialEffectsGraphics>(!!0)
	IL_20c0: stloc.s 19
	// 						gamePlayer.CurrentEffectVisuals.Add(specialEffectsGraphics2);
	IL_20c2: ldloc.1
	IL_20c3: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
	IL_20c8: ldloc.s 19
	IL_20ca: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Add(!0)
	// 						specialEffectsGraphics2.transform.SetParent(gamePlayer.EffectsCardPos);
	IL_20cf: ldloc.s 19
	IL_20d1: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_20d6: ldloc.1
	IL_20d7: ldfld class [UnityEngine.CoreModule]UnityEngine.RectTransform GamePlayer::EffectsCardPos
	IL_20dc: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::SetParent(class [UnityEngine.CoreModule]UnityEngine.Transform)
	// 						specialEffectsGraphics2.transform.SetAsFirstSibling();
	IL_20e1: ldloc.s 19
	IL_20e3: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_20e8: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::SetAsFirstSibling()
	// 						specialEffectsGraphics2.transform.localScale = Vector3.one;
	IL_20ed: ldloc.s 19
	IL_20ef: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_20f4: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_one()
	IL_20f9: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_localScale(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 						gamePlayer.CurrentSelfEffects[gamePlayer.CurrentSelfEffects.Count - 1].AssociatedFeedback = specialEffectsGraphics2;
	IL_20fe: ldloc.1
	IL_20ff: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_2104: ldloc.1
	IL_2105: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_210a: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_210f: ldc.i4.1
	IL_2110: sub
	IL_2111: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
	IL_2116: ldloc.s 19
	IL_2118: stfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
	// 						specialEffectsGraphics2.Init(selfEffect2);
	IL_211d: ldloc.s 19
	IL_211f: ldloc.s 18
	IL_2121: callvirt instance void SpecialEffectsGraphics::Init(class SelfEffect)

	// 			if (enemy.Model.Specials[specialIndex].StunPlayer && gamePlayer.PlayerHand.Count > 0 && gamePlayer.willBeStunned(<directDamage>5__12, enemy.Model.Specials[specialIndex].DirectArmorPiercing, enemy))
	IL_2126: ldarg.0
	IL_2127: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_212c: ldfld class Enemy InGameEnemy::Model
	IL_2131: ldfld class EnemySpecial[] Enemy::Specials
	IL_2136: ldarg.0
	IL_2137: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_213c: ldelem.ref
	IL_213d: ldfld bool EnemySpecial::StunPlayer
	IL_2142: brfalse IL_23cf

	IL_2147: ldloc.1
	IL_2148: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_214d: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_2152: ldc.i4.0
	IL_2153: ble IL_23cf

	IL_2158: ldloc.1
	IL_2159: ldarg.0
	IL_215a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<directDamage>5__12'
	IL_215f: ldarg.0
	IL_2160: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_2165: ldfld class Enemy InGameEnemy::Model
	IL_216a: ldfld class EnemySpecial[] Enemy::Specials
	IL_216f: ldarg.0
	IL_2170: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_2175: ldelem.ref
	IL_2176: ldfld int32 EnemySpecial::DirectArmorPiercing
	IL_217b: ldarg.0
	IL_217c: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_2181: call instance bool GamePlayer::willBeStunned(int32, int32, class InGameEnemy)
	IL_2186: brfalse IL_23cf

	// 				<totalDmg>5__13 = Random.Range(0, gamePlayer.PlayerHand.Count);
	IL_218b: ldarg.0
	IL_218c: ldc.i4.0
	IL_218d: ldloc.1
	IL_218e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_2193: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_2198: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
	IL_219d: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	// 				gamePlayer.PlayerHand[<totalDmg>5__13].Graphics.StartDiscardParticles();
	IL_21a2: ldloc.1
	IL_21a3: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_21a8: ldarg.0
	IL_21a9: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_21ae: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_21b3: ldfld class CardGraphics InGameCard::Graphics
	IL_21b8: callvirt instance void CardGraphics::StartDiscardParticles()
	// 				if ((bool)gamePlayer.SoundObjects.DiscardCard)
	IL_21bd: ldloc.1
	IL_21be: ldfld class GameSounds GamePlayer::SoundObjects
	IL_21c3: ldfld class RandomSoundPlay GameSounds::DiscardCard
	IL_21c8: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_21cd: brfalse.s IL_21df

	// 					gamePlayer.SoundObjects.DiscardCard.PlaySound();
	IL_21cf: ldloc.1
	IL_21d0: ldfld class GameSounds GamePlayer::SoundObjects
	IL_21d5: ldfld class RandomSoundPlay GameSounds::DiscardCard
	IL_21da: callvirt instance void RandomSoundPlay::PlaySound()

	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.Shrink(gamePlayer.PlayerHand[<totalDmg>5__13].Graphics.gameObject, gamePlayer.CardTravellingTime));
	IL_21df: ldarg.0
	IL_21e0: ldloc.1
	IL_21e1: ldloc.1
	IL_21e2: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_21e7: ldarg.0
	IL_21e8: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_21ed: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_21f2: ldfld class CardGraphics InGameCard::Graphics
	IL_21f7: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_21fc: ldloc.1
	IL_21fd: ldfld float32 GamePlayer::CardTravellingTime
	IL_2202: call class [netstandard]System.Collections.IEnumerator CardAnimations::Shrink(class [UnityEngine.CoreModule]UnityEngine.GameObject, float32)
	IL_2207: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_220c: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 17;
	IL_2211: ldarg.0
	IL_2212: ldc.i4.s 17
	IL_2214: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_2219: ldc.i4.1
	IL_221a: ret

	// 		<>1__state = -1;
	IL_221b: ldarg.0
	IL_221c: ldc.i4.m1
	IL_221d: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		gamePlayer.PlayerHand[<totalDmg>5__13].Graphics.StopDiscardParticles();
	IL_2222: ldloc.1
	IL_2223: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_2228: ldarg.0
	IL_2229: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_222e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_2233: ldfld class CardGraphics InGameCard::Graphics
	IL_2238: callvirt instance void CardGraphics::StopDiscardParticles()
	// 		gamePlayer.PlayerHand[<totalDmg>5__13].transform.position = gamePlayer.DeckPos.position;
	IL_223d: ldloc.1
	IL_223e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_2243: ldarg.0
	IL_2244: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_2249: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_224e: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_2253: ldloc.1
	IL_2254: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::DeckPos
	IL_2259: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_225e: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 		gamePlayer.PlayerHand[<totalDmg>5__13].Graphics.gameObject.SetActive(value: false);
	IL_2263: ldloc.1
	IL_2264: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_2269: ldarg.0
	IL_226a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_226f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_2274: ldfld class CardGraphics InGameCard::Graphics
	IL_2279: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_227e: ldc.i4.0
	IL_227f: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// 		gamePlayer.PlayedCards.Add(gamePlayer.PlayerHand[<totalDmg>5__13]);
	IL_2284: ldloc.1
	IL_2285: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayedCards
	IL_228a: ldloc.1
	IL_228b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_2290: ldarg.0
	IL_2291: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_2296: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_229b: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameCard>::Add(!0)
	// 		gamePlayer.PlayerHand.RemoveAt(<totalDmg>5__13);
	IL_22a0: ldloc.1
	IL_22a1: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_22a6: ldarg.0
	IL_22a7: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_22ac: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameCard>::RemoveAt(int32)
	// 		if (gamePlayer.PlayerHand.Count > 0)
	IL_22b1: ldloc.1
	IL_22b2: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_22b7: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_22bc: ldc.i4.0
	IL_22bd: ble IL_23cf

	// 			<k>5__16 = 0;
	IL_22c2: ldarg.0
	IL_22c3: ldc.i4.0
	IL_22c4: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	// 			goto IL_23b9;
	IL_22c9: br IL_23b9

	// 			if (!(Vector2.SqrMagnitude((Vector2)gamePlayer.PlayerHand[<k>5__16].transform.position - (Vector2)gamePlayer.PlayedCardPos.position) <= 0.010000001f))
	IL_22ce: ldloc.1
	IL_22cf: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_22d4: ldarg.0
	IL_22d5: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_22da: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_22df: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_22e4: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_22e9: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Implicit(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_22ee: ldloc.1
	IL_22ef: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_22f4: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_22f9: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Implicit(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_22fe: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector2, valuetype [UnityEngine.CoreModule]UnityEngine.Vector2)
	IL_2303: call float32 [UnityEngine.CoreModule]UnityEngine.Vector2::SqrMagnitude(valuetype [UnityEngine.CoreModule]UnityEngine.Vector2)
	IL_2308: ldc.r4 0.010000001
	IL_230d: ble IL_23a7

	// 				if (<k>5__16 == gamePlayer.PlayerHand.Count - 1)
	IL_2312: ldarg.0
	IL_2313: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_2318: ldloc.1
	IL_2319: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_231e: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_2323: ldc.i4.1
	IL_2324: sub
	IL_2325: bne.un.s IL_2373

	// 					<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.PlayerHand[<k>5__16].gameObject, gamePlayer.CalculateCardPos(<k>5__16), gamePlayer.CardTravellingTime));
	IL_2327: ldarg.0
	IL_2328: ldloc.1
	IL_2329: ldloc.1
	IL_232a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_232f: ldarg.0
	IL_2330: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_2335: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_233a: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_233f: ldloc.1
	IL_2340: ldarg.0
	IL_2341: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_2346: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_234b: ldloc.1
	IL_234c: ldfld float32 GamePlayer::CardTravellingTime
	IL_2351: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_2356: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_235b: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 					<>1__state = 18;
	IL_2360: ldarg.0
	IL_2361: ldc.i4.s 18
	IL_2363: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 					return true;
	IL_2368: ldc.i4.1
	IL_2369: ret

	// 		<>1__state = -1;
	IL_236a: ldarg.0
	IL_236b: ldc.i4.m1
	IL_236c: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_23a7;
	IL_2371: br.s IL_23a7

	// 				gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.PlayerHand[<k>5__16].gameObject, gamePlayer.CalculateCardPos(<k>5__16), gamePlayer.CardTravellingTime));
	IL_2373: ldloc.1
	IL_2374: ldloc.1
	IL_2375: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_237a: ldarg.0
	IL_237b: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_2380: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_2385: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_238a: ldloc.1
	IL_238b: ldarg.0
	IL_238c: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_2391: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_2396: ldloc.1
	IL_2397: ldfld float32 GamePlayer::CardTravellingTime
	IL_239c: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_23a1: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_23a6: pop

	// 		<k>5__16++;
	IL_23a7: ldarg.0
	IL_23a8: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_23ad: stloc.s 10
	// 		if (<k>5__16 < gamePlayer.PlayerHand.Count)
	IL_23af: ldarg.0
	IL_23b0: ldloc.s 10
	IL_23b2: ldc.i4.1
	IL_23b3: add
	IL_23b4: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'

	IL_23b9: ldarg.0
	IL_23ba: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_23bf: ldloc.1
	IL_23c0: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_23c5: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_23ca: blt IL_22ce

	// 		if (gamePlayer.TotalDamageTaken(<directDamage>5__12, enemy.Model.Specials[specialIndex].DirectArmorPiercing) > 0 && <onImpactLoot>5__11.Count > 0)
	IL_23cf: ldloc.1
	IL_23d0: ldarg.0
	IL_23d1: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<directDamage>5__12'
	IL_23d6: ldarg.0
	IL_23d7: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_23dc: ldfld class Enemy InGameEnemy::Model
	IL_23e1: ldfld class EnemySpecial[] Enemy::Specials
	IL_23e6: ldarg.0
	IL_23e7: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_23ec: ldelem.ref
	IL_23ed: ldfld int32 EnemySpecial::DirectArmorPiercing
	IL_23f2: call instance int32 GamePlayer::TotalDamageTaken(int32, int32)
	IL_23f7: ldc.i4.0
	IL_23f8: ble IL_4578

	IL_23fd: ldarg.0
	IL_23fe: ldfld class [netstandard]System.Collections.Generic.List`1<class InRunLoot> GamePlayer/'<ActivateEnemySpecial>d__204'::'<onImpactLoot>5__11'
	IL_2403: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InRunLoot>::get_Count()
	IL_2408: ldc.i4.0
	IL_2409: ble IL_4578

	// 			<>2__current = gamePlayer.StartCoroutine(gamePlayer.AddInRunLoot(<onImpactLoot>5__11.ToArray(), enemy.Model.Specials[specialIndex].RuleForInRunLoot, enemy.Model.Specials[specialIndex].RandomInRunAmt));
	IL_240e: ldarg.0
	IL_240f: ldloc.1
	IL_2410: ldloc.1
	IL_2411: ldarg.0
	IL_2412: ldfld class [netstandard]System.Collections.Generic.List`1<class InRunLoot> GamePlayer/'<ActivateEnemySpecial>d__204'::'<onImpactLoot>5__11'
	IL_2417: callvirt instance !0[] class [netstandard]System.Collections.Generic.List`1<class InRunLoot>::ToArray()
	IL_241c: ldarg.0
	IL_241d: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_2422: ldfld class Enemy InGameEnemy::Model
	IL_2427: ldfld class EnemySpecial[] Enemy::Specials
	IL_242c: ldarg.0
	IL_242d: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_2432: ldelem.ref
	IL_2433: ldfld valuetype LootRule EnemySpecial::RuleForInRunLoot
	IL_2438: ldarg.0
	IL_2439: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_243e: ldfld class Enemy InGameEnemy::Model
	IL_2443: ldfld class EnemySpecial[] Enemy::Specials
	IL_2448: ldarg.0
	IL_2449: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_244e: ldelem.ref
	IL_244f: ldfld int32 EnemySpecial::RandomInRunAmt
	IL_2454: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::AddInRunLoot(class InRunLoot[], valuetype LootRule, int32)
	IL_2459: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_245e: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 			<>1__state = 19;
	IL_2463: ldarg.0
	IL_2464: ldc.i4.s 19
	IL_2466: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 			return true;
	IL_246b: ldc.i4.1
	IL_246c: ret

	// 		<>1__state = -1;
	IL_246d: ldarg.0
	IL_246e: ldc.i4.m1
	IL_246f: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_4578;
	IL_2474: br IL_4578

	// 		if (gamePlayer.CanPlayDefense(enemy.Model.Specials[specialIndex].Ranged))
	IL_2479: ldloc.1
	IL_247a: ldarg.0
	IL_247b: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_2480: ldfld class Enemy InGameEnemy::Model
	IL_2485: ldfld class EnemySpecial[] Enemy::Specials
	IL_248a: ldarg.0
	IL_248b: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_2490: ldelem.ref
	IL_2491: ldfld bool EnemySpecial::Ranged
	IL_2496: call instance bool GamePlayer::CanPlayDefense(bool)
	IL_249b: brfalse IL_3d47

	// 			gamePlayer.CurrentStage = GameStage.PickDefense;
	IL_24a0: ldloc.1
	IL_24a1: ldc.i4.5
	IL_24a2: stfld valuetype GameStage GamePlayer::CurrentStage
	// 			<prevEndTurnButton>5__3 = gamePlayer.Stats.Graphics.EndTurnButtonText.text;
	IL_24a7: ldarg.0
	IL_24a8: ldloc.1
	IL_24a9: ldfld class PlayerStats GamePlayer::Stats
	IL_24ae: ldfld class PlayerStatsGraphics PlayerStats::Graphics
	IL_24b3: ldfld class [UnityEngine.UI]UnityEngine.UI.Text PlayerStatsGraphics::EndTurnButtonText
	IL_24b8: callvirt instance string [UnityEngine.UI]UnityEngine.UI.Text::get_text()
	IL_24bd: stfld string GamePlayer/'<ActivateEnemySpecial>d__204'::'<prevEndTurnButton>5__3'
	// 			gamePlayer.Stats.Graphics.EndTurnButtonText.text = "Pass";
	IL_24c2: ldloc.1
	IL_24c3: ldfld class PlayerStats GamePlayer::Stats
	IL_24c8: ldfld class PlayerStatsGraphics PlayerStats::Graphics
	IL_24cd: ldfld class [UnityEngine.UI]UnityEngine.UI.Text PlayerStatsGraphics::EndTurnButtonText
	IL_24d2: ldstr "Pass"
	IL_24d7: callvirt instance void [UnityEngine.UI]UnityEngine.UI.Text::set_text(string)
	// 			gamePlayer.Pointer.SetCardsActive(cardsActive: true);
	IL_24dc: ldloc.1
	IL_24dd: ldfld class CardPointer GamePlayer::Pointer
	IL_24e2: ldc.i4.1
	IL_24e3: callvirt instance void CardPointer::SetCardsActive(bool)
	// 			gamePlayer.Pointer.SetEnemiesActive(enemiesActive: true);
	IL_24e8: ldloc.1
	IL_24e9: ldfld class CardPointer GamePlayer::Pointer
	IL_24ee: ldc.i4.1
	IL_24ef: callvirt instance void CardPointer::SetEnemiesActive(bool)
	// 			gamePlayer.CurrentEnemyRanged = enemy.Model.Specials[specialIndex].Ranged;
	IL_24f4: ldloc.1
	IL_24f5: ldarg.0
	IL_24f6: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_24fb: ldfld class Enemy InGameEnemy::Model
	IL_2500: ldfld class EnemySpecial[] Enemy::Specials
	IL_2505: ldarg.0
	IL_2506: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_250b: ldelem.ref
	IL_250c: ldfld bool EnemySpecial::Ranged
	IL_2511: stfld bool GamePlayer::CurrentEnemyRanged
	// 			if ((bool)gamePlayer.SelectCardText)
	IL_2516: ldloc.1
	IL_2517: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectCardText
	IL_251c: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_2521: brfalse IL_3d36

	// 				gamePlayer.SelectCardText.SetActive(value: true);
	IL_2526: ldloc.1
	IL_2527: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectCardText
	IL_252c: ldc.i4.1
	IL_252d: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// 			goto IL_3d36;
	IL_2532: br IL_3d36

	// 			if (gamePlayer.Focus)
	IL_2537: ldloc.1
	IL_2538: ldfld bool GamePlayer::Focus
	IL_253d: brfalse IL_25e4

	// 				int num2 = Mathf.RoundToInt((float)gamePlayer.Stats.MaxStamina * gamePlayer.MulliganCosts[Mathf.Clamp(gamePlayer.MulliganUses, 0, gamePlayer.MulliganCosts.Length - 1)]);
	IL_2542: ldloc.1
	IL_2543: ldfld class PlayerStats GamePlayer::Stats
	IL_2548: ldfld int32 PlayerStats::MaxStamina
	IL_254d: conv.r4
	IL_254e: ldloc.1
	IL_254f: ldfld float32[] GamePlayer::MulliganCosts
	IL_2554: ldloc.1
	IL_2555: ldfld int32 GamePlayer::MulliganUses
	IL_255a: ldc.i4.0
	IL_255b: ldloc.1
	IL_255c: ldfld float32[] GamePlayer::MulliganCosts
	IL_2561: ldlen
	IL_2562: conv.i4
	IL_2563: ldc.i4.1
	IL_2564: sub
	IL_2565: call int32 [UnityEngine.CoreModule]UnityEngine.Mathf::Clamp(int32, int32, int32)
	IL_256a: ldelem.r4
	IL_256b: mul
	IL_256c: call int32 [UnityEngine.CoreModule]UnityEngine.Mathf::RoundToInt(float32)
	IL_2571: stloc.s 20
	// 				if (num2 < 1)
	IL_2573: ldloc.s 20
	IL_2575: ldc.i4.1
	IL_2576: bge.s IL_257b

	// 					num2 = 1;
	IL_2578: ldc.i4.1
	IL_2579: stloc.s 20

	// 				gamePlayer.Stats.CurrentStamina -= num2;
	IL_257b: ldloc.1
	IL_257c: ldfld class PlayerStats GamePlayer::Stats
	IL_2581: dup
	IL_2582: ldfld int32 PlayerStats::CurrentStamina
	IL_2587: ldloc.s 20
	IL_2589: sub
	IL_258a: stfld int32 PlayerStats::CurrentStamina
	// 				gamePlayer.StartCoroutine(gamePlayer.PlayStaminaChangeFeedback(num2, positive: false, gamePlayer.PlayedCardPos.position, gamePlayer.Stats.CurrentStamina));
	IL_258f: ldloc.1
	IL_2590: ldloc.1
	IL_2591: ldloc.s 20
	IL_2593: ldc.i4.0
	IL_2594: ldloc.1
	IL_2595: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_259a: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_259f: ldloc.1
	IL_25a0: ldfld class PlayerStats GamePlayer::Stats
	IL_25a5: ldfld int32 PlayerStats::CurrentStamina
	IL_25aa: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayStaminaChangeFeedback(int32, bool, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, int32)
	IL_25af: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_25b4: pop
	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.DoMulligan());
	IL_25b5: ldarg.0
	IL_25b6: ldloc.1
	IL_25b7: ldloc.1
	IL_25b8: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::DoMulligan()
	IL_25bd: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_25c2: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 20;
	IL_25c7: ldarg.0
	IL_25c8: ldc.i4.s 20
	IL_25ca: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_25cf: ldc.i4.1
	IL_25d0: ret

	// 		<>1__state = -1;
	IL_25d1: ldarg.0
	IL_25d2: ldc.i4.m1
	IL_25d3: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		gamePlayer.Focus = false;
	IL_25d8: ldloc.1
	IL_25d9: ldc.i4.0
	IL_25da: stfld bool GamePlayer::Focus
	// 		goto IL_3d36;
	IL_25df: br IL_3d36

	// 			if (gamePlayer.CheatRestart)
	IL_25e4: ldloc.1
	IL_25e5: ldfld bool GamePlayer::CheatRestart
	IL_25ea: brfalse.s IL_25fb

	// 				gamePlayer.StartCoroutine(gamePlayer.RestartRoom());
	IL_25ec: ldloc.1
	IL_25ed: ldloc.1
	IL_25ee: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::RestartRoom()
	IL_25f3: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_25f8: pop
	// 				return false;
	IL_25f9: ldc.i4.0
	IL_25fa: ret

	// 			if (gamePlayer.Stats.ItemEffectToPlay != null)
	IL_25fb: ldloc.1
	IL_25fc: ldfld class PlayerStats GamePlayer::Stats
	IL_2601: ldfld class Card PlayerStats::ItemEffectToPlay
	IL_2606: ldnull
	IL_2607: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_260c: brfalse IL_2848

	// 				if (gamePlayer.Stats.ItemEffectToPlay.RestartsRoom && (bool)gamePlayer.RestartRoomPopup)
	IL_2611: ldloc.1
	IL_2612: ldfld class PlayerStats GamePlayer::Stats
	IL_2617: ldfld class Card PlayerStats::ItemEffectToPlay
	IL_261c: ldfld bool Card::RestartsRoom
	IL_2621: brfalse IL_26bb

	IL_2626: ldloc.1
	IL_2627: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::RestartRoomPopup
	IL_262c: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_2631: brfalse IL_26bb

	// 					gamePlayer.RestartRoomPopup.SetActive(value: true);
	IL_2636: ldloc.1
	IL_2637: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::RestartRoomPopup
	IL_263c: ldc.i4.1
	IL_263d: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// 					goto IL_265c;
	IL_2642: br.s IL_265c

	// 			<>2__current = null;
	IL_2644: ldarg.0
	IL_2645: ldnull
	IL_2646: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 			<>1__state = 21;
	IL_264b: ldarg.0
	IL_264c: ldc.i4.s 21
	IL_264e: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 			return true;
	IL_2653: ldc.i4.1
	IL_2654: ret

	// 		<>1__state = -1;
	IL_2655: ldarg.0
	IL_2656: ldc.i4.m1
	IL_2657: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'

	// 		if (gamePlayer.RestartRoomPopup.activeInHierarchy)
	IL_265c: ldloc.1
	IL_265d: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::RestartRoomPopup
	IL_2662: callvirt instance bool [UnityEngine.CoreModule]UnityEngine.GameObject::get_activeInHierarchy()
	IL_2667: brtrue.s IL_2644

	// 		if (gamePlayer.CheatRestart)
	IL_2669: ldloc.1
	IL_266a: ldfld bool GamePlayer::CheatRestart
	IL_266f: brfalse.s IL_2680

	// 			gamePlayer.StartCoroutine(gamePlayer.RestartRoom());
	IL_2671: ldloc.1
	IL_2672: ldloc.1
	IL_2673: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::RestartRoom()
	IL_2678: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_267d: pop
	// 			return false;
	IL_267e: ldc.i4.0
	IL_267f: ret

	// 		gamePlayer.CurrentUsedItem.CurrentUses++;
	IL_2680: ldloc.1
	IL_2681: ldfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	IL_2686: dup
	IL_2687: ldfld int32 InGamePassiveEquipment::CurrentUses
	IL_268c: ldc.i4.1
	IL_268d: add
	IL_268e: stfld int32 InGamePassiveEquipment::CurrentUses
	// 		gamePlayer.Stats.ItemEffectToPlay = null;
	IL_2693: ldloc.1
	IL_2694: ldfld class PlayerStats GamePlayer::Stats
	IL_2699: ldnull
	IL_269a: stfld class Card PlayerStats::ItemEffectToPlay
	// 		gamePlayer.CurrentUsedItem = null;
	IL_269f: ldloc.1
	IL_26a0: ldnull
	IL_26a1: stfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	// 		gamePlayer.Stats.Graphics.UpdateInventory();
	IL_26a6: ldloc.1
	IL_26a7: ldfld class PlayerStats GamePlayer::Stats
	IL_26ac: ldfld class PlayerStatsGraphics PlayerStats::Graphics
	IL_26b1: callvirt instance void PlayerStatsGraphics::UpdateInventory()
	// 		goto IL_3d1e;
	IL_26b6: br IL_3d1e

	// 				if ((bool)gamePlayer.itemEffectCard && (bool)gamePlayer.itemEffectCard.gameObject)
	IL_26bb: ldloc.1
	IL_26bc: ldfld class InGameCard GamePlayer::itemEffectCard
	IL_26c1: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_26c6: brfalse.s IL_26ea

	IL_26c8: ldloc.1
	IL_26c9: ldfld class InGameCard GamePlayer::itemEffectCard
	IL_26ce: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_26d3: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_26d8: brfalse.s IL_26ea

	// 					Object.Destroy(gamePlayer.itemEffectCard.gameObject);
	IL_26da: ldloc.1
	IL_26db: ldfld class InGameCard GamePlayer::itemEffectCard
	IL_26e0: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_26e5: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

	// 				gamePlayer.itemEffectCard = gamePlayer.Stats.ItemEffectToPlay.SpawnCard(instantiate: true);
	IL_26ea: ldloc.1
	IL_26eb: ldloc.1
	IL_26ec: ldfld class PlayerStats GamePlayer::Stats
	IL_26f1: ldfld class Card PlayerStats::ItemEffectToPlay
	IL_26f6: ldc.i4.1
	IL_26f7: callvirt instance class InGameCard Card::SpawnCard(bool)
	IL_26fc: stfld class InGameCard GamePlayer::itemEffectCard
	// 				gamePlayer.itemEffectCard.Graphics.EffectsOriginPos.transform.position = gamePlayer.CurrentUsedItem.transform.position;
	IL_2701: ldloc.1
	IL_2702: ldfld class InGameCard GamePlayer::itemEffectCard
	IL_2707: ldfld class CardGraphics InGameCard::Graphics
	IL_270c: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform CardGraphics::EffectsOriginPos
	IL_2711: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_2716: ldloc.1
	IL_2717: ldfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	IL_271c: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_2721: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_2726: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 				if ((bool)gamePlayer.TextPrefabs.EnemySpecial)
	IL_272b: ldloc.1
	IL_272c: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_2731: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_2736: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_273b: brfalse.s IL_2770

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, gamePlayer.itemEffectCard.Model.InGameName, gamePlayer.PlayedCardPos.position));
	IL_273d: ldloc.1
	IL_273e: ldloc.1
	IL_273f: ldloc.1
	IL_2740: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_2745: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_274a: ldloc.1
	IL_274b: ldfld class InGameCard GamePlayer::itemEffectCard
	IL_2750: ldfld class Card InGameCard::Model
	IL_2755: ldfld string Card::InGameName
	IL_275a: ldloc.1
	IL_275b: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_2760: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_2765: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_276a: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_276f: pop

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayDefenseCard(gamePlayer.itemEffectCard, enemy, specialIndex, specialUse: true, ignoreChain: false, <onImpactLoot>5__11.ToArray()));
	IL_2770: ldarg.0
	IL_2771: ldloc.1
	IL_2772: ldloc.1
	IL_2773: ldloc.1
	IL_2774: ldfld class InGameCard GamePlayer::itemEffectCard
	IL_2779: ldarg.0
	IL_277a: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_277f: ldarg.0
	IL_2780: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_2785: ldc.i4.1
	IL_2786: ldc.i4.0
	IL_2787: ldarg.0
	IL_2788: ldfld class [netstandard]System.Collections.Generic.List`1<class InRunLoot> GamePlayer/'<ActivateEnemySpecial>d__204'::'<onImpactLoot>5__11'
	IL_278d: callvirt instance !0[] class [netstandard]System.Collections.Generic.List`1<class InRunLoot>::ToArray()
	IL_2792: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayDefenseCard(class InGameCard, class InGameEnemy, int32, bool, bool, class InRunLoot[])
	IL_2797: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_279c: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 22;
	IL_27a1: ldarg.0
	IL_27a2: ldc.i4.s 22
	IL_27a4: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_27a9: ldc.i4.1
	IL_27aa: ret

	// 		<>1__state = -1;
	IL_27ab: ldarg.0
	IL_27ac: ldc.i4.m1
	IL_27ad: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		if ((bool)gamePlayer.alternateMovedCard && Input.GetMouseButton(0))
	IL_27b2: ldloc.1
	IL_27b3: ldfld class InGameCard GamePlayer::alternateMovedCard
	IL_27b8: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_27bd: brfalse.s IL_2819

	IL_27bf: ldc.i4.0
	IL_27c0: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButton(int32)
	IL_27c5: brfalse.s IL_2819

	// 			gamePlayer.movedCard = gamePlayer.alternateMovedCard;
	IL_27c7: ldloc.1
	IL_27c8: ldloc.1
	IL_27c9: ldfld class InGameCard GamePlayer::alternateMovedCard
	IL_27ce: stfld class InGameCard GamePlayer::movedCard
	// 			gamePlayer.movedCardInitialPos = gamePlayer.movedCard.transform.position;
	IL_27d3: ldloc.1
	IL_27d4: ldloc.1
	IL_27d5: ldfld class InGameCard GamePlayer::movedCard
	IL_27da: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_27df: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_27e4: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Implicit(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_27e9: stfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 GamePlayer::movedCardInitialPos
	// 			gamePlayer.movedCardOffset = gamePlayer.movedCard.transform.position - gamePlayer.Pointer.transform.position;
	IL_27ee: ldloc.1
	IL_27ef: ldloc.1
	IL_27f0: ldfld class InGameCard GamePlayer::movedCard
	IL_27f5: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_27fa: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_27ff: ldloc.1
	IL_2800: ldfld class CardPointer GamePlayer::Pointer
	IL_2805: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_280a: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_280f: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_2814: stfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::movedCardOffset

	// 		gamePlayer.alternateMovedCard = null;
	IL_2819: ldloc.1
	IL_281a: ldnull
	IL_281b: stfld class InGameCard GamePlayer::alternateMovedCard
	// 		gamePlayer.Stats.ItemEffectToPlay = null;
	IL_2820: ldloc.1
	IL_2821: ldfld class PlayerStats GamePlayer::Stats
	IL_2826: ldnull
	IL_2827: stfld class Card PlayerStats::ItemEffectToPlay
	// 		gamePlayer.CurrentUsedItem = null;
	IL_282c: ldloc.1
	IL_282d: ldnull
	IL_282e: stfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	// 		gamePlayer.Stats.Graphics.UpdateInventory();
	IL_2833: ldloc.1
	IL_2834: ldfld class PlayerStats GamePlayer::Stats
	IL_2839: ldfld class PlayerStatsGraphics PlayerStats::Graphics
	IL_283e: callvirt instance void PlayerStatsGraphics::UpdateInventory()
	// 		goto IL_3d1e;
	IL_2843: br IL_3d1e

	// 			if (gamePlayer.PassDefense || gamePlayer.CheckPassAllDefense(gamePlayer.TotalDamageTaken(<directDamage>5__12, enemy.Model.Specials[specialIndex].DirectArmorPiercing)) || !gamePlayer.CanPlayDefense(enemy.Model.Specials[specialIndex].Ranged))
	IL_2848: ldloc.1
	IL_2849: ldfld bool GamePlayer::PassDefense
	IL_284e: brtrue.s IL_28a7

	IL_2850: ldloc.1
	IL_2851: ldloc.1
	IL_2852: ldarg.0
	IL_2853: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<directDamage>5__12'
	IL_2858: ldarg.0
	IL_2859: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_285e: ldfld class Enemy InGameEnemy::Model
	IL_2863: ldfld class EnemySpecial[] Enemy::Specials
	IL_2868: ldarg.0
	IL_2869: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_286e: ldelem.ref
	IL_286f: ldfld int32 EnemySpecial::DirectArmorPiercing
	IL_2874: call instance int32 GamePlayer::TotalDamageTaken(int32, int32)
	IL_2879: call instance bool GamePlayer::CheckPassAllDefense(int32)
	IL_287e: brtrue.s IL_28a7

	// 				if ((bool)gamePlayer.SelectCardText)
	IL_2880: ldloc.1
	IL_2881: ldarg.0
	IL_2882: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_2887: ldfld class Enemy InGameEnemy::Model
	IL_288c: ldfld class EnemySpecial[] Enemy::Specials
	IL_2891: ldarg.0
	IL_2892: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_2897: ldelem.ref
	IL_2898: ldfld bool EnemySpecial::Ranged
	IL_289d: call instance bool GamePlayer::CanPlayDefense(bool)
	IL_28a2: brtrue IL_3148

	IL_28a7: ldloc.1
	IL_28a8: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectCardText
	IL_28ad: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_28b2: brfalse.s IL_28c0

	// 					gamePlayer.SelectCardText.SetActive(value: false);
	IL_28b4: ldloc.1
	IL_28b5: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectCardText
	IL_28ba: ldc.i4.0
	IL_28bb: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)

	// 				if (enemy.CurrentHP > 0)
	IL_28c0: ldarg.0
	IL_28c1: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_28c6: ldfld int32 InGameEnemy::CurrentHP
	IL_28cb: ldc.i4.0
	IL_28cc: ble IL_30f1

	// 					if (gamePlayer.CurrentSelfEffects.Count > 0)
	IL_28d1: ldloc.1
	IL_28d2: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_28d7: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_28dc: ldc.i4.0
	IL_28dd: ble IL_2970

	// 						for (int i = 0; i < gamePlayer.CurrentSelfEffects.Count; i++)
	IL_28e2: ldc.i4.0
	IL_28e3: stloc.s 22
	// 							if (gamePlayer.CurrentSelfEffects[i].DurationType == SelfEffectDurationTypes.HitsOnlyWhenNotDefending)
	IL_28e5: br.s IL_295e
	// loop start (head: IL_295e)
		IL_28e7: ldloc.1
		IL_28e8: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_28ed: ldloc.s 22
		IL_28ef: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_28f4: ldfld valuetype SelfEffectDurationTypes SelfEffect::DurationType
		IL_28f9: ldc.i4.2
		IL_28fa: bne.un.s IL_2958

		// 								gamePlayer.CurrentSelfEffects[i].Duration--;
		IL_28fc: ldloc.1
		IL_28fd: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_2902: ldloc.s 22
		IL_2904: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_2909: dup
		IL_290a: ldfld int32 SelfEffect::Duration
		IL_290f: ldc.i4.1
		IL_2910: sub
		IL_2911: stfld int32 SelfEffect::Duration
		// 								if ((bool)gamePlayer.CurrentSelfEffects[i].AssociatedFeedback)
		IL_2916: ldloc.1
		IL_2917: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_291c: ldloc.s 22
		IL_291e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_2923: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_2928: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_292d: brfalse.s IL_2958

		// 									gamePlayer.CurrentSelfEffects[i].AssociatedFeedback.UpdateDuration(gamePlayer.CurrentSelfEffects[i].Duration);
		IL_292f: ldloc.1
		IL_2930: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_2935: ldloc.s 22
		IL_2937: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_293c: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_2941: ldloc.1
		IL_2942: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_2947: ldloc.s 22
		IL_2949: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_294e: ldfld int32 SelfEffect::Duration
		IL_2953: callvirt instance void SpecialEffectsGraphics::UpdateDuration(int32)

		// 						for (int i = 0; i < gamePlayer.CurrentSelfEffects.Count; i++)
		IL_2958: ldloc.s 22
		IL_295a: ldc.i4.1
		IL_295b: add
		IL_295c: stloc.s 22

		// 						for (int i = 0; i < gamePlayer.CurrentSelfEffects.Count; i++)
		IL_295e: ldloc.s 22
		IL_2960: ldloc.1
		IL_2961: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_2966: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
		IL_296b: blt IL_28e7
	// end loop

	// 					int absorbedAmt = <directDamage>5__12 - gamePlayer.TotalDamageTaken(<directDamage>5__12, enemy.Model.Specials[specialIndex].DirectArmorPiercing);
	IL_2970: ldarg.0
	IL_2971: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<directDamage>5__12'
	IL_2976: ldloc.1
	IL_2977: ldarg.0
	IL_2978: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<directDamage>5__12'
	IL_297d: ldarg.0
	IL_297e: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_2983: ldfld class Enemy InGameEnemy::Model
	IL_2988: ldfld class EnemySpecial[] Enemy::Specials
	IL_298d: ldarg.0
	IL_298e: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_2993: ldelem.ref
	IL_2994: ldfld int32 EnemySpecial::DirectArmorPiercing
	IL_2999: call instance int32 GamePlayer::TotalDamageTaken(int32, int32)
	IL_299e: sub
	IL_299f: stloc.s 21
	// 					gamePlayer.Stats.CurrentHP -= gamePlayer.TotalDamageTaken(<directDamage>5__12, enemy.Model.Specials[specialIndex].DirectArmorPiercing);
	IL_29a1: ldloc.1
	IL_29a2: ldfld class PlayerStats GamePlayer::Stats
	IL_29a7: dup
	IL_29a8: ldfld int32 PlayerStats::CurrentHP
	IL_29ad: ldloc.1
	IL_29ae: ldarg.0
	IL_29af: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<directDamage>5__12'
	IL_29b4: ldarg.0
	IL_29b5: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_29ba: ldfld class Enemy InGameEnemy::Model
	IL_29bf: ldfld class EnemySpecial[] Enemy::Specials
	IL_29c4: ldarg.0
	IL_29c5: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_29ca: ldelem.ref
	IL_29cb: ldfld int32 EnemySpecial::DirectArmorPiercing
	IL_29d0: call instance int32 GamePlayer::TotalDamageTaken(int32, int32)
	IL_29d5: sub
	IL_29d6: stfld int32 PlayerStats::CurrentHP
	// 					gamePlayer.StartCoroutine(gamePlayer.PlayHealthChangeFeedback(gamePlayer.TotalDamageTaken(<directDamage>5__12, enemy.Model.Specials[specialIndex].DirectArmorPiercing), positive: false, absorbedAmt, noCard: true, enemy.transform.position - Vector3.up * enemy.Graphics.Height, gamePlayer.Stats.CurrentHP));
	IL_29db: ldloc.1
	IL_29dc: ldloc.1
	IL_29dd: ldloc.1
	IL_29de: ldarg.0
	IL_29df: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<directDamage>5__12'
	IL_29e4: ldarg.0
	IL_29e5: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_29ea: ldfld class Enemy InGameEnemy::Model
	IL_29ef: ldfld class EnemySpecial[] Enemy::Specials
	IL_29f4: ldarg.0
	IL_29f5: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_29fa: ldelem.ref
	IL_29fb: ldfld int32 EnemySpecial::DirectArmorPiercing
	IL_2a00: call instance int32 GamePlayer::TotalDamageTaken(int32, int32)
	IL_2a05: ldc.i4.0
	IL_2a06: ldloc.s 21
	IL_2a08: ldc.i4.1
	IL_2a09: ldarg.0
	IL_2a0a: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_2a0f: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_2a14: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_2a19: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_up()
	IL_2a1e: ldarg.0
	IL_2a1f: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_2a24: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_2a29: callvirt instance float32 EnemyGraphics::get_Height()
	IL_2a2e: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Multiply(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_2a33: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_2a38: ldloc.1
	IL_2a39: ldfld class PlayerStats GamePlayer::Stats
	IL_2a3e: ldfld int32 PlayerStats::CurrentHP
	IL_2a43: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayHealthChangeFeedback(int32, bool, int32, bool, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, int32)
	IL_2a48: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_2a4d: pop
	// 					if (gamePlayer.TotalDamageTaken(<directDamage>5__12, enemy.Model.Specials[specialIndex].DirectArmorPiercing) > 0 || enemy.Model.Specials[specialIndex].DirectDamageToPlayer == 0)
	IL_2a4e: ldloc.1
	IL_2a4f: ldarg.0
	IL_2a50: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<directDamage>5__12'
	IL_2a55: ldarg.0
	IL_2a56: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_2a5b: ldfld class Enemy InGameEnemy::Model
	IL_2a60: ldfld class EnemySpecial[] Enemy::Specials
	IL_2a65: ldarg.0
	IL_2a66: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_2a6b: ldelem.ref
	IL_2a6c: ldfld int32 EnemySpecial::DirectArmorPiercing
	IL_2a71: call instance int32 GamePlayer::TotalDamageTaken(int32, int32)
	IL_2a76: ldc.i4.0
	IL_2a77: bgt.s IL_2a9a

	IL_2a79: ldarg.0
	IL_2a7a: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_2a7f: ldfld class Enemy InGameEnemy::Model
	IL_2a84: ldfld class EnemySpecial[] Enemy::Specials
	IL_2a89: ldarg.0
	IL_2a8a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_2a8f: ldelem.ref
	IL_2a90: ldfld int32 EnemySpecial::DirectDamageToPlayer
	IL_2a95: brtrue IL_2b32

	// 						gamePlayer.Stats.CurrentStamina -= enemy.Model.Specials[specialIndex].DirectStaminaDrain;
	IL_2a9a: ldloc.1
	IL_2a9b: ldfld class PlayerStats GamePlayer::Stats
	IL_2aa0: dup
	IL_2aa1: ldfld int32 PlayerStats::CurrentStamina
	IL_2aa6: ldarg.0
	IL_2aa7: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_2aac: ldfld class Enemy InGameEnemy::Model
	IL_2ab1: ldfld class EnemySpecial[] Enemy::Specials
	IL_2ab6: ldarg.0
	IL_2ab7: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_2abc: ldelem.ref
	IL_2abd: ldfld int32 EnemySpecial::DirectStaminaDrain
	IL_2ac2: sub
	IL_2ac3: stfld int32 PlayerStats::CurrentStamina
	// 						gamePlayer.StartCoroutine(gamePlayer.PlayStaminaChangeFeedback(enemy.Model.Specials[specialIndex].DirectStaminaDrain, positive: false, enemy.transform.position - Vector3.up * (enemy.Graphics.Height + 1f), gamePlayer.Stats.CurrentStamina));
	IL_2ac8: ldloc.1
	IL_2ac9: ldloc.1
	IL_2aca: ldarg.0
	IL_2acb: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_2ad0: ldfld class Enemy InGameEnemy::Model
	IL_2ad5: ldfld class EnemySpecial[] Enemy::Specials
	IL_2ada: ldarg.0
	IL_2adb: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_2ae0: ldelem.ref
	IL_2ae1: ldfld int32 EnemySpecial::DirectStaminaDrain
	IL_2ae6: ldc.i4.0
	IL_2ae7: ldarg.0
	IL_2ae8: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_2aed: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_2af2: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_2af7: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_up()
	IL_2afc: ldarg.0
	IL_2afd: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_2b02: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_2b07: callvirt instance float32 EnemyGraphics::get_Height()
	IL_2b0c: ldc.r4 1
	IL_2b11: add
	IL_2b12: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Multiply(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_2b17: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_2b1c: ldloc.1
	IL_2b1d: ldfld class PlayerStats GamePlayer::Stats
	IL_2b22: ldfld int32 PlayerStats::CurrentStamina
	IL_2b27: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayStaminaChangeFeedback(int32, bool, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, int32)
	IL_2b2c: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_2b31: pop

	// 					if (enemy.Model.Specials[specialIndex].DamageOverTimeToPlayer.Duration > 0 && gamePlayer.TotalDamageTaken(<directDamage>5__12, enemy.Model.Specials[specialIndex].DirectArmorPiercing) > 0)
	IL_2b32: ldarg.0
	IL_2b33: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_2b38: ldfld class Enemy InGameEnemy::Model
	IL_2b3d: ldfld class EnemySpecial[] Enemy::Specials
	IL_2b42: ldarg.0
	IL_2b43: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_2b48: ldelem.ref
	IL_2b49: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToPlayer
	IL_2b4e: ldfld int32 DamageOverTimeEffect::Duration
	IL_2b53: ldc.i4.0
	IL_2b54: ble IL_2da9

	IL_2b59: ldloc.1
	IL_2b5a: ldarg.0
	IL_2b5b: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<directDamage>5__12'
	IL_2b60: ldarg.0
	IL_2b61: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_2b66: ldfld class Enemy InGameEnemy::Model
	IL_2b6b: ldfld class EnemySpecial[] Enemy::Specials
	IL_2b70: ldarg.0
	IL_2b71: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_2b76: ldelem.ref
	IL_2b77: ldfld int32 EnemySpecial::DirectArmorPiercing
	IL_2b7c: call instance int32 GamePlayer::TotalDamageTaken(int32, int32)
	IL_2b81: ldc.i4.0
	IL_2b82: ble IL_2da9

	// 						SelfEffect selfEffect = new SelfEffect();
	IL_2b87: newobj instance void SelfEffect::.ctor()
	IL_2b8c: stloc.s 23
	// 						selfEffect.Duration = enemy.Model.Specials[specialIndex].DamageOverTimeToPlayer.Duration;
	IL_2b8e: ldloc.s 23
	IL_2b90: ldarg.0
	IL_2b91: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_2b96: ldfld class Enemy InGameEnemy::Model
	IL_2b9b: ldfld class EnemySpecial[] Enemy::Specials
	IL_2ba0: ldarg.0
	IL_2ba1: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_2ba6: ldelem.ref
	IL_2ba7: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToPlayer
	IL_2bac: ldfld int32 DamageOverTimeEffect::Duration
	IL_2bb1: stfld int32 SelfEffect::Duration
	// 						selfEffect.RegenHP = -enemy.Model.Specials[specialIndex].DamageOverTimeToPlayer.DamagePerTurn;
	IL_2bb6: ldloc.s 23
	IL_2bb8: ldarg.0
	IL_2bb9: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_2bbe: ldfld class Enemy InGameEnemy::Model
	IL_2bc3: ldfld class EnemySpecial[] Enemy::Specials
	IL_2bc8: ldarg.0
	IL_2bc9: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_2bce: ldelem.ref
	IL_2bcf: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToPlayer
	IL_2bd4: ldfld int32 DamageOverTimeEffect::DamagePerTurn
	IL_2bd9: neg
	IL_2bda: stfld int32 SelfEffect::RegenHP
	// 						selfEffect.InGameName = enemy.Model.Specials[specialIndex].DamageOverTimeToPlayer.EffectName;
	IL_2bdf: ldloc.s 23
	IL_2be1: ldarg.0
	IL_2be2: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_2be7: ldfld class Enemy InGameEnemy::Model
	IL_2bec: ldfld class EnemySpecial[] Enemy::Specials
	IL_2bf1: ldarg.0
	IL_2bf2: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_2bf7: ldelem.ref
	IL_2bf8: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToPlayer
	IL_2bfd: ldfld string DamageOverTimeEffect::EffectName
	IL_2c02: stfld string SelfEffect::InGameName
	// 						selfEffect.EffectName = enemy.Model.name + "_" + specialIndex;
	IL_2c07: ldloc.s 23
	IL_2c09: ldarg.0
	IL_2c0a: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_2c0f: ldfld class Enemy InGameEnemy::Model
	IL_2c14: callvirt instance string [UnityEngine.CoreModule]UnityEngine.Object::get_name()
	IL_2c19: ldstr "_"
	IL_2c1e: ldarg.0
	IL_2c1f: ldflda int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_2c24: call instance string [netstandard]System.Int32::ToString()
	IL_2c29: call string [netstandard]System.String::Concat(string, string, string)
	IL_2c2e: stfld string SelfEffect::EffectName
	// 						selfEffect.Stacks = enemy.Model.Specials[specialIndex].DamageOverTimeToPlayer.Stacks;
	IL_2c33: ldloc.s 23
	IL_2c35: ldarg.0
	IL_2c36: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_2c3b: ldfld class Enemy InGameEnemy::Model
	IL_2c40: ldfld class EnemySpecial[] Enemy::Specials
	IL_2c45: ldarg.0
	IL_2c46: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_2c4b: ldelem.ref
	IL_2c4c: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToPlayer
	IL_2c51: ldfld bool DamageOverTimeEffect::Stacks
	IL_2c56: stfld bool SelfEffect::Stacks
	// 						selfEffect.StackLimit = enemy.Model.Specials[specialIndex].DamageOverTimeToPlayer.StackLimit;
	IL_2c5b: ldloc.s 23
	IL_2c5d: ldarg.0
	IL_2c5e: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_2c63: ldfld class Enemy InGameEnemy::Model
	IL_2c68: ldfld class EnemySpecial[] Enemy::Specials
	IL_2c6d: ldarg.0
	IL_2c6e: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_2c73: ldelem.ref
	IL_2c74: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToPlayer
	IL_2c79: ldfld int32 DamageOverTimeEffect::StackLimit
	IL_2c7e: stfld int32 SelfEffect::StackLimit
	// 						selfEffect.Icon = enemy.Model.Specials[specialIndex].DamageOverTimeToPlayer.Icon;
	IL_2c83: ldloc.s 23
	IL_2c85: ldarg.0
	IL_2c86: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_2c8b: ldfld class Enemy InGameEnemy::Model
	IL_2c90: ldfld class EnemySpecial[] Enemy::Specials
	IL_2c95: ldarg.0
	IL_2c96: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_2c9b: ldelem.ref
	IL_2c9c: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToPlayer
	IL_2ca1: ldfld class [UnityEngine.CoreModule]UnityEngine.Sprite DamageOverTimeEffect::Icon
	IL_2ca6: stfld class [UnityEngine.CoreModule]UnityEngine.Sprite SelfEffect::Icon
	// 						selfEffect.ComingFromEnemy = true;
	IL_2cab: ldloc.s 23
	IL_2cad: ldc.i4.1
	IL_2cae: stfld bool SelfEffect::ComingFromEnemy
	// 						selfEffect.Description = "Inflicts [DAMAGE] " + Mathf.Abs(selfEffect.RegenHP) + " for " + selfEffect.Duration + " turns.";
	IL_2cb3: ldloc.s 23
	IL_2cb5: ldc.i4.5
	IL_2cb6: newarr [netstandard]System.String
	IL_2cbb: dup
	IL_2cbc: ldc.i4.0
	IL_2cbd: ldstr "Inflicts [DAMAGE] "
	IL_2cc2: stelem.ref
	IL_2cc3: dup
	IL_2cc4: ldc.i4.1
	IL_2cc5: ldloc.s 23
	IL_2cc7: ldfld int32 SelfEffect::RegenHP
	IL_2ccc: call int32 [UnityEngine.CoreModule]UnityEngine.Mathf::Abs(int32)
	IL_2cd1: stloc.s 10
	IL_2cd3: ldloca.s 10
	IL_2cd5: call instance string [netstandard]System.Int32::ToString()
	IL_2cda: stelem.ref
	IL_2cdb: dup
	IL_2cdc: ldc.i4.2
	IL_2cdd: ldstr " for "
	IL_2ce2: stelem.ref
	IL_2ce3: dup
	IL_2ce4: ldc.i4.3
	IL_2ce5: ldloc.s 23
	IL_2ce7: ldflda int32 SelfEffect::Duration
	IL_2cec: call instance string [netstandard]System.Int32::ToString()
	IL_2cf1: stelem.ref
	IL_2cf2: dup
	IL_2cf3: ldc.i4.4
	IL_2cf4: ldstr " turns."
	IL_2cf9: stelem.ref
	IL_2cfa: call string [netstandard]System.String::Concat(string[])
	IL_2cff: stfld string SelfEffect::Description
	// 						if (gamePlayer.CanAddSelfEffect(selfEffect.EffectName, selfEffect.Duration))
	IL_2d04: ldloc.1
	IL_2d05: ldloc.s 23
	IL_2d07: ldfld string SelfEffect::EffectName
	IL_2d0c: ldloc.s 23
	IL_2d0e: ldfld int32 SelfEffect::Duration
	IL_2d13: call instance bool GamePlayer::CanAddSelfEffect(string, int32)
	IL_2d18: brfalse IL_2da9

	// 							gamePlayer.CurrentSelfEffects.Add(selfEffect);
	IL_2d1d: ldloc.1
	IL_2d1e: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_2d23: ldloc.s 23
	IL_2d25: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::Add(!0)
	// 							if ((bool)selfEffect.Icon)
	IL_2d2a: ldloc.s 23
	IL_2d2c: ldfld class [UnityEngine.CoreModule]UnityEngine.Sprite SelfEffect::Icon
	IL_2d31: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_2d36: brfalse.s IL_2da9

	// 								SpecialEffectsGraphics specialEffectsGraphics = Object.Instantiate(gamePlayer.EffectPrefab);
	IL_2d38: ldloc.1
	IL_2d39: ldfld class SpecialEffectsGraphics GamePlayer::EffectPrefab
	IL_2d3e: call !!0 [UnityEngine.CoreModule]UnityEngine.Object::Instantiate<class SpecialEffectsGraphics>(!!0)
	IL_2d43: stloc.s 24
	// 								gamePlayer.CurrentEffectVisuals.Add(specialEffectsGraphics);
	IL_2d45: ldloc.1
	IL_2d46: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
	IL_2d4b: ldloc.s 24
	IL_2d4d: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Add(!0)
	// 								specialEffectsGraphics.transform.SetParent(gamePlayer.EffectsCardPos);
	IL_2d52: ldloc.s 24
	IL_2d54: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_2d59: ldloc.1
	IL_2d5a: ldfld class [UnityEngine.CoreModule]UnityEngine.RectTransform GamePlayer::EffectsCardPos
	IL_2d5f: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::SetParent(class [UnityEngine.CoreModule]UnityEngine.Transform)
	// 								specialEffectsGraphics.transform.SetAsFirstSibling();
	IL_2d64: ldloc.s 24
	IL_2d66: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_2d6b: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::SetAsFirstSibling()
	// 								specialEffectsGraphics.transform.localScale = Vector3.one;
	IL_2d70: ldloc.s 24
	IL_2d72: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_2d77: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_one()
	IL_2d7c: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_localScale(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 								gamePlayer.CurrentSelfEffects[gamePlayer.CurrentSelfEffects.Count - 1].AssociatedFeedback = specialEffectsGraphics;
	IL_2d81: ldloc.1
	IL_2d82: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_2d87: ldloc.1
	IL_2d88: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_2d8d: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_2d92: ldc.i4.1
	IL_2d93: sub
	IL_2d94: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
	IL_2d99: ldloc.s 24
	IL_2d9b: stfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
	// 								specialEffectsGraphics.Init(selfEffect);
	IL_2da0: ldloc.s 24
	IL_2da2: ldloc.s 23
	IL_2da4: callvirt instance void SpecialEffectsGraphics::Init(class SelfEffect)

	// 					if (enemy.Model.Specials[specialIndex].StunPlayer && gamePlayer.PlayerHand.Count > 0 && gamePlayer.willBeStunned(<directDamage>5__12, enemy.Model.Specials[specialIndex].DirectArmorPiercing, enemy))
	IL_2da9: ldarg.0
	IL_2daa: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_2daf: ldfld class Enemy InGameEnemy::Model
	IL_2db4: ldfld class EnemySpecial[] Enemy::Specials
	IL_2db9: ldarg.0
	IL_2dba: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_2dbf: ldelem.ref
	IL_2dc0: ldfld bool EnemySpecial::StunPlayer
	IL_2dc5: brfalse IL_3052

	IL_2dca: ldloc.1
	IL_2dcb: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_2dd0: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_2dd5: ldc.i4.0
	IL_2dd6: ble IL_3052

	IL_2ddb: ldloc.1
	IL_2ddc: ldarg.0
	IL_2ddd: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<directDamage>5__12'
	IL_2de2: ldarg.0
	IL_2de3: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_2de8: ldfld class Enemy InGameEnemy::Model
	IL_2ded: ldfld class EnemySpecial[] Enemy::Specials
	IL_2df2: ldarg.0
	IL_2df3: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_2df8: ldelem.ref
	IL_2df9: ldfld int32 EnemySpecial::DirectArmorPiercing
	IL_2dfe: ldarg.0
	IL_2dff: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_2e04: call instance bool GamePlayer::willBeStunned(int32, int32, class InGameEnemy)
	IL_2e09: brfalse IL_3052

	// 						<totalDmg>5__13 = Random.Range(0, gamePlayer.PlayerHand.Count);
	IL_2e0e: ldarg.0
	IL_2e0f: ldc.i4.0
	IL_2e10: ldloc.1
	IL_2e11: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_2e16: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_2e1b: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
	IL_2e20: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	// 						gamePlayer.PlayerHand[<totalDmg>5__13].Graphics.StartDiscardParticles();
	IL_2e25: ldloc.1
	IL_2e26: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_2e2b: ldarg.0
	IL_2e2c: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_2e31: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_2e36: ldfld class CardGraphics InGameCard::Graphics
	IL_2e3b: callvirt instance void CardGraphics::StartDiscardParticles()
	// 						if ((bool)gamePlayer.SoundObjects.DiscardCard)
	IL_2e40: ldloc.1
	IL_2e41: ldfld class GameSounds GamePlayer::SoundObjects
	IL_2e46: ldfld class RandomSoundPlay GameSounds::DiscardCard
	IL_2e4b: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_2e50: brfalse.s IL_2e62

	// 							gamePlayer.SoundObjects.DiscardCard.PlaySound();
	IL_2e52: ldloc.1
	IL_2e53: ldfld class GameSounds GamePlayer::SoundObjects
	IL_2e58: ldfld class RandomSoundPlay GameSounds::DiscardCard
	IL_2e5d: callvirt instance void RandomSoundPlay::PlaySound()

	// 						<>2__current = gamePlayer.StartCoroutine(CardAnimations.Shrink(gamePlayer.PlayerHand[<totalDmg>5__13].Graphics.gameObject, gamePlayer.CardTravellingTime));
	IL_2e62: ldarg.0
	IL_2e63: ldloc.1
	IL_2e64: ldloc.1
	IL_2e65: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_2e6a: ldarg.0
	IL_2e6b: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_2e70: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_2e75: ldfld class CardGraphics InGameCard::Graphics
	IL_2e7a: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_2e7f: ldloc.1
	IL_2e80: ldfld float32 GamePlayer::CardTravellingTime
	IL_2e85: call class [netstandard]System.Collections.IEnumerator CardAnimations::Shrink(class [UnityEngine.CoreModule]UnityEngine.GameObject, float32)
	IL_2e8a: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_2e8f: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 						<>1__state = 23;
	IL_2e94: ldarg.0
	IL_2e95: ldc.i4.s 23
	IL_2e97: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 						return true;
	IL_2e9c: ldc.i4.1
	IL_2e9d: ret

	// 		<>1__state = -1;
	IL_2e9e: ldarg.0
	IL_2e9f: ldc.i4.m1
	IL_2ea0: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		gamePlayer.PlayerHand[<totalDmg>5__13].Graphics.StopDiscardParticles();
	IL_2ea5: ldloc.1
	IL_2ea6: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_2eab: ldarg.0
	IL_2eac: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_2eb1: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_2eb6: ldfld class CardGraphics InGameCard::Graphics
	IL_2ebb: callvirt instance void CardGraphics::StopDiscardParticles()
	// 		gamePlayer.PlayerHand[<totalDmg>5__13].transform.position = gamePlayer.DeckPos.position;
	IL_2ec0: ldloc.1
	IL_2ec1: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_2ec6: ldarg.0
	IL_2ec7: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_2ecc: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_2ed1: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_2ed6: ldloc.1
	IL_2ed7: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::DeckPos
	IL_2edc: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_2ee1: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 		gamePlayer.PlayerHand[<totalDmg>5__13].Graphics.gameObject.SetActive(value: false);
	IL_2ee6: ldloc.1
	IL_2ee7: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_2eec: ldarg.0
	IL_2eed: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_2ef2: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_2ef7: ldfld class CardGraphics InGameCard::Graphics
	IL_2efc: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_2f01: ldc.i4.0
	IL_2f02: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// 		gamePlayer.PlayedCards.Add(gamePlayer.PlayerHand[<totalDmg>5__13]);
	IL_2f07: ldloc.1
	IL_2f08: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayedCards
	IL_2f0d: ldloc.1
	IL_2f0e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_2f13: ldarg.0
	IL_2f14: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_2f19: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_2f1e: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameCard>::Add(!0)
	// 		gamePlayer.PlayerHand.RemoveAt(<totalDmg>5__13);
	IL_2f23: ldloc.1
	IL_2f24: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_2f29: ldarg.0
	IL_2f2a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_2f2f: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameCard>::RemoveAt(int32)
	// 		if (gamePlayer.PlayerHand.Count > 0)
	IL_2f34: ldloc.1
	IL_2f35: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_2f3a: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_2f3f: ldc.i4.0
	IL_2f40: ble IL_3052

	// 			<k>5__16 = 0;
	IL_2f45: ldarg.0
	IL_2f46: ldc.i4.0
	IL_2f47: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	// 			goto IL_303c;
	IL_2f4c: br IL_303c

	// 			if (!(Vector2.SqrMagnitude((Vector2)gamePlayer.PlayerHand[<k>5__16].transform.position - (Vector2)gamePlayer.PlayedCardPos.position) <= 0.010000001f))
	IL_2f51: ldloc.1
	IL_2f52: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_2f57: ldarg.0
	IL_2f58: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_2f5d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_2f62: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_2f67: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_2f6c: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Implicit(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_2f71: ldloc.1
	IL_2f72: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_2f77: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_2f7c: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Implicit(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_2f81: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector2, valuetype [UnityEngine.CoreModule]UnityEngine.Vector2)
	IL_2f86: call float32 [UnityEngine.CoreModule]UnityEngine.Vector2::SqrMagnitude(valuetype [UnityEngine.CoreModule]UnityEngine.Vector2)
	IL_2f8b: ldc.r4 0.010000001
	IL_2f90: ble IL_302a

	// 				if (<k>5__16 == gamePlayer.PlayerHand.Count - 1)
	IL_2f95: ldarg.0
	IL_2f96: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_2f9b: ldloc.1
	IL_2f9c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_2fa1: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_2fa6: ldc.i4.1
	IL_2fa7: sub
	IL_2fa8: bne.un.s IL_2ff6

	// 					<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.PlayerHand[<k>5__16].gameObject, gamePlayer.CalculateCardPos(<k>5__16), gamePlayer.CardTravellingTime));
	IL_2faa: ldarg.0
	IL_2fab: ldloc.1
	IL_2fac: ldloc.1
	IL_2fad: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_2fb2: ldarg.0
	IL_2fb3: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_2fb8: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_2fbd: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_2fc2: ldloc.1
	IL_2fc3: ldarg.0
	IL_2fc4: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_2fc9: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_2fce: ldloc.1
	IL_2fcf: ldfld float32 GamePlayer::CardTravellingTime
	IL_2fd4: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_2fd9: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_2fde: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 					<>1__state = 24;
	IL_2fe3: ldarg.0
	IL_2fe4: ldc.i4.s 24
	IL_2fe6: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 					return true;
	IL_2feb: ldc.i4.1
	IL_2fec: ret

	// 		<>1__state = -1;
	IL_2fed: ldarg.0
	IL_2fee: ldc.i4.m1
	IL_2fef: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_302a;
	IL_2ff4: br.s IL_302a

	// 				gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.PlayerHand[<k>5__16].gameObject, gamePlayer.CalculateCardPos(<k>5__16), gamePlayer.CardTravellingTime));
	IL_2ff6: ldloc.1
	IL_2ff7: ldloc.1
	IL_2ff8: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_2ffd: ldarg.0
	IL_2ffe: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_3003: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_3008: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_300d: ldloc.1
	IL_300e: ldarg.0
	IL_300f: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_3014: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_3019: ldloc.1
	IL_301a: ldfld float32 GamePlayer::CardTravellingTime
	IL_301f: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_3024: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3029: pop

	// 		<k>5__16++;
	IL_302a: ldarg.0
	IL_302b: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_3030: stloc.s 10
	// 		if (<k>5__16 < gamePlayer.PlayerHand.Count)
	IL_3032: ldarg.0
	IL_3033: ldloc.s 10
	IL_3035: ldc.i4.1
	IL_3036: add
	IL_3037: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'

	IL_303c: ldarg.0
	IL_303d: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_3042: ldloc.1
	IL_3043: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_3048: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_304d: blt IL_2f51

	// 		if (gamePlayer.TotalDamageTaken(<directDamage>5__12, enemy.Model.Specials[specialIndex].DirectArmorPiercing) > 0 && <onImpactLoot>5__11.Count > 0)
	IL_3052: ldloc.1
	IL_3053: ldarg.0
	IL_3054: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<directDamage>5__12'
	IL_3059: ldarg.0
	IL_305a: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_305f: ldfld class Enemy InGameEnemy::Model
	IL_3064: ldfld class EnemySpecial[] Enemy::Specials
	IL_3069: ldarg.0
	IL_306a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_306f: ldelem.ref
	IL_3070: ldfld int32 EnemySpecial::DirectArmorPiercing
	IL_3075: call instance int32 GamePlayer::TotalDamageTaken(int32, int32)
	IL_307a: ldc.i4.0
	IL_307b: ble.s IL_30f1

	IL_307d: ldarg.0
	IL_307e: ldfld class [netstandard]System.Collections.Generic.List`1<class InRunLoot> GamePlayer/'<ActivateEnemySpecial>d__204'::'<onImpactLoot>5__11'
	IL_3083: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InRunLoot>::get_Count()
	IL_3088: ldc.i4.0
	IL_3089: ble.s IL_30f1

	// 			<>2__current = gamePlayer.StartCoroutine(gamePlayer.AddInRunLoot(<onImpactLoot>5__11.ToArray(), enemy.Model.Specials[specialIndex].RuleForInRunLoot, enemy.Model.Specials[specialIndex].RandomInRunAmt));
	IL_308b: ldarg.0
	IL_308c: ldloc.1
	IL_308d: ldloc.1
	IL_308e: ldarg.0
	IL_308f: ldfld class [netstandard]System.Collections.Generic.List`1<class InRunLoot> GamePlayer/'<ActivateEnemySpecial>d__204'::'<onImpactLoot>5__11'
	IL_3094: callvirt instance !0[] class [netstandard]System.Collections.Generic.List`1<class InRunLoot>::ToArray()
	IL_3099: ldarg.0
	IL_309a: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_309f: ldfld class Enemy InGameEnemy::Model
	IL_30a4: ldfld class EnemySpecial[] Enemy::Specials
	IL_30a9: ldarg.0
	IL_30aa: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_30af: ldelem.ref
	IL_30b0: ldfld valuetype LootRule EnemySpecial::RuleForInRunLoot
	IL_30b5: ldarg.0
	IL_30b6: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_30bb: ldfld class Enemy InGameEnemy::Model
	IL_30c0: ldfld class EnemySpecial[] Enemy::Specials
	IL_30c5: ldarg.0
	IL_30c6: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_30cb: ldelem.ref
	IL_30cc: ldfld int32 EnemySpecial::RandomInRunAmt
	IL_30d1: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::AddInRunLoot(class InRunLoot[], valuetype LootRule, int32)
	IL_30d6: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_30db: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 			<>1__state = 25;
	IL_30e0: ldarg.0
	IL_30e1: ldc.i4.s 25
	IL_30e3: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 			return true;
	IL_30e8: ldc.i4.1
	IL_30e9: ret

	// 		<>1__state = -1;
	IL_30ea: ldarg.0
	IL_30eb: ldc.i4.m1
	IL_30ec: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'

	// 		gamePlayer.LastPlayedCard = null;
	IL_30f1: ldloc.1
	IL_30f2: ldnull
	IL_30f3: stfld class Card GamePlayer::LastPlayedCard
	// 		if (gamePlayer.ChainCount > 0)
	IL_30f8: ldloc.1
	IL_30f9: ldfld int32 GamePlayer::ChainCount
	IL_30fe: ldc.i4.0
	IL_30ff: ble.s IL_3133

	// 			if (!gamePlayer.TutorialSetup.TutorialActive && !gamePlayer.TrainingParams)
	IL_3101: ldloc.1
	IL_3102: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_3107: ldfld bool TutorialObjects::TutorialActive
	IL_310c: brtrue.s IL_312c

	IL_310e: ldloc.1
	IL_310f: ldfld class TrainingProgram GamePlayer::TrainingParams
	IL_3114: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_3119: brtrue.s IL_312c

	// 				KartridgeStatsManager.SubmitStat("LongestChainPlayed", gamePlayer.ChainCount);
	IL_311b: ldstr "LongestChainPlayed"
	IL_3120: ldloc.1
	IL_3121: ldfld int32 GamePlayer::ChainCount
	IL_3126: conv.i8
	IL_3127: call void KartridgeStatsManager::SubmitStat(string, int64)

	// 			gamePlayer.ChainCount = 0;
	IL_312c: ldloc.1
	IL_312d: ldc.i4.0
	IL_312e: stfld int32 GamePlayer::ChainCount

	// 		gamePlayer.SecondToLastPlayedCard = null;
	IL_3133: ldloc.1
	IL_3134: ldnull
	IL_3135: stfld class Card GamePlayer::SecondToLastPlayedCard
	// 		gamePlayer.PassDefense = false;
	IL_313a: ldloc.1
	IL_313b: ldc.i4.0
	IL_313c: stfld bool GamePlayer::PassDefense
	// 		gamePlayer.CurrentStage = GameStage.EnemyTurn;
	IL_3141: ldloc.1
	IL_3142: ldc.i4.4
	IL_3143: stfld valuetype GameStage GamePlayer::CurrentStage

	// 		if (Input.GetMouseButtonDown(1) && (!gamePlayer.TutorialSetup.TutorialActive || gamePlayer.TutorialSetup.TutorialStep >= 9) && (bool)gamePlayer.Pointer.SelectedCard)
	IL_3148: ldc.i4.1
	IL_3149: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButtonDown(int32)
	IL_314e: brfalse IL_339f

	IL_3153: ldloc.1
	IL_3154: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_3159: ldfld bool TutorialObjects::TutorialActive
	IL_315e: brfalse.s IL_3172

	// (no C# code)
	IL_3160: ldloc.1
	IL_3161: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_3166: ldfld int32 TutorialObjects::TutorialStep
	IL_316b: ldc.i4.s 9
	IL_316d: blt IL_339f

	// 			if (gamePlayer.Pointer.SelectedCard.Graphics.ReadyToDiscard)
	IL_3172: ldloc.1
	IL_3173: ldfld class CardPointer GamePlayer::Pointer
	IL_3178: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_317d: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_3182: brfalse IL_339f

	IL_3187: ldloc.1
	IL_3188: ldfld class CardPointer GamePlayer::Pointer
	IL_318d: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_3192: ldfld class CardGraphics InGameCard::Graphics
	IL_3197: callvirt instance bool CardGraphics::get_ReadyToDiscard()
	IL_319c: brfalse IL_337a

	// 				gamePlayer.movedCard = gamePlayer.Pointer.SelectedCard;
	IL_31a1: ldloc.1
	IL_31a2: ldloc.1
	IL_31a3: ldfld class CardPointer GamePlayer::Pointer
	IL_31a8: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_31ad: stfld class InGameCard GamePlayer::movedCard
	// 				gamePlayer.CanDoMulligan = false;
	IL_31b2: ldloc.1
	IL_31b3: ldc.i4.0
	IL_31b4: stfld bool GamePlayer::CanDoMulligan
	// 				gamePlayer.movedCard.Graphics.StartDiscardParticles();
	IL_31b9: ldloc.1
	IL_31ba: ldfld class InGameCard GamePlayer::movedCard
	IL_31bf: ldfld class CardGraphics InGameCard::Graphics
	IL_31c4: callvirt instance void CardGraphics::StartDiscardParticles()
	// 				if ((bool)gamePlayer.SoundObjects.DiscardCard)
	IL_31c9: ldloc.1
	IL_31ca: ldfld class GameSounds GamePlayer::SoundObjects
	IL_31cf: ldfld class RandomSoundPlay GameSounds::DiscardCard
	IL_31d4: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_31d9: brfalse.s IL_31eb

	// 					gamePlayer.SoundObjects.DiscardCard.PlaySound();
	IL_31db: ldloc.1
	IL_31dc: ldfld class GameSounds GamePlayer::SoundObjects
	IL_31e1: ldfld class RandomSoundPlay GameSounds::DiscardCard
	IL_31e6: callvirt instance void RandomSoundPlay::PlaySound()

	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.Shrink(gamePlayer.movedCard.Graphics.gameObject, gamePlayer.CardTravellingTime));
	IL_31eb: ldarg.0
	IL_31ec: ldloc.1
	IL_31ed: ldloc.1
	IL_31ee: ldfld class InGameCard GamePlayer::movedCard
	IL_31f3: ldfld class CardGraphics InGameCard::Graphics
	IL_31f8: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_31fd: ldloc.1
	IL_31fe: ldfld float32 GamePlayer::CardTravellingTime
	IL_3203: call class [netstandard]System.Collections.IEnumerator CardAnimations::Shrink(class [UnityEngine.CoreModule]UnityEngine.GameObject, float32)
	IL_3208: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_320d: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 26;
	IL_3212: ldarg.0
	IL_3213: ldc.i4.s 26
	IL_3215: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_321a: ldc.i4.1
	IL_321b: ret

	// 		<>1__state = -1;
	IL_321c: ldarg.0
	IL_321d: ldc.i4.m1
	IL_321e: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		gamePlayer.movedCard.Graphics.StopDiscardParticles();
	IL_3223: ldloc.1
	IL_3224: ldfld class InGameCard GamePlayer::movedCard
	IL_3229: ldfld class CardGraphics InGameCard::Graphics
	IL_322e: callvirt instance void CardGraphics::StopDiscardParticles()
	// 		gamePlayer.movedCard.Graphics.CancelDiscard();
	IL_3233: ldloc.1
	IL_3234: ldfld class InGameCard GamePlayer::movedCard
	IL_3239: ldfld class CardGraphics InGameCard::Graphics
	IL_323e: callvirt instance void CardGraphics::CancelDiscard()
	// 		gamePlayer.PlayerHand.Remove(gamePlayer.movedCard);
	IL_3243: ldloc.1
	IL_3244: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_3249: ldloc.1
	IL_324a: ldfld class InGameCard GamePlayer::movedCard
	IL_324f: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameCard>::Remove(!0)
	IL_3254: pop
	// 		gamePlayer.movedCard.transform.position = gamePlayer.DeckPos.position;
	IL_3255: ldloc.1
	IL_3256: ldfld class InGameCard GamePlayer::movedCard
	IL_325b: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_3260: ldloc.1
	IL_3261: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::DeckPos
	IL_3266: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_326b: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 		gamePlayer.movedCard.Graphics.gameObject.SetActive(value: false);
	IL_3270: ldloc.1
	IL_3271: ldfld class InGameCard GamePlayer::movedCard
	IL_3276: ldfld class CardGraphics InGameCard::Graphics
	IL_327b: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_3280: ldc.i4.0
	IL_3281: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// 		gamePlayer.PlayedCards.Add(gamePlayer.movedCard);
	IL_3286: ldloc.1
	IL_3287: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayedCards
	IL_328c: ldloc.1
	IL_328d: ldfld class InGameCard GamePlayer::movedCard
	IL_3292: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameCard>::Add(!0)
	// 		if (gamePlayer.PlayerHand.Count > 0)
	IL_3297: ldloc.1
	IL_3298: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_329d: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_32a2: ldc.i4.0
	IL_32a3: ble IL_3371

	// 			<totalDmg>5__13 = 0;
	IL_32a8: ldarg.0
	IL_32a9: ldc.i4.0
	IL_32aa: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	// 			goto IL_335b;
	IL_32af: br IL_335b

	// 			if (<totalDmg>5__13 == gamePlayer.PlayerHand.Count - 1)
	IL_32b4: ldarg.0
	IL_32b5: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_32ba: ldloc.1
	IL_32bb: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_32c0: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_32c5: ldc.i4.1
	IL_32c6: sub
	IL_32c7: bne.un.s IL_3315

	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.PlayerHand[<totalDmg>5__13].gameObject, gamePlayer.CalculateCardPos(<totalDmg>5__13), gamePlayer.CardTravellingTime));
	IL_32c9: ldarg.0
	IL_32ca: ldloc.1
	IL_32cb: ldloc.1
	IL_32cc: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_32d1: ldarg.0
	IL_32d2: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_32d7: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_32dc: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_32e1: ldloc.1
	IL_32e2: ldarg.0
	IL_32e3: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_32e8: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_32ed: ldloc.1
	IL_32ee: ldfld float32 GamePlayer::CardTravellingTime
	IL_32f3: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_32f8: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_32fd: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 27;
	IL_3302: ldarg.0
	IL_3303: ldc.i4.s 27
	IL_3305: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_330a: ldc.i4.1
	IL_330b: ret

	// 		<>1__state = -1;
	IL_330c: ldarg.0
	IL_330d: ldc.i4.m1
	IL_330e: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_3349;
	IL_3313: br.s IL_3349

	// 			gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.PlayerHand[<totalDmg>5__13].gameObject, gamePlayer.CalculateCardPos(<totalDmg>5__13), gamePlayer.CardTravellingTime));
	IL_3315: ldloc.1
	IL_3316: ldloc.1
	IL_3317: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_331c: ldarg.0
	IL_331d: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_3322: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_3327: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_332c: ldloc.1
	IL_332d: ldarg.0
	IL_332e: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_3333: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_3338: ldloc.1
	IL_3339: ldfld float32 GamePlayer::CardTravellingTime
	IL_333e: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_3343: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3348: pop

	// 		<totalDmg>5__13++;
	IL_3349: ldarg.0
	IL_334a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_334f: stloc.s 10
	// 		if (<totalDmg>5__13 < gamePlayer.PlayerHand.Count)
	IL_3351: ldarg.0
	IL_3352: ldloc.s 10
	IL_3354: ldc.i4.1
	IL_3355: add
	IL_3356: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'

	IL_335b: ldarg.0
	IL_335c: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_3361: ldloc.1
	IL_3362: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_3367: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_336c: blt IL_32b4

	// 		gamePlayer.movedCard = null;
	IL_3371: ldloc.1
	IL_3372: ldnull
	IL_3373: stfld class InGameCard GamePlayer::movedCard
	// 		goto IL_339f;
	IL_3378: br.s IL_339f

	// 			gamePlayer.Pointer.SelectedCard.Graphics.PrepareToDiscard();
	IL_337a: ldloc.1
	IL_337b: ldfld class CardPointer GamePlayer::Pointer
	IL_3380: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_3385: ldfld class CardGraphics InGameCard::Graphics
	IL_338a: callvirt instance void CardGraphics::PrepareToDiscard()
	// 			gamePlayer.SoundObjects.DrawCard.PlaySound();
	IL_338f: ldloc.1
	IL_3390: ldfld class GameSounds GamePlayer::SoundObjects
	IL_3395: ldfld class RandomSoundPlay GameSounds::DrawCard
	IL_339a: callvirt instance void RandomSoundPlay::PlaySound()

	// 		if (Input.GetMouseButtonDown(0) && (bool)gamePlayer.Pointer.SelectedCard)
	IL_339f: ldc.i4.0
	IL_33a0: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButtonDown(int32)
	IL_33a5: brfalse.s IL_3420

	IL_33a7: ldloc.1
	IL_33a8: ldfld class CardPointer GamePlayer::Pointer
	IL_33ad: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_33b2: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_33b7: brfalse.s IL_3420

	// 			gamePlayer.movedCard = gamePlayer.Pointer.SelectedCard;
	IL_33b9: ldloc.1
	IL_33ba: ldloc.1
	IL_33bb: ldfld class CardPointer GamePlayer::Pointer
	IL_33c0: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_33c5: stfld class InGameCard GamePlayer::movedCard
	// 			gamePlayer.movedCard.Graphics.CancelDiscard();
	IL_33ca: ldloc.1
	IL_33cb: ldfld class InGameCard GamePlayer::movedCard
	IL_33d0: ldfld class CardGraphics InGameCard::Graphics
	IL_33d5: callvirt instance void CardGraphics::CancelDiscard()
	// 			gamePlayer.movedCardInitialPos = gamePlayer.movedCard.transform.position;
	IL_33da: ldloc.1
	IL_33db: ldloc.1
	IL_33dc: ldfld class InGameCard GamePlayer::movedCard
	IL_33e1: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_33e6: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_33eb: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Implicit(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_33f0: stfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 GamePlayer::movedCardInitialPos
	// 			gamePlayer.movedCardOffset = gamePlayer.movedCard.transform.position - gamePlayer.Pointer.transform.position;
	IL_33f5: ldloc.1
	IL_33f6: ldloc.1
	IL_33f7: ldfld class InGameCard GamePlayer::movedCard
	IL_33fc: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_3401: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_3406: ldloc.1
	IL_3407: ldfld class CardPointer GamePlayer::Pointer
	IL_340c: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_3411: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_3416: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_341b: stfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::movedCardOffset

	// 		if ((bool)gamePlayer.movedCard)
	IL_3420: ldloc.1
	IL_3421: ldfld class InGameCard GamePlayer::movedCard
	IL_3426: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_342b: brfalse IL_3599

	// 			gamePlayer.mouseButtonDownTimer += Time.deltaTime;
	IL_3430: ldloc.1
	IL_3431: ldloc.1
	IL_3432: ldfld float32 GamePlayer::mouseButtonDownTimer
	IL_3437: call float32 [UnityEngine.CoreModule]UnityEngine.Time::get_deltaTime()
	IL_343c: add
	IL_343d: stfld float32 GamePlayer::mouseButtonDownTimer
	// 			if (!QuitOnBack.isOnAndroid)
	IL_3442: ldsfld bool QuitOnBack::isOnAndroid
	IL_3447: brtrue.s IL_3479

	// 				gamePlayer.movedCard.transform.position = gamePlayer.Pointer.transform.position + gamePlayer.movedCardOffset;
	IL_3449: ldloc.1
	IL_344a: ldfld class InGameCard GamePlayer::movedCard
	IL_344f: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_3454: ldloc.1
	IL_3455: ldfld class CardPointer GamePlayer::Pointer
	IL_345a: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_345f: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_3464: ldloc.1
	IL_3465: ldfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::movedCardOffset
	IL_346a: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_346f: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 			else if (gamePlayer.mouseButtonDownTimer >= 0.2f && gamePlayer.movedCard.Graphics.Playable)
	IL_3474: br IL_35d2

	IL_3479: ldloc.1
	IL_347a: ldfld float32 GamePlayer::mouseButtonDownTimer
	IL_347f: ldc.r4 0.2
	IL_3484: blt.un IL_35d2

	IL_3489: ldloc.1
	IL_348a: ldfld class InGameCard GamePlayer::movedCard
	IL_348f: ldfld class CardGraphics InGameCard::Graphics
	IL_3494: callvirt instance bool CardGraphics::get_Playable()
	IL_3499: brfalse IL_35d2

	// 				TargetTypes targeting = gamePlayer.movedCard.Model.Targeting;
	IL_349e: ldloc.1
	IL_349f: ldfld class InGameCard GamePlayer::movedCard
	IL_34a4: ldfld class Card InGameCard::Model
	IL_34a9: ldfld valuetype TargetTypes Card::Targeting
	IL_34ae: stloc.s 25
	// 				if (targeting == TargetTypes.OneEnemy || targeting == TargetTypes.AreaOfEffect)
	IL_34b0: ldloc.s 25
	IL_34b2: ldc.i4.1
	IL_34b3: beq.s IL_34ba

	IL_34b5: ldloc.s 25
	IL_34b7: ldc.i4.4
	IL_34b8: bne.un.s IL_3520

	// 					if ((bool)gamePlayer.SelectTargetText)
	IL_34ba: ldloc.1
	IL_34bb: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_34c0: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_34c5: brfalse IL_3571

	// 						gamePlayer.SelectTargetText.SetActive(value: true);
	IL_34ca: ldloc.1
	IL_34cb: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_34d0: ldc.i4.1
	IL_34d1: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// 						gamePlayer.selectTargetTrueText.text = "Drag to a target";
	IL_34d6: ldloc.1
	IL_34d7: ldfld class [UnityEngine.UI]UnityEngine.UI.Text GamePlayer::selectTargetTrueText
	IL_34dc: ldstr "Drag to a target"
	IL_34e1: callvirt instance void [UnityEngine.UI]UnityEngine.UI.Text::set_text(string)
	// 						if (gamePlayer.movedCardInitialPos.x - gamePlayer.MobilePlayedCardPos.transform.position.x > 0f)
	IL_34e6: ldloc.1
	IL_34e7: ldflda valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 GamePlayer::movedCardInitialPos
	IL_34ec: ldfld float32 [UnityEngine.CoreModule]UnityEngine.Vector2::x
	IL_34f1: ldloc.1
	IL_34f2: ldfld class [UnityEngine.Physics2DModule]UnityEngine.BoxCollider2D GamePlayer::MobilePlayedCardPos
	IL_34f7: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_34fc: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_3501: ldfld float32 [UnityEngine.CoreModule]UnityEngine.Vector3::x
	IL_3506: sub
	IL_3507: ldc.r4 0.0
	IL_350c: ble.un.s IL_3517

	// 							gamePlayer.AlignDragText(0);
	IL_350e: ldloc.1
	IL_350f: ldc.i4.0
	IL_3510: call instance void GamePlayer::AlignDragText(int32)
	// 							gamePlayer.AlignDragText(2);
	IL_3515: br.s IL_3571

	IL_3517: ldloc.1
	IL_3518: ldc.i4.2
	IL_3519: call instance void GamePlayer::AlignDragText(int32)
	// 				else if ((bool)gamePlayer.MobileDragUpText)
	IL_351e: br.s IL_3571

	IL_3520: ldloc.1
	IL_3521: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::MobileDragUpText
	IL_3526: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_352b: brfalse.s IL_3571

	// 					gamePlayer.MobileDragUpText.SetActive(value: true);
	IL_352d: ldloc.1
	IL_352e: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::MobileDragUpText
	IL_3533: ldc.i4.1
	IL_3534: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// 					if (gamePlayer.movedCardInitialPos.x - gamePlayer.MobilePlayedCardPos.transform.position.x > 0f)
	IL_3539: ldloc.1
	IL_353a: ldflda valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 GamePlayer::movedCardInitialPos
	IL_353f: ldfld float32 [UnityEngine.CoreModule]UnityEngine.Vector2::x
	IL_3544: ldloc.1
	IL_3545: ldfld class [UnityEngine.Physics2DModule]UnityEngine.BoxCollider2D GamePlayer::MobilePlayedCardPos
	IL_354a: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_354f: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_3554: ldfld float32 [UnityEngine.CoreModule]UnityEngine.Vector3::x
	IL_3559: sub
	IL_355a: ldc.r4 0.0
	IL_355f: ble.un.s IL_356a

	// 						gamePlayer.AlignDragText(0);
	IL_3561: ldloc.1
	IL_3562: ldc.i4.0
	IL_3563: call instance void GamePlayer::AlignDragText(int32)
	// 						gamePlayer.AlignDragText(2);
	IL_3568: br.s IL_3571

	IL_356a: ldloc.1
	IL_356b: ldc.i4.2
	IL_356c: call instance void GamePlayer::AlignDragText(int32)

	// 				if ((bool)gamePlayer.discardHint && !gamePlayer.discardHint.SelectedCard)
	IL_3571: ldloc.1
	IL_3572: ldfld class DiscardHint GamePlayer::discardHint
	IL_3577: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_357c: brfalse.s IL_35d2

	IL_357e: ldloc.1
	IL_357f: ldfld class DiscardHint GamePlayer::discardHint
	IL_3584: callvirt instance bool DiscardHint::get_SelectedCard()
	IL_3589: brtrue.s IL_35d2

	// 					gamePlayer.discardHint.SelectedCard = true;
	IL_358b: ldloc.1
	IL_358c: ldfld class DiscardHint GamePlayer::discardHint
	IL_3591: ldc.i4.1
	IL_3592: callvirt instance void DiscardHint::set_SelectedCard(bool)
	// 		else if (QuitOnBack.isOnAndroid)
	IL_3597: br.s IL_35d2

	IL_3599: ldsfld bool QuitOnBack::isOnAndroid
	IL_359e: brfalse.s IL_35d2

	// 			if ((bool)gamePlayer.SelectTargetText)
	IL_35a0: ldloc.1
	IL_35a1: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_35a6: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_35ab: brfalse.s IL_35b9

	// 				gamePlayer.SelectTargetText.SetActive(value: false);
	IL_35ad: ldloc.1
	IL_35ae: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_35b3: ldc.i4.0
	IL_35b4: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)

	// 			if ((bool)gamePlayer.MobileDragUpText)
	IL_35b9: ldloc.1
	IL_35ba: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::MobileDragUpText
	IL_35bf: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_35c4: brfalse.s IL_35d2

	// 				gamePlayer.MobileDragUpText.SetActive(value: false);
	IL_35c6: ldloc.1
	IL_35c7: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::MobileDragUpText
	IL_35cc: ldc.i4.0
	IL_35cd: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)

	// 		if (Input.GetMouseButtonUp(0) && (bool)gamePlayer.movedCard)
	IL_35d2: ldc.i4.0
	IL_35d3: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButtonUp(int32)
	IL_35d8: brfalse IL_3d1e

	IL_35dd: ldloc.1
	IL_35de: ldfld class InGameCard GamePlayer::movedCard
	IL_35e3: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_35e8: brfalse IL_3d1e

	// 			if (Vector2.SqrMagnitude(gamePlayer.movedCardInitialPos - (Vector2)gamePlayer.movedCard.transform.position) <= 0.09f && gamePlayer.mouseButtonDownTimer < 0.3f)
	IL_35ed: ldloc.1
	IL_35ee: ldfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 GamePlayer::movedCardInitialPos
	IL_35f3: ldloc.1
	IL_35f4: ldfld class InGameCard GamePlayer::movedCard
	IL_35f9: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_35fe: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_3603: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Implicit(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_3608: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector2, valuetype [UnityEngine.CoreModule]UnityEngine.Vector2)
	IL_360d: call float32 [UnityEngine.CoreModule]UnityEngine.Vector2::SqrMagnitude(valuetype [UnityEngine.CoreModule]UnityEngine.Vector2)
	IL_3612: ldc.r4 0.09
	IL_3617: bgt.un IL_37c8

	IL_361c: ldloc.1
	IL_361d: ldfld float32 GamePlayer::mouseButtonDownTimer
	IL_3622: ldc.r4 0.3
	IL_3627: bge.un IL_37c8

	// 				if (gamePlayer.movedCard.Model.PlayedAt != PlayMoments.OnAttack && gamePlayer.CanAffordCard(gamePlayer.movedCard) && (!gamePlayer.movedCard.Model.CannotBlockRangedAttacks || !enemy.Model.Specials[specialIndex].Ranged))
	IL_362c: ldloc.1
	IL_362d: ldfld class InGameCard GamePlayer::movedCard
	IL_3632: ldfld class Card InGameCard::Model
	IL_3637: ldfld valuetype PlayMoments Card::PlayedAt
	IL_363c: brfalse IL_36c6

	IL_3641: ldloc.1
	IL_3642: ldloc.1
	IL_3643: ldfld class InGameCard GamePlayer::movedCard
	IL_3648: call instance bool GamePlayer::CanAffordCard(class InGameCard)
	IL_364d: brfalse.s IL_36c6

	// (no C# code)
	IL_364f: ldloc.1
	IL_3650: ldfld class InGameCard GamePlayer::movedCard
	IL_3655: ldfld class Card InGameCard::Model
	IL_365a: ldfld bool Card::CannotBlockRangedAttacks
	IL_365f: brfalse.s IL_367f

	// 					<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayDefenseCard(gamePlayer.movedCard, enemy, specialIndex, specialUse: false, ignoreChain: false, <onImpactLoot>5__11.ToArray()));
	IL_3661: ldarg.0
	IL_3662: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_3667: ldfld class Enemy InGameEnemy::Model
	IL_366c: ldfld class EnemySpecial[] Enemy::Specials
	IL_3671: ldarg.0
	IL_3672: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_3677: ldelem.ref
	IL_3678: ldfld bool EnemySpecial::Ranged
	IL_367d: brtrue.s IL_36c6

	IL_367f: ldarg.0
	IL_3680: ldloc.1
	IL_3681: ldloc.1
	IL_3682: ldloc.1
	IL_3683: ldfld class InGameCard GamePlayer::movedCard
	IL_3688: ldarg.0
	IL_3689: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_368e: ldarg.0
	IL_368f: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_3694: ldc.i4.0
	IL_3695: ldc.i4.0
	IL_3696: ldarg.0
	IL_3697: ldfld class [netstandard]System.Collections.Generic.List`1<class InRunLoot> GamePlayer/'<ActivateEnemySpecial>d__204'::'<onImpactLoot>5__11'
	IL_369c: callvirt instance !0[] class [netstandard]System.Collections.Generic.List`1<class InRunLoot>::ToArray()
	IL_36a1: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayDefenseCard(class InGameCard, class InGameEnemy, int32, bool, bool, class InRunLoot[])
	IL_36a6: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_36ab: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 					<>1__state = 28;
	IL_36b0: ldarg.0
	IL_36b1: ldc.i4.s 28
	IL_36b3: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 					return true;
	IL_36b8: ldc.i4.1
	IL_36b9: ret

	// 		<>1__state = -1;
	IL_36ba: ldarg.0
	IL_36bb: ldc.i4.m1
	IL_36bc: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_3c9c;
	IL_36c1: br IL_3c9c

	// 				if (gamePlayer.movedCard.Model.PlayedAt == PlayMoments.OnAttack)
	IL_36c6: ldloc.1
	IL_36c7: ldfld class InGameCard GamePlayer::movedCard
	IL_36cc: ldfld class Card InGameCard::Model
	IL_36d1: ldfld valuetype PlayMoments Card::PlayedAt
	IL_36d6: brtrue.s IL_3707

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.NotEnoughStat, "Offensive card", gamePlayer.movedCard.Graphics.EffectsOriginPos));
	IL_36d8: ldloc.1
	IL_36d9: ldloc.1
	IL_36da: ldloc.1
	IL_36db: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_36e0: ldfld class AnimatedText TextObjects::NotEnoughStat
	IL_36e5: ldstr "Offensive card"
	IL_36ea: ldloc.1
	IL_36eb: ldfld class InGameCard GamePlayer::movedCard
	IL_36f0: ldfld class CardGraphics InGameCard::Graphics
	IL_36f5: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform CardGraphics::EffectsOriginPos
	IL_36fa: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, class [UnityEngine.CoreModule]UnityEngine.Transform)
	IL_36ff: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3704: pop
	// 				else if (gamePlayer.movedCard.Model.CannotBlockRangedAttacks && enemy.Model.Specials[specialIndex].Ranged)
	IL_3705: br.s IL_3779

	IL_3707: ldloc.1
	IL_3708: ldfld class InGameCard GamePlayer::movedCard
	IL_370d: ldfld class Card InGameCard::Model
	IL_3712: ldfld bool Card::CannotBlockRangedAttacks
	IL_3717: brfalse.s IL_3766

	IL_3719: ldarg.0
	IL_371a: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_371f: ldfld class Enemy InGameEnemy::Model
	IL_3724: ldfld class EnemySpecial[] Enemy::Specials
	IL_3729: ldarg.0
	IL_372a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_372f: ldelem.ref
	IL_3730: ldfld bool EnemySpecial::Ranged
	IL_3735: brfalse.s IL_3766

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.NotEnoughStat, "Cannot block\nranged attacks", gamePlayer.movedCard.Graphics.EffectsOriginPos));
	IL_3737: ldloc.1
	IL_3738: ldloc.1
	IL_3739: ldloc.1
	IL_373a: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_373f: ldfld class AnimatedText TextObjects::NotEnoughStat
	IL_3744: ldstr "Cannot block\nranged attacks"
	IL_3749: ldloc.1
	IL_374a: ldfld class InGameCard GamePlayer::movedCard
	IL_374f: ldfld class CardGraphics InGameCard::Graphics
	IL_3754: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform CardGraphics::EffectsOriginPos
	IL_3759: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, class [UnityEngine.CoreModule]UnityEngine.Transform)
	IL_375e: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3763: pop
	// 					gamePlayer.StartCoroutine(gamePlayer.DisplayShortages(gamePlayer.movedCard));
	IL_3764: br.s IL_3779

	IL_3766: ldloc.1
	IL_3767: ldloc.1
	IL_3768: ldloc.1
	IL_3769: ldfld class InGameCard GamePlayer::movedCard
	IL_376e: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::DisplayShortages(class InGameCard)
	IL_3773: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3778: pop

	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.movedCard.gameObject, gamePlayer.CalculateCardPos(gamePlayer.PlayerHand.IndexOf(gamePlayer.movedCard)), gamePlayer.CardTravellingTime));
	IL_3779: ldarg.0
	IL_377a: ldloc.1
	IL_377b: ldloc.1
	IL_377c: ldfld class InGameCard GamePlayer::movedCard
	IL_3781: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_3786: ldloc.1
	IL_3787: ldloc.1
	IL_3788: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_378d: ldloc.1
	IL_378e: ldfld class InGameCard GamePlayer::movedCard
	IL_3793: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::IndexOf(!0)
	IL_3798: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_379d: ldloc.1
	IL_379e: ldfld float32 GamePlayer::CardTravellingTime
	IL_37a3: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_37a8: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_37ad: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 29;
	IL_37b2: ldarg.0
	IL_37b3: ldc.i4.s 29
	IL_37b5: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_37ba: ldc.i4.1
	IL_37bb: ret

	// 		<>1__state = -1;
	IL_37bc: ldarg.0
	IL_37bd: ldc.i4.m1
	IL_37be: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_3c9c;
	IL_37c3: br IL_3c9c

	// 			if (gamePlayer.PlayedCardPos.GetComponent<BoxCollider2D>().OverlapPoint(gamePlayer.movedCard.transform.position) || (bool)gamePlayer.Pointer.SelectedEnemy || (QuitOnBack.isOnAndroid && gamePlayer.MobilePlayedCardPos.OverlapPoint(gamePlayer.Pointer.transform.position) && gamePlayer.MobileDragUpText.activeInHierarchy))
	IL_37c8: ldloc.1
	IL_37c9: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_37ce: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.Component::GetComponent<class [UnityEngine.Physics2DModule]UnityEngine.BoxCollider2D>()
	IL_37d3: ldloc.1
	IL_37d4: ldfld class InGameCard GamePlayer::movedCard
	IL_37d9: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_37de: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_37e3: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Implicit(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_37e8: callvirt instance bool [UnityEngine.Physics2DModule]UnityEngine.Collider2D::OverlapPoint(valuetype [UnityEngine.CoreModule]UnityEngine.Vector2)
	IL_37ed: brtrue.s IL_3840

	IL_37ef: ldloc.1
	IL_37f0: ldfld class CardPointer GamePlayer::Pointer
	IL_37f5: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_37fa: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_37ff: brtrue.s IL_3840

	// (no C# code)
	IL_3801: ldsfld bool QuitOnBack::isOnAndroid
	IL_3806: brfalse IL_3a06

	IL_380b: ldloc.1
	IL_380c: ldfld class [UnityEngine.Physics2DModule]UnityEngine.BoxCollider2D GamePlayer::MobilePlayedCardPos
	IL_3811: ldloc.1
	IL_3812: ldfld class CardPointer GamePlayer::Pointer
	IL_3817: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_381c: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_3821: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Implicit(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_3826: callvirt instance bool [UnityEngine.Physics2DModule]UnityEngine.Collider2D::OverlapPoint(valuetype [UnityEngine.CoreModule]UnityEngine.Vector2)
	IL_382b: brfalse IL_3a06

	// 				if (gamePlayer.movedCard.Model.PlayedAt != PlayMoments.OnAttack && gamePlayer.CanAffordCard(gamePlayer.movedCard) && (!gamePlayer.movedCard.Model.CannotBlockRangedAttacks || !enemy.Model.Specials[specialIndex].Ranged))
	IL_3830: ldloc.1
	IL_3831: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::MobileDragUpText
	IL_3836: callvirt instance bool [UnityEngine.CoreModule]UnityEngine.GameObject::get_activeInHierarchy()
	IL_383b: brfalse IL_3a06

	IL_3840: ldloc.1
	IL_3841: ldfld class InGameCard GamePlayer::movedCard
	IL_3846: ldfld class Card InGameCard::Model
	IL_384b: ldfld valuetype PlayMoments Card::PlayedAt
	IL_3850: brfalse IL_3904

	IL_3855: ldloc.1
	IL_3856: ldloc.1
	IL_3857: ldfld class InGameCard GamePlayer::movedCard
	IL_385c: call instance bool GamePlayer::CanAffordCard(class InGameCard)
	IL_3861: brfalse IL_3904

	// (no C# code)
	IL_3866: ldloc.1
	IL_3867: ldfld class InGameCard GamePlayer::movedCard
	IL_386c: ldfld class Card InGameCard::Model
	IL_3871: ldfld bool Card::CannotBlockRangedAttacks
	IL_3876: brfalse.s IL_3896

	// 					if ((bool)gamePlayer.Pointer.SelectedEnemy && QuitOnBack.isOnAndroid)
	IL_3878: ldarg.0
	IL_3879: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_387e: ldfld class Enemy InGameEnemy::Model
	IL_3883: ldfld class EnemySpecial[] Enemy::Specials
	IL_3888: ldarg.0
	IL_3889: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_388e: ldelem.ref
	IL_388f: ldfld bool EnemySpecial::Ranged
	IL_3894: brtrue.s IL_3904

	IL_3896: ldloc.1
	IL_3897: ldfld class CardPointer GamePlayer::Pointer
	IL_389c: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_38a1: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_38a6: brfalse.s IL_38b6

	IL_38a8: ldsfld bool QuitOnBack::isOnAndroid
	IL_38ad: brfalse.s IL_38b6

	// 						gamePlayer.draggedOnEnemy = true;
	IL_38af: ldloc.1
	IL_38b0: ldc.i4.1
	IL_38b1: stfld bool GamePlayer::draggedOnEnemy

	// 					<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayDefenseCard(gamePlayer.movedCard, enemy, specialIndex, specialUse: false, ignoreChain: false, <onImpactLoot>5__11.ToArray()));
	IL_38b6: ldarg.0
	IL_38b7: ldloc.1
	IL_38b8: ldloc.1
	IL_38b9: ldloc.1
	IL_38ba: ldfld class InGameCard GamePlayer::movedCard
	IL_38bf: ldarg.0
	IL_38c0: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_38c5: ldarg.0
	IL_38c6: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_38cb: ldc.i4.0
	IL_38cc: ldc.i4.0
	IL_38cd: ldarg.0
	IL_38ce: ldfld class [netstandard]System.Collections.Generic.List`1<class InRunLoot> GamePlayer/'<ActivateEnemySpecial>d__204'::'<onImpactLoot>5__11'
	IL_38d3: callvirt instance !0[] class [netstandard]System.Collections.Generic.List`1<class InRunLoot>::ToArray()
	IL_38d8: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayDefenseCard(class InGameCard, class InGameEnemy, int32, bool, bool, class InRunLoot[])
	IL_38dd: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_38e2: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 					<>1__state = 30;
	IL_38e7: ldarg.0
	IL_38e8: ldc.i4.s 30
	IL_38ea: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 					return true;
	IL_38ef: ldc.i4.1
	IL_38f0: ret

	// 		<>1__state = -1;
	IL_38f1: ldarg.0
	IL_38f2: ldc.i4.m1
	IL_38f3: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		gamePlayer.draggedOnEnemy = false;
	IL_38f8: ldloc.1
	IL_38f9: ldc.i4.0
	IL_38fa: stfld bool GamePlayer::draggedOnEnemy
	// 		goto IL_3c9c;
	IL_38ff: br IL_3c9c

	// 				if (gamePlayer.movedCard.Model.PlayedAt == PlayMoments.OnAttack)
	IL_3904: ldloc.1
	IL_3905: ldfld class InGameCard GamePlayer::movedCard
	IL_390a: ldfld class Card InGameCard::Model
	IL_390f: ldfld valuetype PlayMoments Card::PlayedAt
	IL_3914: brtrue.s IL_3945

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.NotEnoughStat, "Offensive card", gamePlayer.movedCard.Graphics.EffectsOriginPos));
	IL_3916: ldloc.1
	IL_3917: ldloc.1
	IL_3918: ldloc.1
	IL_3919: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_391e: ldfld class AnimatedText TextObjects::NotEnoughStat
	IL_3923: ldstr "Offensive card"
	IL_3928: ldloc.1
	IL_3929: ldfld class InGameCard GamePlayer::movedCard
	IL_392e: ldfld class CardGraphics InGameCard::Graphics
	IL_3933: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform CardGraphics::EffectsOriginPos
	IL_3938: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, class [UnityEngine.CoreModule]UnityEngine.Transform)
	IL_393d: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3942: pop
	// 				else if (gamePlayer.movedCard.Model.CannotBlockRangedAttacks && enemy.Model.Specials[specialIndex].Ranged)
	IL_3943: br.s IL_39b7

	IL_3945: ldloc.1
	IL_3946: ldfld class InGameCard GamePlayer::movedCard
	IL_394b: ldfld class Card InGameCard::Model
	IL_3950: ldfld bool Card::CannotBlockRangedAttacks
	IL_3955: brfalse.s IL_39a4

	IL_3957: ldarg.0
	IL_3958: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_395d: ldfld class Enemy InGameEnemy::Model
	IL_3962: ldfld class EnemySpecial[] Enemy::Specials
	IL_3967: ldarg.0
	IL_3968: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_396d: ldelem.ref
	IL_396e: ldfld bool EnemySpecial::Ranged
	IL_3973: brfalse.s IL_39a4

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.NotEnoughStat, "Cannot block\nranged attacks", gamePlayer.movedCard.Graphics.EffectsOriginPos));
	IL_3975: ldloc.1
	IL_3976: ldloc.1
	IL_3977: ldloc.1
	IL_3978: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_397d: ldfld class AnimatedText TextObjects::NotEnoughStat
	IL_3982: ldstr "Cannot block\nranged attacks"
	IL_3987: ldloc.1
	IL_3988: ldfld class InGameCard GamePlayer::movedCard
	IL_398d: ldfld class CardGraphics InGameCard::Graphics
	IL_3992: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform CardGraphics::EffectsOriginPos
	IL_3997: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, class [UnityEngine.CoreModule]UnityEngine.Transform)
	IL_399c: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_39a1: pop
	// 					gamePlayer.StartCoroutine(gamePlayer.DisplayShortages(gamePlayer.movedCard));
	IL_39a2: br.s IL_39b7

	IL_39a4: ldloc.1
	IL_39a5: ldloc.1
	IL_39a6: ldloc.1
	IL_39a7: ldfld class InGameCard GamePlayer::movedCard
	IL_39ac: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::DisplayShortages(class InGameCard)
	IL_39b1: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_39b6: pop

	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.movedCard.gameObject, gamePlayer.CalculateCardPos(gamePlayer.PlayerHand.IndexOf(gamePlayer.movedCard)), gamePlayer.CardTravellingTime));
	IL_39b7: ldarg.0
	IL_39b8: ldloc.1
	IL_39b9: ldloc.1
	IL_39ba: ldfld class InGameCard GamePlayer::movedCard
	IL_39bf: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_39c4: ldloc.1
	IL_39c5: ldloc.1
	IL_39c6: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_39cb: ldloc.1
	IL_39cc: ldfld class InGameCard GamePlayer::movedCard
	IL_39d1: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::IndexOf(!0)
	IL_39d6: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_39db: ldloc.1
	IL_39dc: ldfld float32 GamePlayer::CardTravellingTime
	IL_39e1: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_39e6: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_39eb: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 31;
	IL_39f0: ldarg.0
	IL_39f1: ldc.i4.s 31
	IL_39f3: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_39f8: ldc.i4.1
	IL_39f9: ret

	// 		<>1__state = -1;
	IL_39fa: ldarg.0
	IL_39fb: ldc.i4.m1
	IL_39fc: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_3c9c;
	IL_3a01: br IL_3c9c

	// 			if ((gamePlayer.DiscardCardPos.GetComponent<BoxCollider2D>().OverlapPoint(gamePlayer.movedCard.transform.position) || (QuitOnBack.isOnAndroid && gamePlayer.DiscardCardPos.GetComponent<BoxCollider2D>().OverlapPoint(gamePlayer.Pointer.transform.position))) && (!gamePlayer.TutorialSetup.TutorialActive || gamePlayer.TutorialSetup.TutorialStep >= 9))
	IL_3a06: ldloc.1
	IL_3a07: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::DiscardCardPos
	IL_3a0c: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.Component::GetComponent<class [UnityEngine.Physics2DModule]UnityEngine.BoxCollider2D>()
	IL_3a11: ldloc.1
	IL_3a12: ldfld class InGameCard GamePlayer::movedCard
	IL_3a17: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_3a1c: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_3a21: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Implicit(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_3a26: callvirt instance bool [UnityEngine.Physics2DModule]UnityEngine.Collider2D::OverlapPoint(valuetype [UnityEngine.CoreModule]UnityEngine.Vector2)
	IL_3a2b: brtrue.s IL_3a61

	IL_3a2d: ldsfld bool QuitOnBack::isOnAndroid
	IL_3a32: brfalse IL_3c52

	// (no C# code)
	IL_3a37: ldloc.1
	IL_3a38: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::DiscardCardPos
	IL_3a3d: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.Component::GetComponent<class [UnityEngine.Physics2DModule]UnityEngine.BoxCollider2D>()
	IL_3a42: ldloc.1
	IL_3a43: ldfld class CardPointer GamePlayer::Pointer
	IL_3a48: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_3a4d: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_3a52: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Implicit(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_3a57: callvirt instance bool [UnityEngine.Physics2DModule]UnityEngine.Collider2D::OverlapPoint(valuetype [UnityEngine.CoreModule]UnityEngine.Vector2)
	IL_3a5c: brfalse IL_3c52

	IL_3a61: ldloc.1
	IL_3a62: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_3a67: ldfld bool TutorialObjects::TutorialActive
	IL_3a6c: brfalse.s IL_3a80

	// 				gamePlayer.movedCard.Graphics.StartDiscardParticles();
	IL_3a6e: ldloc.1
	IL_3a6f: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_3a74: ldfld int32 TutorialObjects::TutorialStep
	IL_3a79: ldc.i4.s 9
	IL_3a7b: blt IL_3c52

	IL_3a80: ldloc.1
	IL_3a81: ldfld class InGameCard GamePlayer::movedCard
	IL_3a86: ldfld class CardGraphics InGameCard::Graphics
	IL_3a8b: callvirt instance void CardGraphics::StartDiscardParticles()
	// 				if ((bool)gamePlayer.SoundObjects.DiscardCard)
	IL_3a90: ldloc.1
	IL_3a91: ldfld class GameSounds GamePlayer::SoundObjects
	IL_3a96: ldfld class RandomSoundPlay GameSounds::DiscardCard
	IL_3a9b: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_3aa0: brfalse.s IL_3ab2

	// 					gamePlayer.SoundObjects.DiscardCard.PlaySound();
	IL_3aa2: ldloc.1
	IL_3aa3: ldfld class GameSounds GamePlayer::SoundObjects
	IL_3aa8: ldfld class RandomSoundPlay GameSounds::DiscardCard
	IL_3aad: callvirt instance void RandomSoundPlay::PlaySound()

	// 				gamePlayer.StartCoroutine(CardAnimations.Shrink(gamePlayer.movedCard.Graphics.gameObject, gamePlayer.CardTravellingTime));
	IL_3ab2: ldloc.1
	IL_3ab3: ldloc.1
	IL_3ab4: ldfld class InGameCard GamePlayer::movedCard
	IL_3ab9: ldfld class CardGraphics InGameCard::Graphics
	IL_3abe: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_3ac3: ldloc.1
	IL_3ac4: ldfld float32 GamePlayer::CardTravellingTime
	IL_3ac9: call class [netstandard]System.Collections.IEnumerator CardAnimations::Shrink(class [UnityEngine.CoreModule]UnityEngine.GameObject, float32)
	IL_3ace: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3ad3: pop
	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.movedCard.gameObject, gamePlayer.DiscardCardPos.position, gamePlayer.CardTravellingTime));
	IL_3ad4: ldarg.0
	IL_3ad5: ldloc.1
	IL_3ad6: ldloc.1
	IL_3ad7: ldfld class InGameCard GamePlayer::movedCard
	IL_3adc: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_3ae1: ldloc.1
	IL_3ae2: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::DiscardCardPos
	IL_3ae7: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_3aec: ldloc.1
	IL_3aed: ldfld float32 GamePlayer::CardTravellingTime
	IL_3af2: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_3af7: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3afc: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 32;
	IL_3b01: ldarg.0
	IL_3b02: ldc.i4.s 32
	IL_3b04: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_3b09: ldc.i4.1
	IL_3b0a: ret

	// 		<>1__state = -1;
	IL_3b0b: ldarg.0
	IL_3b0c: ldc.i4.m1
	IL_3b0d: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		gamePlayer.movedCard.Graphics.StopDiscardParticles();
	IL_3b12: ldloc.1
	IL_3b13: ldfld class InGameCard GamePlayer::movedCard
	IL_3b18: ldfld class CardGraphics InGameCard::Graphics
	IL_3b1d: callvirt instance void CardGraphics::StopDiscardParticles()
	// 		gamePlayer.PlayerHand.Remove(gamePlayer.movedCard);
	IL_3b22: ldloc.1
	IL_3b23: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_3b28: ldloc.1
	IL_3b29: ldfld class InGameCard GamePlayer::movedCard
	IL_3b2e: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameCard>::Remove(!0)
	IL_3b33: pop
	// 		gamePlayer.movedCard.transform.position = gamePlayer.DeckPos.position;
	IL_3b34: ldloc.1
	IL_3b35: ldfld class InGameCard GamePlayer::movedCard
	IL_3b3a: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_3b3f: ldloc.1
	IL_3b40: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::DeckPos
	IL_3b45: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_3b4a: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 		gamePlayer.movedCard.Graphics.gameObject.SetActive(value: false);
	IL_3b4f: ldloc.1
	IL_3b50: ldfld class InGameCard GamePlayer::movedCard
	IL_3b55: ldfld class CardGraphics InGameCard::Graphics
	IL_3b5a: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_3b5f: ldc.i4.0
	IL_3b60: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// 		gamePlayer.PlayedCards.Add(gamePlayer.movedCard);
	IL_3b65: ldloc.1
	IL_3b66: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayedCards
	IL_3b6b: ldloc.1
	IL_3b6c: ldfld class InGameCard GamePlayer::movedCard
	IL_3b71: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameCard>::Add(!0)
	// 		if (gamePlayer.PlayerHand.Count > 0)
	IL_3b76: ldloc.1
	IL_3b77: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_3b7c: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_3b81: ldc.i4.0
	IL_3b82: ble IL_3c9c

	// 			<totalDmg>5__13 = 0;
	IL_3b87: ldarg.0
	IL_3b88: ldc.i4.0
	IL_3b89: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	// 			goto IL_3c3a;
	IL_3b8e: br IL_3c3a

	// 			if (<totalDmg>5__13 == gamePlayer.PlayerHand.Count - 1)
	IL_3b93: ldarg.0
	IL_3b94: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_3b99: ldloc.1
	IL_3b9a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_3b9f: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_3ba4: ldc.i4.1
	IL_3ba5: sub
	IL_3ba6: bne.un.s IL_3bf4

	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.PlayerHand[<totalDmg>5__13].gameObject, gamePlayer.CalculateCardPos(<totalDmg>5__13), gamePlayer.CardTravellingTime));
	IL_3ba8: ldarg.0
	IL_3ba9: ldloc.1
	IL_3baa: ldloc.1
	IL_3bab: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_3bb0: ldarg.0
	IL_3bb1: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_3bb6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_3bbb: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_3bc0: ldloc.1
	IL_3bc1: ldarg.0
	IL_3bc2: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_3bc7: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_3bcc: ldloc.1
	IL_3bcd: ldfld float32 GamePlayer::CardTravellingTime
	IL_3bd2: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_3bd7: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3bdc: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 33;
	IL_3be1: ldarg.0
	IL_3be2: ldc.i4.s 33
	IL_3be4: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_3be9: ldc.i4.1
	IL_3bea: ret

	// 		<>1__state = -1;
	IL_3beb: ldarg.0
	IL_3bec: ldc.i4.m1
	IL_3bed: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_3c28;
	IL_3bf2: br.s IL_3c28

	// 			gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.PlayerHand[<totalDmg>5__13].gameObject, gamePlayer.CalculateCardPos(<totalDmg>5__13), gamePlayer.CardTravellingTime));
	IL_3bf4: ldloc.1
	IL_3bf5: ldloc.1
	IL_3bf6: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_3bfb: ldarg.0
	IL_3bfc: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_3c01: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_3c06: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_3c0b: ldloc.1
	IL_3c0c: ldarg.0
	IL_3c0d: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_3c12: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_3c17: ldloc.1
	IL_3c18: ldfld float32 GamePlayer::CardTravellingTime
	IL_3c1d: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_3c22: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3c27: pop

	// 		<totalDmg>5__13++;
	IL_3c28: ldarg.0
	IL_3c29: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_3c2e: stloc.s 10
	// 		if (<totalDmg>5__13 < gamePlayer.PlayerHand.Count)
	IL_3c30: ldarg.0
	IL_3c31: ldloc.s 10
	IL_3c33: ldc.i4.1
	IL_3c34: add
	IL_3c35: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'

	IL_3c3a: ldarg.0
	IL_3c3b: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_3c40: ldloc.1
	IL_3c41: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_3c46: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_3c4b: blt IL_3b93

	// 		goto IL_3c9c;
	IL_3c50: br.s IL_3c9c

	// 			<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.movedCard.gameObject, gamePlayer.CalculateCardPos(gamePlayer.PlayerHand.IndexOf(gamePlayer.movedCard)), gamePlayer.CardTravellingTime));
	IL_3c52: ldarg.0
	IL_3c53: ldloc.1
	IL_3c54: ldloc.1
	IL_3c55: ldfld class InGameCard GamePlayer::movedCard
	IL_3c5a: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_3c5f: ldloc.1
	IL_3c60: ldloc.1
	IL_3c61: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_3c66: ldloc.1
	IL_3c67: ldfld class InGameCard GamePlayer::movedCard
	IL_3c6c: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::IndexOf(!0)
	IL_3c71: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_3c76: ldloc.1
	IL_3c77: ldfld float32 GamePlayer::CardTravellingTime
	IL_3c7c: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_3c81: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3c86: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 			<>1__state = 34;
	IL_3c8b: ldarg.0
	IL_3c8c: ldc.i4.s 34
	IL_3c8e: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 			return true;
	IL_3c93: ldc.i4.1
	IL_3c94: ret

	// 		<>1__state = -1;
	IL_3c95: ldarg.0
	IL_3c96: ldc.i4.m1
	IL_3c97: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'

	// 		if ((bool)gamePlayer.alternateMovedCard && Input.GetMouseButton(0))
	IL_3c9c: ldloc.1
	IL_3c9d: ldfld class InGameCard GamePlayer::alternateMovedCard
	IL_3ca2: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_3ca7: brfalse.s IL_3d05

	IL_3ca9: ldc.i4.0
	IL_3caa: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButton(int32)
	IL_3caf: brfalse.s IL_3d05

	// 			gamePlayer.movedCard = gamePlayer.alternateMovedCard;
	IL_3cb1: ldloc.1
	IL_3cb2: ldloc.1
	IL_3cb3: ldfld class InGameCard GamePlayer::alternateMovedCard
	IL_3cb8: stfld class InGameCard GamePlayer::movedCard
	// 			gamePlayer.movedCardInitialPos = gamePlayer.movedCard.transform.position;
	IL_3cbd: ldloc.1
	IL_3cbe: ldloc.1
	IL_3cbf: ldfld class InGameCard GamePlayer::movedCard
	IL_3cc4: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_3cc9: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_3cce: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Implicit(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_3cd3: stfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 GamePlayer::movedCardInitialPos
	// 			gamePlayer.movedCardOffset = gamePlayer.movedCard.transform.position - gamePlayer.Pointer.transform.position;
	IL_3cd8: ldloc.1
	IL_3cd9: ldloc.1
	IL_3cda: ldfld class InGameCard GamePlayer::movedCard
	IL_3cdf: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_3ce4: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_3ce9: ldloc.1
	IL_3cea: ldfld class CardPointer GamePlayer::Pointer
	IL_3cef: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_3cf4: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_3cf9: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_3cfe: stfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::movedCardOffset
	// 			gamePlayer.movedCard = null;
	IL_3d03: br.s IL_3d0c

	IL_3d05: ldloc.1
	IL_3d06: ldnull
	IL_3d07: stfld class InGameCard GamePlayer::movedCard

	// 		gamePlayer.alternateMovedCard = null;
	IL_3d0c: ldloc.1
	IL_3d0d: ldnull
	IL_3d0e: stfld class InGameCard GamePlayer::alternateMovedCard
	// 		gamePlayer.mouseButtonDownTimer = 0f;
	IL_3d13: ldloc.1
	IL_3d14: ldc.r4 0.0
	IL_3d19: stfld float32 GamePlayer::mouseButtonDownTimer

	// 		<>2__current = null;
	IL_3d1e: ldarg.0
	IL_3d1f: ldnull
	IL_3d20: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 		<>1__state = 35;
	IL_3d25: ldarg.0
	IL_3d26: ldc.i4.s 35
	IL_3d28: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		return true;
	IL_3d2d: ldc.i4.1
	IL_3d2e: ret

	// 		<>1__state = -1;
	IL_3d2f: ldarg.0
	IL_3d30: ldc.i4.m1
	IL_3d31: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'

	// 		if (gamePlayer.CurrentStage == GameStage.PickDefense)
	IL_3d36: ldloc.1
	IL_3d37: ldfld valuetype GameStage GamePlayer::CurrentStage
	IL_3d3c: ldc.i4.5
	IL_3d3d: beq IL_2537

	// 		goto IL_4578;
	IL_3d42: br IL_4578

	// 		if (enemy.CurrentHP > 0)
	IL_3d47: ldarg.0
	IL_3d48: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_3d4d: ldfld int32 InGameEnemy::CurrentHP
	IL_3d52: ldc.i4.0
	IL_3d53: ble IL_4578

	// 			if (gamePlayer.CurrentSelfEffects.Count > 0)
	IL_3d58: ldloc.1
	IL_3d59: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_3d5e: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_3d63: ldc.i4.0
	IL_3d64: ble IL_3df7

	// 				for (int num12 = 0; num12 < gamePlayer.CurrentSelfEffects.Count; num12++)
	IL_3d69: ldc.i4.0
	IL_3d6a: stloc.s 27
	// 					if (gamePlayer.CurrentSelfEffects[num12].DurationType == SelfEffectDurationTypes.HitsOnlyWhenNotDefending)
	IL_3d6c: br.s IL_3de5
	// loop start (head: IL_3de5)
		IL_3d6e: ldloc.1
		IL_3d6f: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_3d74: ldloc.s 27
		IL_3d76: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_3d7b: ldfld valuetype SelfEffectDurationTypes SelfEffect::DurationType
		IL_3d80: ldc.i4.2
		IL_3d81: bne.un.s IL_3ddf

		// 						gamePlayer.CurrentSelfEffects[num12].Duration--;
		IL_3d83: ldloc.1
		IL_3d84: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_3d89: ldloc.s 27
		IL_3d8b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_3d90: dup
		IL_3d91: ldfld int32 SelfEffect::Duration
		IL_3d96: ldc.i4.1
		IL_3d97: sub
		IL_3d98: stfld int32 SelfEffect::Duration
		// 						if ((bool)gamePlayer.CurrentSelfEffects[num12].AssociatedFeedback)
		IL_3d9d: ldloc.1
		IL_3d9e: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_3da3: ldloc.s 27
		IL_3da5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_3daa: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_3daf: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_3db4: brfalse.s IL_3ddf

		// 							gamePlayer.CurrentSelfEffects[num12].AssociatedFeedback.UpdateDuration(gamePlayer.CurrentSelfEffects[num12].Duration);
		IL_3db6: ldloc.1
		IL_3db7: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_3dbc: ldloc.s 27
		IL_3dbe: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_3dc3: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_3dc8: ldloc.1
		IL_3dc9: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_3dce: ldloc.s 27
		IL_3dd0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_3dd5: ldfld int32 SelfEffect::Duration
		IL_3dda: callvirt instance void SpecialEffectsGraphics::UpdateDuration(int32)

		// 				for (int num12 = 0; num12 < gamePlayer.CurrentSelfEffects.Count; num12++)
		IL_3ddf: ldloc.s 27
		IL_3de1: ldc.i4.1
		IL_3de2: add
		IL_3de3: stloc.s 27

		// 				for (int num12 = 0; num12 < gamePlayer.CurrentSelfEffects.Count; num12++)
		IL_3de5: ldloc.s 27
		IL_3de7: ldloc.1
		IL_3de8: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_3ded: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
		IL_3df2: blt IL_3d6e
	// end loop

	// 			int absorbedAmt3 = <directDamage>5__12 - gamePlayer.TotalDamageTaken(<directDamage>5__12, enemy.Model.Specials[specialIndex].DirectArmorPiercing);
	IL_3df7: ldarg.0
	IL_3df8: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<directDamage>5__12'
	IL_3dfd: ldloc.1
	IL_3dfe: ldarg.0
	IL_3dff: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<directDamage>5__12'
	IL_3e04: ldarg.0
	IL_3e05: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_3e0a: ldfld class Enemy InGameEnemy::Model
	IL_3e0f: ldfld class EnemySpecial[] Enemy::Specials
	IL_3e14: ldarg.0
	IL_3e15: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_3e1a: ldelem.ref
	IL_3e1b: ldfld int32 EnemySpecial::DirectArmorPiercing
	IL_3e20: call instance int32 GamePlayer::TotalDamageTaken(int32, int32)
	IL_3e25: sub
	IL_3e26: stloc.s 26
	// 			gamePlayer.Stats.CurrentHP -= gamePlayer.TotalDamageTaken(<directDamage>5__12, enemy.Model.Specials[specialIndex].DirectArmorPiercing);
	IL_3e28: ldloc.1
	IL_3e29: ldfld class PlayerStats GamePlayer::Stats
	IL_3e2e: dup
	IL_3e2f: ldfld int32 PlayerStats::CurrentHP
	IL_3e34: ldloc.1
	IL_3e35: ldarg.0
	IL_3e36: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<directDamage>5__12'
	IL_3e3b: ldarg.0
	IL_3e3c: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_3e41: ldfld class Enemy InGameEnemy::Model
	IL_3e46: ldfld class EnemySpecial[] Enemy::Specials
	IL_3e4b: ldarg.0
	IL_3e4c: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_3e51: ldelem.ref
	IL_3e52: ldfld int32 EnemySpecial::DirectArmorPiercing
	IL_3e57: call instance int32 GamePlayer::TotalDamageTaken(int32, int32)
	IL_3e5c: sub
	IL_3e5d: stfld int32 PlayerStats::CurrentHP
	// 			gamePlayer.StartCoroutine(gamePlayer.PlayHealthChangeFeedback(gamePlayer.TotalDamageTaken(<directDamage>5__12, enemy.Model.Specials[specialIndex].DirectArmorPiercing), positive: false, absorbedAmt3, noCard: true, enemy.transform.position - Vector3.up * enemy.Graphics.Height, gamePlayer.Stats.CurrentHP));
	IL_3e62: ldloc.1
	IL_3e63: ldloc.1
	IL_3e64: ldloc.1
	IL_3e65: ldarg.0
	IL_3e66: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<directDamage>5__12'
	IL_3e6b: ldarg.0
	IL_3e6c: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_3e71: ldfld class Enemy InGameEnemy::Model
	IL_3e76: ldfld class EnemySpecial[] Enemy::Specials
	IL_3e7b: ldarg.0
	IL_3e7c: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_3e81: ldelem.ref
	IL_3e82: ldfld int32 EnemySpecial::DirectArmorPiercing
	IL_3e87: call instance int32 GamePlayer::TotalDamageTaken(int32, int32)
	IL_3e8c: ldc.i4.0
	IL_3e8d: ldloc.s 26
	IL_3e8f: ldc.i4.1
	IL_3e90: ldarg.0
	IL_3e91: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_3e96: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_3e9b: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_3ea0: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_up()
	IL_3ea5: ldarg.0
	IL_3ea6: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_3eab: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_3eb0: callvirt instance float32 EnemyGraphics::get_Height()
	IL_3eb5: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Multiply(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_3eba: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_3ebf: ldloc.1
	IL_3ec0: ldfld class PlayerStats GamePlayer::Stats
	IL_3ec5: ldfld int32 PlayerStats::CurrentHP
	IL_3eca: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayHealthChangeFeedback(int32, bool, int32, bool, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, int32)
	IL_3ecf: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3ed4: pop
	// 			if (gamePlayer.TotalDamageTaken(<directDamage>5__12, enemy.Model.Specials[specialIndex].DirectArmorPiercing) > 0 || enemy.Model.Specials[specialIndex].DirectDamageToPlayer == 0)
	IL_3ed5: ldloc.1
	IL_3ed6: ldarg.0
	IL_3ed7: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<directDamage>5__12'
	IL_3edc: ldarg.0
	IL_3edd: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_3ee2: ldfld class Enemy InGameEnemy::Model
	IL_3ee7: ldfld class EnemySpecial[] Enemy::Specials
	IL_3eec: ldarg.0
	IL_3eed: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_3ef2: ldelem.ref
	IL_3ef3: ldfld int32 EnemySpecial::DirectArmorPiercing
	IL_3ef8: call instance int32 GamePlayer::TotalDamageTaken(int32, int32)
	IL_3efd: ldc.i4.0
	IL_3efe: bgt.s IL_3f21

	IL_3f00: ldarg.0
	IL_3f01: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_3f06: ldfld class Enemy InGameEnemy::Model
	IL_3f0b: ldfld class EnemySpecial[] Enemy::Specials
	IL_3f10: ldarg.0
	IL_3f11: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_3f16: ldelem.ref
	IL_3f17: ldfld int32 EnemySpecial::DirectDamageToPlayer
	IL_3f1c: brtrue IL_3fb9

	// 				gamePlayer.Stats.CurrentStamina -= enemy.Model.Specials[specialIndex].DirectStaminaDrain;
	IL_3f21: ldloc.1
	IL_3f22: ldfld class PlayerStats GamePlayer::Stats
	IL_3f27: dup
	IL_3f28: ldfld int32 PlayerStats::CurrentStamina
	IL_3f2d: ldarg.0
	IL_3f2e: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_3f33: ldfld class Enemy InGameEnemy::Model
	IL_3f38: ldfld class EnemySpecial[] Enemy::Specials
	IL_3f3d: ldarg.0
	IL_3f3e: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_3f43: ldelem.ref
	IL_3f44: ldfld int32 EnemySpecial::DirectStaminaDrain
	IL_3f49: sub
	IL_3f4a: stfld int32 PlayerStats::CurrentStamina
	// 				gamePlayer.StartCoroutine(gamePlayer.PlayStaminaChangeFeedback(enemy.Model.Specials[specialIndex].DirectStaminaDrain, positive: false, enemy.transform.position - Vector3.up * (enemy.Graphics.Height + 1f), gamePlayer.Stats.CurrentStamina));
	IL_3f4f: ldloc.1
	IL_3f50: ldloc.1
	IL_3f51: ldarg.0
	IL_3f52: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_3f57: ldfld class Enemy InGameEnemy::Model
	IL_3f5c: ldfld class EnemySpecial[] Enemy::Specials
	IL_3f61: ldarg.0
	IL_3f62: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_3f67: ldelem.ref
	IL_3f68: ldfld int32 EnemySpecial::DirectStaminaDrain
	IL_3f6d: ldc.i4.0
	IL_3f6e: ldarg.0
	IL_3f6f: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_3f74: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_3f79: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_3f7e: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_up()
	IL_3f83: ldarg.0
	IL_3f84: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_3f89: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_3f8e: callvirt instance float32 EnemyGraphics::get_Height()
	IL_3f93: ldc.r4 1
	IL_3f98: add
	IL_3f99: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Multiply(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_3f9e: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_3fa3: ldloc.1
	IL_3fa4: ldfld class PlayerStats GamePlayer::Stats
	IL_3fa9: ldfld int32 PlayerStats::CurrentStamina
	IL_3fae: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayStaminaChangeFeedback(int32, bool, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, int32)
	IL_3fb3: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3fb8: pop

	// 			if (enemy.Model.Specials[specialIndex].DamageOverTimeToPlayer.Duration > 0 && gamePlayer.TotalDamageTaken(<directDamage>5__12, enemy.Model.Specials[specialIndex].DirectArmorPiercing) > 0)
	IL_3fb9: ldarg.0
	IL_3fba: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_3fbf: ldfld class Enemy InGameEnemy::Model
	IL_3fc4: ldfld class EnemySpecial[] Enemy::Specials
	IL_3fc9: ldarg.0
	IL_3fca: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_3fcf: ldelem.ref
	IL_3fd0: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToPlayer
	IL_3fd5: ldfld int32 DamageOverTimeEffect::Duration
	IL_3fda: ldc.i4.0
	IL_3fdb: ble IL_4230

	IL_3fe0: ldloc.1
	IL_3fe1: ldarg.0
	IL_3fe2: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<directDamage>5__12'
	IL_3fe7: ldarg.0
	IL_3fe8: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_3fed: ldfld class Enemy InGameEnemy::Model
	IL_3ff2: ldfld class EnemySpecial[] Enemy::Specials
	IL_3ff7: ldarg.0
	IL_3ff8: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_3ffd: ldelem.ref
	IL_3ffe: ldfld int32 EnemySpecial::DirectArmorPiercing
	IL_4003: call instance int32 GamePlayer::TotalDamageTaken(int32, int32)
	IL_4008: ldc.i4.0
	IL_4009: ble IL_4230

	// 				SelfEffect selfEffect3 = new SelfEffect();
	IL_400e: newobj instance void SelfEffect::.ctor()
	IL_4013: stloc.s 28
	// 				selfEffect3.Duration = enemy.Model.Specials[specialIndex].DamageOverTimeToPlayer.Duration;
	IL_4015: ldloc.s 28
	IL_4017: ldarg.0
	IL_4018: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_401d: ldfld class Enemy InGameEnemy::Model
	IL_4022: ldfld class EnemySpecial[] Enemy::Specials
	IL_4027: ldarg.0
	IL_4028: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_402d: ldelem.ref
	IL_402e: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToPlayer
	IL_4033: ldfld int32 DamageOverTimeEffect::Duration
	IL_4038: stfld int32 SelfEffect::Duration
	// 				selfEffect3.RegenHP = -enemy.Model.Specials[specialIndex].DamageOverTimeToPlayer.DamagePerTurn;
	IL_403d: ldloc.s 28
	IL_403f: ldarg.0
	IL_4040: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4045: ldfld class Enemy InGameEnemy::Model
	IL_404a: ldfld class EnemySpecial[] Enemy::Specials
	IL_404f: ldarg.0
	IL_4050: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_4055: ldelem.ref
	IL_4056: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToPlayer
	IL_405b: ldfld int32 DamageOverTimeEffect::DamagePerTurn
	IL_4060: neg
	IL_4061: stfld int32 SelfEffect::RegenHP
	// 				selfEffect3.InGameName = enemy.Model.Specials[specialIndex].DamageOverTimeToPlayer.EffectName;
	IL_4066: ldloc.s 28
	IL_4068: ldarg.0
	IL_4069: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_406e: ldfld class Enemy InGameEnemy::Model
	IL_4073: ldfld class EnemySpecial[] Enemy::Specials
	IL_4078: ldarg.0
	IL_4079: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_407e: ldelem.ref
	IL_407f: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToPlayer
	IL_4084: ldfld string DamageOverTimeEffect::EffectName
	IL_4089: stfld string SelfEffect::InGameName
	// 				selfEffect3.EffectName = enemy.Model.name + "_" + specialIndex;
	IL_408e: ldloc.s 28
	IL_4090: ldarg.0
	IL_4091: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4096: ldfld class Enemy InGameEnemy::Model
	IL_409b: callvirt instance string [UnityEngine.CoreModule]UnityEngine.Object::get_name()
	IL_40a0: ldstr "_"
	IL_40a5: ldarg.0
	IL_40a6: ldflda int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_40ab: call instance string [netstandard]System.Int32::ToString()
	IL_40b0: call string [netstandard]System.String::Concat(string, string, string)
	IL_40b5: stfld string SelfEffect::EffectName
	// 				selfEffect3.Stacks = enemy.Model.Specials[specialIndex].DamageOverTimeToPlayer.Stacks;
	IL_40ba: ldloc.s 28
	IL_40bc: ldarg.0
	IL_40bd: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_40c2: ldfld class Enemy InGameEnemy::Model
	IL_40c7: ldfld class EnemySpecial[] Enemy::Specials
	IL_40cc: ldarg.0
	IL_40cd: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_40d2: ldelem.ref
	IL_40d3: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToPlayer
	IL_40d8: ldfld bool DamageOverTimeEffect::Stacks
	IL_40dd: stfld bool SelfEffect::Stacks
	// 				selfEffect3.StackLimit = enemy.Model.Specials[specialIndex].DamageOverTimeToPlayer.StackLimit;
	IL_40e2: ldloc.s 28
	IL_40e4: ldarg.0
	IL_40e5: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_40ea: ldfld class Enemy InGameEnemy::Model
	IL_40ef: ldfld class EnemySpecial[] Enemy::Specials
	IL_40f4: ldarg.0
	IL_40f5: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_40fa: ldelem.ref
	IL_40fb: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToPlayer
	IL_4100: ldfld int32 DamageOverTimeEffect::StackLimit
	IL_4105: stfld int32 SelfEffect::StackLimit
	// 				selfEffect3.Icon = enemy.Model.Specials[specialIndex].DamageOverTimeToPlayer.Icon;
	IL_410a: ldloc.s 28
	IL_410c: ldarg.0
	IL_410d: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4112: ldfld class Enemy InGameEnemy::Model
	IL_4117: ldfld class EnemySpecial[] Enemy::Specials
	IL_411c: ldarg.0
	IL_411d: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_4122: ldelem.ref
	IL_4123: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToPlayer
	IL_4128: ldfld class [UnityEngine.CoreModule]UnityEngine.Sprite DamageOverTimeEffect::Icon
	IL_412d: stfld class [UnityEngine.CoreModule]UnityEngine.Sprite SelfEffect::Icon
	// 				selfEffect3.ComingFromEnemy = true;
	IL_4132: ldloc.s 28
	IL_4134: ldc.i4.1
	IL_4135: stfld bool SelfEffect::ComingFromEnemy
	// 				selfEffect3.Description = "Inflicts [DAMAGE] " + Mathf.Abs(selfEffect3.RegenHP) + " for " + selfEffect3.Duration + " turns.";
	IL_413a: ldloc.s 28
	IL_413c: ldc.i4.5
	IL_413d: newarr [netstandard]System.String
	IL_4142: dup
	IL_4143: ldc.i4.0
	IL_4144: ldstr "Inflicts [DAMAGE] "
	IL_4149: stelem.ref
	IL_414a: dup
	IL_414b: ldc.i4.1
	IL_414c: ldloc.s 28
	IL_414e: ldfld int32 SelfEffect::RegenHP
	IL_4153: call int32 [UnityEngine.CoreModule]UnityEngine.Mathf::Abs(int32)
	IL_4158: stloc.s 10
	IL_415a: ldloca.s 10
	IL_415c: call instance string [netstandard]System.Int32::ToString()
	IL_4161: stelem.ref
	IL_4162: dup
	IL_4163: ldc.i4.2
	IL_4164: ldstr " for "
	IL_4169: stelem.ref
	IL_416a: dup
	IL_416b: ldc.i4.3
	IL_416c: ldloc.s 28
	IL_416e: ldflda int32 SelfEffect::Duration
	IL_4173: call instance string [netstandard]System.Int32::ToString()
	IL_4178: stelem.ref
	IL_4179: dup
	IL_417a: ldc.i4.4
	IL_417b: ldstr " turns."
	IL_4180: stelem.ref
	IL_4181: call string [netstandard]System.String::Concat(string[])
	IL_4186: stfld string SelfEffect::Description
	// 				if (gamePlayer.CanAddSelfEffect(selfEffect3.EffectName, selfEffect3.Duration))
	IL_418b: ldloc.1
	IL_418c: ldloc.s 28
	IL_418e: ldfld string SelfEffect::EffectName
	IL_4193: ldloc.s 28
	IL_4195: ldfld int32 SelfEffect::Duration
	IL_419a: call instance bool GamePlayer::CanAddSelfEffect(string, int32)
	IL_419f: brfalse IL_4230

	// 					gamePlayer.CurrentSelfEffects.Add(selfEffect3);
	IL_41a4: ldloc.1
	IL_41a5: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_41aa: ldloc.s 28
	IL_41ac: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::Add(!0)
	// 					if ((bool)selfEffect3.Icon)
	IL_41b1: ldloc.s 28
	IL_41b3: ldfld class [UnityEngine.CoreModule]UnityEngine.Sprite SelfEffect::Icon
	IL_41b8: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_41bd: brfalse.s IL_4230

	// 						SpecialEffectsGraphics specialEffectsGraphics3 = Object.Instantiate(gamePlayer.EffectPrefab);
	IL_41bf: ldloc.1
	IL_41c0: ldfld class SpecialEffectsGraphics GamePlayer::EffectPrefab
	IL_41c5: call !!0 [UnityEngine.CoreModule]UnityEngine.Object::Instantiate<class SpecialEffectsGraphics>(!!0)
	IL_41ca: stloc.s 29
	// 						gamePlayer.CurrentEffectVisuals.Add(specialEffectsGraphics3);
	IL_41cc: ldloc.1
	IL_41cd: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
	IL_41d2: ldloc.s 29
	IL_41d4: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Add(!0)
	// 						specialEffectsGraphics3.transform.SetParent(gamePlayer.EffectsCardPos);
	IL_41d9: ldloc.s 29
	IL_41db: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_41e0: ldloc.1
	IL_41e1: ldfld class [UnityEngine.CoreModule]UnityEngine.RectTransform GamePlayer::EffectsCardPos
	IL_41e6: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::SetParent(class [UnityEngine.CoreModule]UnityEngine.Transform)
	// 						specialEffectsGraphics3.transform.SetAsFirstSibling();
	IL_41eb: ldloc.s 29
	IL_41ed: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_41f2: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::SetAsFirstSibling()
	// 						specialEffectsGraphics3.transform.localScale = Vector3.one;
	IL_41f7: ldloc.s 29
	IL_41f9: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_41fe: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_one()
	IL_4203: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_localScale(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 						gamePlayer.CurrentSelfEffects[gamePlayer.CurrentSelfEffects.Count - 1].AssociatedFeedback = specialEffectsGraphics3;
	IL_4208: ldloc.1
	IL_4209: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_420e: ldloc.1
	IL_420f: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_4214: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_4219: ldc.i4.1
	IL_421a: sub
	IL_421b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
	IL_4220: ldloc.s 29
	IL_4222: stfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
	// 						specialEffectsGraphics3.Init(selfEffect3);
	IL_4227: ldloc.s 29
	IL_4229: ldloc.s 28
	IL_422b: callvirt instance void SpecialEffectsGraphics::Init(class SelfEffect)

	// 			if (enemy.Model.Specials[specialIndex].StunPlayer && gamePlayer.PlayerHand.Count > 0 && gamePlayer.willBeStunned(<directDamage>5__12, enemy.Model.Specials[specialIndex].DirectArmorPiercing, enemy))
	IL_4230: ldarg.0
	IL_4231: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4236: ldfld class Enemy InGameEnemy::Model
	IL_423b: ldfld class EnemySpecial[] Enemy::Specials
	IL_4240: ldarg.0
	IL_4241: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_4246: ldelem.ref
	IL_4247: ldfld bool EnemySpecial::StunPlayer
	IL_424c: brfalse IL_44d9

	IL_4251: ldloc.1
	IL_4252: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_4257: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_425c: ldc.i4.0
	IL_425d: ble IL_44d9

	IL_4262: ldloc.1
	IL_4263: ldarg.0
	IL_4264: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<directDamage>5__12'
	IL_4269: ldarg.0
	IL_426a: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_426f: ldfld class Enemy InGameEnemy::Model
	IL_4274: ldfld class EnemySpecial[] Enemy::Specials
	IL_4279: ldarg.0
	IL_427a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_427f: ldelem.ref
	IL_4280: ldfld int32 EnemySpecial::DirectArmorPiercing
	IL_4285: ldarg.0
	IL_4286: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_428b: call instance bool GamePlayer::willBeStunned(int32, int32, class InGameEnemy)
	IL_4290: brfalse IL_44d9

	// 				<totalDmg>5__13 = Random.Range(0, gamePlayer.PlayerHand.Count);
	IL_4295: ldarg.0
	IL_4296: ldc.i4.0
	IL_4297: ldloc.1
	IL_4298: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_429d: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_42a2: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
	IL_42a7: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	// 				gamePlayer.PlayerHand[<totalDmg>5__13].Graphics.StartDiscardParticles();
	IL_42ac: ldloc.1
	IL_42ad: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_42b2: ldarg.0
	IL_42b3: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_42b8: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_42bd: ldfld class CardGraphics InGameCard::Graphics
	IL_42c2: callvirt instance void CardGraphics::StartDiscardParticles()
	// 				if ((bool)gamePlayer.SoundObjects.DiscardCard)
	IL_42c7: ldloc.1
	IL_42c8: ldfld class GameSounds GamePlayer::SoundObjects
	IL_42cd: ldfld class RandomSoundPlay GameSounds::DiscardCard
	IL_42d2: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_42d7: brfalse.s IL_42e9

	// 					gamePlayer.SoundObjects.DiscardCard.PlaySound();
	IL_42d9: ldloc.1
	IL_42da: ldfld class GameSounds GamePlayer::SoundObjects
	IL_42df: ldfld class RandomSoundPlay GameSounds::DiscardCard
	IL_42e4: callvirt instance void RandomSoundPlay::PlaySound()

	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.Shrink(gamePlayer.PlayerHand[<totalDmg>5__13].Graphics.gameObject, gamePlayer.CardTravellingTime));
	IL_42e9: ldarg.0
	IL_42ea: ldloc.1
	IL_42eb: ldloc.1
	IL_42ec: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_42f1: ldarg.0
	IL_42f2: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_42f7: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_42fc: ldfld class CardGraphics InGameCard::Graphics
	IL_4301: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_4306: ldloc.1
	IL_4307: ldfld float32 GamePlayer::CardTravellingTime
	IL_430c: call class [netstandard]System.Collections.IEnumerator CardAnimations::Shrink(class [UnityEngine.CoreModule]UnityEngine.GameObject, float32)
	IL_4311: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_4316: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 36;
	IL_431b: ldarg.0
	IL_431c: ldc.i4.s 36
	IL_431e: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_4323: ldc.i4.1
	IL_4324: ret

	// 		<>1__state = -1;
	IL_4325: ldarg.0
	IL_4326: ldc.i4.m1
	IL_4327: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		gamePlayer.PlayerHand[<totalDmg>5__13].Graphics.StopDiscardParticles();
	IL_432c: ldloc.1
	IL_432d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_4332: ldarg.0
	IL_4333: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_4338: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_433d: ldfld class CardGraphics InGameCard::Graphics
	IL_4342: callvirt instance void CardGraphics::StopDiscardParticles()
	// 		gamePlayer.PlayerHand[<totalDmg>5__13].transform.position = gamePlayer.DeckPos.position;
	IL_4347: ldloc.1
	IL_4348: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_434d: ldarg.0
	IL_434e: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_4353: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_4358: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_435d: ldloc.1
	IL_435e: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::DeckPos
	IL_4363: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_4368: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 		gamePlayer.PlayerHand[<totalDmg>5__13].Graphics.gameObject.SetActive(value: false);
	IL_436d: ldloc.1
	IL_436e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_4373: ldarg.0
	IL_4374: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_4379: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_437e: ldfld class CardGraphics InGameCard::Graphics
	IL_4383: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_4388: ldc.i4.0
	IL_4389: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// 		gamePlayer.PlayedCards.Add(gamePlayer.PlayerHand[<totalDmg>5__13]);
	IL_438e: ldloc.1
	IL_438f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayedCards
	IL_4394: ldloc.1
	IL_4395: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_439a: ldarg.0
	IL_439b: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_43a0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_43a5: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameCard>::Add(!0)
	// 		gamePlayer.PlayerHand.RemoveAt(<totalDmg>5__13);
	IL_43aa: ldloc.1
	IL_43ab: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_43b0: ldarg.0
	IL_43b1: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_43b6: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameCard>::RemoveAt(int32)
	// 		if (gamePlayer.PlayerHand.Count > 0)
	IL_43bb: ldloc.1
	IL_43bc: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_43c1: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_43c6: ldc.i4.0
	IL_43c7: ble IL_44d9

	// 			<k>5__16 = 0;
	IL_43cc: ldarg.0
	IL_43cd: ldc.i4.0
	IL_43ce: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	// 			goto IL_44c3;
	IL_43d3: br IL_44c3

	// 			if (!(Vector2.SqrMagnitude((Vector2)gamePlayer.PlayerHand[<k>5__16].transform.position - (Vector2)gamePlayer.PlayedCardPos.position) <= 0.010000001f))
	IL_43d8: ldloc.1
	IL_43d9: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_43de: ldarg.0
	IL_43df: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_43e4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_43e9: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_43ee: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_43f3: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Implicit(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_43f8: ldloc.1
	IL_43f9: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_43fe: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_4403: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Implicit(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_4408: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector2, valuetype [UnityEngine.CoreModule]UnityEngine.Vector2)
	IL_440d: call float32 [UnityEngine.CoreModule]UnityEngine.Vector2::SqrMagnitude(valuetype [UnityEngine.CoreModule]UnityEngine.Vector2)
	IL_4412: ldc.r4 0.010000001
	IL_4417: ble IL_44b1

	// 				if (<k>5__16 == gamePlayer.PlayerHand.Count - 1)
	IL_441c: ldarg.0
	IL_441d: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_4422: ldloc.1
	IL_4423: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_4428: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_442d: ldc.i4.1
	IL_442e: sub
	IL_442f: bne.un.s IL_447d

	// 					<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.PlayerHand[<k>5__16].gameObject, gamePlayer.CalculateCardPos(<k>5__16), gamePlayer.CardTravellingTime));
	IL_4431: ldarg.0
	IL_4432: ldloc.1
	IL_4433: ldloc.1
	IL_4434: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_4439: ldarg.0
	IL_443a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_443f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_4444: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_4449: ldloc.1
	IL_444a: ldarg.0
	IL_444b: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_4450: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_4455: ldloc.1
	IL_4456: ldfld float32 GamePlayer::CardTravellingTime
	IL_445b: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_4460: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_4465: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 					<>1__state = 37;
	IL_446a: ldarg.0
	IL_446b: ldc.i4.s 37
	IL_446d: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 					return true;
	IL_4472: ldc.i4.1
	IL_4473: ret

	// 		<>1__state = -1;
	IL_4474: ldarg.0
	IL_4475: ldc.i4.m1
	IL_4476: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_44b1;
	IL_447b: br.s IL_44b1

	// 				gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.PlayerHand[<k>5__16].gameObject, gamePlayer.CalculateCardPos(<k>5__16), gamePlayer.CardTravellingTime));
	IL_447d: ldloc.1
	IL_447e: ldloc.1
	IL_447f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_4484: ldarg.0
	IL_4485: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_448a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_448f: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_4494: ldloc.1
	IL_4495: ldarg.0
	IL_4496: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_449b: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_44a0: ldloc.1
	IL_44a1: ldfld float32 GamePlayer::CardTravellingTime
	IL_44a6: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_44ab: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_44b0: pop

	// 		<k>5__16++;
	IL_44b1: ldarg.0
	IL_44b2: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_44b7: stloc.s 10
	// 		if (<k>5__16 < gamePlayer.PlayerHand.Count)
	IL_44b9: ldarg.0
	IL_44ba: ldloc.s 10
	IL_44bc: ldc.i4.1
	IL_44bd: add
	IL_44be: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'

	IL_44c3: ldarg.0
	IL_44c4: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_44c9: ldloc.1
	IL_44ca: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_44cf: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_44d4: blt IL_43d8

	// 		if (gamePlayer.TotalDamageTaken(<directDamage>5__12, enemy.Model.Specials[specialIndex].DirectArmorPiercing) > 0 && <onImpactLoot>5__11.Count > 0)
	IL_44d9: ldloc.1
	IL_44da: ldarg.0
	IL_44db: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<directDamage>5__12'
	IL_44e0: ldarg.0
	IL_44e1: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_44e6: ldfld class Enemy InGameEnemy::Model
	IL_44eb: ldfld class EnemySpecial[] Enemy::Specials
	IL_44f0: ldarg.0
	IL_44f1: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_44f6: ldelem.ref
	IL_44f7: ldfld int32 EnemySpecial::DirectArmorPiercing
	IL_44fc: call instance int32 GamePlayer::TotalDamageTaken(int32, int32)
	IL_4501: ldc.i4.0
	IL_4502: ble.s IL_4578

	IL_4504: ldarg.0
	IL_4505: ldfld class [netstandard]System.Collections.Generic.List`1<class InRunLoot> GamePlayer/'<ActivateEnemySpecial>d__204'::'<onImpactLoot>5__11'
	IL_450a: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InRunLoot>::get_Count()
	IL_450f: ldc.i4.0
	IL_4510: ble.s IL_4578

	// 			<>2__current = gamePlayer.StartCoroutine(gamePlayer.AddInRunLoot(<onImpactLoot>5__11.ToArray(), enemy.Model.Specials[specialIndex].RuleForInRunLoot, enemy.Model.Specials[specialIndex].RandomInRunAmt));
	IL_4512: ldarg.0
	IL_4513: ldloc.1
	IL_4514: ldloc.1
	IL_4515: ldarg.0
	IL_4516: ldfld class [netstandard]System.Collections.Generic.List`1<class InRunLoot> GamePlayer/'<ActivateEnemySpecial>d__204'::'<onImpactLoot>5__11'
	IL_451b: callvirt instance !0[] class [netstandard]System.Collections.Generic.List`1<class InRunLoot>::ToArray()
	IL_4520: ldarg.0
	IL_4521: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4526: ldfld class Enemy InGameEnemy::Model
	IL_452b: ldfld class EnemySpecial[] Enemy::Specials
	IL_4530: ldarg.0
	IL_4531: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_4536: ldelem.ref
	IL_4537: ldfld valuetype LootRule EnemySpecial::RuleForInRunLoot
	IL_453c: ldarg.0
	IL_453d: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4542: ldfld class Enemy InGameEnemy::Model
	IL_4547: ldfld class EnemySpecial[] Enemy::Specials
	IL_454c: ldarg.0
	IL_454d: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_4552: ldelem.ref
	IL_4553: ldfld int32 EnemySpecial::RandomInRunAmt
	IL_4558: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::AddInRunLoot(class InRunLoot[], valuetype LootRule, int32)
	IL_455d: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_4562: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 			<>1__state = 38;
	IL_4567: ldarg.0
	IL_4568: ldc.i4.s 38
	IL_456a: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 			return true;
	IL_456f: ldc.i4.1
	IL_4570: ret

	// 		<>1__state = -1;
	IL_4571: ldarg.0
	IL_4572: ldc.i4.m1
	IL_4573: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'

	// 		for (int num3 = gamePlayer.CurrentSelfEffects.Count - 1; num3 >= 0; num3--)
	IL_4578: ldloc.1
	IL_4579: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_457e: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_4583: ldc.i4.1
	IL_4584: sub
	IL_4585: stloc.s 30
	// 			if (gamePlayer.CurrentSelfEffects[num3].DurationType != SelfEffectDurationTypes.Turns && gamePlayer.CurrentSelfEffects[num3].Duration == 0)
	IL_4587: br IL_4641
	// loop start (head: IL_4641)
		IL_458c: ldloc.1
		IL_458d: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_4592: ldloc.s 30
		IL_4594: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_4599: ldfld valuetype SelfEffectDurationTypes SelfEffect::DurationType
		IL_459e: brfalse IL_463b

		IL_45a3: ldloc.1
		IL_45a4: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_45a9: ldloc.s 30
		IL_45ab: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_45b0: ldfld int32 SelfEffect::Duration
		IL_45b5: brtrue IL_463b

		// 				if ((bool)gamePlayer.CurrentSelfEffects[num3].AssociatedFeedback)
		IL_45ba: ldloc.1
		IL_45bb: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_45c0: ldloc.s 30
		IL_45c2: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_45c7: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_45cc: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_45d1: brfalse.s IL_462e

		// 					Debug.Log(gamePlayer.CurrentSelfEffects[num3].EffectName + " - Removing during enemy special because the effect has duration 0");
		IL_45d3: ldloc.1
		IL_45d4: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_45d9: ldloc.s 30
		IL_45db: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_45e0: ldfld string SelfEffect::EffectName
		IL_45e5: ldstr " - Removing during enemy special because the effect has duration 0"
		IL_45ea: call string [netstandard]System.String::Concat(string, string)
		IL_45ef: call void [UnityEngine.CoreModule]UnityEngine.Debug::Log(object)
		// 					gamePlayer.CurrentEffectVisuals.Remove(gamePlayer.CurrentSelfEffects[num3].AssociatedFeedback);
		IL_45f4: ldloc.1
		IL_45f5: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
		IL_45fa: ldloc.1
		IL_45fb: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_4600: ldloc.s 30
		IL_4602: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_4607: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_460c: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Remove(!0)
		IL_4611: pop
		// 					Object.Destroy(gamePlayer.CurrentSelfEffects[num3].AssociatedFeedback.gameObject);
		IL_4612: ldloc.1
		IL_4613: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_4618: ldloc.s 30
		IL_461a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_461f: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_4624: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
		IL_4629: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

		// 				gamePlayer.CurrentSelfEffects.RemoveAt(num3);
		IL_462e: ldloc.1
		IL_462f: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_4634: ldloc.s 30
		IL_4636: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::RemoveAt(int32)

		// 		for (int num3 = gamePlayer.CurrentSelfEffects.Count - 1; num3 >= 0; num3--)
		IL_463b: ldloc.s 30
		IL_463d: ldc.i4.1
		IL_463e: sub
		IL_463f: stloc.s 30

		// 		for (int num3 = gamePlayer.CurrentSelfEffects.Count - 1; num3 >= 0; num3--)
		IL_4641: ldloc.s 30
		IL_4643: ldc.i4.0
		IL_4644: bge IL_458c
	// end loop

	// 		if ((bool)enemy && enemy.CurrentHP > 0)
	IL_4649: ldarg.0
	IL_464a: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_464f: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_4654: brfalse IL_4f50

	IL_4659: ldarg.0
	IL_465a: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_465f: ldfld int32 InGameEnemy::CurrentHP
	IL_4664: ldc.i4.0
	IL_4665: ble IL_4f50

	// 			enemy.Graphics.attacking = false;
	IL_466a: ldarg.0
	IL_466b: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4670: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_4675: ldc.i4.0
	IL_4676: stfld bool EnemyGraphics::attacking
	// 			if (!gamePlayer.CurrentRoom.DynamicHiddenEnemies.Contains(enemy))
	IL_467b: ldloc.1
	IL_467c: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_4681: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::DynamicHiddenEnemies
	IL_4686: ldarg.0
	IL_4687: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_468c: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Contains(!0)
	IL_4691: brtrue IL_4f50

	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(enemy.gameObject, gamePlayer.CalculateEnemyPos(gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(enemy)), gamePlayer.CardTravellingTime));
	IL_4696: ldarg.0
	IL_4697: ldloc.1
	IL_4698: ldarg.0
	IL_4699: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_469e: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_46a3: ldloc.1
	IL_46a4: ldloc.1
	IL_46a5: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_46aa: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_46af: ldarg.0
	IL_46b0: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_46b5: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_46ba: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_46bf: ldloc.1
	IL_46c0: ldfld float32 GamePlayer::CardTravellingTime
	IL_46c5: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_46ca: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_46cf: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 39;
	IL_46d4: ldarg.0
	IL_46d5: ldc.i4.s 39
	IL_46d7: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_46dc: ldc.i4.1
	IL_46dd: ret

	// 		<>1__state = -1;
	IL_46de: ldarg.0
	IL_46df: ldc.i4.m1
	IL_46e0: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_4f50;
	IL_46e5: br IL_4f50

	// 		if (enemy.Model.Specials[specialIndex].IsDialog && (bool)gamePlayer.TextPrefabs.EnemyDialog)
	IL_46ea: ldarg.0
	IL_46eb: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_46f0: ldfld class Enemy InGameEnemy::Model
	IL_46f5: ldfld class EnemySpecial[] Enemy::Specials
	IL_46fa: ldarg.0
	IL_46fb: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_4700: ldelem.ref
	IL_4701: ldfld bool EnemySpecial::IsDialog
	IL_4706: brfalse IL_496a

	IL_470b: ldloc.1
	IL_470c: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_4711: ldfld class AnimatedText TextObjects::EnemyDialog
	IL_4716: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_471b: brfalse IL_496a

	// 			if ((bool)gamePlayer.SoundObjects.EnemyDialog && (bool)enemy.Model.Specials[specialIndex].DialogSound)
	IL_4720: ldloc.1
	IL_4721: ldfld class GameSounds GamePlayer::SoundObjects
	IL_4726: ldfld class RandomSoundPlay GameSounds::EnemyDialog
	IL_472b: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_4730: brfalse.s IL_4781

	IL_4732: ldarg.0
	IL_4733: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4738: ldfld class Enemy InGameEnemy::Model
	IL_473d: ldfld class EnemySpecial[] Enemy::Specials
	IL_4742: ldarg.0
	IL_4743: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_4748: ldelem.ref
	IL_4749: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioClip EnemySpecial::DialogSound
	IL_474e: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_4753: brfalse.s IL_4781

	// 				gamePlayer.SoundObjects.EnemyDialog.PlaySound(enemy.Model.Specials[specialIndex].DialogSound);
	IL_4755: ldloc.1
	IL_4756: ldfld class GameSounds GamePlayer::SoundObjects
	IL_475b: ldfld class RandomSoundPlay GameSounds::EnemyDialog
	IL_4760: ldarg.0
	IL_4761: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4766: ldfld class Enemy InGameEnemy::Model
	IL_476b: ldfld class EnemySpecial[] Enemy::Specials
	IL_4770: ldarg.0
	IL_4771: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_4776: ldelem.ref
	IL_4777: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioClip EnemySpecial::DialogSound
	IL_477c: callvirt instance void RandomSoundPlay::PlaySound(class [UnityEngine.AudioModule]UnityEngine.AudioClip)

	// 			gamePlayer.StartCoroutine(CardAnimations.RepeatedPulses(enemy.gameObject, 1.15f, 0.25f, 5, skippable: true));
	IL_4781: ldloc.1
	IL_4782: ldarg.0
	IL_4783: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4788: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_478d: ldc.r4 1.15
	IL_4792: ldc.r4 0.25
	IL_4797: ldc.i4.5
	IL_4798: ldc.i4.1
	IL_4799: call class [netstandard]System.Collections.IEnumerator CardAnimations::RepeatedPulses(class [UnityEngine.CoreModule]UnityEngine.GameObject, float32, float32, int32, bool)
	IL_479e: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_47a3: pop
	// 			if (enemy.Model.Specials[specialIndex].QuickAnimation)
	IL_47a4: ldarg.0
	IL_47a5: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_47aa: ldfld class Enemy InGameEnemy::Model
	IL_47af: ldfld class EnemySpecial[] Enemy::Specials
	IL_47b4: ldarg.0
	IL_47b5: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_47ba: ldelem.ref
	IL_47bb: ldfld bool EnemySpecial::QuickAnimation
	IL_47c0: brfalse.s IL_4835

	// 				gamePlayer.StartCoroutine(gamePlayer.PlayTextSkippable(gamePlayer.TextPrefabs.EnemyDialog, enemy.Model.Specials[specialIndex].InGameName, enemy.transform.position - new Vector3(0f, enemy.Graphics.Height / 1.5f, 0f)));
	IL_47c2: ldloc.1
	IL_47c3: ldloc.1
	IL_47c4: ldloc.1
	IL_47c5: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_47ca: ldfld class AnimatedText TextObjects::EnemyDialog
	IL_47cf: ldarg.0
	IL_47d0: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_47d5: ldfld class Enemy InGameEnemy::Model
	IL_47da: ldfld class EnemySpecial[] Enemy::Specials
	IL_47df: ldarg.0
	IL_47e0: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_47e5: ldelem.ref
	IL_47e6: ldfld string EnemySpecial::InGameName
	IL_47eb: ldarg.0
	IL_47ec: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_47f1: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_47f6: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_47fb: ldc.r4 0.0
	IL_4800: ldarg.0
	IL_4801: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4806: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_480b: callvirt instance float32 EnemyGraphics::get_Height()
	IL_4810: ldc.r4 1.5
	IL_4815: div
	IL_4816: ldc.r4 0.0
	IL_481b: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_4820: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_4825: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayTextSkippable(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_482a: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_482f: pop
	// 				goto IL_48ca;
	IL_4830: br IL_48ca

	// 			<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayDialog(enemy.Model.Specials[specialIndex].InGameName, enemy.transform.position - new Vector3(0f, enemy.Graphics.UnscaledHeight / 1.5f, 0f), enemy.Model.Specials[specialIndex].DialogDuration));
	IL_4835: ldarg.0
	IL_4836: ldloc.1
	IL_4837: ldloc.1
	IL_4838: ldarg.0
	IL_4839: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_483e: ldfld class Enemy InGameEnemy::Model
	IL_4843: ldfld class EnemySpecial[] Enemy::Specials
	IL_4848: ldarg.0
	IL_4849: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_484e: ldelem.ref
	IL_484f: ldfld string EnemySpecial::InGameName
	IL_4854: ldarg.0
	IL_4855: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_485a: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_485f: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_4864: ldc.r4 0.0
	IL_4869: ldarg.0
	IL_486a: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_486f: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_4874: callvirt instance float32 EnemyGraphics::get_UnscaledHeight()
	IL_4879: ldc.r4 1.5
	IL_487e: div
	IL_487f: ldc.r4 0.0
	IL_4884: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_4889: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_488e: ldarg.0
	IL_488f: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4894: ldfld class Enemy InGameEnemy::Model
	IL_4899: ldfld class EnemySpecial[] Enemy::Specials
	IL_489e: ldarg.0
	IL_489f: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_48a4: ldelem.ref
	IL_48a5: ldfld float32 EnemySpecial::DialogDuration
	IL_48aa: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayDialog(string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_48af: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_48b4: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 			<>1__state = 40;
	IL_48b9: ldarg.0
	IL_48ba: ldc.i4.s 40
	IL_48bc: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 			return true;
	IL_48c1: ldc.i4.1
	IL_48c2: ret

	// 		<>1__state = -1;
	IL_48c3: ldarg.0
	IL_48c4: ldc.i4.m1
	IL_48c5: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'

	// 		if ((bool)gamePlayer.SoundObjects.EnemySpecial)
	IL_48ca: ldloc.1
	IL_48cb: ldfld class GameSounds GamePlayer::SoundObjects
	IL_48d0: ldfld class RandomSoundPlay GameSounds::EnemySpecial
	IL_48d5: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_48da: brfalse IL_4b07

	// 			if ((bool)enemy.Model.Specials[specialIndex].SoundEffect)
	IL_48df: ldarg.0
	IL_48e0: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_48e5: ldfld class Enemy InGameEnemy::Model
	IL_48ea: ldfld class EnemySpecial[] Enemy::Specials
	IL_48ef: ldarg.0
	IL_48f0: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_48f5: ldelem.ref
	IL_48f6: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioClip EnemySpecial::SoundEffect
	IL_48fb: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_4900: brfalse.s IL_4933

	// 				gamePlayer.SoundObjects.EnemySpecial.PlaySound(enemy.Model.Specials[specialIndex].SoundEffect);
	IL_4902: ldloc.1
	IL_4903: ldfld class GameSounds GamePlayer::SoundObjects
	IL_4908: ldfld class RandomSoundPlay GameSounds::EnemySpecial
	IL_490d: ldarg.0
	IL_490e: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4913: ldfld class Enemy InGameEnemy::Model
	IL_4918: ldfld class EnemySpecial[] Enemy::Specials
	IL_491d: ldarg.0
	IL_491e: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_4923: ldelem.ref
	IL_4924: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioClip EnemySpecial::SoundEffect
	IL_4929: callvirt instance void RandomSoundPlay::PlaySound(class [UnityEngine.AudioModule]UnityEngine.AudioClip)
	// 			else if (enemy.Model.Specials[specialIndex].Animation != EnemySpecialAnimation.None)
	IL_492e: br IL_4b07

	IL_4933: ldarg.0
	IL_4934: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4939: ldfld class Enemy InGameEnemy::Model
	IL_493e: ldfld class EnemySpecial[] Enemy::Specials
	IL_4943: ldarg.0
	IL_4944: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_4949: ldelem.ref
	IL_494a: ldfld valuetype EnemySpecialAnimation EnemySpecial::Animation
	IL_494f: ldc.i4.4
	IL_4950: beq IL_4b07

	// 				gamePlayer.SoundObjects.EnemySpecial.PlaySound();
	IL_4955: ldloc.1
	IL_4956: ldfld class GameSounds GamePlayer::SoundObjects
	IL_495b: ldfld class RandomSoundPlay GameSounds::EnemySpecial
	IL_4960: callvirt instance void RandomSoundPlay::PlaySound()
	// 		goto IL_4b07;
	IL_4965: br IL_4b07

	// 		if ((bool)gamePlayer.TextPrefabs.EnemySpecial)
	IL_496a: ldloc.1
	IL_496b: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_4970: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_4975: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_497a: brfalse IL_4b07

	// 			if (enemy.Model.Specials[specialIndex].QuickAnimation)
	IL_497f: ldarg.0
	IL_4980: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4985: ldfld class Enemy InGameEnemy::Model
	IL_498a: ldfld class EnemySpecial[] Enemy::Specials
	IL_498f: ldarg.0
	IL_4990: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_4995: ldelem.ref
	IL_4996: ldfld bool EnemySpecial::QuickAnimation
	IL_499b: brfalse.s IL_4a10

	// 				gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, enemy.Model.Specials[specialIndex].InGameName, enemy.transform.position - new Vector3(0f, enemy.Graphics.Height / 1.5f, 0f)));
	IL_499d: ldloc.1
	IL_499e: ldloc.1
	IL_499f: ldloc.1
	IL_49a0: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_49a5: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_49aa: ldarg.0
	IL_49ab: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_49b0: ldfld class Enemy InGameEnemy::Model
	IL_49b5: ldfld class EnemySpecial[] Enemy::Specials
	IL_49ba: ldarg.0
	IL_49bb: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_49c0: ldelem.ref
	IL_49c1: ldfld string EnemySpecial::InGameName
	IL_49c6: ldarg.0
	IL_49c7: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_49cc: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_49d1: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_49d6: ldc.r4 0.0
	IL_49db: ldarg.0
	IL_49dc: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_49e1: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_49e6: callvirt instance float32 EnemyGraphics::get_Height()
	IL_49eb: ldc.r4 1.5
	IL_49f0: div
	IL_49f1: ldc.r4 0.0
	IL_49f6: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_49fb: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_4a00: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_4a05: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_4a0a: pop
	// 				goto IL_4a94;
	IL_4a0b: br IL_4a94

	// 			<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, enemy.Model.Specials[specialIndex].InGameName, enemy.transform.position - new Vector3(0f, enemy.Graphics.Height / 1.5f, 0f)));
	IL_4a10: ldarg.0
	IL_4a11: ldloc.1
	IL_4a12: ldloc.1
	IL_4a13: ldloc.1
	IL_4a14: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_4a19: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_4a1e: ldarg.0
	IL_4a1f: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4a24: ldfld class Enemy InGameEnemy::Model
	IL_4a29: ldfld class EnemySpecial[] Enemy::Specials
	IL_4a2e: ldarg.0
	IL_4a2f: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_4a34: ldelem.ref
	IL_4a35: ldfld string EnemySpecial::InGameName
	IL_4a3a: ldarg.0
	IL_4a3b: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4a40: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_4a45: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_4a4a: ldc.r4 0.0
	IL_4a4f: ldarg.0
	IL_4a50: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4a55: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_4a5a: callvirt instance float32 EnemyGraphics::get_Height()
	IL_4a5f: ldc.r4 1.5
	IL_4a64: div
	IL_4a65: ldc.r4 0.0
	IL_4a6a: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_4a6f: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_4a74: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_4a79: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_4a7e: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 			<>1__state = 41;
	IL_4a83: ldarg.0
	IL_4a84: ldc.i4.s 41
	IL_4a86: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 			return true;
	IL_4a8b: ldc.i4.1
	IL_4a8c: ret

	// 		<>1__state = -1;
	IL_4a8d: ldarg.0
	IL_4a8e: ldc.i4.m1
	IL_4a8f: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'

	// 		if ((bool)gamePlayer.SoundObjects.EnemySpecial)
	IL_4a94: ldloc.1
	IL_4a95: ldfld class GameSounds GamePlayer::SoundObjects
	IL_4a9a: ldfld class RandomSoundPlay GameSounds::EnemySpecial
	IL_4a9f: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_4aa4: brfalse.s IL_4b07

	// 			if ((bool)enemy.Model.Specials[specialIndex].SoundEffect)
	IL_4aa6: ldarg.0
	IL_4aa7: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4aac: ldfld class Enemy InGameEnemy::Model
	IL_4ab1: ldfld class EnemySpecial[] Enemy::Specials
	IL_4ab6: ldarg.0
	IL_4ab7: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_4abc: ldelem.ref
	IL_4abd: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioClip EnemySpecial::SoundEffect
	IL_4ac2: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_4ac7: brfalse.s IL_4af7

	// 				gamePlayer.SoundObjects.EnemySpecial.PlaySound(enemy.Model.Specials[specialIndex].SoundEffect);
	IL_4ac9: ldloc.1
	IL_4aca: ldfld class GameSounds GamePlayer::SoundObjects
	IL_4acf: ldfld class RandomSoundPlay GameSounds::EnemySpecial
	IL_4ad4: ldarg.0
	IL_4ad5: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4ada: ldfld class Enemy InGameEnemy::Model
	IL_4adf: ldfld class EnemySpecial[] Enemy::Specials
	IL_4ae4: ldarg.0
	IL_4ae5: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_4aea: ldelem.ref
	IL_4aeb: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioClip EnemySpecial::SoundEffect
	IL_4af0: callvirt instance void RandomSoundPlay::PlaySound(class [UnityEngine.AudioModule]UnityEngine.AudioClip)
	// 				gamePlayer.SoundObjects.EnemySpecial.PlaySound();
	IL_4af5: br.s IL_4b07

	IL_4af7: ldloc.1
	IL_4af8: ldfld class GameSounds GamePlayer::SoundObjects
	IL_4afd: ldfld class RandomSoundPlay GameSounds::EnemySpecial
	IL_4b02: callvirt instance void RandomSoundPlay::PlaySound()

	// 		if (<enemyIndex>5__5 < gamePlayer.CurrentRoom.CurrentEnemies.Count && <enemyIndex>5__5 >= 0)
	IL_4b07: ldarg.0
	IL_4b08: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_4b0d: ldloc.1
	IL_4b0e: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_4b13: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_4b18: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_4b1d: bge IL_4dc5

	IL_4b22: ldarg.0
	IL_4b23: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_4b28: ldc.i4.0
	IL_4b29: blt IL_4dc5

	// 			switch (enemy.Specials[specialIndex].Animation)
	IL_4b2e: ldarg.0
	IL_4b2f: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4b34: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_4b39: ldarg.0
	IL_4b3a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_4b3f: ldelem.ref
	IL_4b40: ldfld valuetype EnemySpecialAnimation EnemySpecial::Animation
	IL_4b45: stloc.3
	// (no C# code)
	IL_4b46: ldloc.3
	IL_4b47: switch (IL_4b61, IL_4c3e, IL_4c8c, IL_4cc9)

	// 				if (enemy.transform.position != gamePlayer.CalculateEnemyPos(<enemyIndex>5__5) - new Vector3(0f, 1f, 0f))
	IL_4b5c: br IL_4dc5

	IL_4b61: ldarg.0
	IL_4b62: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4b67: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_4b6c: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_4b71: ldloc.1
	IL_4b72: ldarg.0
	IL_4b73: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_4b78: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_4b7d: ldc.r4 0.0
	IL_4b82: ldc.r4 1
	IL_4b87: ldc.r4 0.0
	IL_4b8c: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_4b91: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_4b96: call bool [UnityEngine.CoreModule]UnityEngine.Vector3::op_Inequality(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_4b9b: brfalse.s IL_4bfa

	// 					<>2__current = gamePlayer.StartCoroutine(CardAnimations.BackAndForth(enemy.gameObject, gamePlayer.CalculateEnemyPos(<enemyIndex>5__5) - new Vector3(0f, 1f, 0f), gamePlayer.CardTravellingTime));
	IL_4b9d: ldarg.0
	IL_4b9e: ldloc.1
	IL_4b9f: ldarg.0
	IL_4ba0: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4ba5: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_4baa: ldloc.1
	IL_4bab: ldarg.0
	IL_4bac: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_4bb1: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_4bb6: ldc.r4 0.0
	IL_4bbb: ldc.r4 1
	IL_4bc0: ldc.r4 0.0
	IL_4bc5: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_4bca: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_4bcf: ldloc.1
	IL_4bd0: ldfld float32 GamePlayer::CardTravellingTime
	IL_4bd5: call class [netstandard]System.Collections.IEnumerator CardAnimations::BackAndForth(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_4bda: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_4bdf: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 					<>1__state = 42;
	IL_4be4: ldarg.0
	IL_4be5: ldc.i4.s 42
	IL_4be7: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 					return true;
	IL_4bec: ldc.i4.1
	IL_4bed: ret

	// 		<>1__state = -1;
	IL_4bee: ldarg.0
	IL_4bef: ldc.i4.m1
	IL_4bf0: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_4dc5;
	IL_4bf5: br IL_4dc5

	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.BackAndForth(enemy.gameObject, gamePlayer.CalculateEnemyPos(<enemyIndex>5__5), gamePlayer.CardTravellingTime));
	IL_4bfa: ldarg.0
	IL_4bfb: ldloc.1
	IL_4bfc: ldarg.0
	IL_4bfd: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4c02: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_4c07: ldloc.1
	IL_4c08: ldarg.0
	IL_4c09: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_4c0e: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_4c13: ldloc.1
	IL_4c14: ldfld float32 GamePlayer::CardTravellingTime
	IL_4c19: call class [netstandard]System.Collections.IEnumerator CardAnimations::BackAndForth(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_4c1e: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_4c23: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 43;
	IL_4c28: ldarg.0
	IL_4c29: ldc.i4.s 43
	IL_4c2b: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_4c30: ldc.i4.1
	IL_4c31: ret

	// 		<>1__state = -1;
	IL_4c32: ldarg.0
	IL_4c33: ldc.i4.m1
	IL_4c34: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_4dc5;
	IL_4c39: br IL_4dc5

	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.BackAndForth(enemy.gameObject, gamePlayer.CalculateEnemyPos(<enemyIndex>5__5) + Vector3.up, gamePlayer.CardTravellingTime));
	IL_4c3e: ldarg.0
	IL_4c3f: ldloc.1
	IL_4c40: ldarg.0
	IL_4c41: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4c46: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_4c4b: ldloc.1
	IL_4c4c: ldarg.0
	IL_4c4d: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_4c52: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_4c57: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_up()
	IL_4c5c: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_4c61: ldloc.1
	IL_4c62: ldfld float32 GamePlayer::CardTravellingTime
	IL_4c67: call class [netstandard]System.Collections.IEnumerator CardAnimations::BackAndForth(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_4c6c: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_4c71: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 44;
	IL_4c76: ldarg.0
	IL_4c77: ldc.i4.s 44
	IL_4c79: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_4c7e: ldc.i4.1
	IL_4c7f: ret

	// 		<>1__state = -1;
	IL_4c80: ldarg.0
	IL_4c81: ldc.i4.m1
	IL_4c82: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_4dc5;
	IL_4c87: br IL_4dc5

	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.Pulse(enemy.gameObject, 1.5f, gamePlayer.CardTravellingTime));
	IL_4c8c: ldarg.0
	IL_4c8d: ldloc.1
	IL_4c8e: ldarg.0
	IL_4c8f: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4c94: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_4c99: ldc.r4 1.5
	IL_4c9e: ldloc.1
	IL_4c9f: ldfld float32 GamePlayer::CardTravellingTime
	IL_4ca4: call class [netstandard]System.Collections.IEnumerator CardAnimations::Pulse(class [UnityEngine.CoreModule]UnityEngine.GameObject, float32, float32)
	IL_4ca9: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_4cae: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 45;
	IL_4cb3: ldarg.0
	IL_4cb4: ldc.i4.s 45
	IL_4cb6: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_4cbb: ldc.i4.1
	IL_4cbc: ret

	// 		<>1__state = -1;
	IL_4cbd: ldarg.0
	IL_4cbe: ldc.i4.m1
	IL_4cbf: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_4dc5;
	IL_4cc4: br IL_4dc5

	// 				if ((bool)gamePlayer.currentProj)
	IL_4cc9: ldloc.1
	IL_4cca: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_4ccf: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_4cd4: brfalse.s IL_4ceb

	// 					gamePlayer.currentProj.GetComponent<Animator>().SetTrigger("Pass");
	IL_4cd6: ldloc.1
	IL_4cd7: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_4cdc: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.GameObject::GetComponent<class [UnityEngine.AnimationModule]UnityEngine.Animator>()
	IL_4ce1: ldstr "Pass"
	IL_4ce6: callvirt instance void [UnityEngine.AnimationModule]UnityEngine.Animator::SetTrigger(string)

	// 				gamePlayer.currentProj = Object.Instantiate(gamePlayer.ProjectilePrefab);
	IL_4ceb: ldloc.1
	IL_4cec: ldloc.1
	IL_4ced: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::ProjectilePrefab
	IL_4cf2: call !!0 [UnityEngine.CoreModule]UnityEngine.Object::Instantiate<class [UnityEngine.CoreModule]UnityEngine.GameObject>(!!0)
	IL_4cf7: stfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	// 				gamePlayer.currentProj.transform.position = enemy.transform.position;
	IL_4cfc: ldloc.1
	IL_4cfd: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_4d02: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.GameObject::get_transform()
	IL_4d07: ldarg.0
	IL_4d08: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4d0d: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_4d12: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_4d17: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 				if ((bool)enemy.Specials[specialIndex].ProjectileSprite)
	IL_4d1c: ldarg.0
	IL_4d1d: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4d22: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_4d27: ldarg.0
	IL_4d28: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_4d2d: ldelem.ref
	IL_4d2e: ldfld class [UnityEngine.CoreModule]UnityEngine.Sprite EnemySpecial::ProjectileSprite
	IL_4d33: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_4d38: brfalse.s IL_4d61

	// 					gamePlayer.currentProj.GetComponentInChildren<Image>().sprite = enemy.Specials[specialIndex].ProjectileSprite;
	IL_4d3a: ldloc.1
	IL_4d3b: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_4d40: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.GameObject::GetComponentInChildren<class [UnityEngine.UI]UnityEngine.UI.Image>()
	IL_4d45: ldarg.0
	IL_4d46: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4d4b: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_4d50: ldarg.0
	IL_4d51: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_4d56: ldelem.ref
	IL_4d57: ldfld class [UnityEngine.CoreModule]UnityEngine.Sprite EnemySpecial::ProjectileSprite
	IL_4d5c: callvirt instance void [UnityEngine.UI]UnityEngine.UI.Image::set_sprite(class [UnityEngine.CoreModule]UnityEngine.Sprite)

	// 				gamePlayer.currentProj.GetComponent<Animator>().SetBool("Rotating", enemy.Specials[specialIndex].RotatingProjectile);
	IL_4d61: ldloc.1
	IL_4d62: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_4d67: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.GameObject::GetComponent<class [UnityEngine.AnimationModule]UnityEngine.Animator>()
	IL_4d6c: ldstr "Rotating"
	IL_4d71: ldarg.0
	IL_4d72: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4d77: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_4d7c: ldarg.0
	IL_4d7d: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_4d82: ldelem.ref
	IL_4d83: ldfld bool EnemySpecial::RotatingProjectile
	IL_4d88: callvirt instance void [UnityEngine.AnimationModule]UnityEngine.Animator::SetBool(string, bool)
	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.Pulse(enemy.gameObject, 1.5f, gamePlayer.CardTravellingTime));
	IL_4d8d: ldarg.0
	IL_4d8e: ldloc.1
	IL_4d8f: ldarg.0
	IL_4d90: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4d95: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_4d9a: ldc.r4 1.5
	IL_4d9f: ldloc.1
	IL_4da0: ldfld float32 GamePlayer::CardTravellingTime
	IL_4da5: call class [netstandard]System.Collections.IEnumerator CardAnimations::Pulse(class [UnityEngine.CoreModule]UnityEngine.GameObject, float32, float32)
	IL_4daa: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_4daf: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 46;
	IL_4db4: ldarg.0
	IL_4db5: ldc.i4.s 46
	IL_4db7: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_4dbc: ldc.i4.1
	IL_4dbd: ret

	// 		<>1__state = -1;
	IL_4dbe: ldarg.0
	IL_4dbf: ldc.i4.m1
	IL_4dc0: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'

	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.AddLootFromEnemy(enemy.Model.Specials[specialIndex].UnlockedLoot, enemy.Model.Specials[specialIndex].UpgradeMessage));
	IL_4dc5: ldarg.0
	IL_4dc6: ldloc.1
	IL_4dc7: ldloc.1
	IL_4dc8: ldarg.0
	IL_4dc9: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4dce: ldfld class Enemy InGameEnemy::Model
	IL_4dd3: ldfld class EnemySpecial[] Enemy::Specials
	IL_4dd8: ldarg.0
	IL_4dd9: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_4dde: ldelem.ref
	IL_4ddf: ldfld class LootPack[] EnemySpecial::UnlockedLoot
	IL_4de4: ldarg.0
	IL_4de5: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4dea: ldfld class Enemy InGameEnemy::Model
	IL_4def: ldfld class EnemySpecial[] Enemy::Specials
	IL_4df4: ldarg.0
	IL_4df5: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_4dfa: ldelem.ref
	IL_4dfb: ldfld string EnemySpecial::UpgradeMessage
	IL_4e00: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::AddLootFromEnemy(class LootPack[], string)
	IL_4e05: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_4e0a: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 		<>1__state = 47;
	IL_4e0f: ldarg.0
	IL_4e10: ldc.i4.s 47
	IL_4e12: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		return true;
	IL_4e17: ldc.i4.1
	IL_4e18: ret

	// 		<>1__state = -1;
	IL_4e19: ldarg.0
	IL_4e1a: ldc.i4.m1
	IL_4e1b: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.AddInRunLoot(<normalLoot>5__10.ToArray(), enemy.Model.Specials[specialIndex].RuleForInRunLoot, enemy.Model.Specials[specialIndex].RandomInRunAmt));
	IL_4e20: ldarg.0
	IL_4e21: ldloc.1
	IL_4e22: ldloc.1
	IL_4e23: ldarg.0
	IL_4e24: ldfld class [netstandard]System.Collections.Generic.List`1<class InRunLoot> GamePlayer/'<ActivateEnemySpecial>d__204'::'<normalLoot>5__10'
	IL_4e29: callvirt instance !0[] class [netstandard]System.Collections.Generic.List`1<class InRunLoot>::ToArray()
	IL_4e2e: ldarg.0
	IL_4e2f: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4e34: ldfld class Enemy InGameEnemy::Model
	IL_4e39: ldfld class EnemySpecial[] Enemy::Specials
	IL_4e3e: ldarg.0
	IL_4e3f: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_4e44: ldelem.ref
	IL_4e45: ldfld valuetype LootRule EnemySpecial::RuleForInRunLoot
	IL_4e4a: ldarg.0
	IL_4e4b: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4e50: ldfld class Enemy InGameEnemy::Model
	IL_4e55: ldfld class EnemySpecial[] Enemy::Specials
	IL_4e5a: ldarg.0
	IL_4e5b: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_4e60: ldelem.ref
	IL_4e61: ldfld int32 EnemySpecial::RandomInRunAmt
	IL_4e66: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::AddInRunLoot(class InRunLoot[], valuetype LootRule, int32)
	IL_4e6b: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_4e70: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 		<>1__state = 48;
	IL_4e75: ldarg.0
	IL_4e76: ldc.i4.s 48
	IL_4e78: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		return true;
	IL_4e7d: ldc.i4.1
	IL_4e7e: ret

	// 		<>1__state = -1;
	IL_4e7f: ldarg.0
	IL_4e80: ldc.i4.m1
	IL_4e81: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		if (enemy.Model.Specials[specialIndex].HighlightEndturn)
	IL_4e86: ldarg.0
	IL_4e87: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4e8c: ldfld class Enemy InGameEnemy::Model
	IL_4e91: ldfld class EnemySpecial[] Enemy::Specials
	IL_4e96: ldarg.0
	IL_4e97: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_4e9c: ldelem.ref
	IL_4e9d: ldfld bool EnemySpecial::HighlightEndturn
	IL_4ea2: brfalse.s IL_4eab

	// 			gamePlayer.highlightFromEnemy = true;
	IL_4ea4: ldloc.1
	IL_4ea5: ldc.i4.1
	IL_4ea6: stfld bool GamePlayer::highlightFromEnemy

	// 		if (enemy.Model.Specials[specialIndex].Distance != 0 && (enemy.Model.Specials[specialIndex].TargetIncludesSelf || enemy.Model.Specials[specialIndex].Targets == EnemySpecialTarget.Self))
	IL_4eab: ldarg.0
	IL_4eac: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4eb1: ldfld class Enemy InGameEnemy::Model
	IL_4eb6: ldfld class EnemySpecial[] Enemy::Specials
	IL_4ebb: ldarg.0
	IL_4ebc: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_4ec1: ldelem.ref
	IL_4ec2: ldfld int32 EnemySpecial::Distance
	IL_4ec7: brfalse IL_4f50

	IL_4ecc: ldarg.0
	IL_4ecd: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4ed2: ldfld class Enemy InGameEnemy::Model
	IL_4ed7: ldfld class EnemySpecial[] Enemy::Specials
	IL_4edc: ldarg.0
	IL_4edd: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_4ee2: ldelem.ref
	IL_4ee3: ldfld bool EnemySpecial::TargetIncludesSelf
	IL_4ee8: brtrue.s IL_4f08

	// 			enemy.RangeStunned += enemy.Model.Specials[specialIndex].Distance;
	IL_4eea: ldarg.0
	IL_4eeb: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4ef0: ldfld class Enemy InGameEnemy::Model
	IL_4ef5: ldfld class EnemySpecial[] Enemy::Specials
	IL_4efa: ldarg.0
	IL_4efb: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_4f00: ldelem.ref
	IL_4f01: ldfld valuetype EnemySpecialTarget EnemySpecial::Targets
	IL_4f06: brtrue.s IL_4f50

	IL_4f08: ldarg.0
	IL_4f09: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4f0e: dup
	IL_4f0f: ldfld int32 InGameEnemy::RangeStunned
	IL_4f14: ldarg.0
	IL_4f15: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4f1a: ldfld class Enemy InGameEnemy::Model
	IL_4f1f: ldfld class EnemySpecial[] Enemy::Specials
	IL_4f24: ldarg.0
	IL_4f25: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_4f2a: ldelem.ref
	IL_4f2b: ldfld int32 EnemySpecial::Distance
	IL_4f30: add
	IL_4f31: stfld int32 InGameEnemy::RangeStunned
	// 			if (enemy.RangeStunned < 0)
	IL_4f36: ldarg.0
	IL_4f37: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4f3c: ldfld int32 InGameEnemy::RangeStunned
	IL_4f41: ldc.i4.0
	IL_4f42: bge.s IL_4f50

	// 				enemy.RangeStunned = 0;
	IL_4f44: ldarg.0
	IL_4f45: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4f4a: ldc.i4.0
	IL_4f4b: stfld int32 InGameEnemy::RangeStunned

	// 		if (!gamePlayer.SpecialEffectCanceled)
	IL_4f50: ldloc.1
	IL_4f51: ldfld bool GamePlayer::SpecialEffectCanceled
	IL_4f56: brtrue IL_9235

	// 			if (enemy.Model.Specials[specialIndex].PlayerHealedHP != 0)
	IL_4f5b: ldarg.0
	IL_4f5c: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4f61: ldfld class Enemy InGameEnemy::Model
	IL_4f66: ldfld class EnemySpecial[] Enemy::Specials
	IL_4f6b: ldarg.0
	IL_4f6c: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_4f71: ldelem.ref
	IL_4f72: ldfld int32 EnemySpecial::PlayerHealedHP
	IL_4f77: brfalse IL_5031

	// 				gamePlayer.Stats.CurrentHP += enemy.Model.Specials[specialIndex].PlayerHealedHP;
	IL_4f7c: ldloc.1
	IL_4f7d: ldfld class PlayerStats GamePlayer::Stats
	IL_4f82: dup
	IL_4f83: ldfld int32 PlayerStats::CurrentHP
	IL_4f88: ldarg.0
	IL_4f89: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4f8e: ldfld class Enemy InGameEnemy::Model
	IL_4f93: ldfld class EnemySpecial[] Enemy::Specials
	IL_4f98: ldarg.0
	IL_4f99: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_4f9e: ldelem.ref
	IL_4f9f: ldfld int32 EnemySpecial::PlayerHealedHP
	IL_4fa4: add
	IL_4fa5: stfld int32 PlayerStats::CurrentHP
	// 				gamePlayer.StartCoroutine(gamePlayer.PlayHealthChangeFeedback(enemy.Model.Specials[specialIndex].PlayerHealedHP, positive: true, 0, noCard: false, enemy.transform.position - Vector3.up * enemy.Graphics.Height, gamePlayer.Stats.CurrentHP));
	IL_4faa: ldloc.1
	IL_4fab: ldloc.1
	IL_4fac: ldarg.0
	IL_4fad: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4fb2: ldfld class Enemy InGameEnemy::Model
	IL_4fb7: ldfld class EnemySpecial[] Enemy::Specials
	IL_4fbc: ldarg.0
	IL_4fbd: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_4fc2: ldelem.ref
	IL_4fc3: ldfld int32 EnemySpecial::PlayerHealedHP
	IL_4fc8: ldc.i4.1
	IL_4fc9: ldc.i4.0
	IL_4fca: ldc.i4.0
	IL_4fcb: ldarg.0
	IL_4fcc: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4fd1: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_4fd6: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_4fdb: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_up()
	IL_4fe0: ldarg.0
	IL_4fe1: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_4fe6: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_4feb: callvirt instance float32 EnemyGraphics::get_Height()
	IL_4ff0: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Multiply(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_4ff5: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_4ffa: ldloc.1
	IL_4ffb: ldfld class PlayerStats GamePlayer::Stats
	IL_5000: ldfld int32 PlayerStats::CurrentHP
	IL_5005: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayHealthChangeFeedback(int32, bool, int32, bool, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, int32)
	IL_500a: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_500f: pop
	// 				<>2__current = new WaitForSeconds(0.3f);
	IL_5010: ldarg.0
	IL_5011: ldc.r4 0.3
	IL_5016: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_501b: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 49;
	IL_5020: ldarg.0
	IL_5021: ldc.i4.s 49
	IL_5023: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_5028: ldc.i4.1
	IL_5029: ret

	// 		<>1__state = -1;
	IL_502a: ldarg.0
	IL_502b: ldc.i4.m1
	IL_502c: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'

	// 		if (enemy.Model.Specials[specialIndex].PlayerRegainedStamina > 0)
	IL_5031: ldarg.0
	IL_5032: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_5037: ldfld class Enemy InGameEnemy::Model
	IL_503c: ldfld class EnemySpecial[] Enemy::Specials
	IL_5041: ldarg.0
	IL_5042: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_5047: ldelem.ref
	IL_5048: ldfld int32 EnemySpecial::PlayerRegainedStamina
	IL_504d: ldc.i4.0
	IL_504e: ble IL_5106

	// 			gamePlayer.Stats.CurrentStamina += enemy.Model.Specials[specialIndex].PlayerRegainedStamina;
	IL_5053: ldloc.1
	IL_5054: ldfld class PlayerStats GamePlayer::Stats
	IL_5059: dup
	IL_505a: ldfld int32 PlayerStats::CurrentStamina
	IL_505f: ldarg.0
	IL_5060: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_5065: ldfld class Enemy InGameEnemy::Model
	IL_506a: ldfld class EnemySpecial[] Enemy::Specials
	IL_506f: ldarg.0
	IL_5070: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_5075: ldelem.ref
	IL_5076: ldfld int32 EnemySpecial::PlayerRegainedStamina
	IL_507b: add
	IL_507c: stfld int32 PlayerStats::CurrentStamina
	// 			gamePlayer.StartCoroutine(gamePlayer.PlayStaminaChangeFeedback(enemy.Model.Specials[specialIndex].PlayerRegainedStamina, positive: true, enemy.transform.position - Vector3.up * enemy.Graphics.Height, gamePlayer.Stats.CurrentStamina));
	IL_5081: ldloc.1
	IL_5082: ldloc.1
	IL_5083: ldarg.0
	IL_5084: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_5089: ldfld class Enemy InGameEnemy::Model
	IL_508e: ldfld class EnemySpecial[] Enemy::Specials
	IL_5093: ldarg.0
	IL_5094: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_5099: ldelem.ref
	IL_509a: ldfld int32 EnemySpecial::PlayerRegainedStamina
	IL_509f: ldc.i4.1
	IL_50a0: ldarg.0
	IL_50a1: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_50a6: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_50ab: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_50b0: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_up()
	IL_50b5: ldarg.0
	IL_50b6: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_50bb: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_50c0: callvirt instance float32 EnemyGraphics::get_Height()
	IL_50c5: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Multiply(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_50ca: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_50cf: ldloc.1
	IL_50d0: ldfld class PlayerStats GamePlayer::Stats
	IL_50d5: ldfld int32 PlayerStats::CurrentStamina
	IL_50da: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayStaminaChangeFeedback(int32, bool, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, int32)
	IL_50df: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_50e4: pop
	// 			<>2__current = new WaitForSeconds(0.3f);
	IL_50e5: ldarg.0
	IL_50e6: ldc.r4 0.3
	IL_50eb: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_50f0: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 			<>1__state = 50;
	IL_50f5: ldarg.0
	IL_50f6: ldc.i4.s 50
	IL_50f8: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 			return true;
	IL_50fd: ldc.i4.1
	IL_50fe: ret

	// 		<>1__state = -1;
	IL_50ff: ldarg.0
	IL_5100: ldc.i4.m1
	IL_5101: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'

	// 		if (enemy.Model.Specials[specialIndex].PlayerRegainedSpecialStats.Length != 0)
	IL_5106: ldarg.0
	IL_5107: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_510c: ldfld class Enemy InGameEnemy::Model
	IL_5111: ldfld class EnemySpecial[] Enemy::Specials
	IL_5116: ldarg.0
	IL_5117: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_511c: ldelem.ref
	IL_511d: ldfld class SpecialStatEffect[] EnemySpecial::PlayerRegainedSpecialStats
	IL_5122: ldlen
	IL_5123: brfalse IL_52fe

	// 			<totalDmg>5__13 = 0;
	IL_5128: ldarg.0
	IL_5129: ldc.i4.0
	IL_512a: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	// 			goto IL_52e3;
	IL_512f: br IL_52e3

	// 			<k>5__16 = 0;
	IL_5134: ldarg.0
	IL_5135: ldc.i4.0
	IL_5136: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	// 			goto IL_52a8;
	IL_513b: br IL_52a8

	// 			if (gamePlayer.Stats.Specials[<totalDmg>5__13].Model == enemy.Model.Specials[specialIndex].PlayerRegainedSpecialStats[<k>5__16].Stat)
	IL_5140: ldloc.1
	IL_5141: ldfld class PlayerStats GamePlayer::Stats
	IL_5146: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_514b: ldarg.0
	IL_514c: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_5151: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_5156: ldfld class SpecialStat InGameSpecialStat::Model
	IL_515b: ldarg.0
	IL_515c: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_5161: ldfld class Enemy InGameEnemy::Model
	IL_5166: ldfld class EnemySpecial[] Enemy::Specials
	IL_516b: ldarg.0
	IL_516c: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_5171: ldelem.ref
	IL_5172: ldfld class SpecialStatEffect[] EnemySpecial::PlayerRegainedSpecialStats
	IL_5177: ldarg.0
	IL_5178: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_517d: ldelem.ref
	IL_517e: ldfld class SpecialStat SpecialStatEffect::Stat
	IL_5183: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_5188: brfalse IL_5296

	// 				gamePlayer.Stats.Specials[<totalDmg>5__13].ChangeValue(enemy.Model.Specials[specialIndex].PlayerRegainedSpecialStats[<k>5__16].Effect);
	IL_518d: ldloc.1
	IL_518e: ldfld class PlayerStats GamePlayer::Stats
	IL_5193: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_5198: ldarg.0
	IL_5199: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_519e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_51a3: ldarg.0
	IL_51a4: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_51a9: ldfld class Enemy InGameEnemy::Model
	IL_51ae: ldfld class EnemySpecial[] Enemy::Specials
	IL_51b3: ldarg.0
	IL_51b4: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_51b9: ldelem.ref
	IL_51ba: ldfld class SpecialStatEffect[] EnemySpecial::PlayerRegainedSpecialStats
	IL_51bf: ldarg.0
	IL_51c0: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_51c5: ldelem.ref
	IL_51c6: ldfld int32 SpecialStatEffect::Effect
	IL_51cb: callvirt instance void InGameSpecialStat::ChangeValue(int32)
	// 				gamePlayer.StartCoroutine(gamePlayer.PlaySpecialStatChangeFeedback(enemy.Model.Specials[specialIndex].PlayerRegainedSpecialStats[<k>5__16].Effect, positive: true, gamePlayer.Stats.Specials[<totalDmg>5__13], enemy.transform.position - Vector3.up * enemy.Graphics.Height));
	IL_51d0: ldloc.1
	IL_51d1: ldloc.1
	IL_51d2: ldarg.0
	IL_51d3: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_51d8: ldfld class Enemy InGameEnemy::Model
	IL_51dd: ldfld class EnemySpecial[] Enemy::Specials
	IL_51e2: ldarg.0
	IL_51e3: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_51e8: ldelem.ref
	IL_51e9: ldfld class SpecialStatEffect[] EnemySpecial::PlayerRegainedSpecialStats
	IL_51ee: ldarg.0
	IL_51ef: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_51f4: ldelem.ref
	IL_51f5: ldfld int32 SpecialStatEffect::Effect
	IL_51fa: ldc.i4.1
	IL_51fb: ldloc.1
	IL_51fc: ldfld class PlayerStats GamePlayer::Stats
	IL_5201: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_5206: ldarg.0
	IL_5207: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_520c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_5211: ldarg.0
	IL_5212: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_5217: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_521c: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_5221: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_up()
	IL_5226: ldarg.0
	IL_5227: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_522c: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_5231: callvirt instance float32 EnemyGraphics::get_Height()
	IL_5236: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Multiply(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_523b: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_5240: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlaySpecialStatChangeFeedback(int32, bool, class InGameSpecialStat, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_5245: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_524a: pop
	// 				if (enemy.Model.Specials[specialIndex].PlayerRegainedSpecialStats[<k>5__16].Effect != 0)
	IL_524b: ldarg.0
	IL_524c: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_5251: ldfld class Enemy InGameEnemy::Model
	IL_5256: ldfld class EnemySpecial[] Enemy::Specials
	IL_525b: ldarg.0
	IL_525c: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_5261: ldelem.ref
	IL_5262: ldfld class SpecialStatEffect[] EnemySpecial::PlayerRegainedSpecialStats
	IL_5267: ldarg.0
	IL_5268: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_526d: ldelem.ref
	IL_526e: ldfld int32 SpecialStatEffect::Effect
	IL_5273: brfalse.s IL_5296

	// 					<>2__current = new WaitForSeconds(0.3f);
	IL_5275: ldarg.0
	IL_5276: ldc.r4 0.3
	IL_527b: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_5280: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 					<>1__state = 51;
	IL_5285: ldarg.0
	IL_5286: ldc.i4.s 51
	IL_5288: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 					return true;
	IL_528d: ldc.i4.1
	IL_528e: ret

	// 		<>1__state = -1;
	IL_528f: ldarg.0
	IL_5290: ldc.i4.m1
	IL_5291: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'

	// 		<k>5__16++;
	IL_5296: ldarg.0
	IL_5297: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_529c: stloc.s 10
	// 		if (<k>5__16 < enemy.Model.Specials[specialIndex].PlayerRegainedSpecialStats.Length)
	IL_529e: ldarg.0
	IL_529f: ldloc.s 10
	IL_52a1: ldc.i4.1
	IL_52a2: add
	IL_52a3: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'

	IL_52a8: ldarg.0
	IL_52a9: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_52ae: ldarg.0
	IL_52af: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_52b4: ldfld class Enemy InGameEnemy::Model
	IL_52b9: ldfld class EnemySpecial[] Enemy::Specials
	IL_52be: ldarg.0
	IL_52bf: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_52c4: ldelem.ref
	IL_52c5: ldfld class SpecialStatEffect[] EnemySpecial::PlayerRegainedSpecialStats
	IL_52ca: ldlen
	IL_52cb: conv.i4
	IL_52cc: blt IL_5140

	// 		<totalDmg>5__13++;
	IL_52d1: ldarg.0
	IL_52d2: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_52d7: stloc.s 10
	// 		if (<totalDmg>5__13 < gamePlayer.Stats.Specials.Count)
	IL_52d9: ldarg.0
	IL_52da: ldloc.s 10
	IL_52dc: ldc.i4.1
	IL_52dd: add
	IL_52de: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'

	IL_52e3: ldarg.0
	IL_52e4: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_52e9: ldloc.1
	IL_52ea: ldfld class PlayerStats GamePlayer::Stats
	IL_52ef: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_52f4: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
	IL_52f9: blt IL_5134

	// 		if (enemy.Model.Specials[specialIndex].HiddenVariableEffects != null && enemy.Model.Specials[specialIndex].HiddenVariableEffects.Length != 0)
	IL_52fe: ldarg.0
	IL_52ff: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_5304: ldfld class Enemy InGameEnemy::Model
	IL_5309: ldfld class EnemySpecial[] Enemy::Specials
	IL_530e: ldarg.0
	IL_530f: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_5314: ldelem.ref
	IL_5315: ldfld class ChanceHiddenVarEffect[] EnemySpecial::HiddenVariableEffects
	IL_531a: brfalse IL_54a2

	IL_531f: ldarg.0
	IL_5320: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_5325: ldfld class Enemy InGameEnemy::Model
	IL_532a: ldfld class EnemySpecial[] Enemy::Specials
	IL_532f: ldarg.0
	IL_5330: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_5335: ldelem.ref
	IL_5336: ldfld class ChanceHiddenVarEffect[] EnemySpecial::HiddenVariableEffects
	IL_533b: ldlen
	IL_533c: brfalse IL_54a2

	// 			for (int num13 = 0; num13 < enemy.Model.Specials[specialIndex].HiddenVariableEffects.Length; num13++)
	IL_5341: ldc.i4.0
	IL_5342: stloc.s 31
	// 				if ((bool)enemy.Model.Specials[specialIndex].HiddenVariableEffects[num13].Variable && (enemy.Model.Specials[specialIndex].HiddenVariableEffects[num13].Variable.UpdateConditions.VariableIsUpdated || enemy.Model.Specials[specialIndex].HiddenVariableEffects[num13].ForceModification) && (Random.Range(0, 100) < enemy.Model.Specials[specialIndex].HiddenVariableEffects[num13].ChanceToHappen || !enemy.Model.Specials[specialIndex].HiddenVariableEffects[num13].RandomChance))
	IL_5344: br IL_547d
	// loop start (head: IL_547d)
		IL_5349: ldarg.0
		IL_534a: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_534f: ldfld class Enemy InGameEnemy::Model
		IL_5354: ldfld class EnemySpecial[] Enemy::Specials
		IL_5359: ldarg.0
		IL_535a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_535f: ldelem.ref
		IL_5360: ldfld class ChanceHiddenVarEffect[] EnemySpecial::HiddenVariableEffects
		IL_5365: ldloc.s 31
		IL_5367: ldelem.ref
		IL_5368: ldfld class GameVar ChanceHiddenVarEffect::Variable
		IL_536d: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_5372: brfalse IL_5477

		IL_5377: ldarg.0
		IL_5378: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_537d: ldfld class Enemy InGameEnemy::Model
		IL_5382: ldfld class EnemySpecial[] Enemy::Specials
		IL_5387: ldarg.0
		IL_5388: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_538d: ldelem.ref
		IL_538e: ldfld class ChanceHiddenVarEffect[] EnemySpecial::HiddenVariableEffects
		IL_5393: ldloc.s 31
		IL_5395: ldelem.ref
		IL_5396: ldfld class GameVar ChanceHiddenVarEffect::Variable
		IL_539b: ldfld class VarConditions GameVar::UpdateConditions
		IL_53a0: callvirt instance bool VarConditions::get_VariableIsUpdated()
		IL_53a5: brtrue.s IL_53d0

		// (no C# code)
		IL_53a7: ldarg.0
		IL_53a8: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_53ad: ldfld class Enemy InGameEnemy::Model
		IL_53b2: ldfld class EnemySpecial[] Enemy::Specials
		IL_53b7: ldarg.0
		IL_53b8: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_53bd: ldelem.ref
		IL_53be: ldfld class ChanceHiddenVarEffect[] EnemySpecial::HiddenVariableEffects
		IL_53c3: ldloc.s 31
		IL_53c5: ldelem.ref
		IL_53c6: ldfld bool ChanceHiddenVarEffect::ForceModification
		IL_53cb: brfalse IL_5477

		IL_53d0: ldc.i4.0
		IL_53d1: ldc.i4.s 100
		IL_53d3: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
		IL_53d8: ldarg.0
		IL_53d9: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_53de: ldfld class Enemy InGameEnemy::Model
		IL_53e3: ldfld class EnemySpecial[] Enemy::Specials
		IL_53e8: ldarg.0
		IL_53e9: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_53ee: ldelem.ref
		IL_53ef: ldfld class ChanceHiddenVarEffect[] EnemySpecial::HiddenVariableEffects
		IL_53f4: ldloc.s 31
		IL_53f6: ldelem.ref
		IL_53f7: ldfld int32 ChanceHiddenVarEffect::ChanceToHappen
		IL_53fc: blt.s IL_5424

		// 					GameVarManager.ChangeVarValue(enemy.Model.Specials[specialIndex].HiddenVariableEffects[num13].Variable.VarID, enemy.Model.Specials[specialIndex].HiddenVariableEffects[num13].ComputeEffect(), updateEffects: true);
		IL_53fe: ldarg.0
		IL_53ff: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_5404: ldfld class Enemy InGameEnemy::Model
		IL_5409: ldfld class EnemySpecial[] Enemy::Specials
		IL_540e: ldarg.0
		IL_540f: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_5414: ldelem.ref
		IL_5415: ldfld class ChanceHiddenVarEffect[] EnemySpecial::HiddenVariableEffects
		IL_541a: ldloc.s 31
		IL_541c: ldelem.ref
		IL_541d: ldfld bool ChanceHiddenVarEffect::RandomChance
		IL_5422: brtrue.s IL_5477

		IL_5424: ldarg.0
		IL_5425: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_542a: ldfld class Enemy InGameEnemy::Model
		IL_542f: ldfld class EnemySpecial[] Enemy::Specials
		IL_5434: ldarg.0
		IL_5435: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_543a: ldelem.ref
		IL_543b: ldfld class ChanceHiddenVarEffect[] EnemySpecial::HiddenVariableEffects
		IL_5440: ldloc.s 31
		IL_5442: ldelem.ref
		IL_5443: ldfld class GameVar ChanceHiddenVarEffect::Variable
		IL_5448: ldfld string GameVar::VarID
		IL_544d: ldarg.0
		IL_544e: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_5453: ldfld class Enemy InGameEnemy::Model
		IL_5458: ldfld class EnemySpecial[] Enemy::Specials
		IL_545d: ldarg.0
		IL_545e: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_5463: ldelem.ref
		IL_5464: ldfld class ChanceHiddenVarEffect[] EnemySpecial::HiddenVariableEffects
		IL_5469: ldloc.s 31
		IL_546b: ldelem.ref
		IL_546c: callvirt instance int32 ChanceHiddenVarEffect::ComputeEffect()
		IL_5471: ldc.i4.1
		IL_5472: call void GameVarManager::ChangeVarValue(string, int32, bool)

		// 			for (int num13 = 0; num13 < enemy.Model.Specials[specialIndex].HiddenVariableEffects.Length; num13++)
		IL_5477: ldloc.s 31
		IL_5479: ldc.i4.1
		IL_547a: add
		IL_547b: stloc.s 31

		// 			for (int num13 = 0; num13 < enemy.Model.Specials[specialIndex].HiddenVariableEffects.Length; num13++)
		IL_547d: ldloc.s 31
		IL_547f: ldarg.0
		IL_5480: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_5485: ldfld class Enemy InGameEnemy::Model
		IL_548a: ldfld class EnemySpecial[] Enemy::Specials
		IL_548f: ldarg.0
		IL_5490: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_5495: ldelem.ref
		IL_5496: ldfld class ChanceHiddenVarEffect[] EnemySpecial::HiddenVariableEffects
		IL_549b: ldlen
		IL_549c: conv.i4
		IL_549d: blt IL_5349
	// end loop

	// 		if (enemy.Model.Specials[specialIndex].TriggeredAchievementsConditions != null && enemy.Model.Specials[specialIndex].TriggeredAchievementsConditions.Length != 0)
	IL_54a2: ldarg.0
	IL_54a3: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_54a8: ldfld class Enemy InGameEnemy::Model
	IL_54ad: ldfld class EnemySpecial[] Enemy::Specials
	IL_54b2: ldarg.0
	IL_54b3: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_54b8: ldelem.ref
	IL_54b9: ldfld class SteamAchievementCondition[] EnemySpecial::TriggeredAchievementsConditions
	IL_54be: brfalse IL_5559

	IL_54c3: ldarg.0
	IL_54c4: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_54c9: ldfld class Enemy InGameEnemy::Model
	IL_54ce: ldfld class EnemySpecial[] Enemy::Specials
	IL_54d3: ldarg.0
	IL_54d4: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_54d9: ldelem.ref
	IL_54da: ldfld class SteamAchievementCondition[] EnemySpecial::TriggeredAchievementsConditions
	IL_54df: ldlen
	IL_54e0: brfalse.s IL_5559

	// 			for (int num14 = 0; num14 < enemy.Model.Specials[specialIndex].TriggeredAchievementsConditions.Length; num14++)
	IL_54e2: ldc.i4.0
	IL_54e3: stloc.s 32
	// 				if ((bool)enemy.Model.Specials[specialIndex].TriggeredAchievementsConditions[num14])
	IL_54e5: br.s IL_5537
	// loop start (head: IL_5537)
		IL_54e7: ldarg.0
		IL_54e8: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_54ed: ldfld class Enemy InGameEnemy::Model
		IL_54f2: ldfld class EnemySpecial[] Enemy::Specials
		IL_54f7: ldarg.0
		IL_54f8: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_54fd: ldelem.ref
		IL_54fe: ldfld class SteamAchievementCondition[] EnemySpecial::TriggeredAchievementsConditions
		IL_5503: ldloc.s 32
		IL_5505: ldelem.ref
		IL_5506: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_550b: brfalse.s IL_5531

		// 					enemy.Model.Specials[specialIndex].TriggeredAchievementsConditions[num14].Activate();
		IL_550d: ldarg.0
		IL_550e: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_5513: ldfld class Enemy InGameEnemy::Model
		IL_5518: ldfld class EnemySpecial[] Enemy::Specials
		IL_551d: ldarg.0
		IL_551e: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_5523: ldelem.ref
		IL_5524: ldfld class SteamAchievementCondition[] EnemySpecial::TriggeredAchievementsConditions
		IL_5529: ldloc.s 32
		IL_552b: ldelem.ref
		IL_552c: callvirt instance void SteamAchievementCondition::Activate()

		// 			for (int num14 = 0; num14 < enemy.Model.Specials[specialIndex].TriggeredAchievementsConditions.Length; num14++)
		IL_5531: ldloc.s 32
		IL_5533: ldc.i4.1
		IL_5534: add
		IL_5535: stloc.s 32

		// 			for (int num14 = 0; num14 < enemy.Model.Specials[specialIndex].TriggeredAchievementsConditions.Length; num14++)
		IL_5537: ldloc.s 32
		IL_5539: ldarg.0
		IL_553a: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_553f: ldfld class Enemy InGameEnemy::Model
		IL_5544: ldfld class EnemySpecial[] Enemy::Specials
		IL_5549: ldarg.0
		IL_554a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_554f: ldelem.ref
		IL_5550: ldfld class SteamAchievementCondition[] EnemySpecial::TriggeredAchievementsConditions
		IL_5555: ldlen
		IL_5556: conv.i4
		IL_5557: blt.s IL_54e7
	// end loop

	// 		if (enemy.Model.Specials[specialIndex].PlayerCardEffects.Length != 0)
	IL_5559: ldarg.0
	IL_555a: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_555f: ldfld class Enemy InGameEnemy::Model
	IL_5564: ldfld class EnemySpecial[] Enemy::Specials
	IL_5569: ldarg.0
	IL_556a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_556f: ldelem.ref
	IL_5570: ldfld class CardEffect[] EnemySpecial::PlayerCardEffects
	IL_5575: ldlen
	IL_5576: brfalse IL_582a

	// 			for (int num15 = 0; num15 < enemy.Model.Specials[specialIndex].PlayerCardEffects.Length; num15++)
	IL_557b: ldc.i4.0
	IL_557c: stloc.s 33
	// 				if ((enemy.Model.Specials[specialIndex].PlayerCardEffects[num15].WorkOnlyOnImpact && gamePlayer.Stats.CurrentHP == <prevPlayerHP>5__9) || !gamePlayer.CanAddCardEffect(enemy.Model.name + "_" + specialIndex + "_" + num15, enemy.Model.Specials[specialIndex].PlayerCardEffects[num15].Duration))
	IL_557e: br IL_5805
	// loop start (head: IL_5805)
		IL_5583: ldarg.0
		IL_5584: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_5589: ldfld class Enemy InGameEnemy::Model
		IL_558e: ldfld class EnemySpecial[] Enemy::Specials
		IL_5593: ldarg.0
		IL_5594: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_5599: ldelem.ref
		IL_559a: ldfld class CardEffect[] EnemySpecial::PlayerCardEffects
		IL_559f: ldloc.s 33
		IL_55a1: ldelem.ref
		IL_55a2: ldfld bool CardEffect::WorkOnlyOnImpact
		IL_55a7: brfalse.s IL_55bf

		IL_55a9: ldloc.1
		IL_55aa: ldfld class PlayerStats GamePlayer::Stats
		IL_55af: ldfld int32 PlayerStats::CurrentHP
		IL_55b4: ldarg.0
		IL_55b5: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<prevPlayerHP>5__9'
		IL_55ba: beq IL_57ff

		IL_55bf: ldloc.1
		IL_55c0: ldc.i4.5
		IL_55c1: newarr [netstandard]System.String
		IL_55c6: dup
		IL_55c7: ldc.i4.0
		IL_55c8: ldarg.0
		IL_55c9: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_55ce: ldfld class Enemy InGameEnemy::Model
		IL_55d3: callvirt instance string [UnityEngine.CoreModule]UnityEngine.Object::get_name()
		IL_55d8: stelem.ref
		IL_55d9: dup
		IL_55da: ldc.i4.1
		IL_55db: ldstr "_"
		IL_55e0: stelem.ref
		IL_55e1: dup
		IL_55e2: ldc.i4.2
		IL_55e3: ldarg.0
		IL_55e4: ldflda int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_55e9: call instance string [netstandard]System.Int32::ToString()
		IL_55ee: stelem.ref
		IL_55ef: dup
		IL_55f0: ldc.i4.3
		IL_55f1: ldstr "_"
		IL_55f6: stelem.ref
		IL_55f7: dup
		IL_55f8: ldc.i4.4
		IL_55f9: ldloca.s 33
		IL_55fb: call instance string [netstandard]System.Int32::ToString()
		IL_5600: stelem.ref
		IL_5601: call string [netstandard]System.String::Concat(string[])
		IL_5606: ldarg.0
		IL_5607: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_560c: ldfld class Enemy InGameEnemy::Model
		IL_5611: ldfld class EnemySpecial[] Enemy::Specials
		IL_5616: ldarg.0
		IL_5617: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_561c: ldelem.ref
		IL_561d: ldfld class CardEffect[] EnemySpecial::PlayerCardEffects
		IL_5622: ldloc.s 33
		IL_5624: ldelem.ref
		IL_5625: ldfld int32 CardEffect::Duration
		IL_562a: call instance bool GamePlayer::CanAddCardEffect(string, int32)
		IL_562f: brfalse IL_57ff

		// 				if (enemy.Model.Specials[specialIndex].PlayerCardEffects[num15].Exclusive && gamePlayer.CurrentCardEffects.Count > 0)
		IL_5634: ldarg.0
		IL_5635: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_563a: ldfld class Enemy InGameEnemy::Model
		IL_563f: ldfld class EnemySpecial[] Enemy::Specials
		IL_5644: ldarg.0
		IL_5645: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_564a: ldelem.ref
		IL_564b: ldfld class CardEffect[] EnemySpecial::PlayerCardEffects
		IL_5650: ldloc.s 33
		IL_5652: ldelem.ref
		IL_5653: ldfld bool CardEffect::Exclusive
		IL_5658: brfalse IL_56fe

		IL_565d: ldloc.1
		IL_565e: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_5663: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Count()
		IL_5668: ldc.i4.0
		IL_5669: ble IL_56fe

		// 					for (int num16 = gamePlayer.CurrentCardEffects.Count - 1; num16 >= 0; num16--)
		IL_566e: ldloc.1
		IL_566f: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_5674: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Count()
		IL_5679: ldc.i4.1
		IL_567a: sub
		IL_567b: stloc.s 34
		// 						if (gamePlayer.CurrentCardEffects[num16].Exclusive)
		IL_567d: br.s IL_56f9
		// loop start (head: IL_56f9)
			IL_567f: ldloc.1
			IL_5680: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
			IL_5685: ldloc.s 34
			IL_5687: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
			IL_568c: ldfld bool CardEffect::Exclusive
			IL_5691: brfalse.s IL_56f3

			// 							if ((bool)gamePlayer.CurrentCardEffects[num16].AssociatedFeedback)
			IL_5693: ldloc.1
			IL_5694: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
			IL_5699: ldloc.s 34
			IL_569b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
			IL_56a0: ldfld class SpecialEffectsGraphics CardEffect::AssociatedFeedback
			IL_56a5: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_56aa: brfalse.s IL_56e6

			// 								gamePlayer.CurrentEffectVisuals.Remove(gamePlayer.CurrentCardEffects[num16].AssociatedFeedback);
			IL_56ac: ldloc.1
			IL_56ad: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
			IL_56b2: ldloc.1
			IL_56b3: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
			IL_56b8: ldloc.s 34
			IL_56ba: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
			IL_56bf: ldfld class SpecialEffectsGraphics CardEffect::AssociatedFeedback
			IL_56c4: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Remove(!0)
			IL_56c9: pop
			// 								Object.Destroy(gamePlayer.CurrentCardEffects[num16].AssociatedFeedback.gameObject);
			IL_56ca: ldloc.1
			IL_56cb: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
			IL_56d0: ldloc.s 34
			IL_56d2: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
			IL_56d7: ldfld class SpecialEffectsGraphics CardEffect::AssociatedFeedback
			IL_56dc: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
			IL_56e1: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

			// 							gamePlayer.CurrentCardEffects.RemoveAt(num16);
			IL_56e6: ldloc.1
			IL_56e7: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
			IL_56ec: ldloc.s 34
			IL_56ee: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class CardEffect>::RemoveAt(int32)

			// 					for (int num16 = gamePlayer.CurrentCardEffects.Count - 1; num16 >= 0; num16--)
			IL_56f3: ldloc.s 34
			IL_56f5: ldc.i4.1
			IL_56f6: sub
			IL_56f7: stloc.s 34

			// 					for (int num16 = gamePlayer.CurrentCardEffects.Count - 1; num16 >= 0; num16--)
			IL_56f9: ldloc.s 34
			IL_56fb: ldc.i4.0
			IL_56fc: bge.s IL_567f
		// end loop

		// 				gamePlayer.CurrentCardEffects.Add(enemy.Model.Specials[specialIndex].PlayerCardEffects[num15].CopyWithName(enemy.Model.Specials[specialIndex].PlayerCardEffects[num15].EffectName));
		IL_56fe: ldloc.1
		IL_56ff: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_5704: ldarg.0
		IL_5705: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_570a: ldfld class Enemy InGameEnemy::Model
		IL_570f: ldfld class EnemySpecial[] Enemy::Specials
		IL_5714: ldarg.0
		IL_5715: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_571a: ldelem.ref
		IL_571b: ldfld class CardEffect[] EnemySpecial::PlayerCardEffects
		IL_5720: ldloc.s 33
		IL_5722: ldelem.ref
		IL_5723: ldarg.0
		IL_5724: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_5729: ldfld class Enemy InGameEnemy::Model
		IL_572e: ldfld class EnemySpecial[] Enemy::Specials
		IL_5733: ldarg.0
		IL_5734: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_5739: ldelem.ref
		IL_573a: ldfld class CardEffect[] EnemySpecial::PlayerCardEffects
		IL_573f: ldloc.s 33
		IL_5741: ldelem.ref
		IL_5742: ldfld string CardEffect::EffectName
		IL_5747: callvirt instance class CardEffect CardEffect::CopyWithName(string)
		IL_574c: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class CardEffect>::Add(!0)
		// 				if ((bool)gamePlayer.CurrentCardEffects[gamePlayer.CurrentCardEffects.Count - 1].Icon)
		IL_5751: ldloc.1
		IL_5752: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_5757: ldloc.1
		IL_5758: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_575d: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Count()
		IL_5762: ldc.i4.1
		IL_5763: sub
		IL_5764: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_5769: ldfld class [UnityEngine.CoreModule]UnityEngine.Sprite CardEffect::Icon
		IL_576e: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_5773: brfalse IL_57ff

		// 					SpecialEffectsGraphics specialEffectsGraphics4 = Object.Instantiate(gamePlayer.EffectPrefab);
		IL_5778: ldloc.1
		IL_5779: ldfld class SpecialEffectsGraphics GamePlayer::EffectPrefab
		IL_577e: call !!0 [UnityEngine.CoreModule]UnityEngine.Object::Instantiate<class SpecialEffectsGraphics>(!!0)
		IL_5783: stloc.s 35
		// 					gamePlayer.CurrentEffectVisuals.Add(specialEffectsGraphics4);
		IL_5785: ldloc.1
		IL_5786: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
		IL_578b: ldloc.s 35
		IL_578d: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Add(!0)
		// 					specialEffectsGraphics4.transform.SetParent(gamePlayer.EffectsCardPos);
		IL_5792: ldloc.s 35
		IL_5794: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
		IL_5799: ldloc.1
		IL_579a: ldfld class [UnityEngine.CoreModule]UnityEngine.RectTransform GamePlayer::EffectsCardPos
		IL_579f: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::SetParent(class [UnityEngine.CoreModule]UnityEngine.Transform)
		// 					specialEffectsGraphics4.transform.SetAsFirstSibling();
		IL_57a4: ldloc.s 35
		IL_57a6: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
		IL_57ab: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::SetAsFirstSibling()
		// 					specialEffectsGraphics4.transform.localScale = Vector3.one;
		IL_57b0: ldloc.s 35
		IL_57b2: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
		IL_57b7: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_one()
		IL_57bc: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_localScale(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
		// 					gamePlayer.CurrentCardEffects[gamePlayer.CurrentCardEffects.Count - 1].AssociatedFeedback = specialEffectsGraphics4;
		IL_57c1: ldloc.1
		IL_57c2: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_57c7: ldloc.1
		IL_57c8: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_57cd: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Count()
		IL_57d2: ldc.i4.1
		IL_57d3: sub
		IL_57d4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_57d9: ldloc.s 35
		IL_57db: stfld class SpecialEffectsGraphics CardEffect::AssociatedFeedback
		// 					specialEffectsGraphics4.Init(gamePlayer.CurrentCardEffects[gamePlayer.CurrentCardEffects.Count - 1]);
		IL_57e0: ldloc.s 35
		IL_57e2: ldloc.1
		IL_57e3: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_57e8: ldloc.1
		IL_57e9: ldfld class [netstandard]System.Collections.Generic.List`1<class CardEffect> GamePlayer::CurrentCardEffects
		IL_57ee: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Count()
		IL_57f3: ldc.i4.1
		IL_57f4: sub
		IL_57f5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class CardEffect>::get_Item(int32)
		IL_57fa: callvirt instance void SpecialEffectsGraphics::Init(class CardEffect)

		// 			for (int num15 = 0; num15 < enemy.Model.Specials[specialIndex].PlayerCardEffects.Length; num15++)
		IL_57ff: ldloc.s 33
		IL_5801: ldc.i4.1
		IL_5802: add
		IL_5803: stloc.s 33

		// 			for (int num15 = 0; num15 < enemy.Model.Specials[specialIndex].PlayerCardEffects.Length; num15++)
		IL_5805: ldloc.s 33
		IL_5807: ldarg.0
		IL_5808: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_580d: ldfld class Enemy InGameEnemy::Model
		IL_5812: ldfld class EnemySpecial[] Enemy::Specials
		IL_5817: ldarg.0
		IL_5818: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_581d: ldelem.ref
		IL_581e: ldfld class CardEffect[] EnemySpecial::PlayerCardEffects
		IL_5823: ldlen
		IL_5824: conv.i4
		IL_5825: blt IL_5583
	// end loop

	// 		if (enemy.Model.Specials[specialIndex].PlayerSelfEffects.Length != 0)
	IL_582a: ldarg.0
	IL_582b: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_5830: ldfld class Enemy InGameEnemy::Model
	IL_5835: ldfld class EnemySpecial[] Enemy::Specials
	IL_583a: ldarg.0
	IL_583b: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_5840: ldelem.ref
	IL_5841: ldfld class SelfEffect[] EnemySpecial::PlayerSelfEffects
	IL_5846: ldlen
	IL_5847: brfalse IL_5b56

	// 			for (int num17 = 0; num17 < enemy.Model.Specials[specialIndex].PlayerSelfEffects.Length; num17++)
	IL_584c: ldc.i4.0
	IL_584d: stloc.s 36
	// 				if (Random.Range(0, 100) >= enemy.Model.Specials[specialIndex].PlayerSelfEffects[num17].ChanceToAppear || (enemy.Model.Specials[specialIndex].PlayerSelfEffects[num17].WorkOnlyOnImpact && gamePlayer.Stats.CurrentHP == <prevPlayerHP>5__9) || !gamePlayer.CanAddSelfEffect(enemy.Model.name + "_" + specialIndex + "_" + num17, enemy.Model.Specials[specialIndex].PlayerSelfEffects[num17].Duration))
	IL_584f: br IL_5b31
	// loop start (head: IL_5b31)
		IL_5854: ldc.i4.0
		IL_5855: ldc.i4.s 100
		IL_5857: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
		IL_585c: ldarg.0
		IL_585d: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_5862: ldfld class Enemy InGameEnemy::Model
		IL_5867: ldfld class EnemySpecial[] Enemy::Specials
		IL_586c: ldarg.0
		IL_586d: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_5872: ldelem.ref
		IL_5873: ldfld class SelfEffect[] EnemySpecial::PlayerSelfEffects
		IL_5878: ldloc.s 36
		IL_587a: ldelem.ref
		IL_587b: ldfld int32 SelfEffect::ChanceToAppear
		IL_5880: bge IL_5b2b

		IL_5885: ldarg.0
		IL_5886: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_588b: ldfld class Enemy InGameEnemy::Model
		IL_5890: ldfld class EnemySpecial[] Enemy::Specials
		IL_5895: ldarg.0
		IL_5896: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_589b: ldelem.ref
		IL_589c: ldfld class SelfEffect[] EnemySpecial::PlayerSelfEffects
		IL_58a1: ldloc.s 36
		IL_58a3: ldelem.ref
		IL_58a4: ldfld bool SelfEffect::WorkOnlyOnImpact
		IL_58a9: brfalse.s IL_58c1

		// (no C# code)
		IL_58ab: ldloc.1
		IL_58ac: ldfld class PlayerStats GamePlayer::Stats
		IL_58b1: ldfld int32 PlayerStats::CurrentHP
		IL_58b6: ldarg.0
		IL_58b7: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<prevPlayerHP>5__9'
		IL_58bc: beq IL_5b2b

		// 				if (enemy.Model.Specials[specialIndex].PlayerSelfEffects[num17].Exclusive && gamePlayer.CurrentSelfEffects.Count > 0)
		IL_58c1: ldloc.1
		IL_58c2: ldc.i4.5
		IL_58c3: newarr [netstandard]System.String
		IL_58c8: dup
		IL_58c9: ldc.i4.0
		IL_58ca: ldarg.0
		IL_58cb: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_58d0: ldfld class Enemy InGameEnemy::Model
		IL_58d5: callvirt instance string [UnityEngine.CoreModule]UnityEngine.Object::get_name()
		IL_58da: stelem.ref
		IL_58db: dup
		IL_58dc: ldc.i4.1
		IL_58dd: ldstr "_"
		IL_58e2: stelem.ref
		IL_58e3: dup
		IL_58e4: ldc.i4.2
		IL_58e5: ldarg.0
		IL_58e6: ldflda int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_58eb: call instance string [netstandard]System.Int32::ToString()
		IL_58f0: stelem.ref
		IL_58f1: dup
		IL_58f2: ldc.i4.3
		IL_58f3: ldstr "_"
		IL_58f8: stelem.ref
		IL_58f9: dup
		IL_58fa: ldc.i4.4
		IL_58fb: ldloca.s 36
		IL_58fd: call instance string [netstandard]System.Int32::ToString()
		IL_5902: stelem.ref
		IL_5903: call string [netstandard]System.String::Concat(string[])
		IL_5908: ldarg.0
		IL_5909: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_590e: ldfld class Enemy InGameEnemy::Model
		IL_5913: ldfld class EnemySpecial[] Enemy::Specials
		IL_5918: ldarg.0
		IL_5919: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_591e: ldelem.ref
		IL_591f: ldfld class SelfEffect[] EnemySpecial::PlayerSelfEffects
		IL_5924: ldloc.s 36
		IL_5926: ldelem.ref
		IL_5927: ldfld int32 SelfEffect::Duration
		IL_592c: call instance bool GamePlayer::CanAddSelfEffect(string, int32)
		IL_5931: brfalse IL_5b2b

		IL_5936: ldarg.0
		IL_5937: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_593c: ldfld class Enemy InGameEnemy::Model
		IL_5941: ldfld class EnemySpecial[] Enemy::Specials
		IL_5946: ldarg.0
		IL_5947: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_594c: ldelem.ref
		IL_594d: ldfld class SelfEffect[] EnemySpecial::PlayerSelfEffects
		IL_5952: ldloc.s 36
		IL_5954: ldelem.ref
		IL_5955: ldfld bool SelfEffect::Exclusive
		IL_595a: brfalse IL_5a2a

		IL_595f: ldloc.1
		IL_5960: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5965: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
		IL_596a: ldc.i4.0
		IL_596b: ble IL_5a2a

		// 					for (int num18 = gamePlayer.CurrentSelfEffects.Count - 1; num18 >= 0; num18--)
		IL_5970: ldloc.1
		IL_5971: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5976: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
		IL_597b: ldc.i4.1
		IL_597c: sub
		IL_597d: stloc.s 37
		// 						if (gamePlayer.CurrentSelfEffects[num18].Exclusive)
		IL_597f: br IL_5a22
		// loop start (head: IL_5a22)
			IL_5984: ldloc.1
			IL_5985: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
			IL_598a: ldloc.s 37
			IL_598c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
			IL_5991: ldfld bool SelfEffect::Exclusive
			IL_5996: brfalse IL_5a1c

			// 							if ((bool)gamePlayer.CurrentSelfEffects[num18].AssociatedFeedback)
			IL_599b: ldloc.1
			IL_599c: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
			IL_59a1: ldloc.s 37
			IL_59a3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
			IL_59a8: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
			IL_59ad: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_59b2: brfalse.s IL_5a0f

			// 								Debug.Log(gamePlayer.CurrentSelfEffects[num18].EffectName + " - Removing during enemy special because effect is exclusive");
			IL_59b4: ldloc.1
			IL_59b5: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
			IL_59ba: ldloc.s 37
			IL_59bc: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
			IL_59c1: ldfld string SelfEffect::EffectName
			IL_59c6: ldstr " - Removing during enemy special because effect is exclusive"
			IL_59cb: call string [netstandard]System.String::Concat(string, string)
			IL_59d0: call void [UnityEngine.CoreModule]UnityEngine.Debug::Log(object)
			// 								gamePlayer.CurrentEffectVisuals.Remove(gamePlayer.CurrentSelfEffects[num18].AssociatedFeedback);
			IL_59d5: ldloc.1
			IL_59d6: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
			IL_59db: ldloc.1
			IL_59dc: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
			IL_59e1: ldloc.s 37
			IL_59e3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
			IL_59e8: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
			IL_59ed: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Remove(!0)
			IL_59f2: pop
			// 								Object.Destroy(gamePlayer.CurrentSelfEffects[num18].AssociatedFeedback.gameObject);
			IL_59f3: ldloc.1
			IL_59f4: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
			IL_59f9: ldloc.s 37
			IL_59fb: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
			IL_5a00: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
			IL_5a05: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
			IL_5a0a: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

			// 							gamePlayer.CurrentSelfEffects.RemoveAt(num18);
			IL_5a0f: ldloc.1
			IL_5a10: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
			IL_5a15: ldloc.s 37
			IL_5a17: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::RemoveAt(int32)

			// 					for (int num18 = gamePlayer.CurrentSelfEffects.Count - 1; num18 >= 0; num18--)
			IL_5a1c: ldloc.s 37
			IL_5a1e: ldc.i4.1
			IL_5a1f: sub
			IL_5a20: stloc.s 37

			// 					for (int num18 = gamePlayer.CurrentSelfEffects.Count - 1; num18 >= 0; num18--)
			IL_5a22: ldloc.s 37
			IL_5a24: ldc.i4.0
			IL_5a25: bge IL_5984
		// end loop

		// 				gamePlayer.CurrentSelfEffects.Add(enemy.Model.Specials[specialIndex].PlayerSelfEffects[num17].CopyWithName(enemy.Model.Specials[specialIndex].PlayerSelfEffects[num17].EffectName));
		IL_5a2a: ldloc.1
		IL_5a2b: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5a30: ldarg.0
		IL_5a31: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_5a36: ldfld class Enemy InGameEnemy::Model
		IL_5a3b: ldfld class EnemySpecial[] Enemy::Specials
		IL_5a40: ldarg.0
		IL_5a41: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_5a46: ldelem.ref
		IL_5a47: ldfld class SelfEffect[] EnemySpecial::PlayerSelfEffects
		IL_5a4c: ldloc.s 36
		IL_5a4e: ldelem.ref
		IL_5a4f: ldarg.0
		IL_5a50: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_5a55: ldfld class Enemy InGameEnemy::Model
		IL_5a5a: ldfld class EnemySpecial[] Enemy::Specials
		IL_5a5f: ldarg.0
		IL_5a60: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_5a65: ldelem.ref
		IL_5a66: ldfld class SelfEffect[] EnemySpecial::PlayerSelfEffects
		IL_5a6b: ldloc.s 36
		IL_5a6d: ldelem.ref
		IL_5a6e: ldfld string SelfEffect::EffectName
		IL_5a73: callvirt instance class SelfEffect SelfEffect::CopyWithName(string)
		IL_5a78: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::Add(!0)
		// 				if ((bool)gamePlayer.CurrentSelfEffects[gamePlayer.CurrentSelfEffects.Count - 1].Icon)
		IL_5a7d: ldloc.1
		IL_5a7e: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5a83: ldloc.1
		IL_5a84: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5a89: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
		IL_5a8e: ldc.i4.1
		IL_5a8f: sub
		IL_5a90: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5a95: ldfld class [UnityEngine.CoreModule]UnityEngine.Sprite SelfEffect::Icon
		IL_5a9a: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_5a9f: brfalse IL_5b2b

		// 					SpecialEffectsGraphics specialEffectsGraphics5 = Object.Instantiate(gamePlayer.EffectPrefab);
		IL_5aa4: ldloc.1
		IL_5aa5: ldfld class SpecialEffectsGraphics GamePlayer::EffectPrefab
		IL_5aaa: call !!0 [UnityEngine.CoreModule]UnityEngine.Object::Instantiate<class SpecialEffectsGraphics>(!!0)
		IL_5aaf: stloc.s 38
		// 					gamePlayer.CurrentEffectVisuals.Add(specialEffectsGraphics5);
		IL_5ab1: ldloc.1
		IL_5ab2: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
		IL_5ab7: ldloc.s 38
		IL_5ab9: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Add(!0)
		// 					specialEffectsGraphics5.transform.SetParent(gamePlayer.EffectsCardPos);
		IL_5abe: ldloc.s 38
		IL_5ac0: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
		IL_5ac5: ldloc.1
		IL_5ac6: ldfld class [UnityEngine.CoreModule]UnityEngine.RectTransform GamePlayer::EffectsCardPos
		IL_5acb: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::SetParent(class [UnityEngine.CoreModule]UnityEngine.Transform)
		// 					specialEffectsGraphics5.transform.SetAsFirstSibling();
		IL_5ad0: ldloc.s 38
		IL_5ad2: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
		IL_5ad7: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::SetAsFirstSibling()
		// 					specialEffectsGraphics5.transform.localScale = Vector3.one;
		IL_5adc: ldloc.s 38
		IL_5ade: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
		IL_5ae3: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_one()
		IL_5ae8: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_localScale(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
		// 					gamePlayer.CurrentSelfEffects[gamePlayer.CurrentSelfEffects.Count - 1].AssociatedFeedback = specialEffectsGraphics5;
		IL_5aed: ldloc.1
		IL_5aee: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5af3: ldloc.1
		IL_5af4: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5af9: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
		IL_5afe: ldc.i4.1
		IL_5aff: sub
		IL_5b00: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5b05: ldloc.s 38
		IL_5b07: stfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		// 					specialEffectsGraphics5.Init(gamePlayer.CurrentSelfEffects[gamePlayer.CurrentSelfEffects.Count - 1]);
		IL_5b0c: ldloc.s 38
		IL_5b0e: ldloc.1
		IL_5b0f: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5b14: ldloc.1
		IL_5b15: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5b1a: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
		IL_5b1f: ldc.i4.1
		IL_5b20: sub
		IL_5b21: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5b26: callvirt instance void SpecialEffectsGraphics::Init(class SelfEffect)

		// 			for (int num17 = 0; num17 < enemy.Model.Specials[specialIndex].PlayerSelfEffects.Length; num17++)
		IL_5b2b: ldloc.s 36
		IL_5b2d: ldc.i4.1
		IL_5b2e: add
		IL_5b2f: stloc.s 36

		// 			for (int num17 = 0; num17 < enemy.Model.Specials[specialIndex].PlayerSelfEffects.Length; num17++)
		IL_5b31: ldloc.s 36
		IL_5b33: ldarg.0
		IL_5b34: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_5b39: ldfld class Enemy InGameEnemy::Model
		IL_5b3e: ldfld class EnemySpecial[] Enemy::Specials
		IL_5b43: ldarg.0
		IL_5b44: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_5b49: ldelem.ref
		IL_5b4a: ldfld class SelfEffect[] EnemySpecial::PlayerSelfEffects
		IL_5b4f: ldlen
		IL_5b50: conv.i4
		IL_5b51: blt IL_5854
	// end loop

	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.RemoveInRunEffects(enemy.Model.Specials[specialIndex].RemovedInRunEffects));
	IL_5b56: ldarg.0
	IL_5b57: ldloc.1
	IL_5b58: ldloc.1
	IL_5b59: ldarg.0
	IL_5b5a: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_5b5f: ldfld class Enemy InGameEnemy::Model
	IL_5b64: ldfld class EnemySpecial[] Enemy::Specials
	IL_5b69: ldarg.0
	IL_5b6a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_5b6f: ldelem.ref
	IL_5b70: ldfld class PassiveEquipment[] EnemySpecial::RemovedInRunEffects
	IL_5b75: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::RemoveInRunEffects(class PassiveEquipment[])
	IL_5b7a: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_5b7f: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 		<>1__state = 52;
	IL_5b84: ldarg.0
	IL_5b85: ldc.i4.s 52
	IL_5b87: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		return true;
	IL_5b8c: ldc.i4.1
	IL_5b8d: ret

	// 		<>1__state = -1;
	IL_5b8e: ldarg.0
	IL_5b8f: ldc.i4.m1
	IL_5b90: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		<effectTargets>5__17 = gamePlayer.SpecialEffectTargets(enemy, enemy.Model.Specials[specialIndex]);
	IL_5b95: ldarg.0
	IL_5b96: ldloc.1
	IL_5b97: ldarg.0
	IL_5b98: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_5b9d: ldarg.0
	IL_5b9e: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_5ba3: ldfld class Enemy InGameEnemy::Model
	IL_5ba8: ldfld class EnemySpecial[] Enemy::Specials
	IL_5bad: ldarg.0
	IL_5bae: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_5bb3: ldelem.ref
	IL_5bb4: call instance class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::SpecialEffectTargets(class InGameEnemy, class EnemySpecial)
	IL_5bb9: stfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	// 		if (<effectTargets>5__17.Count > 0)
	IL_5bbe: ldarg.0
	IL_5bbf: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_5bc4: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_5bc9: ldc.i4.0
	IL_5bca: ble IL_6b73

	// 			<totalDmg>5__13 = 0;
	IL_5bcf: ldarg.0
	IL_5bd0: ldc.i4.0
	IL_5bd1: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	// 			goto IL_643f;
	IL_5bd6: br IL_643f

	// 			if (<effectTargets>5__17[<totalDmg>5__13].CurrentHP != 0)
	IL_5bdb: ldarg.0
	IL_5bdc: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_5be1: ldarg.0
	IL_5be2: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_5be7: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5bec: ldfld int32 InGameEnemy::CurrentHP
	IL_5bf1: brfalse IL_642d

	// 				<>2__current = gamePlayer.StartCoroutine(<effectTargets>5__17[<totalDmg>5__13].ApplySpecial(enemy.Model.Specials[specialIndex], <effectTargets>5__17[<totalDmg>5__13] == enemy));
	IL_5bf6: ldarg.0
	IL_5bf7: ldloc.1
	IL_5bf8: ldarg.0
	IL_5bf9: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_5bfe: ldarg.0
	IL_5bff: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_5c04: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5c09: ldarg.0
	IL_5c0a: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_5c0f: ldfld class Enemy InGameEnemy::Model
	IL_5c14: ldfld class EnemySpecial[] Enemy::Specials
	IL_5c19: ldarg.0
	IL_5c1a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_5c1f: ldelem.ref
	IL_5c20: ldarg.0
	IL_5c21: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_5c26: ldarg.0
	IL_5c27: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_5c2c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5c31: ldarg.0
	IL_5c32: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_5c37: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_5c3c: callvirt instance class [netstandard]System.Collections.IEnumerator InGameEnemy::ApplySpecial(class EnemySpecial, bool)
	IL_5c41: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_5c46: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 53;
	IL_5c4b: ldarg.0
	IL_5c4c: ldc.i4.s 53
	IL_5c4e: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_5c53: ldc.i4.1
	IL_5c54: ret

	// 		<>1__state = -1;
	IL_5c55: ldarg.0
	IL_5c56: ldc.i4.m1
	IL_5c57: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		if (enemy.Model.Specials[specialIndex].DirectDamageToTarget > 0 || enemy.Model.Specials[specialIndex].StunTarget > 0 || enemy.Model.Specials[specialIndex].UnawareTarget > 0 || enemy.Model.Specials[specialIndex].DamageOverTimeToTarget.Duration > 0)
	IL_5c5c: ldarg.0
	IL_5c5d: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_5c62: ldfld class Enemy InGameEnemy::Model
	IL_5c67: ldfld class EnemySpecial[] Enemy::Specials
	IL_5c6c: ldarg.0
	IL_5c6d: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_5c72: ldelem.ref
	IL_5c73: ldfld int32 EnemySpecial::DirectDamageToTarget
	IL_5c78: ldc.i4.0
	IL_5c79: bgt.s IL_5ce0

	IL_5c7b: ldarg.0
	IL_5c7c: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_5c81: ldfld class Enemy InGameEnemy::Model
	IL_5c86: ldfld class EnemySpecial[] Enemy::Specials
	IL_5c8b: ldarg.0
	IL_5c8c: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_5c91: ldelem.ref
	IL_5c92: ldfld int32 EnemySpecial::StunTarget
	IL_5c97: ldc.i4.0
	IL_5c98: bgt.s IL_5ce0

	IL_5c9a: ldarg.0
	IL_5c9b: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_5ca0: ldfld class Enemy InGameEnemy::Model
	IL_5ca5: ldfld class EnemySpecial[] Enemy::Specials
	IL_5caa: ldarg.0
	IL_5cab: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_5cb0: ldelem.ref
	IL_5cb1: ldfld int32 EnemySpecial::UnawareTarget
	IL_5cb6: ldc.i4.0
	IL_5cb7: bgt.s IL_5ce0

	IL_5cb9: ldarg.0
	IL_5cba: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_5cbf: ldfld class Enemy InGameEnemy::Model
	IL_5cc4: ldfld class EnemySpecial[] Enemy::Specials
	IL_5cc9: ldarg.0
	IL_5cca: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_5ccf: ldelem.ref
	IL_5cd0: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToTarget
	IL_5cd5: ldfld int32 DamageOverTimeEffect::Duration
	IL_5cda: ldc.i4.0
	IL_5cdb: ble IL_642d

	// 			if (enemy.Model.Specials[specialIndex].DirectDamageToTarget + <effectTargets>5__17[<totalDmg>5__13].CurrentDamageSensitivity > <effectTargets>5__17[<totalDmg>5__13].CurrentArmor && enemy.Model.Specials[specialIndex].DirectDamageToTarget > 0)
	IL_5ce0: ldarg.0
	IL_5ce1: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_5ce6: ldfld class Enemy InGameEnemy::Model
	IL_5ceb: ldfld class EnemySpecial[] Enemy::Specials
	IL_5cf0: ldarg.0
	IL_5cf1: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_5cf6: ldelem.ref
	IL_5cf7: ldfld int32 EnemySpecial::DirectDamageToTarget
	IL_5cfc: ldarg.0
	IL_5cfd: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_5d02: ldarg.0
	IL_5d03: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_5d08: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5d0d: ldfld int32 InGameEnemy::CurrentDamageSensitivity
	IL_5d12: add
	IL_5d13: ldarg.0
	IL_5d14: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_5d19: ldarg.0
	IL_5d1a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_5d1f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5d24: ldfld int32 InGameEnemy::CurrentArmor
	IL_5d29: ble IL_5e05

	IL_5d2e: ldarg.0
	IL_5d2f: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_5d34: ldfld class Enemy InGameEnemy::Model
	IL_5d39: ldfld class EnemySpecial[] Enemy::Specials
	IL_5d3e: ldarg.0
	IL_5d3f: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_5d44: ldelem.ref
	IL_5d45: ldfld int32 EnemySpecial::DirectDamageToTarget
	IL_5d4a: ldc.i4.0
	IL_5d4b: ble IL_5e05

	// 				int currentHP = <effectTargets>5__17[<totalDmg>5__13].CurrentHP;
	IL_5d50: ldarg.0
	IL_5d51: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_5d56: ldarg.0
	IL_5d57: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_5d5c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5d61: ldfld int32 InGameEnemy::CurrentHP
	IL_5d66: stloc.s 40
	// 				<effectTargets>5__17[<totalDmg>5__13].CurrentHP -= enemy.Model.Specials[specialIndex].DirectDamageToTarget + <effectTargets>5__17[<totalDmg>5__13].CurrentDamageSensitivity - <effectTargets>5__17[<totalDmg>5__13].CurrentArmor;
	IL_5d68: ldarg.0
	IL_5d69: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_5d6e: ldarg.0
	IL_5d6f: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_5d74: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5d79: dup
	IL_5d7a: ldfld int32 InGameEnemy::CurrentHP
	IL_5d7f: ldarg.0
	IL_5d80: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_5d85: ldfld class Enemy InGameEnemy::Model
	IL_5d8a: ldfld class EnemySpecial[] Enemy::Specials
	IL_5d8f: ldarg.0
	IL_5d90: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_5d95: ldelem.ref
	IL_5d96: ldfld int32 EnemySpecial::DirectDamageToTarget
	IL_5d9b: ldarg.0
	IL_5d9c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_5da1: ldarg.0
	IL_5da2: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_5da7: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5dac: ldfld int32 InGameEnemy::CurrentDamageSensitivity
	IL_5db1: add
	IL_5db2: ldarg.0
	IL_5db3: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_5db8: ldarg.0
	IL_5db9: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_5dbe: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5dc3: ldfld int32 InGameEnemy::CurrentArmor
	IL_5dc8: sub
	IL_5dc9: sub
	IL_5dca: stfld int32 InGameEnemy::CurrentHP
	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.ApplyOnHealthChangeSpecials(<effectTargets>5__17[<totalDmg>5__13], currentHP));
	IL_5dcf: ldarg.0
	IL_5dd0: ldloc.1
	IL_5dd1: ldloc.1
	IL_5dd2: ldarg.0
	IL_5dd3: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_5dd8: ldarg.0
	IL_5dd9: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_5dde: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5de3: ldloc.s 40
	IL_5de5: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::ApplyOnHealthChangeSpecials(class InGameEnemy, int32)
	IL_5dea: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_5def: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 54;
	IL_5df4: ldarg.0
	IL_5df5: ldc.i4.s 54
	IL_5df7: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_5dfc: ldc.i4.1
	IL_5dfd: ret

	// 		<>1__state = -1;
	IL_5dfe: ldarg.0
	IL_5dff: ldc.i4.m1
	IL_5e00: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'

	// 		if (<effectTargets>5__17[<totalDmg>5__13].CurrentHP < 0)
	IL_5e05: ldarg.0
	IL_5e06: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_5e0b: ldarg.0
	IL_5e0c: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_5e11: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5e16: ldfld int32 InGameEnemy::CurrentHP
	IL_5e1b: ldc.i4.0
	IL_5e1c: bge.s IL_5e35

	// 			<effectTargets>5__17[<totalDmg>5__13].CurrentHP = 0;
	IL_5e1e: ldarg.0
	IL_5e1f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_5e24: ldarg.0
	IL_5e25: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_5e2a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5e2f: ldc.i4.0
	IL_5e30: stfld int32 InGameEnemy::CurrentHP

	// 		if (!<effectTargets>5__17[<totalDmg>5__13].Model.StunImmune)
	IL_5e35: ldarg.0
	IL_5e36: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_5e3b: ldarg.0
	IL_5e3c: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_5e41: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5e46: ldfld class Enemy InGameEnemy::Model
	IL_5e4b: ldfld bool Enemy::StunImmune
	IL_5e50: brtrue.s IL_5e90

	// 			<effectTargets>5__17[<totalDmg>5__13].Stunned += enemy.Model.Specials[specialIndex].StunTarget;
	IL_5e52: ldarg.0
	IL_5e53: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_5e58: ldarg.0
	IL_5e59: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_5e5e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5e63: dup
	IL_5e64: ldfld int32 InGameEnemy::Stunned
	IL_5e69: ldarg.0
	IL_5e6a: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_5e6f: ldfld class Enemy InGameEnemy::Model
	IL_5e74: ldfld class EnemySpecial[] Enemy::Specials
	IL_5e79: ldarg.0
	IL_5e7a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_5e7f: ldelem.ref
	IL_5e80: ldfld int32 EnemySpecial::StunTarget
	IL_5e85: add
	IL_5e86: stfld int32 InGameEnemy::Stunned
	// 		else if ((bool)gamePlayer.TextPrefabs.EnemyStunned && enemy.Model.Specials[specialIndex].StunTarget > 0)
	IL_5e8b: br IL_5f31

	IL_5e90: ldloc.1
	IL_5e91: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_5e96: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_5e9b: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_5ea0: brfalse IL_5f31

	IL_5ea5: ldarg.0
	IL_5ea6: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_5eab: ldfld class Enemy InGameEnemy::Model
	IL_5eb0: ldfld class EnemySpecial[] Enemy::Specials
	IL_5eb5: ldarg.0
	IL_5eb6: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_5ebb: ldelem.ref
	IL_5ebc: ldfld int32 EnemySpecial::StunTarget
	IL_5ec1: ldc.i4.0
	IL_5ec2: ble.s IL_5f31

	// 			gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Immune!", <effectTargets>5__17[<totalDmg>5__13].transform.position - new Vector3(0f, <effectTargets>5__17[<totalDmg>5__13].Graphics.Height / 1.5f, 0f)));
	IL_5ec4: ldloc.1
	IL_5ec5: ldloc.1
	IL_5ec6: ldloc.1
	IL_5ec7: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_5ecc: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_5ed1: ldstr "Immune!"
	IL_5ed6: ldarg.0
	IL_5ed7: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_5edc: ldarg.0
	IL_5edd: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_5ee2: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5ee7: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_5eec: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_5ef1: ldc.r4 0.0
	IL_5ef6: ldarg.0
	IL_5ef7: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_5efc: ldarg.0
	IL_5efd: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_5f02: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5f07: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_5f0c: callvirt instance float32 EnemyGraphics::get_Height()
	IL_5f11: ldc.r4 1.5
	IL_5f16: div
	IL_5f17: ldc.r4 0.0
	IL_5f1c: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_5f21: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_5f26: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_5f2b: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_5f30: pop

	// 		if (!<effectTargets>5__17[<totalDmg>5__13].Model.UnawareImmune)
	IL_5f31: ldarg.0
	IL_5f32: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_5f37: ldarg.0
	IL_5f38: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_5f3d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5f42: ldfld class Enemy InGameEnemy::Model
	IL_5f47: ldfld bool Enemy::UnawareImmune
	IL_5f4c: brtrue.s IL_5fc3

	// 			<effectTargets>5__17[<totalDmg>5__13].Unaware += enemy.Model.Specials[specialIndex].UnawareTarget;
	IL_5f4e: ldarg.0
	IL_5f4f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_5f54: ldarg.0
	IL_5f55: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_5f5a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5f5f: dup
	IL_5f60: ldfld int32 InGameEnemy::Unaware
	IL_5f65: ldarg.0
	IL_5f66: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_5f6b: ldfld class Enemy InGameEnemy::Model
	IL_5f70: ldfld class EnemySpecial[] Enemy::Specials
	IL_5f75: ldarg.0
	IL_5f76: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_5f7b: ldelem.ref
	IL_5f7c: ldfld int32 EnemySpecial::UnawareTarget
	IL_5f81: add
	IL_5f82: stfld int32 InGameEnemy::Unaware
	// 			<effectTargets>5__17[<totalDmg>5__13].Unaware = Mathf.Clamp(<effectTargets>5__17[<totalDmg>5__13].Unaware, 0, 10000);
	IL_5f87: ldarg.0
	IL_5f88: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_5f8d: ldarg.0
	IL_5f8e: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_5f93: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5f98: ldarg.0
	IL_5f99: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_5f9e: ldarg.0
	IL_5f9f: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_5fa4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5fa9: ldfld int32 InGameEnemy::Unaware
	IL_5fae: ldc.i4.0
	IL_5faf: ldc.i4 10000
	IL_5fb4: call int32 [UnityEngine.CoreModule]UnityEngine.Mathf::Clamp(int32, int32, int32)
	IL_5fb9: stfld int32 InGameEnemy::Unaware
	// 		else if ((bool)gamePlayer.TextPrefabs.EnemyStunned && enemy.Model.Specials[specialIndex].UnawareTarget > 0)
	IL_5fbe: br IL_6064

	IL_5fc3: ldloc.1
	IL_5fc4: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_5fc9: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_5fce: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_5fd3: brfalse IL_6064

	IL_5fd8: ldarg.0
	IL_5fd9: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_5fde: ldfld class Enemy InGameEnemy::Model
	IL_5fe3: ldfld class EnemySpecial[] Enemy::Specials
	IL_5fe8: ldarg.0
	IL_5fe9: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_5fee: ldelem.ref
	IL_5fef: ldfld int32 EnemySpecial::UnawareTarget
	IL_5ff4: ldc.i4.0
	IL_5ff5: ble.s IL_6064

	// 			gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Immune!", <effectTargets>5__17[<totalDmg>5__13].transform.position - new Vector3(0f, <effectTargets>5__17[<totalDmg>5__13].Graphics.Height / 1.5f, 0f)));
	IL_5ff7: ldloc.1
	IL_5ff8: ldloc.1
	IL_5ff9: ldloc.1
	IL_5ffa: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_5fff: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_6004: ldstr "Immune!"
	IL_6009: ldarg.0
	IL_600a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_600f: ldarg.0
	IL_6010: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6015: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_601a: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_601f: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_6024: ldc.r4 0.0
	IL_6029: ldarg.0
	IL_602a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_602f: ldarg.0
	IL_6030: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6035: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_603a: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_603f: callvirt instance float32 EnemyGraphics::get_Height()
	IL_6044: ldc.r4 1.5
	IL_6049: div
	IL_604a: ldc.r4 0.0
	IL_604f: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_6054: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_6059: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_605e: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_6063: pop

	// 		if (!<effectTargets>5__17[<totalDmg>5__13].Model.Immune(enemy.Model.Specials[specialIndex].DamageOverTimeToTarget.EffectType))
	IL_6064: ldarg.0
	IL_6065: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_606a: ldarg.0
	IL_606b: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6070: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6075: ldfld class Enemy InGameEnemy::Model
	IL_607a: ldarg.0
	IL_607b: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_6080: ldfld class Enemy InGameEnemy::Model
	IL_6085: ldfld class EnemySpecial[] Enemy::Specials
	IL_608a: ldarg.0
	IL_608b: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_6090: ldelem.ref
	IL_6091: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToTarget
	IL_6096: ldfld class CardCastingType DamageOverTimeEffect::EffectType
	IL_609b: callvirt instance bool Enemy::Immune(class CardCastingType)
	IL_60a0: brtrue IL_6261

	// 			if (enemy.Model.Specials[specialIndex].DamageOverTimeToTarget.Duration > 0)
	IL_60a5: ldarg.0
	IL_60a6: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_60ab: ldfld class Enemy InGameEnemy::Model
	IL_60b0: ldfld class EnemySpecial[] Enemy::Specials
	IL_60b5: ldarg.0
	IL_60b6: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_60bb: ldelem.ref
	IL_60bc: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToTarget
	IL_60c1: ldfld int32 DamageOverTimeEffect::Duration
	IL_60c6: ldc.i4.0
	IL_60c7: ble IL_62f2

	// 				EnemyEffect effect = new EnemyEffect
	// 				{
	// 					EffectName = enemy.Model.name + "_" + specialIndex,
	// 					DamageOverTime = enemy.Model.Specials[specialIndex].DamageOverTimeToTarget.DamagePerTurn,
	// 					Duration = enemy.Model.Specials[specialIndex].DamageOverTimeToTarget.Duration,
	// 					InGameName = enemy.Model.Specials[specialIndex].DamageOverTimeToTarget.EffectName,
	// 					Stacks = enemy.Model.Specials[specialIndex].DamageOverTimeToTarget.Stacks,
	// 					Icon = enemy.Model.Specials[specialIndex].DamageOverTimeToTarget.Icon,
	// 					DamageOverTimeSound = enemy.Model.Specials[specialIndex].DamageOverTimeToTarget.DamageSound,
	// 					DamageOverTimeParticles = enemy.Model.Specials[specialIndex].DamageOverTimeToTarget.DamageParticles,
	// 					ComesFromEnemy = true
	// 				};
	IL_60cc: newobj instance void EnemyEffect::.ctor()
	IL_60d1: stloc.s 41
	IL_60d3: ldloc.s 41
	IL_60d5: ldarg.0
	IL_60d6: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_60db: ldfld class Enemy InGameEnemy::Model
	IL_60e0: callvirt instance string [UnityEngine.CoreModule]UnityEngine.Object::get_name()
	IL_60e5: ldstr "_"
	IL_60ea: ldarg.0
	IL_60eb: ldflda int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_60f0: call instance string [netstandard]System.Int32::ToString()
	IL_60f5: call string [netstandard]System.String::Concat(string, string, string)
	IL_60fa: stfld string EnemyEffect::EffectName
	IL_60ff: ldloc.s 41
	IL_6101: ldarg.0
	IL_6102: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_6107: ldfld class Enemy InGameEnemy::Model
	IL_610c: ldfld class EnemySpecial[] Enemy::Specials
	IL_6111: ldarg.0
	IL_6112: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_6117: ldelem.ref
	IL_6118: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToTarget
	IL_611d: ldfld int32 DamageOverTimeEffect::DamagePerTurn
	IL_6122: stfld int32 EnemyEffect::DamageOverTime
	IL_6127: ldloc.s 41
	IL_6129: ldarg.0
	IL_612a: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_612f: ldfld class Enemy InGameEnemy::Model
	IL_6134: ldfld class EnemySpecial[] Enemy::Specials
	IL_6139: ldarg.0
	IL_613a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_613f: ldelem.ref
	IL_6140: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToTarget
	IL_6145: ldfld int32 DamageOverTimeEffect::Duration
	IL_614a: stfld int32 EnemyEffect::Duration
	IL_614f: ldloc.s 41
	IL_6151: ldarg.0
	IL_6152: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_6157: ldfld class Enemy InGameEnemy::Model
	IL_615c: ldfld class EnemySpecial[] Enemy::Specials
	IL_6161: ldarg.0
	IL_6162: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_6167: ldelem.ref
	IL_6168: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToTarget
	IL_616d: ldfld string DamageOverTimeEffect::EffectName
	IL_6172: stfld string EnemyEffect::InGameName
	IL_6177: ldloc.s 41
	IL_6179: ldarg.0
	IL_617a: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_617f: ldfld class Enemy InGameEnemy::Model
	IL_6184: ldfld class EnemySpecial[] Enemy::Specials
	IL_6189: ldarg.0
	IL_618a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_618f: ldelem.ref
	IL_6190: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToTarget
	IL_6195: ldfld bool DamageOverTimeEffect::Stacks
	IL_619a: stfld bool EnemyEffect::Stacks
	IL_619f: ldloc.s 41
	IL_61a1: ldarg.0
	IL_61a2: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_61a7: ldfld class Enemy InGameEnemy::Model
	IL_61ac: ldfld class EnemySpecial[] Enemy::Specials
	IL_61b1: ldarg.0
	IL_61b2: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_61b7: ldelem.ref
	IL_61b8: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToTarget
	IL_61bd: ldfld class [UnityEngine.CoreModule]UnityEngine.Sprite DamageOverTimeEffect::Icon
	IL_61c2: stfld class [UnityEngine.CoreModule]UnityEngine.Sprite EnemyEffect::Icon
	IL_61c7: ldloc.s 41
	IL_61c9: ldarg.0
	IL_61ca: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_61cf: ldfld class Enemy InGameEnemy::Model
	IL_61d4: ldfld class EnemySpecial[] Enemy::Specials
	IL_61d9: ldarg.0
	IL_61da: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_61df: ldelem.ref
	IL_61e0: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToTarget
	IL_61e5: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioClip DamageOverTimeEffect::DamageSound
	IL_61ea: stfld class [UnityEngine.AudioModule]UnityEngine.AudioClip EnemyEffect::DamageOverTimeSound
	IL_61ef: ldloc.s 41
	IL_61f1: ldarg.0
	IL_61f2: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_61f7: ldfld class Enemy InGameEnemy::Model
	IL_61fc: ldfld class EnemySpecial[] Enemy::Specials
	IL_6201: ldarg.0
	IL_6202: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_6207: ldelem.ref
	IL_6208: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToTarget
	IL_620d: ldfld class [UnityEngine.ParticleSystemModule]UnityEngine.ParticleSystem DamageOverTimeEffect::DamageParticles
	IL_6212: stfld class [UnityEngine.ParticleSystemModule]UnityEngine.ParticleSystem EnemyEffect::DamageOverTimeParticles
	IL_6217: ldloc.s 41
	IL_6219: ldc.i4.1
	IL_621a: stfld bool EnemyEffect::ComesFromEnemy
	// 				<effectTargets>5__17[<totalDmg>5__13].AddEffect(effect, enemy.Model.name + "_" + specialIndex);
	IL_621f: ldarg.0
	IL_6220: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_6225: ldarg.0
	IL_6226: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_622b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6230: ldloc.s 41
	IL_6232: ldarg.0
	IL_6233: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_6238: ldfld class Enemy InGameEnemy::Model
	IL_623d: callvirt instance string [UnityEngine.CoreModule]UnityEngine.Object::get_name()
	IL_6242: ldstr "_"
	IL_6247: ldarg.0
	IL_6248: ldflda int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_624d: call instance string [netstandard]System.Int32::ToString()
	IL_6252: call string [netstandard]System.String::Concat(string, string, string)
	IL_6257: callvirt instance void InGameEnemy::AddEffect(class EnemyEffect, string)
	// 		else if (enemy.Model.Specials[specialIndex].DamageOverTimeToTarget.Duration > 0)
	IL_625c: br IL_62f2

	IL_6261: ldarg.0
	IL_6262: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_6267: ldfld class Enemy InGameEnemy::Model
	IL_626c: ldfld class EnemySpecial[] Enemy::Specials
	IL_6271: ldarg.0
	IL_6272: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_6277: ldelem.ref
	IL_6278: ldfld class DamageOverTimeEffect EnemySpecial::DamageOverTimeToTarget
	IL_627d: ldfld int32 DamageOverTimeEffect::Duration
	IL_6282: ldc.i4.0
	IL_6283: ble.s IL_62f2

	// 			gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Immune!", <effectTargets>5__17[<totalDmg>5__13].transform.position - new Vector3(0f, <effectTargets>5__17[<totalDmg>5__13].Graphics.Height / 1.5f, 0f)));
	IL_6285: ldloc.1
	IL_6286: ldloc.1
	IL_6287: ldloc.1
	IL_6288: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_628d: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_6292: ldstr "Immune!"
	IL_6297: ldarg.0
	IL_6298: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_629d: ldarg.0
	IL_629e: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_62a3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_62a8: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_62ad: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_62b2: ldc.r4 0.0
	IL_62b7: ldarg.0
	IL_62b8: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_62bd: ldarg.0
	IL_62be: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_62c3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_62c8: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_62cd: callvirt instance float32 EnemyGraphics::get_Height()
	IL_62d2: ldc.r4 1.5
	IL_62d7: div
	IL_62d8: ldc.r4 0.0
	IL_62dd: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_62e2: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_62e7: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_62ec: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_62f1: pop

	// 		if (<totalDmg>5__13 == <effectTargets>5__17.Count - 1)
	IL_62f2: ldarg.0
	IL_62f3: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_62f8: ldarg.0
	IL_62f9: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_62fe: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_6303: ldc.i4.1
	IL_6304: sub
	IL_6305: bne.un IL_63a9

	// 			gamePlayer.StartCoroutine(CardAnimations.Shake(<effectTargets>5__17[<totalDmg>5__13].gameObject, 0.3f, 0.02f, 0.3f));
	IL_630a: ldloc.1
	IL_630b: ldarg.0
	IL_630c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_6311: ldarg.0
	IL_6312: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6317: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_631c: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_6321: ldc.r4 0.3
	IL_6326: ldc.r4 0.02
	IL_632b: ldc.r4 0.3
	IL_6330: call class [netstandard]System.Collections.IEnumerator CardAnimations::Shake(class [UnityEngine.CoreModule]UnityEngine.GameObject, float32, float32, float32)
	IL_6335: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_633a: pop
	// 			<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayEnemyHealthChangeFeedback(enemy.Model.Specials[specialIndex].DirectDamageToTarget - <effectTargets>5__17[<totalDmg>5__13].CurrentArmor, positive: false, <effectTargets>5__17[<totalDmg>5__13], null));
	IL_633b: ldarg.0
	IL_633c: ldloc.1
	IL_633d: ldloc.1
	IL_633e: ldarg.0
	IL_633f: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_6344: ldfld class Enemy InGameEnemy::Model
	IL_6349: ldfld class EnemySpecial[] Enemy::Specials
	IL_634e: ldarg.0
	IL_634f: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_6354: ldelem.ref
	IL_6355: ldfld int32 EnemySpecial::DirectDamageToTarget
	IL_635a: ldarg.0
	IL_635b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_6360: ldarg.0
	IL_6361: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6366: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_636b: ldfld int32 InGameEnemy::CurrentArmor
	IL_6370: sub
	IL_6371: ldc.i4.0
	IL_6372: ldarg.0
	IL_6373: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_6378: ldarg.0
	IL_6379: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_637e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6383: ldnull
	IL_6384: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayEnemyHealthChangeFeedback(int32, bool, class InGameEnemy, class [UnityEngine.ParticleSystemModule]UnityEngine.ParticleSystem)
	IL_6389: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_638e: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 			<>1__state = 55;
	IL_6393: ldarg.0
	IL_6394: ldc.i4.s 55
	IL_6396: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 			return true;
	IL_639b: ldc.i4.1
	IL_639c: ret

	// 		<>1__state = -1;
	IL_639d: ldarg.0
	IL_639e: ldc.i4.m1
	IL_639f: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_642d;
	IL_63a4: br IL_642d

	// 		gamePlayer.StartCoroutine(CardAnimations.Shake(<effectTargets>5__17[<totalDmg>5__13].gameObject, 0.3f, 0.02f, 0.3f));
	IL_63a9: ldloc.1
	IL_63aa: ldarg.0
	IL_63ab: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_63b0: ldarg.0
	IL_63b1: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_63b6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_63bb: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_63c0: ldc.r4 0.3
	IL_63c5: ldc.r4 0.02
	IL_63ca: ldc.r4 0.3
	IL_63cf: call class [netstandard]System.Collections.IEnumerator CardAnimations::Shake(class [UnityEngine.CoreModule]UnityEngine.GameObject, float32, float32, float32)
	IL_63d4: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_63d9: pop
	// 		gamePlayer.StartCoroutine(gamePlayer.PlayEnemyHealthChangeFeedback(enemy.Model.Specials[specialIndex].DirectDamageToTarget - <effectTargets>5__17[<totalDmg>5__13].CurrentArmor, positive: false, <effectTargets>5__17[<totalDmg>5__13], null));
	IL_63da: ldloc.1
	IL_63db: ldloc.1
	IL_63dc: ldarg.0
	IL_63dd: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_63e2: ldfld class Enemy InGameEnemy::Model
	IL_63e7: ldfld class EnemySpecial[] Enemy::Specials
	IL_63ec: ldarg.0
	IL_63ed: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_63f2: ldelem.ref
	IL_63f3: ldfld int32 EnemySpecial::DirectDamageToTarget
	IL_63f8: ldarg.0
	IL_63f9: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_63fe: ldarg.0
	IL_63ff: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6404: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6409: ldfld int32 InGameEnemy::CurrentArmor
	IL_640e: sub
	IL_640f: ldc.i4.0
	IL_6410: ldarg.0
	IL_6411: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_6416: ldarg.0
	IL_6417: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_641c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6421: ldnull
	IL_6422: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayEnemyHealthChangeFeedback(int32, bool, class InGameEnemy, class [UnityEngine.ParticleSystemModule]UnityEngine.ParticleSystem)
	IL_6427: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_642c: pop

	// 		<totalDmg>5__13++;
	IL_642d: ldarg.0
	IL_642e: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6433: stloc.s 10
	// 		if (<totalDmg>5__13 < <effectTargets>5__17.Count)
	IL_6435: ldarg.0
	IL_6436: ldloc.s 10
	IL_6438: ldc.i4.1
	IL_6439: add
	IL_643a: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'

	IL_643f: ldarg.0
	IL_6440: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6445: ldarg.0
	IL_6446: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_644b: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_6450: blt IL_5bdb

	// 		if (enemy.Model.Specials[specialIndex].DirectDamageToTarget > 0)
	IL_6455: ldarg.0
	IL_6456: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_645b: ldfld class Enemy InGameEnemy::Model
	IL_6460: ldfld class EnemySpecial[] Enemy::Specials
	IL_6465: ldarg.0
	IL_6466: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_646b: ldelem.ref
	IL_646c: ldfld int32 EnemySpecial::DirectDamageToTarget
	IL_6471: ldc.i4.0
	IL_6472: ble.s IL_64ef

	// 			<totalDmg>5__13 = 0;
	IL_6474: ldarg.0
	IL_6475: ldc.i4.0
	IL_6476: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	// 			goto IL_64dc;
	IL_647b: br.s IL_64dc

	// 			if ((bool)<effectTargets>5__17[<totalDmg>5__13])
	IL_647d: ldarg.0
	IL_647e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_6483: ldarg.0
	IL_6484: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6489: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_648e: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_6493: brfalse.s IL_64ca

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.ActivateOnHealthChangeSpecials(<effectTargets>5__17[<totalDmg>5__13]));
	IL_6495: ldarg.0
	IL_6496: ldloc.1
	IL_6497: ldloc.1
	IL_6498: ldarg.0
	IL_6499: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_649e: ldarg.0
	IL_649f: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_64a4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_64a9: ldc.i4.0
	IL_64aa: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::ActivateOnHealthChangeSpecials(class InGameEnemy, bool)
	IL_64af: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_64b4: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 56;
	IL_64b9: ldarg.0
	IL_64ba: ldc.i4.s 56
	IL_64bc: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_64c1: ldc.i4.1
	IL_64c2: ret

	// 		<>1__state = -1;
	IL_64c3: ldarg.0
	IL_64c4: ldc.i4.m1
	IL_64c5: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'

	// 		<totalDmg>5__13++;
	IL_64ca: ldarg.0
	IL_64cb: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_64d0: stloc.s 10
	// 		if (<totalDmg>5__13 < <effectTargets>5__17.Count)
	IL_64d2: ldarg.0
	IL_64d3: ldloc.s 10
	IL_64d5: ldc.i4.1
	IL_64d6: add
	IL_64d7: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'

	IL_64dc: ldarg.0
	IL_64dd: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_64e2: ldarg.0
	IL_64e3: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_64e8: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_64ed: blt.s IL_647d

	// 		flag = false;
	IL_64ef: ldc.i4.0
	IL_64f0: stloc.s 39
	// 		<totalDmg>5__13 = 0;
	IL_64f2: ldarg.0
	IL_64f3: ldc.i4.0
	IL_64f4: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	// 		goto IL_6a79;
	IL_64f9: br IL_6a79

	// 			if (<effectTargets>5__17[<totalDmg>5__13].CurrentHP == 0 && (!(<effectTargets>5__17[<totalDmg>5__13] == enemy) || !enemy.Model.Specials[specialIndex].Transformation))
	IL_64fe: ldarg.0
	IL_64ff: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_6504: ldarg.0
	IL_6505: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_650a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_650f: ldfld int32 InGameEnemy::CurrentHP
	IL_6514: brtrue IL_6a67

	IL_6519: ldarg.0
	IL_651a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_651f: ldarg.0
	IL_6520: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6525: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_652a: ldarg.0
	IL_652b: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_6530: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_6535: brfalse.s IL_6558

	// 				if ((bool)gamePlayer.currentProj)
	IL_6537: ldarg.0
	IL_6538: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_653d: ldfld class Enemy InGameEnemy::Model
	IL_6542: ldfld class EnemySpecial[] Enemy::Specials
	IL_6547: ldarg.0
	IL_6548: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_654d: ldelem.ref
	IL_654e: ldfld bool EnemySpecial::Transformation
	IL_6553: brtrue IL_6a67

	IL_6558: ldloc.1
	IL_6559: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_655e: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_6563: brfalse.s IL_657a

	// 					gamePlayer.currentProj.GetComponent<Animator>().SetTrigger("Pass");
	IL_6565: ldloc.1
	IL_6566: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_656b: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.GameObject::GetComponent<class [UnityEngine.AnimationModule]UnityEngine.Animator>()
	IL_6570: ldstr "Pass"
	IL_6575: callvirt instance void [UnityEngine.AnimationModule]UnityEngine.Animator::SetTrigger(string)

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.ApplyOnDeathSpecials(<effectTargets>5__17[<totalDmg>5__13]));
	IL_657a: ldarg.0
	IL_657b: ldloc.1
	IL_657c: ldloc.1
	IL_657d: ldarg.0
	IL_657e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_6583: ldarg.0
	IL_6584: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6589: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_658e: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::ApplyOnDeathSpecials(class InGameEnemy)
	IL_6593: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_6598: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 57;
	IL_659d: ldarg.0
	IL_659e: ldc.i4.s 57
	IL_65a0: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_65a5: ldc.i4.1
	IL_65a6: ret

	// 		<>1__state = -1;
	IL_65a7: ldarg.0
	IL_65a8: ldc.i4.m1
	IL_65a9: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		if ((bool)<effectTargets>5__17[<totalDmg>5__13])
	IL_65ae: ldarg.0
	IL_65af: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_65b4: ldarg.0
	IL_65b5: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_65ba: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_65bf: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_65c4: brfalse IL_69f2

	// 			if (<effectTargets>5__17[<totalDmg>5__13].Model.OnDeathAddedStats != null && <effectTargets>5__17[<totalDmg>5__13].Model.OnDeathAddedStats.Length != 0)
	IL_65c9: ldarg.0
	IL_65ca: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_65cf: ldarg.0
	IL_65d0: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_65d5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_65da: ldfld class Enemy InGameEnemy::Model
	IL_65df: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
	IL_65e4: brfalse IL_675c

	IL_65e9: ldarg.0
	IL_65ea: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_65ef: ldarg.0
	IL_65f0: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_65f5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_65fa: ldfld class Enemy InGameEnemy::Model
	IL_65ff: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
	IL_6604: ldlen
	IL_6605: brfalse IL_675c

	// 				for (int j = 0; j < <effectTargets>5__17[<totalDmg>5__13].Model.OnDeathAddedStats.Length; j++)
	IL_660a: ldc.i4.0
	IL_660b: stloc.s 42
	// 					for (int k = 0; k < gamePlayer.Stats.Specials.Count; k++)
	IL_660d: br IL_6738
	// loop start (head: IL_6738)
		IL_6612: ldc.i4.0
		IL_6613: stloc.s 43
		// 						if (gamePlayer.Stats.Specials[k].Model == <effectTargets>5__17[<totalDmg>5__13].Model.OnDeathAddedStats[j].Stat)
		IL_6615: br IL_671b
		// loop start (head: IL_671b)
			IL_661a: ldloc.1
			IL_661b: ldfld class PlayerStats GamePlayer::Stats
			IL_6620: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_6625: ldloc.s 43
			IL_6627: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_662c: ldfld class SpecialStat InGameSpecialStat::Model
			IL_6631: ldarg.0
			IL_6632: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
			IL_6637: ldarg.0
			IL_6638: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
			IL_663d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
			IL_6642: ldfld class Enemy InGameEnemy::Model
			IL_6647: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
			IL_664c: ldloc.s 42
			IL_664e: ldelem.ref
			IL_664f: ldfld class SpecialStat SpecialStatEffect::Stat
			IL_6654: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_6659: brfalse IL_6715

			// 							gamePlayer.Stats.Specials[k].ChangeValue(<effectTargets>5__17[<totalDmg>5__13].Model.OnDeathAddedStats[j].Effect);
			IL_665e: ldloc.1
			IL_665f: ldfld class PlayerStats GamePlayer::Stats
			IL_6664: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_6669: ldloc.s 43
			IL_666b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_6670: ldarg.0
			IL_6671: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
			IL_6676: ldarg.0
			IL_6677: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
			IL_667c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
			IL_6681: ldfld class Enemy InGameEnemy::Model
			IL_6686: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
			IL_668b: ldloc.s 42
			IL_668d: ldelem.ref
			IL_668e: ldfld int32 SpecialStatEffect::Effect
			IL_6693: callvirt instance void InGameSpecialStat::ChangeValue(int32)
			// 							gamePlayer.StartCoroutine(gamePlayer.PlaySpecialStatChangeFeedback(<effectTargets>5__17[<totalDmg>5__13].Model.OnDeathAddedStats[j].Effect, positive: true, gamePlayer.Stats.Specials[k], <effectTargets>5__17[<totalDmg>5__13].transform.position - Vector3.up * gamePlayer.spaceBetweenXPandStats * (j + 1)));
			IL_6698: ldloc.1
			IL_6699: ldloc.1
			IL_669a: ldarg.0
			IL_669b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
			IL_66a0: ldarg.0
			IL_66a1: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
			IL_66a6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
			IL_66ab: ldfld class Enemy InGameEnemy::Model
			IL_66b0: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
			IL_66b5: ldloc.s 42
			IL_66b7: ldelem.ref
			IL_66b8: ldfld int32 SpecialStatEffect::Effect
			IL_66bd: ldc.i4.1
			IL_66be: ldloc.1
			IL_66bf: ldfld class PlayerStats GamePlayer::Stats
			IL_66c4: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_66c9: ldloc.s 43
			IL_66cb: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_66d0: ldarg.0
			IL_66d1: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
			IL_66d6: ldarg.0
			IL_66d7: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
			IL_66dc: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
			IL_66e1: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
			IL_66e6: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
			IL_66eb: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_up()
			IL_66f0: ldloc.1
			IL_66f1: ldfld float32 GamePlayer::spaceBetweenXPandStats
			IL_66f6: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Multiply(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
			IL_66fb: ldloc.s 42
			IL_66fd: ldc.i4.1
			IL_66fe: add
			IL_66ff: conv.r4
			IL_6700: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Multiply(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
			IL_6705: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
			IL_670a: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlaySpecialStatChangeFeedback(int32, bool, class InGameSpecialStat, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
			IL_670f: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
			IL_6714: pop

			// 					for (int k = 0; k < gamePlayer.Stats.Specials.Count; k++)
			IL_6715: ldloc.s 43
			IL_6717: ldc.i4.1
			IL_6718: add
			IL_6719: stloc.s 43

			// 					for (int k = 0; k < gamePlayer.Stats.Specials.Count; k++)
			IL_671b: ldloc.s 43
			IL_671d: ldloc.1
			IL_671e: ldfld class PlayerStats GamePlayer::Stats
			IL_6723: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_6728: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
			IL_672d: blt IL_661a
		// end loop

		// 				for (int j = 0; j < <effectTargets>5__17[<totalDmg>5__13].Model.OnDeathAddedStats.Length; j++)
		IL_6732: ldloc.s 42
		IL_6734: ldc.i4.1
		IL_6735: add
		IL_6736: stloc.s 42

		// 				for (int j = 0; j < <effectTargets>5__17[<totalDmg>5__13].Model.OnDeathAddedStats.Length; j++)
		IL_6738: ldloc.s 42
		IL_673a: ldarg.0
		IL_673b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
		IL_6740: ldarg.0
		IL_6741: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
		IL_6746: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
		IL_674b: ldfld class Enemy InGameEnemy::Model
		IL_6750: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
		IL_6755: ldlen
		IL_6756: conv.i4
		IL_6757: blt IL_6612
	// end loop

	// 			<effectTargets>5__17[<totalDmg>5__13].OnDeathHiddenVarEffects();
	IL_675c: ldarg.0
	IL_675d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_6762: ldarg.0
	IL_6763: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6768: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_676d: callvirt instance void InGameEnemy::OnDeathHiddenVarEffects()
	// 			<effectTargets>5__17[<totalDmg>5__13].OnDeathAchievementUnlocks();
	IL_6772: ldarg.0
	IL_6773: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_6778: ldarg.0
	IL_6779: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_677e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6783: callvirt instance void InGameEnemy::OnDeathAchievementUnlocks()
	// 			if (!<effectTargets>5__17[<totalDmg>5__13].HasGivenXP && gamePlayer.EnemiesGiveXP)
	IL_6788: ldarg.0
	IL_6789: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_678e: ldarg.0
	IL_678f: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6794: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6799: ldfld bool InGameEnemy::HasGivenXP
	IL_679e: brtrue IL_68d4

	IL_67a3: ldloc.1
	IL_67a4: ldfld bool GamePlayer::EnemiesGiveXP
	IL_67a9: brfalse IL_68d4

	// 				<effectTargets>5__17[<totalDmg>5__13].HasGivenXP = true;
	IL_67ae: ldarg.0
	IL_67af: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_67b4: ldarg.0
	IL_67b5: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_67ba: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_67bf: ldc.i4.1
	IL_67c0: stfld bool InGameEnemy::HasGivenXP
	// 				if (gamePlayer.CurrentRoom.CurrentEnemies.Count == 1 || gamePlayer.WillLevelUp(<effectTargets>5__17[<totalDmg>5__13].Model.ExperienceGained))
	IL_67c5: ldloc.1
	IL_67c6: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_67cb: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_67d0: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_67d5: ldc.i4.1
	IL_67d6: beq.s IL_67fe

	IL_67d8: ldloc.1
	IL_67d9: ldarg.0
	IL_67da: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_67df: ldarg.0
	IL_67e0: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_67e5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_67ea: ldfld class Enemy InGameEnemy::Model
	IL_67ef: ldfld int32 Enemy::ExperienceGained
	IL_67f4: call instance bool GamePlayer::WillLevelUp(int32)
	IL_67f9: brfalse IL_6891

	// 					<effectTargets>5__17[<totalDmg>5__13].Graphics.StartCoroutine(<effectTargets>5__17[<totalDmg>5__13].Graphics.Die(gore: true));
	IL_67fe: ldarg.0
	IL_67ff: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_6804: ldarg.0
	IL_6805: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_680a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_680f: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_6814: ldarg.0
	IL_6815: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_681a: ldarg.0
	IL_681b: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6820: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6825: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_682a: ldc.i4.1
	IL_682b: callvirt instance class [netstandard]System.Collections.IEnumerator EnemyGraphics::Die(bool)
	IL_6830: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_6835: pop
	// 					<>2__current = gamePlayer.StartCoroutine(gamePlayer.GetXP(<effectTargets>5__17[<totalDmg>5__13].Model.ExperienceGained, <effectTargets>5__17[<totalDmg>5__13].transform.position));
	IL_6836: ldarg.0
	IL_6837: ldloc.1
	IL_6838: ldloc.1
	IL_6839: ldarg.0
	IL_683a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_683f: ldarg.0
	IL_6840: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6845: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_684a: ldfld class Enemy InGameEnemy::Model
	IL_684f: ldfld int32 Enemy::ExperienceGained
	IL_6854: ldarg.0
	IL_6855: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_685a: ldarg.0
	IL_685b: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6860: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6865: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_686a: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_686f: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::GetXP(int32, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_6874: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_6879: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 					<>1__state = 58;
	IL_687e: ldarg.0
	IL_687f: ldc.i4.s 58
	IL_6881: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 					return true;
	IL_6886: ldc.i4.1
	IL_6887: ret

	// 		<>1__state = -1;
	IL_6888: ldarg.0
	IL_6889: ldc.i4.m1
	IL_688a: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_68d4;
	IL_688f: br.s IL_68d4

	// 				gamePlayer.StartCoroutine(gamePlayer.GetXP(<effectTargets>5__17[<totalDmg>5__13].Model.ExperienceGained, <effectTargets>5__17[<totalDmg>5__13].transform.position));
	IL_6891: ldloc.1
	IL_6892: ldloc.1
	IL_6893: ldarg.0
	IL_6894: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_6899: ldarg.0
	IL_689a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_689f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_68a4: ldfld class Enemy InGameEnemy::Model
	IL_68a9: ldfld int32 Enemy::ExperienceGained
	IL_68ae: ldarg.0
	IL_68af: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_68b4: ldarg.0
	IL_68b5: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_68ba: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_68bf: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_68c4: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_68c9: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::GetXP(int32, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_68ce: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_68d3: pop

	// 		if (!<effectTargets>5__17[<totalDmg>5__13].HasGivenGold)
	IL_68d4: ldarg.0
	IL_68d5: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_68da: ldarg.0
	IL_68db: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_68e0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_68e5: ldfld bool InGameEnemy::HasGivenGold
	IL_68ea: brtrue IL_69f2

	// 			<effectTargets>5__17[<totalDmg>5__13].HasGivenGold = true;
	IL_68ef: ldarg.0
	IL_68f0: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_68f5: ldarg.0
	IL_68f6: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_68fb: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6900: ldc.i4.1
	IL_6901: stfld bool InGameEnemy::HasGivenGold
	// 			if (gamePlayer.CurrentRoom.CurrentEnemies.Count == 1)
	IL_6906: ldloc.1
	IL_6907: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_690c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_6911: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_6916: ldc.i4.1
	IL_6917: bne.un IL_69af

	// 				<effectTargets>5__17[<totalDmg>5__13].Graphics.StartCoroutine(<effectTargets>5__17[<totalDmg>5__13].Graphics.Die(gore: true));
	IL_691c: ldarg.0
	IL_691d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_6922: ldarg.0
	IL_6923: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6928: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_692d: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_6932: ldarg.0
	IL_6933: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_6938: ldarg.0
	IL_6939: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_693e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6943: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_6948: ldc.i4.1
	IL_6949: callvirt instance class [netstandard]System.Collections.IEnumerator EnemyGraphics::Die(bool)
	IL_694e: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_6953: pop
	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.GetGold(<effectTargets>5__17[<totalDmg>5__13].Model.GoldAmt, <effectTargets>5__17[<totalDmg>5__13].transform.position));
	IL_6954: ldarg.0
	IL_6955: ldloc.1
	IL_6956: ldloc.1
	IL_6957: ldarg.0
	IL_6958: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_695d: ldarg.0
	IL_695e: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6963: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6968: ldfld class Enemy InGameEnemy::Model
	IL_696d: callvirt instance int32 Enemy::get_GoldAmt()
	IL_6972: ldarg.0
	IL_6973: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_6978: ldarg.0
	IL_6979: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_697e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6983: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_6988: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_698d: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::GetGold(int32, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_6992: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_6997: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 59;
	IL_699c: ldarg.0
	IL_699d: ldc.i4.s 59
	IL_699f: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_69a4: ldc.i4.1
	IL_69a5: ret

	// 		<>1__state = -1;
	IL_69a6: ldarg.0
	IL_69a7: ldc.i4.m1
	IL_69a8: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_69f2;
	IL_69ad: br.s IL_69f2

	// 			gamePlayer.StartCoroutine(gamePlayer.GetGold(<effectTargets>5__17[<totalDmg>5__13].Model.GoldAmt, <effectTargets>5__17[<totalDmg>5__13].transform.position));
	IL_69af: ldloc.1
	IL_69b0: ldloc.1
	IL_69b1: ldarg.0
	IL_69b2: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_69b7: ldarg.0
	IL_69b8: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_69bd: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_69c2: ldfld class Enemy InGameEnemy::Model
	IL_69c7: callvirt instance int32 Enemy::get_GoldAmt()
	IL_69cc: ldarg.0
	IL_69cd: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_69d2: ldarg.0
	IL_69d3: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_69d8: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_69dd: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_69e2: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_69e7: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::GetGold(int32, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_69ec: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_69f1: pop

	// 		flag = true;
	IL_69f2: ldc.i4.1
	IL_69f3: stloc.s 39
	// 		gamePlayer.CurrentRoom.CurrentEnemies.Remove(<effectTargets>5__17[<totalDmg>5__13]);
	IL_69f5: ldloc.1
	IL_69f6: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_69fb: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_6a00: ldarg.0
	IL_6a01: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_6a06: ldarg.0
	IL_6a07: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6a0c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6a11: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Remove(!0)
	IL_6a16: pop
	// 		if ((bool)<effectTargets>5__17[<totalDmg>5__13])
	IL_6a17: ldarg.0
	IL_6a18: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_6a1d: ldarg.0
	IL_6a1e: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6a23: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6a28: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_6a2d: brfalse.s IL_6a61

	// 			<effectTargets>5__17[<totalDmg>5__13].Killed = true;
	IL_6a2f: ldarg.0
	IL_6a30: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_6a35: ldarg.0
	IL_6a36: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6a3b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6a40: ldc.i4.1
	IL_6a41: callvirt instance void InGameEnemy::set_Killed(bool)
	// 			Object.Destroy(<effectTargets>5__17[<totalDmg>5__13].gameObject);
	IL_6a46: ldarg.0
	IL_6a47: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_6a4c: ldarg.0
	IL_6a4d: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6a52: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6a57: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_6a5c: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

	// 		gamePlayer.UpdateEnemySupports();
	IL_6a61: ldloc.1
	IL_6a62: call instance void GamePlayer::UpdateEnemySupports()

	// 		<totalDmg>5__13++;
	IL_6a67: ldarg.0
	IL_6a68: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6a6d: stloc.s 10
	// 		if (<totalDmg>5__13 < <effectTargets>5__17.Count)
	IL_6a6f: ldarg.0
	IL_6a70: ldloc.s 10
	IL_6a72: ldc.i4.1
	IL_6a73: add
	IL_6a74: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'

	IL_6a79: ldarg.0
	IL_6a7a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6a7f: ldarg.0
	IL_6a80: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'
	IL_6a85: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_6a8a: blt IL_64fe

	// 		if (flag)
	IL_6a8f: ldloc.s 39
	IL_6a91: brfalse IL_6b73

	// 			<totalDmg>5__13 = 0;
	IL_6a96: ldarg.0
	IL_6a97: ldc.i4.0
	IL_6a98: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	// 			goto IL_6b58;
	IL_6a9d: br IL_6b58

	// 			if (<totalDmg>5__13 == gamePlayer.CurrentRoom.CurrentEnemies.Count - 1)
	IL_6aa2: ldarg.0
	IL_6aa3: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6aa8: ldloc.1
	IL_6aa9: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_6aae: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_6ab3: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_6ab8: ldc.i4.1
	IL_6ab9: sub
	IL_6aba: bne.un.s IL_6b0d

	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.CurrentRoom.CurrentEnemies[<totalDmg>5__13].gameObject, gamePlayer.CalculateEnemyPos(<totalDmg>5__13), gamePlayer.CardTravellingTime));
	IL_6abc: ldarg.0
	IL_6abd: ldloc.1
	IL_6abe: ldloc.1
	IL_6abf: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_6ac4: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_6ac9: ldarg.0
	IL_6aca: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6acf: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6ad4: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_6ad9: ldloc.1
	IL_6ada: ldarg.0
	IL_6adb: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6ae0: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_6ae5: ldloc.1
	IL_6ae6: ldfld float32 GamePlayer::CardTravellingTime
	IL_6aeb: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_6af0: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_6af5: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 60;
	IL_6afa: ldarg.0
	IL_6afb: ldc.i4.s 60
	IL_6afd: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_6b02: ldc.i4.1
	IL_6b03: ret

	// 		<>1__state = -1;
	IL_6b04: ldarg.0
	IL_6b05: ldc.i4.m1
	IL_6b06: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_6b46;
	IL_6b0b: br.s IL_6b46

	// 			gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.CurrentRoom.CurrentEnemies[<totalDmg>5__13].gameObject, gamePlayer.CalculateEnemyPos(<totalDmg>5__13), gamePlayer.CardTravellingTime));
	IL_6b0d: ldloc.1
	IL_6b0e: ldloc.1
	IL_6b0f: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_6b14: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_6b19: ldarg.0
	IL_6b1a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6b1f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6b24: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_6b29: ldloc.1
	IL_6b2a: ldarg.0
	IL_6b2b: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6b30: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_6b35: ldloc.1
	IL_6b36: ldfld float32 GamePlayer::CardTravellingTime
	IL_6b3b: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_6b40: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_6b45: pop

	// 		<totalDmg>5__13++;
	IL_6b46: ldarg.0
	IL_6b47: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6b4c: stloc.s 10
	// 		if (<totalDmg>5__13 < gamePlayer.CurrentRoom.CurrentEnemies.Count)
	IL_6b4e: ldarg.0
	IL_6b4f: ldloc.s 10
	IL_6b51: ldc.i4.1
	IL_6b52: add
	IL_6b53: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'

	IL_6b58: ldarg.0
	IL_6b59: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6b5e: ldloc.1
	IL_6b5f: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_6b64: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_6b69: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_6b6e: blt IL_6aa2

	// 		if (enemy.Model.Specials[specialIndex].Summons.Length != 0)
	IL_6b73: ldarg.0
	IL_6b74: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_6b79: ldfld class Enemy InGameEnemy::Model
	IL_6b7e: ldfld class EnemySpecial[] Enemy::Specials
	IL_6b83: ldarg.0
	IL_6b84: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_6b89: ldelem.ref
	IL_6b8a: ldfld class Enemy[] EnemySpecial::Summons
	IL_6b8f: ldlen
	IL_6b90: brfalse IL_8c47

	// 			if (enemy.Model.Specials[specialIndex].Transformation && (enemy.Model.Specials[specialIndex].SelfDestruct || enemy.Model.Specials[specialIndex].Trigger == SpecialTriggerings.OnDeath))
	IL_6b95: ldarg.0
	IL_6b96: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_6b9b: ldfld class Enemy InGameEnemy::Model
	IL_6ba0: ldfld class EnemySpecial[] Enemy::Specials
	IL_6ba5: ldarg.0
	IL_6ba6: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_6bab: ldelem.ref
	IL_6bac: ldfld bool EnemySpecial::Transformation
	IL_6bb1: brfalse IL_6c9b

	IL_6bb6: ldarg.0
	IL_6bb7: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_6bbc: ldfld class Enemy InGameEnemy::Model
	IL_6bc1: ldfld class EnemySpecial[] Enemy::Specials
	IL_6bc6: ldarg.0
	IL_6bc7: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_6bcc: ldelem.ref
	IL_6bcd: ldfld bool EnemySpecial::SelfDestruct
	IL_6bd2: brtrue.s IL_6bf5

	// 				enemy.GoreyDeath = !enemy.Model.Specials[specialIndex].NoBlood;
	IL_6bd4: ldarg.0
	IL_6bd5: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_6bda: ldfld class Enemy InGameEnemy::Model
	IL_6bdf: ldfld class EnemySpecial[] Enemy::Specials
	IL_6be4: ldarg.0
	IL_6be5: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_6bea: ldelem.ref
	IL_6beb: ldfld valuetype SpecialTriggerings EnemySpecial::Trigger
	IL_6bf0: brtrue IL_6c9b

	IL_6bf5: ldarg.0
	IL_6bf6: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_6bfb: ldarg.0
	IL_6bfc: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_6c01: ldfld class Enemy InGameEnemy::Model
	IL_6c06: ldfld class EnemySpecial[] Enemy::Specials
	IL_6c0b: ldarg.0
	IL_6c0c: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_6c11: ldelem.ref
	IL_6c12: ldfld bool EnemySpecial::NoBlood
	IL_6c17: ldc.i4.0
	IL_6c18: ceq
	IL_6c1a: stfld bool InGameEnemy::GoreyDeath
	// 				if ((bool)enemy.Graphics && !enemy.Graphics.Dying)
	IL_6c1f: ldarg.0
	IL_6c20: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_6c25: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_6c2a: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_6c2f: brfalse.s IL_6c9b

	IL_6c31: ldarg.0
	IL_6c32: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_6c37: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_6c3c: ldfld bool EnemyGraphics::Dying
	IL_6c41: brtrue.s IL_6c9b

	// 					enemy.Graphics.transform.SetParent(null);
	IL_6c43: ldarg.0
	IL_6c44: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_6c49: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_6c4e: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_6c53: ldnull
	IL_6c54: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::SetParent(class [UnityEngine.CoreModule]UnityEngine.Transform)
	// 					<>2__current = enemy.Graphics.StartCoroutine(enemy.Graphics.Die(enemy.GoreyDeath));
	IL_6c59: ldarg.0
	IL_6c5a: ldarg.0
	IL_6c5b: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_6c60: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_6c65: ldarg.0
	IL_6c66: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_6c6b: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_6c70: ldarg.0
	IL_6c71: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_6c76: ldfld bool InGameEnemy::GoreyDeath
	IL_6c7b: callvirt instance class [netstandard]System.Collections.IEnumerator EnemyGraphics::Die(bool)
	IL_6c80: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_6c85: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 					<>1__state = 61;
	IL_6c8a: ldarg.0
	IL_6c8b: ldc.i4.s 61
	IL_6c8d: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 					return true;
	IL_6c92: ldc.i4.1
	IL_6c93: ret

	// 		<>1__state = -1;
	IL_6c94: ldarg.0
	IL_6c95: ldc.i4.m1
	IL_6c96: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'

	// 		<enemiesToSummon>5__18 = new List<Enemy>();
	IL_6c9b: ldarg.0
	IL_6c9c: newobj instance void class [netstandard]System.Collections.Generic.List`1<class Enemy>::.ctor()
	IL_6ca1: stfld class [netstandard]System.Collections.Generic.List`1<class Enemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemiesToSummon>5__18'
	// 		<enemiesToSummon>5__18.AddRange(enemy.Model.Specials[specialIndex].Summons);
	IL_6ca6: ldarg.0
	IL_6ca7: ldfld class [netstandard]System.Collections.Generic.List`1<class Enemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemiesToSummon>5__18'
	IL_6cac: ldarg.0
	IL_6cad: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_6cb2: ldfld class Enemy InGameEnemy::Model
	IL_6cb7: ldfld class EnemySpecial[] Enemy::Specials
	IL_6cbc: ldarg.0
	IL_6cbd: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_6cc2: ldelem.ref
	IL_6cc3: ldfld class Enemy[] EnemySpecial::Summons
	IL_6cc8: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class Enemy>::AddRange(class [netstandard]System.Collections.Generic.IEnumerable`1<!0>)
	// 		if (enemy.Model.Specials[specialIndex].SummonRandomOrder)
	IL_6ccd: ldarg.0
	IL_6cce: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_6cd3: ldfld class Enemy InGameEnemy::Model
	IL_6cd8: ldfld class EnemySpecial[] Enemy::Specials
	IL_6cdd: ldarg.0
	IL_6cde: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_6ce3: ldelem.ref
	IL_6ce4: ldfld bool EnemySpecial::SummonRandomOrder
	IL_6ce9: brfalse IL_6d76

	// 			List<Enemy> list = new List<Enemy>();
	IL_6cee: newobj instance void class [netstandard]System.Collections.Generic.List`1<class Enemy>::.ctor()
	IL_6cf3: stloc.s 44
	// 			int index = Random.Range(0, <enemiesToSummon>5__18.Count);
	IL_6cf5: ldc.i4.0
	IL_6cf6: ldarg.0
	IL_6cf7: ldfld class [netstandard]System.Collections.Generic.List`1<class Enemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemiesToSummon>5__18'
	IL_6cfc: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class Enemy>::get_Count()
	IL_6d01: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
	IL_6d06: stloc.s 45
	// 			for (int num6 = 0; num6 < enemy.Model.Specials[specialIndex].Summons.Length; num6++)
	IL_6d08: ldc.i4.0
	IL_6d09: stloc.s 46
	// 				list.Add(<enemiesToSummon>5__18[index]);
	IL_6d0b: br.s IL_6d47
	// loop start (head: IL_6d47)
		IL_6d0d: ldloc.s 44
		IL_6d0f: ldarg.0
		IL_6d10: ldfld class [netstandard]System.Collections.Generic.List`1<class Enemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemiesToSummon>5__18'
		IL_6d15: ldloc.s 45
		IL_6d17: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class Enemy>::get_Item(int32)
		IL_6d1c: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class Enemy>::Add(!0)
		// 				<enemiesToSummon>5__18.RemoveAt(index);
		IL_6d21: ldarg.0
		IL_6d22: ldfld class [netstandard]System.Collections.Generic.List`1<class Enemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemiesToSummon>5__18'
		IL_6d27: ldloc.s 45
		IL_6d29: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class Enemy>::RemoveAt(int32)
		// 				index = Random.Range(0, <enemiesToSummon>5__18.Count);
		IL_6d2e: ldc.i4.0
		IL_6d2f: ldarg.0
		IL_6d30: ldfld class [netstandard]System.Collections.Generic.List`1<class Enemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemiesToSummon>5__18'
		IL_6d35: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class Enemy>::get_Count()
		IL_6d3a: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
		IL_6d3f: stloc.s 45
		// 			for (int num6 = 0; num6 < enemy.Model.Specials[specialIndex].Summons.Length; num6++)
		IL_6d41: ldloc.s 46
		IL_6d43: ldc.i4.1
		IL_6d44: add
		IL_6d45: stloc.s 46

		// 			for (int num6 = 0; num6 < enemy.Model.Specials[specialIndex].Summons.Length; num6++)
		IL_6d47: ldloc.s 46
		IL_6d49: ldarg.0
		IL_6d4a: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_6d4f: ldfld class Enemy InGameEnemy::Model
		IL_6d54: ldfld class EnemySpecial[] Enemy::Specials
		IL_6d59: ldarg.0
		IL_6d5a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
		IL_6d5f: ldelem.ref
		IL_6d60: ldfld class Enemy[] EnemySpecial::Summons
		IL_6d65: ldlen
		IL_6d66: conv.i4
		IL_6d67: blt.s IL_6d0d
	// end loop

	// 			<enemiesToSummon>5__18.AddRange(list);
	IL_6d69: ldarg.0
	IL_6d6a: ldfld class [netstandard]System.Collections.Generic.List`1<class Enemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemiesToSummon>5__18'
	IL_6d6f: ldloc.s 44
	IL_6d71: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class Enemy>::AddRange(class [netstandard]System.Collections.Generic.IEnumerable`1<!0>)

	// 		<reposition>5__15 = false;
	IL_6d76: ldarg.0
	IL_6d77: ldc.i4.0
	IL_6d78: stfld bool GamePlayer/'<ActivateEnemySpecial>d__204'::'<reposition>5__15'
	// 		if (enemy.Model.Specials[specialIndex].RandomizedSummon <= 0 || enemy.Model.Specials[specialIndex].SummonRandomOrder)
	IL_6d7d: ldarg.0
	IL_6d7e: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_6d83: ldfld class Enemy InGameEnemy::Model
	IL_6d88: ldfld class EnemySpecial[] Enemy::Specials
	IL_6d8d: ldarg.0
	IL_6d8e: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_6d93: ldelem.ref
	IL_6d94: ldfld int32 EnemySpecial::RandomizedSummon
	IL_6d99: ldc.i4.0
	IL_6d9a: ble.s IL_6dbd

	IL_6d9c: ldarg.0
	IL_6d9d: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_6da2: ldfld class Enemy InGameEnemy::Model
	IL_6da7: ldfld class EnemySpecial[] Enemy::Specials
	IL_6dac: ldarg.0
	IL_6dad: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_6db2: ldelem.ref
	IL_6db3: ldfld bool EnemySpecial::SummonRandomOrder
	IL_6db8: brfalse IL_7cda

	// 			<totalDmg>5__13 = 0;
	IL_6dbd: ldarg.0
	IL_6dbe: ldc.i4.0
	IL_6dbf: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	// 			goto IL_7cbf;
	IL_6dc4: br IL_7cbf

	// 		if (<totalDmg>5__13 < <enemiesToSummon>5__18.Count && gamePlayer.CanSummon((enemy.Model.Specials[specialIndex].SelfDestruct || enemy.Model.Specials[specialIndex].Trigger == SpecialTriggerings.OnDeath) && gamePlayer.CurrentRoom.CurrentEnemies.Contains(enemy), enemy.Model.Specials[specialIndex].ForceSummon, <enemyIndex>5__5))
	IL_6dc9: ldloc.1
	IL_6dca: ldarg.0
	IL_6dcb: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_6dd0: ldfld class Enemy InGameEnemy::Model
	IL_6dd5: ldfld class EnemySpecial[] Enemy::Specials
	IL_6dda: ldarg.0
	IL_6ddb: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_6de0: ldelem.ref
	IL_6de1: ldfld bool EnemySpecial::SelfDestruct
	IL_6de6: brtrue.s IL_6e06

	IL_6de8: ldarg.0
	IL_6de9: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_6dee: ldfld class Enemy InGameEnemy::Model
	IL_6df3: ldfld class EnemySpecial[] Enemy::Specials
	IL_6df8: ldarg.0
	IL_6df9: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_6dfe: ldelem.ref
	IL_6dff: ldfld valuetype SpecialTriggerings EnemySpecial::Trigger
	IL_6e04: brtrue.s IL_6e1e

	IL_6e06: ldloc.1
	IL_6e07: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_6e0c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_6e11: ldarg.0
	IL_6e12: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_6e17: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Contains(!0)
	IL_6e1c: br.s IL_6e1f

	IL_6e1e: ldc.i4.0

	IL_6e1f: ldarg.0
	IL_6e20: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_6e25: ldfld class Enemy InGameEnemy::Model
	IL_6e2a: ldfld class EnemySpecial[] Enemy::Specials
	IL_6e2f: ldarg.0
	IL_6e30: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_6e35: ldelem.ref
	IL_6e36: ldfld bool EnemySpecial::ForceSummon
	IL_6e3b: ldarg.0
	IL_6e3c: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_6e41: call instance bool GamePlayer::CanSummon(bool, bool, int32)
	IL_6e46: brfalse IL_8c3a

	// 			if ((bool)<enemiesToSummon>5__18[<totalDmg>5__13])
	IL_6e4b: ldarg.0
	IL_6e4c: ldfld class [netstandard]System.Collections.Generic.List`1<class Enemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemiesToSummon>5__18'
	IL_6e51: ldarg.0
	IL_6e52: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6e57: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class Enemy>::get_Item(int32)
	IL_6e5c: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_6e61: brfalse IL_7cad

	// 				<reposition>5__15 = <enemyIndex>5__5 < gamePlayer.CurrentRoom.CurrentEnemies.Count / 2;
	IL_6e66: ldarg.0
	IL_6e67: ldarg.0
	IL_6e68: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_6e6d: ldloc.1
	IL_6e6e: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_6e73: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_6e78: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_6e7d: ldc.i4.2
	IL_6e7e: div
	IL_6e7f: clt
	IL_6e81: stfld bool GamePlayer/'<ActivateEnemySpecial>d__204'::'<reposition>5__15'
	// 				if (gamePlayer.enemyToKill != -1)
	IL_6e86: ldloc.1
	IL_6e87: ldfld int32 GamePlayer::enemyToKill
	IL_6e8c: ldc.i4.m1
	IL_6e8d: beq IL_6f7b

	// 					<e>5__19 = gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.enemyToKill];
	IL_6e92: ldarg.0
	IL_6e93: ldloc.1
	IL_6e94: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_6e99: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_6e9e: ldloc.1
	IL_6e9f: ldfld int32 GamePlayer::enemyToKill
	IL_6ea4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6ea9: stfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::'<e>5__19'
	// 					if (gamePlayer.enemyToKill <= <enemyIndex>5__5 && <enemyIndex>5__5 > 0)
	IL_6eae: ldloc.1
	IL_6eaf: ldfld int32 GamePlayer::enemyToKill
	IL_6eb4: ldarg.0
	IL_6eb5: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_6eba: bgt.s IL_6ed7

	IL_6ebc: ldarg.0
	IL_6ebd: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_6ec2: ldc.i4.0
	IL_6ec3: ble.s IL_6ed7

	// 						<enemyIndex>5__5--;
	IL_6ec5: ldarg.0
	IL_6ec6: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_6ecb: stloc.s 10
	// 					<>2__current = gamePlayer.StartCoroutine(gamePlayer.ApplyOnDeathSpecials(<e>5__19));
	IL_6ecd: ldarg.0
	IL_6ece: ldloc.s 10
	IL_6ed0: ldc.i4.1
	IL_6ed1: sub
	IL_6ed2: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'

	IL_6ed7: ldarg.0
	IL_6ed8: ldloc.1
	IL_6ed9: ldloc.1
	IL_6eda: ldarg.0
	IL_6edb: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::'<e>5__19'
	IL_6ee0: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::ApplyOnDeathSpecials(class InGameEnemy)
	IL_6ee5: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_6eea: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 					<>1__state = 62;
	IL_6eef: ldarg.0
	IL_6ef0: ldc.i4.s 62
	IL_6ef2: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 					return true;
	IL_6ef7: ldc.i4.1
	IL_6ef8: ret

	// 		<>1__state = -1;
	IL_6ef9: ldarg.0
	IL_6efa: ldc.i4.m1
	IL_6efb: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		if ((bool)<e>5__19 && !<e>5__19.HasGivenXP && gamePlayer.EnemiesGiveXP)
	IL_6f00: ldarg.0
	IL_6f01: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::'<e>5__19'
	IL_6f06: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_6f0b: brfalse.s IL_6f2e

	IL_6f0d: ldarg.0
	IL_6f0e: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::'<e>5__19'
	IL_6f13: ldfld bool InGameEnemy::HasGivenXP
	IL_6f18: brtrue.s IL_6f2e

	// 			<e>5__19.HasGivenXP = true;
	IL_6f1a: ldloc.1
	IL_6f1b: ldfld bool GamePlayer::EnemiesGiveXP
	IL_6f20: brfalse.s IL_6f2e

	IL_6f22: ldarg.0
	IL_6f23: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::'<e>5__19'
	IL_6f28: ldc.i4.1
	IL_6f29: stfld bool InGameEnemy::HasGivenXP

	// 		gamePlayer.CurrentRoom.CurrentEnemies.Remove(<e>5__19);
	IL_6f2e: ldloc.1
	IL_6f2f: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_6f34: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_6f39: ldarg.0
	IL_6f3a: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::'<e>5__19'
	IL_6f3f: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Remove(!0)
	IL_6f44: pop
	// 		if ((bool)<e>5__19)
	IL_6f45: ldarg.0
	IL_6f46: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::'<e>5__19'
	IL_6f4b: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_6f50: brfalse.s IL_6f6e

	// 			<e>5__19.Killed = true;
	IL_6f52: ldarg.0
	IL_6f53: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::'<e>5__19'
	IL_6f58: ldc.i4.1
	IL_6f59: callvirt instance void InGameEnemy::set_Killed(bool)
	// 			Object.Destroy(<e>5__19.gameObject);
	IL_6f5e: ldarg.0
	IL_6f5f: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::'<e>5__19'
	IL_6f64: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_6f69: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

	// 		gamePlayer.UpdateEnemySupports();
	IL_6f6e: ldloc.1
	IL_6f6f: call instance void GamePlayer::UpdateEnemySupports()
	// 		<e>5__19 = null;
	IL_6f74: ldarg.0
	IL_6f75: ldnull
	IL_6f76: stfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::'<e>5__19'

	// 		if (!<reposition>5__15)
	IL_6f7b: ldarg.0
	IL_6f7c: ldfld bool GamePlayer/'<ActivateEnemySpecial>d__204'::'<reposition>5__15'
	IL_6f81: brtrue IL_758b

	// 			if (<enemyIndex>5__5 < gamePlayer.CurrentRoom.CurrentEnemies.Count)
	IL_6f86: ldarg.0
	IL_6f87: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_6f8c: ldloc.1
	IL_6f8d: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_6f92: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_6f97: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_6f9c: bge IL_7353

	// 				if ((bool)enemy)
	IL_6fa1: ldarg.0
	IL_6fa2: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_6fa7: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_6fac: brfalse IL_718d

	// 					gamePlayer.CurrentRoom.CurrentEnemies.Insert(<enemyIndex>5__5 + 1, <enemiesToSummon>5__18[<totalDmg>5__13].Spawn());
	IL_6fb1: ldloc.1
	IL_6fb2: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_6fb7: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_6fbc: ldarg.0
	IL_6fbd: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_6fc2: ldc.i4.1
	IL_6fc3: add
	IL_6fc4: ldarg.0
	IL_6fc5: ldfld class [netstandard]System.Collections.Generic.List`1<class Enemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemiesToSummon>5__18'
	IL_6fca: ldarg.0
	IL_6fcb: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_6fd0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class Enemy>::get_Item(int32)
	IL_6fd5: callvirt instance class InGameEnemy Enemy::Spawn()
	IL_6fda: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Insert(int32, !0)
	// 					gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5 + 1].transform.position = <enemyPos>5__4;
	IL_6fdf: ldloc.1
	IL_6fe0: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_6fe5: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_6fea: ldarg.0
	IL_6feb: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_6ff0: ldc.i4.1
	IL_6ff1: add
	IL_6ff2: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_6ff7: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_6ffc: ldarg.0
	IL_6ffd: ldfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyPos>5__4'
	IL_7002: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 					if (enemy.Model.Specials[specialIndex].SummonInheritStatus)
	IL_7007: ldarg.0
	IL_7008: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_700d: ldfld class Enemy InGameEnemy::Model
	IL_7012: ldfld class EnemySpecial[] Enemy::Specials
	IL_7017: ldarg.0
	IL_7018: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_701d: ldelem.ref
	IL_701e: ldfld bool EnemySpecial::SummonInheritStatus
	IL_7023: brfalse.s IL_706b

	// 						gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5 + 1].Unaware = <enemyUnaware>5__7;
	IL_7025: ldloc.1
	IL_7026: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_702b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7030: ldarg.0
	IL_7031: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_7036: ldc.i4.1
	IL_7037: add
	IL_7038: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_703d: ldarg.0
	IL_703e: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyUnaware>5__7'
	IL_7043: stfld int32 InGameEnemy::Unaware
	// 						gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5 + 1].RangeStunned = <enemyDistance>5__8;
	IL_7048: ldloc.1
	IL_7049: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_704e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7053: ldarg.0
	IL_7054: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_7059: ldc.i4.1
	IL_705a: add
	IL_705b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_7060: ldarg.0
	IL_7061: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyDistance>5__8'
	IL_7066: stfld int32 InGameEnemy::RangeStunned

	// 					gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5 + 1].RangeStunned += gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5 + 1].Model.StartsDistant;
	IL_706b: ldloc.1
	IL_706c: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7071: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7076: ldarg.0
	IL_7077: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_707c: ldc.i4.1
	IL_707d: add
	IL_707e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_7083: dup
	IL_7084: ldfld int32 InGameEnemy::RangeStunned
	IL_7089: ldloc.1
	IL_708a: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_708f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7094: ldarg.0
	IL_7095: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_709a: ldc.i4.1
	IL_709b: add
	IL_709c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_70a1: ldfld class Enemy InGameEnemy::Model
	IL_70a6: ldfld int32 Enemy::StartsDistant
	IL_70ab: add
	IL_70ac: stfld int32 InGameEnemy::RangeStunned
	// 					if (gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5 + 1].RangeStunned < 0)
	IL_70b1: ldloc.1
	IL_70b2: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_70b7: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_70bc: ldarg.0
	IL_70bd: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_70c2: ldc.i4.1
	IL_70c3: add
	IL_70c4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_70c9: ldfld int32 InGameEnemy::RangeStunned
	IL_70ce: ldc.i4.0
	IL_70cf: bge.s IL_70ef

	// 						gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5 + 1].RangeStunned = 0;
	IL_70d1: ldloc.1
	IL_70d2: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_70d7: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_70dc: ldarg.0
	IL_70dd: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_70e2: ldc.i4.1
	IL_70e3: add
	IL_70e4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_70e9: ldc.i4.0
	IL_70ea: stfld int32 InGameEnemy::RangeStunned

	// 					if (<attackingListEnemyIndex>5__6 != -1 && gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5 + 1].Model.SummonCharge)
	IL_70ef: ldarg.0
	IL_70f0: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<attackingListEnemyIndex>5__6'
	IL_70f5: ldc.i4.m1
	IL_70f6: beq IL_79a5

	IL_70fb: ldloc.1
	IL_70fc: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7101: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7106: ldarg.0
	IL_7107: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_710c: ldc.i4.1
	IL_710d: add
	IL_710e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_7113: ldfld class Enemy InGameEnemy::Model
	IL_7118: ldfld bool Enemy::SummonCharge
	IL_711d: brfalse IL_79a5

	// 						if (<attackingListEnemyIndex>5__6 < gamePlayer.currentEnemies.Count)
	IL_7122: ldarg.0
	IL_7123: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<attackingListEnemyIndex>5__6'
	IL_7128: ldloc.1
	IL_7129: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_712e: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_7133: bge.s IL_7165

	// 							gamePlayer.currentEnemies.Insert(<attackingListEnemyIndex>5__6 + 1, gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5 + 1]);
	IL_7135: ldloc.1
	IL_7136: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_713b: ldarg.0
	IL_713c: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<attackingListEnemyIndex>5__6'
	IL_7141: ldc.i4.1
	IL_7142: add
	IL_7143: ldloc.1
	IL_7144: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7149: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_714e: ldarg.0
	IL_714f: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_7154: ldc.i4.1
	IL_7155: add
	IL_7156: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_715b: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Insert(int32, !0)
	// 							gamePlayer.currentEnemies.Add(gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5 + 1]);
	IL_7160: br IL_79a5

	IL_7165: ldloc.1
	IL_7166: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_716b: ldloc.1
	IL_716c: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7171: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7176: ldarg.0
	IL_7177: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_717c: ldc.i4.1
	IL_717d: add
	IL_717e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_7183: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)
	// 					gamePlayer.CurrentRoom.CurrentEnemies.Insert(<enemyIndex>5__5, <enemiesToSummon>5__18[<totalDmg>5__13].Spawn());
	IL_7188: br IL_79a5

	IL_718d: ldloc.1
	IL_718e: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7193: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7198: ldarg.0
	IL_7199: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_719e: ldarg.0
	IL_719f: ldfld class [netstandard]System.Collections.Generic.List`1<class Enemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemiesToSummon>5__18'
	IL_71a4: ldarg.0
	IL_71a5: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_71aa: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class Enemy>::get_Item(int32)
	IL_71af: callvirt instance class InGameEnemy Enemy::Spawn()
	IL_71b4: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Insert(int32, !0)
	// 					gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].transform.position = <enemyPos>5__4;
	IL_71b9: ldloc.1
	IL_71ba: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_71bf: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_71c4: ldarg.0
	IL_71c5: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_71ca: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_71cf: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_71d4: ldarg.0
	IL_71d5: ldfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyPos>5__4'
	IL_71da: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 					if (enemy.Model.Specials[specialIndex].SummonInheritStatus)
	IL_71df: ldarg.0
	IL_71e0: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_71e5: ldfld class Enemy InGameEnemy::Model
	IL_71ea: ldfld class EnemySpecial[] Enemy::Specials
	IL_71ef: ldarg.0
	IL_71f0: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_71f5: ldelem.ref
	IL_71f6: ldfld bool EnemySpecial::SummonInheritStatus
	IL_71fb: brfalse.s IL_723f

	// 						gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].Unaware = <enemyUnaware>5__7;
	IL_71fd: ldloc.1
	IL_71fe: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7203: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7208: ldarg.0
	IL_7209: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_720e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_7213: ldarg.0
	IL_7214: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyUnaware>5__7'
	IL_7219: stfld int32 InGameEnemy::Unaware
	// 						gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].RangeStunned = <enemyDistance>5__8;
	IL_721e: ldloc.1
	IL_721f: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7224: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7229: ldarg.0
	IL_722a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_722f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_7234: ldarg.0
	IL_7235: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyDistance>5__8'
	IL_723a: stfld int32 InGameEnemy::RangeStunned

	// 					gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].RangeStunned += gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].Model.StartsDistant;
	IL_723f: ldloc.1
	IL_7240: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7245: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_724a: ldarg.0
	IL_724b: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_7250: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_7255: dup
	IL_7256: ldfld int32 InGameEnemy::RangeStunned
	IL_725b: ldloc.1
	IL_725c: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7261: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7266: ldarg.0
	IL_7267: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_726c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_7271: ldfld class Enemy InGameEnemy::Model
	IL_7276: ldfld int32 Enemy::StartsDistant
	IL_727b: add
	IL_727c: stfld int32 InGameEnemy::RangeStunned
	// 					if (gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].RangeStunned < 0)
	IL_7281: ldloc.1
	IL_7282: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7287: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_728c: ldarg.0
	IL_728d: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_7292: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_7297: ldfld int32 InGameEnemy::RangeStunned
	IL_729c: ldc.i4.0
	IL_729d: bge.s IL_72bb

	// 						gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].RangeStunned = 0;
	IL_729f: ldloc.1
	IL_72a0: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_72a5: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_72aa: ldarg.0
	IL_72ab: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_72b0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_72b5: ldc.i4.0
	IL_72b6: stfld int32 InGameEnemy::RangeStunned

	// 					if (<attackingListEnemyIndex>5__6 != -1 && gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].Model.SummonCharge)
	IL_72bb: ldarg.0
	IL_72bc: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<attackingListEnemyIndex>5__6'
	IL_72c1: ldc.i4.m1
	IL_72c2: beq IL_79a5

	IL_72c7: ldloc.1
	IL_72c8: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_72cd: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_72d2: ldarg.0
	IL_72d3: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_72d8: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_72dd: ldfld class Enemy InGameEnemy::Model
	IL_72e2: ldfld bool Enemy::SummonCharge
	IL_72e7: brfalse IL_79a5

	// 						if (<attackingListEnemyIndex>5__6 < gamePlayer.currentEnemies.Count)
	IL_72ec: ldarg.0
	IL_72ed: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<attackingListEnemyIndex>5__6'
	IL_72f2: ldloc.1
	IL_72f3: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_72f8: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_72fd: bge.s IL_732d

	// 							gamePlayer.currentEnemies.Insert(<attackingListEnemyIndex>5__6 + 1, gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5]);
	IL_72ff: ldloc.1
	IL_7300: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_7305: ldarg.0
	IL_7306: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<attackingListEnemyIndex>5__6'
	IL_730b: ldc.i4.1
	IL_730c: add
	IL_730d: ldloc.1
	IL_730e: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7313: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7318: ldarg.0
	IL_7319: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_731e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_7323: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Insert(int32, !0)
	// 							gamePlayer.currentEnemies.Add(gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5]);
	IL_7328: br IL_79a5

	IL_732d: ldloc.1
	IL_732e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_7333: ldloc.1
	IL_7334: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7339: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_733e: ldarg.0
	IL_733f: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_7344: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_7349: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)
	// 				gamePlayer.CurrentRoom.CurrentEnemies.Add(<enemiesToSummon>5__18[<totalDmg>5__13].Spawn());
	IL_734e: br IL_79a5

	IL_7353: ldloc.1
	IL_7354: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7359: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_735e: ldarg.0
	IL_735f: ldfld class [netstandard]System.Collections.Generic.List`1<class Enemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemiesToSummon>5__18'
	IL_7364: ldarg.0
	IL_7365: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_736a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class Enemy>::get_Item(int32)
	IL_736f: callvirt instance class InGameEnemy Enemy::Spawn()
	IL_7374: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)
	// 				gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].transform.position = <enemyPos>5__4;
	IL_7379: ldloc.1
	IL_737a: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_737f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7384: ldloc.1
	IL_7385: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_738a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_738f: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_7394: ldc.i4.1
	IL_7395: sub
	IL_7396: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_739b: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_73a0: ldarg.0
	IL_73a1: ldfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyPos>5__4'
	IL_73a6: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 				if (enemy.Model.Specials[specialIndex].SummonInheritStatus)
	IL_73ab: ldarg.0
	IL_73ac: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_73b1: ldfld class Enemy InGameEnemy::Model
	IL_73b6: ldfld class EnemySpecial[] Enemy::Specials
	IL_73bb: ldarg.0
	IL_73bc: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_73c1: ldelem.ref
	IL_73c2: ldfld bool EnemySpecial::SummonInheritStatus
	IL_73c7: brfalse.s IL_7423

	// 					gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].Unaware = <enemyUnaware>5__7;
	IL_73c9: ldloc.1
	IL_73ca: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_73cf: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_73d4: ldloc.1
	IL_73d5: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_73da: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_73df: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_73e4: ldc.i4.1
	IL_73e5: sub
	IL_73e6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_73eb: ldarg.0
	IL_73ec: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyUnaware>5__7'
	IL_73f1: stfld int32 InGameEnemy::Unaware
	// 					gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].RangeStunned = <enemyDistance>5__8;
	IL_73f6: ldloc.1
	IL_73f7: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_73fc: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7401: ldloc.1
	IL_7402: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7407: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_740c: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_7411: ldc.i4.1
	IL_7412: sub
	IL_7413: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_7418: ldarg.0
	IL_7419: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyDistance>5__8'
	IL_741e: stfld int32 InGameEnemy::RangeStunned

	// 				gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].RangeStunned += gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].Model.StartsDistant;
	IL_7423: ldloc.1
	IL_7424: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7429: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_742e: ldloc.1
	IL_742f: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7434: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7439: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_743e: ldc.i4.1
	IL_743f: sub
	IL_7440: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_7445: dup
	IL_7446: ldfld int32 InGameEnemy::RangeStunned
	IL_744b: ldloc.1
	IL_744c: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7451: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7456: ldloc.1
	IL_7457: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_745c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7461: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_7466: ldc.i4.1
	IL_7467: sub
	IL_7468: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_746d: ldfld class Enemy InGameEnemy::Model
	IL_7472: ldfld int32 Enemy::StartsDistant
	IL_7477: add
	IL_7478: stfld int32 InGameEnemy::RangeStunned
	// 				if (gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].RangeStunned < 0)
	IL_747d: ldloc.1
	IL_747e: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7483: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7488: ldloc.1
	IL_7489: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_748e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7493: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_7498: ldc.i4.1
	IL_7499: sub
	IL_749a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_749f: ldfld int32 InGameEnemy::RangeStunned
	IL_74a4: ldc.i4.0
	IL_74a5: bge.s IL_74cf

	// 					gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].RangeStunned = 0;
	IL_74a7: ldloc.1
	IL_74a8: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_74ad: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_74b2: ldloc.1
	IL_74b3: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_74b8: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_74bd: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_74c2: ldc.i4.1
	IL_74c3: sub
	IL_74c4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_74c9: ldc.i4.0
	IL_74ca: stfld int32 InGameEnemy::RangeStunned

	// 				if (<attackingListEnemyIndex>5__6 != -1 && gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].Model.SummonCharge)
	IL_74cf: ldarg.0
	IL_74d0: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<attackingListEnemyIndex>5__6'
	IL_74d5: ldc.i4.m1
	IL_74d6: beq IL_79a5

	IL_74db: ldloc.1
	IL_74dc: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_74e1: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_74e6: ldloc.1
	IL_74e7: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_74ec: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_74f1: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_74f6: ldc.i4.1
	IL_74f7: sub
	IL_74f8: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_74fd: ldfld class Enemy InGameEnemy::Model
	IL_7502: ldfld bool Enemy::SummonCharge
	IL_7507: brfalse IL_79a5

	// 					if (<attackingListEnemyIndex>5__6 < gamePlayer.currentEnemies.Count)
	IL_750c: ldarg.0
	IL_750d: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<attackingListEnemyIndex>5__6'
	IL_7512: ldloc.1
	IL_7513: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_7518: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_751d: bge.s IL_7559

	// 						gamePlayer.currentEnemies.Insert(<attackingListEnemyIndex>5__6 + 1, gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1]);
	IL_751f: ldloc.1
	IL_7520: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_7525: ldarg.0
	IL_7526: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<attackingListEnemyIndex>5__6'
	IL_752b: ldc.i4.1
	IL_752c: add
	IL_752d: ldloc.1
	IL_752e: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7533: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7538: ldloc.1
	IL_7539: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_753e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7543: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_7548: ldc.i4.1
	IL_7549: sub
	IL_754a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_754f: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Insert(int32, !0)
	// 						gamePlayer.currentEnemies.Add(gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1]);
	IL_7554: br IL_79a5

	IL_7559: ldloc.1
	IL_755a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_755f: ldloc.1
	IL_7560: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7565: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_756a: ldloc.1
	IL_756b: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7570: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7575: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_757a: ldc.i4.1
	IL_757b: sub
	IL_757c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_7581: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)
	// 		else if (<enemyIndex>5__5 <= gamePlayer.CurrentRoom.CurrentEnemies.Count)
	IL_7586: br IL_79a5

	IL_758b: ldarg.0
	IL_758c: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_7591: ldloc.1
	IL_7592: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7597: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_759c: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_75a1: bgt IL_7778

	// 			gamePlayer.CurrentRoom.CurrentEnemies.Insert(<enemyIndex>5__5, <enemiesToSummon>5__18[<totalDmg>5__13].Spawn());
	IL_75a6: ldloc.1
	IL_75a7: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_75ac: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_75b1: ldarg.0
	IL_75b2: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_75b7: ldarg.0
	IL_75b8: ldfld class [netstandard]System.Collections.Generic.List`1<class Enemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemiesToSummon>5__18'
	IL_75bd: ldarg.0
	IL_75be: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_75c3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class Enemy>::get_Item(int32)
	IL_75c8: callvirt instance class InGameEnemy Enemy::Spawn()
	IL_75cd: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Insert(int32, !0)
	// 			gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].transform.position = <enemyPos>5__4;
	IL_75d2: ldloc.1
	IL_75d3: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_75d8: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_75dd: ldarg.0
	IL_75de: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_75e3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_75e8: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_75ed: ldarg.0
	IL_75ee: ldfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyPos>5__4'
	IL_75f3: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 			if (enemy.Model.Specials[specialIndex].SummonInheritStatus)
	IL_75f8: ldarg.0
	IL_75f9: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_75fe: ldfld class Enemy InGameEnemy::Model
	IL_7603: ldfld class EnemySpecial[] Enemy::Specials
	IL_7608: ldarg.0
	IL_7609: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_760e: ldelem.ref
	IL_760f: ldfld bool EnemySpecial::SummonInheritStatus
	IL_7614: brfalse.s IL_7658

	// 				gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].Unaware = <enemyUnaware>5__7;
	IL_7616: ldloc.1
	IL_7617: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_761c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7621: ldarg.0
	IL_7622: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_7627: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_762c: ldarg.0
	IL_762d: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyUnaware>5__7'
	IL_7632: stfld int32 InGameEnemy::Unaware
	// 				gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].RangeStunned = <enemyDistance>5__8;
	IL_7637: ldloc.1
	IL_7638: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_763d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7642: ldarg.0
	IL_7643: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_7648: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_764d: ldarg.0
	IL_764e: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyDistance>5__8'
	IL_7653: stfld int32 InGameEnemy::RangeStunned

	// 			gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].RangeStunned += gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].Model.StartsDistant;
	IL_7658: ldloc.1
	IL_7659: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_765e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7663: ldarg.0
	IL_7664: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_7669: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_766e: dup
	IL_766f: ldfld int32 InGameEnemy::RangeStunned
	IL_7674: ldloc.1
	IL_7675: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_767a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_767f: ldarg.0
	IL_7680: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_7685: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_768a: ldfld class Enemy InGameEnemy::Model
	IL_768f: ldfld int32 Enemy::StartsDistant
	IL_7694: add
	IL_7695: stfld int32 InGameEnemy::RangeStunned
	// 			if (gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].RangeStunned < 0)
	IL_769a: ldloc.1
	IL_769b: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_76a0: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_76a5: ldarg.0
	IL_76a6: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_76ab: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_76b0: ldfld int32 InGameEnemy::RangeStunned
	IL_76b5: ldc.i4.0
	IL_76b6: bge.s IL_76d4

	// 				gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].RangeStunned = 0;
	IL_76b8: ldloc.1
	IL_76b9: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_76be: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_76c3: ldarg.0
	IL_76c4: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_76c9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_76ce: ldc.i4.0
	IL_76cf: stfld int32 InGameEnemy::RangeStunned

	// 			if (<attackingListEnemyIndex>5__6 != -1 && gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].Model.SummonCharge)
	IL_76d4: ldarg.0
	IL_76d5: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<attackingListEnemyIndex>5__6'
	IL_76da: ldc.i4.m1
	IL_76db: beq IL_7761

	IL_76e0: ldloc.1
	IL_76e1: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_76e6: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_76eb: ldarg.0
	IL_76ec: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_76f1: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_76f6: ldfld class Enemy InGameEnemy::Model
	IL_76fb: ldfld bool Enemy::SummonCharge
	IL_7700: brfalse.s IL_7761

	// 				if (<attackingListEnemyIndex>5__6 < gamePlayer.currentEnemies.Count)
	IL_7702: ldarg.0
	IL_7703: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<attackingListEnemyIndex>5__6'
	IL_7708: ldloc.1
	IL_7709: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_770e: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_7713: bge.s IL_7740

	// 					gamePlayer.currentEnemies.Insert(<attackingListEnemyIndex>5__6 + 1, gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5]);
	IL_7715: ldloc.1
	IL_7716: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_771b: ldarg.0
	IL_771c: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<attackingListEnemyIndex>5__6'
	IL_7721: ldc.i4.1
	IL_7722: add
	IL_7723: ldloc.1
	IL_7724: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7729: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_772e: ldarg.0
	IL_772f: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_7734: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_7739: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Insert(int32, !0)
	// 					gamePlayer.currentEnemies.Add(gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5]);
	IL_773e: br.s IL_7761

	IL_7740: ldloc.1
	IL_7741: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_7746: ldloc.1
	IL_7747: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_774c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7751: ldarg.0
	IL_7752: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_7757: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_775c: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)

	// 			<enemyIndex>5__5++;
	IL_7761: ldarg.0
	IL_7762: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_7767: stloc.s 10
	// (no C# code)
	IL_7769: ldarg.0
	IL_776a: ldloc.s 10
	IL_776c: ldc.i4.1
	IL_776d: add
	IL_776e: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	// 			gamePlayer.CurrentRoom.CurrentEnemies.Add(<enemiesToSummon>5__18[<totalDmg>5__13].Spawn());
	IL_7773: br IL_79a5

	IL_7778: ldloc.1
	IL_7779: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_777e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7783: ldarg.0
	IL_7784: ldfld class [netstandard]System.Collections.Generic.List`1<class Enemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemiesToSummon>5__18'
	IL_7789: ldarg.0
	IL_778a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_778f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class Enemy>::get_Item(int32)
	IL_7794: callvirt instance class InGameEnemy Enemy::Spawn()
	IL_7799: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)
	// 			gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].transform.position = <enemyPos>5__4;
	IL_779e: ldloc.1
	IL_779f: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_77a4: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_77a9: ldloc.1
	IL_77aa: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_77af: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_77b4: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_77b9: ldc.i4.1
	IL_77ba: sub
	IL_77bb: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_77c0: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_77c5: ldarg.0
	IL_77c6: ldfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyPos>5__4'
	IL_77cb: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 			if (enemy.Model.Specials[specialIndex].SummonInheritStatus)
	IL_77d0: ldarg.0
	IL_77d1: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_77d6: ldfld class Enemy InGameEnemy::Model
	IL_77db: ldfld class EnemySpecial[] Enemy::Specials
	IL_77e0: ldarg.0
	IL_77e1: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_77e6: ldelem.ref
	IL_77e7: ldfld bool EnemySpecial::SummonInheritStatus
	IL_77ec: brfalse.s IL_7848

	// 				gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].Unaware = <enemyUnaware>5__7;
	IL_77ee: ldloc.1
	IL_77ef: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_77f4: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_77f9: ldloc.1
	IL_77fa: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_77ff: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7804: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_7809: ldc.i4.1
	IL_780a: sub
	IL_780b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_7810: ldarg.0
	IL_7811: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyUnaware>5__7'
	IL_7816: stfld int32 InGameEnemy::Unaware
	// 				gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].RangeStunned = <enemyDistance>5__8;
	IL_781b: ldloc.1
	IL_781c: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7821: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7826: ldloc.1
	IL_7827: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_782c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7831: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_7836: ldc.i4.1
	IL_7837: sub
	IL_7838: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_783d: ldarg.0
	IL_783e: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyDistance>5__8'
	IL_7843: stfld int32 InGameEnemy::RangeStunned

	// 			gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].RangeStunned += gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].Model.StartsDistant;
	IL_7848: ldloc.1
	IL_7849: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_784e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7853: ldloc.1
	IL_7854: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7859: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_785e: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_7863: ldc.i4.1
	IL_7864: sub
	IL_7865: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_786a: dup
	IL_786b: ldfld int32 InGameEnemy::RangeStunned
	IL_7870: ldloc.1
	IL_7871: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7876: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_787b: ldloc.1
	IL_787c: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7881: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7886: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_788b: ldc.i4.1
	IL_788c: sub
	IL_788d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_7892: ldfld class Enemy InGameEnemy::Model
	IL_7897: ldfld int32 Enemy::StartsDistant
	IL_789c: add
	IL_789d: stfld int32 InGameEnemy::RangeStunned
	// 			if (gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].RangeStunned < 0)
	IL_78a2: ldloc.1
	IL_78a3: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_78a8: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_78ad: ldloc.1
	IL_78ae: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_78b3: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_78b8: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_78bd: ldc.i4.1
	IL_78be: sub
	IL_78bf: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_78c4: ldfld int32 InGameEnemy::RangeStunned
	IL_78c9: ldc.i4.0
	IL_78ca: bge.s IL_78f4

	// 				gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].RangeStunned = 0;
	IL_78cc: ldloc.1
	IL_78cd: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_78d2: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_78d7: ldloc.1
	IL_78d8: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_78dd: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_78e2: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_78e7: ldc.i4.1
	IL_78e8: sub
	IL_78e9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_78ee: ldc.i4.0
	IL_78ef: stfld int32 InGameEnemy::RangeStunned

	// 			if (<attackingListEnemyIndex>5__6 != -1 && gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].Model.SummonCharge)
	IL_78f4: ldarg.0
	IL_78f5: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<attackingListEnemyIndex>5__6'
	IL_78fa: ldc.i4.m1
	IL_78fb: beq IL_79a5

	IL_7900: ldloc.1
	IL_7901: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7906: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_790b: ldloc.1
	IL_790c: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7911: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7916: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_791b: ldc.i4.1
	IL_791c: sub
	IL_791d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_7922: ldfld class Enemy InGameEnemy::Model
	IL_7927: ldfld bool Enemy::SummonCharge
	IL_792c: brfalse.s IL_79a5

	// 				if (<attackingListEnemyIndex>5__6 < gamePlayer.currentEnemies.Count)
	IL_792e: ldarg.0
	IL_792f: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<attackingListEnemyIndex>5__6'
	IL_7934: ldloc.1
	IL_7935: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_793a: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_793f: bge.s IL_7978

	// 					gamePlayer.currentEnemies.Insert(<attackingListEnemyIndex>5__6 + 1, gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1]);
	IL_7941: ldloc.1
	IL_7942: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_7947: ldarg.0
	IL_7948: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<attackingListEnemyIndex>5__6'
	IL_794d: ldc.i4.1
	IL_794e: add
	IL_794f: ldloc.1
	IL_7950: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7955: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_795a: ldloc.1
	IL_795b: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7960: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7965: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_796a: ldc.i4.1
	IL_796b: sub
	IL_796c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_7971: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Insert(int32, !0)
	// 					gamePlayer.currentEnemies.Add(gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1]);
	IL_7976: br.s IL_79a5

	IL_7978: ldloc.1
	IL_7979: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_797e: ldloc.1
	IL_797f: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7984: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7989: ldloc.1
	IL_798a: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_798f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7994: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_7999: ldc.i4.1
	IL_799a: sub
	IL_799b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_79a0: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)

	// 		<k>5__16 = 0;
	IL_79a5: ldarg.0
	IL_79a6: ldc.i4.0
	IL_79a7: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	// 		goto IL_7c92;
	IL_79ac: br IL_7c92

	// 			if (enemy.Model.Specials[specialIndex].Transformation)
	IL_79b1: ldarg.0
	IL_79b2: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_79b7: ldfld class Enemy InGameEnemy::Model
	IL_79bc: ldfld class EnemySpecial[] Enemy::Specials
	IL_79c1: ldarg.0
	IL_79c2: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_79c7: ldelem.ref
	IL_79c8: ldfld bool EnemySpecial::Transformation
	IL_79cd: brfalse IL_7b5e

	// 				if (!gamePlayer.CurrentRoom.CurrentEnemies[<k>5__16].Graphics)
	IL_79d2: ldloc.1
	IL_79d3: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_79d8: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_79dd: ldarg.0
	IL_79de: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_79e3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_79e8: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_79ed: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_79f2: brtrue.s IL_7a38

	// 					if (<k>5__16 == gamePlayer.CurrentRoom.CurrentEnemies.Count - 1)
	IL_79f4: ldarg.0
	IL_79f5: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_79fa: ldloc.1
	IL_79fb: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7a00: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7a05: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_7a0a: ldc.i4.1
	IL_7a0b: sub
	IL_7a0c: bne.un IL_7c80

	// 						<>2__current = new WaitForSeconds(gamePlayer.CardTravellingTime);
	IL_7a11: ldarg.0
	IL_7a12: ldloc.1
	IL_7a13: ldfld float32 GamePlayer::CardTravellingTime
	IL_7a18: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_7a1d: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 						<>1__state = 63;
	IL_7a22: ldarg.0
	IL_7a23: ldc.i4.s 63
	IL_7a25: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 						return true;
	IL_7a2a: ldc.i4.1
	IL_7a2b: ret

	// 		<>1__state = -1;
	IL_7a2c: ldarg.0
	IL_7a2d: ldc.i4.m1
	IL_7a2e: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_7c80;
	IL_7a33: br IL_7c80

	// 					if (<k>5__16 == gamePlayer.CurrentRoom.CurrentEnemies.Count - 1)
	IL_7a38: ldarg.0
	IL_7a39: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_7a3e: ldloc.1
	IL_7a3f: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7a44: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7a49: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_7a4e: ldc.i4.1
	IL_7a4f: sub
	IL_7a50: bne.un.s IL_7abf

	// 						<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].gameObject, gamePlayer.CalculateEnemyPos(gamePlayer.CurrentRoom.CurrentEnemies.Count - 2, 1), gamePlayer.CardTravellingTime));
	IL_7a52: ldarg.0
	IL_7a53: ldloc.1
	IL_7a54: ldloc.1
	IL_7a55: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7a5a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7a5f: ldloc.1
	IL_7a60: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7a65: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7a6a: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_7a6f: ldc.i4.1
	IL_7a70: sub
	IL_7a71: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_7a76: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_7a7b: ldloc.1
	IL_7a7c: ldloc.1
	IL_7a7d: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7a82: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7a87: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_7a8c: ldc.i4.2
	IL_7a8d: sub
	IL_7a8e: ldc.i4.1
	IL_7a8f: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32, int32)
	IL_7a94: ldloc.1
	IL_7a95: ldfld float32 GamePlayer::CardTravellingTime
	IL_7a9a: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_7a9f: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_7aa4: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 						<>1__state = 64;
	IL_7aa9: ldarg.0
	IL_7aaa: ldc.i4.s 64
	IL_7aac: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 						return true;
	IL_7ab1: ldc.i4.1
	IL_7ab2: ret

	// 		<>1__state = -1;
	IL_7ab3: ldarg.0
	IL_7ab4: ldc.i4.m1
	IL_7ab5: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_7c80;
	IL_7aba: br IL_7c80

	// 					if (<k>5__16 != <enemyIndex>5__5)
	IL_7abf: ldarg.0
	IL_7ac0: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_7ac5: ldarg.0
	IL_7ac6: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_7acb: beq IL_7c80

	// 						if (<k>5__16 > <enemyIndex>5__5)
	IL_7ad0: ldarg.0
	IL_7ad1: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_7ad6: ldarg.0
	IL_7ad7: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_7adc: ble.s IL_7b1f

	// 							gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.CurrentRoom.CurrentEnemies[<k>5__16].gameObject, gamePlayer.CalculateEnemyPos(<k>5__16 - 1, 1), gamePlayer.CardTravellingTime));
	IL_7ade: ldloc.1
	IL_7adf: ldloc.1
	IL_7ae0: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7ae5: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7aea: ldarg.0
	IL_7aeb: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_7af0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_7af5: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_7afa: ldloc.1
	IL_7afb: ldarg.0
	IL_7afc: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_7b01: ldc.i4.1
	IL_7b02: sub
	IL_7b03: ldc.i4.1
	IL_7b04: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32, int32)
	IL_7b09: ldloc.1
	IL_7b0a: ldfld float32 GamePlayer::CardTravellingTime
	IL_7b0f: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_7b14: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_7b19: pop
	// 							gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.CurrentRoom.CurrentEnemies[<k>5__16].gameObject, gamePlayer.CalculateEnemyPos(<k>5__16, 1), gamePlayer.CardTravellingTime));
	IL_7b1a: br IL_7c80

	IL_7b1f: ldloc.1
	IL_7b20: ldloc.1
	IL_7b21: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7b26: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7b2b: ldarg.0
	IL_7b2c: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_7b31: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_7b36: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_7b3b: ldloc.1
	IL_7b3c: ldarg.0
	IL_7b3d: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_7b42: ldc.i4.1
	IL_7b43: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32, int32)
	IL_7b48: ldloc.1
	IL_7b49: ldfld float32 GamePlayer::CardTravellingTime
	IL_7b4e: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_7b53: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_7b58: pop
	// 			else if (!gamePlayer.CurrentRoom.CurrentEnemies[<k>5__16].Graphics)
	IL_7b59: br IL_7c80

	IL_7b5e: ldloc.1
	IL_7b5f: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7b64: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7b69: ldarg.0
	IL_7b6a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_7b6f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_7b74: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_7b79: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_7b7e: brtrue.s IL_7bc4

	// 				if (<k>5__16 == gamePlayer.CurrentRoom.CurrentEnemies.Count - 1)
	IL_7b80: ldarg.0
	IL_7b81: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_7b86: ldloc.1
	IL_7b87: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7b8c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7b91: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_7b96: ldc.i4.1
	IL_7b97: sub
	IL_7b98: bne.un IL_7c80

	// 					<>2__current = new WaitForSeconds(gamePlayer.CardTravellingTime);
	IL_7b9d: ldarg.0
	IL_7b9e: ldloc.1
	IL_7b9f: ldfld float32 GamePlayer::CardTravellingTime
	IL_7ba4: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_7ba9: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 					<>1__state = 65;
	IL_7bae: ldarg.0
	IL_7baf: ldc.i4.s 65
	IL_7bb1: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 					return true;
	IL_7bb6: ldc.i4.1
	IL_7bb7: ret

	// 		<>1__state = -1;
	IL_7bb8: ldarg.0
	IL_7bb9: ldc.i4.m1
	IL_7bba: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_7c80;
	IL_7bbf: br IL_7c80

	// 				if (<k>5__16 == gamePlayer.CurrentRoom.CurrentEnemies.Count - 1)
	IL_7bc4: ldarg.0
	IL_7bc5: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_7bca: ldloc.1
	IL_7bcb: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7bd0: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7bd5: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_7bda: ldc.i4.1
	IL_7bdb: sub
	IL_7bdc: bne.un.s IL_7c47

	// 					<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].gameObject, gamePlayer.CalculateEnemyPos(gamePlayer.CurrentRoom.CurrentEnemies.Count - 1), gamePlayer.CardTravellingTime));
	IL_7bde: ldarg.0
	IL_7bdf: ldloc.1
	IL_7be0: ldloc.1
	IL_7be1: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7be6: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7beb: ldloc.1
	IL_7bec: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7bf1: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7bf6: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_7bfb: ldc.i4.1
	IL_7bfc: sub
	IL_7bfd: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_7c02: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_7c07: ldloc.1
	IL_7c08: ldloc.1
	IL_7c09: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7c0e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7c13: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_7c18: ldc.i4.1
	IL_7c19: sub
	IL_7c1a: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_7c1f: ldloc.1
	IL_7c20: ldfld float32 GamePlayer::CardTravellingTime
	IL_7c25: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_7c2a: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_7c2f: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 					<>1__state = 66;
	IL_7c34: ldarg.0
	IL_7c35: ldc.i4.s 66
	IL_7c37: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 					return true;
	IL_7c3c: ldc.i4.1
	IL_7c3d: ret

	// 		<>1__state = -1;
	IL_7c3e: ldarg.0
	IL_7c3f: ldc.i4.m1
	IL_7c40: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_7c80;
	IL_7c45: br.s IL_7c80

	// 				gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.CurrentRoom.CurrentEnemies[<k>5__16].gameObject, gamePlayer.CalculateEnemyPos(<k>5__16), gamePlayer.CardTravellingTime));
	IL_7c47: ldloc.1
	IL_7c48: ldloc.1
	IL_7c49: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7c4e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7c53: ldarg.0
	IL_7c54: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_7c59: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_7c5e: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_7c63: ldloc.1
	IL_7c64: ldarg.0
	IL_7c65: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_7c6a: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_7c6f: ldloc.1
	IL_7c70: ldfld float32 GamePlayer::CardTravellingTime
	IL_7c75: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_7c7a: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_7c7f: pop

	// 		<k>5__16++;
	IL_7c80: ldarg.0
	IL_7c81: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_7c86: stloc.s 10
	// 		if (<k>5__16 < gamePlayer.CurrentRoom.CurrentEnemies.Count)
	IL_7c88: ldarg.0
	IL_7c89: ldloc.s 10
	IL_7c8b: ldc.i4.1
	IL_7c8c: add
	IL_7c8d: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'

	IL_7c92: ldarg.0
	IL_7c93: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_7c98: ldloc.1
	IL_7c99: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7c9e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7ca3: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_7ca8: blt IL_79b1

	// 		<totalDmg>5__13++;
	IL_7cad: ldarg.0
	IL_7cae: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_7cb3: stloc.s 10
	// (no C# code)
	IL_7cb5: ldarg.0
	IL_7cb6: ldloc.s 10
	IL_7cb8: ldc.i4.1
	IL_7cb9: add
	IL_7cba: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'

	// 		goto IL_8c3a;
	IL_7cbf: ldarg.0
	IL_7cc0: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_7cc5: ldarg.0
	IL_7cc6: ldfld class [netstandard]System.Collections.Generic.List`1<class Enemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemiesToSummon>5__18'
	IL_7ccb: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class Enemy>::get_Count()
	IL_7cd0: blt IL_6dc9

	IL_7cd5: br IL_8c3a

	// 		<totalDmg>5__13 = 0;
	IL_7cda: ldarg.0
	IL_7cdb: ldc.i4.0
	IL_7cdc: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	// 		<k>5__16 = 0;
	IL_7ce1: ldarg.0
	IL_7ce2: ldc.i4.0
	IL_7ce3: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	// 		goto IL_8c13;
	IL_7ce8: br IL_8c13

	// 		if (<k>5__16 < enemy.Model.Specials[specialIndex].RandomizedSummon && gamePlayer.CanSummon((enemy.Model.Specials[specialIndex].SelfDestruct || enemy.Model.Specials[specialIndex].Trigger == SpecialTriggerings.OnDeath) && gamePlayer.CurrentRoom.CurrentEnemies.Contains(enemy), enemy.Model.Specials[specialIndex].ForceSummon, <enemyIndex>5__5))
	IL_7ced: ldloc.1
	IL_7cee: ldarg.0
	IL_7cef: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_7cf4: ldfld class Enemy InGameEnemy::Model
	IL_7cf9: ldfld class EnemySpecial[] Enemy::Specials
	IL_7cfe: ldarg.0
	IL_7cff: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_7d04: ldelem.ref
	IL_7d05: ldfld bool EnemySpecial::SelfDestruct
	IL_7d0a: brtrue.s IL_7d2a

	IL_7d0c: ldarg.0
	IL_7d0d: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_7d12: ldfld class Enemy InGameEnemy::Model
	IL_7d17: ldfld class EnemySpecial[] Enemy::Specials
	IL_7d1c: ldarg.0
	IL_7d1d: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_7d22: ldelem.ref
	IL_7d23: ldfld valuetype SpecialTriggerings EnemySpecial::Trigger
	IL_7d28: brtrue.s IL_7d42

	IL_7d2a: ldloc.1
	IL_7d2b: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7d30: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7d35: ldarg.0
	IL_7d36: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_7d3b: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Contains(!0)
	IL_7d40: br.s IL_7d43

	IL_7d42: ldc.i4.0

	IL_7d43: ldarg.0
	IL_7d44: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_7d49: ldfld class Enemy InGameEnemy::Model
	IL_7d4e: ldfld class EnemySpecial[] Enemy::Specials
	IL_7d53: ldarg.0
	IL_7d54: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_7d59: ldelem.ref
	IL_7d5a: ldfld bool EnemySpecial::ForceSummon
	IL_7d5f: ldarg.0
	IL_7d60: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_7d65: call instance bool GamePlayer::CanSummon(bool, bool, int32)
	IL_7d6a: brfalse IL_8c3a

	// 			<totalDmg>5__13 = Random.Range(0, <enemiesToSummon>5__18.Count);
	IL_7d6f: ldarg.0
	IL_7d70: ldc.i4.0
	IL_7d71: ldarg.0
	IL_7d72: ldfld class [netstandard]System.Collections.Generic.List`1<class Enemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemiesToSummon>5__18'
	IL_7d77: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class Enemy>::get_Count()
	IL_7d7c: call int32 [UnityEngine.CoreModule]UnityEngine.Random::Range(int32, int32)
	IL_7d81: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	// 			if ((bool)<enemiesToSummon>5__18[<totalDmg>5__13])
	IL_7d86: ldarg.0
	IL_7d87: ldfld class [netstandard]System.Collections.Generic.List`1<class Enemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemiesToSummon>5__18'
	IL_7d8c: ldarg.0
	IL_7d8d: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_7d92: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class Enemy>::get_Item(int32)
	IL_7d97: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_7d9c: brfalse IL_8c01

	// 				<reposition>5__15 = <enemyIndex>5__5 < gamePlayer.CurrentRoom.CurrentEnemies.Count / 2;
	IL_7da1: ldarg.0
	IL_7da2: ldarg.0
	IL_7da3: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_7da8: ldloc.1
	IL_7da9: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7dae: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7db3: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_7db8: ldc.i4.2
	IL_7db9: div
	IL_7dba: clt
	IL_7dbc: stfld bool GamePlayer/'<ActivateEnemySpecial>d__204'::'<reposition>5__15'
	// 				if (gamePlayer.enemyToKill != -1)
	IL_7dc1: ldloc.1
	IL_7dc2: ldfld int32 GamePlayer::enemyToKill
	IL_7dc7: ldc.i4.m1
	IL_7dc8: beq IL_7ecf

	// 					<e>5__19 = gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.enemyToKill];
	IL_7dcd: ldarg.0
	IL_7dce: ldloc.1
	IL_7dcf: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7dd4: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7dd9: ldloc.1
	IL_7dda: ldfld int32 GamePlayer::enemyToKill
	IL_7ddf: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_7de4: stfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::'<e>5__19'
	// 					if (gamePlayer.enemyToKill <= <enemyIndex>5__5 && <enemyIndex>5__5 > 0)
	IL_7de9: ldloc.1
	IL_7dea: ldfld int32 GamePlayer::enemyToKill
	IL_7def: ldarg.0
	IL_7df0: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_7df5: bgt.s IL_7e12

	IL_7df7: ldarg.0
	IL_7df8: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_7dfd: ldc.i4.0
	IL_7dfe: ble.s IL_7e12

	// 						<enemyIndex>5__5--;
	IL_7e00: ldarg.0
	IL_7e01: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_7e06: stloc.s 10
	// 					<>2__current = gamePlayer.StartCoroutine(gamePlayer.ApplyOnDeathSpecials(<e>5__19));
	IL_7e08: ldarg.0
	IL_7e09: ldloc.s 10
	IL_7e0b: ldc.i4.1
	IL_7e0c: sub
	IL_7e0d: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'

	IL_7e12: ldarg.0
	IL_7e13: ldloc.1
	IL_7e14: ldloc.1
	IL_7e15: ldarg.0
	IL_7e16: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::'<e>5__19'
	IL_7e1b: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::ApplyOnDeathSpecials(class InGameEnemy)
	IL_7e20: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_7e25: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 					<>1__state = 67;
	IL_7e2a: ldarg.0
	IL_7e2b: ldc.i4.s 67
	IL_7e2d: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 					return true;
	IL_7e32: ldc.i4.1
	IL_7e33: ret

	// 		<>1__state = -1;
	IL_7e34: ldarg.0
	IL_7e35: ldc.i4.m1
	IL_7e36: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		if ((bool)<e>5__19)
	IL_7e3b: ldarg.0
	IL_7e3c: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::'<e>5__19'
	IL_7e41: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_7e46: brfalse.s IL_7e82

	// 			if (!<e>5__19.HasGivenXP && gamePlayer.EnemiesGiveXP)
	IL_7e48: ldarg.0
	IL_7e49: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::'<e>5__19'
	IL_7e4e: ldfld bool InGameEnemy::HasGivenXP
	IL_7e53: brtrue.s IL_7e69

	IL_7e55: ldloc.1
	IL_7e56: ldfld bool GamePlayer::EnemiesGiveXP
	IL_7e5b: brfalse.s IL_7e69

	// 				<e>5__19.HasGivenXP = true;
	IL_7e5d: ldarg.0
	IL_7e5e: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::'<e>5__19'
	IL_7e63: ldc.i4.1
	IL_7e64: stfld bool InGameEnemy::HasGivenXP

	// 			if (!<e>5__19.HasGivenGold)
	IL_7e69: ldarg.0
	IL_7e6a: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::'<e>5__19'
	IL_7e6f: ldfld bool InGameEnemy::HasGivenGold
	IL_7e74: brtrue.s IL_7e82

	// 				<e>5__19.HasGivenGold = true;
	IL_7e76: ldarg.0
	IL_7e77: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::'<e>5__19'
	IL_7e7c: ldc.i4.1
	IL_7e7d: stfld bool InGameEnemy::HasGivenGold

	// 		gamePlayer.CurrentRoom.CurrentEnemies.Remove(<e>5__19);
	IL_7e82: ldloc.1
	IL_7e83: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7e88: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7e8d: ldarg.0
	IL_7e8e: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::'<e>5__19'
	IL_7e93: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Remove(!0)
	IL_7e98: pop
	// 		if ((bool)<e>5__19)
	IL_7e99: ldarg.0
	IL_7e9a: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::'<e>5__19'
	IL_7e9f: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_7ea4: brfalse.s IL_7ec2

	// 			<e>5__19.Killed = true;
	IL_7ea6: ldarg.0
	IL_7ea7: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::'<e>5__19'
	IL_7eac: ldc.i4.1
	IL_7ead: callvirt instance void InGameEnemy::set_Killed(bool)
	// 			Object.Destroy(<e>5__19.gameObject);
	IL_7eb2: ldarg.0
	IL_7eb3: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::'<e>5__19'
	IL_7eb8: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_7ebd: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

	// 		gamePlayer.UpdateEnemySupports();
	IL_7ec2: ldloc.1
	IL_7ec3: call instance void GamePlayer::UpdateEnemySupports()
	// 		<e>5__19 = null;
	IL_7ec8: ldarg.0
	IL_7ec9: ldnull
	IL_7eca: stfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::'<e>5__19'

	// 		if (!<reposition>5__15)
	IL_7ecf: ldarg.0
	IL_7ed0: ldfld bool GamePlayer/'<ActivateEnemySpecial>d__204'::'<reposition>5__15'
	IL_7ed5: brtrue IL_84df

	// 			if (<enemyIndex>5__5 < gamePlayer.CurrentRoom.CurrentEnemies.Count)
	IL_7eda: ldarg.0
	IL_7edb: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_7ee0: ldloc.1
	IL_7ee1: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7ee6: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7eeb: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_7ef0: bge IL_82a7

	// 				if ((bool)enemy)
	IL_7ef5: ldarg.0
	IL_7ef6: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_7efb: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_7f00: brfalse IL_80e1

	// 					gamePlayer.CurrentRoom.CurrentEnemies.Insert(<enemyIndex>5__5 + 1, <enemiesToSummon>5__18[<totalDmg>5__13].Spawn());
	IL_7f05: ldloc.1
	IL_7f06: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7f0b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7f10: ldarg.0
	IL_7f11: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_7f16: ldc.i4.1
	IL_7f17: add
	IL_7f18: ldarg.0
	IL_7f19: ldfld class [netstandard]System.Collections.Generic.List`1<class Enemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemiesToSummon>5__18'
	IL_7f1e: ldarg.0
	IL_7f1f: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_7f24: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class Enemy>::get_Item(int32)
	IL_7f29: callvirt instance class InGameEnemy Enemy::Spawn()
	IL_7f2e: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Insert(int32, !0)
	// 					gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5 + 1].transform.position = <enemyPos>5__4;
	IL_7f33: ldloc.1
	IL_7f34: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7f39: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7f3e: ldarg.0
	IL_7f3f: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_7f44: ldc.i4.1
	IL_7f45: add
	IL_7f46: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_7f4b: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_7f50: ldarg.0
	IL_7f51: ldfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyPos>5__4'
	IL_7f56: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 					if (enemy.Model.Specials[specialIndex].SummonInheritStatus)
	IL_7f5b: ldarg.0
	IL_7f5c: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_7f61: ldfld class Enemy InGameEnemy::Model
	IL_7f66: ldfld class EnemySpecial[] Enemy::Specials
	IL_7f6b: ldarg.0
	IL_7f6c: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_7f71: ldelem.ref
	IL_7f72: ldfld bool EnemySpecial::SummonInheritStatus
	IL_7f77: brfalse.s IL_7fbf

	// 						gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5 + 1].Unaware = <enemyUnaware>5__7;
	IL_7f79: ldloc.1
	IL_7f7a: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7f7f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7f84: ldarg.0
	IL_7f85: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_7f8a: ldc.i4.1
	IL_7f8b: add
	IL_7f8c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_7f91: ldarg.0
	IL_7f92: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyUnaware>5__7'
	IL_7f97: stfld int32 InGameEnemy::Unaware
	// 						gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5 + 1].RangeStunned = <enemyDistance>5__8;
	IL_7f9c: ldloc.1
	IL_7f9d: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7fa2: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7fa7: ldarg.0
	IL_7fa8: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_7fad: ldc.i4.1
	IL_7fae: add
	IL_7faf: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_7fb4: ldarg.0
	IL_7fb5: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyDistance>5__8'
	IL_7fba: stfld int32 InGameEnemy::RangeStunned

	// 					gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5 + 1].RangeStunned += gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5 + 1].Model.StartsDistant;
	IL_7fbf: ldloc.1
	IL_7fc0: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7fc5: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7fca: ldarg.0
	IL_7fcb: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_7fd0: ldc.i4.1
	IL_7fd1: add
	IL_7fd2: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_7fd7: dup
	IL_7fd8: ldfld int32 InGameEnemy::RangeStunned
	IL_7fdd: ldloc.1
	IL_7fde: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_7fe3: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_7fe8: ldarg.0
	IL_7fe9: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_7fee: ldc.i4.1
	IL_7fef: add
	IL_7ff0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_7ff5: ldfld class Enemy InGameEnemy::Model
	IL_7ffa: ldfld int32 Enemy::StartsDistant
	IL_7fff: add
	IL_8000: stfld int32 InGameEnemy::RangeStunned
	// 					if (gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5 + 1].RangeStunned < 0)
	IL_8005: ldloc.1
	IL_8006: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_800b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8010: ldarg.0
	IL_8011: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_8016: ldc.i4.1
	IL_8017: add
	IL_8018: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_801d: ldfld int32 InGameEnemy::RangeStunned
	IL_8022: ldc.i4.0
	IL_8023: bge.s IL_8043

	// 						gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5 + 1].RangeStunned = 0;
	IL_8025: ldloc.1
	IL_8026: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_802b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8030: ldarg.0
	IL_8031: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_8036: ldc.i4.1
	IL_8037: add
	IL_8038: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_803d: ldc.i4.0
	IL_803e: stfld int32 InGameEnemy::RangeStunned

	// 					if (<attackingListEnemyIndex>5__6 != -1 && gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5 + 1].Model.SummonCharge)
	IL_8043: ldarg.0
	IL_8044: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<attackingListEnemyIndex>5__6'
	IL_8049: ldc.i4.m1
	IL_804a: beq IL_88f9

	IL_804f: ldloc.1
	IL_8050: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8055: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_805a: ldarg.0
	IL_805b: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_8060: ldc.i4.1
	IL_8061: add
	IL_8062: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8067: ldfld class Enemy InGameEnemy::Model
	IL_806c: ldfld bool Enemy::SummonCharge
	IL_8071: brfalse IL_88f9

	// 						if (<attackingListEnemyIndex>5__6 < gamePlayer.currentEnemies.Count)
	IL_8076: ldarg.0
	IL_8077: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<attackingListEnemyIndex>5__6'
	IL_807c: ldloc.1
	IL_807d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_8082: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_8087: bge.s IL_80b9

	// 							gamePlayer.currentEnemies.Insert(<attackingListEnemyIndex>5__6 + 1, gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5 + 1]);
	IL_8089: ldloc.1
	IL_808a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_808f: ldarg.0
	IL_8090: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<attackingListEnemyIndex>5__6'
	IL_8095: ldc.i4.1
	IL_8096: add
	IL_8097: ldloc.1
	IL_8098: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_809d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_80a2: ldarg.0
	IL_80a3: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_80a8: ldc.i4.1
	IL_80a9: add
	IL_80aa: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_80af: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Insert(int32, !0)
	// 							gamePlayer.currentEnemies.Add(gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5 + 1]);
	IL_80b4: br IL_88f9

	IL_80b9: ldloc.1
	IL_80ba: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_80bf: ldloc.1
	IL_80c0: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_80c5: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_80ca: ldarg.0
	IL_80cb: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_80d0: ldc.i4.1
	IL_80d1: add
	IL_80d2: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_80d7: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)
	// 					gamePlayer.CurrentRoom.CurrentEnemies.Insert(<enemyIndex>5__5, <enemiesToSummon>5__18[<totalDmg>5__13].Spawn());
	IL_80dc: br IL_88f9

	IL_80e1: ldloc.1
	IL_80e2: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_80e7: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_80ec: ldarg.0
	IL_80ed: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_80f2: ldarg.0
	IL_80f3: ldfld class [netstandard]System.Collections.Generic.List`1<class Enemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemiesToSummon>5__18'
	IL_80f8: ldarg.0
	IL_80f9: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_80fe: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class Enemy>::get_Item(int32)
	IL_8103: callvirt instance class InGameEnemy Enemy::Spawn()
	IL_8108: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Insert(int32, !0)
	// 					gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].transform.position = <enemyPos>5__4;
	IL_810d: ldloc.1
	IL_810e: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8113: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8118: ldarg.0
	IL_8119: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_811e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8123: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_8128: ldarg.0
	IL_8129: ldfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyPos>5__4'
	IL_812e: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 					if (enemy.Model.Specials[specialIndex].SummonInheritStatus)
	IL_8133: ldarg.0
	IL_8134: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_8139: ldfld class Enemy InGameEnemy::Model
	IL_813e: ldfld class EnemySpecial[] Enemy::Specials
	IL_8143: ldarg.0
	IL_8144: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_8149: ldelem.ref
	IL_814a: ldfld bool EnemySpecial::SummonInheritStatus
	IL_814f: brfalse.s IL_8193

	// 						gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].Unaware = <enemyUnaware>5__7;
	IL_8151: ldloc.1
	IL_8152: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8157: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_815c: ldarg.0
	IL_815d: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_8162: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8167: ldarg.0
	IL_8168: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyUnaware>5__7'
	IL_816d: stfld int32 InGameEnemy::Unaware
	// 						gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].RangeStunned = <enemyDistance>5__8;
	IL_8172: ldloc.1
	IL_8173: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8178: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_817d: ldarg.0
	IL_817e: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_8183: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8188: ldarg.0
	IL_8189: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyDistance>5__8'
	IL_818e: stfld int32 InGameEnemy::RangeStunned

	// 					gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].RangeStunned += gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].Model.StartsDistant;
	IL_8193: ldloc.1
	IL_8194: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8199: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_819e: ldarg.0
	IL_819f: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_81a4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_81a9: dup
	IL_81aa: ldfld int32 InGameEnemy::RangeStunned
	IL_81af: ldloc.1
	IL_81b0: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_81b5: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_81ba: ldarg.0
	IL_81bb: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_81c0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_81c5: ldfld class Enemy InGameEnemy::Model
	IL_81ca: ldfld int32 Enemy::StartsDistant
	IL_81cf: add
	IL_81d0: stfld int32 InGameEnemy::RangeStunned
	// 					if (gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].RangeStunned < 0)
	IL_81d5: ldloc.1
	IL_81d6: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_81db: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_81e0: ldarg.0
	IL_81e1: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_81e6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_81eb: ldfld int32 InGameEnemy::RangeStunned
	IL_81f0: ldc.i4.0
	IL_81f1: bge.s IL_820f

	// 						gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].RangeStunned = 0;
	IL_81f3: ldloc.1
	IL_81f4: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_81f9: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_81fe: ldarg.0
	IL_81ff: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_8204: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8209: ldc.i4.0
	IL_820a: stfld int32 InGameEnemy::RangeStunned

	// 					if (<attackingListEnemyIndex>5__6 != -1 && gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].Model.SummonCharge)
	IL_820f: ldarg.0
	IL_8210: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<attackingListEnemyIndex>5__6'
	IL_8215: ldc.i4.m1
	IL_8216: beq IL_88f9

	IL_821b: ldloc.1
	IL_821c: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8221: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8226: ldarg.0
	IL_8227: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_822c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8231: ldfld class Enemy InGameEnemy::Model
	IL_8236: ldfld bool Enemy::SummonCharge
	IL_823b: brfalse IL_88f9

	// 						if (<attackingListEnemyIndex>5__6 < gamePlayer.currentEnemies.Count)
	IL_8240: ldarg.0
	IL_8241: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<attackingListEnemyIndex>5__6'
	IL_8246: ldloc.1
	IL_8247: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_824c: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_8251: bge.s IL_8281

	// 							gamePlayer.currentEnemies.Insert(<attackingListEnemyIndex>5__6 + 1, gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5]);
	IL_8253: ldloc.1
	IL_8254: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_8259: ldarg.0
	IL_825a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<attackingListEnemyIndex>5__6'
	IL_825f: ldc.i4.1
	IL_8260: add
	IL_8261: ldloc.1
	IL_8262: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8267: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_826c: ldarg.0
	IL_826d: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_8272: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8277: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Insert(int32, !0)
	// 							gamePlayer.currentEnemies.Add(gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5]);
	IL_827c: br IL_88f9

	IL_8281: ldloc.1
	IL_8282: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_8287: ldloc.1
	IL_8288: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_828d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8292: ldarg.0
	IL_8293: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_8298: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_829d: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)
	// 				gamePlayer.CurrentRoom.CurrentEnemies.Add(<enemiesToSummon>5__18[<totalDmg>5__13].Spawn());
	IL_82a2: br IL_88f9

	IL_82a7: ldloc.1
	IL_82a8: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_82ad: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_82b2: ldarg.0
	IL_82b3: ldfld class [netstandard]System.Collections.Generic.List`1<class Enemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemiesToSummon>5__18'
	IL_82b8: ldarg.0
	IL_82b9: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_82be: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class Enemy>::get_Item(int32)
	IL_82c3: callvirt instance class InGameEnemy Enemy::Spawn()
	IL_82c8: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)
	// 				gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].transform.position = <enemyPos>5__4;
	IL_82cd: ldloc.1
	IL_82ce: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_82d3: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_82d8: ldloc.1
	IL_82d9: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_82de: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_82e3: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_82e8: ldc.i4.1
	IL_82e9: sub
	IL_82ea: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_82ef: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_82f4: ldarg.0
	IL_82f5: ldfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyPos>5__4'
	IL_82fa: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 				if (enemy.Model.Specials[specialIndex].SummonInheritStatus)
	IL_82ff: ldarg.0
	IL_8300: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_8305: ldfld class Enemy InGameEnemy::Model
	IL_830a: ldfld class EnemySpecial[] Enemy::Specials
	IL_830f: ldarg.0
	IL_8310: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_8315: ldelem.ref
	IL_8316: ldfld bool EnemySpecial::SummonInheritStatus
	IL_831b: brfalse.s IL_8377

	// 					gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].Unaware = <enemyUnaware>5__7;
	IL_831d: ldloc.1
	IL_831e: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8323: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8328: ldloc.1
	IL_8329: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_832e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8333: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_8338: ldc.i4.1
	IL_8339: sub
	IL_833a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_833f: ldarg.0
	IL_8340: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyUnaware>5__7'
	IL_8345: stfld int32 InGameEnemy::Unaware
	// 					gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].RangeStunned = <enemyDistance>5__8;
	IL_834a: ldloc.1
	IL_834b: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8350: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8355: ldloc.1
	IL_8356: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_835b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8360: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_8365: ldc.i4.1
	IL_8366: sub
	IL_8367: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_836c: ldarg.0
	IL_836d: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyDistance>5__8'
	IL_8372: stfld int32 InGameEnemy::RangeStunned

	// 				gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].RangeStunned += gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].Model.StartsDistant;
	IL_8377: ldloc.1
	IL_8378: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_837d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8382: ldloc.1
	IL_8383: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8388: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_838d: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_8392: ldc.i4.1
	IL_8393: sub
	IL_8394: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8399: dup
	IL_839a: ldfld int32 InGameEnemy::RangeStunned
	IL_839f: ldloc.1
	IL_83a0: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_83a5: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_83aa: ldloc.1
	IL_83ab: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_83b0: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_83b5: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_83ba: ldc.i4.1
	IL_83bb: sub
	IL_83bc: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_83c1: ldfld class Enemy InGameEnemy::Model
	IL_83c6: ldfld int32 Enemy::StartsDistant
	IL_83cb: add
	IL_83cc: stfld int32 InGameEnemy::RangeStunned
	// 				if (gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].RangeStunned < 0)
	IL_83d1: ldloc.1
	IL_83d2: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_83d7: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_83dc: ldloc.1
	IL_83dd: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_83e2: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_83e7: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_83ec: ldc.i4.1
	IL_83ed: sub
	IL_83ee: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_83f3: ldfld int32 InGameEnemy::RangeStunned
	IL_83f8: ldc.i4.0
	IL_83f9: bge.s IL_8423

	// 					gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].RangeStunned = 0;
	IL_83fb: ldloc.1
	IL_83fc: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8401: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8406: ldloc.1
	IL_8407: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_840c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8411: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_8416: ldc.i4.1
	IL_8417: sub
	IL_8418: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_841d: ldc.i4.0
	IL_841e: stfld int32 InGameEnemy::RangeStunned

	// 				if (<attackingListEnemyIndex>5__6 != -1 && gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].Model.SummonCharge)
	IL_8423: ldarg.0
	IL_8424: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<attackingListEnemyIndex>5__6'
	IL_8429: ldc.i4.m1
	IL_842a: beq IL_88f9

	IL_842f: ldloc.1
	IL_8430: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8435: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_843a: ldloc.1
	IL_843b: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8440: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8445: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_844a: ldc.i4.1
	IL_844b: sub
	IL_844c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8451: ldfld class Enemy InGameEnemy::Model
	IL_8456: ldfld bool Enemy::SummonCharge
	IL_845b: brfalse IL_88f9

	// 					if (<attackingListEnemyIndex>5__6 < gamePlayer.currentEnemies.Count)
	IL_8460: ldarg.0
	IL_8461: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<attackingListEnemyIndex>5__6'
	IL_8466: ldloc.1
	IL_8467: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_846c: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_8471: bge.s IL_84ad

	// 						gamePlayer.currentEnemies.Insert(<attackingListEnemyIndex>5__6 + 1, gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1]);
	IL_8473: ldloc.1
	IL_8474: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_8479: ldarg.0
	IL_847a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<attackingListEnemyIndex>5__6'
	IL_847f: ldc.i4.1
	IL_8480: add
	IL_8481: ldloc.1
	IL_8482: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8487: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_848c: ldloc.1
	IL_848d: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8492: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8497: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_849c: ldc.i4.1
	IL_849d: sub
	IL_849e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_84a3: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Insert(int32, !0)
	// 						gamePlayer.currentEnemies.Add(gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1]);
	IL_84a8: br IL_88f9

	IL_84ad: ldloc.1
	IL_84ae: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_84b3: ldloc.1
	IL_84b4: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_84b9: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_84be: ldloc.1
	IL_84bf: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_84c4: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_84c9: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_84ce: ldc.i4.1
	IL_84cf: sub
	IL_84d0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_84d5: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)
	// 		else if (<enemyIndex>5__5 <= gamePlayer.CurrentRoom.CurrentEnemies.Count)
	IL_84da: br IL_88f9

	IL_84df: ldarg.0
	IL_84e0: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_84e5: ldloc.1
	IL_84e6: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_84eb: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_84f0: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_84f5: bgt IL_86cc

	// 			gamePlayer.CurrentRoom.CurrentEnemies.Insert(<enemyIndex>5__5, <enemiesToSummon>5__18[<totalDmg>5__13].Spawn());
	IL_84fa: ldloc.1
	IL_84fb: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8500: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8505: ldarg.0
	IL_8506: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_850b: ldarg.0
	IL_850c: ldfld class [netstandard]System.Collections.Generic.List`1<class Enemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemiesToSummon>5__18'
	IL_8511: ldarg.0
	IL_8512: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_8517: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class Enemy>::get_Item(int32)
	IL_851c: callvirt instance class InGameEnemy Enemy::Spawn()
	IL_8521: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Insert(int32, !0)
	// 			gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].transform.position = <enemyPos>5__4;
	IL_8526: ldloc.1
	IL_8527: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_852c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8531: ldarg.0
	IL_8532: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_8537: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_853c: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_8541: ldarg.0
	IL_8542: ldfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyPos>5__4'
	IL_8547: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 			if (enemy.Model.Specials[specialIndex].SummonInheritStatus)
	IL_854c: ldarg.0
	IL_854d: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_8552: ldfld class Enemy InGameEnemy::Model
	IL_8557: ldfld class EnemySpecial[] Enemy::Specials
	IL_855c: ldarg.0
	IL_855d: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_8562: ldelem.ref
	IL_8563: ldfld bool EnemySpecial::SummonInheritStatus
	IL_8568: brfalse.s IL_85ac

	// 				gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].Unaware = <enemyUnaware>5__7;
	IL_856a: ldloc.1
	IL_856b: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8570: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8575: ldarg.0
	IL_8576: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_857b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8580: ldarg.0
	IL_8581: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyUnaware>5__7'
	IL_8586: stfld int32 InGameEnemy::Unaware
	// 				gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].RangeStunned = <enemyDistance>5__8;
	IL_858b: ldloc.1
	IL_858c: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8591: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8596: ldarg.0
	IL_8597: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_859c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_85a1: ldarg.0
	IL_85a2: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyDistance>5__8'
	IL_85a7: stfld int32 InGameEnemy::RangeStunned

	// 			gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].RangeStunned += gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].Model.StartsDistant;
	IL_85ac: ldloc.1
	IL_85ad: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_85b2: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_85b7: ldarg.0
	IL_85b8: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_85bd: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_85c2: dup
	IL_85c3: ldfld int32 InGameEnemy::RangeStunned
	IL_85c8: ldloc.1
	IL_85c9: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_85ce: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_85d3: ldarg.0
	IL_85d4: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_85d9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_85de: ldfld class Enemy InGameEnemy::Model
	IL_85e3: ldfld int32 Enemy::StartsDistant
	IL_85e8: add
	IL_85e9: stfld int32 InGameEnemy::RangeStunned
	// 			if (gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].RangeStunned < 0)
	IL_85ee: ldloc.1
	IL_85ef: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_85f4: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_85f9: ldarg.0
	IL_85fa: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_85ff: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8604: ldfld int32 InGameEnemy::RangeStunned
	IL_8609: ldc.i4.0
	IL_860a: bge.s IL_8628

	// 				gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].RangeStunned = 0;
	IL_860c: ldloc.1
	IL_860d: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8612: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8617: ldarg.0
	IL_8618: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_861d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8622: ldc.i4.0
	IL_8623: stfld int32 InGameEnemy::RangeStunned

	// 			if (<attackingListEnemyIndex>5__6 != -1 && gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5].Model.SummonCharge)
	IL_8628: ldarg.0
	IL_8629: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<attackingListEnemyIndex>5__6'
	IL_862e: ldc.i4.m1
	IL_862f: beq IL_86b5

	IL_8634: ldloc.1
	IL_8635: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_863a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_863f: ldarg.0
	IL_8640: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_8645: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_864a: ldfld class Enemy InGameEnemy::Model
	IL_864f: ldfld bool Enemy::SummonCharge
	IL_8654: brfalse.s IL_86b5

	// 				if (<attackingListEnemyIndex>5__6 < gamePlayer.currentEnemies.Count)
	IL_8656: ldarg.0
	IL_8657: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<attackingListEnemyIndex>5__6'
	IL_865c: ldloc.1
	IL_865d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_8662: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_8667: bge.s IL_8694

	// 					gamePlayer.currentEnemies.Insert(<attackingListEnemyIndex>5__6 + 1, gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5]);
	IL_8669: ldloc.1
	IL_866a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_866f: ldarg.0
	IL_8670: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<attackingListEnemyIndex>5__6'
	IL_8675: ldc.i4.1
	IL_8676: add
	IL_8677: ldloc.1
	IL_8678: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_867d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8682: ldarg.0
	IL_8683: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_8688: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_868d: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Insert(int32, !0)
	// 					gamePlayer.currentEnemies.Add(gamePlayer.CurrentRoom.CurrentEnemies[<enemyIndex>5__5]);
	IL_8692: br.s IL_86b5

	IL_8694: ldloc.1
	IL_8695: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_869a: ldloc.1
	IL_869b: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_86a0: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_86a5: ldarg.0
	IL_86a6: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_86ab: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_86b0: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)

	// 			<enemyIndex>5__5++;
	IL_86b5: ldarg.0
	IL_86b6: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_86bb: stloc.s 10
	// (no C# code)
	IL_86bd: ldarg.0
	IL_86be: ldloc.s 10
	IL_86c0: ldc.i4.1
	IL_86c1: add
	IL_86c2: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	// 			gamePlayer.CurrentRoom.CurrentEnemies.Add(<enemiesToSummon>5__18[<totalDmg>5__13].Spawn());
	IL_86c7: br IL_88f9

	IL_86cc: ldloc.1
	IL_86cd: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_86d2: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_86d7: ldarg.0
	IL_86d8: ldfld class [netstandard]System.Collections.Generic.List`1<class Enemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemiesToSummon>5__18'
	IL_86dd: ldarg.0
	IL_86de: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_86e3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class Enemy>::get_Item(int32)
	IL_86e8: callvirt instance class InGameEnemy Enemy::Spawn()
	IL_86ed: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)
	// 			gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].transform.position = <enemyPos>5__4;
	IL_86f2: ldloc.1
	IL_86f3: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_86f8: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_86fd: ldloc.1
	IL_86fe: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8703: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8708: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_870d: ldc.i4.1
	IL_870e: sub
	IL_870f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8714: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_8719: ldarg.0
	IL_871a: ldfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyPos>5__4'
	IL_871f: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 			if (enemy.Model.Specials[specialIndex].SummonInheritStatus)
	IL_8724: ldarg.0
	IL_8725: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_872a: ldfld class Enemy InGameEnemy::Model
	IL_872f: ldfld class EnemySpecial[] Enemy::Specials
	IL_8734: ldarg.0
	IL_8735: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_873a: ldelem.ref
	IL_873b: ldfld bool EnemySpecial::SummonInheritStatus
	IL_8740: brfalse.s IL_879c

	// 				gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].Unaware = <enemyUnaware>5__7;
	IL_8742: ldloc.1
	IL_8743: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8748: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_874d: ldloc.1
	IL_874e: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8753: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8758: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_875d: ldc.i4.1
	IL_875e: sub
	IL_875f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8764: ldarg.0
	IL_8765: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyUnaware>5__7'
	IL_876a: stfld int32 InGameEnemy::Unaware
	// 				gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].RangeStunned = <enemyDistance>5__8;
	IL_876f: ldloc.1
	IL_8770: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8775: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_877a: ldloc.1
	IL_877b: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8780: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8785: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_878a: ldc.i4.1
	IL_878b: sub
	IL_878c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8791: ldarg.0
	IL_8792: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyDistance>5__8'
	IL_8797: stfld int32 InGameEnemy::RangeStunned

	// 			gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].RangeStunned += gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].Model.StartsDistant;
	IL_879c: ldloc.1
	IL_879d: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_87a2: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_87a7: ldloc.1
	IL_87a8: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_87ad: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_87b2: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_87b7: ldc.i4.1
	IL_87b8: sub
	IL_87b9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_87be: dup
	IL_87bf: ldfld int32 InGameEnemy::RangeStunned
	IL_87c4: ldloc.1
	IL_87c5: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_87ca: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_87cf: ldloc.1
	IL_87d0: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_87d5: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_87da: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_87df: ldc.i4.1
	IL_87e0: sub
	IL_87e1: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_87e6: ldfld class Enemy InGameEnemy::Model
	IL_87eb: ldfld int32 Enemy::StartsDistant
	IL_87f0: add
	IL_87f1: stfld int32 InGameEnemy::RangeStunned
	// 			if (gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].RangeStunned < 0)
	IL_87f6: ldloc.1
	IL_87f7: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_87fc: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8801: ldloc.1
	IL_8802: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8807: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_880c: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_8811: ldc.i4.1
	IL_8812: sub
	IL_8813: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8818: ldfld int32 InGameEnemy::RangeStunned
	IL_881d: ldc.i4.0
	IL_881e: bge.s IL_8848

	// 				gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].RangeStunned = 0;
	IL_8820: ldloc.1
	IL_8821: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8826: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_882b: ldloc.1
	IL_882c: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8831: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8836: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_883b: ldc.i4.1
	IL_883c: sub
	IL_883d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8842: ldc.i4.0
	IL_8843: stfld int32 InGameEnemy::RangeStunned

	// 			if (<attackingListEnemyIndex>5__6 != -1 && gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].Model.SummonCharge)
	IL_8848: ldarg.0
	IL_8849: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<attackingListEnemyIndex>5__6'
	IL_884e: ldc.i4.m1
	IL_884f: beq IL_88f9

	IL_8854: ldloc.1
	IL_8855: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_885a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_885f: ldloc.1
	IL_8860: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8865: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_886a: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_886f: ldc.i4.1
	IL_8870: sub
	IL_8871: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8876: ldfld class Enemy InGameEnemy::Model
	IL_887b: ldfld bool Enemy::SummonCharge
	IL_8880: brfalse.s IL_88f9

	// 				if (<attackingListEnemyIndex>5__6 < gamePlayer.currentEnemies.Count)
	IL_8882: ldarg.0
	IL_8883: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<attackingListEnemyIndex>5__6'
	IL_8888: ldloc.1
	IL_8889: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_888e: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_8893: bge.s IL_88cc

	// 					gamePlayer.currentEnemies.Insert(<attackingListEnemyIndex>5__6 + 1, gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1]);
	IL_8895: ldloc.1
	IL_8896: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_889b: ldarg.0
	IL_889c: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<attackingListEnemyIndex>5__6'
	IL_88a1: ldc.i4.1
	IL_88a2: add
	IL_88a3: ldloc.1
	IL_88a4: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_88a9: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_88ae: ldloc.1
	IL_88af: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_88b4: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_88b9: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_88be: ldc.i4.1
	IL_88bf: sub
	IL_88c0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_88c5: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Insert(int32, !0)
	// 					gamePlayer.currentEnemies.Add(gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1]);
	IL_88ca: br.s IL_88f9

	IL_88cc: ldloc.1
	IL_88cd: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_88d2: ldloc.1
	IL_88d3: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_88d8: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_88dd: ldloc.1
	IL_88de: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_88e3: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_88e8: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_88ed: ldc.i4.1
	IL_88ee: sub
	IL_88ef: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_88f4: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)

	// 		<j>5__20 = 0;
	IL_88f9: ldarg.0
	IL_88fa: ldc.i4.0
	IL_88fb: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<j>5__20'
	// 		goto IL_8be6;
	IL_8900: br IL_8be6

	// 			if (enemy.Model.Specials[specialIndex].Transformation)
	IL_8905: ldarg.0
	IL_8906: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_890b: ldfld class Enemy InGameEnemy::Model
	IL_8910: ldfld class EnemySpecial[] Enemy::Specials
	IL_8915: ldarg.0
	IL_8916: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_891b: ldelem.ref
	IL_891c: ldfld bool EnemySpecial::Transformation
	IL_8921: brfalse IL_8ab2

	// 				if (!gamePlayer.CurrentRoom.CurrentEnemies[<j>5__20].Graphics)
	IL_8926: ldloc.1
	IL_8927: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_892c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8931: ldarg.0
	IL_8932: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<j>5__20'
	IL_8937: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_893c: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_8941: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_8946: brtrue.s IL_898c

	// 					if (<j>5__20 == gamePlayer.CurrentRoom.CurrentEnemies.Count - 1)
	IL_8948: ldarg.0
	IL_8949: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<j>5__20'
	IL_894e: ldloc.1
	IL_894f: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8954: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8959: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_895e: ldc.i4.1
	IL_895f: sub
	IL_8960: bne.un IL_8bd4

	// 						<>2__current = new WaitForSeconds(gamePlayer.CardTravellingTime);
	IL_8965: ldarg.0
	IL_8966: ldloc.1
	IL_8967: ldfld float32 GamePlayer::CardTravellingTime
	IL_896c: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_8971: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 						<>1__state = 68;
	IL_8976: ldarg.0
	IL_8977: ldc.i4.s 68
	IL_8979: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 						return true;
	IL_897e: ldc.i4.1
	IL_897f: ret

	// 		<>1__state = -1;
	IL_8980: ldarg.0
	IL_8981: ldc.i4.m1
	IL_8982: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_8bd4;
	IL_8987: br IL_8bd4

	// 					if (<j>5__20 == gamePlayer.CurrentRoom.CurrentEnemies.Count - 1)
	IL_898c: ldarg.0
	IL_898d: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<j>5__20'
	IL_8992: ldloc.1
	IL_8993: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8998: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_899d: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_89a2: ldc.i4.1
	IL_89a3: sub
	IL_89a4: bne.un.s IL_8a13

	// 						<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].gameObject, gamePlayer.CalculateEnemyPos(gamePlayer.CurrentRoom.CurrentEnemies.Count - 2, 1), gamePlayer.CardTravellingTime));
	IL_89a6: ldarg.0
	IL_89a7: ldloc.1
	IL_89a8: ldloc.1
	IL_89a9: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_89ae: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_89b3: ldloc.1
	IL_89b4: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_89b9: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_89be: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_89c3: ldc.i4.1
	IL_89c4: sub
	IL_89c5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_89ca: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_89cf: ldloc.1
	IL_89d0: ldloc.1
	IL_89d1: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_89d6: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_89db: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_89e0: ldc.i4.2
	IL_89e1: sub
	IL_89e2: ldc.i4.1
	IL_89e3: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32, int32)
	IL_89e8: ldloc.1
	IL_89e9: ldfld float32 GamePlayer::CardTravellingTime
	IL_89ee: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_89f3: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_89f8: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 						<>1__state = 69;
	IL_89fd: ldarg.0
	IL_89fe: ldc.i4.s 69
	IL_8a00: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 						return true;
	IL_8a05: ldc.i4.1
	IL_8a06: ret

	// 		<>1__state = -1;
	IL_8a07: ldarg.0
	IL_8a08: ldc.i4.m1
	IL_8a09: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_8bd4;
	IL_8a0e: br IL_8bd4

	// 					if (<j>5__20 != <enemyIndex>5__5)
	IL_8a13: ldarg.0
	IL_8a14: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<j>5__20'
	IL_8a19: ldarg.0
	IL_8a1a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_8a1f: beq IL_8bd4

	// 						if (<j>5__20 > <enemyIndex>5__5)
	IL_8a24: ldarg.0
	IL_8a25: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<j>5__20'
	IL_8a2a: ldarg.0
	IL_8a2b: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemyIndex>5__5'
	IL_8a30: ble.s IL_8a73

	// 							gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.CurrentRoom.CurrentEnemies[<j>5__20].gameObject, gamePlayer.CalculateEnemyPos(<j>5__20 - 1, 1), gamePlayer.CardTravellingTime));
	IL_8a32: ldloc.1
	IL_8a33: ldloc.1
	IL_8a34: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8a39: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8a3e: ldarg.0
	IL_8a3f: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<j>5__20'
	IL_8a44: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8a49: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_8a4e: ldloc.1
	IL_8a4f: ldarg.0
	IL_8a50: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<j>5__20'
	IL_8a55: ldc.i4.1
	IL_8a56: sub
	IL_8a57: ldc.i4.1
	IL_8a58: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32, int32)
	IL_8a5d: ldloc.1
	IL_8a5e: ldfld float32 GamePlayer::CardTravellingTime
	IL_8a63: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_8a68: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_8a6d: pop
	// 							gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.CurrentRoom.CurrentEnemies[<j>5__20].gameObject, gamePlayer.CalculateEnemyPos(<j>5__20, 1), gamePlayer.CardTravellingTime));
	IL_8a6e: br IL_8bd4

	IL_8a73: ldloc.1
	IL_8a74: ldloc.1
	IL_8a75: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8a7a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8a7f: ldarg.0
	IL_8a80: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<j>5__20'
	IL_8a85: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8a8a: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_8a8f: ldloc.1
	IL_8a90: ldarg.0
	IL_8a91: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<j>5__20'
	IL_8a96: ldc.i4.1
	IL_8a97: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32, int32)
	IL_8a9c: ldloc.1
	IL_8a9d: ldfld float32 GamePlayer::CardTravellingTime
	IL_8aa2: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_8aa7: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_8aac: pop
	// 			else if (!gamePlayer.CurrentRoom.CurrentEnemies[<j>5__20].Graphics)
	IL_8aad: br IL_8bd4

	IL_8ab2: ldloc.1
	IL_8ab3: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8ab8: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8abd: ldarg.0
	IL_8abe: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<j>5__20'
	IL_8ac3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8ac8: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_8acd: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_8ad2: brtrue.s IL_8b18

	// 				if (<j>5__20 == gamePlayer.CurrentRoom.CurrentEnemies.Count - 1)
	IL_8ad4: ldarg.0
	IL_8ad5: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<j>5__20'
	IL_8ada: ldloc.1
	IL_8adb: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8ae0: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8ae5: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_8aea: ldc.i4.1
	IL_8aeb: sub
	IL_8aec: bne.un IL_8bd4

	// 					<>2__current = new WaitForSeconds(gamePlayer.CardTravellingTime);
	IL_8af1: ldarg.0
	IL_8af2: ldloc.1
	IL_8af3: ldfld float32 GamePlayer::CardTravellingTime
	IL_8af8: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_8afd: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 					<>1__state = 70;
	IL_8b02: ldarg.0
	IL_8b03: ldc.i4.s 70
	IL_8b05: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 					return true;
	IL_8b0a: ldc.i4.1
	IL_8b0b: ret

	// 		<>1__state = -1;
	IL_8b0c: ldarg.0
	IL_8b0d: ldc.i4.m1
	IL_8b0e: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_8bd4;
	IL_8b13: br IL_8bd4

	// 				if (<j>5__20 == gamePlayer.CurrentRoom.CurrentEnemies.Count - 1)
	IL_8b18: ldarg.0
	IL_8b19: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<j>5__20'
	IL_8b1e: ldloc.1
	IL_8b1f: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8b24: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8b29: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_8b2e: ldc.i4.1
	IL_8b2f: sub
	IL_8b30: bne.un.s IL_8b9b

	// 					<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.CurrentRoom.CurrentEnemies[gamePlayer.CurrentRoom.CurrentEnemies.Count - 1].gameObject, gamePlayer.CalculateEnemyPos(gamePlayer.CurrentRoom.CurrentEnemies.Count - 1), gamePlayer.CardTravellingTime));
	IL_8b32: ldarg.0
	IL_8b33: ldloc.1
	IL_8b34: ldloc.1
	IL_8b35: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8b3a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8b3f: ldloc.1
	IL_8b40: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8b45: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8b4a: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_8b4f: ldc.i4.1
	IL_8b50: sub
	IL_8b51: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8b56: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_8b5b: ldloc.1
	IL_8b5c: ldloc.1
	IL_8b5d: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8b62: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8b67: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_8b6c: ldc.i4.1
	IL_8b6d: sub
	IL_8b6e: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_8b73: ldloc.1
	IL_8b74: ldfld float32 GamePlayer::CardTravellingTime
	IL_8b79: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_8b7e: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_8b83: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 					<>1__state = 71;
	IL_8b88: ldarg.0
	IL_8b89: ldc.i4.s 71
	IL_8b8b: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 					return true;
	IL_8b90: ldc.i4.1
	IL_8b91: ret

	// 		<>1__state = -1;
	IL_8b92: ldarg.0
	IL_8b93: ldc.i4.m1
	IL_8b94: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_8bd4;
	IL_8b99: br.s IL_8bd4

	// 				gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.CurrentRoom.CurrentEnemies[<j>5__20].gameObject, gamePlayer.CalculateEnemyPos(<j>5__20), gamePlayer.CardTravellingTime));
	IL_8b9b: ldloc.1
	IL_8b9c: ldloc.1
	IL_8b9d: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8ba2: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8ba7: ldarg.0
	IL_8ba8: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<j>5__20'
	IL_8bad: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8bb2: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_8bb7: ldloc.1
	IL_8bb8: ldarg.0
	IL_8bb9: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<j>5__20'
	IL_8bbe: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_8bc3: ldloc.1
	IL_8bc4: ldfld float32 GamePlayer::CardTravellingTime
	IL_8bc9: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_8bce: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_8bd3: pop

	// 		<j>5__20++;
	IL_8bd4: ldarg.0
	IL_8bd5: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<j>5__20'
	IL_8bda: stloc.s 10
	// 		if (<j>5__20 < gamePlayer.CurrentRoom.CurrentEnemies.Count)
	IL_8bdc: ldarg.0
	IL_8bdd: ldloc.s 10
	IL_8bdf: ldc.i4.1
	IL_8be0: add
	IL_8be1: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<j>5__20'

	IL_8be6: ldarg.0
	IL_8be7: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<j>5__20'
	IL_8bec: ldloc.1
	IL_8bed: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8bf2: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8bf7: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_8bfc: blt IL_8905

	// 		<k>5__16++;
	IL_8c01: ldarg.0
	IL_8c02: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_8c07: stloc.s 10
	// (no C# code)
	IL_8c09: ldarg.0
	IL_8c0a: ldloc.s 10
	IL_8c0c: ldc.i4.1
	IL_8c0d: add
	IL_8c0e: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'

	// 		gamePlayer.UpdateEnemySupports();
	IL_8c13: ldarg.0
	IL_8c14: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_8c19: ldarg.0
	IL_8c1a: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_8c1f: ldfld class Enemy InGameEnemy::Model
	IL_8c24: ldfld class EnemySpecial[] Enemy::Specials
	IL_8c29: ldarg.0
	IL_8c2a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_8c2f: ldelem.ref
	IL_8c30: ldfld int32 EnemySpecial::RandomizedSummon
	IL_8c35: blt IL_7ced

	IL_8c3a: ldloc.1
	IL_8c3b: call instance void GamePlayer::UpdateEnemySupports()
	// 		<enemiesToSummon>5__18 = null;
	IL_8c40: ldarg.0
	IL_8c41: ldnull
	IL_8c42: stfld class [netstandard]System.Collections.Generic.List`1<class Enemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<enemiesToSummon>5__18'

	// 		if ((bool)gamePlayer.currentProj)
	IL_8c47: ldloc.1
	IL_8c48: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_8c4d: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_8c52: brfalse.s IL_8c69

	// 			gamePlayer.currentProj.GetComponent<Animator>().SetTrigger("Pass");
	IL_8c54: ldloc.1
	IL_8c55: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_8c5a: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.GameObject::GetComponent<class [UnityEngine.AnimationModule]UnityEngine.Animator>()
	IL_8c5f: ldstr "Pass"
	IL_8c64: callvirt instance void [UnityEngine.AnimationModule]UnityEngine.Animator::SetTrigger(string)

	// 		if (enemy.Model.Specials[specialIndex].RemoteID != 0)
	IL_8c69: ldarg.0
	IL_8c6a: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_8c6f: ldfld class Enemy InGameEnemy::Model
	IL_8c74: ldfld class EnemySpecial[] Enemy::Specials
	IL_8c79: ldarg.0
	IL_8c7a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_8c7f: ldelem.ref
	IL_8c80: ldfld int32 EnemySpecial::RemoteID
	IL_8c85: brfalse IL_922e

	// 			<tmpEnemies>5__21 = new List<InGameEnemy>();
	IL_8c8a: ldarg.0
	IL_8c8b: newobj instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::.ctor()
	IL_8c90: stfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	// 			<tmpEnemies>5__21.AddRange(gamePlayer.CurrentRoom.CurrentEnemies);
	IL_8c95: ldarg.0
	IL_8c96: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	IL_8c9b: ldloc.1
	IL_8c9c: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8ca1: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_8ca6: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::AddRange(class [netstandard]System.Collections.Generic.IEnumerable`1<!0>)
	// 			<totalDmg>5__13 = 0;
	IL_8cab: ldarg.0
	IL_8cac: ldc.i4.0
	IL_8cad: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	// 			goto IL_9211;
	IL_8cb2: br IL_9211

	// 			if ((bool)<tmpEnemies>5__21[<totalDmg>5__13] && <tmpEnemies>5__21[<totalDmg>5__13].Model.Specials.Length != 0)
	IL_8cb7: ldarg.0
	IL_8cb8: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	IL_8cbd: ldarg.0
	IL_8cbe: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_8cc3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8cc8: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_8ccd: brfalse IL_91ff

	IL_8cd2: ldarg.0
	IL_8cd3: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	IL_8cd8: ldarg.0
	IL_8cd9: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_8cde: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8ce3: ldfld class Enemy InGameEnemy::Model
	IL_8ce8: ldfld class EnemySpecial[] Enemy::Specials
	IL_8ced: ldlen
	IL_8cee: brfalse IL_91ff

	// 				<k>5__16 = 0;
	IL_8cf3: ldarg.0
	IL_8cf4: ldc.i4.0
	IL_8cf5: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	// 				goto IL_91d7;
	IL_8cfa: br IL_91d7

	// 			if (<tmpEnemies>5__21[<totalDmg>5__13].Model.Specials[<k>5__16].Trigger == SpecialTriggerings.OnRemoteSignal && <tmpEnemies>5__21[<totalDmg>5__13].Model.Specials[<k>5__16].TriggerValue == enemy.Model.Specials[specialIndex].RemoteID && gamePlayer.SpecialConditionsMet(<tmpEnemies>5__21[<totalDmg>5__13], <k>5__16, skipFirstCondition: true))
	IL_8cff: ldarg.0
	IL_8d00: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	IL_8d05: ldarg.0
	IL_8d06: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_8d0b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8d10: ldfld class Enemy InGameEnemy::Model
	IL_8d15: ldfld class EnemySpecial[] Enemy::Specials
	IL_8d1a: ldarg.0
	IL_8d1b: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_8d20: ldelem.ref
	IL_8d21: ldfld valuetype SpecialTriggerings EnemySpecial::Trigger
	IL_8d26: ldc.i4.s 11
	IL_8d28: bne.un IL_91c5

	IL_8d2d: ldarg.0
	IL_8d2e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	IL_8d33: ldarg.0
	IL_8d34: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_8d39: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8d3e: ldfld class Enemy InGameEnemy::Model
	IL_8d43: ldfld class EnemySpecial[] Enemy::Specials
	IL_8d48: ldarg.0
	IL_8d49: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_8d4e: ldelem.ref
	IL_8d4f: ldfld int32 EnemySpecial::TriggerValue
	IL_8d54: ldarg.0
	IL_8d55: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_8d5a: ldfld class Enemy InGameEnemy::Model
	IL_8d5f: ldfld class EnemySpecial[] Enemy::Specials
	IL_8d64: ldarg.0
	IL_8d65: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_8d6a: ldelem.ref
	IL_8d6b: ldfld int32 EnemySpecial::RemoteID
	IL_8d70: bne.un IL_91c5

	IL_8d75: ldloc.1
	IL_8d76: ldarg.0
	IL_8d77: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	IL_8d7c: ldarg.0
	IL_8d7d: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_8d82: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8d87: ldarg.0
	IL_8d88: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_8d8d: ldc.i4.1
	IL_8d8e: call instance bool GamePlayer::SpecialConditionsMet(class InGameEnemy, int32, bool)
	IL_8d93: brfalse IL_91c5

	// 				if (gamePlayer.CanDoSpecial(<tmpEnemies>5__21[<totalDmg>5__13], <k>5__16))
	IL_8d98: ldloc.1
	IL_8d99: ldarg.0
	IL_8d9a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	IL_8d9f: ldarg.0
	IL_8da0: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_8da5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8daa: ldarg.0
	IL_8dab: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_8db0: call instance bool GamePlayer::CanDoSpecial(class InGameEnemy, int32)
	IL_8db5: brfalse.s IL_8df6

	// 					<>2__current = gamePlayer.StartCoroutine(gamePlayer.ActivateEnemySpecial(<tmpEnemies>5__21[<totalDmg>5__13], <k>5__16));
	IL_8db7: ldarg.0
	IL_8db8: ldloc.1
	IL_8db9: ldloc.1
	IL_8dba: ldarg.0
	IL_8dbb: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	IL_8dc0: ldarg.0
	IL_8dc1: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_8dc6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8dcb: ldarg.0
	IL_8dcc: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_8dd1: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::ActivateEnemySpecial(class InGameEnemy, int32)
	IL_8dd6: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_8ddb: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 					<>1__state = 72;
	IL_8de0: ldarg.0
	IL_8de1: ldc.i4.s 72
	IL_8de3: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 					return true;
	IL_8de8: ldc.i4.1
	IL_8de9: ret

	// 		<>1__state = -1;
	IL_8dea: ldarg.0
	IL_8deb: ldc.i4.m1
	IL_8dec: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_91c5;
	IL_8df1: br IL_91c5

	// 				if (!<tmpEnemies>5__21[<totalDmg>5__13].Model.Specials[<k>5__16].StunImmune && (bool)gamePlayer.TextPrefabs.EnemyStunned && <tmpEnemies>5__21[<totalDmg>5__13].Stunned > 0 && !<tmpEnemies>5__21[<totalDmg>5__13].DisplayingMessage("Stunned!"))
	IL_8df6: ldarg.0
	IL_8df7: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	IL_8dfc: ldarg.0
	IL_8dfd: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_8e02: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8e07: ldfld class Enemy InGameEnemy::Model
	IL_8e0c: ldfld class EnemySpecial[] Enemy::Specials
	IL_8e11: ldarg.0
	IL_8e12: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_8e17: ldelem.ref
	IL_8e18: ldfld bool EnemySpecial::StunImmune
	IL_8e1d: brtrue IL_8f3b

	IL_8e22: ldloc.1
	IL_8e23: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_8e28: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_8e2d: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_8e32: brfalse IL_8f3b

	// (no C# code)
	IL_8e37: ldarg.0
	IL_8e38: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	IL_8e3d: ldarg.0
	IL_8e3e: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_8e43: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8e48: ldfld int32 InGameEnemy::Stunned
	IL_8e4d: ldc.i4.0
	IL_8e4e: ble IL_8f3b

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Stunned!", <tmpEnemies>5__21[<totalDmg>5__13].transform.position - new Vector3(0f, <tmpEnemies>5__21[<totalDmg>5__13].Graphics.UnscaledHeight / 1.5f + gamePlayer.effectsTextYOffset * (float)<tmpEnemies>5__21[<totalDmg>5__13].DisplayedMessages, 0f)));
	IL_8e53: ldarg.0
	IL_8e54: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	IL_8e59: ldarg.0
	IL_8e5a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_8e5f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8e64: ldstr "Stunned!"
	IL_8e69: callvirt instance bool InGameEnemy::DisplayingMessage(string)
	IL_8e6e: brtrue IL_8f3b

	IL_8e73: ldloc.1
	IL_8e74: ldloc.1
	IL_8e75: ldloc.1
	IL_8e76: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_8e7b: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_8e80: ldstr "Stunned!"
	IL_8e85: ldarg.0
	IL_8e86: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	IL_8e8b: ldarg.0
	IL_8e8c: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_8e91: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8e96: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_8e9b: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_8ea0: ldc.r4 0.0
	IL_8ea5: ldarg.0
	IL_8ea6: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	IL_8eab: ldarg.0
	IL_8eac: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_8eb1: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8eb6: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_8ebb: callvirt instance float32 EnemyGraphics::get_UnscaledHeight()
	IL_8ec0: ldc.r4 1.5
	IL_8ec5: div
	IL_8ec6: ldloc.1
	IL_8ec7: ldfld float32 GamePlayer::effectsTextYOffset
	IL_8ecc: ldarg.0
	IL_8ecd: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	IL_8ed2: ldarg.0
	IL_8ed3: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_8ed8: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8edd: callvirt instance int32 InGameEnemy::get_DisplayedMessages()
	IL_8ee2: conv.r4
	IL_8ee3: mul
	IL_8ee4: add
	IL_8ee5: ldc.r4 0.0
	IL_8eea: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_8eef: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_8ef4: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_8ef9: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_8efe: pop
	// 					<tmpEnemies>5__21[<totalDmg>5__13].DisplayMessage("Stunned!");
	IL_8eff: ldarg.0
	IL_8f00: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	IL_8f05: ldarg.0
	IL_8f06: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_8f0b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8f10: ldstr "Stunned!"
	IL_8f15: callvirt instance void InGameEnemy::DisplayMessage(string)
	// 					<>2__current = new WaitForSeconds(0.3f);
	IL_8f1a: ldarg.0
	IL_8f1b: ldc.r4 0.3
	IL_8f20: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_8f25: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 					<>1__state = 73;
	IL_8f2a: ldarg.0
	IL_8f2b: ldc.i4.s 73
	IL_8f2d: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 					return true;
	IL_8f32: ldc.i4.1
	IL_8f33: ret

	// 		<>1__state = -1;
	IL_8f34: ldarg.0
	IL_8f35: ldc.i4.m1
	IL_8f36: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'

	// 		if (!<tmpEnemies>5__21[<totalDmg>5__13].Model.Specials[<k>5__16].Ranged && (bool)gamePlayer.TextPrefabs.EnemyStunned && <tmpEnemies>5__21[<totalDmg>5__13].RangeStunned > 0 && !<tmpEnemies>5__21[<totalDmg>5__13].DisplayingMessage("Distant!"))
	IL_8f3b: ldarg.0
	IL_8f3c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	IL_8f41: ldarg.0
	IL_8f42: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_8f47: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8f4c: ldfld class Enemy InGameEnemy::Model
	IL_8f51: ldfld class EnemySpecial[] Enemy::Specials
	IL_8f56: ldarg.0
	IL_8f57: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_8f5c: ldelem.ref
	IL_8f5d: ldfld bool EnemySpecial::Ranged
	IL_8f62: brtrue IL_9080

	IL_8f67: ldloc.1
	IL_8f68: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_8f6d: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_8f72: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_8f77: brfalse IL_9080

	// (no C# code)
	IL_8f7c: ldarg.0
	IL_8f7d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	IL_8f82: ldarg.0
	IL_8f83: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_8f88: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8f8d: ldfld int32 InGameEnemy::RangeStunned
	IL_8f92: ldc.i4.0
	IL_8f93: ble IL_9080

	// 			gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Distant!", <tmpEnemies>5__21[<totalDmg>5__13].transform.position - new Vector3(0f, <tmpEnemies>5__21[<totalDmg>5__13].Graphics.UnscaledHeight / 1.5f + gamePlayer.effectsTextYOffset * (float)<tmpEnemies>5__21[<totalDmg>5__13].DisplayedMessages, 0f)));
	IL_8f98: ldarg.0
	IL_8f99: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	IL_8f9e: ldarg.0
	IL_8f9f: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_8fa4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8fa9: ldstr "Distant!"
	IL_8fae: callvirt instance bool InGameEnemy::DisplayingMessage(string)
	IL_8fb3: brtrue IL_9080

	IL_8fb8: ldloc.1
	IL_8fb9: ldloc.1
	IL_8fba: ldloc.1
	IL_8fbb: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_8fc0: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_8fc5: ldstr "Distant!"
	IL_8fca: ldarg.0
	IL_8fcb: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	IL_8fd0: ldarg.0
	IL_8fd1: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_8fd6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8fdb: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_8fe0: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_8fe5: ldc.r4 0.0
	IL_8fea: ldarg.0
	IL_8feb: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	IL_8ff0: ldarg.0
	IL_8ff1: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_8ff6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_8ffb: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_9000: callvirt instance float32 EnemyGraphics::get_UnscaledHeight()
	IL_9005: ldc.r4 1.5
	IL_900a: div
	IL_900b: ldloc.1
	IL_900c: ldfld float32 GamePlayer::effectsTextYOffset
	IL_9011: ldarg.0
	IL_9012: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	IL_9017: ldarg.0
	IL_9018: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_901d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_9022: callvirt instance int32 InGameEnemy::get_DisplayedMessages()
	IL_9027: conv.r4
	IL_9028: mul
	IL_9029: add
	IL_902a: ldc.r4 0.0
	IL_902f: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_9034: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_9039: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_903e: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_9043: pop
	// 			<tmpEnemies>5__21[<totalDmg>5__13].DisplayMessage("Distant!");
	IL_9044: ldarg.0
	IL_9045: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	IL_904a: ldarg.0
	IL_904b: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_9050: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_9055: ldstr "Distant!"
	IL_905a: callvirt instance void InGameEnemy::DisplayMessage(string)
	// 			<>2__current = new WaitForSeconds(0.3f);
	IL_905f: ldarg.0
	IL_9060: ldc.r4 0.3
	IL_9065: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_906a: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 			<>1__state = 74;
	IL_906f: ldarg.0
	IL_9070: ldc.i4.s 74
	IL_9072: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 			return true;
	IL_9077: ldc.i4.1
	IL_9078: ret

	// 		<>1__state = -1;
	IL_9079: ldarg.0
	IL_907a: ldc.i4.m1
	IL_907b: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'

	// 		if (!<tmpEnemies>5__21[<totalDmg>5__13].Model.Specials[<k>5__16].UnawareImmune && (bool)gamePlayer.TextPrefabs.EnemyStunned && <tmpEnemies>5__21[<totalDmg>5__13].Unaware > 0 && !<tmpEnemies>5__21[<totalDmg>5__13].DisplayingMessage("Unaware!"))
	IL_9080: ldarg.0
	IL_9081: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	IL_9086: ldarg.0
	IL_9087: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_908c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_9091: ldfld class Enemy InGameEnemy::Model
	IL_9096: ldfld class EnemySpecial[] Enemy::Specials
	IL_909b: ldarg.0
	IL_909c: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_90a1: ldelem.ref
	IL_90a2: ldfld bool EnemySpecial::UnawareImmune
	IL_90a7: brtrue IL_91c5

	IL_90ac: ldloc.1
	IL_90ad: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_90b2: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_90b7: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_90bc: brfalse IL_91c5

	// (no C# code)
	IL_90c1: ldarg.0
	IL_90c2: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	IL_90c7: ldarg.0
	IL_90c8: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_90cd: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_90d2: ldfld int32 InGameEnemy::Unaware
	IL_90d7: ldc.i4.0
	IL_90d8: ble IL_91c5

	// 			gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Unaware!", <tmpEnemies>5__21[<totalDmg>5__13].transform.position - new Vector3(0f, <tmpEnemies>5__21[<totalDmg>5__13].Graphics.Height / 1.5f + gamePlayer.effectsTextYOffset * (float)<tmpEnemies>5__21[<totalDmg>5__13].DisplayedMessages, 0f)));
	IL_90dd: ldarg.0
	IL_90de: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	IL_90e3: ldarg.0
	IL_90e4: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_90e9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_90ee: ldstr "Unaware!"
	IL_90f3: callvirt instance bool InGameEnemy::DisplayingMessage(string)
	IL_90f8: brtrue IL_91c5

	IL_90fd: ldloc.1
	IL_90fe: ldloc.1
	IL_90ff: ldloc.1
	IL_9100: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_9105: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_910a: ldstr "Unaware!"
	IL_910f: ldarg.0
	IL_9110: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	IL_9115: ldarg.0
	IL_9116: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_911b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_9120: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_9125: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_912a: ldc.r4 0.0
	IL_912f: ldarg.0
	IL_9130: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	IL_9135: ldarg.0
	IL_9136: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_913b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_9140: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_9145: callvirt instance float32 EnemyGraphics::get_Height()
	IL_914a: ldc.r4 1.5
	IL_914f: div
	IL_9150: ldloc.1
	IL_9151: ldfld float32 GamePlayer::effectsTextYOffset
	IL_9156: ldarg.0
	IL_9157: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	IL_915c: ldarg.0
	IL_915d: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_9162: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_9167: callvirt instance int32 InGameEnemy::get_DisplayedMessages()
	IL_916c: conv.r4
	IL_916d: mul
	IL_916e: add
	IL_916f: ldc.r4 0.0
	IL_9174: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_9179: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_917e: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_9183: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_9188: pop
	// 			<tmpEnemies>5__21[<totalDmg>5__13].DisplayMessage("Unaware!");
	IL_9189: ldarg.0
	IL_918a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	IL_918f: ldarg.0
	IL_9190: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_9195: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_919a: ldstr "Unaware!"
	IL_919f: callvirt instance void InGameEnemy::DisplayMessage(string)
	// 			<>2__current = new WaitForSeconds(0.3f);
	IL_91a4: ldarg.0
	IL_91a5: ldc.r4 0.3
	IL_91aa: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_91af: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 			<>1__state = 75;
	IL_91b4: ldarg.0
	IL_91b5: ldc.i4.s 75
	IL_91b7: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 			return true;
	IL_91bc: ldc.i4.1
	IL_91bd: ret

	// 		<>1__state = -1;
	IL_91be: ldarg.0
	IL_91bf: ldc.i4.m1
	IL_91c0: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'

	// 		<k>5__16++;
	IL_91c5: ldarg.0
	IL_91c6: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_91cb: stloc.s 10
	// 		if (<k>5__16 < <tmpEnemies>5__21[<totalDmg>5__13].Model.Specials.Length)
	IL_91cd: ldarg.0
	IL_91ce: ldloc.s 10
	IL_91d0: ldc.i4.1
	IL_91d1: add
	IL_91d2: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'

	IL_91d7: ldarg.0
	IL_91d8: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<k>5__16'
	IL_91dd: ldarg.0
	IL_91de: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	IL_91e3: ldarg.0
	IL_91e4: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_91e9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_91ee: ldfld class Enemy InGameEnemy::Model
	IL_91f3: ldfld class EnemySpecial[] Enemy::Specials
	IL_91f8: ldlen
	IL_91f9: conv.i4
	IL_91fa: blt IL_8cff

	// 		<totalDmg>5__13++;
	IL_91ff: ldarg.0
	IL_9200: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_9205: stloc.s 10
	// 		if (<totalDmg>5__13 < <tmpEnemies>5__21.Count)
	IL_9207: ldarg.0
	IL_9208: ldloc.s 10
	IL_920a: ldc.i4.1
	IL_920b: add
	IL_920c: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'

	IL_9211: ldarg.0
	IL_9212: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_9217: ldarg.0
	IL_9218: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'
	IL_921d: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_9222: blt IL_8cb7

	// 		<tmpEnemies>5__21 = null;
	IL_9227: ldarg.0
	IL_9228: ldnull
	IL_9229: stfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<tmpEnemies>5__21'

	// 		<effectTargets>5__17 = null;
	IL_922e: ldarg.0
	IL_922f: ldnull
	IL_9230: stfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer/'<ActivateEnemySpecial>d__204'::'<effectTargets>5__17'

	// 		if (!enemy)
	IL_9235: ldarg.0
	IL_9236: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_923b: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_9240: brfalse IL_998f

	// 		if (enemy.Model.Specials[specialIndex].SelfDestruct)
	IL_9245: ldarg.0
	IL_9246: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_924b: ldfld class Enemy InGameEnemy::Model
	IL_9250: ldfld class EnemySpecial[] Enemy::Specials
	IL_9255: ldarg.0
	IL_9256: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_925b: ldelem.ref
	IL_925c: ldfld bool EnemySpecial::SelfDestruct
	IL_9261: brfalse IL_97a5

	// 			enemy.CurrentHP = 0;
	IL_9266: ldarg.0
	IL_9267: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_926c: ldc.i4.0
	IL_926d: stfld int32 InGameEnemy::CurrentHP
	// 			if ((bool)gamePlayer.currentProj)
	IL_9272: ldloc.1
	IL_9273: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_9278: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_927d: brfalse.s IL_9294

	// 				gamePlayer.currentProj.GetComponent<Animator>().SetTrigger("Pass");
	IL_927f: ldloc.1
	IL_9280: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_9285: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.GameObject::GetComponent<class [UnityEngine.AnimationModule]UnityEngine.Animator>()
	IL_928a: ldstr "Pass"
	IL_928f: callvirt instance void [UnityEngine.AnimationModule]UnityEngine.Animator::SetTrigger(string)

	// 			if (!enemy.Model.Specials[specialIndex].NoOnDeathOnSD)
	IL_9294: ldarg.0
	IL_9295: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_929a: ldfld class Enemy InGameEnemy::Model
	IL_929f: ldfld class EnemySpecial[] Enemy::Specials
	IL_92a4: ldarg.0
	IL_92a5: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_92aa: ldelem.ref
	IL_92ab: ldfld bool EnemySpecial::NoOnDeathOnSD
	IL_92b0: brtrue.s IL_92db

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.ApplyOnDeathSpecials(enemy));
	IL_92b2: ldarg.0
	IL_92b3: ldloc.1
	IL_92b4: ldloc.1
	IL_92b5: ldarg.0
	IL_92b6: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_92bb: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::ApplyOnDeathSpecials(class InGameEnemy)
	IL_92c0: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_92c5: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 76;
	IL_92ca: ldarg.0
	IL_92cb: ldc.i4.s 76
	IL_92cd: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_92d2: ldc.i4.1
	IL_92d3: ret

	// 		<>1__state = -1;
	IL_92d4: ldarg.0
	IL_92d5: ldc.i4.m1
	IL_92d6: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'

	// 		if ((bool)enemy)
	IL_92db: ldarg.0
	IL_92dc: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_92e1: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_92e6: brfalse IL_9653

	// 			if (enemy.Model.OnDeathAddedStats != null && enemy.Model.OnDeathAddedStats.Length != 0)
	IL_92eb: ldarg.0
	IL_92ec: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_92f1: ldfld class Enemy InGameEnemy::Model
	IL_92f6: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
	IL_92fb: brfalse IL_9431

	IL_9300: ldarg.0
	IL_9301: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_9306: ldfld class Enemy InGameEnemy::Model
	IL_930b: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
	IL_9310: ldlen
	IL_9311: brfalse IL_9431

	// 				for (int num9 = 0; num9 < enemy.Model.OnDeathAddedStats.Length; num9++)
	IL_9316: ldc.i4.0
	IL_9317: stloc.s 47
	// 					for (int num10 = 0; num10 < gamePlayer.Stats.Specials.Count; num10++)
	IL_9319: br IL_9418
	// loop start (head: IL_9418)
		IL_931e: ldc.i4.0
		IL_931f: stloc.s 48
		// 						if (gamePlayer.Stats.Specials[num10].Model == enemy.Model.OnDeathAddedStats[num9].Stat)
		IL_9321: br IL_93fb
		// loop start (head: IL_93fb)
			IL_9326: ldloc.1
			IL_9327: ldfld class PlayerStats GamePlayer::Stats
			IL_932c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_9331: ldloc.s 48
			IL_9333: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_9338: ldfld class SpecialStat InGameSpecialStat::Model
			IL_933d: ldarg.0
			IL_933e: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
			IL_9343: ldfld class Enemy InGameEnemy::Model
			IL_9348: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
			IL_934d: ldloc.s 47
			IL_934f: ldelem.ref
			IL_9350: ldfld class SpecialStat SpecialStatEffect::Stat
			IL_9355: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_935a: brfalse IL_93f5

			// 							gamePlayer.Stats.Specials[num10].ChangeValue(enemy.Model.OnDeathAddedStats[num9].Effect);
			IL_935f: ldloc.1
			IL_9360: ldfld class PlayerStats GamePlayer::Stats
			IL_9365: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_936a: ldloc.s 48
			IL_936c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_9371: ldarg.0
			IL_9372: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
			IL_9377: ldfld class Enemy InGameEnemy::Model
			IL_937c: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
			IL_9381: ldloc.s 47
			IL_9383: ldelem.ref
			IL_9384: ldfld int32 SpecialStatEffect::Effect
			IL_9389: callvirt instance void InGameSpecialStat::ChangeValue(int32)
			// 							gamePlayer.StartCoroutine(gamePlayer.PlaySpecialStatChangeFeedback(enemy.Model.OnDeathAddedStats[num9].Effect, positive: true, gamePlayer.Stats.Specials[num10], enemy.transform.position - Vector3.up * gamePlayer.spaceBetweenXPandStats * (num9 + 1)));
			IL_938e: ldloc.1
			IL_938f: ldloc.1
			IL_9390: ldarg.0
			IL_9391: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
			IL_9396: ldfld class Enemy InGameEnemy::Model
			IL_939b: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
			IL_93a0: ldloc.s 47
			IL_93a2: ldelem.ref
			IL_93a3: ldfld int32 SpecialStatEffect::Effect
			IL_93a8: ldc.i4.1
			IL_93a9: ldloc.1
			IL_93aa: ldfld class PlayerStats GamePlayer::Stats
			IL_93af: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_93b4: ldloc.s 48
			IL_93b6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_93bb: ldarg.0
			IL_93bc: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
			IL_93c1: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
			IL_93c6: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
			IL_93cb: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_up()
			IL_93d0: ldloc.1
			IL_93d1: ldfld float32 GamePlayer::spaceBetweenXPandStats
			IL_93d6: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Multiply(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
			IL_93db: ldloc.s 47
			IL_93dd: ldc.i4.1
			IL_93de: add
			IL_93df: conv.r4
			IL_93e0: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Multiply(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
			IL_93e5: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
			IL_93ea: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlaySpecialStatChangeFeedback(int32, bool, class InGameSpecialStat, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
			IL_93ef: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
			IL_93f4: pop

			// 					for (int num10 = 0; num10 < gamePlayer.Stats.Specials.Count; num10++)
			IL_93f5: ldloc.s 48
			IL_93f7: ldc.i4.1
			IL_93f8: add
			IL_93f9: stloc.s 48

			// 					for (int num10 = 0; num10 < gamePlayer.Stats.Specials.Count; num10++)
			IL_93fb: ldloc.s 48
			IL_93fd: ldloc.1
			IL_93fe: ldfld class PlayerStats GamePlayer::Stats
			IL_9403: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_9408: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
			IL_940d: blt IL_9326
		// end loop

		// 				for (int num9 = 0; num9 < enemy.Model.OnDeathAddedStats.Length; num9++)
		IL_9412: ldloc.s 47
		IL_9414: ldc.i4.1
		IL_9415: add
		IL_9416: stloc.s 47

		// 				for (int num9 = 0; num9 < enemy.Model.OnDeathAddedStats.Length; num9++)
		IL_9418: ldloc.s 47
		IL_941a: ldarg.0
		IL_941b: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
		IL_9420: ldfld class Enemy InGameEnemy::Model
		IL_9425: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
		IL_942a: ldlen
		IL_942b: conv.i4
		IL_942c: blt IL_931e
	// end loop

	// 			enemy.OnDeathHiddenVarEffects();
	IL_9431: ldarg.0
	IL_9432: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_9437: callvirt instance void InGameEnemy::OnDeathHiddenVarEffects()
	// 			enemy.OnDeathAchievementUnlocks();
	IL_943c: ldarg.0
	IL_943d: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_9442: callvirt instance void InGameEnemy::OnDeathAchievementUnlocks()
	// 			if (!enemy.HasGivenXP && gamePlayer.EnemiesGiveXP)
	IL_9447: ldarg.0
	IL_9448: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_944d: ldfld bool InGameEnemy::HasGivenXP
	IL_9452: brtrue IL_956f

	IL_9457: ldloc.1
	IL_9458: ldfld bool GamePlayer::EnemiesGiveXP
	IL_945d: brfalse IL_956f

	// 				enemy.HasGivenXP = true;
	IL_9462: ldarg.0
	IL_9463: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_9468: ldc.i4.1
	IL_9469: stfld bool InGameEnemy::HasGivenXP
	// 				if (!enemy.Model.Specials[specialIndex].Transformation)
	IL_946e: ldarg.0
	IL_946f: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_9474: ldfld class Enemy InGameEnemy::Model
	IL_9479: ldfld class EnemySpecial[] Enemy::Specials
	IL_947e: ldarg.0
	IL_947f: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_9484: ldelem.ref
	IL_9485: ldfld bool EnemySpecial::Transformation
	IL_948a: brtrue IL_956f

	// 					if (gamePlayer.CurrentRoom.CurrentEnemies.Count == 1 || gamePlayer.WillLevelUp(enemy.Model.ExperienceGained))
	IL_948f: ldloc.1
	IL_9490: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_9495: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_949a: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_949f: ldc.i4.1
	IL_94a0: beq.s IL_94bd

	IL_94a2: ldloc.1
	IL_94a3: ldarg.0
	IL_94a4: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_94a9: ldfld class Enemy InGameEnemy::Model
	IL_94ae: ldfld int32 Enemy::ExperienceGained
	IL_94b3: call instance bool GamePlayer::WillLevelUp(int32)
	IL_94b8: brfalse IL_9542

	// 						enemy.Graphics.StartCoroutine(enemy.Graphics.Die(!enemy.Model.Specials[specialIndex].NoBlood));
	IL_94bd: ldarg.0
	IL_94be: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_94c3: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_94c8: ldarg.0
	IL_94c9: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_94ce: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_94d3: ldarg.0
	IL_94d4: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_94d9: ldfld class Enemy InGameEnemy::Model
	IL_94de: ldfld class EnemySpecial[] Enemy::Specials
	IL_94e3: ldarg.0
	IL_94e4: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_94e9: ldelem.ref
	IL_94ea: ldfld bool EnemySpecial::NoBlood
	IL_94ef: ldc.i4.0
	IL_94f0: ceq
	IL_94f2: callvirt instance class [netstandard]System.Collections.IEnumerator EnemyGraphics::Die(bool)
	IL_94f7: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_94fc: pop
	// 						<>2__current = gamePlayer.StartCoroutine(gamePlayer.GetXP(enemy.Model.ExperienceGained, enemy.transform.position));
	IL_94fd: ldarg.0
	IL_94fe: ldloc.1
	IL_94ff: ldloc.1
	IL_9500: ldarg.0
	IL_9501: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_9506: ldfld class Enemy InGameEnemy::Model
	IL_950b: ldfld int32 Enemy::ExperienceGained
	IL_9510: ldarg.0
	IL_9511: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_9516: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_951b: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_9520: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::GetXP(int32, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_9525: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_952a: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 						<>1__state = 77;
	IL_952f: ldarg.0
	IL_9530: ldc.i4.s 77
	IL_9532: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 						return true;
	IL_9537: ldc.i4.1
	IL_9538: ret

	// 		<>1__state = -1;
	IL_9539: ldarg.0
	IL_953a: ldc.i4.m1
	IL_953b: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_956f;
	IL_9540: br.s IL_956f

	// 					gamePlayer.StartCoroutine(gamePlayer.GetXP(enemy.Model.ExperienceGained, enemy.transform.position));
	IL_9542: ldloc.1
	IL_9543: ldloc.1
	IL_9544: ldarg.0
	IL_9545: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_954a: ldfld class Enemy InGameEnemy::Model
	IL_954f: ldfld int32 Enemy::ExperienceGained
	IL_9554: ldarg.0
	IL_9555: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_955a: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_955f: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_9564: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::GetXP(int32, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_9569: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_956e: pop

	// 		if (!enemy.HasGivenGold)
	IL_956f: ldarg.0
	IL_9570: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_9575: ldfld bool InGameEnemy::HasGivenGold
	IL_957a: brtrue IL_9653

	// 			enemy.HasGivenGold = true;
	IL_957f: ldarg.0
	IL_9580: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_9585: ldc.i4.1
	IL_9586: stfld bool InGameEnemy::HasGivenGold
	// 			if (!enemy.Model.Specials[specialIndex].NoGold)
	IL_958b: ldarg.0
	IL_958c: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_9591: ldfld class Enemy InGameEnemy::Model
	IL_9596: ldfld class EnemySpecial[] Enemy::Specials
	IL_959b: ldarg.0
	IL_959c: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_95a1: ldelem.ref
	IL_95a2: ldfld bool EnemySpecial::NoGold
	IL_95a7: brtrue IL_9653

	// 				if (gamePlayer.CurrentRoom.CurrentEnemies.Count == 1)
	IL_95ac: ldloc.1
	IL_95ad: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_95b2: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_95b7: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_95bc: ldc.i4.1
	IL_95bd: bne.un.s IL_9626

	// 					enemy.Graphics.StartCoroutine(enemy.Graphics.Die(gore: true));
	IL_95bf: ldarg.0
	IL_95c0: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_95c5: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_95ca: ldarg.0
	IL_95cb: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_95d0: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_95d5: ldc.i4.1
	IL_95d6: callvirt instance class [netstandard]System.Collections.IEnumerator EnemyGraphics::Die(bool)
	IL_95db: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_95e0: pop
	// 					<>2__current = gamePlayer.StartCoroutine(gamePlayer.GetGold(enemy.Model.GoldAmt, enemy.transform.position));
	IL_95e1: ldarg.0
	IL_95e2: ldloc.1
	IL_95e3: ldloc.1
	IL_95e4: ldarg.0
	IL_95e5: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_95ea: ldfld class Enemy InGameEnemy::Model
	IL_95ef: callvirt instance int32 Enemy::get_GoldAmt()
	IL_95f4: ldarg.0
	IL_95f5: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_95fa: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_95ff: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_9604: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::GetGold(int32, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_9609: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_960e: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 					<>1__state = 78;
	IL_9613: ldarg.0
	IL_9614: ldc.i4.s 78
	IL_9616: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 					return true;
	IL_961b: ldc.i4.1
	IL_961c: ret

	// 		<>1__state = -1;
	IL_961d: ldarg.0
	IL_961e: ldc.i4.m1
	IL_961f: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_9653;
	IL_9624: br.s IL_9653

	// 				gamePlayer.StartCoroutine(gamePlayer.GetGold(enemy.Model.GoldAmt, enemy.transform.position));
	IL_9626: ldloc.1
	IL_9627: ldloc.1
	IL_9628: ldarg.0
	IL_9629: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_962e: ldfld class Enemy InGameEnemy::Model
	IL_9633: callvirt instance int32 Enemy::get_GoldAmt()
	IL_9638: ldarg.0
	IL_9639: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_963e: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_9643: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_9648: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::GetGold(int32, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_964d: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_9652: pop

	// 		gamePlayer.CurrentRoom.CurrentEnemies.Remove(enemy);
	IL_9653: ldloc.1
	IL_9654: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_9659: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_965e: ldarg.0
	IL_965f: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_9664: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Remove(!0)
	IL_9669: pop
	// 		if ((bool)enemy)
	IL_966a: ldarg.0
	IL_966b: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_9670: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_9675: brfalse.s IL_96bd

	// 			enemy.Killed = true;
	IL_9677: ldarg.0
	IL_9678: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_967d: ldc.i4.1
	IL_967e: callvirt instance void InGameEnemy::set_Killed(bool)
	// 			enemy.GoreyDeath = !enemy.Model.Specials[specialIndex].NoBlood;
	IL_9683: ldarg.0
	IL_9684: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_9689: ldarg.0
	IL_968a: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_968f: ldfld class Enemy InGameEnemy::Model
	IL_9694: ldfld class EnemySpecial[] Enemy::Specials
	IL_9699: ldarg.0
	IL_969a: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_969f: ldelem.ref
	IL_96a0: ldfld bool EnemySpecial::NoBlood
	IL_96a5: ldc.i4.0
	IL_96a6: ceq
	IL_96a8: stfld bool InGameEnemy::GoreyDeath
	// 			Object.Destroy(enemy.gameObject);
	IL_96ad: ldarg.0
	IL_96ae: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_96b3: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_96b8: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

	// 		gamePlayer.UpdateEnemySupports();
	IL_96bd: ldloc.1
	IL_96be: call instance void GamePlayer::UpdateEnemySupports()
	// 		<totalDmg>5__13 = 0;
	IL_96c3: ldarg.0
	IL_96c4: ldc.i4.0
	IL_96c5: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	// 		goto IL_9785;
	IL_96ca: br IL_9785

	// 			if (<totalDmg>5__13 == gamePlayer.CurrentRoom.CurrentEnemies.Count - 1)
	IL_96cf: ldarg.0
	IL_96d0: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_96d5: ldloc.1
	IL_96d6: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_96db: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_96e0: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_96e5: ldc.i4.1
	IL_96e6: sub
	IL_96e7: bne.un.s IL_973a

	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.CurrentRoom.CurrentEnemies[<totalDmg>5__13].gameObject, gamePlayer.CalculateEnemyPos(<totalDmg>5__13), gamePlayer.CardTravellingTime));
	IL_96e9: ldarg.0
	IL_96ea: ldloc.1
	IL_96eb: ldloc.1
	IL_96ec: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_96f1: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_96f6: ldarg.0
	IL_96f7: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_96fc: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_9701: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_9706: ldloc.1
	IL_9707: ldarg.0
	IL_9708: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_970d: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_9712: ldloc.1
	IL_9713: ldfld float32 GamePlayer::CardTravellingTime
	IL_9718: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_971d: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_9722: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 				<>1__state = 79;
	IL_9727: ldarg.0
	IL_9728: ldc.i4.s 79
	IL_972a: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 				return true;
	IL_972f: ldc.i4.1
	IL_9730: ret

	// 		<>1__state = -1;
	IL_9731: ldarg.0
	IL_9732: ldc.i4.m1
	IL_9733: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 		goto IL_9773;
	IL_9738: br.s IL_9773

	// 			gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.CurrentRoom.CurrentEnemies[<totalDmg>5__13].gameObject, gamePlayer.CalculateEnemyPos(<totalDmg>5__13), gamePlayer.CardTravellingTime));
	IL_973a: ldloc.1
	IL_973b: ldloc.1
	IL_973c: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_9741: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_9746: ldarg.0
	IL_9747: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_974c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_9751: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_9756: ldloc.1
	IL_9757: ldarg.0
	IL_9758: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_975d: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_9762: ldloc.1
	IL_9763: ldfld float32 GamePlayer::CardTravellingTime
	IL_9768: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_976d: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_9772: pop

	// 		<totalDmg>5__13++;
	IL_9773: ldarg.0
	IL_9774: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_9779: stloc.s 10
	// 		if (<totalDmg>5__13 < gamePlayer.CurrentRoom.CurrentEnemies.Count)
	IL_977b: ldarg.0
	IL_977c: ldloc.s 10
	IL_977e: ldc.i4.1
	IL_977f: add
	IL_9780: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'

	IL_9785: ldarg.0
	IL_9786: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_978b: ldloc.1
	IL_978c: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_9791: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_9796: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_979b: blt IL_96cf

	// 		break;
	IL_97a0: br IL_998f

	// 		if (enemy.Model.Specials[specialIndex].HideForXTurns <= 0)
	IL_97a5: ldarg.0
	IL_97a6: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_97ab: ldfld class Enemy InGameEnemy::Model
	IL_97b0: ldfld class EnemySpecial[] Enemy::Specials
	IL_97b5: ldarg.0
	IL_97b6: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_97bb: ldelem.ref
	IL_97bc: ldfld int32 EnemySpecial::HideForXTurns
	IL_97c1: ldc.i4.0
	IL_97c2: ble IL_998f

	// 		enemy.HiddenCounter = enemy.Model.Specials[specialIndex].HideForXTurns;
	IL_97c7: ldarg.0
	IL_97c8: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_97cd: ldarg.0
	IL_97ce: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_97d3: ldfld class Enemy InGameEnemy::Model
	IL_97d8: ldfld class EnemySpecial[] Enemy::Specials
	IL_97dd: ldarg.0
	IL_97de: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::specialIndex
	IL_97e3: ldelem.ref
	IL_97e4: ldfld int32 EnemySpecial::HideForXTurns
	IL_97e9: stfld int32 InGameEnemy::HiddenCounter
	// 		gamePlayer.CurrentRoom.DynamicHiddenEnemies.Add(enemy);
	IL_97ee: ldloc.1
	IL_97ef: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_97f4: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::DynamicHiddenEnemies
	IL_97f9: ldarg.0
	IL_97fa: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_97ff: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Add(!0)
	// 		enemy.RoomPos = gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(enemy);
	IL_9804: ldarg.0
	IL_9805: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_980a: ldloc.1
	IL_980b: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_9810: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_9815: ldarg.0
	IL_9816: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_981b: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_9820: stfld int32 InGameEnemy::RoomPos
	// 		gamePlayer.CurrentRoom.CurrentEnemies.Remove(enemy);
	IL_9825: ldloc.1
	IL_9826: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_982b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_9830: ldarg.0
	IL_9831: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_9836: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Remove(!0)
	IL_983b: pop
	// 		enemy.Graphics.transform.GetChild(0).gameObject.SetActive(value: false);
	IL_983c: ldarg.0
	IL_983d: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_9842: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_9847: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_984c: ldc.i4.0
	IL_984d: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Transform::GetChild(int32)
	IL_9852: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_9857: ldc.i4.0
	IL_9858: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// 		enemy.transform.position = new Vector3(100f, enemy.transform.position.y, enemy.transform.position.z);
	IL_985d: ldarg.0
	IL_985e: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_9863: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_9868: ldc.r4 100
	IL_986d: ldarg.0
	IL_986e: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_9873: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_9878: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_987d: ldfld float32 [UnityEngine.CoreModule]UnityEngine.Vector3::y
	IL_9882: ldarg.0
	IL_9883: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_9888: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_988d: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_9892: ldfld float32 [UnityEngine.CoreModule]UnityEngine.Vector3::z
	IL_9897: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_989c: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 		enemy.Graphics.attacking = false;
	IL_98a1: ldarg.0
	IL_98a2: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_98a7: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_98ac: ldc.i4.0
	IL_98ad: stfld bool EnemyGraphics::attacking
	// 		<totalDmg>5__13 = 0;
	IL_98b2: ldarg.0
	IL_98b3: ldc.i4.0
	IL_98b4: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	// 		goto IL_9974;
	IL_98b9: br IL_9974

	// 		if (<totalDmg>5__13 == gamePlayer.CurrentRoom.CurrentEnemies.Count - 1)
	IL_98be: ldarg.0
	IL_98bf: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_98c4: ldloc.1
	IL_98c5: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_98ca: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_98cf: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_98d4: ldc.i4.1
	IL_98d5: sub
	IL_98d6: bne.un.s IL_9929

	// 			<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.CurrentRoom.CurrentEnemies[<totalDmg>5__13].gameObject, gamePlayer.CalculateEnemyPos(<totalDmg>5__13), gamePlayer.CardTravellingTime));
	IL_98d8: ldarg.0
	IL_98d9: ldloc.1
	IL_98da: ldloc.1
	IL_98db: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_98e0: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_98e5: ldarg.0
	IL_98e6: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_98eb: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_98f0: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_98f5: ldloc.1
	IL_98f6: ldarg.0
	IL_98f7: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_98fc: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_9901: ldloc.1
	IL_9902: ldfld float32 GamePlayer::CardTravellingTime
	IL_9907: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_990c: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_9911: stfld object GamePlayer/'<ActivateEnemySpecial>d__204'::'<>2__current'
	// 			<>1__state = 80;
	IL_9916: ldarg.0
	IL_9917: ldc.i4.s 80
	IL_9919: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 			return true;
	IL_991e: ldc.i4.1
	IL_991f: ret

	// 			<>1__state = -1;
	IL_9920: ldarg.0
	IL_9921: ldc.i4.m1
	IL_9922: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<>1__state'
	// 			goto IL_9962;
	IL_9927: br.s IL_9962

	// 		gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.CurrentRoom.CurrentEnemies[<totalDmg>5__13].gameObject, gamePlayer.CalculateEnemyPos(<totalDmg>5__13), gamePlayer.CardTravellingTime));
	IL_9929: ldloc.1
	IL_992a: ldloc.1
	IL_992b: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_9930: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_9935: ldarg.0
	IL_9936: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_993b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_9940: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_9945: ldloc.1
	IL_9946: ldarg.0
	IL_9947: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_994c: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_9951: ldloc.1
	IL_9952: ldfld float32 GamePlayer::CardTravellingTime
	IL_9957: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_995c: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_9961: pop

	// 		<totalDmg>5__13++;
	IL_9962: ldarg.0
	IL_9963: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_9968: stloc.s 10
	// 		if (<totalDmg>5__13 >= gamePlayer.CurrentRoom.CurrentEnemies.Count)
	IL_996a: ldarg.0
	IL_996b: ldloc.s 10
	IL_996d: ldc.i4.1
	IL_996e: add
	IL_996f: stfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'

	IL_9974: ldarg.0
	IL_9975: ldfld int32 GamePlayer/'<ActivateEnemySpecial>d__204'::'<totalDmg>5__13'
	IL_997a: ldloc.1
	IL_997b: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_9980: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_9985: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_998a: blt IL_98be

	// 	gamePlayer.CurrentStage = <prevStage>5__2;
	IL_998f: ldloc.1
	IL_9990: ldarg.0
	IL_9991: ldfld valuetype GameStage GamePlayer/'<ActivateEnemySpecial>d__204'::'<prevStage>5__2'
	IL_9996: stfld valuetype GameStage GamePlayer::CurrentStage
	// 	if (<prevEndTurnButton>5__3 == "Stop")
	IL_999b: ldarg.0
	IL_999c: ldfld string GamePlayer/'<ActivateEnemySpecial>d__204'::'<prevEndTurnButton>5__3'
	IL_99a1: ldstr "Stop"
	IL_99a6: call bool [netstandard]System.String::op_Equality(string, string)
	IL_99ab: brfalse.s IL_99c9

	// 		gamePlayer.Stats.Graphics.EndTurnButtonText.text = "Pass";
	IL_99ad: ldloc.1
	IL_99ae: ldfld class PlayerStats GamePlayer::Stats
	IL_99b3: ldfld class PlayerStatsGraphics PlayerStats::Graphics
	IL_99b8: ldfld class [UnityEngine.UI]UnityEngine.UI.Text PlayerStatsGraphics::EndTurnButtonText
	IL_99bd: ldstr "Pass"
	IL_99c2: callvirt instance void [UnityEngine.UI]UnityEngine.UI.Text::set_text(string)
	// 		gamePlayer.Stats.Graphics.EndTurnButtonText.text = <prevEndTurnButton>5__3;
	IL_99c7: br.s IL_99e4

	IL_99c9: ldloc.1
	IL_99ca: ldfld class PlayerStats GamePlayer::Stats
	IL_99cf: ldfld class PlayerStatsGraphics PlayerStats::Graphics
	IL_99d4: ldfld class [UnityEngine.UI]UnityEngine.UI.Text PlayerStatsGraphics::EndTurnButtonText
	IL_99d9: ldarg.0
	IL_99da: ldfld string GamePlayer/'<ActivateEnemySpecial>d__204'::'<prevEndTurnButton>5__3'
	IL_99df: callvirt instance void [UnityEngine.UI]UnityEngine.UI.Text::set_text(string)

	// 	enemy.CurrentSpecialAttack = -1;
	IL_99e4: ldarg.0
	IL_99e5: ldfld class InGameEnemy GamePlayer/'<ActivateEnemySpecial>d__204'::enemy
	IL_99ea: ldc.i4.m1
	IL_99eb: stfld int32 InGameEnemy::CurrentSpecialAttack
	// 	return false;
	IL_99f0: ldc.i4.0
	IL_99f1: ret
} // end of method '<ActivateEnemySpecial>d__204'::MoveNext
