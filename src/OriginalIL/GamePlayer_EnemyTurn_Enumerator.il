.method private final hidebysig newslot virtual 
	instance bool MoveNext () cil managed 
{
	.override method instance bool [netstandard]System.Collections.IEnumerator::MoveNext()
	// Method begins at RVA 0x570c4
	// Header size: 12
	// Code size: 37990 (0x9466)
	.maxstack 10
	.locals init (
		[0] int32,
		[1] class GamePlayer,
		[2] string,
		[3] int32,
		[4] int32,
		[5] int32,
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
		[18] int32,
		[19] int32,
		[20] bool,
		[21] bool,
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
		[33] int32,
		[34] int32,
		[35] int32,
		[36] int32,
		[37] int32,
		[38] int32,
		[39] int32,
		[40] int32,
		[41] class SelfEffect,
		[42] class SpecialEffectsGraphics,
		[43] valuetype TargetTypes,
		[44] int32,
		[45] int32,
		[46] int32,
		[47] int32,
		[48] int32,
		[49] class SelfEffect,
		[50] class SpecialEffectsGraphics,
		[51] int32,
		[52] int32,
		[53] int32,
		[54] int32
	)

	// 	int num = <>1__state;
	IL_0000: ldarg.0
	IL_0001: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	IL_0006: stloc.0
	// 	GamePlayer gamePlayer = <>4__this;
	IL_0007: ldarg.0
	IL_0008: ldfld class GamePlayer GamePlayer/'<EnemyTurn>d__173'::'<>4__this'
	IL_000d: stloc.1
	// 	switch (num)
	IL_000e: ldloc.0
	IL_000f: switch (IL_01d2, IL_0323, IL_036f, IL_03bb, IL_0407, IL_0453, IL_049f, IL_04d6, IL_04fb, IL_0540, IL_0913, IL_09a9, IL_0d52, IL_0dbb, IL_0e2f, IL_10b3, IL_1195, IL_12df, IL_1348, IL_13bc, IL_1640, IL_1813, IL_18c1, IL_1c6a, IL_1cd3, IL_1d47, IL_1fcb, IL_20ad, IL_21f7, IL_2260, IL_22d4, IL_2558, IL_27b8, IL_289a, IL_298b, IL_2a85, IL_2b20, IL_2ec9, IL_2f32, IL_2fa6, IL_322a, IL_330c, IL_3456, IL_34bf, IL_3533, IL_37b7, IL_398a, IL_3ac4, IL_3b9b, IL_3c72, IL_3cb1, IL_405a, IL_40c3, IL_4137, IL_43bb, IL_449d, IL_45e7, IL_4650, IL_46c4, IL_4948, IL_4b24, IL_4c2f, IL_4d20, IL_4e0c, IL_4efd, IL_504c, IL_50b6, IL_53a7, IL_54c0, IL_551e, IL_5741, IL_5804, IL_5928, IL_5b8b, IL_5f1f, IL_5f97, IL_6159, IL_61d1, IL_6393, IL_640b, IL_65cd, IL_6645, IL_6761, IL_686b, IL_68ef, IL_6a35, IL_70e0, IL_71d0, IL_755d, IL_7682, IL_779b, IL_7898, IL_79b0, IL_7a90, IL_7b38, IL_7bd2, IL_8209, IL_8233, IL_8389, IL_83f2, IL_8466, IL_86ea, IL_88dc, IL_8945, IL_89b9, IL_8c3d, IL_8e2f, IL_8e98, IL_8f0c, IL_9190, IL_939b)

	// 		return false;
	IL_01d0: ldc.i4.0
	IL_01d1: ret

	// 		<>1__state = -1;
	IL_01d2: ldarg.0
	IL_01d3: ldc.i4.m1
	IL_01d4: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		gamePlayer.highlightFromEnemy = false;
	IL_01d9: ldloc.1
	IL_01da: ldc.i4.0
	IL_01db: stfld bool GamePlayer::highlightFromEnemy
	// 		if ((bool)gamePlayer.Stats.Graphics.EndTurnButtonText)
	IL_01e0: ldloc.1
	IL_01e1: ldfld class PlayerStats GamePlayer::Stats
	IL_01e6: ldfld class PlayerStatsGraphics PlayerStats::Graphics
	IL_01eb: ldfld class [UnityEngine.UI]UnityEngine.UI.Text PlayerStatsGraphics::EndTurnButtonText
	IL_01f0: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_01f5: brfalse.s IL_0211

	// 			gamePlayer.Stats.Graphics.EndTurnButtonText.text = "Pass";
	IL_01f7: ldloc.1
	IL_01f8: ldfld class PlayerStats GamePlayer::Stats
	IL_01fd: ldfld class PlayerStatsGraphics PlayerStats::Graphics
	IL_0202: ldfld class [UnityEngine.UI]UnityEngine.UI.Text PlayerStatsGraphics::EndTurnButtonText
	IL_0207: ldstr "Pass"
	IL_020c: callvirt instance void [UnityEngine.UI]UnityEngine.UI.Text::set_text(string)

	// 		if ((bool)gamePlayer.Stats.Graphics.PassAllButton)
	IL_0211: ldloc.1
	IL_0212: ldfld class PlayerStats GamePlayer::Stats
	IL_0217: ldfld class PlayerStatsGraphics PlayerStats::Graphics
	IL_021c: ldfld class [UnityEngine.UI]UnityEngine.UI.Button PlayerStatsGraphics::PassAllButton
	IL_0221: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0226: brfalse.s IL_0243

	// 			gamePlayer.Stats.Graphics.PassAllButton.gameObject.SetActive(value: true);
	IL_0228: ldloc.1
	IL_0229: ldfld class PlayerStats GamePlayer::Stats
	IL_022e: ldfld class PlayerStatsGraphics PlayerStats::Graphics
	IL_0233: ldfld class [UnityEngine.UI]UnityEngine.UI.Button PlayerStatsGraphics::PassAllButton
	IL_0238: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_023d: ldc.i4.1
	IL_023e: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)

	// 		if (ambushTurn)
	IL_0243: ldarg.0
	IL_0244: ldfld bool GamePlayer/'<EnemyTurn>d__173'::ambushTurn
	IL_0249: brfalse IL_04df

	// 			if ((bool)gamePlayer.TextPrefabs.EnemyTurn && gamePlayer.Ambush())
	IL_024e: ldloc.1
	IL_024f: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_0254: ldfld class AnimatedText TextObjects::EnemyTurn
	IL_0259: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_025e: brfalse IL_0547

	IL_0263: ldloc.1
	IL_0264: call instance bool GamePlayer::Ambush()
	IL_0269: brfalse IL_0547

	// 				if ((bool)gamePlayer.TrainingParams)
	IL_026e: ldloc.1
	IL_026f: ldfld class TrainingProgram GamePlayer::TrainingParams
	IL_0274: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0279: brfalse IL_04ab

	// 					if ((bool)gamePlayer.TrainingParams.Class)
	IL_027e: ldloc.1
	IL_027f: ldfld class TrainingProgram GamePlayer::TrainingParams
	IL_0284: ldfld class CharacterClass TrainingProgram::Class
	IL_0289: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_028e: brfalse IL_045f

	// 						switch (gamePlayer.TrainingParams.Class.name)
	IL_0293: ldloc.1
	IL_0294: ldfld class TrainingProgram GamePlayer::TrainingParams
	IL_0299: ldfld class CharacterClass TrainingProgram::Class
	IL_029e: callvirt instance string [UnityEngine.CoreModule]UnityEngine.Object::get_name()
	IL_02a3: stloc.2
	// (no C# code)
	IL_02a4: ldloc.2
	IL_02a5: ldstr "Rogue"
	IL_02aa: call bool [netstandard]System.String::op_Equality(string, string)
	IL_02af: brtrue.s IL_02e3

	IL_02b1: ldloc.2
	IL_02b2: ldstr "Wizard"
	IL_02b7: call bool [netstandard]System.String::op_Equality(string, string)
	IL_02bc: brtrue.s IL_032f

	IL_02be: ldloc.2
	IL_02bf: ldstr "Fighter"
	IL_02c4: call bool [netstandard]System.String::op_Equality(string, string)
	IL_02c9: brtrue IL_037b

	IL_02ce: ldloc.2
	IL_02cf: ldstr "Hunter"
	IL_02d4: call bool [netstandard]System.String::op_Equality(string, string)
	IL_02d9: brtrue IL_03c7

	// 							<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayTextSkippable(gamePlayer.TextPrefabs.EnemyTurn, "Fight\n" + (gamePlayer.roomSetCounter + 1)));
	IL_02de: br IL_0413

	IL_02e3: ldarg.0
	IL_02e4: ldloc.1
	IL_02e5: ldloc.1
	IL_02e6: ldloc.1
	IL_02e7: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_02ec: ldfld class AnimatedText TextObjects::EnemyTurn
	IL_02f1: ldstr "Fight\n"
	IL_02f6: ldloc.1
	IL_02f7: ldfld int32 GamePlayer::roomSetCounter
	IL_02fc: ldc.i4.1
	IL_02fd: add
	IL_02fe: stloc.3
	IL_02ff: ldloca.s 3
	IL_0301: call instance string [netstandard]System.Int32::ToString()
	IL_0306: call string [netstandard]System.String::Concat(string, string)
	IL_030b: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayTextSkippable(class AnimatedText, string)
	IL_0310: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0315: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 							<>1__state = 1;
	IL_031a: ldarg.0
	IL_031b: ldc.i4.1
	IL_031c: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 							return true;
	IL_0321: ldc.i4.1
	IL_0322: ret

	// 		<>1__state = -1;
	IL_0323: ldarg.0
	IL_0324: ldc.i4.m1
	IL_0325: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		goto IL_0547;
	IL_032a: br IL_0547

	// 							<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayTextSkippable(gamePlayer.TextPrefabs.EnemyTurn, "Lesson\n" + (gamePlayer.roomSetCounter + 1)));
	IL_032f: ldarg.0
	IL_0330: ldloc.1
	IL_0331: ldloc.1
	IL_0332: ldloc.1
	IL_0333: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_0338: ldfld class AnimatedText TextObjects::EnemyTurn
	IL_033d: ldstr "Lesson\n"
	IL_0342: ldloc.1
	IL_0343: ldfld int32 GamePlayer::roomSetCounter
	IL_0348: ldc.i4.1
	IL_0349: add
	IL_034a: stloc.3
	IL_034b: ldloca.s 3
	IL_034d: call instance string [netstandard]System.Int32::ToString()
	IL_0352: call string [netstandard]System.String::Concat(string, string)
	IL_0357: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayTextSkippable(class AnimatedText, string)
	IL_035c: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0361: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 							<>1__state = 2;
	IL_0366: ldarg.0
	IL_0367: ldc.i4.2
	IL_0368: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 							return true;
	IL_036d: ldc.i4.1
	IL_036e: ret

	// 		<>1__state = -1;
	IL_036f: ldarg.0
	IL_0370: ldc.i4.m1
	IL_0371: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		goto IL_0547;
	IL_0376: br IL_0547

	// 							<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayTextSkippable(gamePlayer.TextPrefabs.EnemyTurn, "Challenge\n" + (gamePlayer.roomSetCounter + 1)));
	IL_037b: ldarg.0
	IL_037c: ldloc.1
	IL_037d: ldloc.1
	IL_037e: ldloc.1
	IL_037f: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_0384: ldfld class AnimatedText TextObjects::EnemyTurn
	IL_0389: ldstr "Challenge\n"
	IL_038e: ldloc.1
	IL_038f: ldfld int32 GamePlayer::roomSetCounter
	IL_0394: ldc.i4.1
	IL_0395: add
	IL_0396: stloc.3
	IL_0397: ldloca.s 3
	IL_0399: call instance string [netstandard]System.Int32::ToString()
	IL_039e: call string [netstandard]System.String::Concat(string, string)
	IL_03a3: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayTextSkippable(class AnimatedText, string)
	IL_03a8: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_03ad: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 							<>1__state = 3;
	IL_03b2: ldarg.0
	IL_03b3: ldc.i4.3
	IL_03b4: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 							return true;
	IL_03b9: ldc.i4.1
	IL_03ba: ret

	// 		<>1__state = -1;
	IL_03bb: ldarg.0
	IL_03bc: ldc.i4.m1
	IL_03bd: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		goto IL_0547;
	IL_03c2: br IL_0547

	// 							<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayTextSkippable(gamePlayer.TextPrefabs.EnemyTurn, "Hunt\n" + (gamePlayer.roomSetCounter + 1)));
	IL_03c7: ldarg.0
	IL_03c8: ldloc.1
	IL_03c9: ldloc.1
	IL_03ca: ldloc.1
	IL_03cb: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_03d0: ldfld class AnimatedText TextObjects::EnemyTurn
	IL_03d5: ldstr "Hunt\n"
	IL_03da: ldloc.1
	IL_03db: ldfld int32 GamePlayer::roomSetCounter
	IL_03e0: ldc.i4.1
	IL_03e1: add
	IL_03e2: stloc.3
	IL_03e3: ldloca.s 3
	IL_03e5: call instance string [netstandard]System.Int32::ToString()
	IL_03ea: call string [netstandard]System.String::Concat(string, string)
	IL_03ef: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayTextSkippable(class AnimatedText, string)
	IL_03f4: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_03f9: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 							<>1__state = 4;
	IL_03fe: ldarg.0
	IL_03ff: ldc.i4.4
	IL_0400: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 							return true;
	IL_0405: ldc.i4.1
	IL_0406: ret

	// 		<>1__state = -1;
	IL_0407: ldarg.0
	IL_0408: ldc.i4.m1
	IL_0409: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		goto IL_0547;
	IL_040e: br IL_0547

	// 							<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayTextSkippable(gamePlayer.TextPrefabs.EnemyTurn, "Training\n" + (gamePlayer.roomSetCounter + 1)));
	IL_0413: ldarg.0
	IL_0414: ldloc.1
	IL_0415: ldloc.1
	IL_0416: ldloc.1
	IL_0417: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_041c: ldfld class AnimatedText TextObjects::EnemyTurn
	IL_0421: ldstr "Training\n"
	IL_0426: ldloc.1
	IL_0427: ldfld int32 GamePlayer::roomSetCounter
	IL_042c: ldc.i4.1
	IL_042d: add
	IL_042e: stloc.3
	IL_042f: ldloca.s 3
	IL_0431: call instance string [netstandard]System.Int32::ToString()
	IL_0436: call string [netstandard]System.String::Concat(string, string)
	IL_043b: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayTextSkippable(class AnimatedText, string)
	IL_0440: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0445: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 							<>1__state = 5;
	IL_044a: ldarg.0
	IL_044b: ldc.i4.5
	IL_044c: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 							return true;
	IL_0451: ldc.i4.1
	IL_0452: ret

	// 		<>1__state = -1;
	IL_0453: ldarg.0
	IL_0454: ldc.i4.m1
	IL_0455: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		goto IL_0547;
	IL_045a: br IL_0547

	// 					<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayTextSkippable(gamePlayer.TextPrefabs.EnemyTurn, "Training\n" + (gamePlayer.roomSetCounter + 1)));
	IL_045f: ldarg.0
	IL_0460: ldloc.1
	IL_0461: ldloc.1
	IL_0462: ldloc.1
	IL_0463: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_0468: ldfld class AnimatedText TextObjects::EnemyTurn
	IL_046d: ldstr "Training\n"
	IL_0472: ldloc.1
	IL_0473: ldfld int32 GamePlayer::roomSetCounter
	IL_0478: ldc.i4.1
	IL_0479: add
	IL_047a: stloc.3
	IL_047b: ldloca.s 3
	IL_047d: call instance string [netstandard]System.Int32::ToString()
	IL_0482: call string [netstandard]System.String::Concat(string, string)
	IL_0487: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayTextSkippable(class AnimatedText, string)
	IL_048c: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0491: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 					<>1__state = 6;
	IL_0496: ldarg.0
	IL_0497: ldc.i4.6
	IL_0498: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 					return true;
	IL_049d: ldc.i4.1
	IL_049e: ret

	// 		<>1__state = -1;
	IL_049f: ldarg.0
	IL_04a0: ldc.i4.m1
	IL_04a1: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		goto IL_0547;
	IL_04a6: br IL_0547

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayTextSkippable(gamePlayer.TextPrefabs.EnemyTurn, "Charge!\nEnemy Turn"));
	IL_04ab: ldarg.0
	IL_04ac: ldloc.1
	IL_04ad: ldloc.1
	IL_04ae: ldloc.1
	IL_04af: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_04b4: ldfld class AnimatedText TextObjects::EnemyTurn
	IL_04b9: ldstr "Charge!\nEnemy Turn"
	IL_04be: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayTextSkippable(class AnimatedText, string)
	IL_04c3: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_04c8: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 7;
	IL_04cd: ldarg.0
	IL_04ce: ldc.i4.7
	IL_04cf: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_04d4: ldc.i4.1
	IL_04d5: ret

	// 		<>1__state = -1;
	IL_04d6: ldarg.0
	IL_04d7: ldc.i4.m1
	IL_04d8: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		goto IL_0547;
	IL_04dd: br.s IL_0547

	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.SpawnHiddenEnemies(detected: false));
	IL_04df: ldarg.0
	IL_04e0: ldloc.1
	IL_04e1: ldloc.1
	IL_04e2: ldc.i4.0
	IL_04e3: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::SpawnHiddenEnemies(bool)
	IL_04e8: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_04ed: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 		<>1__state = 8;
	IL_04f2: ldarg.0
	IL_04f3: ldc.i4.8
	IL_04f4: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		return true;
	IL_04f9: ldc.i4.1
	IL_04fa: ret

	// 		<>1__state = -1;
	IL_04fb: ldarg.0
	IL_04fc: ldc.i4.m1
	IL_04fd: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		if ((bool)gamePlayer.TextPrefabs.EnemyTurn)
	IL_0502: ldloc.1
	IL_0503: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_0508: ldfld class AnimatedText TextObjects::EnemyTurn
	IL_050d: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0512: brfalse.s IL_0547

	// 			<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayTextSkippable(gamePlayer.TextPrefabs.EnemyTurn, "Enemy Turn"));
	IL_0514: ldarg.0
	IL_0515: ldloc.1
	IL_0516: ldloc.1
	IL_0517: ldloc.1
	IL_0518: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_051d: ldfld class AnimatedText TextObjects::EnemyTurn
	IL_0522: ldstr "Enemy Turn"
	IL_0527: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayTextSkippable(class AnimatedText, string)
	IL_052c: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0531: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 			<>1__state = 9;
	IL_0536: ldarg.0
	IL_0537: ldc.i4.s 9
	IL_0539: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 			return true;
	IL_053e: ldc.i4.1
	IL_053f: ret

	// 		<>1__state = -1;
	IL_0540: ldarg.0
	IL_0541: ldc.i4.m1
	IL_0542: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'

	// 		<currentEnemy>5__2 = null;
	IL_0547: ldarg.0
	IL_0548: ldnull
	IL_0549: stfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	// 		gamePlayer.CurrentStage = GameStage.EnemyTurn;
	IL_054e: ldloc.1
	IL_054f: ldc.i4.4
	IL_0550: stfld valuetype GameStage GamePlayer::CurrentStage
	// 		gamePlayer.chargeTurn = ambushTurn;
	IL_0555: ldloc.1
	IL_0556: ldarg.0
	IL_0557: ldfld bool GamePlayer/'<EnemyTurn>d__173'::ambushTurn
	IL_055c: stfld bool GamePlayer::chargeTurn
	// 		gamePlayer.currentEnemies.Clear();
	IL_0561: ldloc.1
	IL_0562: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_0567: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Clear()
	// 		gamePlayer.currentEnemies.AddRange(gamePlayer.CurrentRoom.CurrentEnemies);
	IL_056c: ldloc.1
	IL_056d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_0572: ldloc.1
	IL_0573: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_0578: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_057d: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::AddRange(class [netstandard]System.Collections.Generic.IEnumerable`1<!0>)
	// 		<i>5__3 = gamePlayer.currentEnemyIndex;
	IL_0582: ldarg.0
	IL_0583: ldloc.1
	IL_0584: ldfld int32 GamePlayer::currentEnemyIndex
	IL_0589: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<i>5__3'
	// 		goto IL_9297;
	IL_058e: br IL_9297

	// 			<canDoRegularAttack>5__4 = true;
	IL_0593: ldarg.0
	IL_0594: ldc.i4.1
	IL_0595: stfld bool GamePlayer/'<EnemyTurn>d__173'::'<canDoRegularAttack>5__4'
	// 			<currentEnemy>5__2 = gamePlayer.currentEnemies[<i>5__3];
	IL_059a: ldarg.0
	IL_059b: ldloc.1
	IL_059c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_05a1: ldarg.0
	IL_05a2: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<i>5__3'
	IL_05a7: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_05ac: stfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	// 			gamePlayer.currentEnemyIndex = gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(gamePlayer.currentEnemies[<i>5__3]);
	IL_05b1: ldloc.1
	IL_05b2: ldloc.1
	IL_05b3: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_05b8: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_05bd: ldloc.1
	IL_05be: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_05c3: ldarg.0
	IL_05c4: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<i>5__3'
	IL_05c9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_05ce: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_05d3: stfld int32 GamePlayer::currentEnemyIndex
	// 			if ((bool)<currentEnemy>5__2 && (!ambushTurn || <currentEnemy>5__2.Model.Charge))
	IL_05d8: ldarg.0
	IL_05d9: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_05de: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_05e3: brfalse IL_9287

	IL_05e8: ldarg.0
	IL_05e9: ldfld bool GamePlayer/'<EnemyTurn>d__173'::ambushTurn
	IL_05ee: brfalse.s IL_0605

	// 				if (!gamePlayer.TutorialSetup.TutorialActive)
	IL_05f0: ldarg.0
	IL_05f1: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_05f6: ldfld class Enemy InGameEnemy::Model
	IL_05fb: ldfld bool Enemy::Charge
	IL_0600: brfalse IL_9287

	IL_0605: ldloc.1
	IL_0606: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_060b: ldfld bool TutorialObjects::TutorialActive
	IL_0610: brtrue.s IL_061a

	// 					gamePlayer.SaveGame(GameOver: false, newSave: true);
	IL_0612: ldloc.1
	IL_0613: ldc.i4.0
	IL_0614: ldc.i4.1
	IL_0615: call instance void GamePlayer::SaveGame(bool, bool)

	// 				if (<currentEnemy>5__2.Specials.Length != 0)
	IL_061a: ldarg.0
	IL_061b: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_0620: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_0625: ldlen
	IL_0626: brfalse IL_0859

	// 					for (int num10 = 0; num10 < <currentEnemy>5__2.Specials.Length; num10++)
	IL_062b: ldc.i4.0
	IL_062c: stloc.s 4
	// 						if (gamePlayer.SpecialConditionsMet(<currentEnemy>5__2, num10, skipFirstCondition: false))
	IL_062e: br IL_0845
	// loop start (head: IL_0845)
		IL_0633: ldloc.1
		IL_0634: ldarg.0
		IL_0635: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_063a: ldloc.s 4
		IL_063c: ldc.i4.0
		IL_063d: call instance bool GamePlayer::SpecialConditionsMet(class InGameEnemy, int32, bool)
		IL_0642: brfalse.s IL_06ae

		// 							if (gamePlayer.CanDoSpecial(<currentEnemy>5__2, num10))
		IL_0644: ldloc.1
		IL_0645: ldarg.0
		IL_0646: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_064b: ldloc.s 4
		IL_064d: call instance bool GamePlayer::CanDoSpecial(class InGameEnemy, int32)
		IL_0652: brfalse IL_083f

		// 								if (!<currentEnemy>5__2.SpecialsToActivate.Contains(num10))
		IL_0657: ldarg.0
		IL_0658: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_065d: ldfld class [netstandard]System.Collections.Generic.List`1<int32> InGameEnemy::SpecialsToActivate
		IL_0662: ldloc.s 4
		IL_0664: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<int32>::Contains(!0)
		IL_0669: brtrue.s IL_067d

		// 									<currentEnemy>5__2.SpecialsToActivate.Add(num10);
		IL_066b: ldarg.0
		IL_066c: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_0671: ldfld class [netstandard]System.Collections.Generic.List`1<int32> InGameEnemy::SpecialsToActivate
		IL_0676: ldloc.s 4
		IL_0678: callvirt instance void class [netstandard]System.Collections.Generic.List`1<int32>::Add(!0)

		// 								if (<currentEnemy>5__2.Specials[num10].UseOnlyOnce)
		IL_067d: ldarg.0
		IL_067e: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_0683: ldfld class EnemySpecial[] InGameEnemy::Specials
		IL_0688: ldloc.s 4
		IL_068a: ldelem.ref
		IL_068b: ldfld bool EnemySpecial::UseOnlyOnce
		IL_0690: brfalse IL_083f

		// 									<currentEnemy>5__2.Specials[num10].TriggerValue = -1;
		IL_0695: ldarg.0
		IL_0696: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_069b: ldfld class EnemySpecial[] InGameEnemy::Specials
		IL_06a0: ldloc.s 4
		IL_06a2: ldelem.ref
		IL_06a3: ldc.i4.m1
		IL_06a4: stfld int32 EnemySpecial::TriggerValue
		// 							if (!gamePlayer.CanDoSpecial(<currentEnemy>5__2, num10))
		IL_06a9: br IL_083f

		IL_06ae: ldloc.1
		IL_06af: ldarg.0
		IL_06b0: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_06b5: ldloc.s 4
		IL_06b7: call instance bool GamePlayer::CanDoSpecial(class InGameEnemy, int32)
		IL_06bc: brfalse IL_083f

		// 							if ((<currentEnemy>5__2.Specials[num10].Trigger == SpecialTriggerings.AfterTurnX || <currentEnemy>5__2.Specials[num10].Trigger == SpecialTriggerings.BeforeTurnX || <currentEnemy>5__2.Specials[num10].Trigger == SpecialTriggerings.EveryXTurn) && <currentEnemy>5__2.Specials[num10].TriggerValue > 0)
		IL_06c1: ldarg.0
		IL_06c2: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_06c7: ldfld class EnemySpecial[] InGameEnemy::Specials
		IL_06cc: ldloc.s 4
		IL_06ce: ldelem.ref
		IL_06cf: ldfld valuetype SpecialTriggerings EnemySpecial::Trigger
		IL_06d4: ldc.i4.s 13
		IL_06d6: beq.s IL_0705

		IL_06d8: ldarg.0
		IL_06d9: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_06de: ldfld class EnemySpecial[] InGameEnemy::Specials
		IL_06e3: ldloc.s 4
		IL_06e5: ldelem.ref
		IL_06e6: ldfld valuetype SpecialTriggerings EnemySpecial::Trigger
		IL_06eb: ldc.i4.s 12
		IL_06ed: beq.s IL_0705

		IL_06ef: ldarg.0
		IL_06f0: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_06f5: ldfld class EnemySpecial[] InGameEnemy::Specials
		IL_06fa: ldloc.s 4
		IL_06fc: ldelem.ref
		IL_06fd: ldfld valuetype SpecialTriggerings EnemySpecial::Trigger
		IL_0702: ldc.i4.1
		IL_0703: bne.un.s IL_0736

		IL_0705: ldarg.0
		IL_0706: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_070b: ldfld class EnemySpecial[] InGameEnemy::Specials
		IL_0710: ldloc.s 4
		IL_0712: ldelem.ref
		IL_0713: ldfld int32 EnemySpecial::TriggerValue
		IL_0718: ldc.i4.0
		IL_0719: ble.s IL_0736

		// 								<currentEnemy>5__2.Specials[num10].TriggerValue--;
		IL_071b: ldarg.0
		IL_071c: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_0721: ldfld class EnemySpecial[] InGameEnemy::Specials
		IL_0726: ldloc.s 4
		IL_0728: ldelem.ref
		IL_0729: dup
		IL_072a: ldfld int32 EnemySpecial::TriggerValue
		IL_072f: ldc.i4.1
		IL_0730: sub
		IL_0731: stfld int32 EnemySpecial::TriggerValue

		// 							if (<currentEnemy>5__2.Specials[num10].ExtraConditions == null || <currentEnemy>5__2.Specials[num10].ExtraConditions.Length == 0)
		IL_0736: ldarg.0
		IL_0737: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_073c: ldfld class EnemySpecial[] InGameEnemy::Specials
		IL_0741: ldloc.s 4
		IL_0743: ldelem.ref
		IL_0744: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
		IL_0749: brfalse IL_083f

		IL_074e: ldarg.0
		IL_074f: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_0754: ldfld class EnemySpecial[] InGameEnemy::Specials
		IL_0759: ldloc.s 4
		IL_075b: ldelem.ref
		IL_075c: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
		IL_0761: ldlen
		IL_0762: brfalse IL_083f

		// 							for (int num11 = 0; num11 < <currentEnemy>5__2.Specials[num10].ExtraConditions.Length; num11++)
		IL_0767: ldc.i4.0
		IL_0768: stloc.s 5
		// 								if ((<currentEnemy>5__2.Specials[num10].ExtraConditions[num11].Trigger == SpecialTriggerings.AfterTurnX || <currentEnemy>5__2.Specials[num10].ExtraConditions[num11].Trigger == SpecialTriggerings.BeforeTurnX || <currentEnemy>5__2.Specials[num10].ExtraConditions[num11].Trigger == SpecialTriggerings.EveryXTurn) && <currentEnemy>5__2.Specials[num10].ExtraConditions[num11].TriggerValue > 0)
		IL_076a: br IL_0823
		// loop start (head: IL_0823)
			IL_076f: ldarg.0
			IL_0770: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
			IL_0775: ldfld class EnemySpecial[] InGameEnemy::Specials
			IL_077a: ldloc.s 4
			IL_077c: ldelem.ref
			IL_077d: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
			IL_0782: ldloc.s 5
			IL_0784: ldelema EnemySpecialCondition
			IL_0789: ldfld valuetype SpecialTriggerings EnemySpecialCondition::Trigger
			IL_078e: ldc.i4.s 13
			IL_0790: beq.s IL_07d7

			IL_0792: ldarg.0
			IL_0793: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
			IL_0798: ldfld class EnemySpecial[] InGameEnemy::Specials
			IL_079d: ldloc.s 4
			IL_079f: ldelem.ref
			IL_07a0: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
			IL_07a5: ldloc.s 5
			IL_07a7: ldelema EnemySpecialCondition
			IL_07ac: ldfld valuetype SpecialTriggerings EnemySpecialCondition::Trigger
			IL_07b1: ldc.i4.s 12
			IL_07b3: beq.s IL_07d7

			IL_07b5: ldarg.0
			IL_07b6: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
			IL_07bb: ldfld class EnemySpecial[] InGameEnemy::Specials
			IL_07c0: ldloc.s 4
			IL_07c2: ldelem.ref
			IL_07c3: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
			IL_07c8: ldloc.s 5
			IL_07ca: ldelema EnemySpecialCondition
			IL_07cf: ldfld valuetype SpecialTriggerings EnemySpecialCondition::Trigger
			IL_07d4: ldc.i4.1
			IL_07d5: bne.un.s IL_081d

			IL_07d7: ldarg.0
			IL_07d8: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
			IL_07dd: ldfld class EnemySpecial[] InGameEnemy::Specials
			IL_07e2: ldloc.s 4
			IL_07e4: ldelem.ref
			IL_07e5: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
			IL_07ea: ldloc.s 5
			IL_07ec: ldelema EnemySpecialCondition
			IL_07f1: ldfld int32 EnemySpecialCondition::TriggerValue
			IL_07f6: ldc.i4.0
			IL_07f7: ble.s IL_081d

			// 									<currentEnemy>5__2.Specials[num10].ExtraConditions[num11].TriggerValue--;
			IL_07f9: ldarg.0
			IL_07fa: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
			IL_07ff: ldfld class EnemySpecial[] InGameEnemy::Specials
			IL_0804: ldloc.s 4
			IL_0806: ldelem.ref
			IL_0807: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
			IL_080c: ldloc.s 5
			IL_080e: ldelema EnemySpecialCondition
			IL_0813: ldflda int32 EnemySpecialCondition::TriggerValue
			IL_0818: dup
			IL_0819: ldind.i4
			IL_081a: ldc.i4.1
			IL_081b: sub
			IL_081c: stind.i4

			// 							for (int num11 = 0; num11 < <currentEnemy>5__2.Specials[num10].ExtraConditions.Length; num11++)
			IL_081d: ldloc.s 5
			IL_081f: ldc.i4.1
			IL_0820: add
			IL_0821: stloc.s 5

			// 							for (int num11 = 0; num11 < <currentEnemy>5__2.Specials[num10].ExtraConditions.Length; num11++)
			IL_0823: ldloc.s 5
			IL_0825: ldarg.0
			IL_0826: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
			IL_082b: ldfld class EnemySpecial[] InGameEnemy::Specials
			IL_0830: ldloc.s 4
			IL_0832: ldelem.ref
			IL_0833: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
			IL_0838: ldlen
			IL_0839: conv.i4
			IL_083a: blt IL_076f
		// end loop

		// 					for (int num10 = 0; num10 < <currentEnemy>5__2.Specials.Length; num10++)
		IL_083f: ldloc.s 4
		IL_0841: ldc.i4.1
		IL_0842: add
		IL_0843: stloc.s 4

		// 					for (int num10 = 0; num10 < <currentEnemy>5__2.Specials.Length; num10++)
		IL_0845: ldloc.s 4
		IL_0847: ldarg.0
		IL_0848: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_084d: ldfld class EnemySpecial[] InGameEnemy::Specials
		IL_0852: ldlen
		IL_0853: conv.i4
		IL_0854: blt IL_0633
	// end loop

	// 				if (<currentEnemy>5__2.QueuedSpecialsToActivate.Count > 0)
	IL_0859: ldarg.0
	IL_085a: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_085f: ldfld class [netstandard]System.Collections.Generic.List`1<int32> InGameEnemy::QueuedSpecialsToActivate
	IL_0864: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<int32>::get_Count()
	IL_0869: ldc.i4.0
	IL_086a: ble.s IL_0897

	// 					<currentEnemy>5__2.SpecialsToActivate.AddRange(<currentEnemy>5__2.QueuedSpecialsToActivate);
	IL_086c: ldarg.0
	IL_086d: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_0872: ldfld class [netstandard]System.Collections.Generic.List`1<int32> InGameEnemy::SpecialsToActivate
	IL_0877: ldarg.0
	IL_0878: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_087d: ldfld class [netstandard]System.Collections.Generic.List`1<int32> InGameEnemy::QueuedSpecialsToActivate
	IL_0882: callvirt instance void class [netstandard]System.Collections.Generic.List`1<int32>::AddRange(class [netstandard]System.Collections.Generic.IEnumerable`1<!0>)
	// 					<currentEnemy>5__2.QueuedSpecialsToActivate.Clear();
	IL_0887: ldarg.0
	IL_0888: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_088d: ldfld class [netstandard]System.Collections.Generic.List`1<int32> InGameEnemy::QueuedSpecialsToActivate
	IL_0892: callvirt instance void class [netstandard]System.Collections.Generic.List`1<int32>::Clear()

	// 				<tmpSpecialsToActivate>5__5 = new List<int>();
	IL_0897: ldarg.0
	IL_0898: newobj instance void class [netstandard]System.Collections.Generic.List`1<int32>::.ctor()
	IL_089d: stfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	// 				for (int num12 = <currentEnemy>5__2.SpecialsToActivate.Count - 1; num12 >= 0; num12--)
	IL_08a2: ldarg.0
	IL_08a3: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_08a8: ldfld class [netstandard]System.Collections.Generic.List`1<int32> InGameEnemy::SpecialsToActivate
	IL_08ad: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<int32>::get_Count()
	IL_08b2: ldc.i4.1
	IL_08b3: sub
	IL_08b4: stloc.s 6
	// 					<tmpSpecialsToActivate>5__5.Add(<currentEnemy>5__2.SpecialsToActivate[num12]);
	IL_08b6: br.s IL_08db
	// loop start (head: IL_08db)
		IL_08b8: ldarg.0
		IL_08b9: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
		IL_08be: ldarg.0
		IL_08bf: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_08c4: ldfld class [netstandard]System.Collections.Generic.List`1<int32> InGameEnemy::SpecialsToActivate
		IL_08c9: ldloc.s 6
		IL_08cb: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
		IL_08d0: callvirt instance void class [netstandard]System.Collections.Generic.List`1<int32>::Add(!0)
		// 				for (int num12 = <currentEnemy>5__2.SpecialsToActivate.Count - 1; num12 >= 0; num12--)
		IL_08d5: ldloc.s 6
		IL_08d7: ldc.i4.1
		IL_08d8: sub
		IL_08d9: stloc.s 6

		// 				for (int num12 = <currentEnemy>5__2.SpecialsToActivate.Count - 1; num12 >= 0; num12--)
		IL_08db: ldloc.s 6
		IL_08dd: ldc.i4.0
		IL_08de: bge.s IL_08b8
	// end loop

	// 				<currentEnemy>5__2.SpecialsToActivate.Clear();
	IL_08e0: ldarg.0
	IL_08e1: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_08e6: ldfld class [netstandard]System.Collections.Generic.List`1<int32> InGameEnemy::SpecialsToActivate
	IL_08eb: callvirt instance void class [netstandard]System.Collections.Generic.List`1<int32>::Clear()
	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.ActivateOnHealthChangeSpecials(<currentEnemy>5__2));
	IL_08f0: ldarg.0
	IL_08f1: ldloc.1
	IL_08f2: ldloc.1
	IL_08f3: ldarg.0
	IL_08f4: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_08f9: ldc.i4.0
	IL_08fa: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::ActivateOnHealthChangeSpecials(class InGameEnemy, bool)
	IL_08ff: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0904: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 10;
	IL_0909: ldarg.0
	IL_090a: ldc.i4.s 10
	IL_090c: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_0911: ldc.i4.1
	IL_0912: ret

	// 		<>1__state = -1;
	IL_0913: ldarg.0
	IL_0914: ldc.i4.m1
	IL_0915: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		if (<currentEnemy>5__2.Stunned > 0)
	IL_091a: ldarg.0
	IL_091b: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_0920: ldfld int32 InGameEnemy::Stunned
	IL_0925: ldc.i4.0
	IL_0926: ble IL_1832

	// 			if (<tmpSpecialsToActivate>5__5.Count > 0)
	IL_092b: ldarg.0
	IL_092c: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_0931: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<int32>::get_Count()
	IL_0936: ldc.i4.0
	IL_0937: ble IL_11b8

	// 				<x>5__6 = <tmpSpecialsToActivate>5__5.Count - 1;
	IL_093c: ldarg.0
	IL_093d: ldarg.0
	IL_093e: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_0943: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<int32>::get_Count()
	IL_0948: ldc.i4.1
	IL_0949: sub
	IL_094a: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	// 				goto IL_11ac;
	IL_094f: br IL_11ac

	// 			if (gamePlayer.CanDoSpecial(<currentEnemy>5__2, <tmpSpecialsToActivate>5__5[<x>5__6]))
	IL_0954: ldloc.1
	IL_0955: ldarg.0
	IL_0956: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_095b: ldarg.0
	IL_095c: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_0961: ldarg.0
	IL_0962: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_0967: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_096c: call instance bool GamePlayer::CanDoSpecial(class InGameEnemy, int32)
	IL_0971: brfalse IL_119c

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.ActivateEnemySpecial(<currentEnemy>5__2, <tmpSpecialsToActivate>5__5[<x>5__6]));
	IL_0976: ldarg.0
	IL_0977: ldloc.1
	IL_0978: ldloc.1
	IL_0979: ldarg.0
	IL_097a: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_097f: ldarg.0
	IL_0980: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_0985: ldarg.0
	IL_0986: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_098b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_0990: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::ActivateEnemySpecial(class InGameEnemy, int32)
	IL_0995: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_099a: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 11;
	IL_099f: ldarg.0
	IL_09a0: ldc.i4.s 11
	IL_09a2: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_09a7: ldc.i4.1
	IL_09a8: ret

	// 		<>1__state = -1;
	IL_09a9: ldarg.0
	IL_09aa: ldc.i4.m1
	IL_09ab: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		if (<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].OverrideAttack && gamePlayer.EnemySpecialHappened)
	IL_09b0: ldarg.0
	IL_09b1: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_09b6: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_09bb: ldarg.0
	IL_09bc: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_09c1: ldarg.0
	IL_09c2: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_09c7: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_09cc: ldelem.ref
	IL_09cd: ldfld bool EnemySpecial::OverrideAttack
	IL_09d2: brfalse.s IL_09e3

	IL_09d4: ldloc.1
	IL_09d5: ldfld bool GamePlayer::EnemySpecialHappened
	IL_09da: brfalse.s IL_09e3

	// 			<canDoRegularAttack>5__4 = false;
	IL_09dc: ldarg.0
	IL_09dd: ldc.i4.0
	IL_09de: stfld bool GamePlayer/'<EnemyTurn>d__173'::'<canDoRegularAttack>5__4'

	// 		if (<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].Trigger == SpecialTriggerings.EveryXTurn)
	IL_09e3: ldarg.0
	IL_09e4: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_09e9: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_09ee: ldarg.0
	IL_09ef: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_09f4: ldarg.0
	IL_09f5: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_09fa: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_09ff: ldelem.ref
	IL_0a00: ldfld valuetype SpecialTriggerings EnemySpecial::Trigger
	IL_0a05: ldc.i4.1
	IL_0a06: bne.un IL_0aa4

	// 			if (!<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].UseOnlyOnce)
	IL_0a0b: ldarg.0
	IL_0a0c: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_0a11: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_0a16: ldarg.0
	IL_0a17: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_0a1c: ldarg.0
	IL_0a1d: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_0a22: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_0a27: ldelem.ref
	IL_0a28: ldfld bool EnemySpecial::UseOnlyOnce
	IL_0a2d: brtrue.s IL_0a7a

	// 				<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].TriggerValue = <currentEnemy>5__2.Model.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].TriggerValue;
	IL_0a2f: ldarg.0
	IL_0a30: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_0a35: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_0a3a: ldarg.0
	IL_0a3b: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_0a40: ldarg.0
	IL_0a41: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_0a46: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_0a4b: ldelem.ref
	IL_0a4c: ldarg.0
	IL_0a4d: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_0a52: ldfld class Enemy InGameEnemy::Model
	IL_0a57: ldfld class EnemySpecial[] Enemy::Specials
	IL_0a5c: ldarg.0
	IL_0a5d: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_0a62: ldarg.0
	IL_0a63: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_0a68: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_0a6d: ldelem.ref
	IL_0a6e: ldfld int32 EnemySpecial::TriggerValue
	IL_0a73: stfld int32 EnemySpecial::TriggerValue
	// 				<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].TriggerValue--;
	IL_0a78: br.s IL_0aa4

	IL_0a7a: ldarg.0
	IL_0a7b: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_0a80: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_0a85: ldarg.0
	IL_0a86: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_0a8b: ldarg.0
	IL_0a8c: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_0a91: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_0a96: ldelem.ref
	IL_0a97: dup
	IL_0a98: ldfld int32 EnemySpecial::TriggerValue
	IL_0a9d: ldc.i4.1
	IL_0a9e: sub
	IL_0a9f: stfld int32 EnemySpecial::TriggerValue

	// 		if (<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions != null && <currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions.Length != 0)
	IL_0aa4: ldarg.0
	IL_0aa5: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_0aaa: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_0aaf: ldarg.0
	IL_0ab0: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_0ab5: ldarg.0
	IL_0ab6: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_0abb: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_0ac0: ldelem.ref
	IL_0ac1: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
	IL_0ac6: brfalse IL_0c1a

	IL_0acb: ldarg.0
	IL_0acc: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_0ad1: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_0ad6: ldarg.0
	IL_0ad7: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_0adc: ldarg.0
	IL_0add: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_0ae2: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_0ae7: ldelem.ref
	IL_0ae8: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
	IL_0aed: ldlen
	IL_0aee: brfalse IL_0c1a

	// 			for (int num2 = 0; num2 < <currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions.Length; num2++)
	IL_0af3: ldc.i4.0
	IL_0af4: stloc.s 7
	// 				if (<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions[num2].Trigger == SpecialTriggerings.EveryXTurn)
	IL_0af6: br IL_0bef
	// loop start (head: IL_0bef)
		IL_0afb: ldarg.0
		IL_0afc: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_0b01: ldfld class EnemySpecial[] InGameEnemy::Specials
		IL_0b06: ldarg.0
		IL_0b07: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
		IL_0b0c: ldarg.0
		IL_0b0d: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_0b12: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
		IL_0b17: ldelem.ref
		IL_0b18: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
		IL_0b1d: ldloc.s 7
		IL_0b1f: ldelema EnemySpecialCondition
		IL_0b24: ldfld valuetype SpecialTriggerings EnemySpecialCondition::Trigger
		IL_0b29: ldc.i4.1
		IL_0b2a: bne.un IL_0be9

		// 					if (!<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].UseOnlyOnce)
		IL_0b2f: ldarg.0
		IL_0b30: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_0b35: ldfld class EnemySpecial[] InGameEnemy::Specials
		IL_0b3a: ldarg.0
		IL_0b3b: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
		IL_0b40: ldarg.0
		IL_0b41: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_0b46: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
		IL_0b4b: ldelem.ref
		IL_0b4c: ldfld bool EnemySpecial::UseOnlyOnce
		IL_0b51: brtrue.s IL_0bb6

		// 						<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions[num2].TriggerValue = <currentEnemy>5__2.Model.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions[num2].TriggerValue;
		IL_0b53: ldarg.0
		IL_0b54: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_0b59: ldfld class EnemySpecial[] InGameEnemy::Specials
		IL_0b5e: ldarg.0
		IL_0b5f: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
		IL_0b64: ldarg.0
		IL_0b65: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_0b6a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
		IL_0b6f: ldelem.ref
		IL_0b70: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
		IL_0b75: ldloc.s 7
		IL_0b77: ldelema EnemySpecialCondition
		IL_0b7c: ldarg.0
		IL_0b7d: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_0b82: ldfld class Enemy InGameEnemy::Model
		IL_0b87: ldfld class EnemySpecial[] Enemy::Specials
		IL_0b8c: ldarg.0
		IL_0b8d: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
		IL_0b92: ldarg.0
		IL_0b93: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_0b98: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
		IL_0b9d: ldelem.ref
		IL_0b9e: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
		IL_0ba3: ldloc.s 7
		IL_0ba5: ldelema EnemySpecialCondition
		IL_0baa: ldfld int32 EnemySpecialCondition::TriggerValue
		IL_0baf: stfld int32 EnemySpecialCondition::TriggerValue
		// 						<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions[num2].TriggerValue--;
		IL_0bb4: br.s IL_0be9

		IL_0bb6: ldarg.0
		IL_0bb7: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_0bbc: ldfld class EnemySpecial[] InGameEnemy::Specials
		IL_0bc1: ldarg.0
		IL_0bc2: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
		IL_0bc7: ldarg.0
		IL_0bc8: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_0bcd: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
		IL_0bd2: ldelem.ref
		IL_0bd3: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
		IL_0bd8: ldloc.s 7
		IL_0bda: ldelema EnemySpecialCondition
		IL_0bdf: ldflda int32 EnemySpecialCondition::TriggerValue
		IL_0be4: dup
		IL_0be5: ldind.i4
		IL_0be6: ldc.i4.1
		IL_0be7: sub
		IL_0be8: stind.i4

		// 			for (int num2 = 0; num2 < <currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions.Length; num2++)
		IL_0be9: ldloc.s 7
		IL_0beb: ldc.i4.1
		IL_0bec: add
		IL_0bed: stloc.s 7

		// 			for (int num2 = 0; num2 < <currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions.Length; num2++)
		IL_0bef: ldloc.s 7
		IL_0bf1: ldarg.0
		IL_0bf2: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_0bf7: ldfld class EnemySpecial[] InGameEnemy::Specials
		IL_0bfc: ldarg.0
		IL_0bfd: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
		IL_0c02: ldarg.0
		IL_0c03: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_0c08: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
		IL_0c0d: ldelem.ref
		IL_0c0e: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
		IL_0c13: ldlen
		IL_0c14: conv.i4
		IL_0c15: blt IL_0afb
	// end loop

	// 		<tmpSpecialsToActivate>5__5.RemoveAt(<x>5__6);
	IL_0c1a: ldarg.0
	IL_0c1b: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_0c20: ldarg.0
	IL_0c21: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_0c26: callvirt instance void class [netstandard]System.Collections.Generic.List`1<int32>::RemoveAt(int32)
	// 		gamePlayer.triggeredEffects = 0;
	IL_0c2b: ldloc.1
	IL_0c2c: ldc.i4.0
	IL_0c2d: stfld int32 GamePlayer::triggeredEffects
	// 		if (gamePlayer.Stats.HiddenStatsEffectsToTrigger != null && gamePlayer.Stats.HiddenStatsEffectsToTrigger.Count > 0)
	IL_0c32: ldloc.1
	IL_0c33: ldfld class PlayerStats GamePlayer::Stats
	IL_0c38: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_0c3d: brfalse IL_0f41

	IL_0c42: ldloc.1
	IL_0c43: ldfld class PlayerStats GamePlayer::Stats
	IL_0c48: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_0c4d: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Count()
	IL_0c52: ldc.i4.0
	IL_0c53: ble IL_0f41

	// 			<effectCard>5__7 = null;
	IL_0c58: ldarg.0
	IL_0c59: ldnull
	IL_0c5a: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 			<h>5__8 = 0;
	IL_0c5f: ldarg.0
	IL_0c60: ldc.i4.0
	IL_0c61: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	// 			goto IL_0f0f;
	IL_0c66: br IL_0f0f

	// 			if (gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].Effects != null)
	IL_0c6b: ldloc.1
	IL_0c6c: ldfld class PlayerStats GamePlayer::Stats
	IL_0c71: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_0c76: ldarg.0
	IL_0c77: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_0c7c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_0c81: ldfld class Card VariableTriggeredEffect::Effects
	IL_0c86: ldnull
	IL_0c87: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0c8c: brfalse IL_0d69

	// 				<effectCard>5__7 = gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].Effects.SpawnCard(instantiate: true);
	IL_0c91: ldarg.0
	IL_0c92: ldloc.1
	IL_0c93: ldfld class PlayerStats GamePlayer::Stats
	IL_0c98: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_0c9d: ldarg.0
	IL_0c9e: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_0ca3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_0ca8: ldfld class Card VariableTriggeredEffect::Effects
	IL_0cad: ldc.i4.1
	IL_0cae: callvirt instance class InGameCard Card::SpawnCard(bool)
	IL_0cb3: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				if ((bool)gamePlayer.TextPrefabs.EnemySpecial)
	IL_0cb8: ldloc.1
	IL_0cb9: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_0cbe: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_0cc3: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0cc8: brfalse.s IL_0d2e

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, <effectCard>5__7.Model.InGameName, gamePlayer.PlayedCardPos.position + new Vector3(0f, gamePlayer.effectsTextYOffset * (float)<h>5__8 + gamePlayer.effectsTextYOffset * (float)gamePlayer.triggeredEffects, 0f)));
	IL_0cca: ldloc.1
	IL_0ccb: ldloc.1
	IL_0ccc: ldloc.1
	IL_0ccd: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_0cd2: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_0cd7: ldarg.0
	IL_0cd8: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_0cdd: ldfld class Card InGameCard::Model
	IL_0ce2: ldfld string Card::InGameName
	IL_0ce7: ldloc.1
	IL_0ce8: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_0ced: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_0cf2: ldc.r4 0.0
	IL_0cf7: ldloc.1
	IL_0cf8: ldfld float32 GamePlayer::effectsTextYOffset
	IL_0cfd: ldarg.0
	IL_0cfe: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_0d03: conv.r4
	IL_0d04: mul
	IL_0d05: ldloc.1
	IL_0d06: ldfld float32 GamePlayer::effectsTextYOffset
	IL_0d0b: ldloc.1
	IL_0d0c: ldfld int32 GamePlayer::triggeredEffects
	IL_0d11: conv.r4
	IL_0d12: mul
	IL_0d13: add
	IL_0d14: ldc.r4 0.0
	IL_0d19: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_0d1e: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_0d23: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_0d28: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0d2d: pop

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayCard(<effectCard>5__7, specialUse: true, ignoreChain: true));
	IL_0d2e: ldarg.0
	IL_0d2f: ldloc.1
	IL_0d30: ldloc.1
	IL_0d31: ldarg.0
	IL_0d32: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_0d37: ldc.i4.1
	IL_0d38: ldc.i4.1
	IL_0d39: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayCard(class InGameCard, bool, bool)
	IL_0d3e: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0d43: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 12;
	IL_0d48: ldarg.0
	IL_0d49: ldc.i4.s 12
	IL_0d4b: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_0d50: ldc.i4.1
	IL_0d51: ret

	// 		<>1__state = -1;
	IL_0d52: ldarg.0
	IL_0d53: ldc.i4.m1
	IL_0d54: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		Object.Destroy(<effectCard>5__7.gameObject);
	IL_0d59: ldarg.0
	IL_0d5a: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_0d5f: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_0d64: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.AddLootFromEnemy(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].UnlockedLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].UpgradeMessage));
	IL_0d69: ldarg.0
	IL_0d6a: ldloc.1
	IL_0d6b: ldloc.1
	IL_0d6c: ldloc.1
	IL_0d6d: ldfld class PlayerStats GamePlayer::Stats
	IL_0d72: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_0d77: ldarg.0
	IL_0d78: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_0d7d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_0d82: ldfld class LootPack[] VariableTriggeredEffect::UnlockedLoot
	IL_0d87: ldloc.1
	IL_0d88: ldfld class PlayerStats GamePlayer::Stats
	IL_0d8d: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_0d92: ldarg.0
	IL_0d93: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_0d98: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_0d9d: ldfld string VariableTriggeredEffect::UpgradeMessage
	IL_0da2: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::AddLootFromEnemy(class LootPack[], string)
	IL_0da7: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0dac: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 		<>1__state = 13;
	IL_0db1: ldarg.0
	IL_0db2: ldc.i4.s 13
	IL_0db4: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		return true;
	IL_0db9: ldc.i4.1
	IL_0dba: ret

	// 		<>1__state = -1;
	IL_0dbb: ldarg.0
	IL_0dbc: ldc.i4.m1
	IL_0dbd: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.AddInRunLoot(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].UnlockedInRunLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].RuleForInRunLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].RandomInRunAmt));
	IL_0dc2: ldarg.0
	IL_0dc3: ldloc.1
	IL_0dc4: ldloc.1
	IL_0dc5: ldloc.1
	IL_0dc6: ldfld class PlayerStats GamePlayer::Stats
	IL_0dcb: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_0dd0: ldarg.0
	IL_0dd1: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_0dd6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_0ddb: ldfld class InRunLoot[] VariableTriggeredEffect::UnlockedInRunLoot
	IL_0de0: ldloc.1
	IL_0de1: ldfld class PlayerStats GamePlayer::Stats
	IL_0de6: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_0deb: ldarg.0
	IL_0dec: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_0df1: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_0df6: ldfld valuetype LootRule VariableTriggeredEffect::RuleForInRunLoot
	IL_0dfb: ldloc.1
	IL_0dfc: ldfld class PlayerStats GamePlayer::Stats
	IL_0e01: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_0e06: ldarg.0
	IL_0e07: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_0e0c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_0e11: ldfld int32 VariableTriggeredEffect::RandomInRunAmt
	IL_0e16: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::AddInRunLoot(class InRunLoot[], valuetype LootRule, int32)
	IL_0e1b: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_0e20: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 		<>1__state = 14;
	IL_0e25: ldarg.0
	IL_0e26: ldc.i4.s 14
	IL_0e28: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		return true;
	IL_0e2d: ldc.i4.1
	IL_0e2e: ret

	// 		<>1__state = -1;
	IL_0e2f: ldarg.0
	IL_0e30: ldc.i4.m1
	IL_0e31: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		if (gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects != null && gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects.Length != 0)
	IL_0e36: ldloc.1
	IL_0e37: ldfld class PlayerStats GamePlayer::Stats
	IL_0e3c: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_0e41: ldarg.0
	IL_0e42: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_0e47: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_0e4c: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
	IL_0e51: brfalse IL_0ef1

	IL_0e56: ldloc.1
	IL_0e57: ldfld class PlayerStats GamePlayer::Stats
	IL_0e5c: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_0e61: ldarg.0
	IL_0e62: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_0e67: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_0e6c: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
	IL_0e71: ldlen
	IL_0e72: brfalse.s IL_0ef1

	// 			for (int j = 0; j < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects.Length; j++)
	IL_0e74: ldc.i4.0
	IL_0e75: stloc.s 8
	// 				GameVarManager.ChangeVarValue(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects[j].Variable.VarID, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects[j].ComputeEffect(), updateEffects: true);
	IL_0e77: br.s IL_0ed0
	// loop start (head: IL_0ed0)
		IL_0e79: ldloc.1
		IL_0e7a: ldfld class PlayerStats GamePlayer::Stats
		IL_0e7f: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_0e84: ldarg.0
		IL_0e85: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
		IL_0e8a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_0e8f: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_0e94: ldloc.s 8
		IL_0e96: ldelem.ref
		IL_0e97: ldfld class GameVar ChanceHiddenVarEffect::Variable
		IL_0e9c: ldfld string GameVar::VarID
		IL_0ea1: ldloc.1
		IL_0ea2: ldfld class PlayerStats GamePlayer::Stats
		IL_0ea7: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_0eac: ldarg.0
		IL_0ead: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
		IL_0eb2: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_0eb7: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_0ebc: ldloc.s 8
		IL_0ebe: ldelem.ref
		IL_0ebf: callvirt instance int32 ChanceHiddenVarEffect::ComputeEffect()
		IL_0ec4: ldc.i4.1
		IL_0ec5: call void GameVarManager::ChangeVarValue(string, int32, bool)
		// 			for (int j = 0; j < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects.Length; j++)
		IL_0eca: ldloc.s 8
		IL_0ecc: ldc.i4.1
		IL_0ecd: add
		IL_0ece: stloc.s 8

		// 			for (int j = 0; j < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects.Length; j++)
		IL_0ed0: ldloc.s 8
		IL_0ed2: ldloc.1
		IL_0ed3: ldfld class PlayerStats GamePlayer::Stats
		IL_0ed8: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_0edd: ldarg.0
		IL_0ede: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
		IL_0ee3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_0ee8: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_0eed: ldlen
		IL_0eee: conv.i4
		IL_0eef: blt.s IL_0e79
	// end loop

	// 		gamePlayer.triggeredEffects++;
	IL_0ef1: ldloc.1
	IL_0ef2: ldloc.1
	IL_0ef3: ldfld int32 GamePlayer::triggeredEffects
	IL_0ef8: ldc.i4.1
	IL_0ef9: add
	IL_0efa: stfld int32 GamePlayer::triggeredEffects
	// 		<h>5__8++;
	IL_0eff: ldarg.0
	IL_0f00: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_0f05: stloc.3
	// 		if (<h>5__8 < gamePlayer.Stats.HiddenStatsEffectsToTrigger.Count)
	IL_0f06: ldarg.0
	IL_0f07: ldloc.3
	IL_0f08: ldc.i4.1
	IL_0f09: add
	IL_0f0a: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'

	IL_0f0f: ldarg.0
	IL_0f10: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_0f15: ldloc.1
	IL_0f16: ldfld class PlayerStats GamePlayer::Stats
	IL_0f1b: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_0f20: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Count()
	IL_0f25: blt IL_0c6b

	// 		gamePlayer.Stats.HiddenStatsEffectsToTrigger.Clear();
	IL_0f2a: ldloc.1
	IL_0f2b: ldfld class PlayerStats GamePlayer::Stats
	IL_0f30: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_0f35: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::Clear()
	// 		<effectCard>5__7 = null;
	IL_0f3a: ldarg.0
	IL_0f3b: ldnull
	IL_0f3c: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'

	// 		if (gamePlayer.Stats.Specials != null && gamePlayer.Stats.Specials.Count > 0)
	IL_0f41: ldloc.1
	IL_0f42: ldfld class PlayerStats GamePlayer::Stats
	IL_0f47: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_0f4c: brfalse IL_1165

	IL_0f51: ldloc.1
	IL_0f52: ldfld class PlayerStats GamePlayer::Stats
	IL_0f57: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_0f5c: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
	IL_0f61: ldc.i4.0
	IL_0f62: ble IL_1165

	// 			<h>5__8 = 0;
	IL_0f67: ldarg.0
	IL_0f68: ldc.i4.0
	IL_0f69: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	// 			goto IL_114a;
	IL_0f6e: br IL_114a

	// 			if (gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger.Count > 0)
	IL_0f73: ldloc.1
	IL_0f74: ldfld class PlayerStats GamePlayer::Stats
	IL_0f79: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_0f7e: ldarg.0
	IL_0f7f: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_0f84: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_0f89: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_0f8e: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Count()
	IL_0f93: ldc.i4.0
	IL_0f94: ble IL_113a

	// 				<effectCard>5__7 = null;
	IL_0f99: ldarg.0
	IL_0f9a: ldnull
	IL_0f9b: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				<y>5__9 = 0;
	IL_0fa0: ldarg.0
	IL_0fa1: ldc.i4.0
	IL_0fa2: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	// 				goto IL_10e8;
	IL_0fa7: br IL_10e8

	// 			if (!(gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger[<y>5__9].Effects == null))
	IL_0fac: ldloc.1
	IL_0fad: ldfld class PlayerStats GamePlayer::Stats
	IL_0fb2: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_0fb7: ldarg.0
	IL_0fb8: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_0fbd: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_0fc2: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_0fc7: ldarg.0
	IL_0fc8: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_0fcd: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Item(int32)
	IL_0fd2: ldfld class Card StatTriggeredEffect::Effects
	IL_0fd7: ldnull
	IL_0fd8: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_0fdd: brtrue IL_10d8

	// 				<effectCard>5__7 = gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger[<y>5__9].Effects.SpawnCard(instantiate: true);
	IL_0fe2: ldarg.0
	IL_0fe3: ldloc.1
	IL_0fe4: ldfld class PlayerStats GamePlayer::Stats
	IL_0fe9: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_0fee: ldarg.0
	IL_0fef: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_0ff4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_0ff9: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_0ffe: ldarg.0
	IL_0fff: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_1004: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Item(int32)
	IL_1009: ldfld class Card StatTriggeredEffect::Effects
	IL_100e: ldc.i4.1
	IL_100f: callvirt instance class InGameCard Card::SpawnCard(bool)
	IL_1014: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				if ((bool)gamePlayer.TextPrefabs.EnemySpecial)
	IL_1019: ldloc.1
	IL_101a: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_101f: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_1024: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1029: brfalse.s IL_108f

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, <effectCard>5__7.Model.InGameName, gamePlayer.PlayedCardPos.position + new Vector3(0f, gamePlayer.effectsTextYOffset * (float)<y>5__9 + gamePlayer.effectsTextYOffset * (float)gamePlayer.triggeredEffects, 0f)));
	IL_102b: ldloc.1
	IL_102c: ldloc.1
	IL_102d: ldloc.1
	IL_102e: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_1033: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_1038: ldarg.0
	IL_1039: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_103e: ldfld class Card InGameCard::Model
	IL_1043: ldfld string Card::InGameName
	IL_1048: ldloc.1
	IL_1049: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_104e: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_1053: ldc.r4 0.0
	IL_1058: ldloc.1
	IL_1059: ldfld float32 GamePlayer::effectsTextYOffset
	IL_105e: ldarg.0
	IL_105f: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_1064: conv.r4
	IL_1065: mul
	IL_1066: ldloc.1
	IL_1067: ldfld float32 GamePlayer::effectsTextYOffset
	IL_106c: ldloc.1
	IL_106d: ldfld int32 GamePlayer::triggeredEffects
	IL_1072: conv.r4
	IL_1073: mul
	IL_1074: add
	IL_1075: ldc.r4 0.0
	IL_107a: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_107f: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_1084: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_1089: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_108e: pop

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayCard(<effectCard>5__7, specialUse: true, ignoreChain: true));
	IL_108f: ldarg.0
	IL_1090: ldloc.1
	IL_1091: ldloc.1
	IL_1092: ldarg.0
	IL_1093: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_1098: ldc.i4.1
	IL_1099: ldc.i4.1
	IL_109a: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayCard(class InGameCard, bool, bool)
	IL_109f: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_10a4: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 15;
	IL_10a9: ldarg.0
	IL_10aa: ldc.i4.s 15
	IL_10ac: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_10b1: ldc.i4.1
	IL_10b2: ret

	// 		<>1__state = -1;
	IL_10b3: ldarg.0
	IL_10b4: ldc.i4.m1
	IL_10b5: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		Object.Destroy(<effectCard>5__7.gameObject);
	IL_10ba: ldarg.0
	IL_10bb: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_10c0: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_10c5: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)
	// 		gamePlayer.triggeredEffects++;
	IL_10ca: ldloc.1
	IL_10cb: ldloc.1
	IL_10cc: ldfld int32 GamePlayer::triggeredEffects
	IL_10d1: ldc.i4.1
	IL_10d2: add
	IL_10d3: stfld int32 GamePlayer::triggeredEffects

	// 		<y>5__9++;
	IL_10d8: ldarg.0
	IL_10d9: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_10de: stloc.3
	// 		if (<y>5__9 < gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger.Count)
	IL_10df: ldarg.0
	IL_10e0: ldloc.3
	IL_10e1: ldc.i4.1
	IL_10e2: add
	IL_10e3: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'

	IL_10e8: ldarg.0
	IL_10e9: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_10ee: ldloc.1
	IL_10ef: ldfld class PlayerStats GamePlayer::Stats
	IL_10f4: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_10f9: ldarg.0
	IL_10fa: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_10ff: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_1104: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_1109: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Count()
	IL_110e: blt IL_0fac

	// 		gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger.Clear();
	IL_1113: ldloc.1
	IL_1114: ldfld class PlayerStats GamePlayer::Stats
	IL_1119: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_111e: ldarg.0
	IL_111f: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_1124: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_1129: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_112e: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::Clear()
	// 		<effectCard>5__7 = null;
	IL_1133: ldarg.0
	IL_1134: ldnull
	IL_1135: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'

	// 		<h>5__8++;
	IL_113a: ldarg.0
	IL_113b: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_1140: stloc.3
	// 		if (<h>5__8 < gamePlayer.Stats.Specials.Count)
	IL_1141: ldarg.0
	IL_1142: ldloc.3
	IL_1143: ldc.i4.1
	IL_1144: add
	IL_1145: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'

	IL_114a: ldarg.0
	IL_114b: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_1150: ldloc.1
	IL_1151: ldfld class PlayerStats GamePlayer::Stats
	IL_1156: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_115b: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
	IL_1160: blt IL_0f73

	// 		if (gamePlayer.Stats.CurrentHP <= 0)
	IL_1165: ldloc.1
	IL_1166: ldfld class PlayerStats GamePlayer::Stats
	IL_116b: ldfld int32 PlayerStats::CurrentHP
	IL_1170: ldc.i4.0
	IL_1171: bgt.s IL_117b

	// 			gamePlayer.GameOver();
	IL_1173: ldloc.1
	IL_1174: call instance void GamePlayer::GameOver()
	// 			return false;
	IL_1179: ldc.i4.0
	IL_117a: ret

	// 		<>2__current = new WaitForSeconds(0.3f);
	IL_117b: ldarg.0
	IL_117c: ldc.r4 0.3
	IL_1181: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_1186: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 		<>1__state = 16;
	IL_118b: ldarg.0
	IL_118c: ldc.i4.s 16
	IL_118e: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		return true;
	IL_1193: ldc.i4.1
	IL_1194: ret

	// 		<>1__state = -1;
	IL_1195: ldarg.0
	IL_1196: ldc.i4.m1
	IL_1197: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'

	// 		<x>5__6--;
	IL_119c: ldarg.0
	IL_119d: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_11a2: stloc.3
	// 		if (<x>5__6 >= 0)
	IL_11a3: ldarg.0
	IL_11a4: ldloc.3
	IL_11a5: ldc.i4.1
	IL_11a6: sub
	IL_11a7: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'

	IL_11ac: ldarg.0
	IL_11ad: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_11b2: ldc.i4.0
	IL_11b3: bge IL_0954

	// 		gamePlayer.triggeredEffects = 0;
	IL_11b8: ldloc.1
	IL_11b9: ldc.i4.0
	IL_11ba: stfld int32 GamePlayer::triggeredEffects
	// 		if (gamePlayer.Stats.HiddenStatsEffectsToTrigger != null && gamePlayer.Stats.HiddenStatsEffectsToTrigger.Count > 0)
	IL_11bf: ldloc.1
	IL_11c0: ldfld class PlayerStats GamePlayer::Stats
	IL_11c5: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_11ca: brfalse IL_14ce

	IL_11cf: ldloc.1
	IL_11d0: ldfld class PlayerStats GamePlayer::Stats
	IL_11d5: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_11da: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Count()
	IL_11df: ldc.i4.0
	IL_11e0: ble IL_14ce

	// 			<effectCard>5__7 = null;
	IL_11e5: ldarg.0
	IL_11e6: ldnull
	IL_11e7: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 			<x>5__6 = 0;
	IL_11ec: ldarg.0
	IL_11ed: ldc.i4.0
	IL_11ee: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	// 			goto IL_149c;
	IL_11f3: br IL_149c

	// 			if (gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].Effects != null)
	IL_11f8: ldloc.1
	IL_11f9: ldfld class PlayerStats GamePlayer::Stats
	IL_11fe: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_1203: ldarg.0
	IL_1204: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_1209: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_120e: ldfld class Card VariableTriggeredEffect::Effects
	IL_1213: ldnull
	IL_1214: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1219: brfalse IL_12f6

	// 				<effectCard>5__7 = gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].Effects.SpawnCard(instantiate: true);
	IL_121e: ldarg.0
	IL_121f: ldloc.1
	IL_1220: ldfld class PlayerStats GamePlayer::Stats
	IL_1225: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_122a: ldarg.0
	IL_122b: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_1230: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_1235: ldfld class Card VariableTriggeredEffect::Effects
	IL_123a: ldc.i4.1
	IL_123b: callvirt instance class InGameCard Card::SpawnCard(bool)
	IL_1240: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				if ((bool)gamePlayer.TextPrefabs.EnemySpecial)
	IL_1245: ldloc.1
	IL_1246: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_124b: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_1250: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1255: brfalse.s IL_12bb

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, <effectCard>5__7.Model.InGameName, gamePlayer.PlayedCardPos.position + new Vector3(0f, gamePlayer.effectsTextYOffset * (float)<x>5__6 + gamePlayer.effectsTextYOffset * (float)gamePlayer.triggeredEffects, 0f)));
	IL_1257: ldloc.1
	IL_1258: ldloc.1
	IL_1259: ldloc.1
	IL_125a: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_125f: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_1264: ldarg.0
	IL_1265: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_126a: ldfld class Card InGameCard::Model
	IL_126f: ldfld string Card::InGameName
	IL_1274: ldloc.1
	IL_1275: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_127a: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_127f: ldc.r4 0.0
	IL_1284: ldloc.1
	IL_1285: ldfld float32 GamePlayer::effectsTextYOffset
	IL_128a: ldarg.0
	IL_128b: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_1290: conv.r4
	IL_1291: mul
	IL_1292: ldloc.1
	IL_1293: ldfld float32 GamePlayer::effectsTextYOffset
	IL_1298: ldloc.1
	IL_1299: ldfld int32 GamePlayer::triggeredEffects
	IL_129e: conv.r4
	IL_129f: mul
	IL_12a0: add
	IL_12a1: ldc.r4 0.0
	IL_12a6: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_12ab: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_12b0: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_12b5: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_12ba: pop

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayCard(<effectCard>5__7, specialUse: true, ignoreChain: true));
	IL_12bb: ldarg.0
	IL_12bc: ldloc.1
	IL_12bd: ldloc.1
	IL_12be: ldarg.0
	IL_12bf: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_12c4: ldc.i4.1
	IL_12c5: ldc.i4.1
	IL_12c6: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayCard(class InGameCard, bool, bool)
	IL_12cb: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_12d0: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 17;
	IL_12d5: ldarg.0
	IL_12d6: ldc.i4.s 17
	IL_12d8: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_12dd: ldc.i4.1
	IL_12de: ret

	// 		<>1__state = -1;
	IL_12df: ldarg.0
	IL_12e0: ldc.i4.m1
	IL_12e1: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		Object.Destroy(<effectCard>5__7.gameObject);
	IL_12e6: ldarg.0
	IL_12e7: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_12ec: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_12f1: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.AddLootFromEnemy(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].UnlockedLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].UpgradeMessage));
	IL_12f6: ldarg.0
	IL_12f7: ldloc.1
	IL_12f8: ldloc.1
	IL_12f9: ldloc.1
	IL_12fa: ldfld class PlayerStats GamePlayer::Stats
	IL_12ff: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_1304: ldarg.0
	IL_1305: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_130a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_130f: ldfld class LootPack[] VariableTriggeredEffect::UnlockedLoot
	IL_1314: ldloc.1
	IL_1315: ldfld class PlayerStats GamePlayer::Stats
	IL_131a: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_131f: ldarg.0
	IL_1320: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_1325: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_132a: ldfld string VariableTriggeredEffect::UpgradeMessage
	IL_132f: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::AddLootFromEnemy(class LootPack[], string)
	IL_1334: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_1339: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 		<>1__state = 18;
	IL_133e: ldarg.0
	IL_133f: ldc.i4.s 18
	IL_1341: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		return true;
	IL_1346: ldc.i4.1
	IL_1347: ret

	// 		<>1__state = -1;
	IL_1348: ldarg.0
	IL_1349: ldc.i4.m1
	IL_134a: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.AddInRunLoot(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].UnlockedInRunLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].RuleForInRunLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].RandomInRunAmt));
	IL_134f: ldarg.0
	IL_1350: ldloc.1
	IL_1351: ldloc.1
	IL_1352: ldloc.1
	IL_1353: ldfld class PlayerStats GamePlayer::Stats
	IL_1358: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_135d: ldarg.0
	IL_135e: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_1363: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_1368: ldfld class InRunLoot[] VariableTriggeredEffect::UnlockedInRunLoot
	IL_136d: ldloc.1
	IL_136e: ldfld class PlayerStats GamePlayer::Stats
	IL_1373: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_1378: ldarg.0
	IL_1379: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_137e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_1383: ldfld valuetype LootRule VariableTriggeredEffect::RuleForInRunLoot
	IL_1388: ldloc.1
	IL_1389: ldfld class PlayerStats GamePlayer::Stats
	IL_138e: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_1393: ldarg.0
	IL_1394: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_1399: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_139e: ldfld int32 VariableTriggeredEffect::RandomInRunAmt
	IL_13a3: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::AddInRunLoot(class InRunLoot[], valuetype LootRule, int32)
	IL_13a8: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_13ad: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 		<>1__state = 19;
	IL_13b2: ldarg.0
	IL_13b3: ldc.i4.s 19
	IL_13b5: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		return true;
	IL_13ba: ldc.i4.1
	IL_13bb: ret

	// 		<>1__state = -1;
	IL_13bc: ldarg.0
	IL_13bd: ldc.i4.m1
	IL_13be: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		if (gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].VariableEffects != null && gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].VariableEffects.Length != 0)
	IL_13c3: ldloc.1
	IL_13c4: ldfld class PlayerStats GamePlayer::Stats
	IL_13c9: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_13ce: ldarg.0
	IL_13cf: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_13d4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_13d9: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
	IL_13de: brfalse IL_147e

	IL_13e3: ldloc.1
	IL_13e4: ldfld class PlayerStats GamePlayer::Stats
	IL_13e9: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_13ee: ldarg.0
	IL_13ef: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_13f4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_13f9: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
	IL_13fe: ldlen
	IL_13ff: brfalse.s IL_147e

	// 			for (int num38 = 0; num38 < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].VariableEffects.Length; num38++)
	IL_1401: ldc.i4.0
	IL_1402: stloc.s 9
	// 				GameVarManager.ChangeVarValue(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].VariableEffects[num38].Variable.VarID, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].VariableEffects[num38].ComputeEffect(), updateEffects: true);
	IL_1404: br.s IL_145d
	// loop start (head: IL_145d)
		IL_1406: ldloc.1
		IL_1407: ldfld class PlayerStats GamePlayer::Stats
		IL_140c: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_1411: ldarg.0
		IL_1412: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_1417: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_141c: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_1421: ldloc.s 9
		IL_1423: ldelem.ref
		IL_1424: ldfld class GameVar ChanceHiddenVarEffect::Variable
		IL_1429: ldfld string GameVar::VarID
		IL_142e: ldloc.1
		IL_142f: ldfld class PlayerStats GamePlayer::Stats
		IL_1434: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_1439: ldarg.0
		IL_143a: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_143f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_1444: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_1449: ldloc.s 9
		IL_144b: ldelem.ref
		IL_144c: callvirt instance int32 ChanceHiddenVarEffect::ComputeEffect()
		IL_1451: ldc.i4.1
		IL_1452: call void GameVarManager::ChangeVarValue(string, int32, bool)
		// 			for (int num38 = 0; num38 < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].VariableEffects.Length; num38++)
		IL_1457: ldloc.s 9
		IL_1459: ldc.i4.1
		IL_145a: add
		IL_145b: stloc.s 9

		// 			for (int num38 = 0; num38 < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].VariableEffects.Length; num38++)
		IL_145d: ldloc.s 9
		IL_145f: ldloc.1
		IL_1460: ldfld class PlayerStats GamePlayer::Stats
		IL_1465: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_146a: ldarg.0
		IL_146b: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_1470: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_1475: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_147a: ldlen
		IL_147b: conv.i4
		IL_147c: blt.s IL_1406
	// end loop

	// 		gamePlayer.triggeredEffects++;
	IL_147e: ldloc.1
	IL_147f: ldloc.1
	IL_1480: ldfld int32 GamePlayer::triggeredEffects
	IL_1485: ldc.i4.1
	IL_1486: add
	IL_1487: stfld int32 GamePlayer::triggeredEffects
	// 		<x>5__6++;
	IL_148c: ldarg.0
	IL_148d: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_1492: stloc.3
	// 		if (<x>5__6 < gamePlayer.Stats.HiddenStatsEffectsToTrigger.Count)
	IL_1493: ldarg.0
	IL_1494: ldloc.3
	IL_1495: ldc.i4.1
	IL_1496: add
	IL_1497: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'

	IL_149c: ldarg.0
	IL_149d: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_14a2: ldloc.1
	IL_14a3: ldfld class PlayerStats GamePlayer::Stats
	IL_14a8: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_14ad: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Count()
	IL_14b2: blt IL_11f8

	// 		gamePlayer.Stats.HiddenStatsEffectsToTrigger.Clear();
	IL_14b7: ldloc.1
	IL_14b8: ldfld class PlayerStats GamePlayer::Stats
	IL_14bd: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_14c2: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::Clear()
	// 		<effectCard>5__7 = null;
	IL_14c7: ldarg.0
	IL_14c8: ldnull
	IL_14c9: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'

	// 		if (gamePlayer.Stats.Specials != null && gamePlayer.Stats.Specials.Count > 0)
	IL_14ce: ldloc.1
	IL_14cf: ldfld class PlayerStats GamePlayer::Stats
	IL_14d4: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_14d9: brfalse IL_16f2

	IL_14de: ldloc.1
	IL_14df: ldfld class PlayerStats GamePlayer::Stats
	IL_14e4: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_14e9: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
	IL_14ee: ldc.i4.0
	IL_14ef: ble IL_16f2

	// 			<x>5__6 = 0;
	IL_14f4: ldarg.0
	IL_14f5: ldc.i4.0
	IL_14f6: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	// 			goto IL_16d7;
	IL_14fb: br IL_16d7

	// 			if (gamePlayer.Stats.Specials[<x>5__6].EffectsToTrigger.Count > 0)
	IL_1500: ldloc.1
	IL_1501: ldfld class PlayerStats GamePlayer::Stats
	IL_1506: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_150b: ldarg.0
	IL_150c: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_1511: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_1516: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_151b: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Count()
	IL_1520: ldc.i4.0
	IL_1521: ble IL_16c7

	// 				<effectCard>5__7 = null;
	IL_1526: ldarg.0
	IL_1527: ldnull
	IL_1528: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				<h>5__8 = 0;
	IL_152d: ldarg.0
	IL_152e: ldc.i4.0
	IL_152f: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	// 				goto IL_1675;
	IL_1534: br IL_1675

	// 			if (!(gamePlayer.Stats.Specials[<x>5__6].EffectsToTrigger[<h>5__8].Effects == null))
	IL_1539: ldloc.1
	IL_153a: ldfld class PlayerStats GamePlayer::Stats
	IL_153f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_1544: ldarg.0
	IL_1545: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_154a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_154f: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_1554: ldarg.0
	IL_1555: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_155a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Item(int32)
	IL_155f: ldfld class Card StatTriggeredEffect::Effects
	IL_1564: ldnull
	IL_1565: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_156a: brtrue IL_1665

	// 				<effectCard>5__7 = gamePlayer.Stats.Specials[<x>5__6].EffectsToTrigger[<h>5__8].Effects.SpawnCard(instantiate: true);
	IL_156f: ldarg.0
	IL_1570: ldloc.1
	IL_1571: ldfld class PlayerStats GamePlayer::Stats
	IL_1576: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_157b: ldarg.0
	IL_157c: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_1581: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_1586: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_158b: ldarg.0
	IL_158c: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_1591: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Item(int32)
	IL_1596: ldfld class Card StatTriggeredEffect::Effects
	IL_159b: ldc.i4.1
	IL_159c: callvirt instance class InGameCard Card::SpawnCard(bool)
	IL_15a1: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				if ((bool)gamePlayer.TextPrefabs.EnemySpecial)
	IL_15a6: ldloc.1
	IL_15a7: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_15ac: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_15b1: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_15b6: brfalse.s IL_161c

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, <effectCard>5__7.Model.InGameName, gamePlayer.PlayedCardPos.position + new Vector3(0f, gamePlayer.effectsTextYOffset * (float)<h>5__8 + gamePlayer.effectsTextYOffset * (float)gamePlayer.triggeredEffects, 0f)));
	IL_15b8: ldloc.1
	IL_15b9: ldloc.1
	IL_15ba: ldloc.1
	IL_15bb: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_15c0: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_15c5: ldarg.0
	IL_15c6: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_15cb: ldfld class Card InGameCard::Model
	IL_15d0: ldfld string Card::InGameName
	IL_15d5: ldloc.1
	IL_15d6: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_15db: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_15e0: ldc.r4 0.0
	IL_15e5: ldloc.1
	IL_15e6: ldfld float32 GamePlayer::effectsTextYOffset
	IL_15eb: ldarg.0
	IL_15ec: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_15f1: conv.r4
	IL_15f2: mul
	IL_15f3: ldloc.1
	IL_15f4: ldfld float32 GamePlayer::effectsTextYOffset
	IL_15f9: ldloc.1
	IL_15fa: ldfld int32 GamePlayer::triggeredEffects
	IL_15ff: conv.r4
	IL_1600: mul
	IL_1601: add
	IL_1602: ldc.r4 0.0
	IL_1607: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_160c: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_1611: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_1616: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_161b: pop

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayCard(<effectCard>5__7, specialUse: true, ignoreChain: true));
	IL_161c: ldarg.0
	IL_161d: ldloc.1
	IL_161e: ldloc.1
	IL_161f: ldarg.0
	IL_1620: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_1625: ldc.i4.1
	IL_1626: ldc.i4.1
	IL_1627: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayCard(class InGameCard, bool, bool)
	IL_162c: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_1631: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 20;
	IL_1636: ldarg.0
	IL_1637: ldc.i4.s 20
	IL_1639: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_163e: ldc.i4.1
	IL_163f: ret

	// 		<>1__state = -1;
	IL_1640: ldarg.0
	IL_1641: ldc.i4.m1
	IL_1642: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		Object.Destroy(<effectCard>5__7.gameObject);
	IL_1647: ldarg.0
	IL_1648: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_164d: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_1652: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)
	// 		gamePlayer.triggeredEffects++;
	IL_1657: ldloc.1
	IL_1658: ldloc.1
	IL_1659: ldfld int32 GamePlayer::triggeredEffects
	IL_165e: ldc.i4.1
	IL_165f: add
	IL_1660: stfld int32 GamePlayer::triggeredEffects

	// 		<h>5__8++;
	IL_1665: ldarg.0
	IL_1666: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_166b: stloc.3
	// 		if (<h>5__8 < gamePlayer.Stats.Specials[<x>5__6].EffectsToTrigger.Count)
	IL_166c: ldarg.0
	IL_166d: ldloc.3
	IL_166e: ldc.i4.1
	IL_166f: add
	IL_1670: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'

	IL_1675: ldarg.0
	IL_1676: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_167b: ldloc.1
	IL_167c: ldfld class PlayerStats GamePlayer::Stats
	IL_1681: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_1686: ldarg.0
	IL_1687: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_168c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_1691: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_1696: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Count()
	IL_169b: blt IL_1539

	// 		gamePlayer.Stats.Specials[<x>5__6].EffectsToTrigger.Clear();
	IL_16a0: ldloc.1
	IL_16a1: ldfld class PlayerStats GamePlayer::Stats
	IL_16a6: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_16ab: ldarg.0
	IL_16ac: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_16b1: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_16b6: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_16bb: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::Clear()
	// 		<effectCard>5__7 = null;
	IL_16c0: ldarg.0
	IL_16c1: ldnull
	IL_16c2: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'

	// 		<x>5__6++;
	IL_16c7: ldarg.0
	IL_16c8: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_16cd: stloc.3
	// 		if (<x>5__6 < gamePlayer.Stats.Specials.Count)
	IL_16ce: ldarg.0
	IL_16cf: ldloc.3
	IL_16d0: ldc.i4.1
	IL_16d1: add
	IL_16d2: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'

	IL_16d7: ldarg.0
	IL_16d8: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_16dd: ldloc.1
	IL_16de: ldfld class PlayerStats GamePlayer::Stats
	IL_16e3: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_16e8: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
	IL_16ed: blt IL_1500

	// 		if (gamePlayer.Stats.CurrentHP <= 0)
	IL_16f2: ldloc.1
	IL_16f3: ldfld class PlayerStats GamePlayer::Stats
	IL_16f8: ldfld int32 PlayerStats::CurrentHP
	IL_16fd: ldc.i4.0
	IL_16fe: bgt.s IL_1708

	// 			gamePlayer.GameOver();
	IL_1700: ldloc.1
	IL_1701: call instance void GamePlayer::GameOver()
	// 			return false;
	IL_1706: ldc.i4.0
	IL_1707: ret

	// 		if ((bool)<currentEnemy>5__2 && <currentEnemy>5__2.CurrentHP != 0 && !gamePlayer.CurrentRoom.DynamicHiddenEnemies.Contains(<currentEnemy>5__2))
	IL_1708: ldarg.0
	IL_1709: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_170e: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1713: brfalse IL_9287

	IL_1718: ldarg.0
	IL_1719: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_171e: ldfld int32 InGameEnemy::CurrentHP
	IL_1723: brfalse IL_9287

	// 			if (<currentEnemy>5__2.Stunned > 0)
	IL_1728: ldloc.1
	IL_1729: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_172e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::DynamicHiddenEnemies
	IL_1733: ldarg.0
	IL_1734: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_1739: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Contains(!0)
	IL_173e: brtrue IL_9287

	IL_1743: ldarg.0
	IL_1744: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_1749: ldfld int32 InGameEnemy::Stunned
	IL_174e: ldc.i4.0
	IL_174f: ble IL_1832

	// 				if ((bool)gamePlayer.TextPrefabs.EnemyStunned && !<currentEnemy>5__2.DisplayingMessage("Stunned!"))
	IL_1754: ldloc.1
	IL_1755: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_175a: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_175f: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1764: brfalse IL_181a

	IL_1769: ldarg.0
	IL_176a: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_176f: ldstr "Stunned!"
	IL_1774: callvirt instance bool InGameEnemy::DisplayingMessage(string)
	IL_1779: brtrue IL_181a

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Stunned!", <currentEnemy>5__2.transform.position - new Vector3(0f, <currentEnemy>5__2.Graphics.Height / 1.5f + gamePlayer.effectsTextYOffset * (float)<currentEnemy>5__2.DisplayedMessages, 0f)));
	IL_177e: ldloc.1
	IL_177f: ldloc.1
	IL_1780: ldloc.1
	IL_1781: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_1786: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_178b: ldstr "Stunned!"
	IL_1790: ldarg.0
	IL_1791: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_1796: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_179b: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_17a0: ldc.r4 0.0
	IL_17a5: ldarg.0
	IL_17a6: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_17ab: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_17b0: callvirt instance float32 EnemyGraphics::get_Height()
	IL_17b5: ldc.r4 1.5
	IL_17ba: div
	IL_17bb: ldloc.1
	IL_17bc: ldfld float32 GamePlayer::effectsTextYOffset
	IL_17c1: ldarg.0
	IL_17c2: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_17c7: callvirt instance int32 InGameEnemy::get_DisplayedMessages()
	IL_17cc: conv.r4
	IL_17cd: mul
	IL_17ce: add
	IL_17cf: ldc.r4 0.0
	IL_17d4: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_17d9: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_17de: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_17e3: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_17e8: pop
	// 					<currentEnemy>5__2.DisplayMessage("Stunned!");
	IL_17e9: ldarg.0
	IL_17ea: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_17ef: ldstr "Stunned!"
	IL_17f4: callvirt instance void InGameEnemy::DisplayMessage(string)
	// 					<>2__current = new WaitForSeconds(0.3f);
	IL_17f9: ldarg.0
	IL_17fa: ldc.r4 0.3
	IL_17ff: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_1804: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 					<>1__state = 21;
	IL_1809: ldarg.0
	IL_180a: ldc.i4.s 21
	IL_180c: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 					return true;
	IL_1811: ldc.i4.1
	IL_1812: ret

	// 		<>1__state = -1;
	IL_1813: ldarg.0
	IL_1814: ldc.i4.m1
	IL_1815: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'

	// 		<currentEnemy>5__2.Stunned--;
	IL_181a: ldarg.0
	IL_181b: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_1820: dup
	IL_1821: ldfld int32 InGameEnemy::Stunned
	IL_1826: ldc.i4.1
	IL_1827: sub
	IL_1828: stfld int32 InGameEnemy::Stunned
	// 		goto IL_9287;
	IL_182d: br IL_9287

	// 		if (<currentEnemy>5__2.RangeStunned > 0)
	IL_1832: ldarg.0
	IL_1833: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_1838: ldfld int32 InGameEnemy::RangeStunned
	IL_183d: ldc.i4.0
	IL_183e: ble IL_29aa

	// 			if (<tmpSpecialsToActivate>5__5.Count > 0)
	IL_1843: ldarg.0
	IL_1844: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_1849: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<int32>::get_Count()
	IL_184e: ldc.i4.0
	IL_184f: ble IL_20d0

	// 				<x>5__6 = <tmpSpecialsToActivate>5__5.Count - 1;
	IL_1854: ldarg.0
	IL_1855: ldarg.0
	IL_1856: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_185b: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<int32>::get_Count()
	IL_1860: ldc.i4.1
	IL_1861: sub
	IL_1862: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	// 				goto IL_20c4;
	IL_1867: br IL_20c4

	// 			if (gamePlayer.CanDoSpecial(<currentEnemy>5__2, <tmpSpecialsToActivate>5__5[<x>5__6]))
	IL_186c: ldloc.1
	IL_186d: ldarg.0
	IL_186e: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_1873: ldarg.0
	IL_1874: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_1879: ldarg.0
	IL_187a: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_187f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_1884: call instance bool GamePlayer::CanDoSpecial(class InGameEnemy, int32)
	IL_1889: brfalse IL_20b4

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.ActivateEnemySpecial(<currentEnemy>5__2, <tmpSpecialsToActivate>5__5[<x>5__6]));
	IL_188e: ldarg.0
	IL_188f: ldloc.1
	IL_1890: ldloc.1
	IL_1891: ldarg.0
	IL_1892: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_1897: ldarg.0
	IL_1898: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_189d: ldarg.0
	IL_189e: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_18a3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_18a8: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::ActivateEnemySpecial(class InGameEnemy, int32)
	IL_18ad: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_18b2: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 22;
	IL_18b7: ldarg.0
	IL_18b8: ldc.i4.s 22
	IL_18ba: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_18bf: ldc.i4.1
	IL_18c0: ret

	// 		<>1__state = -1;
	IL_18c1: ldarg.0
	IL_18c2: ldc.i4.m1
	IL_18c3: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		if (<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].OverrideAttack && gamePlayer.EnemySpecialHappened)
	IL_18c8: ldarg.0
	IL_18c9: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_18ce: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_18d3: ldarg.0
	IL_18d4: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_18d9: ldarg.0
	IL_18da: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_18df: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_18e4: ldelem.ref
	IL_18e5: ldfld bool EnemySpecial::OverrideAttack
	IL_18ea: brfalse.s IL_18fb

	IL_18ec: ldloc.1
	IL_18ed: ldfld bool GamePlayer::EnemySpecialHappened
	IL_18f2: brfalse.s IL_18fb

	// 			<canDoRegularAttack>5__4 = false;
	IL_18f4: ldarg.0
	IL_18f5: ldc.i4.0
	IL_18f6: stfld bool GamePlayer/'<EnemyTurn>d__173'::'<canDoRegularAttack>5__4'

	// 		if (<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].Trigger == SpecialTriggerings.EveryXTurn)
	IL_18fb: ldarg.0
	IL_18fc: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_1901: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_1906: ldarg.0
	IL_1907: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_190c: ldarg.0
	IL_190d: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_1912: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_1917: ldelem.ref
	IL_1918: ldfld valuetype SpecialTriggerings EnemySpecial::Trigger
	IL_191d: ldc.i4.1
	IL_191e: bne.un IL_19bc

	// 			if (!<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].UseOnlyOnce)
	IL_1923: ldarg.0
	IL_1924: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_1929: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_192e: ldarg.0
	IL_192f: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_1934: ldarg.0
	IL_1935: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_193a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_193f: ldelem.ref
	IL_1940: ldfld bool EnemySpecial::UseOnlyOnce
	IL_1945: brtrue.s IL_1992

	// 				<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].TriggerValue = <currentEnemy>5__2.Model.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].TriggerValue;
	IL_1947: ldarg.0
	IL_1948: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_194d: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_1952: ldarg.0
	IL_1953: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_1958: ldarg.0
	IL_1959: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_195e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_1963: ldelem.ref
	IL_1964: ldarg.0
	IL_1965: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_196a: ldfld class Enemy InGameEnemy::Model
	IL_196f: ldfld class EnemySpecial[] Enemy::Specials
	IL_1974: ldarg.0
	IL_1975: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_197a: ldarg.0
	IL_197b: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_1980: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_1985: ldelem.ref
	IL_1986: ldfld int32 EnemySpecial::TriggerValue
	IL_198b: stfld int32 EnemySpecial::TriggerValue
	// 				<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].TriggerValue--;
	IL_1990: br.s IL_19bc

	IL_1992: ldarg.0
	IL_1993: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_1998: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_199d: ldarg.0
	IL_199e: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_19a3: ldarg.0
	IL_19a4: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_19a9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_19ae: ldelem.ref
	IL_19af: dup
	IL_19b0: ldfld int32 EnemySpecial::TriggerValue
	IL_19b5: ldc.i4.1
	IL_19b6: sub
	IL_19b7: stfld int32 EnemySpecial::TriggerValue

	// 		if (<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions != null && <currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions.Length != 0)
	IL_19bc: ldarg.0
	IL_19bd: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_19c2: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_19c7: ldarg.0
	IL_19c8: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_19cd: ldarg.0
	IL_19ce: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_19d3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_19d8: ldelem.ref
	IL_19d9: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
	IL_19de: brfalse IL_1b32

	IL_19e3: ldarg.0
	IL_19e4: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_19e9: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_19ee: ldarg.0
	IL_19ef: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_19f4: ldarg.0
	IL_19f5: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_19fa: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_19ff: ldelem.ref
	IL_1a00: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
	IL_1a05: ldlen
	IL_1a06: brfalse IL_1b32

	// 			for (int num32 = 0; num32 < <currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions.Length; num32++)
	IL_1a0b: ldc.i4.0
	IL_1a0c: stloc.s 10
	// 				if (<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions[num32].Trigger == SpecialTriggerings.EveryXTurn)
	IL_1a0e: br IL_1b07
	// loop start (head: IL_1b07)
		IL_1a13: ldarg.0
		IL_1a14: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_1a19: ldfld class EnemySpecial[] InGameEnemy::Specials
		IL_1a1e: ldarg.0
		IL_1a1f: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
		IL_1a24: ldarg.0
		IL_1a25: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_1a2a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
		IL_1a2f: ldelem.ref
		IL_1a30: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
		IL_1a35: ldloc.s 10
		IL_1a37: ldelema EnemySpecialCondition
		IL_1a3c: ldfld valuetype SpecialTriggerings EnemySpecialCondition::Trigger
		IL_1a41: ldc.i4.1
		IL_1a42: bne.un IL_1b01

		// 					if (!<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].UseOnlyOnce)
		IL_1a47: ldarg.0
		IL_1a48: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_1a4d: ldfld class EnemySpecial[] InGameEnemy::Specials
		IL_1a52: ldarg.0
		IL_1a53: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
		IL_1a58: ldarg.0
		IL_1a59: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_1a5e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
		IL_1a63: ldelem.ref
		IL_1a64: ldfld bool EnemySpecial::UseOnlyOnce
		IL_1a69: brtrue.s IL_1ace

		// 						<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions[num32].TriggerValue = <currentEnemy>5__2.Model.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions[num32].TriggerValue;
		IL_1a6b: ldarg.0
		IL_1a6c: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_1a71: ldfld class EnemySpecial[] InGameEnemy::Specials
		IL_1a76: ldarg.0
		IL_1a77: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
		IL_1a7c: ldarg.0
		IL_1a7d: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_1a82: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
		IL_1a87: ldelem.ref
		IL_1a88: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
		IL_1a8d: ldloc.s 10
		IL_1a8f: ldelema EnemySpecialCondition
		IL_1a94: ldarg.0
		IL_1a95: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_1a9a: ldfld class Enemy InGameEnemy::Model
		IL_1a9f: ldfld class EnemySpecial[] Enemy::Specials
		IL_1aa4: ldarg.0
		IL_1aa5: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
		IL_1aaa: ldarg.0
		IL_1aab: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_1ab0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
		IL_1ab5: ldelem.ref
		IL_1ab6: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
		IL_1abb: ldloc.s 10
		IL_1abd: ldelema EnemySpecialCondition
		IL_1ac2: ldfld int32 EnemySpecialCondition::TriggerValue
		IL_1ac7: stfld int32 EnemySpecialCondition::TriggerValue
		// 						<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions[num32].TriggerValue--;
		IL_1acc: br.s IL_1b01

		IL_1ace: ldarg.0
		IL_1acf: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_1ad4: ldfld class EnemySpecial[] InGameEnemy::Specials
		IL_1ad9: ldarg.0
		IL_1ada: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
		IL_1adf: ldarg.0
		IL_1ae0: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_1ae5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
		IL_1aea: ldelem.ref
		IL_1aeb: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
		IL_1af0: ldloc.s 10
		IL_1af2: ldelema EnemySpecialCondition
		IL_1af7: ldflda int32 EnemySpecialCondition::TriggerValue
		IL_1afc: dup
		IL_1afd: ldind.i4
		IL_1afe: ldc.i4.1
		IL_1aff: sub
		IL_1b00: stind.i4

		// 			for (int num32 = 0; num32 < <currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions.Length; num32++)
		IL_1b01: ldloc.s 10
		IL_1b03: ldc.i4.1
		IL_1b04: add
		IL_1b05: stloc.s 10

		// 			for (int num32 = 0; num32 < <currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions.Length; num32++)
		IL_1b07: ldloc.s 10
		IL_1b09: ldarg.0
		IL_1b0a: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_1b0f: ldfld class EnemySpecial[] InGameEnemy::Specials
		IL_1b14: ldarg.0
		IL_1b15: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
		IL_1b1a: ldarg.0
		IL_1b1b: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_1b20: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
		IL_1b25: ldelem.ref
		IL_1b26: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
		IL_1b2b: ldlen
		IL_1b2c: conv.i4
		IL_1b2d: blt IL_1a13
	// end loop

	// 		<tmpSpecialsToActivate>5__5.RemoveAt(<x>5__6);
	IL_1b32: ldarg.0
	IL_1b33: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_1b38: ldarg.0
	IL_1b39: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_1b3e: callvirt instance void class [netstandard]System.Collections.Generic.List`1<int32>::RemoveAt(int32)
	// 		gamePlayer.triggeredEffects = 0;
	IL_1b43: ldloc.1
	IL_1b44: ldc.i4.0
	IL_1b45: stfld int32 GamePlayer::triggeredEffects
	// 		if (gamePlayer.Stats.HiddenStatsEffectsToTrigger != null && gamePlayer.Stats.HiddenStatsEffectsToTrigger.Count > 0)
	IL_1b4a: ldloc.1
	IL_1b4b: ldfld class PlayerStats GamePlayer::Stats
	IL_1b50: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_1b55: brfalse IL_1e59

	IL_1b5a: ldloc.1
	IL_1b5b: ldfld class PlayerStats GamePlayer::Stats
	IL_1b60: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_1b65: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Count()
	IL_1b6a: ldc.i4.0
	IL_1b6b: ble IL_1e59

	// 			<effectCard>5__7 = null;
	IL_1b70: ldarg.0
	IL_1b71: ldnull
	IL_1b72: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 			<h>5__8 = 0;
	IL_1b77: ldarg.0
	IL_1b78: ldc.i4.0
	IL_1b79: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	// 			goto IL_1e27;
	IL_1b7e: br IL_1e27

	// 			if (gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].Effects != null)
	IL_1b83: ldloc.1
	IL_1b84: ldfld class PlayerStats GamePlayer::Stats
	IL_1b89: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_1b8e: ldarg.0
	IL_1b8f: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_1b94: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_1b99: ldfld class Card VariableTriggeredEffect::Effects
	IL_1b9e: ldnull
	IL_1b9f: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1ba4: brfalse IL_1c81

	// 				<effectCard>5__7 = gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].Effects.SpawnCard(instantiate: true);
	IL_1ba9: ldarg.0
	IL_1baa: ldloc.1
	IL_1bab: ldfld class PlayerStats GamePlayer::Stats
	IL_1bb0: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_1bb5: ldarg.0
	IL_1bb6: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_1bbb: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_1bc0: ldfld class Card VariableTriggeredEffect::Effects
	IL_1bc5: ldc.i4.1
	IL_1bc6: callvirt instance class InGameCard Card::SpawnCard(bool)
	IL_1bcb: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				if ((bool)gamePlayer.TextPrefabs.EnemySpecial)
	IL_1bd0: ldloc.1
	IL_1bd1: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_1bd6: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_1bdb: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1be0: brfalse.s IL_1c46

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, <effectCard>5__7.Model.InGameName, gamePlayer.PlayedCardPos.position + new Vector3(0f, gamePlayer.effectsTextYOffset * (float)<h>5__8 + gamePlayer.effectsTextYOffset * (float)gamePlayer.triggeredEffects, 0f)));
	IL_1be2: ldloc.1
	IL_1be3: ldloc.1
	IL_1be4: ldloc.1
	IL_1be5: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_1bea: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_1bef: ldarg.0
	IL_1bf0: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_1bf5: ldfld class Card InGameCard::Model
	IL_1bfa: ldfld string Card::InGameName
	IL_1bff: ldloc.1
	IL_1c00: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_1c05: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_1c0a: ldc.r4 0.0
	IL_1c0f: ldloc.1
	IL_1c10: ldfld float32 GamePlayer::effectsTextYOffset
	IL_1c15: ldarg.0
	IL_1c16: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_1c1b: conv.r4
	IL_1c1c: mul
	IL_1c1d: ldloc.1
	IL_1c1e: ldfld float32 GamePlayer::effectsTextYOffset
	IL_1c23: ldloc.1
	IL_1c24: ldfld int32 GamePlayer::triggeredEffects
	IL_1c29: conv.r4
	IL_1c2a: mul
	IL_1c2b: add
	IL_1c2c: ldc.r4 0.0
	IL_1c31: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_1c36: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_1c3b: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_1c40: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_1c45: pop

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayCard(<effectCard>5__7, specialUse: true, ignoreChain: true));
	IL_1c46: ldarg.0
	IL_1c47: ldloc.1
	IL_1c48: ldloc.1
	IL_1c49: ldarg.0
	IL_1c4a: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_1c4f: ldc.i4.1
	IL_1c50: ldc.i4.1
	IL_1c51: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayCard(class InGameCard, bool, bool)
	IL_1c56: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_1c5b: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 23;
	IL_1c60: ldarg.0
	IL_1c61: ldc.i4.s 23
	IL_1c63: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_1c68: ldc.i4.1
	IL_1c69: ret

	// 		<>1__state = -1;
	IL_1c6a: ldarg.0
	IL_1c6b: ldc.i4.m1
	IL_1c6c: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		Object.Destroy(<effectCard>5__7.gameObject);
	IL_1c71: ldarg.0
	IL_1c72: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_1c77: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_1c7c: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.AddLootFromEnemy(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].UnlockedLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].UpgradeMessage));
	IL_1c81: ldarg.0
	IL_1c82: ldloc.1
	IL_1c83: ldloc.1
	IL_1c84: ldloc.1
	IL_1c85: ldfld class PlayerStats GamePlayer::Stats
	IL_1c8a: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_1c8f: ldarg.0
	IL_1c90: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_1c95: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_1c9a: ldfld class LootPack[] VariableTriggeredEffect::UnlockedLoot
	IL_1c9f: ldloc.1
	IL_1ca0: ldfld class PlayerStats GamePlayer::Stats
	IL_1ca5: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_1caa: ldarg.0
	IL_1cab: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_1cb0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_1cb5: ldfld string VariableTriggeredEffect::UpgradeMessage
	IL_1cba: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::AddLootFromEnemy(class LootPack[], string)
	IL_1cbf: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_1cc4: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 		<>1__state = 24;
	IL_1cc9: ldarg.0
	IL_1cca: ldc.i4.s 24
	IL_1ccc: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		return true;
	IL_1cd1: ldc.i4.1
	IL_1cd2: ret

	// 		<>1__state = -1;
	IL_1cd3: ldarg.0
	IL_1cd4: ldc.i4.m1
	IL_1cd5: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.AddInRunLoot(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].UnlockedInRunLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].RuleForInRunLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].RandomInRunAmt));
	IL_1cda: ldarg.0
	IL_1cdb: ldloc.1
	IL_1cdc: ldloc.1
	IL_1cdd: ldloc.1
	IL_1cde: ldfld class PlayerStats GamePlayer::Stats
	IL_1ce3: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_1ce8: ldarg.0
	IL_1ce9: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_1cee: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_1cf3: ldfld class InRunLoot[] VariableTriggeredEffect::UnlockedInRunLoot
	IL_1cf8: ldloc.1
	IL_1cf9: ldfld class PlayerStats GamePlayer::Stats
	IL_1cfe: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_1d03: ldarg.0
	IL_1d04: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_1d09: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_1d0e: ldfld valuetype LootRule VariableTriggeredEffect::RuleForInRunLoot
	IL_1d13: ldloc.1
	IL_1d14: ldfld class PlayerStats GamePlayer::Stats
	IL_1d19: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_1d1e: ldarg.0
	IL_1d1f: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_1d24: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_1d29: ldfld int32 VariableTriggeredEffect::RandomInRunAmt
	IL_1d2e: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::AddInRunLoot(class InRunLoot[], valuetype LootRule, int32)
	IL_1d33: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_1d38: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 		<>1__state = 25;
	IL_1d3d: ldarg.0
	IL_1d3e: ldc.i4.s 25
	IL_1d40: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		return true;
	IL_1d45: ldc.i4.1
	IL_1d46: ret

	// 		<>1__state = -1;
	IL_1d47: ldarg.0
	IL_1d48: ldc.i4.m1
	IL_1d49: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		if (gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects != null && gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects.Length != 0)
	IL_1d4e: ldloc.1
	IL_1d4f: ldfld class PlayerStats GamePlayer::Stats
	IL_1d54: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_1d59: ldarg.0
	IL_1d5a: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_1d5f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_1d64: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
	IL_1d69: brfalse IL_1e09

	IL_1d6e: ldloc.1
	IL_1d6f: ldfld class PlayerStats GamePlayer::Stats
	IL_1d74: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_1d79: ldarg.0
	IL_1d7a: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_1d7f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_1d84: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
	IL_1d89: ldlen
	IL_1d8a: brfalse.s IL_1e09

	// 			for (int num31 = 0; num31 < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects.Length; num31++)
	IL_1d8c: ldc.i4.0
	IL_1d8d: stloc.s 11
	// 				GameVarManager.ChangeVarValue(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects[num31].Variable.VarID, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects[num31].ComputeEffect(), updateEffects: true);
	IL_1d8f: br.s IL_1de8
	// loop start (head: IL_1de8)
		IL_1d91: ldloc.1
		IL_1d92: ldfld class PlayerStats GamePlayer::Stats
		IL_1d97: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_1d9c: ldarg.0
		IL_1d9d: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
		IL_1da2: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_1da7: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_1dac: ldloc.s 11
		IL_1dae: ldelem.ref
		IL_1daf: ldfld class GameVar ChanceHiddenVarEffect::Variable
		IL_1db4: ldfld string GameVar::VarID
		IL_1db9: ldloc.1
		IL_1dba: ldfld class PlayerStats GamePlayer::Stats
		IL_1dbf: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_1dc4: ldarg.0
		IL_1dc5: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
		IL_1dca: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_1dcf: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_1dd4: ldloc.s 11
		IL_1dd6: ldelem.ref
		IL_1dd7: callvirt instance int32 ChanceHiddenVarEffect::ComputeEffect()
		IL_1ddc: ldc.i4.1
		IL_1ddd: call void GameVarManager::ChangeVarValue(string, int32, bool)
		// 			for (int num31 = 0; num31 < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects.Length; num31++)
		IL_1de2: ldloc.s 11
		IL_1de4: ldc.i4.1
		IL_1de5: add
		IL_1de6: stloc.s 11

		// 			for (int num31 = 0; num31 < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects.Length; num31++)
		IL_1de8: ldloc.s 11
		IL_1dea: ldloc.1
		IL_1deb: ldfld class PlayerStats GamePlayer::Stats
		IL_1df0: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_1df5: ldarg.0
		IL_1df6: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
		IL_1dfb: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_1e00: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_1e05: ldlen
		IL_1e06: conv.i4
		IL_1e07: blt.s IL_1d91
	// end loop

	// 		gamePlayer.triggeredEffects++;
	IL_1e09: ldloc.1
	IL_1e0a: ldloc.1
	IL_1e0b: ldfld int32 GamePlayer::triggeredEffects
	IL_1e10: ldc.i4.1
	IL_1e11: add
	IL_1e12: stfld int32 GamePlayer::triggeredEffects
	// 		<h>5__8++;
	IL_1e17: ldarg.0
	IL_1e18: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_1e1d: stloc.3
	// 		if (<h>5__8 < gamePlayer.Stats.HiddenStatsEffectsToTrigger.Count)
	IL_1e1e: ldarg.0
	IL_1e1f: ldloc.3
	IL_1e20: ldc.i4.1
	IL_1e21: add
	IL_1e22: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'

	IL_1e27: ldarg.0
	IL_1e28: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_1e2d: ldloc.1
	IL_1e2e: ldfld class PlayerStats GamePlayer::Stats
	IL_1e33: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_1e38: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Count()
	IL_1e3d: blt IL_1b83

	// 		gamePlayer.Stats.HiddenStatsEffectsToTrigger.Clear();
	IL_1e42: ldloc.1
	IL_1e43: ldfld class PlayerStats GamePlayer::Stats
	IL_1e48: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_1e4d: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::Clear()
	// 		<effectCard>5__7 = null;
	IL_1e52: ldarg.0
	IL_1e53: ldnull
	IL_1e54: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'

	// 		if (gamePlayer.Stats.Specials != null && gamePlayer.Stats.Specials.Count > 0)
	IL_1e59: ldloc.1
	IL_1e5a: ldfld class PlayerStats GamePlayer::Stats
	IL_1e5f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_1e64: brfalse IL_207d

	IL_1e69: ldloc.1
	IL_1e6a: ldfld class PlayerStats GamePlayer::Stats
	IL_1e6f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_1e74: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
	IL_1e79: ldc.i4.0
	IL_1e7a: ble IL_207d

	// 			<h>5__8 = 0;
	IL_1e7f: ldarg.0
	IL_1e80: ldc.i4.0
	IL_1e81: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	// 			goto IL_2062;
	IL_1e86: br IL_2062

	// 			if (gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger.Count > 0)
	IL_1e8b: ldloc.1
	IL_1e8c: ldfld class PlayerStats GamePlayer::Stats
	IL_1e91: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_1e96: ldarg.0
	IL_1e97: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_1e9c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_1ea1: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_1ea6: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Count()
	IL_1eab: ldc.i4.0
	IL_1eac: ble IL_2052

	// 				<effectCard>5__7 = null;
	IL_1eb1: ldarg.0
	IL_1eb2: ldnull
	IL_1eb3: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				<y>5__9 = 0;
	IL_1eb8: ldarg.0
	IL_1eb9: ldc.i4.0
	IL_1eba: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	// 				goto IL_2000;
	IL_1ebf: br IL_2000

	// 			if (!(gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger[<y>5__9].Effects == null))
	IL_1ec4: ldloc.1
	IL_1ec5: ldfld class PlayerStats GamePlayer::Stats
	IL_1eca: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_1ecf: ldarg.0
	IL_1ed0: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_1ed5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_1eda: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_1edf: ldarg.0
	IL_1ee0: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_1ee5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Item(int32)
	IL_1eea: ldfld class Card StatTriggeredEffect::Effects
	IL_1eef: ldnull
	IL_1ef0: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1ef5: brtrue IL_1ff0

	// 				<effectCard>5__7 = gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger[<y>5__9].Effects.SpawnCard(instantiate: true);
	IL_1efa: ldarg.0
	IL_1efb: ldloc.1
	IL_1efc: ldfld class PlayerStats GamePlayer::Stats
	IL_1f01: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_1f06: ldarg.0
	IL_1f07: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_1f0c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_1f11: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_1f16: ldarg.0
	IL_1f17: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_1f1c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Item(int32)
	IL_1f21: ldfld class Card StatTriggeredEffect::Effects
	IL_1f26: ldc.i4.1
	IL_1f27: callvirt instance class InGameCard Card::SpawnCard(bool)
	IL_1f2c: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				if ((bool)gamePlayer.TextPrefabs.EnemySpecial)
	IL_1f31: ldloc.1
	IL_1f32: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_1f37: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_1f3c: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_1f41: brfalse.s IL_1fa7

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, <effectCard>5__7.Model.InGameName, gamePlayer.PlayedCardPos.position + new Vector3(0f, gamePlayer.effectsTextYOffset * (float)<y>5__9 + gamePlayer.effectsTextYOffset * (float)gamePlayer.triggeredEffects, 0f)));
	IL_1f43: ldloc.1
	IL_1f44: ldloc.1
	IL_1f45: ldloc.1
	IL_1f46: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_1f4b: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_1f50: ldarg.0
	IL_1f51: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_1f56: ldfld class Card InGameCard::Model
	IL_1f5b: ldfld string Card::InGameName
	IL_1f60: ldloc.1
	IL_1f61: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_1f66: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_1f6b: ldc.r4 0.0
	IL_1f70: ldloc.1
	IL_1f71: ldfld float32 GamePlayer::effectsTextYOffset
	IL_1f76: ldarg.0
	IL_1f77: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_1f7c: conv.r4
	IL_1f7d: mul
	IL_1f7e: ldloc.1
	IL_1f7f: ldfld float32 GamePlayer::effectsTextYOffset
	IL_1f84: ldloc.1
	IL_1f85: ldfld int32 GamePlayer::triggeredEffects
	IL_1f8a: conv.r4
	IL_1f8b: mul
	IL_1f8c: add
	IL_1f8d: ldc.r4 0.0
	IL_1f92: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_1f97: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_1f9c: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_1fa1: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_1fa6: pop

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayCard(<effectCard>5__7, specialUse: true, ignoreChain: true));
	IL_1fa7: ldarg.0
	IL_1fa8: ldloc.1
	IL_1fa9: ldloc.1
	IL_1faa: ldarg.0
	IL_1fab: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_1fb0: ldc.i4.1
	IL_1fb1: ldc.i4.1
	IL_1fb2: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayCard(class InGameCard, bool, bool)
	IL_1fb7: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_1fbc: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 26;
	IL_1fc1: ldarg.0
	IL_1fc2: ldc.i4.s 26
	IL_1fc4: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_1fc9: ldc.i4.1
	IL_1fca: ret

	// 		<>1__state = -1;
	IL_1fcb: ldarg.0
	IL_1fcc: ldc.i4.m1
	IL_1fcd: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		Object.Destroy(<effectCard>5__7.gameObject);
	IL_1fd2: ldarg.0
	IL_1fd3: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_1fd8: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_1fdd: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)
	// 		gamePlayer.triggeredEffects++;
	IL_1fe2: ldloc.1
	IL_1fe3: ldloc.1
	IL_1fe4: ldfld int32 GamePlayer::triggeredEffects
	IL_1fe9: ldc.i4.1
	IL_1fea: add
	IL_1feb: stfld int32 GamePlayer::triggeredEffects

	// 		<y>5__9++;
	IL_1ff0: ldarg.0
	IL_1ff1: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_1ff6: stloc.3
	// 		if (<y>5__9 < gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger.Count)
	IL_1ff7: ldarg.0
	IL_1ff8: ldloc.3
	IL_1ff9: ldc.i4.1
	IL_1ffa: add
	IL_1ffb: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'

	IL_2000: ldarg.0
	IL_2001: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_2006: ldloc.1
	IL_2007: ldfld class PlayerStats GamePlayer::Stats
	IL_200c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_2011: ldarg.0
	IL_2012: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_2017: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_201c: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_2021: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Count()
	IL_2026: blt IL_1ec4

	// 		gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger.Clear();
	IL_202b: ldloc.1
	IL_202c: ldfld class PlayerStats GamePlayer::Stats
	IL_2031: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_2036: ldarg.0
	IL_2037: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_203c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_2041: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_2046: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::Clear()
	// 		<effectCard>5__7 = null;
	IL_204b: ldarg.0
	IL_204c: ldnull
	IL_204d: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'

	// 		<h>5__8++;
	IL_2052: ldarg.0
	IL_2053: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_2058: stloc.3
	// 		if (<h>5__8 < gamePlayer.Stats.Specials.Count)
	IL_2059: ldarg.0
	IL_205a: ldloc.3
	IL_205b: ldc.i4.1
	IL_205c: add
	IL_205d: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'

	IL_2062: ldarg.0
	IL_2063: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_2068: ldloc.1
	IL_2069: ldfld class PlayerStats GamePlayer::Stats
	IL_206e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_2073: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
	IL_2078: blt IL_1e8b

	// 		if (gamePlayer.Stats.CurrentHP <= 0)
	IL_207d: ldloc.1
	IL_207e: ldfld class PlayerStats GamePlayer::Stats
	IL_2083: ldfld int32 PlayerStats::CurrentHP
	IL_2088: ldc.i4.0
	IL_2089: bgt.s IL_2093

	// 			gamePlayer.GameOver();
	IL_208b: ldloc.1
	IL_208c: call instance void GamePlayer::GameOver()
	// 			return false;
	IL_2091: ldc.i4.0
	IL_2092: ret

	// 		<>2__current = new WaitForSeconds(0.3f);
	IL_2093: ldarg.0
	IL_2094: ldc.r4 0.3
	IL_2099: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_209e: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 		<>1__state = 27;
	IL_20a3: ldarg.0
	IL_20a4: ldc.i4.s 27
	IL_20a6: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		return true;
	IL_20ab: ldc.i4.1
	IL_20ac: ret

	// 		<>1__state = -1;
	IL_20ad: ldarg.0
	IL_20ae: ldc.i4.m1
	IL_20af: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'

	// 		<x>5__6--;
	IL_20b4: ldarg.0
	IL_20b5: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_20ba: stloc.3
	// 		if (<x>5__6 >= 0)
	IL_20bb: ldarg.0
	IL_20bc: ldloc.3
	IL_20bd: ldc.i4.1
	IL_20be: sub
	IL_20bf: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'

	IL_20c4: ldarg.0
	IL_20c5: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_20ca: ldc.i4.0
	IL_20cb: bge IL_186c

	// 		gamePlayer.triggeredEffects = 0;
	IL_20d0: ldloc.1
	IL_20d1: ldc.i4.0
	IL_20d2: stfld int32 GamePlayer::triggeredEffects
	// 		if (gamePlayer.Stats.HiddenStatsEffectsToTrigger != null && gamePlayer.Stats.HiddenStatsEffectsToTrigger.Count > 0)
	IL_20d7: ldloc.1
	IL_20d8: ldfld class PlayerStats GamePlayer::Stats
	IL_20dd: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_20e2: brfalse IL_23e6

	IL_20e7: ldloc.1
	IL_20e8: ldfld class PlayerStats GamePlayer::Stats
	IL_20ed: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_20f2: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Count()
	IL_20f7: ldc.i4.0
	IL_20f8: ble IL_23e6

	// 			<effectCard>5__7 = null;
	IL_20fd: ldarg.0
	IL_20fe: ldnull
	IL_20ff: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 			<x>5__6 = 0;
	IL_2104: ldarg.0
	IL_2105: ldc.i4.0
	IL_2106: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	// 			goto IL_23b4;
	IL_210b: br IL_23b4

	// 			if (gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].Effects != null)
	IL_2110: ldloc.1
	IL_2111: ldfld class PlayerStats GamePlayer::Stats
	IL_2116: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_211b: ldarg.0
	IL_211c: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_2121: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_2126: ldfld class Card VariableTriggeredEffect::Effects
	IL_212b: ldnull
	IL_212c: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_2131: brfalse IL_220e

	// 				<effectCard>5__7 = gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].Effects.SpawnCard(instantiate: true);
	IL_2136: ldarg.0
	IL_2137: ldloc.1
	IL_2138: ldfld class PlayerStats GamePlayer::Stats
	IL_213d: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_2142: ldarg.0
	IL_2143: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_2148: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_214d: ldfld class Card VariableTriggeredEffect::Effects
	IL_2152: ldc.i4.1
	IL_2153: callvirt instance class InGameCard Card::SpawnCard(bool)
	IL_2158: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				if ((bool)gamePlayer.TextPrefabs.EnemySpecial)
	IL_215d: ldloc.1
	IL_215e: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_2163: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_2168: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_216d: brfalse.s IL_21d3

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, <effectCard>5__7.Model.InGameName, gamePlayer.PlayedCardPos.position + new Vector3(0f, gamePlayer.effectsTextYOffset * (float)<x>5__6 + gamePlayer.effectsTextYOffset * (float)gamePlayer.triggeredEffects, 0f)));
	IL_216f: ldloc.1
	IL_2170: ldloc.1
	IL_2171: ldloc.1
	IL_2172: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_2177: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_217c: ldarg.0
	IL_217d: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_2182: ldfld class Card InGameCard::Model
	IL_2187: ldfld string Card::InGameName
	IL_218c: ldloc.1
	IL_218d: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_2192: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_2197: ldc.r4 0.0
	IL_219c: ldloc.1
	IL_219d: ldfld float32 GamePlayer::effectsTextYOffset
	IL_21a2: ldarg.0
	IL_21a3: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_21a8: conv.r4
	IL_21a9: mul
	IL_21aa: ldloc.1
	IL_21ab: ldfld float32 GamePlayer::effectsTextYOffset
	IL_21b0: ldloc.1
	IL_21b1: ldfld int32 GamePlayer::triggeredEffects
	IL_21b6: conv.r4
	IL_21b7: mul
	IL_21b8: add
	IL_21b9: ldc.r4 0.0
	IL_21be: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_21c3: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_21c8: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_21cd: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_21d2: pop

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayCard(<effectCard>5__7, specialUse: true, ignoreChain: true));
	IL_21d3: ldarg.0
	IL_21d4: ldloc.1
	IL_21d5: ldloc.1
	IL_21d6: ldarg.0
	IL_21d7: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_21dc: ldc.i4.1
	IL_21dd: ldc.i4.1
	IL_21de: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayCard(class InGameCard, bool, bool)
	IL_21e3: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_21e8: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 28;
	IL_21ed: ldarg.0
	IL_21ee: ldc.i4.s 28
	IL_21f0: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_21f5: ldc.i4.1
	IL_21f6: ret

	// 		<>1__state = -1;
	IL_21f7: ldarg.0
	IL_21f8: ldc.i4.m1
	IL_21f9: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		Object.Destroy(<effectCard>5__7.gameObject);
	IL_21fe: ldarg.0
	IL_21ff: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_2204: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_2209: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.AddLootFromEnemy(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].UnlockedLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].UpgradeMessage));
	IL_220e: ldarg.0
	IL_220f: ldloc.1
	IL_2210: ldloc.1
	IL_2211: ldloc.1
	IL_2212: ldfld class PlayerStats GamePlayer::Stats
	IL_2217: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_221c: ldarg.0
	IL_221d: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_2222: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_2227: ldfld class LootPack[] VariableTriggeredEffect::UnlockedLoot
	IL_222c: ldloc.1
	IL_222d: ldfld class PlayerStats GamePlayer::Stats
	IL_2232: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_2237: ldarg.0
	IL_2238: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_223d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_2242: ldfld string VariableTriggeredEffect::UpgradeMessage
	IL_2247: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::AddLootFromEnemy(class LootPack[], string)
	IL_224c: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_2251: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 		<>1__state = 29;
	IL_2256: ldarg.0
	IL_2257: ldc.i4.s 29
	IL_2259: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		return true;
	IL_225e: ldc.i4.1
	IL_225f: ret

	// 		<>1__state = -1;
	IL_2260: ldarg.0
	IL_2261: ldc.i4.m1
	IL_2262: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.AddInRunLoot(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].UnlockedInRunLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].RuleForInRunLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].RandomInRunAmt));
	IL_2267: ldarg.0
	IL_2268: ldloc.1
	IL_2269: ldloc.1
	IL_226a: ldloc.1
	IL_226b: ldfld class PlayerStats GamePlayer::Stats
	IL_2270: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_2275: ldarg.0
	IL_2276: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_227b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_2280: ldfld class InRunLoot[] VariableTriggeredEffect::UnlockedInRunLoot
	IL_2285: ldloc.1
	IL_2286: ldfld class PlayerStats GamePlayer::Stats
	IL_228b: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_2290: ldarg.0
	IL_2291: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_2296: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_229b: ldfld valuetype LootRule VariableTriggeredEffect::RuleForInRunLoot
	IL_22a0: ldloc.1
	IL_22a1: ldfld class PlayerStats GamePlayer::Stats
	IL_22a6: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_22ab: ldarg.0
	IL_22ac: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_22b1: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_22b6: ldfld int32 VariableTriggeredEffect::RandomInRunAmt
	IL_22bb: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::AddInRunLoot(class InRunLoot[], valuetype LootRule, int32)
	IL_22c0: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_22c5: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 		<>1__state = 30;
	IL_22ca: ldarg.0
	IL_22cb: ldc.i4.s 30
	IL_22cd: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		return true;
	IL_22d2: ldc.i4.1
	IL_22d3: ret

	// 		<>1__state = -1;
	IL_22d4: ldarg.0
	IL_22d5: ldc.i4.m1
	IL_22d6: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		if (gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].VariableEffects != null && gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].VariableEffects.Length != 0)
	IL_22db: ldloc.1
	IL_22dc: ldfld class PlayerStats GamePlayer::Stats
	IL_22e1: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_22e6: ldarg.0
	IL_22e7: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_22ec: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_22f1: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
	IL_22f6: brfalse IL_2396

	IL_22fb: ldloc.1
	IL_22fc: ldfld class PlayerStats GamePlayer::Stats
	IL_2301: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_2306: ldarg.0
	IL_2307: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_230c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_2311: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
	IL_2316: ldlen
	IL_2317: brfalse.s IL_2396

	// 			for (int num6 = 0; num6 < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].VariableEffects.Length; num6++)
	IL_2319: ldc.i4.0
	IL_231a: stloc.s 12
	// 				GameVarManager.ChangeVarValue(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].VariableEffects[num6].Variable.VarID, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].VariableEffects[num6].ComputeEffect(), updateEffects: true);
	IL_231c: br.s IL_2375
	// loop start (head: IL_2375)
		IL_231e: ldloc.1
		IL_231f: ldfld class PlayerStats GamePlayer::Stats
		IL_2324: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_2329: ldarg.0
		IL_232a: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_232f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_2334: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_2339: ldloc.s 12
		IL_233b: ldelem.ref
		IL_233c: ldfld class GameVar ChanceHiddenVarEffect::Variable
		IL_2341: ldfld string GameVar::VarID
		IL_2346: ldloc.1
		IL_2347: ldfld class PlayerStats GamePlayer::Stats
		IL_234c: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_2351: ldarg.0
		IL_2352: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_2357: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_235c: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_2361: ldloc.s 12
		IL_2363: ldelem.ref
		IL_2364: callvirt instance int32 ChanceHiddenVarEffect::ComputeEffect()
		IL_2369: ldc.i4.1
		IL_236a: call void GameVarManager::ChangeVarValue(string, int32, bool)
		// 			for (int num6 = 0; num6 < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].VariableEffects.Length; num6++)
		IL_236f: ldloc.s 12
		IL_2371: ldc.i4.1
		IL_2372: add
		IL_2373: stloc.s 12

		// 			for (int num6 = 0; num6 < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].VariableEffects.Length; num6++)
		IL_2375: ldloc.s 12
		IL_2377: ldloc.1
		IL_2378: ldfld class PlayerStats GamePlayer::Stats
		IL_237d: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_2382: ldarg.0
		IL_2383: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_2388: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_238d: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_2392: ldlen
		IL_2393: conv.i4
		IL_2394: blt.s IL_231e
	// end loop

	// 		gamePlayer.triggeredEffects++;
	IL_2396: ldloc.1
	IL_2397: ldloc.1
	IL_2398: ldfld int32 GamePlayer::triggeredEffects
	IL_239d: ldc.i4.1
	IL_239e: add
	IL_239f: stfld int32 GamePlayer::triggeredEffects
	// 		<x>5__6++;
	IL_23a4: ldarg.0
	IL_23a5: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_23aa: stloc.3
	// 		if (<x>5__6 < gamePlayer.Stats.HiddenStatsEffectsToTrigger.Count)
	IL_23ab: ldarg.0
	IL_23ac: ldloc.3
	IL_23ad: ldc.i4.1
	IL_23ae: add
	IL_23af: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'

	IL_23b4: ldarg.0
	IL_23b5: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_23ba: ldloc.1
	IL_23bb: ldfld class PlayerStats GamePlayer::Stats
	IL_23c0: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_23c5: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Count()
	IL_23ca: blt IL_2110

	// 		gamePlayer.Stats.HiddenStatsEffectsToTrigger.Clear();
	IL_23cf: ldloc.1
	IL_23d0: ldfld class PlayerStats GamePlayer::Stats
	IL_23d5: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_23da: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::Clear()
	// 		<effectCard>5__7 = null;
	IL_23df: ldarg.0
	IL_23e0: ldnull
	IL_23e1: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'

	// 		if (gamePlayer.Stats.Specials != null && gamePlayer.Stats.Specials.Count > 0)
	IL_23e6: ldloc.1
	IL_23e7: ldfld class PlayerStats GamePlayer::Stats
	IL_23ec: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_23f1: brfalse IL_260a

	IL_23f6: ldloc.1
	IL_23f7: ldfld class PlayerStats GamePlayer::Stats
	IL_23fc: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_2401: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
	IL_2406: ldc.i4.0
	IL_2407: ble IL_260a

	// 			<x>5__6 = 0;
	IL_240c: ldarg.0
	IL_240d: ldc.i4.0
	IL_240e: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	// 			goto IL_25ef;
	IL_2413: br IL_25ef

	// 			if (gamePlayer.Stats.Specials[<x>5__6].EffectsToTrigger.Count > 0)
	IL_2418: ldloc.1
	IL_2419: ldfld class PlayerStats GamePlayer::Stats
	IL_241e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_2423: ldarg.0
	IL_2424: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_2429: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_242e: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_2433: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Count()
	IL_2438: ldc.i4.0
	IL_2439: ble IL_25df

	// 				<effectCard>5__7 = null;
	IL_243e: ldarg.0
	IL_243f: ldnull
	IL_2440: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				<h>5__8 = 0;
	IL_2445: ldarg.0
	IL_2446: ldc.i4.0
	IL_2447: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	// 				goto IL_258d;
	IL_244c: br IL_258d

	// 			if (!(gamePlayer.Stats.Specials[<x>5__6].EffectsToTrigger[<h>5__8].Effects == null))
	IL_2451: ldloc.1
	IL_2452: ldfld class PlayerStats GamePlayer::Stats
	IL_2457: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_245c: ldarg.0
	IL_245d: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_2462: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_2467: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_246c: ldarg.0
	IL_246d: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_2472: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Item(int32)
	IL_2477: ldfld class Card StatTriggeredEffect::Effects
	IL_247c: ldnull
	IL_247d: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_2482: brtrue IL_257d

	// 				<effectCard>5__7 = gamePlayer.Stats.Specials[<x>5__6].EffectsToTrigger[<h>5__8].Effects.SpawnCard(instantiate: true);
	IL_2487: ldarg.0
	IL_2488: ldloc.1
	IL_2489: ldfld class PlayerStats GamePlayer::Stats
	IL_248e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_2493: ldarg.0
	IL_2494: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_2499: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_249e: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_24a3: ldarg.0
	IL_24a4: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_24a9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Item(int32)
	IL_24ae: ldfld class Card StatTriggeredEffect::Effects
	IL_24b3: ldc.i4.1
	IL_24b4: callvirt instance class InGameCard Card::SpawnCard(bool)
	IL_24b9: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				if ((bool)gamePlayer.TextPrefabs.EnemySpecial)
	IL_24be: ldloc.1
	IL_24bf: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_24c4: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_24c9: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_24ce: brfalse.s IL_2534

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, <effectCard>5__7.Model.InGameName, gamePlayer.PlayedCardPos.position + new Vector3(0f, gamePlayer.effectsTextYOffset * (float)<h>5__8 + gamePlayer.effectsTextYOffset * (float)gamePlayer.triggeredEffects, 0f)));
	IL_24d0: ldloc.1
	IL_24d1: ldloc.1
	IL_24d2: ldloc.1
	IL_24d3: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_24d8: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_24dd: ldarg.0
	IL_24de: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_24e3: ldfld class Card InGameCard::Model
	IL_24e8: ldfld string Card::InGameName
	IL_24ed: ldloc.1
	IL_24ee: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_24f3: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_24f8: ldc.r4 0.0
	IL_24fd: ldloc.1
	IL_24fe: ldfld float32 GamePlayer::effectsTextYOffset
	IL_2503: ldarg.0
	IL_2504: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_2509: conv.r4
	IL_250a: mul
	IL_250b: ldloc.1
	IL_250c: ldfld float32 GamePlayer::effectsTextYOffset
	IL_2511: ldloc.1
	IL_2512: ldfld int32 GamePlayer::triggeredEffects
	IL_2517: conv.r4
	IL_2518: mul
	IL_2519: add
	IL_251a: ldc.r4 0.0
	IL_251f: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_2524: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_2529: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_252e: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_2533: pop

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayCard(<effectCard>5__7, specialUse: true, ignoreChain: true));
	IL_2534: ldarg.0
	IL_2535: ldloc.1
	IL_2536: ldloc.1
	IL_2537: ldarg.0
	IL_2538: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_253d: ldc.i4.1
	IL_253e: ldc.i4.1
	IL_253f: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayCard(class InGameCard, bool, bool)
	IL_2544: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_2549: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 31;
	IL_254e: ldarg.0
	IL_254f: ldc.i4.s 31
	IL_2551: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_2556: ldc.i4.1
	IL_2557: ret

	// 		<>1__state = -1;
	IL_2558: ldarg.0
	IL_2559: ldc.i4.m1
	IL_255a: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		Object.Destroy(<effectCard>5__7.gameObject);
	IL_255f: ldarg.0
	IL_2560: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_2565: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_256a: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)
	// 		gamePlayer.triggeredEffects++;
	IL_256f: ldloc.1
	IL_2570: ldloc.1
	IL_2571: ldfld int32 GamePlayer::triggeredEffects
	IL_2576: ldc.i4.1
	IL_2577: add
	IL_2578: stfld int32 GamePlayer::triggeredEffects

	// 		<h>5__8++;
	IL_257d: ldarg.0
	IL_257e: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_2583: stloc.3
	// 		if (<h>5__8 < gamePlayer.Stats.Specials[<x>5__6].EffectsToTrigger.Count)
	IL_2584: ldarg.0
	IL_2585: ldloc.3
	IL_2586: ldc.i4.1
	IL_2587: add
	IL_2588: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'

	IL_258d: ldarg.0
	IL_258e: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_2593: ldloc.1
	IL_2594: ldfld class PlayerStats GamePlayer::Stats
	IL_2599: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_259e: ldarg.0
	IL_259f: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_25a4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_25a9: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_25ae: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Count()
	IL_25b3: blt IL_2451

	// 		gamePlayer.Stats.Specials[<x>5__6].EffectsToTrigger.Clear();
	IL_25b8: ldloc.1
	IL_25b9: ldfld class PlayerStats GamePlayer::Stats
	IL_25be: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_25c3: ldarg.0
	IL_25c4: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_25c9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_25ce: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_25d3: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::Clear()
	// 		<effectCard>5__7 = null;
	IL_25d8: ldarg.0
	IL_25d9: ldnull
	IL_25da: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'

	// 		<x>5__6++;
	IL_25df: ldarg.0
	IL_25e0: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_25e5: stloc.3
	// 		if (<x>5__6 < gamePlayer.Stats.Specials.Count)
	IL_25e6: ldarg.0
	IL_25e7: ldloc.3
	IL_25e8: ldc.i4.1
	IL_25e9: add
	IL_25ea: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'

	IL_25ef: ldarg.0
	IL_25f0: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_25f5: ldloc.1
	IL_25f6: ldfld class PlayerStats GamePlayer::Stats
	IL_25fb: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_2600: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
	IL_2605: blt IL_2418

	// 		if (gamePlayer.Stats.CurrentHP <= 0)
	IL_260a: ldloc.1
	IL_260b: ldfld class PlayerStats GamePlayer::Stats
	IL_2610: ldfld int32 PlayerStats::CurrentHP
	IL_2615: ldc.i4.0
	IL_2616: bgt.s IL_2620

	// 			gamePlayer.GameOver();
	IL_2618: ldloc.1
	IL_2619: call instance void GamePlayer::GameOver()
	// 			return false;
	IL_261e: ldc.i4.0
	IL_261f: ret

	// 		if ((bool)<currentEnemy>5__2 && <currentEnemy>5__2.CurrentHP != 0 && !gamePlayer.CurrentRoom.DynamicHiddenEnemies.Contains(<currentEnemy>5__2))
	IL_2620: ldarg.0
	IL_2621: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_2626: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_262b: brfalse IL_9287

	IL_2630: ldarg.0
	IL_2631: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_2636: ldfld int32 InGameEnemy::CurrentHP
	IL_263b: brfalse IL_9287

	// 			if (<currentEnemy>5__2.RangeStunned > 0)
	IL_2640: ldloc.1
	IL_2641: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_2646: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::DynamicHiddenEnemies
	IL_264b: ldarg.0
	IL_264c: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_2651: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Contains(!0)
	IL_2656: brtrue IL_9287

	IL_265b: ldarg.0
	IL_265c: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_2661: ldfld int32 InGameEnemy::RangeStunned
	IL_2666: ldc.i4.0
	IL_2667: ble IL_29aa

	// 				<currentEnemy>5__2.RangeStunned--;
	IL_266c: ldarg.0
	IL_266d: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_2672: dup
	IL_2673: ldfld int32 InGameEnemy::RangeStunned
	IL_2678: ldc.i4.1
	IL_2679: sub
	IL_267a: stfld int32 InGameEnemy::RangeStunned
	// 				if ((bool)gamePlayer.TextPrefabs.EnemyStunned && !<currentEnemy>5__2.DisplayingMessage("Getting\ncloser"))
	IL_267f: ldloc.1
	IL_2680: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_2685: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_268a: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_268f: brfalse IL_27bf

	IL_2694: ldarg.0
	IL_2695: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_269a: ldstr "Getting\ncloser"
	IL_269f: callvirt instance bool InGameEnemy::DisplayingMessage(string)
	IL_26a4: brtrue IL_27bf

	// 					if (<currentEnemy>5__2.RangeStunned == 0)
	IL_26a9: ldarg.0
	IL_26aa: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_26af: ldfld int32 InGameEnemy::RangeStunned
	IL_26b4: brtrue.s IL_2723

	// 						gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Getting\ncloser", <currentEnemy>5__2.transform.position - new Vector3(0f, <currentEnemy>5__2.Graphics.UnscaledHeight / 1.5f + gamePlayer.effectsTextYOffset * (float)<currentEnemy>5__2.DisplayedMessages, 0f)));
	IL_26b6: ldloc.1
	IL_26b7: ldloc.1
	IL_26b8: ldloc.1
	IL_26b9: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_26be: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_26c3: ldstr "Getting\ncloser"
	IL_26c8: ldarg.0
	IL_26c9: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_26ce: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_26d3: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_26d8: ldc.r4 0.0
	IL_26dd: ldarg.0
	IL_26de: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_26e3: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_26e8: callvirt instance float32 EnemyGraphics::get_UnscaledHeight()
	IL_26ed: ldc.r4 1.5
	IL_26f2: div
	IL_26f3: ldloc.1
	IL_26f4: ldfld float32 GamePlayer::effectsTextYOffset
	IL_26f9: ldarg.0
	IL_26fa: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_26ff: callvirt instance int32 InGameEnemy::get_DisplayedMessages()
	IL_2704: conv.r4
	IL_2705: mul
	IL_2706: add
	IL_2707: ldc.r4 0.0
	IL_270c: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_2711: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_2716: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_271b: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_2720: pop
	// 						gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Getting\ncloser", <currentEnemy>5__2.transform.position - new Vector3(0f, <currentEnemy>5__2.Graphics.Height / 1.5f + gamePlayer.effectsTextYOffset * (float)<currentEnemy>5__2.DisplayedMessages, 0f)));
	IL_2721: br.s IL_278e

	IL_2723: ldloc.1
	IL_2724: ldloc.1
	IL_2725: ldloc.1
	IL_2726: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_272b: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_2730: ldstr "Getting\ncloser"
	IL_2735: ldarg.0
	IL_2736: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_273b: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_2740: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_2745: ldc.r4 0.0
	IL_274a: ldarg.0
	IL_274b: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_2750: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_2755: callvirt instance float32 EnemyGraphics::get_Height()
	IL_275a: ldc.r4 1.5
	IL_275f: div
	IL_2760: ldloc.1
	IL_2761: ldfld float32 GamePlayer::effectsTextYOffset
	IL_2766: ldarg.0
	IL_2767: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_276c: callvirt instance int32 InGameEnemy::get_DisplayedMessages()
	IL_2771: conv.r4
	IL_2772: mul
	IL_2773: add
	IL_2774: ldc.r4 0.0
	IL_2779: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_277e: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_2783: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_2788: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_278d: pop

	// 					<currentEnemy>5__2.DisplayMessage("Getting\ncloser");
	IL_278e: ldarg.0
	IL_278f: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_2794: ldstr "Getting\ncloser"
	IL_2799: callvirt instance void InGameEnemy::DisplayMessage(string)
	// 					<>2__current = new WaitForSeconds(0.3f);
	IL_279e: ldarg.0
	IL_279f: ldc.r4 0.3
	IL_27a4: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_27a9: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 					<>1__state = 32;
	IL_27ae: ldarg.0
	IL_27af: ldc.i4.s 32
	IL_27b1: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 					return true;
	IL_27b6: ldc.i4.1
	IL_27b7: ret

	// 		<>1__state = -1;
	IL_27b8: ldarg.0
	IL_27b9: ldc.i4.m1
	IL_27ba: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'

	// 		if (<currentEnemy>5__2.Slow)
	IL_27bf: ldarg.0
	IL_27c0: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_27c5: ldfld bool InGameEnemy::Slow
	IL_27ca: brfalse IL_28a6

	// 			<currentEnemy>5__2.Slow = false;
	IL_27cf: ldarg.0
	IL_27d0: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_27d5: ldc.i4.0
	IL_27d6: stfld bool InGameEnemy::Slow
	// 			if ((bool)gamePlayer.TextPrefabs.EnemyStunned && !<currentEnemy>5__2.DisplayingMessage("Slow"))
	IL_27db: ldloc.1
	IL_27dc: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_27e1: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_27e6: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_27eb: brfalse IL_9287

	IL_27f0: ldarg.0
	IL_27f1: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_27f6: ldstr "Slow"
	IL_27fb: callvirt instance bool InGameEnemy::DisplayingMessage(string)
	IL_2800: brtrue IL_9287

	// 				gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Slow", <currentEnemy>5__2.transform.position - new Vector3(0f, <currentEnemy>5__2.Graphics.Height / 1.5f + gamePlayer.effectsTextYOffset * (float)<currentEnemy>5__2.DisplayedMessages, 0f)));
	IL_2805: ldloc.1
	IL_2806: ldloc.1
	IL_2807: ldloc.1
	IL_2808: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_280d: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_2812: ldstr "Slow"
	IL_2817: ldarg.0
	IL_2818: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_281d: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_2822: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_2827: ldc.r4 0.0
	IL_282c: ldarg.0
	IL_282d: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_2832: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_2837: callvirt instance float32 EnemyGraphics::get_Height()
	IL_283c: ldc.r4 1.5
	IL_2841: div
	IL_2842: ldloc.1
	IL_2843: ldfld float32 GamePlayer::effectsTextYOffset
	IL_2848: ldarg.0
	IL_2849: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_284e: callvirt instance int32 InGameEnemy::get_DisplayedMessages()
	IL_2853: conv.r4
	IL_2854: mul
	IL_2855: add
	IL_2856: ldc.r4 0.0
	IL_285b: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_2860: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_2865: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_286a: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_286f: pop
	// 				<currentEnemy>5__2.DisplayMessage("Slow");
	IL_2870: ldarg.0
	IL_2871: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_2876: ldstr "Slow"
	IL_287b: callvirt instance void InGameEnemy::DisplayMessage(string)
	// 				<>2__current = new WaitForSeconds(0.3f);
	IL_2880: ldarg.0
	IL_2881: ldc.r4 0.3
	IL_2886: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_288b: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 33;
	IL_2890: ldarg.0
	IL_2891: ldc.i4.s 33
	IL_2893: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_2898: ldc.i4.1
	IL_2899: ret

	// 		<>1__state = -1;
	IL_289a: ldarg.0
	IL_289b: ldc.i4.m1
	IL_289c: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		goto IL_9287;
	IL_28a1: br IL_9287

	// 			if (<currentEnemy>5__2.Model.RangedAttack)
	IL_28a6: ldarg.0
	IL_28a7: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_28ac: ldfld class Enemy InGameEnemy::Model
	IL_28b1: ldfld bool Enemy::RangedAttack
	IL_28b6: brtrue IL_29aa

	// 			if (<currentEnemy>5__2.Unaware > 0)
	IL_28bb: ldarg.0
	IL_28bc: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_28c1: ldfld int32 InGameEnemy::Unaware
	IL_28c6: ldc.i4.0
	IL_28c7: ble IL_9287

	// 				if ((bool)gamePlayer.TextPrefabs.EnemyStunned && !<currentEnemy>5__2.DisplayingMessage("Unaware!"))
	IL_28cc: ldloc.1
	IL_28cd: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_28d2: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_28d7: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_28dc: brfalse IL_2992

	IL_28e1: ldarg.0
	IL_28e2: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_28e7: ldstr "Unaware!"
	IL_28ec: callvirt instance bool InGameEnemy::DisplayingMessage(string)
	IL_28f1: brtrue IL_2992

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Unaware!", <currentEnemy>5__2.transform.position - new Vector3(0f, <currentEnemy>5__2.Graphics.Height / 1.5f + gamePlayer.effectsTextYOffset * (float)<currentEnemy>5__2.DisplayedMessages, 0f)));
	IL_28f6: ldloc.1
	IL_28f7: ldloc.1
	IL_28f8: ldloc.1
	IL_28f9: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_28fe: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_2903: ldstr "Unaware!"
	IL_2908: ldarg.0
	IL_2909: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_290e: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_2913: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_2918: ldc.r4 0.0
	IL_291d: ldarg.0
	IL_291e: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_2923: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_2928: callvirt instance float32 EnemyGraphics::get_Height()
	IL_292d: ldc.r4 1.5
	IL_2932: div
	IL_2933: ldloc.1
	IL_2934: ldfld float32 GamePlayer::effectsTextYOffset
	IL_2939: ldarg.0
	IL_293a: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_293f: callvirt instance int32 InGameEnemy::get_DisplayedMessages()
	IL_2944: conv.r4
	IL_2945: mul
	IL_2946: add
	IL_2947: ldc.r4 0.0
	IL_294c: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_2951: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_2956: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_295b: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_2960: pop
	// 					<currentEnemy>5__2.DisplayMessage("Unaware!");
	IL_2961: ldarg.0
	IL_2962: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_2967: ldstr "Unaware!"
	IL_296c: callvirt instance void InGameEnemy::DisplayMessage(string)
	// 					<>2__current = new WaitForSeconds(0.3f);
	IL_2971: ldarg.0
	IL_2972: ldc.r4 0.3
	IL_2977: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_297c: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 					<>1__state = 34;
	IL_2981: ldarg.0
	IL_2982: ldc.i4.s 34
	IL_2984: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 					return true;
	IL_2989: ldc.i4.1
	IL_298a: ret

	// 		<>1__state = -1;
	IL_298b: ldarg.0
	IL_298c: ldc.i4.m1
	IL_298d: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'

	// 		<currentEnemy>5__2.Unaware--;
	IL_2992: ldarg.0
	IL_2993: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_2998: dup
	IL_2999: ldfld int32 InGameEnemy::Unaware
	IL_299e: ldc.i4.1
	IL_299f: sub
	IL_29a0: stfld int32 InGameEnemy::Unaware
	// 		goto IL_9287;
	IL_29a5: br IL_9287

	// 		if (<currentEnemy>5__2.Slow)
	IL_29aa: ldarg.0
	IL_29ab: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_29b0: ldfld bool InGameEnemy::Slow
	IL_29b5: brfalse IL_2a91

	// 			<currentEnemy>5__2.Slow = false;
	IL_29ba: ldarg.0
	IL_29bb: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_29c0: ldc.i4.0
	IL_29c1: stfld bool InGameEnemy::Slow
	// 			if ((bool)gamePlayer.TextPrefabs.EnemyStunned && !<currentEnemy>5__2.DisplayingMessage("Slow"))
	IL_29c6: ldloc.1
	IL_29c7: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_29cc: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_29d1: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_29d6: brfalse IL_9287

	IL_29db: ldarg.0
	IL_29dc: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_29e1: ldstr "Slow"
	IL_29e6: callvirt instance bool InGameEnemy::DisplayingMessage(string)
	IL_29eb: brtrue IL_9287

	// 				gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Slow", <currentEnemy>5__2.transform.position - new Vector3(0f, <currentEnemy>5__2.Graphics.Height / 1.5f + gamePlayer.effectsTextYOffset * (float)<currentEnemy>5__2.DisplayedMessages, 0f)));
	IL_29f0: ldloc.1
	IL_29f1: ldloc.1
	IL_29f2: ldloc.1
	IL_29f3: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_29f8: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_29fd: ldstr "Slow"
	IL_2a02: ldarg.0
	IL_2a03: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_2a08: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_2a0d: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_2a12: ldc.r4 0.0
	IL_2a17: ldarg.0
	IL_2a18: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_2a1d: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_2a22: callvirt instance float32 EnemyGraphics::get_Height()
	IL_2a27: ldc.r4 1.5
	IL_2a2c: div
	IL_2a2d: ldloc.1
	IL_2a2e: ldfld float32 GamePlayer::effectsTextYOffset
	IL_2a33: ldarg.0
	IL_2a34: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_2a39: callvirt instance int32 InGameEnemy::get_DisplayedMessages()
	IL_2a3e: conv.r4
	IL_2a3f: mul
	IL_2a40: add
	IL_2a41: ldc.r4 0.0
	IL_2a46: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_2a4b: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_2a50: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_2a55: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_2a5a: pop
	// 				<currentEnemy>5__2.DisplayMessage("Slow");
	IL_2a5b: ldarg.0
	IL_2a5c: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_2a61: ldstr "Slow"
	IL_2a66: callvirt instance void InGameEnemy::DisplayMessage(string)
	// 				<>2__current = new WaitForSeconds(0.3f);
	IL_2a6b: ldarg.0
	IL_2a6c: ldc.r4 0.3
	IL_2a71: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_2a76: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 35;
	IL_2a7b: ldarg.0
	IL_2a7c: ldc.i4.s 35
	IL_2a7e: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_2a83: ldc.i4.1
	IL_2a84: ret

	// 		<>1__state = -1;
	IL_2a85: ldarg.0
	IL_2a86: ldc.i4.m1
	IL_2a87: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		goto IL_9287;
	IL_2a8c: br IL_9287

	// 		if (<currentEnemy>5__2.Unaware > 0)
	IL_2a91: ldarg.0
	IL_2a92: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_2a97: ldfld int32 InGameEnemy::Unaware
	IL_2a9c: ldc.i4.0
	IL_2a9d: ble IL_39a9

	// 			if (<tmpSpecialsToActivate>5__5.Count > 0)
	IL_2aa2: ldarg.0
	IL_2aa3: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_2aa8: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<int32>::get_Count()
	IL_2aad: ldc.i4.0
	IL_2aae: ble IL_332f

	// 				<x>5__6 = <tmpSpecialsToActivate>5__5.Count - 1;
	IL_2ab3: ldarg.0
	IL_2ab4: ldarg.0
	IL_2ab5: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_2aba: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<int32>::get_Count()
	IL_2abf: ldc.i4.1
	IL_2ac0: sub
	IL_2ac1: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	// 				goto IL_3323;
	IL_2ac6: br IL_3323

	// 			if (gamePlayer.CanDoSpecial(<currentEnemy>5__2, <tmpSpecialsToActivate>5__5[<x>5__6]))
	IL_2acb: ldloc.1
	IL_2acc: ldarg.0
	IL_2acd: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_2ad2: ldarg.0
	IL_2ad3: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_2ad8: ldarg.0
	IL_2ad9: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_2ade: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_2ae3: call instance bool GamePlayer::CanDoSpecial(class InGameEnemy, int32)
	IL_2ae8: brfalse IL_3313

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.ActivateEnemySpecial(<currentEnemy>5__2, <tmpSpecialsToActivate>5__5[<x>5__6]));
	IL_2aed: ldarg.0
	IL_2aee: ldloc.1
	IL_2aef: ldloc.1
	IL_2af0: ldarg.0
	IL_2af1: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_2af6: ldarg.0
	IL_2af7: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_2afc: ldarg.0
	IL_2afd: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_2b02: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_2b07: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::ActivateEnemySpecial(class InGameEnemy, int32)
	IL_2b0c: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_2b11: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 36;
	IL_2b16: ldarg.0
	IL_2b17: ldc.i4.s 36
	IL_2b19: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_2b1e: ldc.i4.1
	IL_2b1f: ret

	// 		<>1__state = -1;
	IL_2b20: ldarg.0
	IL_2b21: ldc.i4.m1
	IL_2b22: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		if (<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].OverrideAttack && gamePlayer.EnemySpecialHappened)
	IL_2b27: ldarg.0
	IL_2b28: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_2b2d: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_2b32: ldarg.0
	IL_2b33: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_2b38: ldarg.0
	IL_2b39: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_2b3e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_2b43: ldelem.ref
	IL_2b44: ldfld bool EnemySpecial::OverrideAttack
	IL_2b49: brfalse.s IL_2b5a

	IL_2b4b: ldloc.1
	IL_2b4c: ldfld bool GamePlayer::EnemySpecialHappened
	IL_2b51: brfalse.s IL_2b5a

	// 			<canDoRegularAttack>5__4 = false;
	IL_2b53: ldarg.0
	IL_2b54: ldc.i4.0
	IL_2b55: stfld bool GamePlayer/'<EnemyTurn>d__173'::'<canDoRegularAttack>5__4'

	// 		if (<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].Trigger == SpecialTriggerings.EveryXTurn)
	IL_2b5a: ldarg.0
	IL_2b5b: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_2b60: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_2b65: ldarg.0
	IL_2b66: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_2b6b: ldarg.0
	IL_2b6c: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_2b71: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_2b76: ldelem.ref
	IL_2b77: ldfld valuetype SpecialTriggerings EnemySpecial::Trigger
	IL_2b7c: ldc.i4.1
	IL_2b7d: bne.un IL_2c1b

	// 			if (!<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].UseOnlyOnce)
	IL_2b82: ldarg.0
	IL_2b83: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_2b88: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_2b8d: ldarg.0
	IL_2b8e: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_2b93: ldarg.0
	IL_2b94: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_2b99: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_2b9e: ldelem.ref
	IL_2b9f: ldfld bool EnemySpecial::UseOnlyOnce
	IL_2ba4: brtrue.s IL_2bf1

	// 				<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].TriggerValue = <currentEnemy>5__2.Model.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].TriggerValue;
	IL_2ba6: ldarg.0
	IL_2ba7: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_2bac: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_2bb1: ldarg.0
	IL_2bb2: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_2bb7: ldarg.0
	IL_2bb8: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_2bbd: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_2bc2: ldelem.ref
	IL_2bc3: ldarg.0
	IL_2bc4: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_2bc9: ldfld class Enemy InGameEnemy::Model
	IL_2bce: ldfld class EnemySpecial[] Enemy::Specials
	IL_2bd3: ldarg.0
	IL_2bd4: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_2bd9: ldarg.0
	IL_2bda: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_2bdf: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_2be4: ldelem.ref
	IL_2be5: ldfld int32 EnemySpecial::TriggerValue
	IL_2bea: stfld int32 EnemySpecial::TriggerValue
	// 				<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].TriggerValue--;
	IL_2bef: br.s IL_2c1b

	IL_2bf1: ldarg.0
	IL_2bf2: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_2bf7: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_2bfc: ldarg.0
	IL_2bfd: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_2c02: ldarg.0
	IL_2c03: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_2c08: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_2c0d: ldelem.ref
	IL_2c0e: dup
	IL_2c0f: ldfld int32 EnemySpecial::TriggerValue
	IL_2c14: ldc.i4.1
	IL_2c15: sub
	IL_2c16: stfld int32 EnemySpecial::TriggerValue

	// 		if (<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions != null && <currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions.Length != 0)
	IL_2c1b: ldarg.0
	IL_2c1c: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_2c21: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_2c26: ldarg.0
	IL_2c27: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_2c2c: ldarg.0
	IL_2c2d: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_2c32: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_2c37: ldelem.ref
	IL_2c38: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
	IL_2c3d: brfalse IL_2d91

	IL_2c42: ldarg.0
	IL_2c43: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_2c48: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_2c4d: ldarg.0
	IL_2c4e: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_2c53: ldarg.0
	IL_2c54: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_2c59: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_2c5e: ldelem.ref
	IL_2c5f: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
	IL_2c64: ldlen
	IL_2c65: brfalse IL_2d91

	// 			for (int num3 = 0; num3 < <currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions.Length; num3++)
	IL_2c6a: ldc.i4.0
	IL_2c6b: stloc.s 13
	// 				if (<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions[num3].Trigger == SpecialTriggerings.EveryXTurn)
	IL_2c6d: br IL_2d66
	// loop start (head: IL_2d66)
		IL_2c72: ldarg.0
		IL_2c73: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_2c78: ldfld class EnemySpecial[] InGameEnemy::Specials
		IL_2c7d: ldarg.0
		IL_2c7e: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
		IL_2c83: ldarg.0
		IL_2c84: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_2c89: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
		IL_2c8e: ldelem.ref
		IL_2c8f: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
		IL_2c94: ldloc.s 13
		IL_2c96: ldelema EnemySpecialCondition
		IL_2c9b: ldfld valuetype SpecialTriggerings EnemySpecialCondition::Trigger
		IL_2ca0: ldc.i4.1
		IL_2ca1: bne.un IL_2d60

		// 					if (!<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].UseOnlyOnce)
		IL_2ca6: ldarg.0
		IL_2ca7: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_2cac: ldfld class EnemySpecial[] InGameEnemy::Specials
		IL_2cb1: ldarg.0
		IL_2cb2: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
		IL_2cb7: ldarg.0
		IL_2cb8: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_2cbd: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
		IL_2cc2: ldelem.ref
		IL_2cc3: ldfld bool EnemySpecial::UseOnlyOnce
		IL_2cc8: brtrue.s IL_2d2d

		// 						<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions[num3].TriggerValue = <currentEnemy>5__2.Model.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions[num3].TriggerValue;
		IL_2cca: ldarg.0
		IL_2ccb: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_2cd0: ldfld class EnemySpecial[] InGameEnemy::Specials
		IL_2cd5: ldarg.0
		IL_2cd6: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
		IL_2cdb: ldarg.0
		IL_2cdc: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_2ce1: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
		IL_2ce6: ldelem.ref
		IL_2ce7: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
		IL_2cec: ldloc.s 13
		IL_2cee: ldelema EnemySpecialCondition
		IL_2cf3: ldarg.0
		IL_2cf4: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_2cf9: ldfld class Enemy InGameEnemy::Model
		IL_2cfe: ldfld class EnemySpecial[] Enemy::Specials
		IL_2d03: ldarg.0
		IL_2d04: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
		IL_2d09: ldarg.0
		IL_2d0a: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_2d0f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
		IL_2d14: ldelem.ref
		IL_2d15: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
		IL_2d1a: ldloc.s 13
		IL_2d1c: ldelema EnemySpecialCondition
		IL_2d21: ldfld int32 EnemySpecialCondition::TriggerValue
		IL_2d26: stfld int32 EnemySpecialCondition::TriggerValue
		// 						<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions[num3].TriggerValue--;
		IL_2d2b: br.s IL_2d60

		IL_2d2d: ldarg.0
		IL_2d2e: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_2d33: ldfld class EnemySpecial[] InGameEnemy::Specials
		IL_2d38: ldarg.0
		IL_2d39: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
		IL_2d3e: ldarg.0
		IL_2d3f: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_2d44: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
		IL_2d49: ldelem.ref
		IL_2d4a: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
		IL_2d4f: ldloc.s 13
		IL_2d51: ldelema EnemySpecialCondition
		IL_2d56: ldflda int32 EnemySpecialCondition::TriggerValue
		IL_2d5b: dup
		IL_2d5c: ldind.i4
		IL_2d5d: ldc.i4.1
		IL_2d5e: sub
		IL_2d5f: stind.i4

		// 			for (int num3 = 0; num3 < <currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions.Length; num3++)
		IL_2d60: ldloc.s 13
		IL_2d62: ldc.i4.1
		IL_2d63: add
		IL_2d64: stloc.s 13

		// 			for (int num3 = 0; num3 < <currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions.Length; num3++)
		IL_2d66: ldloc.s 13
		IL_2d68: ldarg.0
		IL_2d69: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_2d6e: ldfld class EnemySpecial[] InGameEnemy::Specials
		IL_2d73: ldarg.0
		IL_2d74: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
		IL_2d79: ldarg.0
		IL_2d7a: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_2d7f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
		IL_2d84: ldelem.ref
		IL_2d85: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
		IL_2d8a: ldlen
		IL_2d8b: conv.i4
		IL_2d8c: blt IL_2c72
	// end loop

	// 		<tmpSpecialsToActivate>5__5.RemoveAt(<x>5__6);
	IL_2d91: ldarg.0
	IL_2d92: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_2d97: ldarg.0
	IL_2d98: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_2d9d: callvirt instance void class [netstandard]System.Collections.Generic.List`1<int32>::RemoveAt(int32)
	// 		gamePlayer.triggeredEffects = 0;
	IL_2da2: ldloc.1
	IL_2da3: ldc.i4.0
	IL_2da4: stfld int32 GamePlayer::triggeredEffects
	// 		if (gamePlayer.Stats.HiddenStatsEffectsToTrigger != null && gamePlayer.Stats.HiddenStatsEffectsToTrigger.Count > 0)
	IL_2da9: ldloc.1
	IL_2daa: ldfld class PlayerStats GamePlayer::Stats
	IL_2daf: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_2db4: brfalse IL_30b8

	IL_2db9: ldloc.1
	IL_2dba: ldfld class PlayerStats GamePlayer::Stats
	IL_2dbf: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_2dc4: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Count()
	IL_2dc9: ldc.i4.0
	IL_2dca: ble IL_30b8

	// 			<effectCard>5__7 = null;
	IL_2dcf: ldarg.0
	IL_2dd0: ldnull
	IL_2dd1: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 			<h>5__8 = 0;
	IL_2dd6: ldarg.0
	IL_2dd7: ldc.i4.0
	IL_2dd8: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	// 			goto IL_3086;
	IL_2ddd: br IL_3086

	// 			if (gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].Effects != null)
	IL_2de2: ldloc.1
	IL_2de3: ldfld class PlayerStats GamePlayer::Stats
	IL_2de8: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_2ded: ldarg.0
	IL_2dee: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_2df3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_2df8: ldfld class Card VariableTriggeredEffect::Effects
	IL_2dfd: ldnull
	IL_2dfe: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_2e03: brfalse IL_2ee0

	// 				<effectCard>5__7 = gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].Effects.SpawnCard(instantiate: true);
	IL_2e08: ldarg.0
	IL_2e09: ldloc.1
	IL_2e0a: ldfld class PlayerStats GamePlayer::Stats
	IL_2e0f: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_2e14: ldarg.0
	IL_2e15: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_2e1a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_2e1f: ldfld class Card VariableTriggeredEffect::Effects
	IL_2e24: ldc.i4.1
	IL_2e25: callvirt instance class InGameCard Card::SpawnCard(bool)
	IL_2e2a: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				if ((bool)gamePlayer.TextPrefabs.EnemySpecial)
	IL_2e2f: ldloc.1
	IL_2e30: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_2e35: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_2e3a: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_2e3f: brfalse.s IL_2ea5

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, <effectCard>5__7.Model.InGameName, gamePlayer.PlayedCardPos.position + new Vector3(0f, gamePlayer.effectsTextYOffset * (float)<h>5__8 + gamePlayer.effectsTextYOffset * (float)gamePlayer.triggeredEffects, 0f)));
	IL_2e41: ldloc.1
	IL_2e42: ldloc.1
	IL_2e43: ldloc.1
	IL_2e44: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_2e49: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_2e4e: ldarg.0
	IL_2e4f: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_2e54: ldfld class Card InGameCard::Model
	IL_2e59: ldfld string Card::InGameName
	IL_2e5e: ldloc.1
	IL_2e5f: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_2e64: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_2e69: ldc.r4 0.0
	IL_2e6e: ldloc.1
	IL_2e6f: ldfld float32 GamePlayer::effectsTextYOffset
	IL_2e74: ldarg.0
	IL_2e75: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_2e7a: conv.r4
	IL_2e7b: mul
	IL_2e7c: ldloc.1
	IL_2e7d: ldfld float32 GamePlayer::effectsTextYOffset
	IL_2e82: ldloc.1
	IL_2e83: ldfld int32 GamePlayer::triggeredEffects
	IL_2e88: conv.r4
	IL_2e89: mul
	IL_2e8a: add
	IL_2e8b: ldc.r4 0.0
	IL_2e90: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_2e95: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_2e9a: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_2e9f: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_2ea4: pop

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayCard(<effectCard>5__7, specialUse: true, ignoreChain: true));
	IL_2ea5: ldarg.0
	IL_2ea6: ldloc.1
	IL_2ea7: ldloc.1
	IL_2ea8: ldarg.0
	IL_2ea9: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_2eae: ldc.i4.1
	IL_2eaf: ldc.i4.1
	IL_2eb0: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayCard(class InGameCard, bool, bool)
	IL_2eb5: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_2eba: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 37;
	IL_2ebf: ldarg.0
	IL_2ec0: ldc.i4.s 37
	IL_2ec2: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_2ec7: ldc.i4.1
	IL_2ec8: ret

	// 		<>1__state = -1;
	IL_2ec9: ldarg.0
	IL_2eca: ldc.i4.m1
	IL_2ecb: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		Object.Destroy(<effectCard>5__7.gameObject);
	IL_2ed0: ldarg.0
	IL_2ed1: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_2ed6: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_2edb: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.AddLootFromEnemy(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].UnlockedLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].UpgradeMessage));
	IL_2ee0: ldarg.0
	IL_2ee1: ldloc.1
	IL_2ee2: ldloc.1
	IL_2ee3: ldloc.1
	IL_2ee4: ldfld class PlayerStats GamePlayer::Stats
	IL_2ee9: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_2eee: ldarg.0
	IL_2eef: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_2ef4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_2ef9: ldfld class LootPack[] VariableTriggeredEffect::UnlockedLoot
	IL_2efe: ldloc.1
	IL_2eff: ldfld class PlayerStats GamePlayer::Stats
	IL_2f04: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_2f09: ldarg.0
	IL_2f0a: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_2f0f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_2f14: ldfld string VariableTriggeredEffect::UpgradeMessage
	IL_2f19: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::AddLootFromEnemy(class LootPack[], string)
	IL_2f1e: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_2f23: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 		<>1__state = 38;
	IL_2f28: ldarg.0
	IL_2f29: ldc.i4.s 38
	IL_2f2b: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		return true;
	IL_2f30: ldc.i4.1
	IL_2f31: ret

	// 		<>1__state = -1;
	IL_2f32: ldarg.0
	IL_2f33: ldc.i4.m1
	IL_2f34: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.AddInRunLoot(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].UnlockedInRunLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].RuleForInRunLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].RandomInRunAmt));
	IL_2f39: ldarg.0
	IL_2f3a: ldloc.1
	IL_2f3b: ldloc.1
	IL_2f3c: ldloc.1
	IL_2f3d: ldfld class PlayerStats GamePlayer::Stats
	IL_2f42: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_2f47: ldarg.0
	IL_2f48: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_2f4d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_2f52: ldfld class InRunLoot[] VariableTriggeredEffect::UnlockedInRunLoot
	IL_2f57: ldloc.1
	IL_2f58: ldfld class PlayerStats GamePlayer::Stats
	IL_2f5d: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_2f62: ldarg.0
	IL_2f63: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_2f68: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_2f6d: ldfld valuetype LootRule VariableTriggeredEffect::RuleForInRunLoot
	IL_2f72: ldloc.1
	IL_2f73: ldfld class PlayerStats GamePlayer::Stats
	IL_2f78: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_2f7d: ldarg.0
	IL_2f7e: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_2f83: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_2f88: ldfld int32 VariableTriggeredEffect::RandomInRunAmt
	IL_2f8d: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::AddInRunLoot(class InRunLoot[], valuetype LootRule, int32)
	IL_2f92: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_2f97: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 		<>1__state = 39;
	IL_2f9c: ldarg.0
	IL_2f9d: ldc.i4.s 39
	IL_2f9f: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		return true;
	IL_2fa4: ldc.i4.1
	IL_2fa5: ret

	// 		<>1__state = -1;
	IL_2fa6: ldarg.0
	IL_2fa7: ldc.i4.m1
	IL_2fa8: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		if (gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects != null && gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects.Length != 0)
	IL_2fad: ldloc.1
	IL_2fae: ldfld class PlayerStats GamePlayer::Stats
	IL_2fb3: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_2fb8: ldarg.0
	IL_2fb9: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_2fbe: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_2fc3: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
	IL_2fc8: brfalse IL_3068

	IL_2fcd: ldloc.1
	IL_2fce: ldfld class PlayerStats GamePlayer::Stats
	IL_2fd3: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_2fd8: ldarg.0
	IL_2fd9: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_2fde: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_2fe3: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
	IL_2fe8: ldlen
	IL_2fe9: brfalse.s IL_3068

	// 			for (int n = 0; n < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects.Length; n++)
	IL_2feb: ldc.i4.0
	IL_2fec: stloc.s 14
	// 				GameVarManager.ChangeVarValue(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects[n].Variable.VarID, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects[n].ComputeEffect(), updateEffects: true);
	IL_2fee: br.s IL_3047
	// loop start (head: IL_3047)
		IL_2ff0: ldloc.1
		IL_2ff1: ldfld class PlayerStats GamePlayer::Stats
		IL_2ff6: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_2ffb: ldarg.0
		IL_2ffc: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
		IL_3001: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_3006: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_300b: ldloc.s 14
		IL_300d: ldelem.ref
		IL_300e: ldfld class GameVar ChanceHiddenVarEffect::Variable
		IL_3013: ldfld string GameVar::VarID
		IL_3018: ldloc.1
		IL_3019: ldfld class PlayerStats GamePlayer::Stats
		IL_301e: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_3023: ldarg.0
		IL_3024: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
		IL_3029: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_302e: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_3033: ldloc.s 14
		IL_3035: ldelem.ref
		IL_3036: callvirt instance int32 ChanceHiddenVarEffect::ComputeEffect()
		IL_303b: ldc.i4.1
		IL_303c: call void GameVarManager::ChangeVarValue(string, int32, bool)
		// 			for (int n = 0; n < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects.Length; n++)
		IL_3041: ldloc.s 14
		IL_3043: ldc.i4.1
		IL_3044: add
		IL_3045: stloc.s 14

		// 			for (int n = 0; n < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects.Length; n++)
		IL_3047: ldloc.s 14
		IL_3049: ldloc.1
		IL_304a: ldfld class PlayerStats GamePlayer::Stats
		IL_304f: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_3054: ldarg.0
		IL_3055: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
		IL_305a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_305f: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_3064: ldlen
		IL_3065: conv.i4
		IL_3066: blt.s IL_2ff0
	// end loop

	// 		gamePlayer.triggeredEffects++;
	IL_3068: ldloc.1
	IL_3069: ldloc.1
	IL_306a: ldfld int32 GamePlayer::triggeredEffects
	IL_306f: ldc.i4.1
	IL_3070: add
	IL_3071: stfld int32 GamePlayer::triggeredEffects
	// 		<h>5__8++;
	IL_3076: ldarg.0
	IL_3077: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_307c: stloc.3
	// 		if (<h>5__8 < gamePlayer.Stats.HiddenStatsEffectsToTrigger.Count)
	IL_307d: ldarg.0
	IL_307e: ldloc.3
	IL_307f: ldc.i4.1
	IL_3080: add
	IL_3081: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'

	IL_3086: ldarg.0
	IL_3087: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_308c: ldloc.1
	IL_308d: ldfld class PlayerStats GamePlayer::Stats
	IL_3092: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_3097: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Count()
	IL_309c: blt IL_2de2

	// 		gamePlayer.Stats.HiddenStatsEffectsToTrigger.Clear();
	IL_30a1: ldloc.1
	IL_30a2: ldfld class PlayerStats GamePlayer::Stats
	IL_30a7: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_30ac: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::Clear()
	// 		<effectCard>5__7 = null;
	IL_30b1: ldarg.0
	IL_30b2: ldnull
	IL_30b3: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'

	// 		if (gamePlayer.Stats.Specials != null && gamePlayer.Stats.Specials.Count > 0)
	IL_30b8: ldloc.1
	IL_30b9: ldfld class PlayerStats GamePlayer::Stats
	IL_30be: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_30c3: brfalse IL_32dc

	IL_30c8: ldloc.1
	IL_30c9: ldfld class PlayerStats GamePlayer::Stats
	IL_30ce: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_30d3: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
	IL_30d8: ldc.i4.0
	IL_30d9: ble IL_32dc

	// 			<h>5__8 = 0;
	IL_30de: ldarg.0
	IL_30df: ldc.i4.0
	IL_30e0: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	// 			goto IL_32c1;
	IL_30e5: br IL_32c1

	// 			if (gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger.Count > 0)
	IL_30ea: ldloc.1
	IL_30eb: ldfld class PlayerStats GamePlayer::Stats
	IL_30f0: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_30f5: ldarg.0
	IL_30f6: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_30fb: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_3100: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_3105: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Count()
	IL_310a: ldc.i4.0
	IL_310b: ble IL_32b1

	// 				<effectCard>5__7 = null;
	IL_3110: ldarg.0
	IL_3111: ldnull
	IL_3112: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				<y>5__9 = 0;
	IL_3117: ldarg.0
	IL_3118: ldc.i4.0
	IL_3119: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	// 				goto IL_325f;
	IL_311e: br IL_325f

	// 			if (!(gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger[<y>5__9].Effects == null))
	IL_3123: ldloc.1
	IL_3124: ldfld class PlayerStats GamePlayer::Stats
	IL_3129: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_312e: ldarg.0
	IL_312f: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_3134: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_3139: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_313e: ldarg.0
	IL_313f: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_3144: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Item(int32)
	IL_3149: ldfld class Card StatTriggeredEffect::Effects
	IL_314e: ldnull
	IL_314f: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_3154: brtrue IL_324f

	// 				<effectCard>5__7 = gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger[<y>5__9].Effects.SpawnCard(instantiate: true);
	IL_3159: ldarg.0
	IL_315a: ldloc.1
	IL_315b: ldfld class PlayerStats GamePlayer::Stats
	IL_3160: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_3165: ldarg.0
	IL_3166: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_316b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_3170: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_3175: ldarg.0
	IL_3176: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_317b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Item(int32)
	IL_3180: ldfld class Card StatTriggeredEffect::Effects
	IL_3185: ldc.i4.1
	IL_3186: callvirt instance class InGameCard Card::SpawnCard(bool)
	IL_318b: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				if ((bool)gamePlayer.TextPrefabs.EnemySpecial)
	IL_3190: ldloc.1
	IL_3191: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_3196: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_319b: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_31a0: brfalse.s IL_3206

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, <effectCard>5__7.Model.InGameName, gamePlayer.PlayedCardPos.position + new Vector3(0f, gamePlayer.effectsTextYOffset * (float)<y>5__9 + gamePlayer.effectsTextYOffset * (float)gamePlayer.triggeredEffects, 0f)));
	IL_31a2: ldloc.1
	IL_31a3: ldloc.1
	IL_31a4: ldloc.1
	IL_31a5: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_31aa: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_31af: ldarg.0
	IL_31b0: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_31b5: ldfld class Card InGameCard::Model
	IL_31ba: ldfld string Card::InGameName
	IL_31bf: ldloc.1
	IL_31c0: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_31c5: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_31ca: ldc.r4 0.0
	IL_31cf: ldloc.1
	IL_31d0: ldfld float32 GamePlayer::effectsTextYOffset
	IL_31d5: ldarg.0
	IL_31d6: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_31db: conv.r4
	IL_31dc: mul
	IL_31dd: ldloc.1
	IL_31de: ldfld float32 GamePlayer::effectsTextYOffset
	IL_31e3: ldloc.1
	IL_31e4: ldfld int32 GamePlayer::triggeredEffects
	IL_31e9: conv.r4
	IL_31ea: mul
	IL_31eb: add
	IL_31ec: ldc.r4 0.0
	IL_31f1: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_31f6: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_31fb: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_3200: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3205: pop

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayCard(<effectCard>5__7, specialUse: true, ignoreChain: true));
	IL_3206: ldarg.0
	IL_3207: ldloc.1
	IL_3208: ldloc.1
	IL_3209: ldarg.0
	IL_320a: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_320f: ldc.i4.1
	IL_3210: ldc.i4.1
	IL_3211: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayCard(class InGameCard, bool, bool)
	IL_3216: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_321b: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 40;
	IL_3220: ldarg.0
	IL_3221: ldc.i4.s 40
	IL_3223: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_3228: ldc.i4.1
	IL_3229: ret

	// 		<>1__state = -1;
	IL_322a: ldarg.0
	IL_322b: ldc.i4.m1
	IL_322c: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		Object.Destroy(<effectCard>5__7.gameObject);
	IL_3231: ldarg.0
	IL_3232: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_3237: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_323c: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)
	// 		gamePlayer.triggeredEffects++;
	IL_3241: ldloc.1
	IL_3242: ldloc.1
	IL_3243: ldfld int32 GamePlayer::triggeredEffects
	IL_3248: ldc.i4.1
	IL_3249: add
	IL_324a: stfld int32 GamePlayer::triggeredEffects

	// 		<y>5__9++;
	IL_324f: ldarg.0
	IL_3250: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_3255: stloc.3
	// 		if (<y>5__9 < gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger.Count)
	IL_3256: ldarg.0
	IL_3257: ldloc.3
	IL_3258: ldc.i4.1
	IL_3259: add
	IL_325a: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'

	IL_325f: ldarg.0
	IL_3260: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_3265: ldloc.1
	IL_3266: ldfld class PlayerStats GamePlayer::Stats
	IL_326b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_3270: ldarg.0
	IL_3271: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_3276: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_327b: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_3280: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Count()
	IL_3285: blt IL_3123

	// 		gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger.Clear();
	IL_328a: ldloc.1
	IL_328b: ldfld class PlayerStats GamePlayer::Stats
	IL_3290: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_3295: ldarg.0
	IL_3296: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_329b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_32a0: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_32a5: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::Clear()
	// 		<effectCard>5__7 = null;
	IL_32aa: ldarg.0
	IL_32ab: ldnull
	IL_32ac: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'

	// 		<h>5__8++;
	IL_32b1: ldarg.0
	IL_32b2: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_32b7: stloc.3
	// 		if (<h>5__8 < gamePlayer.Stats.Specials.Count)
	IL_32b8: ldarg.0
	IL_32b9: ldloc.3
	IL_32ba: ldc.i4.1
	IL_32bb: add
	IL_32bc: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'

	IL_32c1: ldarg.0
	IL_32c2: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_32c7: ldloc.1
	IL_32c8: ldfld class PlayerStats GamePlayer::Stats
	IL_32cd: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_32d2: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
	IL_32d7: blt IL_30ea

	// 		if (gamePlayer.Stats.CurrentHP <= 0)
	IL_32dc: ldloc.1
	IL_32dd: ldfld class PlayerStats GamePlayer::Stats
	IL_32e2: ldfld int32 PlayerStats::CurrentHP
	IL_32e7: ldc.i4.0
	IL_32e8: bgt.s IL_32f2

	// 			gamePlayer.GameOver();
	IL_32ea: ldloc.1
	IL_32eb: call instance void GamePlayer::GameOver()
	// 			return false;
	IL_32f0: ldc.i4.0
	IL_32f1: ret

	// 		<>2__current = new WaitForSeconds(0.3f);
	IL_32f2: ldarg.0
	IL_32f3: ldc.r4 0.3
	IL_32f8: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_32fd: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 		<>1__state = 41;
	IL_3302: ldarg.0
	IL_3303: ldc.i4.s 41
	IL_3305: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		return true;
	IL_330a: ldc.i4.1
	IL_330b: ret

	// 		<>1__state = -1;
	IL_330c: ldarg.0
	IL_330d: ldc.i4.m1
	IL_330e: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'

	// 		<x>5__6--;
	IL_3313: ldarg.0
	IL_3314: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_3319: stloc.3
	// 		if (<x>5__6 >= 0)
	IL_331a: ldarg.0
	IL_331b: ldloc.3
	IL_331c: ldc.i4.1
	IL_331d: sub
	IL_331e: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'

	IL_3323: ldarg.0
	IL_3324: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_3329: ldc.i4.0
	IL_332a: bge IL_2acb

	// 		gamePlayer.triggeredEffects = 0;
	IL_332f: ldloc.1
	IL_3330: ldc.i4.0
	IL_3331: stfld int32 GamePlayer::triggeredEffects
	// 		if (gamePlayer.Stats.HiddenStatsEffectsToTrigger != null && gamePlayer.Stats.HiddenStatsEffectsToTrigger.Count > 0)
	IL_3336: ldloc.1
	IL_3337: ldfld class PlayerStats GamePlayer::Stats
	IL_333c: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_3341: brfalse IL_3645

	IL_3346: ldloc.1
	IL_3347: ldfld class PlayerStats GamePlayer::Stats
	IL_334c: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_3351: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Count()
	IL_3356: ldc.i4.0
	IL_3357: ble IL_3645

	// 			<effectCard>5__7 = null;
	IL_335c: ldarg.0
	IL_335d: ldnull
	IL_335e: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 			<x>5__6 = 0;
	IL_3363: ldarg.0
	IL_3364: ldc.i4.0
	IL_3365: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	// 			goto IL_3613;
	IL_336a: br IL_3613

	// 			if (gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].Effects != null)
	IL_336f: ldloc.1
	IL_3370: ldfld class PlayerStats GamePlayer::Stats
	IL_3375: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_337a: ldarg.0
	IL_337b: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_3380: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_3385: ldfld class Card VariableTriggeredEffect::Effects
	IL_338a: ldnull
	IL_338b: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_3390: brfalse IL_346d

	// 				<effectCard>5__7 = gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].Effects.SpawnCard(instantiate: true);
	IL_3395: ldarg.0
	IL_3396: ldloc.1
	IL_3397: ldfld class PlayerStats GamePlayer::Stats
	IL_339c: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_33a1: ldarg.0
	IL_33a2: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_33a7: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_33ac: ldfld class Card VariableTriggeredEffect::Effects
	IL_33b1: ldc.i4.1
	IL_33b2: callvirt instance class InGameCard Card::SpawnCard(bool)
	IL_33b7: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				if ((bool)gamePlayer.TextPrefabs.EnemySpecial)
	IL_33bc: ldloc.1
	IL_33bd: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_33c2: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_33c7: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_33cc: brfalse.s IL_3432

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, <effectCard>5__7.Model.InGameName, gamePlayer.PlayedCardPos.position + new Vector3(0f, gamePlayer.effectsTextYOffset * (float)<x>5__6 + gamePlayer.effectsTextYOffset * (float)gamePlayer.triggeredEffects, 0f)));
	IL_33ce: ldloc.1
	IL_33cf: ldloc.1
	IL_33d0: ldloc.1
	IL_33d1: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_33d6: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_33db: ldarg.0
	IL_33dc: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_33e1: ldfld class Card InGameCard::Model
	IL_33e6: ldfld string Card::InGameName
	IL_33eb: ldloc.1
	IL_33ec: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_33f1: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_33f6: ldc.r4 0.0
	IL_33fb: ldloc.1
	IL_33fc: ldfld float32 GamePlayer::effectsTextYOffset
	IL_3401: ldarg.0
	IL_3402: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_3407: conv.r4
	IL_3408: mul
	IL_3409: ldloc.1
	IL_340a: ldfld float32 GamePlayer::effectsTextYOffset
	IL_340f: ldloc.1
	IL_3410: ldfld int32 GamePlayer::triggeredEffects
	IL_3415: conv.r4
	IL_3416: mul
	IL_3417: add
	IL_3418: ldc.r4 0.0
	IL_341d: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_3422: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_3427: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_342c: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3431: pop

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayCard(<effectCard>5__7, specialUse: true, ignoreChain: true));
	IL_3432: ldarg.0
	IL_3433: ldloc.1
	IL_3434: ldloc.1
	IL_3435: ldarg.0
	IL_3436: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_343b: ldc.i4.1
	IL_343c: ldc.i4.1
	IL_343d: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayCard(class InGameCard, bool, bool)
	IL_3442: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3447: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 42;
	IL_344c: ldarg.0
	IL_344d: ldc.i4.s 42
	IL_344f: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_3454: ldc.i4.1
	IL_3455: ret

	// 		<>1__state = -1;
	IL_3456: ldarg.0
	IL_3457: ldc.i4.m1
	IL_3458: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		Object.Destroy(<effectCard>5__7.gameObject);
	IL_345d: ldarg.0
	IL_345e: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_3463: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_3468: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.AddLootFromEnemy(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].UnlockedLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].UpgradeMessage));
	IL_346d: ldarg.0
	IL_346e: ldloc.1
	IL_346f: ldloc.1
	IL_3470: ldloc.1
	IL_3471: ldfld class PlayerStats GamePlayer::Stats
	IL_3476: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_347b: ldarg.0
	IL_347c: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_3481: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_3486: ldfld class LootPack[] VariableTriggeredEffect::UnlockedLoot
	IL_348b: ldloc.1
	IL_348c: ldfld class PlayerStats GamePlayer::Stats
	IL_3491: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_3496: ldarg.0
	IL_3497: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_349c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_34a1: ldfld string VariableTriggeredEffect::UpgradeMessage
	IL_34a6: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::AddLootFromEnemy(class LootPack[], string)
	IL_34ab: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_34b0: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 		<>1__state = 43;
	IL_34b5: ldarg.0
	IL_34b6: ldc.i4.s 43
	IL_34b8: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		return true;
	IL_34bd: ldc.i4.1
	IL_34be: ret

	// 		<>1__state = -1;
	IL_34bf: ldarg.0
	IL_34c0: ldc.i4.m1
	IL_34c1: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.AddInRunLoot(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].UnlockedInRunLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].RuleForInRunLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].RandomInRunAmt));
	IL_34c6: ldarg.0
	IL_34c7: ldloc.1
	IL_34c8: ldloc.1
	IL_34c9: ldloc.1
	IL_34ca: ldfld class PlayerStats GamePlayer::Stats
	IL_34cf: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_34d4: ldarg.0
	IL_34d5: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_34da: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_34df: ldfld class InRunLoot[] VariableTriggeredEffect::UnlockedInRunLoot
	IL_34e4: ldloc.1
	IL_34e5: ldfld class PlayerStats GamePlayer::Stats
	IL_34ea: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_34ef: ldarg.0
	IL_34f0: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_34f5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_34fa: ldfld valuetype LootRule VariableTriggeredEffect::RuleForInRunLoot
	IL_34ff: ldloc.1
	IL_3500: ldfld class PlayerStats GamePlayer::Stats
	IL_3505: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_350a: ldarg.0
	IL_350b: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_3510: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_3515: ldfld int32 VariableTriggeredEffect::RandomInRunAmt
	IL_351a: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::AddInRunLoot(class InRunLoot[], valuetype LootRule, int32)
	IL_351f: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3524: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 		<>1__state = 44;
	IL_3529: ldarg.0
	IL_352a: ldc.i4.s 44
	IL_352c: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		return true;
	IL_3531: ldc.i4.1
	IL_3532: ret

	// 		<>1__state = -1;
	IL_3533: ldarg.0
	IL_3534: ldc.i4.m1
	IL_3535: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		if (gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].VariableEffects != null && gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].VariableEffects.Length != 0)
	IL_353a: ldloc.1
	IL_353b: ldfld class PlayerStats GamePlayer::Stats
	IL_3540: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_3545: ldarg.0
	IL_3546: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_354b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_3550: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
	IL_3555: brfalse IL_35f5

	IL_355a: ldloc.1
	IL_355b: ldfld class PlayerStats GamePlayer::Stats
	IL_3560: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_3565: ldarg.0
	IL_3566: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_356b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_3570: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
	IL_3575: ldlen
	IL_3576: brfalse.s IL_35f5

	// 			for (int m = 0; m < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].VariableEffects.Length; m++)
	IL_3578: ldc.i4.0
	IL_3579: stloc.s 15
	// 				GameVarManager.ChangeVarValue(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].VariableEffects[m].Variable.VarID, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].VariableEffects[m].ComputeEffect(), updateEffects: true);
	IL_357b: br.s IL_35d4
	// loop start (head: IL_35d4)
		IL_357d: ldloc.1
		IL_357e: ldfld class PlayerStats GamePlayer::Stats
		IL_3583: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_3588: ldarg.0
		IL_3589: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_358e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_3593: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_3598: ldloc.s 15
		IL_359a: ldelem.ref
		IL_359b: ldfld class GameVar ChanceHiddenVarEffect::Variable
		IL_35a0: ldfld string GameVar::VarID
		IL_35a5: ldloc.1
		IL_35a6: ldfld class PlayerStats GamePlayer::Stats
		IL_35ab: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_35b0: ldarg.0
		IL_35b1: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_35b6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_35bb: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_35c0: ldloc.s 15
		IL_35c2: ldelem.ref
		IL_35c3: callvirt instance int32 ChanceHiddenVarEffect::ComputeEffect()
		IL_35c8: ldc.i4.1
		IL_35c9: call void GameVarManager::ChangeVarValue(string, int32, bool)
		// 			for (int m = 0; m < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].VariableEffects.Length; m++)
		IL_35ce: ldloc.s 15
		IL_35d0: ldc.i4.1
		IL_35d1: add
		IL_35d2: stloc.s 15

		// 			for (int m = 0; m < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].VariableEffects.Length; m++)
		IL_35d4: ldloc.s 15
		IL_35d6: ldloc.1
		IL_35d7: ldfld class PlayerStats GamePlayer::Stats
		IL_35dc: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_35e1: ldarg.0
		IL_35e2: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_35e7: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_35ec: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_35f1: ldlen
		IL_35f2: conv.i4
		IL_35f3: blt.s IL_357d
	// end loop

	// 		gamePlayer.triggeredEffects++;
	IL_35f5: ldloc.1
	IL_35f6: ldloc.1
	IL_35f7: ldfld int32 GamePlayer::triggeredEffects
	IL_35fc: ldc.i4.1
	IL_35fd: add
	IL_35fe: stfld int32 GamePlayer::triggeredEffects
	// 		<x>5__6++;
	IL_3603: ldarg.0
	IL_3604: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_3609: stloc.3
	// 		if (<x>5__6 < gamePlayer.Stats.HiddenStatsEffectsToTrigger.Count)
	IL_360a: ldarg.0
	IL_360b: ldloc.3
	IL_360c: ldc.i4.1
	IL_360d: add
	IL_360e: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'

	IL_3613: ldarg.0
	IL_3614: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_3619: ldloc.1
	IL_361a: ldfld class PlayerStats GamePlayer::Stats
	IL_361f: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_3624: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Count()
	IL_3629: blt IL_336f

	// 		gamePlayer.Stats.HiddenStatsEffectsToTrigger.Clear();
	IL_362e: ldloc.1
	IL_362f: ldfld class PlayerStats GamePlayer::Stats
	IL_3634: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_3639: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::Clear()
	// 		<effectCard>5__7 = null;
	IL_363e: ldarg.0
	IL_363f: ldnull
	IL_3640: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'

	// 		if (gamePlayer.Stats.Specials != null && gamePlayer.Stats.Specials.Count > 0)
	IL_3645: ldloc.1
	IL_3646: ldfld class PlayerStats GamePlayer::Stats
	IL_364b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_3650: brfalse IL_3869

	IL_3655: ldloc.1
	IL_3656: ldfld class PlayerStats GamePlayer::Stats
	IL_365b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_3660: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
	IL_3665: ldc.i4.0
	IL_3666: ble IL_3869

	// 			<x>5__6 = 0;
	IL_366b: ldarg.0
	IL_366c: ldc.i4.0
	IL_366d: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	// 			goto IL_384e;
	IL_3672: br IL_384e

	// 			if (gamePlayer.Stats.Specials[<x>5__6].EffectsToTrigger.Count > 0)
	IL_3677: ldloc.1
	IL_3678: ldfld class PlayerStats GamePlayer::Stats
	IL_367d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_3682: ldarg.0
	IL_3683: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_3688: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_368d: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_3692: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Count()
	IL_3697: ldc.i4.0
	IL_3698: ble IL_383e

	// 				<effectCard>5__7 = null;
	IL_369d: ldarg.0
	IL_369e: ldnull
	IL_369f: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				<h>5__8 = 0;
	IL_36a4: ldarg.0
	IL_36a5: ldc.i4.0
	IL_36a6: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	// 				goto IL_37ec;
	IL_36ab: br IL_37ec

	// 			if (!(gamePlayer.Stats.Specials[<x>5__6].EffectsToTrigger[<h>5__8].Effects == null))
	IL_36b0: ldloc.1
	IL_36b1: ldfld class PlayerStats GamePlayer::Stats
	IL_36b6: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_36bb: ldarg.0
	IL_36bc: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_36c1: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_36c6: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_36cb: ldarg.0
	IL_36cc: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_36d1: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Item(int32)
	IL_36d6: ldfld class Card StatTriggeredEffect::Effects
	IL_36db: ldnull
	IL_36dc: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_36e1: brtrue IL_37dc

	// 				<effectCard>5__7 = gamePlayer.Stats.Specials[<x>5__6].EffectsToTrigger[<h>5__8].Effects.SpawnCard(instantiate: true);
	IL_36e6: ldarg.0
	IL_36e7: ldloc.1
	IL_36e8: ldfld class PlayerStats GamePlayer::Stats
	IL_36ed: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_36f2: ldarg.0
	IL_36f3: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_36f8: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_36fd: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_3702: ldarg.0
	IL_3703: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_3708: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Item(int32)
	IL_370d: ldfld class Card StatTriggeredEffect::Effects
	IL_3712: ldc.i4.1
	IL_3713: callvirt instance class InGameCard Card::SpawnCard(bool)
	IL_3718: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				if ((bool)gamePlayer.TextPrefabs.EnemySpecial)
	IL_371d: ldloc.1
	IL_371e: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_3723: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_3728: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_372d: brfalse.s IL_3793

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, <effectCard>5__7.Model.InGameName, gamePlayer.PlayedCardPos.position + new Vector3(0f, gamePlayer.effectsTextYOffset * (float)<h>5__8 + gamePlayer.effectsTextYOffset * (float)gamePlayer.triggeredEffects, 0f)));
	IL_372f: ldloc.1
	IL_3730: ldloc.1
	IL_3731: ldloc.1
	IL_3732: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_3737: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_373c: ldarg.0
	IL_373d: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_3742: ldfld class Card InGameCard::Model
	IL_3747: ldfld string Card::InGameName
	IL_374c: ldloc.1
	IL_374d: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_3752: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_3757: ldc.r4 0.0
	IL_375c: ldloc.1
	IL_375d: ldfld float32 GamePlayer::effectsTextYOffset
	IL_3762: ldarg.0
	IL_3763: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_3768: conv.r4
	IL_3769: mul
	IL_376a: ldloc.1
	IL_376b: ldfld float32 GamePlayer::effectsTextYOffset
	IL_3770: ldloc.1
	IL_3771: ldfld int32 GamePlayer::triggeredEffects
	IL_3776: conv.r4
	IL_3777: mul
	IL_3778: add
	IL_3779: ldc.r4 0.0
	IL_377e: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_3783: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_3788: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_378d: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3792: pop

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayCard(<effectCard>5__7, specialUse: true, ignoreChain: true));
	IL_3793: ldarg.0
	IL_3794: ldloc.1
	IL_3795: ldloc.1
	IL_3796: ldarg.0
	IL_3797: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_379c: ldc.i4.1
	IL_379d: ldc.i4.1
	IL_379e: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayCard(class InGameCard, bool, bool)
	IL_37a3: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_37a8: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 45;
	IL_37ad: ldarg.0
	IL_37ae: ldc.i4.s 45
	IL_37b0: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_37b5: ldc.i4.1
	IL_37b6: ret

	// 		<>1__state = -1;
	IL_37b7: ldarg.0
	IL_37b8: ldc.i4.m1
	IL_37b9: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		Object.Destroy(<effectCard>5__7.gameObject);
	IL_37be: ldarg.0
	IL_37bf: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_37c4: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_37c9: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)
	// 		gamePlayer.triggeredEffects++;
	IL_37ce: ldloc.1
	IL_37cf: ldloc.1
	IL_37d0: ldfld int32 GamePlayer::triggeredEffects
	IL_37d5: ldc.i4.1
	IL_37d6: add
	IL_37d7: stfld int32 GamePlayer::triggeredEffects

	// 		<h>5__8++;
	IL_37dc: ldarg.0
	IL_37dd: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_37e2: stloc.3
	// 		if (<h>5__8 < gamePlayer.Stats.Specials[<x>5__6].EffectsToTrigger.Count)
	IL_37e3: ldarg.0
	IL_37e4: ldloc.3
	IL_37e5: ldc.i4.1
	IL_37e6: add
	IL_37e7: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'

	IL_37ec: ldarg.0
	IL_37ed: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_37f2: ldloc.1
	IL_37f3: ldfld class PlayerStats GamePlayer::Stats
	IL_37f8: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_37fd: ldarg.0
	IL_37fe: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_3803: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_3808: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_380d: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Count()
	IL_3812: blt IL_36b0

	// 		gamePlayer.Stats.Specials[<x>5__6].EffectsToTrigger.Clear();
	IL_3817: ldloc.1
	IL_3818: ldfld class PlayerStats GamePlayer::Stats
	IL_381d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_3822: ldarg.0
	IL_3823: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_3828: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_382d: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_3832: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::Clear()
	// 		<effectCard>5__7 = null;
	IL_3837: ldarg.0
	IL_3838: ldnull
	IL_3839: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'

	// 		<x>5__6++;
	IL_383e: ldarg.0
	IL_383f: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_3844: stloc.3
	// 		if (<x>5__6 < gamePlayer.Stats.Specials.Count)
	IL_3845: ldarg.0
	IL_3846: ldloc.3
	IL_3847: ldc.i4.1
	IL_3848: add
	IL_3849: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'

	IL_384e: ldarg.0
	IL_384f: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_3854: ldloc.1
	IL_3855: ldfld class PlayerStats GamePlayer::Stats
	IL_385a: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_385f: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
	IL_3864: blt IL_3677

	// 		if (gamePlayer.Stats.CurrentHP <= 0)
	IL_3869: ldloc.1
	IL_386a: ldfld class PlayerStats GamePlayer::Stats
	IL_386f: ldfld int32 PlayerStats::CurrentHP
	IL_3874: ldc.i4.0
	IL_3875: bgt.s IL_387f

	// 			gamePlayer.GameOver();
	IL_3877: ldloc.1
	IL_3878: call instance void GamePlayer::GameOver()
	// 			return false;
	IL_387d: ldc.i4.0
	IL_387e: ret

	// 		if ((bool)<currentEnemy>5__2 && <currentEnemy>5__2.CurrentHP != 0 && !gamePlayer.CurrentRoom.DynamicHiddenEnemies.Contains(<currentEnemy>5__2))
	IL_387f: ldarg.0
	IL_3880: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3885: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_388a: brfalse IL_9287

	IL_388f: ldarg.0
	IL_3890: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3895: ldfld int32 InGameEnemy::CurrentHP
	IL_389a: brfalse IL_9287

	// 			if (<currentEnemy>5__2.Unaware > 0)
	IL_389f: ldloc.1
	IL_38a0: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_38a5: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::DynamicHiddenEnemies
	IL_38aa: ldarg.0
	IL_38ab: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_38b0: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Contains(!0)
	IL_38b5: brtrue IL_9287

	IL_38ba: ldarg.0
	IL_38bb: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_38c0: ldfld int32 InGameEnemy::Unaware
	IL_38c5: ldc.i4.0
	IL_38c6: ble IL_39a9

	// 				if ((bool)gamePlayer.TextPrefabs.EnemyStunned && !<currentEnemy>5__2.DisplayingMessage("Unaware!"))
	IL_38cb: ldloc.1
	IL_38cc: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_38d1: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_38d6: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_38db: brfalse IL_3991

	IL_38e0: ldarg.0
	IL_38e1: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_38e6: ldstr "Unaware!"
	IL_38eb: callvirt instance bool InGameEnemy::DisplayingMessage(string)
	IL_38f0: brtrue IL_3991

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Unaware!", <currentEnemy>5__2.transform.position - new Vector3(0f, <currentEnemy>5__2.Graphics.Height / 1.5f + gamePlayer.effectsTextYOffset * (float)<currentEnemy>5__2.DisplayedMessages, 0f)));
	IL_38f5: ldloc.1
	IL_38f6: ldloc.1
	IL_38f7: ldloc.1
	IL_38f8: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_38fd: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_3902: ldstr "Unaware!"
	IL_3907: ldarg.0
	IL_3908: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_390d: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_3912: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_3917: ldc.r4 0.0
	IL_391c: ldarg.0
	IL_391d: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3922: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_3927: callvirt instance float32 EnemyGraphics::get_Height()
	IL_392c: ldc.r4 1.5
	IL_3931: div
	IL_3932: ldloc.1
	IL_3933: ldfld float32 GamePlayer::effectsTextYOffset
	IL_3938: ldarg.0
	IL_3939: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_393e: callvirt instance int32 InGameEnemy::get_DisplayedMessages()
	IL_3943: conv.r4
	IL_3944: mul
	IL_3945: add
	IL_3946: ldc.r4 0.0
	IL_394b: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_3950: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_3955: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_395a: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_395f: pop
	// 					<currentEnemy>5__2.DisplayMessage("Unaware!");
	IL_3960: ldarg.0
	IL_3961: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3966: ldstr "Unaware!"
	IL_396b: callvirt instance void InGameEnemy::DisplayMessage(string)
	// 					<>2__current = new WaitForSeconds(0.3f);
	IL_3970: ldarg.0
	IL_3971: ldc.r4 0.3
	IL_3976: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_397b: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 					<>1__state = 46;
	IL_3980: ldarg.0
	IL_3981: ldc.i4.s 46
	IL_3983: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 					return true;
	IL_3988: ldc.i4.1
	IL_3989: ret

	// 		<>1__state = -1;
	IL_398a: ldarg.0
	IL_398b: ldc.i4.m1
	IL_398c: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'

	// 		<currentEnemy>5__2.Unaware--;
	IL_3991: ldarg.0
	IL_3992: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3997: dup
	IL_3998: ldfld int32 InGameEnemy::Unaware
	IL_399d: ldc.i4.1
	IL_399e: sub
	IL_399f: stfld int32 InGameEnemy::Unaware
	// 		goto IL_9287;
	IL_39a4: br IL_9287

	// 		if (<tmpSpecialsToActivate>5__5.Count > 0)
	IL_39a9: ldarg.0
	IL_39aa: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_39af: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<int32>::get_Count()
	IL_39b4: ldc.i4.0
	IL_39b5: ble IL_44c0

	// 			<x>5__6 = <tmpSpecialsToActivate>5__5.Count - 1;
	IL_39ba: ldarg.0
	IL_39bb: ldarg.0
	IL_39bc: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_39c1: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<int32>::get_Count()
	IL_39c6: ldc.i4.1
	IL_39c7: sub
	IL_39c8: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	// 			goto IL_44b4;
	IL_39cd: br IL_44b4

	// 			if (!gamePlayer.CanDoSpecial(<currentEnemy>5__2, <tmpSpecialsToActivate>5__5[<x>5__6]))
	IL_39d2: ldloc.1
	IL_39d3: ldarg.0
	IL_39d4: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_39d9: ldarg.0
	IL_39da: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_39df: ldarg.0
	IL_39e0: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_39e5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_39ea: call instance bool GamePlayer::CanDoSpecial(class InGameEnemy, int32)
	IL_39ef: brtrue IL_3c7e

	// 				if ((bool)gamePlayer.TextPrefabs.EnemyStunned && <currentEnemy>5__2.Stunned > 0 && !<currentEnemy>5__2.DisplayingMessage("Stunned!"))
	IL_39f4: ldloc.1
	IL_39f5: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_39fa: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_39ff: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_3a04: brfalse IL_3acb

	IL_3a09: ldarg.0
	IL_3a0a: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3a0f: ldfld int32 InGameEnemy::Stunned
	IL_3a14: ldc.i4.0
	IL_3a15: ble IL_3acb

	IL_3a1a: ldarg.0
	IL_3a1b: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3a20: ldstr "Stunned!"
	IL_3a25: callvirt instance bool InGameEnemy::DisplayingMessage(string)
	IL_3a2a: brtrue IL_3acb

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Stunned!", <currentEnemy>5__2.transform.position - new Vector3(0f, <currentEnemy>5__2.Graphics.UnscaledHeight / 1.5f + gamePlayer.effectsTextYOffset * (float)<currentEnemy>5__2.DisplayedMessages, 0f)));
	IL_3a2f: ldloc.1
	IL_3a30: ldloc.1
	IL_3a31: ldloc.1
	IL_3a32: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_3a37: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_3a3c: ldstr "Stunned!"
	IL_3a41: ldarg.0
	IL_3a42: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3a47: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_3a4c: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_3a51: ldc.r4 0.0
	IL_3a56: ldarg.0
	IL_3a57: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3a5c: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_3a61: callvirt instance float32 EnemyGraphics::get_UnscaledHeight()
	IL_3a66: ldc.r4 1.5
	IL_3a6b: div
	IL_3a6c: ldloc.1
	IL_3a6d: ldfld float32 GamePlayer::effectsTextYOffset
	IL_3a72: ldarg.0
	IL_3a73: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3a78: callvirt instance int32 InGameEnemy::get_DisplayedMessages()
	IL_3a7d: conv.r4
	IL_3a7e: mul
	IL_3a7f: add
	IL_3a80: ldc.r4 0.0
	IL_3a85: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_3a8a: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_3a8f: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_3a94: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3a99: pop
	// 					<currentEnemy>5__2.DisplayMessage("Stunned!");
	IL_3a9a: ldarg.0
	IL_3a9b: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3aa0: ldstr "Stunned!"
	IL_3aa5: callvirt instance void InGameEnemy::DisplayMessage(string)
	// 					<>2__current = new WaitForSeconds(0.3f);
	IL_3aaa: ldarg.0
	IL_3aab: ldc.r4 0.3
	IL_3ab0: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_3ab5: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 					<>1__state = 47;
	IL_3aba: ldarg.0
	IL_3abb: ldc.i4.s 47
	IL_3abd: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 					return true;
	IL_3ac2: ldc.i4.1
	IL_3ac3: ret

	// 		<>1__state = -1;
	IL_3ac4: ldarg.0
	IL_3ac5: ldc.i4.m1
	IL_3ac6: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'

	// 		if ((bool)gamePlayer.TextPrefabs.EnemyStunned && <currentEnemy>5__2.RangeStunned > 0 && !<currentEnemy>5__2.DisplayingMessage("Distant!"))
	IL_3acb: ldloc.1
	IL_3acc: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_3ad1: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_3ad6: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_3adb: brfalse IL_3ba2

	IL_3ae0: ldarg.0
	IL_3ae1: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3ae6: ldfld int32 InGameEnemy::RangeStunned
	IL_3aeb: ldc.i4.0
	IL_3aec: ble IL_3ba2

	IL_3af1: ldarg.0
	IL_3af2: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3af7: ldstr "Distant!"
	IL_3afc: callvirt instance bool InGameEnemy::DisplayingMessage(string)
	IL_3b01: brtrue IL_3ba2

	// 			gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Distant!", <currentEnemy>5__2.transform.position - new Vector3(0f, <currentEnemy>5__2.Graphics.UnscaledHeight / 1.5f + gamePlayer.effectsTextYOffset * (float)<currentEnemy>5__2.DisplayedMessages, 0f)));
	IL_3b06: ldloc.1
	IL_3b07: ldloc.1
	IL_3b08: ldloc.1
	IL_3b09: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_3b0e: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_3b13: ldstr "Distant!"
	IL_3b18: ldarg.0
	IL_3b19: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3b1e: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_3b23: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_3b28: ldc.r4 0.0
	IL_3b2d: ldarg.0
	IL_3b2e: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3b33: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_3b38: callvirt instance float32 EnemyGraphics::get_UnscaledHeight()
	IL_3b3d: ldc.r4 1.5
	IL_3b42: div
	IL_3b43: ldloc.1
	IL_3b44: ldfld float32 GamePlayer::effectsTextYOffset
	IL_3b49: ldarg.0
	IL_3b4a: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3b4f: callvirt instance int32 InGameEnemy::get_DisplayedMessages()
	IL_3b54: conv.r4
	IL_3b55: mul
	IL_3b56: add
	IL_3b57: ldc.r4 0.0
	IL_3b5c: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_3b61: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_3b66: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_3b6b: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3b70: pop
	// 			<currentEnemy>5__2.DisplayMessage("Distant!");
	IL_3b71: ldarg.0
	IL_3b72: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3b77: ldstr "Distant!"
	IL_3b7c: callvirt instance void InGameEnemy::DisplayMessage(string)
	// 			<>2__current = new WaitForSeconds(0.3f);
	IL_3b81: ldarg.0
	IL_3b82: ldc.r4 0.3
	IL_3b87: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_3b8c: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 			<>1__state = 48;
	IL_3b91: ldarg.0
	IL_3b92: ldc.i4.s 48
	IL_3b94: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 			return true;
	IL_3b99: ldc.i4.1
	IL_3b9a: ret

	// 		<>1__state = -1;
	IL_3b9b: ldarg.0
	IL_3b9c: ldc.i4.m1
	IL_3b9d: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'

	// 		if ((bool)gamePlayer.TextPrefabs.EnemyStunned && <currentEnemy>5__2.Unaware > 0 && !<currentEnemy>5__2.DisplayingMessage("Unaware!"))
	IL_3ba2: ldloc.1
	IL_3ba3: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_3ba8: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_3bad: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_3bb2: brfalse IL_44a4

	IL_3bb7: ldarg.0
	IL_3bb8: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3bbd: ldfld int32 InGameEnemy::Unaware
	IL_3bc2: ldc.i4.0
	IL_3bc3: ble IL_44a4

	IL_3bc8: ldarg.0
	IL_3bc9: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3bce: ldstr "Unaware!"
	IL_3bd3: callvirt instance bool InGameEnemy::DisplayingMessage(string)
	IL_3bd8: brtrue IL_44a4

	// 			gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Unaware!", <currentEnemy>5__2.transform.position - new Vector3(0f, <currentEnemy>5__2.Graphics.Height / 1.5f + gamePlayer.effectsTextYOffset * (float)<currentEnemy>5__2.DisplayedMessages, 0f)));
	IL_3bdd: ldloc.1
	IL_3bde: ldloc.1
	IL_3bdf: ldloc.1
	IL_3be0: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_3be5: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_3bea: ldstr "Unaware!"
	IL_3bef: ldarg.0
	IL_3bf0: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3bf5: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_3bfa: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_3bff: ldc.r4 0.0
	IL_3c04: ldarg.0
	IL_3c05: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3c0a: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_3c0f: callvirt instance float32 EnemyGraphics::get_Height()
	IL_3c14: ldc.r4 1.5
	IL_3c19: div
	IL_3c1a: ldloc.1
	IL_3c1b: ldfld float32 GamePlayer::effectsTextYOffset
	IL_3c20: ldarg.0
	IL_3c21: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3c26: callvirt instance int32 InGameEnemy::get_DisplayedMessages()
	IL_3c2b: conv.r4
	IL_3c2c: mul
	IL_3c2d: add
	IL_3c2e: ldc.r4 0.0
	IL_3c33: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_3c38: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_3c3d: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_3c42: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3c47: pop
	// 			<currentEnemy>5__2.DisplayMessage("Unaware!");
	IL_3c48: ldarg.0
	IL_3c49: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3c4e: ldstr "Unaware!"
	IL_3c53: callvirt instance void InGameEnemy::DisplayMessage(string)
	// 			<>2__current = new WaitForSeconds(0.3f);
	IL_3c58: ldarg.0
	IL_3c59: ldc.r4 0.3
	IL_3c5e: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_3c63: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 			<>1__state = 49;
	IL_3c68: ldarg.0
	IL_3c69: ldc.i4.s 49
	IL_3c6b: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 			return true;
	IL_3c70: ldc.i4.1
	IL_3c71: ret

	// 		<>1__state = -1;
	IL_3c72: ldarg.0
	IL_3c73: ldc.i4.m1
	IL_3c74: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		goto IL_44a4;
	IL_3c79: br IL_44a4

	// 			<>2__current = gamePlayer.StartCoroutine(gamePlayer.ActivateEnemySpecial(<currentEnemy>5__2, <tmpSpecialsToActivate>5__5[<x>5__6]));
	IL_3c7e: ldarg.0
	IL_3c7f: ldloc.1
	IL_3c80: ldloc.1
	IL_3c81: ldarg.0
	IL_3c82: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3c87: ldarg.0
	IL_3c88: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_3c8d: ldarg.0
	IL_3c8e: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_3c93: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_3c98: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::ActivateEnemySpecial(class InGameEnemy, int32)
	IL_3c9d: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_3ca2: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 			<>1__state = 50;
	IL_3ca7: ldarg.0
	IL_3ca8: ldc.i4.s 50
	IL_3caa: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 			return true;
	IL_3caf: ldc.i4.1
	IL_3cb0: ret

	// 		<>1__state = -1;
	IL_3cb1: ldarg.0
	IL_3cb2: ldc.i4.m1
	IL_3cb3: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		if (<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].OverrideAttack && gamePlayer.EnemySpecialHappened)
	IL_3cb8: ldarg.0
	IL_3cb9: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3cbe: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_3cc3: ldarg.0
	IL_3cc4: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_3cc9: ldarg.0
	IL_3cca: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_3ccf: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_3cd4: ldelem.ref
	IL_3cd5: ldfld bool EnemySpecial::OverrideAttack
	IL_3cda: brfalse.s IL_3ceb

	IL_3cdc: ldloc.1
	IL_3cdd: ldfld bool GamePlayer::EnemySpecialHappened
	IL_3ce2: brfalse.s IL_3ceb

	// 			<canDoRegularAttack>5__4 = false;
	IL_3ce4: ldarg.0
	IL_3ce5: ldc.i4.0
	IL_3ce6: stfld bool GamePlayer/'<EnemyTurn>d__173'::'<canDoRegularAttack>5__4'

	// 		if (<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].Trigger == SpecialTriggerings.EveryXTurn)
	IL_3ceb: ldarg.0
	IL_3cec: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3cf1: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_3cf6: ldarg.0
	IL_3cf7: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_3cfc: ldarg.0
	IL_3cfd: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_3d02: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_3d07: ldelem.ref
	IL_3d08: ldfld valuetype SpecialTriggerings EnemySpecial::Trigger
	IL_3d0d: ldc.i4.1
	IL_3d0e: bne.un IL_3dac

	// 			if (!<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].UseOnlyOnce)
	IL_3d13: ldarg.0
	IL_3d14: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3d19: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_3d1e: ldarg.0
	IL_3d1f: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_3d24: ldarg.0
	IL_3d25: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_3d2a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_3d2f: ldelem.ref
	IL_3d30: ldfld bool EnemySpecial::UseOnlyOnce
	IL_3d35: brtrue.s IL_3d82

	// 				<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].TriggerValue = <currentEnemy>5__2.Model.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].TriggerValue;
	IL_3d37: ldarg.0
	IL_3d38: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3d3d: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_3d42: ldarg.0
	IL_3d43: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_3d48: ldarg.0
	IL_3d49: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_3d4e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_3d53: ldelem.ref
	IL_3d54: ldarg.0
	IL_3d55: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3d5a: ldfld class Enemy InGameEnemy::Model
	IL_3d5f: ldfld class EnemySpecial[] Enemy::Specials
	IL_3d64: ldarg.0
	IL_3d65: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_3d6a: ldarg.0
	IL_3d6b: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_3d70: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_3d75: ldelem.ref
	IL_3d76: ldfld int32 EnemySpecial::TriggerValue
	IL_3d7b: stfld int32 EnemySpecial::TriggerValue
	// 				<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].TriggerValue--;
	IL_3d80: br.s IL_3dac

	IL_3d82: ldarg.0
	IL_3d83: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3d88: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_3d8d: ldarg.0
	IL_3d8e: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_3d93: ldarg.0
	IL_3d94: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_3d99: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_3d9e: ldelem.ref
	IL_3d9f: dup
	IL_3da0: ldfld int32 EnemySpecial::TriggerValue
	IL_3da5: ldc.i4.1
	IL_3da6: sub
	IL_3da7: stfld int32 EnemySpecial::TriggerValue

	// 		if (<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions != null && <currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions.Length != 0)
	IL_3dac: ldarg.0
	IL_3dad: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3db2: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_3db7: ldarg.0
	IL_3db8: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_3dbd: ldarg.0
	IL_3dbe: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_3dc3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_3dc8: ldelem.ref
	IL_3dc9: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
	IL_3dce: brfalse IL_3f22

	IL_3dd3: ldarg.0
	IL_3dd4: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_3dd9: ldfld class EnemySpecial[] InGameEnemy::Specials
	IL_3dde: ldarg.0
	IL_3ddf: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_3de4: ldarg.0
	IL_3de5: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_3dea: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_3def: ldelem.ref
	IL_3df0: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
	IL_3df5: ldlen
	IL_3df6: brfalse IL_3f22

	// 			for (int num37 = 0; num37 < <currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions.Length; num37++)
	IL_3dfb: ldc.i4.0
	IL_3dfc: stloc.s 16
	// 				if (<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions[num37].Trigger == SpecialTriggerings.EveryXTurn)
	IL_3dfe: br IL_3ef7
	// loop start (head: IL_3ef7)
		IL_3e03: ldarg.0
		IL_3e04: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_3e09: ldfld class EnemySpecial[] InGameEnemy::Specials
		IL_3e0e: ldarg.0
		IL_3e0f: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
		IL_3e14: ldarg.0
		IL_3e15: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_3e1a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
		IL_3e1f: ldelem.ref
		IL_3e20: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
		IL_3e25: ldloc.s 16
		IL_3e27: ldelema EnemySpecialCondition
		IL_3e2c: ldfld valuetype SpecialTriggerings EnemySpecialCondition::Trigger
		IL_3e31: ldc.i4.1
		IL_3e32: bne.un IL_3ef1

		// 					if (!<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].UseOnlyOnce)
		IL_3e37: ldarg.0
		IL_3e38: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_3e3d: ldfld class EnemySpecial[] InGameEnemy::Specials
		IL_3e42: ldarg.0
		IL_3e43: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
		IL_3e48: ldarg.0
		IL_3e49: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_3e4e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
		IL_3e53: ldelem.ref
		IL_3e54: ldfld bool EnemySpecial::UseOnlyOnce
		IL_3e59: brtrue.s IL_3ebe

		// 						<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions[num37].TriggerValue = <currentEnemy>5__2.Model.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions[num37].TriggerValue;
		IL_3e5b: ldarg.0
		IL_3e5c: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_3e61: ldfld class EnemySpecial[] InGameEnemy::Specials
		IL_3e66: ldarg.0
		IL_3e67: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
		IL_3e6c: ldarg.0
		IL_3e6d: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_3e72: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
		IL_3e77: ldelem.ref
		IL_3e78: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
		IL_3e7d: ldloc.s 16
		IL_3e7f: ldelema EnemySpecialCondition
		IL_3e84: ldarg.0
		IL_3e85: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_3e8a: ldfld class Enemy InGameEnemy::Model
		IL_3e8f: ldfld class EnemySpecial[] Enemy::Specials
		IL_3e94: ldarg.0
		IL_3e95: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
		IL_3e9a: ldarg.0
		IL_3e9b: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_3ea0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
		IL_3ea5: ldelem.ref
		IL_3ea6: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
		IL_3eab: ldloc.s 16
		IL_3ead: ldelema EnemySpecialCondition
		IL_3eb2: ldfld int32 EnemySpecialCondition::TriggerValue
		IL_3eb7: stfld int32 EnemySpecialCondition::TriggerValue
		// 						<currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions[num37].TriggerValue--;
		IL_3ebc: br.s IL_3ef1

		IL_3ebe: ldarg.0
		IL_3ebf: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_3ec4: ldfld class EnemySpecial[] InGameEnemy::Specials
		IL_3ec9: ldarg.0
		IL_3eca: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
		IL_3ecf: ldarg.0
		IL_3ed0: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_3ed5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
		IL_3eda: ldelem.ref
		IL_3edb: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
		IL_3ee0: ldloc.s 16
		IL_3ee2: ldelema EnemySpecialCondition
		IL_3ee7: ldflda int32 EnemySpecialCondition::TriggerValue
		IL_3eec: dup
		IL_3eed: ldind.i4
		IL_3eee: ldc.i4.1
		IL_3eef: sub
		IL_3ef0: stind.i4

		// 			for (int num37 = 0; num37 < <currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions.Length; num37++)
		IL_3ef1: ldloc.s 16
		IL_3ef3: ldc.i4.1
		IL_3ef4: add
		IL_3ef5: stloc.s 16

		// 			for (int num37 = 0; num37 < <currentEnemy>5__2.Specials[<tmpSpecialsToActivate>5__5[<x>5__6]].ExtraConditions.Length; num37++)
		IL_3ef7: ldloc.s 16
		IL_3ef9: ldarg.0
		IL_3efa: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_3eff: ldfld class EnemySpecial[] InGameEnemy::Specials
		IL_3f04: ldarg.0
		IL_3f05: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
		IL_3f0a: ldarg.0
		IL_3f0b: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_3f10: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<int32>::get_Item(int32)
		IL_3f15: ldelem.ref
		IL_3f16: ldfld valuetype EnemySpecialCondition[] EnemySpecial::ExtraConditions
		IL_3f1b: ldlen
		IL_3f1c: conv.i4
		IL_3f1d: blt IL_3e03
	// end loop

	// 		<tmpSpecialsToActivate>5__5.RemoveAt(<x>5__6);
	IL_3f22: ldarg.0
	IL_3f23: ldfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'
	IL_3f28: ldarg.0
	IL_3f29: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_3f2e: callvirt instance void class [netstandard]System.Collections.Generic.List`1<int32>::RemoveAt(int32)
	// 		gamePlayer.triggeredEffects = 0;
	IL_3f33: ldloc.1
	IL_3f34: ldc.i4.0
	IL_3f35: stfld int32 GamePlayer::triggeredEffects
	// 		if (gamePlayer.Stats.HiddenStatsEffectsToTrigger != null && gamePlayer.Stats.HiddenStatsEffectsToTrigger.Count > 0)
	IL_3f3a: ldloc.1
	IL_3f3b: ldfld class PlayerStats GamePlayer::Stats
	IL_3f40: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_3f45: brfalse IL_4249

	IL_3f4a: ldloc.1
	IL_3f4b: ldfld class PlayerStats GamePlayer::Stats
	IL_3f50: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_3f55: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Count()
	IL_3f5a: ldc.i4.0
	IL_3f5b: ble IL_4249

	// 			<effectCard>5__7 = null;
	IL_3f60: ldarg.0
	IL_3f61: ldnull
	IL_3f62: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 			<h>5__8 = 0;
	IL_3f67: ldarg.0
	IL_3f68: ldc.i4.0
	IL_3f69: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	// 			goto IL_4217;
	IL_3f6e: br IL_4217

	// 			if (gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].Effects != null)
	IL_3f73: ldloc.1
	IL_3f74: ldfld class PlayerStats GamePlayer::Stats
	IL_3f79: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_3f7e: ldarg.0
	IL_3f7f: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_3f84: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_3f89: ldfld class Card VariableTriggeredEffect::Effects
	IL_3f8e: ldnull
	IL_3f8f: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_3f94: brfalse IL_4071

	// 				<effectCard>5__7 = gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].Effects.SpawnCard(instantiate: true);
	IL_3f99: ldarg.0
	IL_3f9a: ldloc.1
	IL_3f9b: ldfld class PlayerStats GamePlayer::Stats
	IL_3fa0: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_3fa5: ldarg.0
	IL_3fa6: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_3fab: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_3fb0: ldfld class Card VariableTriggeredEffect::Effects
	IL_3fb5: ldc.i4.1
	IL_3fb6: callvirt instance class InGameCard Card::SpawnCard(bool)
	IL_3fbb: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				if ((bool)gamePlayer.TextPrefabs.EnemySpecial)
	IL_3fc0: ldloc.1
	IL_3fc1: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_3fc6: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_3fcb: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_3fd0: brfalse.s IL_4036

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, <effectCard>5__7.Model.InGameName, gamePlayer.PlayedCardPos.position + new Vector3(0f, gamePlayer.effectsTextYOffset * (float)<h>5__8 + gamePlayer.effectsTextYOffset * (float)gamePlayer.triggeredEffects, 0f)));
	IL_3fd2: ldloc.1
	IL_3fd3: ldloc.1
	IL_3fd4: ldloc.1
	IL_3fd5: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_3fda: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_3fdf: ldarg.0
	IL_3fe0: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_3fe5: ldfld class Card InGameCard::Model
	IL_3fea: ldfld string Card::InGameName
	IL_3fef: ldloc.1
	IL_3ff0: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_3ff5: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_3ffa: ldc.r4 0.0
	IL_3fff: ldloc.1
	IL_4000: ldfld float32 GamePlayer::effectsTextYOffset
	IL_4005: ldarg.0
	IL_4006: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_400b: conv.r4
	IL_400c: mul
	IL_400d: ldloc.1
	IL_400e: ldfld float32 GamePlayer::effectsTextYOffset
	IL_4013: ldloc.1
	IL_4014: ldfld int32 GamePlayer::triggeredEffects
	IL_4019: conv.r4
	IL_401a: mul
	IL_401b: add
	IL_401c: ldc.r4 0.0
	IL_4021: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_4026: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_402b: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_4030: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_4035: pop

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayCard(<effectCard>5__7, specialUse: true, ignoreChain: true));
	IL_4036: ldarg.0
	IL_4037: ldloc.1
	IL_4038: ldloc.1
	IL_4039: ldarg.0
	IL_403a: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_403f: ldc.i4.1
	IL_4040: ldc.i4.1
	IL_4041: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayCard(class InGameCard, bool, bool)
	IL_4046: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_404b: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 51;
	IL_4050: ldarg.0
	IL_4051: ldc.i4.s 51
	IL_4053: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_4058: ldc.i4.1
	IL_4059: ret

	// 		<>1__state = -1;
	IL_405a: ldarg.0
	IL_405b: ldc.i4.m1
	IL_405c: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		Object.Destroy(<effectCard>5__7.gameObject);
	IL_4061: ldarg.0
	IL_4062: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_4067: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_406c: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.AddLootFromEnemy(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].UnlockedLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].UpgradeMessage));
	IL_4071: ldarg.0
	IL_4072: ldloc.1
	IL_4073: ldloc.1
	IL_4074: ldloc.1
	IL_4075: ldfld class PlayerStats GamePlayer::Stats
	IL_407a: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_407f: ldarg.0
	IL_4080: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_4085: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_408a: ldfld class LootPack[] VariableTriggeredEffect::UnlockedLoot
	IL_408f: ldloc.1
	IL_4090: ldfld class PlayerStats GamePlayer::Stats
	IL_4095: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_409a: ldarg.0
	IL_409b: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_40a0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_40a5: ldfld string VariableTriggeredEffect::UpgradeMessage
	IL_40aa: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::AddLootFromEnemy(class LootPack[], string)
	IL_40af: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_40b4: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 		<>1__state = 52;
	IL_40b9: ldarg.0
	IL_40ba: ldc.i4.s 52
	IL_40bc: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		return true;
	IL_40c1: ldc.i4.1
	IL_40c2: ret

	// 		<>1__state = -1;
	IL_40c3: ldarg.0
	IL_40c4: ldc.i4.m1
	IL_40c5: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.AddInRunLoot(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].UnlockedInRunLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].RuleForInRunLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].RandomInRunAmt));
	IL_40ca: ldarg.0
	IL_40cb: ldloc.1
	IL_40cc: ldloc.1
	IL_40cd: ldloc.1
	IL_40ce: ldfld class PlayerStats GamePlayer::Stats
	IL_40d3: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_40d8: ldarg.0
	IL_40d9: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_40de: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_40e3: ldfld class InRunLoot[] VariableTriggeredEffect::UnlockedInRunLoot
	IL_40e8: ldloc.1
	IL_40e9: ldfld class PlayerStats GamePlayer::Stats
	IL_40ee: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_40f3: ldarg.0
	IL_40f4: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_40f9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_40fe: ldfld valuetype LootRule VariableTriggeredEffect::RuleForInRunLoot
	IL_4103: ldloc.1
	IL_4104: ldfld class PlayerStats GamePlayer::Stats
	IL_4109: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_410e: ldarg.0
	IL_410f: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_4114: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_4119: ldfld int32 VariableTriggeredEffect::RandomInRunAmt
	IL_411e: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::AddInRunLoot(class InRunLoot[], valuetype LootRule, int32)
	IL_4123: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_4128: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 		<>1__state = 53;
	IL_412d: ldarg.0
	IL_412e: ldc.i4.s 53
	IL_4130: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		return true;
	IL_4135: ldc.i4.1
	IL_4136: ret

	// 		<>1__state = -1;
	IL_4137: ldarg.0
	IL_4138: ldc.i4.m1
	IL_4139: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		if (gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects != null && gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects.Length != 0)
	IL_413e: ldloc.1
	IL_413f: ldfld class PlayerStats GamePlayer::Stats
	IL_4144: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_4149: ldarg.0
	IL_414a: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_414f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_4154: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
	IL_4159: brfalse IL_41f9

	IL_415e: ldloc.1
	IL_415f: ldfld class PlayerStats GamePlayer::Stats
	IL_4164: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_4169: ldarg.0
	IL_416a: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_416f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_4174: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
	IL_4179: ldlen
	IL_417a: brfalse.s IL_41f9

	// 			for (int num36 = 0; num36 < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects.Length; num36++)
	IL_417c: ldc.i4.0
	IL_417d: stloc.s 17
	// 				GameVarManager.ChangeVarValue(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects[num36].Variable.VarID, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects[num36].ComputeEffect(), updateEffects: true);
	IL_417f: br.s IL_41d8
	// loop start (head: IL_41d8)
		IL_4181: ldloc.1
		IL_4182: ldfld class PlayerStats GamePlayer::Stats
		IL_4187: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_418c: ldarg.0
		IL_418d: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
		IL_4192: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_4197: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_419c: ldloc.s 17
		IL_419e: ldelem.ref
		IL_419f: ldfld class GameVar ChanceHiddenVarEffect::Variable
		IL_41a4: ldfld string GameVar::VarID
		IL_41a9: ldloc.1
		IL_41aa: ldfld class PlayerStats GamePlayer::Stats
		IL_41af: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_41b4: ldarg.0
		IL_41b5: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
		IL_41ba: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_41bf: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_41c4: ldloc.s 17
		IL_41c6: ldelem.ref
		IL_41c7: callvirt instance int32 ChanceHiddenVarEffect::ComputeEffect()
		IL_41cc: ldc.i4.1
		IL_41cd: call void GameVarManager::ChangeVarValue(string, int32, bool)
		// 			for (int num36 = 0; num36 < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects.Length; num36++)
		IL_41d2: ldloc.s 17
		IL_41d4: ldc.i4.1
		IL_41d5: add
		IL_41d6: stloc.s 17

		// 			for (int num36 = 0; num36 < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects.Length; num36++)
		IL_41d8: ldloc.s 17
		IL_41da: ldloc.1
		IL_41db: ldfld class PlayerStats GamePlayer::Stats
		IL_41e0: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_41e5: ldarg.0
		IL_41e6: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
		IL_41eb: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_41f0: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_41f5: ldlen
		IL_41f6: conv.i4
		IL_41f7: blt.s IL_4181
	// end loop

	// 		gamePlayer.triggeredEffects++;
	IL_41f9: ldloc.1
	IL_41fa: ldloc.1
	IL_41fb: ldfld int32 GamePlayer::triggeredEffects
	IL_4200: ldc.i4.1
	IL_4201: add
	IL_4202: stfld int32 GamePlayer::triggeredEffects
	// 		<h>5__8++;
	IL_4207: ldarg.0
	IL_4208: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_420d: stloc.3
	// 		if (<h>5__8 < gamePlayer.Stats.HiddenStatsEffectsToTrigger.Count)
	IL_420e: ldarg.0
	IL_420f: ldloc.3
	IL_4210: ldc.i4.1
	IL_4211: add
	IL_4212: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'

	IL_4217: ldarg.0
	IL_4218: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_421d: ldloc.1
	IL_421e: ldfld class PlayerStats GamePlayer::Stats
	IL_4223: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_4228: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Count()
	IL_422d: blt IL_3f73

	// 		gamePlayer.Stats.HiddenStatsEffectsToTrigger.Clear();
	IL_4232: ldloc.1
	IL_4233: ldfld class PlayerStats GamePlayer::Stats
	IL_4238: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_423d: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::Clear()
	// 		<effectCard>5__7 = null;
	IL_4242: ldarg.0
	IL_4243: ldnull
	IL_4244: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'

	// 		if (gamePlayer.Stats.Specials != null && gamePlayer.Stats.Specials.Count > 0)
	IL_4249: ldloc.1
	IL_424a: ldfld class PlayerStats GamePlayer::Stats
	IL_424f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_4254: brfalse IL_446d

	IL_4259: ldloc.1
	IL_425a: ldfld class PlayerStats GamePlayer::Stats
	IL_425f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_4264: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
	IL_4269: ldc.i4.0
	IL_426a: ble IL_446d

	// 			<h>5__8 = 0;
	IL_426f: ldarg.0
	IL_4270: ldc.i4.0
	IL_4271: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	// 			goto IL_4452;
	IL_4276: br IL_4452

	// 			if (gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger.Count > 0)
	IL_427b: ldloc.1
	IL_427c: ldfld class PlayerStats GamePlayer::Stats
	IL_4281: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_4286: ldarg.0
	IL_4287: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_428c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_4291: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_4296: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Count()
	IL_429b: ldc.i4.0
	IL_429c: ble IL_4442

	// 				<effectCard>5__7 = null;
	IL_42a1: ldarg.0
	IL_42a2: ldnull
	IL_42a3: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				<y>5__9 = 0;
	IL_42a8: ldarg.0
	IL_42a9: ldc.i4.0
	IL_42aa: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	// 				goto IL_43f0;
	IL_42af: br IL_43f0

	// 			if (!(gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger[<y>5__9].Effects == null))
	IL_42b4: ldloc.1
	IL_42b5: ldfld class PlayerStats GamePlayer::Stats
	IL_42ba: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_42bf: ldarg.0
	IL_42c0: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_42c5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_42ca: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_42cf: ldarg.0
	IL_42d0: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_42d5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Item(int32)
	IL_42da: ldfld class Card StatTriggeredEffect::Effects
	IL_42df: ldnull
	IL_42e0: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_42e5: brtrue IL_43e0

	// 				<effectCard>5__7 = gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger[<y>5__9].Effects.SpawnCard(instantiate: true);
	IL_42ea: ldarg.0
	IL_42eb: ldloc.1
	IL_42ec: ldfld class PlayerStats GamePlayer::Stats
	IL_42f1: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_42f6: ldarg.0
	IL_42f7: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_42fc: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_4301: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_4306: ldarg.0
	IL_4307: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_430c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Item(int32)
	IL_4311: ldfld class Card StatTriggeredEffect::Effects
	IL_4316: ldc.i4.1
	IL_4317: callvirt instance class InGameCard Card::SpawnCard(bool)
	IL_431c: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				if ((bool)gamePlayer.TextPrefabs.EnemySpecial)
	IL_4321: ldloc.1
	IL_4322: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_4327: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_432c: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_4331: brfalse.s IL_4397

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, <effectCard>5__7.Model.InGameName, gamePlayer.PlayedCardPos.position + new Vector3(0f, gamePlayer.effectsTextYOffset * (float)<y>5__9 + gamePlayer.effectsTextYOffset * (float)gamePlayer.triggeredEffects, 0f)));
	IL_4333: ldloc.1
	IL_4334: ldloc.1
	IL_4335: ldloc.1
	IL_4336: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_433b: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_4340: ldarg.0
	IL_4341: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_4346: ldfld class Card InGameCard::Model
	IL_434b: ldfld string Card::InGameName
	IL_4350: ldloc.1
	IL_4351: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_4356: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_435b: ldc.r4 0.0
	IL_4360: ldloc.1
	IL_4361: ldfld float32 GamePlayer::effectsTextYOffset
	IL_4366: ldarg.0
	IL_4367: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_436c: conv.r4
	IL_436d: mul
	IL_436e: ldloc.1
	IL_436f: ldfld float32 GamePlayer::effectsTextYOffset
	IL_4374: ldloc.1
	IL_4375: ldfld int32 GamePlayer::triggeredEffects
	IL_437a: conv.r4
	IL_437b: mul
	IL_437c: add
	IL_437d: ldc.r4 0.0
	IL_4382: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_4387: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_438c: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_4391: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_4396: pop

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayCard(<effectCard>5__7, specialUse: true, ignoreChain: true));
	IL_4397: ldarg.0
	IL_4398: ldloc.1
	IL_4399: ldloc.1
	IL_439a: ldarg.0
	IL_439b: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_43a0: ldc.i4.1
	IL_43a1: ldc.i4.1
	IL_43a2: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayCard(class InGameCard, bool, bool)
	IL_43a7: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_43ac: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 54;
	IL_43b1: ldarg.0
	IL_43b2: ldc.i4.s 54
	IL_43b4: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_43b9: ldc.i4.1
	IL_43ba: ret

	// 		<>1__state = -1;
	IL_43bb: ldarg.0
	IL_43bc: ldc.i4.m1
	IL_43bd: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		Object.Destroy(<effectCard>5__7.gameObject);
	IL_43c2: ldarg.0
	IL_43c3: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_43c8: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_43cd: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)
	// 		gamePlayer.triggeredEffects++;
	IL_43d2: ldloc.1
	IL_43d3: ldloc.1
	IL_43d4: ldfld int32 GamePlayer::triggeredEffects
	IL_43d9: ldc.i4.1
	IL_43da: add
	IL_43db: stfld int32 GamePlayer::triggeredEffects

	// 		<y>5__9++;
	IL_43e0: ldarg.0
	IL_43e1: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_43e6: stloc.3
	// 		if (<y>5__9 < gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger.Count)
	IL_43e7: ldarg.0
	IL_43e8: ldloc.3
	IL_43e9: ldc.i4.1
	IL_43ea: add
	IL_43eb: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'

	IL_43f0: ldarg.0
	IL_43f1: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_43f6: ldloc.1
	IL_43f7: ldfld class PlayerStats GamePlayer::Stats
	IL_43fc: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_4401: ldarg.0
	IL_4402: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_4407: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_440c: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_4411: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Count()
	IL_4416: blt IL_42b4

	// 		gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger.Clear();
	IL_441b: ldloc.1
	IL_441c: ldfld class PlayerStats GamePlayer::Stats
	IL_4421: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_4426: ldarg.0
	IL_4427: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_442c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_4431: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_4436: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::Clear()
	// 		<effectCard>5__7 = null;
	IL_443b: ldarg.0
	IL_443c: ldnull
	IL_443d: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'

	// 		<h>5__8++;
	IL_4442: ldarg.0
	IL_4443: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_4448: stloc.3
	// 		if (<h>5__8 < gamePlayer.Stats.Specials.Count)
	IL_4449: ldarg.0
	IL_444a: ldloc.3
	IL_444b: ldc.i4.1
	IL_444c: add
	IL_444d: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'

	IL_4452: ldarg.0
	IL_4453: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_4458: ldloc.1
	IL_4459: ldfld class PlayerStats GamePlayer::Stats
	IL_445e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_4463: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
	IL_4468: blt IL_427b

	// 		if (gamePlayer.Stats.CurrentHP <= 0)
	IL_446d: ldloc.1
	IL_446e: ldfld class PlayerStats GamePlayer::Stats
	IL_4473: ldfld int32 PlayerStats::CurrentHP
	IL_4478: ldc.i4.0
	IL_4479: bgt.s IL_4483

	// 			gamePlayer.GameOver();
	IL_447b: ldloc.1
	IL_447c: call instance void GamePlayer::GameOver()
	// 			return false;
	IL_4481: ldc.i4.0
	IL_4482: ret

	// 		<>2__current = new WaitForSeconds(0.3f);
	IL_4483: ldarg.0
	IL_4484: ldc.r4 0.3
	IL_4489: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_448e: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 		<>1__state = 55;
	IL_4493: ldarg.0
	IL_4494: ldc.i4.s 55
	IL_4496: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		return true;
	IL_449b: ldc.i4.1
	IL_449c: ret

	// 		<>1__state = -1;
	IL_449d: ldarg.0
	IL_449e: ldc.i4.m1
	IL_449f: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'

	// 		<x>5__6--;
	IL_44a4: ldarg.0
	IL_44a5: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_44aa: stloc.3
	// 		if (<x>5__6 >= 0)
	IL_44ab: ldarg.0
	IL_44ac: ldloc.3
	IL_44ad: ldc.i4.1
	IL_44ae: sub
	IL_44af: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'

	IL_44b4: ldarg.0
	IL_44b5: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_44ba: ldc.i4.0
	IL_44bb: bge IL_39d2

	// 		gamePlayer.triggeredEffects = 0;
	IL_44c0: ldloc.1
	IL_44c1: ldc.i4.0
	IL_44c2: stfld int32 GamePlayer::triggeredEffects
	// 		if (gamePlayer.Stats.HiddenStatsEffectsToTrigger != null && gamePlayer.Stats.HiddenStatsEffectsToTrigger.Count > 0)
	IL_44c7: ldloc.1
	IL_44c8: ldfld class PlayerStats GamePlayer::Stats
	IL_44cd: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_44d2: brfalse IL_47d6

	IL_44d7: ldloc.1
	IL_44d8: ldfld class PlayerStats GamePlayer::Stats
	IL_44dd: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_44e2: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Count()
	IL_44e7: ldc.i4.0
	IL_44e8: ble IL_47d6

	// 			<effectCard>5__7 = null;
	IL_44ed: ldarg.0
	IL_44ee: ldnull
	IL_44ef: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 			<x>5__6 = 0;
	IL_44f4: ldarg.0
	IL_44f5: ldc.i4.0
	IL_44f6: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	// 			goto IL_47a4;
	IL_44fb: br IL_47a4

	// 			if (gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].Effects != null)
	IL_4500: ldloc.1
	IL_4501: ldfld class PlayerStats GamePlayer::Stats
	IL_4506: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_450b: ldarg.0
	IL_450c: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_4511: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_4516: ldfld class Card VariableTriggeredEffect::Effects
	IL_451b: ldnull
	IL_451c: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_4521: brfalse IL_45fe

	// 				<effectCard>5__7 = gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].Effects.SpawnCard(instantiate: true);
	IL_4526: ldarg.0
	IL_4527: ldloc.1
	IL_4528: ldfld class PlayerStats GamePlayer::Stats
	IL_452d: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_4532: ldarg.0
	IL_4533: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_4538: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_453d: ldfld class Card VariableTriggeredEffect::Effects
	IL_4542: ldc.i4.1
	IL_4543: callvirt instance class InGameCard Card::SpawnCard(bool)
	IL_4548: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				if ((bool)gamePlayer.TextPrefabs.EnemySpecial)
	IL_454d: ldloc.1
	IL_454e: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_4553: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_4558: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_455d: brfalse.s IL_45c3

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, <effectCard>5__7.Model.InGameName, gamePlayer.PlayedCardPos.position + new Vector3(0f, gamePlayer.effectsTextYOffset * (float)<x>5__6 + gamePlayer.effectsTextYOffset * (float)gamePlayer.triggeredEffects, 0f)));
	IL_455f: ldloc.1
	IL_4560: ldloc.1
	IL_4561: ldloc.1
	IL_4562: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_4567: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_456c: ldarg.0
	IL_456d: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_4572: ldfld class Card InGameCard::Model
	IL_4577: ldfld string Card::InGameName
	IL_457c: ldloc.1
	IL_457d: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_4582: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_4587: ldc.r4 0.0
	IL_458c: ldloc.1
	IL_458d: ldfld float32 GamePlayer::effectsTextYOffset
	IL_4592: ldarg.0
	IL_4593: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_4598: conv.r4
	IL_4599: mul
	IL_459a: ldloc.1
	IL_459b: ldfld float32 GamePlayer::effectsTextYOffset
	IL_45a0: ldloc.1
	IL_45a1: ldfld int32 GamePlayer::triggeredEffects
	IL_45a6: conv.r4
	IL_45a7: mul
	IL_45a8: add
	IL_45a9: ldc.r4 0.0
	IL_45ae: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_45b3: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_45b8: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_45bd: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_45c2: pop

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayCard(<effectCard>5__7, specialUse: true, ignoreChain: true));
	IL_45c3: ldarg.0
	IL_45c4: ldloc.1
	IL_45c5: ldloc.1
	IL_45c6: ldarg.0
	IL_45c7: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_45cc: ldc.i4.1
	IL_45cd: ldc.i4.1
	IL_45ce: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayCard(class InGameCard, bool, bool)
	IL_45d3: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_45d8: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 56;
	IL_45dd: ldarg.0
	IL_45de: ldc.i4.s 56
	IL_45e0: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_45e5: ldc.i4.1
	IL_45e6: ret

	// 		<>1__state = -1;
	IL_45e7: ldarg.0
	IL_45e8: ldc.i4.m1
	IL_45e9: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		Object.Destroy(<effectCard>5__7.gameObject);
	IL_45ee: ldarg.0
	IL_45ef: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_45f4: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_45f9: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.AddLootFromEnemy(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].UnlockedLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].UpgradeMessage));
	IL_45fe: ldarg.0
	IL_45ff: ldloc.1
	IL_4600: ldloc.1
	IL_4601: ldloc.1
	IL_4602: ldfld class PlayerStats GamePlayer::Stats
	IL_4607: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_460c: ldarg.0
	IL_460d: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_4612: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_4617: ldfld class LootPack[] VariableTriggeredEffect::UnlockedLoot
	IL_461c: ldloc.1
	IL_461d: ldfld class PlayerStats GamePlayer::Stats
	IL_4622: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_4627: ldarg.0
	IL_4628: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_462d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_4632: ldfld string VariableTriggeredEffect::UpgradeMessage
	IL_4637: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::AddLootFromEnemy(class LootPack[], string)
	IL_463c: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_4641: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 		<>1__state = 57;
	IL_4646: ldarg.0
	IL_4647: ldc.i4.s 57
	IL_4649: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		return true;
	IL_464e: ldc.i4.1
	IL_464f: ret

	// 		<>1__state = -1;
	IL_4650: ldarg.0
	IL_4651: ldc.i4.m1
	IL_4652: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.AddInRunLoot(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].UnlockedInRunLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].RuleForInRunLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].RandomInRunAmt));
	IL_4657: ldarg.0
	IL_4658: ldloc.1
	IL_4659: ldloc.1
	IL_465a: ldloc.1
	IL_465b: ldfld class PlayerStats GamePlayer::Stats
	IL_4660: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_4665: ldarg.0
	IL_4666: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_466b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_4670: ldfld class InRunLoot[] VariableTriggeredEffect::UnlockedInRunLoot
	IL_4675: ldloc.1
	IL_4676: ldfld class PlayerStats GamePlayer::Stats
	IL_467b: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_4680: ldarg.0
	IL_4681: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_4686: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_468b: ldfld valuetype LootRule VariableTriggeredEffect::RuleForInRunLoot
	IL_4690: ldloc.1
	IL_4691: ldfld class PlayerStats GamePlayer::Stats
	IL_4696: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_469b: ldarg.0
	IL_469c: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_46a1: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_46a6: ldfld int32 VariableTriggeredEffect::RandomInRunAmt
	IL_46ab: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::AddInRunLoot(class InRunLoot[], valuetype LootRule, int32)
	IL_46b0: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_46b5: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 		<>1__state = 58;
	IL_46ba: ldarg.0
	IL_46bb: ldc.i4.s 58
	IL_46bd: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		return true;
	IL_46c2: ldc.i4.1
	IL_46c3: ret

	// 		<>1__state = -1;
	IL_46c4: ldarg.0
	IL_46c5: ldc.i4.m1
	IL_46c6: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		if (gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].VariableEffects != null && gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].VariableEffects.Length != 0)
	IL_46cb: ldloc.1
	IL_46cc: ldfld class PlayerStats GamePlayer::Stats
	IL_46d1: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_46d6: ldarg.0
	IL_46d7: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_46dc: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_46e1: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
	IL_46e6: brfalse IL_4786

	IL_46eb: ldloc.1
	IL_46ec: ldfld class PlayerStats GamePlayer::Stats
	IL_46f1: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_46f6: ldarg.0
	IL_46f7: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_46fc: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_4701: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
	IL_4706: ldlen
	IL_4707: brfalse.s IL_4786

	// 			for (int num35 = 0; num35 < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].VariableEffects.Length; num35++)
	IL_4709: ldc.i4.0
	IL_470a: stloc.s 18
	// 				GameVarManager.ChangeVarValue(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].VariableEffects[num35].Variable.VarID, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].VariableEffects[num35].ComputeEffect(), updateEffects: true);
	IL_470c: br.s IL_4765
	// loop start (head: IL_4765)
		IL_470e: ldloc.1
		IL_470f: ldfld class PlayerStats GamePlayer::Stats
		IL_4714: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_4719: ldarg.0
		IL_471a: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_471f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_4724: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_4729: ldloc.s 18
		IL_472b: ldelem.ref
		IL_472c: ldfld class GameVar ChanceHiddenVarEffect::Variable
		IL_4731: ldfld string GameVar::VarID
		IL_4736: ldloc.1
		IL_4737: ldfld class PlayerStats GamePlayer::Stats
		IL_473c: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_4741: ldarg.0
		IL_4742: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_4747: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_474c: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_4751: ldloc.s 18
		IL_4753: ldelem.ref
		IL_4754: callvirt instance int32 ChanceHiddenVarEffect::ComputeEffect()
		IL_4759: ldc.i4.1
		IL_475a: call void GameVarManager::ChangeVarValue(string, int32, bool)
		// 			for (int num35 = 0; num35 < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].VariableEffects.Length; num35++)
		IL_475f: ldloc.s 18
		IL_4761: ldc.i4.1
		IL_4762: add
		IL_4763: stloc.s 18

		// 			for (int num35 = 0; num35 < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<x>5__6].VariableEffects.Length; num35++)
		IL_4765: ldloc.s 18
		IL_4767: ldloc.1
		IL_4768: ldfld class PlayerStats GamePlayer::Stats
		IL_476d: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_4772: ldarg.0
		IL_4773: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
		IL_4778: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_477d: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_4782: ldlen
		IL_4783: conv.i4
		IL_4784: blt.s IL_470e
	// end loop

	// 		gamePlayer.triggeredEffects++;
	IL_4786: ldloc.1
	IL_4787: ldloc.1
	IL_4788: ldfld int32 GamePlayer::triggeredEffects
	IL_478d: ldc.i4.1
	IL_478e: add
	IL_478f: stfld int32 GamePlayer::triggeredEffects
	// 		<x>5__6++;
	IL_4794: ldarg.0
	IL_4795: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_479a: stloc.3
	// 		if (<x>5__6 < gamePlayer.Stats.HiddenStatsEffectsToTrigger.Count)
	IL_479b: ldarg.0
	IL_479c: ldloc.3
	IL_479d: ldc.i4.1
	IL_479e: add
	IL_479f: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'

	IL_47a4: ldarg.0
	IL_47a5: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_47aa: ldloc.1
	IL_47ab: ldfld class PlayerStats GamePlayer::Stats
	IL_47b0: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_47b5: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Count()
	IL_47ba: blt IL_4500

	// 		gamePlayer.Stats.HiddenStatsEffectsToTrigger.Clear();
	IL_47bf: ldloc.1
	IL_47c0: ldfld class PlayerStats GamePlayer::Stats
	IL_47c5: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_47ca: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::Clear()
	// 		<effectCard>5__7 = null;
	IL_47cf: ldarg.0
	IL_47d0: ldnull
	IL_47d1: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'

	// 		if (gamePlayer.Stats.Specials != null && gamePlayer.Stats.Specials.Count > 0)
	IL_47d6: ldloc.1
	IL_47d7: ldfld class PlayerStats GamePlayer::Stats
	IL_47dc: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_47e1: brfalse IL_49fa

	IL_47e6: ldloc.1
	IL_47e7: ldfld class PlayerStats GamePlayer::Stats
	IL_47ec: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_47f1: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
	IL_47f6: ldc.i4.0
	IL_47f7: ble IL_49fa

	// 			<x>5__6 = 0;
	IL_47fc: ldarg.0
	IL_47fd: ldc.i4.0
	IL_47fe: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	// 			goto IL_49df;
	IL_4803: br IL_49df

	// 			if (gamePlayer.Stats.Specials[<x>5__6].EffectsToTrigger.Count > 0)
	IL_4808: ldloc.1
	IL_4809: ldfld class PlayerStats GamePlayer::Stats
	IL_480e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_4813: ldarg.0
	IL_4814: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_4819: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_481e: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_4823: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Count()
	IL_4828: ldc.i4.0
	IL_4829: ble IL_49cf

	// 				<effectCard>5__7 = null;
	IL_482e: ldarg.0
	IL_482f: ldnull
	IL_4830: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				<h>5__8 = 0;
	IL_4835: ldarg.0
	IL_4836: ldc.i4.0
	IL_4837: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	// 				goto IL_497d;
	IL_483c: br IL_497d

	// 			if (!(gamePlayer.Stats.Specials[<x>5__6].EffectsToTrigger[<h>5__8].Effects == null))
	IL_4841: ldloc.1
	IL_4842: ldfld class PlayerStats GamePlayer::Stats
	IL_4847: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_484c: ldarg.0
	IL_484d: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_4852: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_4857: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_485c: ldarg.0
	IL_485d: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_4862: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Item(int32)
	IL_4867: ldfld class Card StatTriggeredEffect::Effects
	IL_486c: ldnull
	IL_486d: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_4872: brtrue IL_496d

	// 				<effectCard>5__7 = gamePlayer.Stats.Specials[<x>5__6].EffectsToTrigger[<h>5__8].Effects.SpawnCard(instantiate: true);
	IL_4877: ldarg.0
	IL_4878: ldloc.1
	IL_4879: ldfld class PlayerStats GamePlayer::Stats
	IL_487e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_4883: ldarg.0
	IL_4884: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_4889: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_488e: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_4893: ldarg.0
	IL_4894: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_4899: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Item(int32)
	IL_489e: ldfld class Card StatTriggeredEffect::Effects
	IL_48a3: ldc.i4.1
	IL_48a4: callvirt instance class InGameCard Card::SpawnCard(bool)
	IL_48a9: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				if ((bool)gamePlayer.TextPrefabs.EnemySpecial)
	IL_48ae: ldloc.1
	IL_48af: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_48b4: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_48b9: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_48be: brfalse.s IL_4924

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, <effectCard>5__7.Model.InGameName, gamePlayer.PlayedCardPos.position + new Vector3(0f, gamePlayer.effectsTextYOffset * (float)<h>5__8 + gamePlayer.effectsTextYOffset * (float)gamePlayer.triggeredEffects, 0f)));
	IL_48c0: ldloc.1
	IL_48c1: ldloc.1
	IL_48c2: ldloc.1
	IL_48c3: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_48c8: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_48cd: ldarg.0
	IL_48ce: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_48d3: ldfld class Card InGameCard::Model
	IL_48d8: ldfld string Card::InGameName
	IL_48dd: ldloc.1
	IL_48de: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_48e3: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_48e8: ldc.r4 0.0
	IL_48ed: ldloc.1
	IL_48ee: ldfld float32 GamePlayer::effectsTextYOffset
	IL_48f3: ldarg.0
	IL_48f4: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_48f9: conv.r4
	IL_48fa: mul
	IL_48fb: ldloc.1
	IL_48fc: ldfld float32 GamePlayer::effectsTextYOffset
	IL_4901: ldloc.1
	IL_4902: ldfld int32 GamePlayer::triggeredEffects
	IL_4907: conv.r4
	IL_4908: mul
	IL_4909: add
	IL_490a: ldc.r4 0.0
	IL_490f: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_4914: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_4919: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_491e: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_4923: pop

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayCard(<effectCard>5__7, specialUse: true, ignoreChain: true));
	IL_4924: ldarg.0
	IL_4925: ldloc.1
	IL_4926: ldloc.1
	IL_4927: ldarg.0
	IL_4928: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_492d: ldc.i4.1
	IL_492e: ldc.i4.1
	IL_492f: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayCard(class InGameCard, bool, bool)
	IL_4934: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_4939: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 59;
	IL_493e: ldarg.0
	IL_493f: ldc.i4.s 59
	IL_4941: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_4946: ldc.i4.1
	IL_4947: ret

	// 		<>1__state = -1;
	IL_4948: ldarg.0
	IL_4949: ldc.i4.m1
	IL_494a: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		Object.Destroy(<effectCard>5__7.gameObject);
	IL_494f: ldarg.0
	IL_4950: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_4955: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_495a: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)
	// 		gamePlayer.triggeredEffects++;
	IL_495f: ldloc.1
	IL_4960: ldloc.1
	IL_4961: ldfld int32 GamePlayer::triggeredEffects
	IL_4966: ldc.i4.1
	IL_4967: add
	IL_4968: stfld int32 GamePlayer::triggeredEffects

	// 		<h>5__8++;
	IL_496d: ldarg.0
	IL_496e: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_4973: stloc.3
	// 		if (<h>5__8 < gamePlayer.Stats.Specials[<x>5__6].EffectsToTrigger.Count)
	IL_4974: ldarg.0
	IL_4975: ldloc.3
	IL_4976: ldc.i4.1
	IL_4977: add
	IL_4978: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'

	IL_497d: ldarg.0
	IL_497e: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_4983: ldloc.1
	IL_4984: ldfld class PlayerStats GamePlayer::Stats
	IL_4989: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_498e: ldarg.0
	IL_498f: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_4994: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_4999: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_499e: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Count()
	IL_49a3: blt IL_4841

	// 		gamePlayer.Stats.Specials[<x>5__6].EffectsToTrigger.Clear();
	IL_49a8: ldloc.1
	IL_49a9: ldfld class PlayerStats GamePlayer::Stats
	IL_49ae: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_49b3: ldarg.0
	IL_49b4: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_49b9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_49be: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_49c3: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::Clear()
	// 		<effectCard>5__7 = null;
	IL_49c8: ldarg.0
	IL_49c9: ldnull
	IL_49ca: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'

	// 		<x>5__6++;
	IL_49cf: ldarg.0
	IL_49d0: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_49d5: stloc.3
	// 		if (<x>5__6 < gamePlayer.Stats.Specials.Count)
	IL_49d6: ldarg.0
	IL_49d7: ldloc.3
	IL_49d8: ldc.i4.1
	IL_49d9: add
	IL_49da: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'

	IL_49df: ldarg.0
	IL_49e0: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_49e5: ldloc.1
	IL_49e6: ldfld class PlayerStats GamePlayer::Stats
	IL_49eb: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_49f0: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
	IL_49f5: blt IL_4808

	// 		if (gamePlayer.Stats.CurrentHP <= 0)
	IL_49fa: ldloc.1
	IL_49fb: ldfld class PlayerStats GamePlayer::Stats
	IL_4a00: ldfld int32 PlayerStats::CurrentHP
	IL_4a05: ldc.i4.0
	IL_4a06: bgt.s IL_4a10

	// 			gamePlayer.GameOver();
	IL_4a08: ldloc.1
	IL_4a09: call instance void GamePlayer::GameOver()
	// 			return false;
	IL_4a0e: ldc.i4.0
	IL_4a0f: ret

	// 		if ((bool)<currentEnemy>5__2 && <currentEnemy>5__2.CurrentHP != 0 && !gamePlayer.CurrentRoom.DynamicHiddenEnemies.Contains(<currentEnemy>5__2))
	IL_4a10: ldarg.0
	IL_4a11: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4a16: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_4a1b: brfalse IL_9287

	IL_4a20: ldarg.0
	IL_4a21: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4a26: ldfld int32 InGameEnemy::CurrentHP
	IL_4a2b: brfalse IL_9287

	// 			if (<currentEnemy>5__2.CurrentAttack == 0)
	IL_4a30: ldloc.1
	IL_4a31: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_4a36: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::DynamicHiddenEnemies
	IL_4a3b: ldarg.0
	IL_4a3c: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4a41: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Contains(!0)
	IL_4a46: brtrue IL_9287

	IL_4a4b: ldarg.0
	IL_4a4c: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4a51: callvirt instance int32 InGameEnemy::get_CurrentAttack()
	IL_4a56: brtrue IL_4b32

	// 				if (((<currentEnemy>5__2.Model.AttackDamage > 0) & <canDoRegularAttack>5__4) && !<currentEnemy>5__2.DisplayingMessage("Weakened"))
	IL_4a5b: ldarg.0
	IL_4a5c: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4a61: ldfld class Enemy InGameEnemy::Model
	IL_4a66: ldfld int32 Enemy::AttackDamage
	IL_4a6b: ldc.i4.0
	IL_4a6c: cgt
	IL_4a6e: ldarg.0
	IL_4a6f: ldfld bool GamePlayer/'<EnemyTurn>d__173'::'<canDoRegularAttack>5__4'
	IL_4a74: and
	IL_4a75: brfalse IL_4b2b

	IL_4a7a: ldarg.0
	IL_4a7b: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4a80: ldstr "Weakened"
	IL_4a85: callvirt instance bool InGameEnemy::DisplayingMessage(string)
	IL_4a8a: brtrue IL_4b2b

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Weakened", <currentEnemy>5__2.transform.position - new Vector3(0f, <currentEnemy>5__2.Graphics.Height / 1.5f + gamePlayer.effectsTextYOffset * (float)<currentEnemy>5__2.DisplayedMessages, 0f)));
	IL_4a8f: ldloc.1
	IL_4a90: ldloc.1
	IL_4a91: ldloc.1
	IL_4a92: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_4a97: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_4a9c: ldstr "Weakened"
	IL_4aa1: ldarg.0
	IL_4aa2: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4aa7: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_4aac: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_4ab1: ldc.r4 0.0
	IL_4ab6: ldarg.0
	IL_4ab7: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4abc: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_4ac1: callvirt instance float32 EnemyGraphics::get_Height()
	IL_4ac6: ldc.r4 1.5
	IL_4acb: div
	IL_4acc: ldloc.1
	IL_4acd: ldfld float32 GamePlayer::effectsTextYOffset
	IL_4ad2: ldarg.0
	IL_4ad3: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4ad8: callvirt instance int32 InGameEnemy::get_DisplayedMessages()
	IL_4add: conv.r4
	IL_4ade: mul
	IL_4adf: add
	IL_4ae0: ldc.r4 0.0
	IL_4ae5: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_4aea: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_4aef: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_4af4: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_4af9: pop
	// 					<currentEnemy>5__2.DisplayMessage("Weakened");
	IL_4afa: ldarg.0
	IL_4afb: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4b00: ldstr "Weakened"
	IL_4b05: callvirt instance void InGameEnemy::DisplayMessage(string)
	// 					<>2__current = new WaitForSeconds(0.3f);
	IL_4b0a: ldarg.0
	IL_4b0b: ldc.r4 0.3
	IL_4b10: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_4b15: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 					<>1__state = 60;
	IL_4b1a: ldarg.0
	IL_4b1b: ldc.i4.s 60
	IL_4b1d: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 					return true;
	IL_4b22: ldc.i4.1
	IL_4b23: ret

	// 		<>1__state = -1;
	IL_4b24: ldarg.0
	IL_4b25: ldc.i4.m1
	IL_4b26: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'

	// 		<canDoRegularAttack>5__4 = false;
	IL_4b2b: ldarg.0
	IL_4b2c: ldc.i4.0
	IL_4b2d: stfld bool GamePlayer/'<EnemyTurn>d__173'::'<canDoRegularAttack>5__4'

	// 		if (<canDoRegularAttack>5__4)
	IL_4b32: ldarg.0
	IL_4b33: ldfld bool GamePlayer/'<EnemyTurn>d__173'::'<canDoRegularAttack>5__4'
	IL_4b38: brfalse IL_9280

	// 			gamePlayer.CurrentEnemyRanged = <currentEnemy>5__2.Model.RangedAttack;
	IL_4b3d: ldloc.1
	IL_4b3e: ldarg.0
	IL_4b3f: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4b44: ldfld class Enemy InGameEnemy::Model
	IL_4b49: ldfld bool Enemy::RangedAttack
	IL_4b4e: stfld bool GamePlayer::CurrentEnemyRanged
	// 			<x>5__6 = 0;
	IL_4b53: ldarg.0
	IL_4b54: ldc.i4.0
	IL_4b55: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	// 			goto IL_9268;
	IL_4b5a: br IL_9268

	// 			if (<currentEnemy>5__2.Stunned <= 0)
	IL_4b5f: ldarg.0
	IL_4b60: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4b65: ldfld int32 InGameEnemy::Stunned
	IL_4b6a: ldc.i4.0
	IL_4b6b: ble IL_4c3b

	// 			if ((bool)gamePlayer.TextPrefabs.EnemyStunned && !<currentEnemy>5__2.DisplayingMessage("Stunned!"))
	IL_4b70: ldloc.1
	IL_4b71: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_4b76: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_4b7b: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_4b80: brfalse IL_9280

	IL_4b85: ldarg.0
	IL_4b86: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4b8b: ldstr "Stunned!"
	IL_4b90: callvirt instance bool InGameEnemy::DisplayingMessage(string)
	IL_4b95: brtrue IL_9280

	// 				gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Stunned!", <currentEnemy>5__2.transform.position - new Vector3(0f, <currentEnemy>5__2.Graphics.Height / 1.5f + gamePlayer.effectsTextYOffset * (float)<currentEnemy>5__2.DisplayedMessages, 0f)));
	IL_4b9a: ldloc.1
	IL_4b9b: ldloc.1
	IL_4b9c: ldloc.1
	IL_4b9d: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_4ba2: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_4ba7: ldstr "Stunned!"
	IL_4bac: ldarg.0
	IL_4bad: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4bb2: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_4bb7: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_4bbc: ldc.r4 0.0
	IL_4bc1: ldarg.0
	IL_4bc2: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4bc7: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_4bcc: callvirt instance float32 EnemyGraphics::get_Height()
	IL_4bd1: ldc.r4 1.5
	IL_4bd6: div
	IL_4bd7: ldloc.1
	IL_4bd8: ldfld float32 GamePlayer::effectsTextYOffset
	IL_4bdd: ldarg.0
	IL_4bde: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4be3: callvirt instance int32 InGameEnemy::get_DisplayedMessages()
	IL_4be8: conv.r4
	IL_4be9: mul
	IL_4bea: add
	IL_4beb: ldc.r4 0.0
	IL_4bf0: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_4bf5: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_4bfa: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_4bff: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_4c04: pop
	// 				<currentEnemy>5__2.DisplayMessage("Stunned!");
	IL_4c05: ldarg.0
	IL_4c06: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4c0b: ldstr "Stunned!"
	IL_4c10: callvirt instance void InGameEnemy::DisplayMessage(string)
	// 				<>2__current = new WaitForSeconds(0.3f);
	IL_4c15: ldarg.0
	IL_4c16: ldc.r4 0.3
	IL_4c1b: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_4c20: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 61;
	IL_4c25: ldarg.0
	IL_4c26: ldc.i4.s 61
	IL_4c28: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_4c2d: ldc.i4.1
	IL_4c2e: ret

	// 		<>1__state = -1;
	IL_4c2f: ldarg.0
	IL_4c30: ldc.i4.m1
	IL_4c31: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		goto IL_9280;
	IL_4c36: br IL_9280

	// 				if (<currentEnemy>5__2.RangeStunned > 0)
	IL_4c3b: ldarg.0
	IL_4c3c: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4c41: ldfld int32 InGameEnemy::RangeStunned
	IL_4c46: ldc.i4.0
	IL_4c47: ble IL_4d3c

	// 					if ((bool)gamePlayer.TextPrefabs.EnemyStunned && !<currentEnemy>5__2.Model.RangedAttack && !<currentEnemy>5__2.DisplayingMessage("Distant!"))
	IL_4c4c: ldloc.1
	IL_4c4d: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_4c52: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_4c57: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_4c5c: brfalse IL_4d27

	IL_4c61: ldarg.0
	IL_4c62: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4c67: ldfld class Enemy InGameEnemy::Model
	IL_4c6c: ldfld bool Enemy::RangedAttack
	IL_4c71: brtrue IL_4d27

	// 						gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Distant!", <currentEnemy>5__2.transform.position - new Vector3(0f, <currentEnemy>5__2.Graphics.Height / 1.5f + gamePlayer.effectsTextYOffset * (float)<currentEnemy>5__2.DisplayedMessages, 0f)));
	IL_4c76: ldarg.0
	IL_4c77: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4c7c: ldstr "Distant!"
	IL_4c81: callvirt instance bool InGameEnemy::DisplayingMessage(string)
	IL_4c86: brtrue IL_4d27

	IL_4c8b: ldloc.1
	IL_4c8c: ldloc.1
	IL_4c8d: ldloc.1
	IL_4c8e: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_4c93: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_4c98: ldstr "Distant!"
	IL_4c9d: ldarg.0
	IL_4c9e: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4ca3: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_4ca8: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_4cad: ldc.r4 0.0
	IL_4cb2: ldarg.0
	IL_4cb3: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4cb8: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_4cbd: callvirt instance float32 EnemyGraphics::get_Height()
	IL_4cc2: ldc.r4 1.5
	IL_4cc7: div
	IL_4cc8: ldloc.1
	IL_4cc9: ldfld float32 GamePlayer::effectsTextYOffset
	IL_4cce: ldarg.0
	IL_4ccf: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4cd4: callvirt instance int32 InGameEnemy::get_DisplayedMessages()
	IL_4cd9: conv.r4
	IL_4cda: mul
	IL_4cdb: add
	IL_4cdc: ldc.r4 0.0
	IL_4ce1: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_4ce6: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_4ceb: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_4cf0: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_4cf5: pop
	// 						<currentEnemy>5__2.DisplayMessage("Distant!");
	IL_4cf6: ldarg.0
	IL_4cf7: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4cfc: ldstr "Distant!"
	IL_4d01: callvirt instance void InGameEnemy::DisplayMessage(string)
	// 						<>2__current = new WaitForSeconds(0.3f);
	IL_4d06: ldarg.0
	IL_4d07: ldc.r4 0.3
	IL_4d0c: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_4d11: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 						<>1__state = 62;
	IL_4d16: ldarg.0
	IL_4d17: ldc.i4.s 62
	IL_4d19: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 						return true;
	IL_4d1e: ldc.i4.1
	IL_4d1f: ret

	// 		<>1__state = -1;
	IL_4d20: ldarg.0
	IL_4d21: ldc.i4.m1
	IL_4d22: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'

	// 		if (<currentEnemy>5__2.Model.RangedAttack)
	IL_4d27: ldarg.0
	IL_4d28: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4d2d: ldfld class Enemy InGameEnemy::Model
	IL_4d32: ldfld bool Enemy::RangedAttack
	IL_4d37: brfalse IL_9280

	// 		if (<currentEnemy>5__2.Unaware > 0)
	IL_4d3c: ldarg.0
	IL_4d3d: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4d42: ldfld int32 InGameEnemy::Unaware
	IL_4d47: ldc.i4.0
	IL_4d48: ble IL_4e18

	// 			if ((bool)gamePlayer.TextPrefabs.EnemyStunned && !<currentEnemy>5__2.DisplayingMessage("Unaware!"))
	IL_4d4d: ldloc.1
	IL_4d4e: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_4d53: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_4d58: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_4d5d: brfalse IL_9280

	IL_4d62: ldarg.0
	IL_4d63: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4d68: ldstr "Unaware!"
	IL_4d6d: callvirt instance bool InGameEnemy::DisplayingMessage(string)
	IL_4d72: brtrue IL_9280

	// 				gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Unaware!", <currentEnemy>5__2.transform.position - new Vector3(0f, <currentEnemy>5__2.Graphics.Height / 1.5f + gamePlayer.effectsTextYOffset * (float)<currentEnemy>5__2.DisplayedMessages, 0f)));
	IL_4d77: ldloc.1
	IL_4d78: ldloc.1
	IL_4d79: ldloc.1
	IL_4d7a: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_4d7f: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_4d84: ldstr "Unaware!"
	IL_4d89: ldarg.0
	IL_4d8a: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4d8f: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_4d94: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_4d99: ldc.r4 0.0
	IL_4d9e: ldarg.0
	IL_4d9f: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4da4: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_4da9: callvirt instance float32 EnemyGraphics::get_Height()
	IL_4dae: ldc.r4 1.5
	IL_4db3: div
	IL_4db4: ldloc.1
	IL_4db5: ldfld float32 GamePlayer::effectsTextYOffset
	IL_4dba: ldarg.0
	IL_4dbb: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4dc0: callvirt instance int32 InGameEnemy::get_DisplayedMessages()
	IL_4dc5: conv.r4
	IL_4dc6: mul
	IL_4dc7: add
	IL_4dc8: ldc.r4 0.0
	IL_4dcd: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_4dd2: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_4dd7: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_4ddc: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_4de1: pop
	// 				<currentEnemy>5__2.DisplayMessage("Unaware!");
	IL_4de2: ldarg.0
	IL_4de3: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4de8: ldstr "Unaware!"
	IL_4ded: callvirt instance void InGameEnemy::DisplayMessage(string)
	// 				<>2__current = new WaitForSeconds(0.3f);
	IL_4df2: ldarg.0
	IL_4df3: ldc.r4 0.3
	IL_4df8: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_4dfd: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 63;
	IL_4e02: ldarg.0
	IL_4e03: ldc.i4.s 63
	IL_4e05: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_4e0a: ldc.i4.1
	IL_4e0b: ret

	// 		<>1__state = -1;
	IL_4e0c: ldarg.0
	IL_4e0d: ldc.i4.m1
	IL_4e0e: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		goto IL_9280;
	IL_4e13: br IL_9280

	// 		else if (<currentEnemy>5__2.CurrentAttack == 0 && <currentEnemy>5__2.Model.AttackDamage > 0)
	IL_4e18: ldarg.0
	IL_4e19: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4e1e: callvirt instance int32 InGameEnemy::get_CurrentAttack()
	IL_4e23: brtrue IL_4f09

	IL_4e28: ldarg.0
	IL_4e29: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4e2e: ldfld class Enemy InGameEnemy::Model
	IL_4e33: ldfld int32 Enemy::AttackDamage
	IL_4e38: ldc.i4.0
	IL_4e39: ble IL_4f09

	// 			if ((bool)gamePlayer.TextPrefabs.EnemyStunned && !<currentEnemy>5__2.DisplayingMessage("Weakened"))
	IL_4e3e: ldloc.1
	IL_4e3f: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_4e44: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_4e49: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_4e4e: brfalse IL_9280

	IL_4e53: ldarg.0
	IL_4e54: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4e59: ldstr "Weakened"
	IL_4e5e: callvirt instance bool InGameEnemy::DisplayingMessage(string)
	IL_4e63: brtrue IL_9280

	// 				gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Weakened", <currentEnemy>5__2.transform.position + new Vector3(0f, <currentEnemy>5__2.Graphics.Height / 1.5f + gamePlayer.effectsTextYOffset * (float)<currentEnemy>5__2.DisplayedMessages, 0f)));
	IL_4e68: ldloc.1
	IL_4e69: ldloc.1
	IL_4e6a: ldloc.1
	IL_4e6b: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_4e70: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_4e75: ldstr "Weakened"
	IL_4e7a: ldarg.0
	IL_4e7b: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4e80: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_4e85: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_4e8a: ldc.r4 0.0
	IL_4e8f: ldarg.0
	IL_4e90: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4e95: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_4e9a: callvirt instance float32 EnemyGraphics::get_Height()
	IL_4e9f: ldc.r4 1.5
	IL_4ea4: div
	IL_4ea5: ldloc.1
	IL_4ea6: ldfld float32 GamePlayer::effectsTextYOffset
	IL_4eab: ldarg.0
	IL_4eac: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4eb1: callvirt instance int32 InGameEnemy::get_DisplayedMessages()
	IL_4eb6: conv.r4
	IL_4eb7: mul
	IL_4eb8: add
	IL_4eb9: ldc.r4 0.0
	IL_4ebe: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_4ec3: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_4ec8: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_4ecd: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_4ed2: pop
	// 				<currentEnemy>5__2.DisplayMessage("Weakened");
	IL_4ed3: ldarg.0
	IL_4ed4: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4ed9: ldstr "Weakened"
	IL_4ede: callvirt instance void InGameEnemy::DisplayMessage(string)
	// 				<>2__current = new WaitForSeconds(0.3f);
	IL_4ee3: ldarg.0
	IL_4ee4: ldc.r4 0.3
	IL_4ee9: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_4eee: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 64;
	IL_4ef3: ldarg.0
	IL_4ef4: ldc.i4.s 64
	IL_4ef6: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_4efb: ldc.i4.1
	IL_4efc: ret

	// 		<>1__state = -1;
	IL_4efd: ldarg.0
	IL_4efe: ldc.i4.m1
	IL_4eff: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		goto IL_9280;
	IL_4f04: br IL_9280

	// 		else if (!gamePlayer.CurrentRoom.DynamicHiddenEnemies.Contains(<currentEnemy>5__2))
	IL_4f09: ldloc.1
	IL_4f0a: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_4f0f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::DynamicHiddenEnemies
	IL_4f14: ldarg.0
	IL_4f15: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4f1a: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Contains(!0)
	IL_4f1f: brtrue IL_9280

	// 			if ((bool)gamePlayer.SoundObjects.EnemyAttack)
	IL_4f24: ldloc.1
	IL_4f25: ldfld class GameSounds GamePlayer::SoundObjects
	IL_4f2a: ldfld class RandomSoundPlay GameSounds::EnemyAttack
	IL_4f2f: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_4f34: brfalse.s IL_4f46

	// 				gamePlayer.SoundObjects.EnemyAttack.PlaySound();
	IL_4f36: ldloc.1
	IL_4f37: ldfld class GameSounds GamePlayer::SoundObjects
	IL_4f3c: ldfld class RandomSoundPlay GameSounds::EnemyAttack
	IL_4f41: callvirt instance void RandomSoundPlay::PlaySound()

	// 			<currentEnemy>5__2.Graphics.attacking = true;
	IL_4f46: ldarg.0
	IL_4f47: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4f4c: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_4f51: ldc.i4.1
	IL_4f52: stfld bool EnemyGraphics::attacking
	// 			if (<currentEnemy>5__2.Model.RangedAttack)
	IL_4f57: ldarg.0
	IL_4f58: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4f5d: ldfld class Enemy InGameEnemy::Model
	IL_4f62: ldfld bool Enemy::RangedAttack
	IL_4f67: brfalse IL_5055

	// 				if ((bool)gamePlayer.currentProj)
	IL_4f6c: ldloc.1
	IL_4f6d: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_4f72: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_4f77: brfalse.s IL_4f8e

	// 					gamePlayer.currentProj.GetComponent<Animator>().SetTrigger("Pass");
	IL_4f79: ldloc.1
	IL_4f7a: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_4f7f: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.GameObject::GetComponent<class [UnityEngine.AnimationModule]UnityEngine.Animator>()
	IL_4f84: ldstr "Pass"
	IL_4f89: callvirt instance void [UnityEngine.AnimationModule]UnityEngine.Animator::SetTrigger(string)

	// 				gamePlayer.currentProj = Object.Instantiate(gamePlayer.ProjectilePrefab);
	IL_4f8e: ldloc.1
	IL_4f8f: ldloc.1
	IL_4f90: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::ProjectilePrefab
	IL_4f95: call !!0 [UnityEngine.CoreModule]UnityEngine.Object::Instantiate<class [UnityEngine.CoreModule]UnityEngine.GameObject>(!!0)
	IL_4f9a: stfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	// 				gamePlayer.currentProj.transform.position = <currentEnemy>5__2.transform.position;
	IL_4f9f: ldloc.1
	IL_4fa0: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_4fa5: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.GameObject::get_transform()
	IL_4faa: ldarg.0
	IL_4fab: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4fb0: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_4fb5: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_4fba: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 				if ((bool)<currentEnemy>5__2.Model.ProjectileSprite)
	IL_4fbf: ldarg.0
	IL_4fc0: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4fc5: ldfld class Enemy InGameEnemy::Model
	IL_4fca: ldfld class [UnityEngine.CoreModule]UnityEngine.Sprite Enemy::ProjectileSprite
	IL_4fcf: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_4fd4: brfalse.s IL_4ff6

	// 					gamePlayer.currentProj.GetComponentInChildren<Image>().sprite = <currentEnemy>5__2.Model.ProjectileSprite;
	IL_4fd6: ldloc.1
	IL_4fd7: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_4fdc: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.GameObject::GetComponentInChildren<class [UnityEngine.UI]UnityEngine.UI.Image>()
	IL_4fe1: ldarg.0
	IL_4fe2: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_4fe7: ldfld class Enemy InGameEnemy::Model
	IL_4fec: ldfld class [UnityEngine.CoreModule]UnityEngine.Sprite Enemy::ProjectileSprite
	IL_4ff1: callvirt instance void [UnityEngine.UI]UnityEngine.UI.Image::set_sprite(class [UnityEngine.CoreModule]UnityEngine.Sprite)

	// 				gamePlayer.currentProj.GetComponent<Animator>().SetBool("Rotating", <currentEnemy>5__2.Model.RotatingProjectile);
	IL_4ff6: ldloc.1
	IL_4ff7: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_4ffc: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.GameObject::GetComponent<class [UnityEngine.AnimationModule]UnityEngine.Animator>()
	IL_5001: ldstr "Rotating"
	IL_5006: ldarg.0
	IL_5007: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_500c: ldfld class Enemy InGameEnemy::Model
	IL_5011: ldfld bool Enemy::RotatingProjectile
	IL_5016: callvirt instance void [UnityEngine.AnimationModule]UnityEngine.Animator::SetBool(string, bool)
	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.Pulse(<currentEnemy>5__2.gameObject, 1.5f, gamePlayer.CardTravellingTime));
	IL_501b: ldarg.0
	IL_501c: ldloc.1
	IL_501d: ldarg.0
	IL_501e: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5023: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_5028: ldc.r4 1.5
	IL_502d: ldloc.1
	IL_502e: ldfld float32 GamePlayer::CardTravellingTime
	IL_5033: call class [netstandard]System.Collections.IEnumerator CardAnimations::Pulse(class [UnityEngine.CoreModule]UnityEngine.GameObject, float32, float32)
	IL_5038: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_503d: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 65;
	IL_5042: ldarg.0
	IL_5043: ldc.i4.s 65
	IL_5045: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_504a: ldc.i4.1
	IL_504b: ret

	// 		<>1__state = -1;
	IL_504c: ldarg.0
	IL_504d: ldc.i4.m1
	IL_504e: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		goto IL_50bd;
	IL_5053: br.s IL_50bd

	// 			<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(<currentEnemy>5__2.gameObject, gamePlayer.CalculateEnemyPos(gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(<currentEnemy>5__2)) + new Vector3(0f, -1f, 0f), gamePlayer.CardTravellingTime));
	IL_5055: ldarg.0
	IL_5056: ldloc.1
	IL_5057: ldarg.0
	IL_5058: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_505d: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_5062: ldloc.1
	IL_5063: ldloc.1
	IL_5064: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_5069: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_506e: ldarg.0
	IL_506f: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5074: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_5079: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_507e: ldc.r4 0.0
	IL_5083: ldc.r4 -1
	IL_5088: ldc.r4 0.0
	IL_508d: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_5092: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_5097: ldloc.1
	IL_5098: ldfld float32 GamePlayer::CardTravellingTime
	IL_509d: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_50a2: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_50a7: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 			<>1__state = 66;
	IL_50ac: ldarg.0
	IL_50ad: ldc.i4.s 66
	IL_50af: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 			return true;
	IL_50b4: ldc.i4.1
	IL_50b5: ret

	// 		<>1__state = -1;
	IL_50b6: ldarg.0
	IL_50b7: ldc.i4.m1
	IL_50b8: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'

	// 		if (gamePlayer.CurrentSelfEffects.Count > 0)
	IL_50bd: ldloc.1
	IL_50be: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_50c3: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_50c8: ldc.i4.0
	IL_50c9: ble IL_515c

	// 			for (int num29 = 0; num29 < gamePlayer.CurrentSelfEffects.Count; num29++)
	IL_50ce: ldc.i4.0
	IL_50cf: stloc.s 19
	// 				if (gamePlayer.CurrentSelfEffects[num29].DurationType == SelfEffectDurationTypes.Hits)
	IL_50d1: br.s IL_514a
	// loop start (head: IL_514a)
		IL_50d3: ldloc.1
		IL_50d4: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_50d9: ldloc.s 19
		IL_50db: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_50e0: ldfld valuetype SelfEffectDurationTypes SelfEffect::DurationType
		IL_50e5: ldc.i4.1
		IL_50e6: bne.un.s IL_5144

		// 					gamePlayer.CurrentSelfEffects[num29].Duration--;
		IL_50e8: ldloc.1
		IL_50e9: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_50ee: ldloc.s 19
		IL_50f0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_50f5: dup
		IL_50f6: ldfld int32 SelfEffect::Duration
		IL_50fb: ldc.i4.1
		IL_50fc: sub
		IL_50fd: stfld int32 SelfEffect::Duration
		// 					if ((bool)gamePlayer.CurrentSelfEffects[num29].AssociatedFeedback)
		IL_5102: ldloc.1
		IL_5103: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5108: ldloc.s 19
		IL_510a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_510f: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_5114: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_5119: brfalse.s IL_5144

		// 						gamePlayer.CurrentSelfEffects[num29].AssociatedFeedback.UpdateDuration(gamePlayer.CurrentSelfEffects[num29].Duration);
		IL_511b: ldloc.1
		IL_511c: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5121: ldloc.s 19
		IL_5123: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5128: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_512d: ldloc.1
		IL_512e: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5133: ldloc.s 19
		IL_5135: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_513a: ldfld int32 SelfEffect::Duration
		IL_513f: callvirt instance void SpecialEffectsGraphics::UpdateDuration(int32)

		// 			for (int num29 = 0; num29 < gamePlayer.CurrentSelfEffects.Count; num29++)
		IL_5144: ldloc.s 19
		IL_5146: ldc.i4.1
		IL_5147: add
		IL_5148: stloc.s 19

		// 			for (int num29 = 0; num29 < gamePlayer.CurrentSelfEffects.Count; num29++)
		IL_514a: ldloc.s 19
		IL_514c: ldloc.1
		IL_514d: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5152: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
		IL_5157: blt IL_50d3
	// end loop

	// 		if (gamePlayer.CurrentSelfEffects.Count > 0)
	IL_515c: ldloc.1
	IL_515d: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_5162: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_5167: ldc.i4.0
	IL_5168: ble IL_599c

	// 			<h>5__8 = 0;
	IL_516d: ldarg.0
	IL_516e: ldc.i4.0
	IL_516f: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	// 			<dmgSources>5__10 = "";
	IL_5174: ldarg.0
	IL_5175: ldstr ""
	IL_517a: stfld string GamePlayer/'<EnemyTurn>d__173'::'<dmgSources>5__10'
	// 			bool flag2 = false;
	IL_517f: ldc.i4.0
	IL_5180: stloc.s 20
	// 			for (int num30 = 0; num30 < gamePlayer.CurrentSelfEffects.Count; num30++)
	IL_5182: ldc.i4.0
	IL_5183: stloc.s 22
	// 				if (<currentEnemy>5__2.Model.RangedAttack && !gamePlayer.CurrentSelfEffects[num30].RangedDmgOnContact)
	IL_5185: br IL_530c
	// loop start (head: IL_530c)
		IL_518a: ldarg.0
		IL_518b: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_5190: ldfld class Enemy InGameEnemy::Model
		IL_5195: ldfld bool Enemy::RangedAttack
		IL_519a: brfalse.s IL_51b3

		IL_519c: ldloc.1
		IL_519d: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_51a2: ldloc.s 22
		IL_51a4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_51a9: ldfld bool SelfEffect::RangedDmgOnContact
		IL_51ae: brfalse IL_5306

		// 				if (gamePlayer.CurrentSelfEffects[num30].DamageOnContact > 0)
		IL_51b3: ldloc.1
		IL_51b4: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_51b9: ldloc.s 22
		IL_51bb: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_51c0: ldfld int32 SelfEffect::DamageOnContact
		IL_51c5: ldc.i4.0
		IL_51c6: ble IL_52e7

		// 					if ((bool)gamePlayer.CurrentSelfEffects[num30].AssociatedFeedback)
		IL_51cb: ldloc.1
		IL_51cc: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_51d1: ldloc.s 22
		IL_51d3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_51d8: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_51dd: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_51e2: brfalse.s IL_51fb

		// 						gamePlayer.CurrentSelfEffects[num30].AssociatedFeedback.Highlight();
		IL_51e4: ldloc.1
		IL_51e5: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_51ea: ldloc.s 22
		IL_51ec: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_51f1: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_51f6: callvirt instance void SpecialEffectsGraphics::Highlight()

		// 					if (<dmgSources>5__10 == "")
		IL_51fb: ldarg.0
		IL_51fc: ldfld string GamePlayer/'<EnemyTurn>d__173'::'<dmgSources>5__10'
		IL_5201: ldstr ""
		IL_5206: call bool [netstandard]System.String::op_Equality(string, string)
		IL_520b: brfalse.s IL_5232

		// 						<dmgSources>5__10 += gamePlayer.CurrentSelfEffects[num30].InGameName;
		IL_520d: ldarg.0
		IL_520e: ldarg.0
		IL_520f: ldfld string GamePlayer/'<EnemyTurn>d__173'::'<dmgSources>5__10'
		IL_5214: ldloc.1
		IL_5215: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_521a: ldloc.s 22
		IL_521c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5221: ldfld string SelfEffect::InGameName
		IL_5226: call string [netstandard]System.String::Concat(string, string)
		IL_522b: stfld string GamePlayer/'<EnemyTurn>d__173'::'<dmgSources>5__10'
		// 						<dmgSources>5__10 = <dmgSources>5__10 + "\n" + gamePlayer.CurrentSelfEffects[num30].InGameName;
		IL_5230: br.s IL_525a

		IL_5232: ldarg.0
		IL_5233: ldarg.0
		IL_5234: ldfld string GamePlayer/'<EnemyTurn>d__173'::'<dmgSources>5__10'
		IL_5239: ldstr "\n"
		IL_523e: ldloc.1
		IL_523f: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5244: ldloc.s 22
		IL_5246: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_524b: ldfld string SelfEffect::InGameName
		IL_5250: call string [netstandard]System.String::Concat(string, string, string)
		IL_5255: stfld string GamePlayer/'<EnemyTurn>d__173'::'<dmgSources>5__10'

		// 					if ((bool)gamePlayer.CurrentSelfEffects[num30].DamageOnContactSound && !flag2)
		IL_525a: ldloc.1
		IL_525b: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5260: ldloc.s 22
		IL_5262: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5267: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioClip SelfEffect::DamageOnContactSound
		IL_526c: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_5271: brfalse.s IL_529c

		IL_5273: ldloc.s 20
		IL_5275: brtrue.s IL_529c

		// 						gamePlayer.SoundObjects.UseCard.PlaySound(gamePlayer.CurrentSelfEffects[num30].DamageOnContactSound);
		IL_5277: ldloc.1
		IL_5278: ldfld class GameSounds GamePlayer::SoundObjects
		IL_527d: ldfld class RandomSoundPlay GameSounds::UseCard
		IL_5282: ldloc.1
		IL_5283: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5288: ldloc.s 22
		IL_528a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_528f: ldfld class [UnityEngine.AudioModule]UnityEngine.AudioClip SelfEffect::DamageOnContactSound
		IL_5294: callvirt instance void RandomSoundPlay::PlaySound(class [UnityEngine.AudioModule]UnityEngine.AudioClip)
		// 						flag2 = true;
		IL_5299: ldc.i4.1
		IL_529a: stloc.s 20

		// 					if ((bool)gamePlayer.CurrentSelfEffects[num30].DamageOnContactParticles)
		IL_529c: ldloc.1
		IL_529d: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_52a2: ldloc.s 22
		IL_52a4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_52a9: ldfld class [UnityEngine.ParticleSystemModule]UnityEngine.ParticleSystem SelfEffect::DamageOnContactParticles
		IL_52ae: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_52b3: brfalse.s IL_52e7

		// 						Object.Instantiate(gamePlayer.CurrentSelfEffects[num30].DamageOnContactParticles, <currentEnemy>5__2.Graphics.DamageFeedbackPos.position, Quaternion.identity);
		IL_52b5: ldloc.1
		IL_52b6: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_52bb: ldloc.s 22
		IL_52bd: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_52c2: ldfld class [UnityEngine.ParticleSystemModule]UnityEngine.ParticleSystem SelfEffect::DamageOnContactParticles
		IL_52c7: ldarg.0
		IL_52c8: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_52cd: ldfld class EnemyGraphics InGameEnemy::Graphics
		IL_52d2: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform EnemyGraphics::get_DamageFeedbackPos()
		IL_52d7: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
		IL_52dc: call valuetype [UnityEngine.CoreModule]UnityEngine.Quaternion [UnityEngine.CoreModule]UnityEngine.Quaternion::get_identity()
		IL_52e1: call !!0 [UnityEngine.CoreModule]UnityEngine.Object::Instantiate<class [UnityEngine.ParticleSystemModule]UnityEngine.ParticleSystem>(!!0, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Quaternion)
		IL_52e6: pop

		// 				<h>5__8 += gamePlayer.CurrentSelfEffects[num30].DamageOnContact;
		IL_52e7: ldarg.0
		IL_52e8: ldarg.0
		IL_52e9: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
		IL_52ee: ldloc.1
		IL_52ef: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_52f4: ldloc.s 22
		IL_52f6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_52fb: ldfld int32 SelfEffect::DamageOnContact
		IL_5300: add
		IL_5301: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'

		// 			for (int num30 = 0; num30 < gamePlayer.CurrentSelfEffects.Count; num30++)
		IL_5306: ldloc.s 22
		IL_5308: ldc.i4.1
		IL_5309: add
		IL_530a: stloc.s 22

		// 			for (int num30 = 0; num30 < gamePlayer.CurrentSelfEffects.Count; num30++)
		IL_530c: ldloc.s 22
		IL_530e: ldloc.1
		IL_530f: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5314: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
		IL_5319: blt IL_518a
	// end loop

	// 			if (<h>5__8 > 0)
	IL_531e: ldarg.0
	IL_531f: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_5324: ldc.i4.0
	IL_5325: ble.s IL_533f

	// 				<h>5__8 += <currentEnemy>5__2.CurrentDamageSensitivity;
	IL_5327: ldarg.0
	IL_5328: ldarg.0
	IL_5329: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_532e: ldarg.0
	IL_532f: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5334: ldfld int32 InGameEnemy::CurrentDamageSensitivity
	IL_5339: add
	IL_533a: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'

	// 			if (<h>5__8 > <currentEnemy>5__2.CurrentArmor)
	IL_533f: ldarg.0
	IL_5340: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_5345: ldarg.0
	IL_5346: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_534b: ldfld int32 InGameEnemy::CurrentArmor
	IL_5350: ble.s IL_53ae

	// 				int currentHP = <currentEnemy>5__2.CurrentHP;
	IL_5352: ldarg.0
	IL_5353: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5358: ldfld int32 InGameEnemy::CurrentHP
	IL_535d: stloc.s 23
	// 				<currentEnemy>5__2.CurrentHP -= <h>5__8 - <currentEnemy>5__2.CurrentArmor;
	IL_535f: ldarg.0
	IL_5360: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5365: dup
	IL_5366: ldfld int32 InGameEnemy::CurrentHP
	IL_536b: ldarg.0
	IL_536c: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_5371: ldarg.0
	IL_5372: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5377: ldfld int32 InGameEnemy::CurrentArmor
	IL_537c: sub
	IL_537d: sub
	IL_537e: stfld int32 InGameEnemy::CurrentHP
	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.ApplyOnHealthChangeSpecials(<currentEnemy>5__2, currentHP));
	IL_5383: ldarg.0
	IL_5384: ldloc.1
	IL_5385: ldloc.1
	IL_5386: ldarg.0
	IL_5387: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_538c: ldloc.s 23
	IL_538e: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::ApplyOnHealthChangeSpecials(class InGameEnemy, int32)
	IL_5393: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_5398: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 67;
	IL_539d: ldarg.0
	IL_539e: ldc.i4.s 67
	IL_53a0: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_53a5: ldc.i4.1
	IL_53a6: ret

	// 		<>1__state = -1;
	IL_53a7: ldarg.0
	IL_53a8: ldc.i4.m1
	IL_53a9: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'

	// 		if (<currentEnemy>5__2.CurrentHP < 0)
	IL_53ae: ldarg.0
	IL_53af: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_53b4: ldfld int32 InGameEnemy::CurrentHP
	IL_53b9: ldc.i4.0
	IL_53ba: bge.s IL_53c8

	// 			<currentEnemy>5__2.CurrentHP = 0;
	IL_53bc: ldarg.0
	IL_53bd: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_53c2: ldc.i4.0
	IL_53c3: stfld int32 InGameEnemy::CurrentHP

	// 		if (<h>5__8 > 0)
	IL_53c8: ldarg.0
	IL_53c9: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_53ce: ldc.i4.0
	IL_53cf: ble IL_54c7

	// 			if ((bool)gamePlayer.TextPrefabs.PlayerDamageOnContact)
	IL_53d4: ldloc.1
	IL_53d5: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_53da: ldfld class AnimatedText TextObjects::PlayerDamageOnContact
	IL_53df: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_53e4: brfalse.s IL_544c

	// 				gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.PlayerDamageOnContact, <dmgSources>5__10, <currentEnemy>5__2.transform.position - new Vector3(0f, <currentEnemy>5__2.Graphics.Height, 0f) + Vector3.up * 0.6f));
	IL_53e6: ldloc.1
	IL_53e7: ldloc.1
	IL_53e8: ldloc.1
	IL_53e9: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_53ee: ldfld class AnimatedText TextObjects::PlayerDamageOnContact
	IL_53f3: ldarg.0
	IL_53f4: ldfld string GamePlayer/'<EnemyTurn>d__173'::'<dmgSources>5__10'
	IL_53f9: ldarg.0
	IL_53fa: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_53ff: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_5404: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_5409: ldc.r4 0.0
	IL_540e: ldarg.0
	IL_540f: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5414: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_5419: callvirt instance float32 EnemyGraphics::get_Height()
	IL_541e: ldc.r4 0.0
	IL_5423: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_5428: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_542d: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_up()
	IL_5432: ldc.r4 0.6
	IL_5437: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Multiply(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_543c: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_5441: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_5446: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_544b: pop

	// 			gamePlayer.StartCoroutine(CardAnimations.Shake(<currentEnemy>5__2.gameObject, 0.3f, 0.02f, 0.3f));
	IL_544c: ldloc.1
	IL_544d: ldarg.0
	IL_544e: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5453: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_5458: ldc.r4 0.3
	IL_545d: ldc.r4 0.02
	IL_5462: ldc.r4 0.3
	IL_5467: call class [netstandard]System.Collections.IEnumerator CardAnimations::Shake(class [UnityEngine.CoreModule]UnityEngine.GameObject, float32, float32, float32)
	IL_546c: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_5471: pop
	// 			<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayEnemyHealthChangeFeedback((<h>5__8 - <currentEnemy>5__2.CurrentArmor > 0) ? (<h>5__8 - <currentEnemy>5__2.CurrentArmor) : 0, positive: false, <currentEnemy>5__2, null));
	IL_5472: ldarg.0
	IL_5473: ldloc.1
	IL_5474: ldloc.1
	IL_5475: ldarg.0
	IL_5476: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_547b: ldarg.0
	IL_547c: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5481: ldfld int32 InGameEnemy::CurrentArmor
	IL_5486: sub
	IL_5487: ldc.i4.0
	IL_5488: bgt.s IL_548d

	IL_548a: ldc.i4.0
	IL_548b: br.s IL_549f

	IL_548d: ldarg.0
	IL_548e: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_5493: ldarg.0
	IL_5494: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5499: ldfld int32 InGameEnemy::CurrentArmor
	IL_549e: sub

	IL_549f: ldc.i4.0
	IL_54a0: ldarg.0
	IL_54a1: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_54a6: ldnull
	IL_54a7: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayEnemyHealthChangeFeedback(int32, bool, class InGameEnemy, class [UnityEngine.ParticleSystemModule]UnityEngine.ParticleSystem)
	IL_54ac: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_54b1: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 			<>1__state = 68;
	IL_54b6: ldarg.0
	IL_54b7: ldc.i4.s 68
	IL_54b9: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 			return true;
	IL_54be: ldc.i4.1
	IL_54bf: ret

	// 		<>1__state = -1;
	IL_54c0: ldarg.0
	IL_54c1: ldc.i4.m1
	IL_54c2: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'

	// 		flag = false;
	IL_54c7: ldc.i4.0
	IL_54c8: stloc.s 21
	// 		if (<currentEnemy>5__2.CurrentHP == 0)
	IL_54ca: ldarg.0
	IL_54cb: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_54d0: ldfld int32 InGameEnemy::CurrentHP
	IL_54d5: brtrue IL_58b3

	// 			if ((bool)gamePlayer.currentProj)
	IL_54da: ldloc.1
	IL_54db: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_54e0: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_54e5: brfalse.s IL_54fc

	// 				gamePlayer.currentProj.GetComponent<Animator>().SetTrigger("Pass");
	IL_54e7: ldloc.1
	IL_54e8: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_54ed: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.GameObject::GetComponent<class [UnityEngine.AnimationModule]UnityEngine.Animator>()
	IL_54f2: ldstr "Pass"
	IL_54f7: callvirt instance void [UnityEngine.AnimationModule]UnityEngine.Animator::SetTrigger(string)

	// 			<>2__current = gamePlayer.StartCoroutine(gamePlayer.ApplyOnDeathSpecials(<currentEnemy>5__2));
	IL_54fc: ldarg.0
	IL_54fd: ldloc.1
	IL_54fe: ldloc.1
	IL_54ff: ldarg.0
	IL_5500: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5505: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::ApplyOnDeathSpecials(class InGameEnemy)
	IL_550a: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_550f: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 			<>1__state = 69;
	IL_5514: ldarg.0
	IL_5515: ldc.i4.s 69
	IL_5517: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 			return true;
	IL_551c: ldc.i4.1
	IL_551d: ret

	// 		<>1__state = -1;
	IL_551e: ldarg.0
	IL_551f: ldc.i4.m1
	IL_5520: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		if ((bool)<currentEnemy>5__2)
	IL_5525: ldarg.0
	IL_5526: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_552b: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_5530: brfalse IL_583a

	// 			if (<currentEnemy>5__2.Model.OnDeathAddedStats != null && <currentEnemy>5__2.Model.OnDeathAddedStats.Length != 0)
	IL_5535: ldarg.0
	IL_5536: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_553b: ldfld class Enemy InGameEnemy::Model
	IL_5540: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
	IL_5545: brfalse IL_567b

	IL_554a: ldarg.0
	IL_554b: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5550: ldfld class Enemy InGameEnemy::Model
	IL_5555: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
	IL_555a: ldlen
	IL_555b: brfalse IL_567b

	// 				for (int num4 = 0; num4 < <currentEnemy>5__2.Model.OnDeathAddedStats.Length; num4++)
	IL_5560: ldc.i4.0
	IL_5561: stloc.s 24
	// 					for (int num5 = 0; num5 < gamePlayer.Stats.Specials.Count; num5++)
	IL_5563: br IL_5662
	// loop start (head: IL_5662)
		IL_5568: ldc.i4.0
		IL_5569: stloc.s 25
		// 						if (gamePlayer.Stats.Specials[num5].Model == <currentEnemy>5__2.Model.OnDeathAddedStats[num4].Stat)
		IL_556b: br IL_5645
		// loop start (head: IL_5645)
			IL_5570: ldloc.1
			IL_5571: ldfld class PlayerStats GamePlayer::Stats
			IL_5576: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_557b: ldloc.s 25
			IL_557d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_5582: ldfld class SpecialStat InGameSpecialStat::Model
			IL_5587: ldarg.0
			IL_5588: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
			IL_558d: ldfld class Enemy InGameEnemy::Model
			IL_5592: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
			IL_5597: ldloc.s 24
			IL_5599: ldelem.ref
			IL_559a: ldfld class SpecialStat SpecialStatEffect::Stat
			IL_559f: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
			IL_55a4: brfalse IL_563f

			// 							gamePlayer.Stats.Specials[num5].ChangeValue(<currentEnemy>5__2.Model.OnDeathAddedStats[num4].Effect);
			IL_55a9: ldloc.1
			IL_55aa: ldfld class PlayerStats GamePlayer::Stats
			IL_55af: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_55b4: ldloc.s 25
			IL_55b6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_55bb: ldarg.0
			IL_55bc: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
			IL_55c1: ldfld class Enemy InGameEnemy::Model
			IL_55c6: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
			IL_55cb: ldloc.s 24
			IL_55cd: ldelem.ref
			IL_55ce: ldfld int32 SpecialStatEffect::Effect
			IL_55d3: callvirt instance void InGameSpecialStat::ChangeValue(int32)
			// 							gamePlayer.StartCoroutine(gamePlayer.PlaySpecialStatChangeFeedback(<currentEnemy>5__2.Model.OnDeathAddedStats[num4].Effect, positive: true, gamePlayer.Stats.Specials[num5], <currentEnemy>5__2.transform.position - Vector3.up * gamePlayer.spaceBetweenXPandStats * (num4 + 1)));
			IL_55d8: ldloc.1
			IL_55d9: ldloc.1
			IL_55da: ldarg.0
			IL_55db: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
			IL_55e0: ldfld class Enemy InGameEnemy::Model
			IL_55e5: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
			IL_55ea: ldloc.s 24
			IL_55ec: ldelem.ref
			IL_55ed: ldfld int32 SpecialStatEffect::Effect
			IL_55f2: ldc.i4.1
			IL_55f3: ldloc.1
			IL_55f4: ldfld class PlayerStats GamePlayer::Stats
			IL_55f9: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_55fe: ldloc.s 25
			IL_5600: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
			IL_5605: ldarg.0
			IL_5606: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
			IL_560b: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
			IL_5610: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
			IL_5615: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_up()
			IL_561a: ldloc.1
			IL_561b: ldfld float32 GamePlayer::spaceBetweenXPandStats
			IL_5620: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Multiply(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
			IL_5625: ldloc.s 24
			IL_5627: ldc.i4.1
			IL_5628: add
			IL_5629: conv.r4
			IL_562a: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Multiply(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
			IL_562f: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
			IL_5634: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlaySpecialStatChangeFeedback(int32, bool, class InGameSpecialStat, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
			IL_5639: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
			IL_563e: pop

			// 					for (int num5 = 0; num5 < gamePlayer.Stats.Specials.Count; num5++)
			IL_563f: ldloc.s 25
			IL_5641: ldc.i4.1
			IL_5642: add
			IL_5643: stloc.s 25

			// 					for (int num5 = 0; num5 < gamePlayer.Stats.Specials.Count; num5++)
			IL_5645: ldloc.s 25
			IL_5647: ldloc.1
			IL_5648: ldfld class PlayerStats GamePlayer::Stats
			IL_564d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
			IL_5652: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
			IL_5657: blt IL_5570
		// end loop

		// 				for (int num4 = 0; num4 < <currentEnemy>5__2.Model.OnDeathAddedStats.Length; num4++)
		IL_565c: ldloc.s 24
		IL_565e: ldc.i4.1
		IL_565f: add
		IL_5660: stloc.s 24

		// 				for (int num4 = 0; num4 < <currentEnemy>5__2.Model.OnDeathAddedStats.Length; num4++)
		IL_5662: ldloc.s 24
		IL_5664: ldarg.0
		IL_5665: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
		IL_566a: ldfld class Enemy InGameEnemy::Model
		IL_566f: ldfld class SpecialStatEffect[] Enemy::OnDeathAddedStats
		IL_5674: ldlen
		IL_5675: conv.i4
		IL_5676: blt IL_5568
	// end loop

	// 			<currentEnemy>5__2.OnDeathHiddenVarEffects();
	IL_567b: ldarg.0
	IL_567c: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5681: callvirt instance void InGameEnemy::OnDeathHiddenVarEffects()
	// 			<currentEnemy>5__2.OnDeathAchievementUnlocks();
	IL_5686: ldarg.0
	IL_5687: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_568c: callvirt instance void InGameEnemy::OnDeathAchievementUnlocks()
	// 			if (!<currentEnemy>5__2.HasGivenXP && gamePlayer.EnemiesGiveXP)
	IL_5691: ldarg.0
	IL_5692: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5697: ldfld bool InGameEnemy::HasGivenXP
	IL_569c: brtrue IL_5777

	IL_56a1: ldloc.1
	IL_56a2: ldfld bool GamePlayer::EnemiesGiveXP
	IL_56a7: brfalse IL_5777

	// 				<currentEnemy>5__2.HasGivenXP = true;
	IL_56ac: ldarg.0
	IL_56ad: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_56b2: ldc.i4.1
	IL_56b3: stfld bool InGameEnemy::HasGivenXP
	// 				if (gamePlayer.CurrentRoom.CurrentEnemies.Count == 1 || gamePlayer.WillLevelUp(<currentEnemy>5__2.Model.ExperienceGained))
	IL_56b8: ldloc.1
	IL_56b9: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_56be: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_56c3: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_56c8: ldc.i4.1
	IL_56c9: beq.s IL_56e3

	IL_56cb: ldloc.1
	IL_56cc: ldarg.0
	IL_56cd: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_56d2: ldfld class Enemy InGameEnemy::Model
	IL_56d7: ldfld int32 Enemy::ExperienceGained
	IL_56dc: call instance bool GamePlayer::WillLevelUp(int32)
	IL_56e1: brfalse.s IL_574a

	// 					<currentEnemy>5__2.Graphics.StartCoroutine(<currentEnemy>5__2.Graphics.Die(gore: true));
	IL_56e3: ldarg.0
	IL_56e4: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_56e9: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_56ee: ldarg.0
	IL_56ef: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_56f4: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_56f9: ldc.i4.1
	IL_56fa: callvirt instance class [netstandard]System.Collections.IEnumerator EnemyGraphics::Die(bool)
	IL_56ff: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_5704: pop
	// 					<>2__current = gamePlayer.StartCoroutine(gamePlayer.GetXP(<currentEnemy>5__2.Model.ExperienceGained, <currentEnemy>5__2.transform.position));
	IL_5705: ldarg.0
	IL_5706: ldloc.1
	IL_5707: ldloc.1
	IL_5708: ldarg.0
	IL_5709: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_570e: ldfld class Enemy InGameEnemy::Model
	IL_5713: ldfld int32 Enemy::ExperienceGained
	IL_5718: ldarg.0
	IL_5719: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_571e: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_5723: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_5728: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::GetXP(int32, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_572d: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_5732: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 					<>1__state = 70;
	IL_5737: ldarg.0
	IL_5738: ldc.i4.s 70
	IL_573a: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 					return true;
	IL_573f: ldc.i4.1
	IL_5740: ret

	// 		<>1__state = -1;
	IL_5741: ldarg.0
	IL_5742: ldc.i4.m1
	IL_5743: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		goto IL_5777;
	IL_5748: br.s IL_5777

	// 				gamePlayer.StartCoroutine(gamePlayer.GetXP(<currentEnemy>5__2.Model.ExperienceGained, <currentEnemy>5__2.transform.position));
	IL_574a: ldloc.1
	IL_574b: ldloc.1
	IL_574c: ldarg.0
	IL_574d: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5752: ldfld class Enemy InGameEnemy::Model
	IL_5757: ldfld int32 Enemy::ExperienceGained
	IL_575c: ldarg.0
	IL_575d: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5762: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_5767: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_576c: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::GetXP(int32, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_5771: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_5776: pop

	// 		if (!<currentEnemy>5__2.HasGivenGold)
	IL_5777: ldarg.0
	IL_5778: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_577d: ldfld bool InGameEnemy::HasGivenGold
	IL_5782: brtrue IL_583a

	// 			<currentEnemy>5__2.HasGivenGold = true;
	IL_5787: ldarg.0
	IL_5788: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_578d: ldc.i4.1
	IL_578e: stfld bool InGameEnemy::HasGivenGold
	// 			if (gamePlayer.CurrentRoom.CurrentEnemies.Count == 1)
	IL_5793: ldloc.1
	IL_5794: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_5799: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_579e: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_57a3: ldc.i4.1
	IL_57a4: bne.un.s IL_580d

	// 				<currentEnemy>5__2.Graphics.StartCoroutine(<currentEnemy>5__2.Graphics.Die(gore: true));
	IL_57a6: ldarg.0
	IL_57a7: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_57ac: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_57b1: ldarg.0
	IL_57b2: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_57b7: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_57bc: ldc.i4.1
	IL_57bd: callvirt instance class [netstandard]System.Collections.IEnumerator EnemyGraphics::Die(bool)
	IL_57c2: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_57c7: pop
	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.GetGold(<currentEnemy>5__2.Model.GoldAmt, <currentEnemy>5__2.transform.position));
	IL_57c8: ldarg.0
	IL_57c9: ldloc.1
	IL_57ca: ldloc.1
	IL_57cb: ldarg.0
	IL_57cc: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_57d1: ldfld class Enemy InGameEnemy::Model
	IL_57d6: callvirt instance int32 Enemy::get_GoldAmt()
	IL_57db: ldarg.0
	IL_57dc: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_57e1: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_57e6: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_57eb: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::GetGold(int32, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_57f0: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_57f5: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 71;
	IL_57fa: ldarg.0
	IL_57fb: ldc.i4.s 71
	IL_57fd: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_5802: ldc.i4.1
	IL_5803: ret

	// 		<>1__state = -1;
	IL_5804: ldarg.0
	IL_5805: ldc.i4.m1
	IL_5806: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		goto IL_583a;
	IL_580b: br.s IL_583a

	// 			gamePlayer.StartCoroutine(gamePlayer.GetGold(<currentEnemy>5__2.Model.GoldAmt, <currentEnemy>5__2.transform.position));
	IL_580d: ldloc.1
	IL_580e: ldloc.1
	IL_580f: ldarg.0
	IL_5810: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5815: ldfld class Enemy InGameEnemy::Model
	IL_581a: callvirt instance int32 Enemy::get_GoldAmt()
	IL_581f: ldarg.0
	IL_5820: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5825: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_582a: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_582f: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::GetGold(int32, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_5834: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_5839: pop

	// 		flag = true;
	IL_583a: ldc.i4.1
	IL_583b: stloc.s 21
	// 		gamePlayer.CurrentRoom.CurrentEnemies.Remove(<currentEnemy>5__2);
	IL_583d: ldloc.1
	IL_583e: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_5843: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_5848: ldarg.0
	IL_5849: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_584e: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Remove(!0)
	IL_5853: pop
	// 		if ((bool)<currentEnemy>5__2)
	IL_5854: ldarg.0
	IL_5855: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_585a: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_585f: brfalse.s IL_587d

	// 			<currentEnemy>5__2.Killed = true;
	IL_5861: ldarg.0
	IL_5862: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5867: ldc.i4.1
	IL_5868: callvirt instance void InGameEnemy::set_Killed(bool)
	// 			Object.Destroy(<currentEnemy>5__2.gameObject);
	IL_586d: ldarg.0
	IL_586e: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5873: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_5878: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

	// 		gamePlayer.enemiesKilled++;
	IL_587d: ldloc.1
	IL_587e: ldloc.1
	IL_587f: ldfld int32 GamePlayer::enemiesKilled
	IL_5884: ldc.i4.1
	IL_5885: add
	IL_5886: stfld int32 GamePlayer::enemiesKilled
	// 		gamePlayer.UpdateEnemySupports();
	IL_588b: ldloc.1
	IL_588c: call instance void GamePlayer::UpdateEnemySupports()
	// 		if ((bool)gamePlayer.currentProj)
	IL_5891: ldloc.1
	IL_5892: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_5897: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_589c: brfalse.s IL_58b3

	// 			gamePlayer.currentProj.GetComponent<Animator>().SetTrigger("Pass");
	IL_589e: ldloc.1
	IL_589f: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::currentProj
	IL_58a4: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.GameObject::GetComponent<class [UnityEngine.AnimationModule]UnityEngine.Animator>()
	IL_58a9: ldstr "Pass"
	IL_58ae: callvirt instance void [UnityEngine.AnimationModule]UnityEngine.Animator::SetTrigger(string)

	// 		if (flag)
	IL_58b3: ldloc.s 21
	IL_58b5: brfalse IL_5995

	// 			<y>5__9 = 0;
	IL_58ba: ldarg.0
	IL_58bb: ldc.i4.0
	IL_58bc: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	// 			goto IL_597a;
	IL_58c1: br IL_597a

	// 			if (<y>5__9 == gamePlayer.CurrentRoom.CurrentEnemies.Count - 1)
	IL_58c6: ldarg.0
	IL_58c7: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_58cc: ldloc.1
	IL_58cd: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_58d2: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_58d7: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_58dc: ldc.i4.1
	IL_58dd: sub
	IL_58de: bne.un.s IL_5931

	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.CurrentRoom.CurrentEnemies[<y>5__9].gameObject, gamePlayer.CalculateEnemyPos(<y>5__9), gamePlayer.CardTravellingTime));
	IL_58e0: ldarg.0
	IL_58e1: ldloc.1
	IL_58e2: ldloc.1
	IL_58e3: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_58e8: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_58ed: ldarg.0
	IL_58ee: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_58f3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_58f8: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_58fd: ldloc.1
	IL_58fe: ldarg.0
	IL_58ff: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_5904: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_5909: ldloc.1
	IL_590a: ldfld float32 GamePlayer::CardTravellingTime
	IL_590f: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_5914: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_5919: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 72;
	IL_591e: ldarg.0
	IL_591f: ldc.i4.s 72
	IL_5921: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_5926: ldc.i4.1
	IL_5927: ret

	// 		<>1__state = -1;
	IL_5928: ldarg.0
	IL_5929: ldc.i4.m1
	IL_592a: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		goto IL_596a;
	IL_592f: br.s IL_596a

	// 			gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.CurrentRoom.CurrentEnemies[<y>5__9].gameObject, gamePlayer.CalculateEnemyPos(<y>5__9), gamePlayer.CardTravellingTime));
	IL_5931: ldloc.1
	IL_5932: ldloc.1
	IL_5933: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_5938: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_593d: ldarg.0
	IL_593e: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_5943: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Item(int32)
	IL_5948: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_594d: ldloc.1
	IL_594e: ldarg.0
	IL_594f: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_5954: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_5959: ldloc.1
	IL_595a: ldfld float32 GamePlayer::CardTravellingTime
	IL_595f: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_5964: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_5969: pop

	// 		<y>5__9++;
	IL_596a: ldarg.0
	IL_596b: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_5970: stloc.3
	// 		if (<y>5__9 < gamePlayer.CurrentRoom.CurrentEnemies.Count)
	IL_5971: ldarg.0
	IL_5972: ldloc.3
	IL_5973: ldc.i4.1
	IL_5974: add
	IL_5975: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'

	IL_597a: ldarg.0
	IL_597b: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_5980: ldloc.1
	IL_5981: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_5986: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_598b: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_5990: blt IL_58c6

	// 		<dmgSources>5__10 = null;
	IL_5995: ldarg.0
	IL_5996: ldnull
	IL_5997: stfld string GamePlayer/'<EnemyTurn>d__173'::'<dmgSources>5__10'

	// 		if (!<currentEnemy>5__2)
	IL_599c: ldarg.0
	IL_599d: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_59a2: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_59a7: brtrue IL_5a82

	// 			for (int num33 = gamePlayer.CurrentSelfEffects.Count - 1; num33 >= 0; num33--)
	IL_59ac: ldloc.1
	IL_59ad: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_59b2: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_59b7: ldc.i4.1
	IL_59b8: sub
	IL_59b9: stloc.s 26
	// 				if (gamePlayer.CurrentSelfEffects[num33].DurationType != SelfEffectDurationTypes.Turns && gamePlayer.CurrentSelfEffects[num33].Duration == 0)
	IL_59bb: br IL_5a75
	// loop start (head: IL_5a75)
		IL_59c0: ldloc.1
		IL_59c1: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_59c6: ldloc.s 26
		IL_59c8: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_59cd: ldfld valuetype SelfEffectDurationTypes SelfEffect::DurationType
		IL_59d2: brfalse IL_5a6f

		IL_59d7: ldloc.1
		IL_59d8: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_59dd: ldloc.s 26
		IL_59df: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_59e4: ldfld int32 SelfEffect::Duration
		IL_59e9: brtrue IL_5a6f

		// 					if ((bool)gamePlayer.CurrentSelfEffects[num33].AssociatedFeedback)
		IL_59ee: ldloc.1
		IL_59ef: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_59f4: ldloc.s 26
		IL_59f6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_59fb: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_5a00: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_5a05: brfalse.s IL_5a62

		// 						Debug.Log(gamePlayer.CurrentSelfEffects[num33].EffectName + " - Removing during enemy turn because duration is 0");
		IL_5a07: ldloc.1
		IL_5a08: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5a0d: ldloc.s 26
		IL_5a0f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5a14: ldfld string SelfEffect::EffectName
		IL_5a19: ldstr " - Removing during enemy turn because duration is 0"
		IL_5a1e: call string [netstandard]System.String::Concat(string, string)
		IL_5a23: call void [UnityEngine.CoreModule]UnityEngine.Debug::Log(object)
		// 						gamePlayer.CurrentEffectVisuals.Remove(gamePlayer.CurrentSelfEffects[num33].AssociatedFeedback);
		IL_5a28: ldloc.1
		IL_5a29: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
		IL_5a2e: ldloc.1
		IL_5a2f: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5a34: ldloc.s 26
		IL_5a36: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5a3b: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_5a40: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Remove(!0)
		IL_5a45: pop
		// 						Object.Destroy(gamePlayer.CurrentSelfEffects[num33].AssociatedFeedback.gameObject);
		IL_5a46: ldloc.1
		IL_5a47: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5a4c: ldloc.s 26
		IL_5a4e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5a53: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_5a58: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
		IL_5a5d: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

		// 					gamePlayer.CurrentSelfEffects.RemoveAt(num33);
		IL_5a62: ldloc.1
		IL_5a63: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5a68: ldloc.s 26
		IL_5a6a: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::RemoveAt(int32)

		// 			for (int num33 = gamePlayer.CurrentSelfEffects.Count - 1; num33 >= 0; num33--)
		IL_5a6f: ldloc.s 26
		IL_5a71: ldc.i4.1
		IL_5a72: sub
		IL_5a73: stloc.s 26

		// 			for (int num33 = gamePlayer.CurrentSelfEffects.Count - 1; num33 >= 0; num33--)
		IL_5a75: ldloc.s 26
		IL_5a77: ldc.i4.0
		IL_5a78: bge IL_59c0
	// end loop

	// 			if (<currentEnemy>5__2.CurrentHP != 0)
	IL_5a7d: br IL_9280

	IL_5a82: ldarg.0
	IL_5a83: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5a88: ldfld int32 InGameEnemy::CurrentHP
	IL_5a8d: brtrue IL_5b68

	// 			for (int num34 = gamePlayer.CurrentSelfEffects.Count - 1; num34 >= 0; num34--)
	IL_5a92: ldloc.1
	IL_5a93: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_5a98: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_5a9d: ldc.i4.1
	IL_5a9e: sub
	IL_5a9f: stloc.s 27
	// 				if (gamePlayer.CurrentSelfEffects[num34].DurationType != SelfEffectDurationTypes.Turns && gamePlayer.CurrentSelfEffects[num34].Duration == 0)
	IL_5aa1: br IL_5b5b
	// loop start (head: IL_5b5b)
		IL_5aa6: ldloc.1
		IL_5aa7: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5aac: ldloc.s 27
		IL_5aae: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5ab3: ldfld valuetype SelfEffectDurationTypes SelfEffect::DurationType
		IL_5ab8: brfalse IL_5b55

		IL_5abd: ldloc.1
		IL_5abe: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5ac3: ldloc.s 27
		IL_5ac5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5aca: ldfld int32 SelfEffect::Duration
		IL_5acf: brtrue IL_5b55

		// 					if ((bool)gamePlayer.CurrentSelfEffects[num34].AssociatedFeedback)
		IL_5ad4: ldloc.1
		IL_5ad5: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5ada: ldloc.s 27
		IL_5adc: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5ae1: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_5ae6: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_5aeb: brfalse.s IL_5b48

		// 						Debug.Log(gamePlayer.CurrentSelfEffects[num34].EffectName + " - Removing during enemy turn because duration is 0");
		IL_5aed: ldloc.1
		IL_5aee: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5af3: ldloc.s 27
		IL_5af5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5afa: ldfld string SelfEffect::EffectName
		IL_5aff: ldstr " - Removing during enemy turn because duration is 0"
		IL_5b04: call string [netstandard]System.String::Concat(string, string)
		IL_5b09: call void [UnityEngine.CoreModule]UnityEngine.Debug::Log(object)
		// 						gamePlayer.CurrentEffectVisuals.Remove(gamePlayer.CurrentSelfEffects[num34].AssociatedFeedback);
		IL_5b0e: ldloc.1
		IL_5b0f: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
		IL_5b14: ldloc.1
		IL_5b15: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5b1a: ldloc.s 27
		IL_5b1c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5b21: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_5b26: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Remove(!0)
		IL_5b2b: pop
		// 						Object.Destroy(gamePlayer.CurrentSelfEffects[num34].AssociatedFeedback.gameObject);
		IL_5b2c: ldloc.1
		IL_5b2d: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5b32: ldloc.s 27
		IL_5b34: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5b39: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_5b3e: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
		IL_5b43: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

		// 					gamePlayer.CurrentSelfEffects.RemoveAt(num34);
		IL_5b48: ldloc.1
		IL_5b49: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5b4e: ldloc.s 27
		IL_5b50: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::RemoveAt(int32)

		// 			for (int num34 = gamePlayer.CurrentSelfEffects.Count - 1; num34 >= 0; num34--)
		IL_5b55: ldloc.s 27
		IL_5b57: ldc.i4.1
		IL_5b58: sub
		IL_5b59: stloc.s 27

		// 			for (int num34 = gamePlayer.CurrentSelfEffects.Count - 1; num34 >= 0; num34--)
		IL_5b5b: ldloc.s 27
		IL_5b5d: ldc.i4.0
		IL_5b5e: bge IL_5aa6
	// end loop

	// 		goto IL_9280;
	IL_5b63: br IL_9280

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.ActivateOnHealthChangeSpecials(<currentEnemy>5__2, isAttacking: true));
	IL_5b68: ldarg.0
	IL_5b69: ldloc.1
	IL_5b6a: ldloc.1
	IL_5b6b: ldarg.0
	IL_5b6c: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5b71: ldc.i4.1
	IL_5b72: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::ActivateOnHealthChangeSpecials(class InGameEnemy, bool)
	IL_5b77: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_5b7c: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 73;
	IL_5b81: ldarg.0
	IL_5b82: ldc.i4.s 73
	IL_5b84: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_5b89: ldc.i4.1
	IL_5b8a: ret

	// 		<>1__state = -1;
	IL_5b8b: ldarg.0
	IL_5b8c: ldc.i4.m1
	IL_5b8d: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		if (!<currentEnemy>5__2)
	IL_5b92: ldarg.0
	IL_5b93: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5b98: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_5b9d: brtrue IL_5c78

	// 			for (int num7 = gamePlayer.CurrentSelfEffects.Count - 1; num7 >= 0; num7--)
	IL_5ba2: ldloc.1
	IL_5ba3: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_5ba8: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_5bad: ldc.i4.1
	IL_5bae: sub
	IL_5baf: stloc.s 28
	// 				if (gamePlayer.CurrentSelfEffects[num7].DurationType != SelfEffectDurationTypes.Turns && gamePlayer.CurrentSelfEffects[num7].Duration == 0)
	IL_5bb1: br IL_5c6b
	// loop start (head: IL_5c6b)
		IL_5bb6: ldloc.1
		IL_5bb7: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5bbc: ldloc.s 28
		IL_5bbe: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5bc3: ldfld valuetype SelfEffectDurationTypes SelfEffect::DurationType
		IL_5bc8: brfalse IL_5c65

		IL_5bcd: ldloc.1
		IL_5bce: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5bd3: ldloc.s 28
		IL_5bd5: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5bda: ldfld int32 SelfEffect::Duration
		IL_5bdf: brtrue IL_5c65

		// 					if ((bool)gamePlayer.CurrentSelfEffects[num7].AssociatedFeedback)
		IL_5be4: ldloc.1
		IL_5be5: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5bea: ldloc.s 28
		IL_5bec: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5bf1: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_5bf6: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_5bfb: brfalse.s IL_5c58

		// 						Debug.Log(gamePlayer.CurrentSelfEffects[num7].EffectName + " - Removing during enemy turn because duration is 0");
		IL_5bfd: ldloc.1
		IL_5bfe: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5c03: ldloc.s 28
		IL_5c05: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5c0a: ldfld string SelfEffect::EffectName
		IL_5c0f: ldstr " - Removing during enemy turn because duration is 0"
		IL_5c14: call string [netstandard]System.String::Concat(string, string)
		IL_5c19: call void [UnityEngine.CoreModule]UnityEngine.Debug::Log(object)
		// 						gamePlayer.CurrentEffectVisuals.Remove(gamePlayer.CurrentSelfEffects[num7].AssociatedFeedback);
		IL_5c1e: ldloc.1
		IL_5c1f: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
		IL_5c24: ldloc.1
		IL_5c25: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5c2a: ldloc.s 28
		IL_5c2c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5c31: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_5c36: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Remove(!0)
		IL_5c3b: pop
		// 						Object.Destroy(gamePlayer.CurrentSelfEffects[num7].AssociatedFeedback.gameObject);
		IL_5c3c: ldloc.1
		IL_5c3d: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5c42: ldloc.s 28
		IL_5c44: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5c49: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_5c4e: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
		IL_5c53: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

		// 					gamePlayer.CurrentSelfEffects.RemoveAt(num7);
		IL_5c58: ldloc.1
		IL_5c59: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5c5e: ldloc.s 28
		IL_5c60: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::RemoveAt(int32)

		// 			for (int num7 = gamePlayer.CurrentSelfEffects.Count - 1; num7 >= 0; num7--)
		IL_5c65: ldloc.s 28
		IL_5c67: ldc.i4.1
		IL_5c68: sub
		IL_5c69: stloc.s 28

		// 			for (int num7 = gamePlayer.CurrentSelfEffects.Count - 1; num7 >= 0; num7--)
		IL_5c6b: ldloc.s 28
		IL_5c6d: ldc.i4.0
		IL_5c6e: bge IL_5bb6
	// end loop

	// 		else if (<currentEnemy>5__2.CurrentHP == 0)
	IL_5c73: br IL_9280

	IL_5c78: ldarg.0
	IL_5c79: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5c7e: ldfld int32 InGameEnemy::CurrentHP
	IL_5c83: brtrue IL_5d5e

	// 			for (int num8 = gamePlayer.CurrentSelfEffects.Count - 1; num8 >= 0; num8--)
	IL_5c88: ldloc.1
	IL_5c89: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_5c8e: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_5c93: ldc.i4.1
	IL_5c94: sub
	IL_5c95: stloc.s 29
	// 				if (gamePlayer.CurrentSelfEffects[num8].DurationType != SelfEffectDurationTypes.Turns && gamePlayer.CurrentSelfEffects[num8].Duration == 0)
	IL_5c97: br IL_5d51
	// loop start (head: IL_5d51)
		IL_5c9c: ldloc.1
		IL_5c9d: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5ca2: ldloc.s 29
		IL_5ca4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5ca9: ldfld valuetype SelfEffectDurationTypes SelfEffect::DurationType
		IL_5cae: brfalse IL_5d4b

		IL_5cb3: ldloc.1
		IL_5cb4: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5cb9: ldloc.s 29
		IL_5cbb: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5cc0: ldfld int32 SelfEffect::Duration
		IL_5cc5: brtrue IL_5d4b

		// 					if ((bool)gamePlayer.CurrentSelfEffects[num8].AssociatedFeedback)
		IL_5cca: ldloc.1
		IL_5ccb: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5cd0: ldloc.s 29
		IL_5cd2: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5cd7: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_5cdc: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_5ce1: brfalse.s IL_5d3e

		// 						Debug.Log(gamePlayer.CurrentSelfEffects[num8].EffectName + " - Removing during enemy turn because duration is 0");
		IL_5ce3: ldloc.1
		IL_5ce4: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5ce9: ldloc.s 29
		IL_5ceb: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5cf0: ldfld string SelfEffect::EffectName
		IL_5cf5: ldstr " - Removing during enemy turn because duration is 0"
		IL_5cfa: call string [netstandard]System.String::Concat(string, string)
		IL_5cff: call void [UnityEngine.CoreModule]UnityEngine.Debug::Log(object)
		// 						gamePlayer.CurrentEffectVisuals.Remove(gamePlayer.CurrentSelfEffects[num8].AssociatedFeedback);
		IL_5d04: ldloc.1
		IL_5d05: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
		IL_5d0a: ldloc.1
		IL_5d0b: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5d10: ldloc.s 29
		IL_5d12: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5d17: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_5d1c: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Remove(!0)
		IL_5d21: pop
		// 						Object.Destroy(gamePlayer.CurrentSelfEffects[num8].AssociatedFeedback.gameObject);
		IL_5d22: ldloc.1
		IL_5d23: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5d28: ldloc.s 29
		IL_5d2a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5d2f: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_5d34: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
		IL_5d39: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

		// 					gamePlayer.CurrentSelfEffects.RemoveAt(num8);
		IL_5d3e: ldloc.1
		IL_5d3f: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5d44: ldloc.s 29
		IL_5d46: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::RemoveAt(int32)

		// 			for (int num8 = gamePlayer.CurrentSelfEffects.Count - 1; num8 >= 0; num8--)
		IL_5d4b: ldloc.s 29
		IL_5d4d: ldc.i4.1
		IL_5d4e: sub
		IL_5d4f: stloc.s 29

		// 			for (int num8 = gamePlayer.CurrentSelfEffects.Count - 1; num8 >= 0; num8--)
		IL_5d51: ldloc.s 29
		IL_5d53: ldc.i4.0
		IL_5d54: bge IL_5c9c
	// end loop

	// 			if (!gamePlayer.CurrentRoom.DynamicHiddenEnemies.Contains(<currentEnemy>5__2))
	IL_5d59: br IL_9280

	IL_5d5e: ldloc.1
	IL_5d5f: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_5d64: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::DynamicHiddenEnemies
	IL_5d69: ldarg.0
	IL_5d6a: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5d6f: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Contains(!0)
	IL_5d74: brfalse IL_5e4f

	// 			for (int num9 = gamePlayer.CurrentSelfEffects.Count - 1; num9 >= 0; num9--)
	IL_5d79: ldloc.1
	IL_5d7a: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_5d7f: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_5d84: ldc.i4.1
	IL_5d85: sub
	IL_5d86: stloc.s 30
	// 				if (gamePlayer.CurrentSelfEffects[num9].DurationType != SelfEffectDurationTypes.Turns && gamePlayer.CurrentSelfEffects[num9].Duration == 0)
	IL_5d88: br IL_5e42
	// loop start (head: IL_5e42)
		IL_5d8d: ldloc.1
		IL_5d8e: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5d93: ldloc.s 30
		IL_5d95: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5d9a: ldfld valuetype SelfEffectDurationTypes SelfEffect::DurationType
		IL_5d9f: brfalse IL_5e3c

		IL_5da4: ldloc.1
		IL_5da5: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5daa: ldloc.s 30
		IL_5dac: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5db1: ldfld int32 SelfEffect::Duration
		IL_5db6: brtrue IL_5e3c

		// 					if ((bool)gamePlayer.CurrentSelfEffects[num9].AssociatedFeedback)
		IL_5dbb: ldloc.1
		IL_5dbc: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5dc1: ldloc.s 30
		IL_5dc3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5dc8: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_5dcd: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_5dd2: brfalse.s IL_5e2f

		// 						Debug.Log(gamePlayer.CurrentSelfEffects[num9].EffectName + " - Removing during enemy turn because duration is 0");
		IL_5dd4: ldloc.1
		IL_5dd5: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5dda: ldloc.s 30
		IL_5ddc: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5de1: ldfld string SelfEffect::EffectName
		IL_5de6: ldstr " - Removing during enemy turn because duration is 0"
		IL_5deb: call string [netstandard]System.String::Concat(string, string)
		IL_5df0: call void [UnityEngine.CoreModule]UnityEngine.Debug::Log(object)
		// 						gamePlayer.CurrentEffectVisuals.Remove(gamePlayer.CurrentSelfEffects[num9].AssociatedFeedback);
		IL_5df5: ldloc.1
		IL_5df6: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
		IL_5dfb: ldloc.1
		IL_5dfc: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5e01: ldloc.s 30
		IL_5e03: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5e08: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_5e0d: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Remove(!0)
		IL_5e12: pop
		// 						Object.Destroy(gamePlayer.CurrentSelfEffects[num9].AssociatedFeedback.gameObject);
		IL_5e13: ldloc.1
		IL_5e14: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5e19: ldloc.s 30
		IL_5e1b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5e20: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_5e25: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
		IL_5e2a: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

		// 					gamePlayer.CurrentSelfEffects.RemoveAt(num9);
		IL_5e2f: ldloc.1
		IL_5e30: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5e35: ldloc.s 30
		IL_5e37: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::RemoveAt(int32)

		// 			for (int num9 = gamePlayer.CurrentSelfEffects.Count - 1; num9 >= 0; num9--)
		IL_5e3c: ldloc.s 30
		IL_5e3e: ldc.i4.1
		IL_5e3f: sub
		IL_5e40: stloc.s 30

		// 			for (int num9 = gamePlayer.CurrentSelfEffects.Count - 1; num9 >= 0; num9--)
		IL_5e42: ldloc.s 30
		IL_5e44: ldc.i4.0
		IL_5e45: bge IL_5d8d
	// end loop

	// 		goto IL_9280;
	IL_5e4a: br IL_9280

	// 				if (<currentEnemy>5__2.Stunned > 0)
	IL_5e4f: ldarg.0
	IL_5e50: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5e55: ldfld int32 InGameEnemy::Stunned
	IL_5e5a: ldc.i4.0
	IL_5e5b: ble IL_6074

	// 					if ((bool)gamePlayer.TextPrefabs.EnemyStunned && !<currentEnemy>5__2.DisplayingMessage("Stunned!"))
	IL_5e60: ldloc.1
	IL_5e61: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_5e66: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_5e6b: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_5e70: brfalse IL_5f26

	IL_5e75: ldarg.0
	IL_5e76: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5e7b: ldstr "Stunned!"
	IL_5e80: callvirt instance bool InGameEnemy::DisplayingMessage(string)
	IL_5e85: brtrue IL_5f26

	// 						gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Stunned!", <currentEnemy>5__2.transform.position - new Vector3(0f, <currentEnemy>5__2.Graphics.Height / 1.5f + gamePlayer.effectsTextYOffset * (float)<currentEnemy>5__2.DisplayedMessages, 0f)));
	IL_5e8a: ldloc.1
	IL_5e8b: ldloc.1
	IL_5e8c: ldloc.1
	IL_5e8d: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_5e92: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_5e97: ldstr "Stunned!"
	IL_5e9c: ldarg.0
	IL_5e9d: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5ea2: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_5ea7: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_5eac: ldc.r4 0.0
	IL_5eb1: ldarg.0
	IL_5eb2: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5eb7: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_5ebc: callvirt instance float32 EnemyGraphics::get_Height()
	IL_5ec1: ldc.r4 1.5
	IL_5ec6: div
	IL_5ec7: ldloc.1
	IL_5ec8: ldfld float32 GamePlayer::effectsTextYOffset
	IL_5ecd: ldarg.0
	IL_5ece: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5ed3: callvirt instance int32 InGameEnemy::get_DisplayedMessages()
	IL_5ed8: conv.r4
	IL_5ed9: mul
	IL_5eda: add
	IL_5edb: ldc.r4 0.0
	IL_5ee0: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_5ee5: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_5eea: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_5eef: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_5ef4: pop
	// 						<currentEnemy>5__2.DisplayMessage("Stunned!");
	IL_5ef5: ldarg.0
	IL_5ef6: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5efb: ldstr "Stunned!"
	IL_5f00: callvirt instance void InGameEnemy::DisplayMessage(string)
	// 						<>2__current = new WaitForSeconds(0.3f);
	IL_5f05: ldarg.0
	IL_5f06: ldc.r4 0.3
	IL_5f0b: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_5f10: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 						<>1__state = 74;
	IL_5f15: ldarg.0
	IL_5f16: ldc.i4.s 74
	IL_5f18: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 						return true;
	IL_5f1d: ldc.i4.1
	IL_5f1e: ret

	// 		<>1__state = -1;
	IL_5f1f: ldarg.0
	IL_5f20: ldc.i4.m1
	IL_5f21: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'

	// 		<currentEnemy>5__2.Graphics.attacking = false;
	IL_5f26: ldarg.0
	IL_5f27: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5f2c: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_5f31: ldc.i4.0
	IL_5f32: stfld bool EnemyGraphics::attacking
	// 		if (!gamePlayer.CurrentRoom.DynamicHiddenEnemies.Contains(<currentEnemy>5__2))
	IL_5f37: ldloc.1
	IL_5f38: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_5f3d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::DynamicHiddenEnemies
	IL_5f42: ldarg.0
	IL_5f43: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5f48: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Contains(!0)
	IL_5f4d: brtrue.s IL_5f9e

	// 			<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(<currentEnemy>5__2.gameObject, gamePlayer.CalculateEnemyPos(gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(<currentEnemy>5__2)), gamePlayer.CardTravellingTime));
	IL_5f4f: ldarg.0
	IL_5f50: ldloc.1
	IL_5f51: ldarg.0
	IL_5f52: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5f57: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_5f5c: ldloc.1
	IL_5f5d: ldloc.1
	IL_5f5e: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_5f63: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_5f68: ldarg.0
	IL_5f69: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_5f6e: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_5f73: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_5f78: ldloc.1
	IL_5f79: ldfld float32 GamePlayer::CardTravellingTime
	IL_5f7e: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_5f83: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_5f88: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 			<>1__state = 75;
	IL_5f8d: ldarg.0
	IL_5f8e: ldc.i4.s 75
	IL_5f90: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 			return true;
	IL_5f95: ldc.i4.1
	IL_5f96: ret

	// 		<>1__state = -1;
	IL_5f97: ldarg.0
	IL_5f98: ldc.i4.m1
	IL_5f99: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'

	// 		for (int num13 = gamePlayer.CurrentSelfEffects.Count - 1; num13 >= 0; num13--)
	IL_5f9e: ldloc.1
	IL_5f9f: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_5fa4: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_5fa9: ldc.i4.1
	IL_5faa: sub
	IL_5fab: stloc.s 31
	// 			if (gamePlayer.CurrentSelfEffects[num13].DurationType != SelfEffectDurationTypes.Turns && gamePlayer.CurrentSelfEffects[num13].Duration == 0)
	IL_5fad: br IL_6067
	// loop start (head: IL_6067)
		IL_5fb2: ldloc.1
		IL_5fb3: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5fb8: ldloc.s 31
		IL_5fba: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5fbf: ldfld valuetype SelfEffectDurationTypes SelfEffect::DurationType
		IL_5fc4: brfalse IL_6061

		IL_5fc9: ldloc.1
		IL_5fca: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5fcf: ldloc.s 31
		IL_5fd1: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5fd6: ldfld int32 SelfEffect::Duration
		IL_5fdb: brtrue IL_6061

		// 				if ((bool)gamePlayer.CurrentSelfEffects[num13].AssociatedFeedback)
		IL_5fe0: ldloc.1
		IL_5fe1: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5fe6: ldloc.s 31
		IL_5fe8: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_5fed: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_5ff2: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_5ff7: brfalse.s IL_6054

		// 					Debug.Log(gamePlayer.CurrentSelfEffects[num13].EffectName + " - Removing during enemy turn because duration is 0");
		IL_5ff9: ldloc.1
		IL_5ffa: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_5fff: ldloc.s 31
		IL_6001: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_6006: ldfld string SelfEffect::EffectName
		IL_600b: ldstr " - Removing during enemy turn because duration is 0"
		IL_6010: call string [netstandard]System.String::Concat(string, string)
		IL_6015: call void [UnityEngine.CoreModule]UnityEngine.Debug::Log(object)
		// 					gamePlayer.CurrentEffectVisuals.Remove(gamePlayer.CurrentSelfEffects[num13].AssociatedFeedback);
		IL_601a: ldloc.1
		IL_601b: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
		IL_6020: ldloc.1
		IL_6021: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_6026: ldloc.s 31
		IL_6028: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_602d: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_6032: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Remove(!0)
		IL_6037: pop
		// 					Object.Destroy(gamePlayer.CurrentSelfEffects[num13].AssociatedFeedback.gameObject);
		IL_6038: ldloc.1
		IL_6039: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_603e: ldloc.s 31
		IL_6040: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_6045: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_604a: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
		IL_604f: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

		// 				gamePlayer.CurrentSelfEffects.RemoveAt(num13);
		IL_6054: ldloc.1
		IL_6055: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_605a: ldloc.s 31
		IL_605c: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::RemoveAt(int32)

		// 		for (int num13 = gamePlayer.CurrentSelfEffects.Count - 1; num13 >= 0; num13--)
		IL_6061: ldloc.s 31
		IL_6063: ldc.i4.1
		IL_6064: sub
		IL_6065: stloc.s 31

		// 		for (int num13 = gamePlayer.CurrentSelfEffects.Count - 1; num13 >= 0; num13--)
		IL_6067: ldloc.s 31
		IL_6069: ldc.i4.0
		IL_606a: bge IL_5fb2
	// end loop

	// 		goto IL_9280;
	IL_606f: br IL_9280

	// 				if (<currentEnemy>5__2.RangeStunned > 0)
	IL_6074: ldarg.0
	IL_6075: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_607a: ldfld int32 InGameEnemy::RangeStunned
	IL_607f: ldc.i4.0
	IL_6080: ble IL_62c3

	// 					if ((bool)gamePlayer.TextPrefabs.EnemyStunned && !<currentEnemy>5__2.Model.RangedAttack && !<currentEnemy>5__2.DisplayingMessage("Distant!"))
	IL_6085: ldloc.1
	IL_6086: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_608b: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_6090: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_6095: brfalse IL_6160

	IL_609a: ldarg.0
	IL_609b: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_60a0: ldfld class Enemy InGameEnemy::Model
	IL_60a5: ldfld bool Enemy::RangedAttack
	IL_60aa: brtrue IL_6160

	// 						gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Distant!", <currentEnemy>5__2.transform.position - new Vector3(0f, <currentEnemy>5__2.Graphics.Height / 1.5f + gamePlayer.effectsTextYOffset * (float)<currentEnemy>5__2.DisplayedMessages, 0f)));
	IL_60af: ldarg.0
	IL_60b0: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_60b5: ldstr "Distant!"
	IL_60ba: callvirt instance bool InGameEnemy::DisplayingMessage(string)
	IL_60bf: brtrue IL_6160

	IL_60c4: ldloc.1
	IL_60c5: ldloc.1
	IL_60c6: ldloc.1
	IL_60c7: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_60cc: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_60d1: ldstr "Distant!"
	IL_60d6: ldarg.0
	IL_60d7: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_60dc: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_60e1: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_60e6: ldc.r4 0.0
	IL_60eb: ldarg.0
	IL_60ec: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_60f1: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_60f6: callvirt instance float32 EnemyGraphics::get_Height()
	IL_60fb: ldc.r4 1.5
	IL_6100: div
	IL_6101: ldloc.1
	IL_6102: ldfld float32 GamePlayer::effectsTextYOffset
	IL_6107: ldarg.0
	IL_6108: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_610d: callvirt instance int32 InGameEnemy::get_DisplayedMessages()
	IL_6112: conv.r4
	IL_6113: mul
	IL_6114: add
	IL_6115: ldc.r4 0.0
	IL_611a: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_611f: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_6124: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_6129: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_612e: pop
	// 						<currentEnemy>5__2.DisplayMessage("Distant!");
	IL_612f: ldarg.0
	IL_6130: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6135: ldstr "Distant!"
	IL_613a: callvirt instance void InGameEnemy::DisplayMessage(string)
	// 						<>2__current = new WaitForSeconds(0.3f);
	IL_613f: ldarg.0
	IL_6140: ldc.r4 0.3
	IL_6145: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_614a: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 						<>1__state = 76;
	IL_614f: ldarg.0
	IL_6150: ldc.i4.s 76
	IL_6152: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 						return true;
	IL_6157: ldc.i4.1
	IL_6158: ret

	// 		<>1__state = -1;
	IL_6159: ldarg.0
	IL_615a: ldc.i4.m1
	IL_615b: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'

	// 		<currentEnemy>5__2.Graphics.attacking = false;
	IL_6160: ldarg.0
	IL_6161: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6166: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_616b: ldc.i4.0
	IL_616c: stfld bool EnemyGraphics::attacking
	// 		if (!gamePlayer.CurrentRoom.DynamicHiddenEnemies.Contains(<currentEnemy>5__2))
	IL_6171: ldloc.1
	IL_6172: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_6177: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::DynamicHiddenEnemies
	IL_617c: ldarg.0
	IL_617d: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6182: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Contains(!0)
	IL_6187: brtrue.s IL_61d8

	// 			<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(<currentEnemy>5__2.gameObject, gamePlayer.CalculateEnemyPos(gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(<currentEnemy>5__2)), gamePlayer.CardTravellingTime));
	IL_6189: ldarg.0
	IL_618a: ldloc.1
	IL_618b: ldarg.0
	IL_618c: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6191: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_6196: ldloc.1
	IL_6197: ldloc.1
	IL_6198: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_619d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_61a2: ldarg.0
	IL_61a3: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_61a8: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_61ad: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_61b2: ldloc.1
	IL_61b3: ldfld float32 GamePlayer::CardTravellingTime
	IL_61b8: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_61bd: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_61c2: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 			<>1__state = 77;
	IL_61c7: ldarg.0
	IL_61c8: ldc.i4.s 77
	IL_61ca: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 			return true;
	IL_61cf: ldc.i4.1
	IL_61d0: ret

	// 		<>1__state = -1;
	IL_61d1: ldarg.0
	IL_61d2: ldc.i4.m1
	IL_61d3: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'

	// 		if (<currentEnemy>5__2.Model.RangedAttack)
	IL_61d8: ldarg.0
	IL_61d9: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_61de: ldfld class Enemy InGameEnemy::Model
	IL_61e3: ldfld bool Enemy::RangedAttack
	IL_61e8: brtrue IL_62c3

	// 		for (int num15 = gamePlayer.CurrentSelfEffects.Count - 1; num15 >= 0; num15--)
	IL_61ed: ldloc.1
	IL_61ee: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_61f3: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_61f8: ldc.i4.1
	IL_61f9: sub
	IL_61fa: stloc.s 32
	// 			if (gamePlayer.CurrentSelfEffects[num15].DurationType != SelfEffectDurationTypes.Turns && gamePlayer.CurrentSelfEffects[num15].Duration == 0)
	IL_61fc: br IL_62b6
	// loop start (head: IL_62b6)
		IL_6201: ldloc.1
		IL_6202: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_6207: ldloc.s 32
		IL_6209: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_620e: ldfld valuetype SelfEffectDurationTypes SelfEffect::DurationType
		IL_6213: brfalse IL_62b0

		IL_6218: ldloc.1
		IL_6219: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_621e: ldloc.s 32
		IL_6220: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_6225: ldfld int32 SelfEffect::Duration
		IL_622a: brtrue IL_62b0

		// 				if ((bool)gamePlayer.CurrentSelfEffects[num15].AssociatedFeedback)
		IL_622f: ldloc.1
		IL_6230: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_6235: ldloc.s 32
		IL_6237: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_623c: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_6241: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_6246: brfalse.s IL_62a3

		// 					Debug.Log(gamePlayer.CurrentSelfEffects[num15].EffectName + " - Removing during enemy turn because duration is 0");
		IL_6248: ldloc.1
		IL_6249: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_624e: ldloc.s 32
		IL_6250: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_6255: ldfld string SelfEffect::EffectName
		IL_625a: ldstr " - Removing during enemy turn because duration is 0"
		IL_625f: call string [netstandard]System.String::Concat(string, string)
		IL_6264: call void [UnityEngine.CoreModule]UnityEngine.Debug::Log(object)
		// 					gamePlayer.CurrentEffectVisuals.Remove(gamePlayer.CurrentSelfEffects[num15].AssociatedFeedback);
		IL_6269: ldloc.1
		IL_626a: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
		IL_626f: ldloc.1
		IL_6270: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_6275: ldloc.s 32
		IL_6277: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_627c: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_6281: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Remove(!0)
		IL_6286: pop
		// 					Object.Destroy(gamePlayer.CurrentSelfEffects[num15].AssociatedFeedback.gameObject);
		IL_6287: ldloc.1
		IL_6288: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_628d: ldloc.s 32
		IL_628f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_6294: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_6299: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
		IL_629e: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

		// 				gamePlayer.CurrentSelfEffects.RemoveAt(num15);
		IL_62a3: ldloc.1
		IL_62a4: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_62a9: ldloc.s 32
		IL_62ab: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::RemoveAt(int32)

		// 		for (int num15 = gamePlayer.CurrentSelfEffects.Count - 1; num15 >= 0; num15--)
		IL_62b0: ldloc.s 32
		IL_62b2: ldc.i4.1
		IL_62b3: sub
		IL_62b4: stloc.s 32

		// 		for (int num15 = gamePlayer.CurrentSelfEffects.Count - 1; num15 >= 0; num15--)
		IL_62b6: ldloc.s 32
		IL_62b8: ldc.i4.0
		IL_62b9: bge IL_6201
	// end loop

	// 		goto IL_9280;
	IL_62be: br IL_9280

	// 		if (<currentEnemy>5__2.Unaware > 0)
	IL_62c3: ldarg.0
	IL_62c4: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_62c9: ldfld int32 InGameEnemy::Unaware
	IL_62ce: ldc.i4.0
	IL_62cf: ble IL_64e8

	// 			if ((bool)gamePlayer.TextPrefabs.EnemyStunned && !<currentEnemy>5__2.DisplayingMessage("Unaware!"))
	IL_62d4: ldloc.1
	IL_62d5: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_62da: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_62df: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_62e4: brfalse IL_639a

	IL_62e9: ldarg.0
	IL_62ea: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_62ef: ldstr "Unaware!"
	IL_62f4: callvirt instance bool InGameEnemy::DisplayingMessage(string)
	IL_62f9: brtrue IL_639a

	// 				gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Unaware!", <currentEnemy>5__2.transform.position - new Vector3(0f, <currentEnemy>5__2.Graphics.Height / 1.5f + gamePlayer.effectsTextYOffset * (float)<currentEnemy>5__2.DisplayedMessages, 0f)));
	IL_62fe: ldloc.1
	IL_62ff: ldloc.1
	IL_6300: ldloc.1
	IL_6301: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_6306: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_630b: ldstr "Unaware!"
	IL_6310: ldarg.0
	IL_6311: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6316: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_631b: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_6320: ldc.r4 0.0
	IL_6325: ldarg.0
	IL_6326: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_632b: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_6330: callvirt instance float32 EnemyGraphics::get_Height()
	IL_6335: ldc.r4 1.5
	IL_633a: div
	IL_633b: ldloc.1
	IL_633c: ldfld float32 GamePlayer::effectsTextYOffset
	IL_6341: ldarg.0
	IL_6342: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6347: callvirt instance int32 InGameEnemy::get_DisplayedMessages()
	IL_634c: conv.r4
	IL_634d: mul
	IL_634e: add
	IL_634f: ldc.r4 0.0
	IL_6354: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_6359: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_635e: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_6363: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_6368: pop
	// 				<currentEnemy>5__2.DisplayMessage("Unaware!");
	IL_6369: ldarg.0
	IL_636a: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_636f: ldstr "Unaware!"
	IL_6374: callvirt instance void InGameEnemy::DisplayMessage(string)
	// 				<>2__current = new WaitForSeconds(0.3f);
	IL_6379: ldarg.0
	IL_637a: ldc.r4 0.3
	IL_637f: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_6384: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 78;
	IL_6389: ldarg.0
	IL_638a: ldc.i4.s 78
	IL_638c: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_6391: ldc.i4.1
	IL_6392: ret

	// 		<>1__state = -1;
	IL_6393: ldarg.0
	IL_6394: ldc.i4.m1
	IL_6395: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'

	// 		<currentEnemy>5__2.Graphics.attacking = false;
	IL_639a: ldarg.0
	IL_639b: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_63a0: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_63a5: ldc.i4.0
	IL_63a6: stfld bool EnemyGraphics::attacking
	// 		if (!gamePlayer.CurrentRoom.DynamicHiddenEnemies.Contains(<currentEnemy>5__2))
	IL_63ab: ldloc.1
	IL_63ac: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_63b1: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::DynamicHiddenEnemies
	IL_63b6: ldarg.0
	IL_63b7: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_63bc: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Contains(!0)
	IL_63c1: brtrue.s IL_6412

	// 			<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(<currentEnemy>5__2.gameObject, gamePlayer.CalculateEnemyPos(gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(<currentEnemy>5__2)), gamePlayer.CardTravellingTime));
	IL_63c3: ldarg.0
	IL_63c4: ldloc.1
	IL_63c5: ldarg.0
	IL_63c6: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_63cb: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_63d0: ldloc.1
	IL_63d1: ldloc.1
	IL_63d2: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_63d7: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_63dc: ldarg.0
	IL_63dd: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_63e2: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_63e7: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_63ec: ldloc.1
	IL_63ed: ldfld float32 GamePlayer::CardTravellingTime
	IL_63f2: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_63f7: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_63fc: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 			<>1__state = 79;
	IL_6401: ldarg.0
	IL_6402: ldc.i4.s 79
	IL_6404: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 			return true;
	IL_6409: ldc.i4.1
	IL_640a: ret

	// 		<>1__state = -1;
	IL_640b: ldarg.0
	IL_640c: ldc.i4.m1
	IL_640d: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'

	// 		for (int num16 = gamePlayer.CurrentSelfEffects.Count - 1; num16 >= 0; num16--)
	IL_6412: ldloc.1
	IL_6413: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_6418: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_641d: ldc.i4.1
	IL_641e: sub
	IL_641f: stloc.s 33
	// 			if (gamePlayer.CurrentSelfEffects[num16].DurationType != SelfEffectDurationTypes.Turns && gamePlayer.CurrentSelfEffects[num16].Duration == 0)
	IL_6421: br IL_64db
	// loop start (head: IL_64db)
		IL_6426: ldloc.1
		IL_6427: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_642c: ldloc.s 33
		IL_642e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_6433: ldfld valuetype SelfEffectDurationTypes SelfEffect::DurationType
		IL_6438: brfalse IL_64d5

		IL_643d: ldloc.1
		IL_643e: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_6443: ldloc.s 33
		IL_6445: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_644a: ldfld int32 SelfEffect::Duration
		IL_644f: brtrue IL_64d5

		// 				if ((bool)gamePlayer.CurrentSelfEffects[num16].AssociatedFeedback)
		IL_6454: ldloc.1
		IL_6455: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_645a: ldloc.s 33
		IL_645c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_6461: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_6466: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_646b: brfalse.s IL_64c8

		// 					Debug.Log(gamePlayer.CurrentSelfEffects[num16].EffectName + " - Removing during enemy turn because duration is 0");
		IL_646d: ldloc.1
		IL_646e: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_6473: ldloc.s 33
		IL_6475: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_647a: ldfld string SelfEffect::EffectName
		IL_647f: ldstr " - Removing during enemy turn because duration is 0"
		IL_6484: call string [netstandard]System.String::Concat(string, string)
		IL_6489: call void [UnityEngine.CoreModule]UnityEngine.Debug::Log(object)
		// 					gamePlayer.CurrentEffectVisuals.Remove(gamePlayer.CurrentSelfEffects[num16].AssociatedFeedback);
		IL_648e: ldloc.1
		IL_648f: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
		IL_6494: ldloc.1
		IL_6495: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_649a: ldloc.s 33
		IL_649c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_64a1: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_64a6: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Remove(!0)
		IL_64ab: pop
		// 					Object.Destroy(gamePlayer.CurrentSelfEffects[num16].AssociatedFeedback.gameObject);
		IL_64ac: ldloc.1
		IL_64ad: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_64b2: ldloc.s 33
		IL_64b4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_64b9: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_64be: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
		IL_64c3: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

		// 				gamePlayer.CurrentSelfEffects.RemoveAt(num16);
		IL_64c8: ldloc.1
		IL_64c9: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_64ce: ldloc.s 33
		IL_64d0: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::RemoveAt(int32)

		// 		for (int num16 = gamePlayer.CurrentSelfEffects.Count - 1; num16 >= 0; num16--)
		IL_64d5: ldloc.s 33
		IL_64d7: ldc.i4.1
		IL_64d8: sub
		IL_64d9: stloc.s 33

		// 		for (int num16 = gamePlayer.CurrentSelfEffects.Count - 1; num16 >= 0; num16--)
		IL_64db: ldloc.s 33
		IL_64dd: ldc.i4.0
		IL_64de: bge IL_6426
	// end loop

	// 		goto IL_9280;
	IL_64e3: br IL_9280

	// 		if (<currentEnemy>5__2.CurrentAttack == 0 && <currentEnemy>5__2.Model.AttackDamage > 0)
	IL_64e8: ldarg.0
	IL_64e9: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_64ee: callvirt instance int32 InGameEnemy::get_CurrentAttack()
	IL_64f3: brtrue IL_6722

	IL_64f8: ldarg.0
	IL_64f9: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_64fe: ldfld class Enemy InGameEnemy::Model
	IL_6503: ldfld int32 Enemy::AttackDamage
	IL_6508: ldc.i4.0
	IL_6509: ble IL_6722

	// 			if ((bool)gamePlayer.TextPrefabs.EnemyStunned && !<currentEnemy>5__2.DisplayingMessage("Weakened"))
	IL_650e: ldloc.1
	IL_650f: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_6514: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_6519: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_651e: brfalse IL_65d4

	IL_6523: ldarg.0
	IL_6524: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6529: ldstr "Weakened"
	IL_652e: callvirt instance bool InGameEnemy::DisplayingMessage(string)
	IL_6533: brtrue IL_65d4

	// 				gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemyStunned, "Weakened", <currentEnemy>5__2.transform.position + new Vector3(0f, <currentEnemy>5__2.Graphics.Height / 1.5f + gamePlayer.effectsTextYOffset * (float)<currentEnemy>5__2.DisplayedMessages, 0f)));
	IL_6538: ldloc.1
	IL_6539: ldloc.1
	IL_653a: ldloc.1
	IL_653b: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_6540: ldfld class AnimatedText TextObjects::EnemyStunned
	IL_6545: ldstr "Weakened"
	IL_654a: ldarg.0
	IL_654b: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6550: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_6555: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_655a: ldc.r4 0.0
	IL_655f: ldarg.0
	IL_6560: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6565: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_656a: callvirt instance float32 EnemyGraphics::get_Height()
	IL_656f: ldc.r4 1.5
	IL_6574: div
	IL_6575: ldloc.1
	IL_6576: ldfld float32 GamePlayer::effectsTextYOffset
	IL_657b: ldarg.0
	IL_657c: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6581: callvirt instance int32 InGameEnemy::get_DisplayedMessages()
	IL_6586: conv.r4
	IL_6587: mul
	IL_6588: add
	IL_6589: ldc.r4 0.0
	IL_658e: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_6593: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_6598: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_659d: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_65a2: pop
	// 				<currentEnemy>5__2.DisplayMessage("Weakened");
	IL_65a3: ldarg.0
	IL_65a4: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_65a9: ldstr "Weakened"
	IL_65ae: callvirt instance void InGameEnemy::DisplayMessage(string)
	// 				<>2__current = new WaitForSeconds(0.3f);
	IL_65b3: ldarg.0
	IL_65b4: ldc.r4 0.3
	IL_65b9: newobj instance void [UnityEngine.CoreModule]UnityEngine.WaitForSeconds::.ctor(float32)
	IL_65be: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 80;
	IL_65c3: ldarg.0
	IL_65c4: ldc.i4.s 80
	IL_65c6: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_65cb: ldc.i4.1
	IL_65cc: ret

	// 		<>1__state = -1;
	IL_65cd: ldarg.0
	IL_65ce: ldc.i4.m1
	IL_65cf: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'

	// 		<currentEnemy>5__2.Graphics.attacking = false;
	IL_65d4: ldarg.0
	IL_65d5: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_65da: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_65df: ldc.i4.0
	IL_65e0: stfld bool EnemyGraphics::attacking
	// 		if (!gamePlayer.CurrentRoom.DynamicHiddenEnemies.Contains(<currentEnemy>5__2))
	IL_65e5: ldloc.1
	IL_65e6: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_65eb: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::DynamicHiddenEnemies
	IL_65f0: ldarg.0
	IL_65f1: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_65f6: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Contains(!0)
	IL_65fb: brtrue.s IL_664c

	// 			<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(<currentEnemy>5__2.gameObject, gamePlayer.CalculateEnemyPos(gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(<currentEnemy>5__2)), gamePlayer.CardTravellingTime));
	IL_65fd: ldarg.0
	IL_65fe: ldloc.1
	IL_65ff: ldarg.0
	IL_6600: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6605: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_660a: ldloc.1
	IL_660b: ldloc.1
	IL_660c: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_6611: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_6616: ldarg.0
	IL_6617: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_661c: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_6621: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_6626: ldloc.1
	IL_6627: ldfld float32 GamePlayer::CardTravellingTime
	IL_662c: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_6631: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_6636: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 			<>1__state = 81;
	IL_663b: ldarg.0
	IL_663c: ldc.i4.s 81
	IL_663e: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 			return true;
	IL_6643: ldc.i4.1
	IL_6644: ret

	// 		<>1__state = -1;
	IL_6645: ldarg.0
	IL_6646: ldc.i4.m1
	IL_6647: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'

	// 		for (int num17 = gamePlayer.CurrentSelfEffects.Count - 1; num17 >= 0; num17--)
	IL_664c: ldloc.1
	IL_664d: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_6652: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_6657: ldc.i4.1
	IL_6658: sub
	IL_6659: stloc.s 34
	// 			if (gamePlayer.CurrentSelfEffects[num17].DurationType != SelfEffectDurationTypes.Turns && gamePlayer.CurrentSelfEffects[num17].Duration == 0)
	IL_665b: br IL_6715
	// loop start (head: IL_6715)
		IL_6660: ldloc.1
		IL_6661: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_6666: ldloc.s 34
		IL_6668: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_666d: ldfld valuetype SelfEffectDurationTypes SelfEffect::DurationType
		IL_6672: brfalse IL_670f

		IL_6677: ldloc.1
		IL_6678: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_667d: ldloc.s 34
		IL_667f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_6684: ldfld int32 SelfEffect::Duration
		IL_6689: brtrue IL_670f

		// 				if ((bool)gamePlayer.CurrentSelfEffects[num17].AssociatedFeedback)
		IL_668e: ldloc.1
		IL_668f: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_6694: ldloc.s 34
		IL_6696: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_669b: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_66a0: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_66a5: brfalse.s IL_6702

		// 					Debug.Log(gamePlayer.CurrentSelfEffects[num17].EffectName + " - Removing during enemy turn because duration is 0");
		IL_66a7: ldloc.1
		IL_66a8: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_66ad: ldloc.s 34
		IL_66af: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_66b4: ldfld string SelfEffect::EffectName
		IL_66b9: ldstr " - Removing during enemy turn because duration is 0"
		IL_66be: call string [netstandard]System.String::Concat(string, string)
		IL_66c3: call void [UnityEngine.CoreModule]UnityEngine.Debug::Log(object)
		// 					gamePlayer.CurrentEffectVisuals.Remove(gamePlayer.CurrentSelfEffects[num17].AssociatedFeedback);
		IL_66c8: ldloc.1
		IL_66c9: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
		IL_66ce: ldloc.1
		IL_66cf: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_66d4: ldloc.s 34
		IL_66d6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_66db: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_66e0: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Remove(!0)
		IL_66e5: pop
		// 					Object.Destroy(gamePlayer.CurrentSelfEffects[num17].AssociatedFeedback.gameObject);
		IL_66e6: ldloc.1
		IL_66e7: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_66ec: ldloc.s 34
		IL_66ee: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_66f3: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_66f8: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
		IL_66fd: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

		// 				gamePlayer.CurrentSelfEffects.RemoveAt(num17);
		IL_6702: ldloc.1
		IL_6703: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_6708: ldloc.s 34
		IL_670a: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::RemoveAt(int32)

		// 		for (int num17 = gamePlayer.CurrentSelfEffects.Count - 1; num17 >= 0; num17--)
		IL_670f: ldloc.s 34
		IL_6711: ldc.i4.1
		IL_6712: sub
		IL_6713: stloc.s 34

		// 		for (int num17 = gamePlayer.CurrentSelfEffects.Count - 1; num17 >= 0; num17--)
		IL_6715: ldloc.s 34
		IL_6717: ldc.i4.0
		IL_6718: bge IL_6660
	// end loop

	// 		goto IL_9280;
	IL_671d: br IL_9280

	// 		if (gamePlayer.TutorialSetup.TutorialActive && gamePlayer.TutorialSetup.TutorialStep == 4)
	IL_6722: ldloc.1
	IL_6723: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_6728: ldfld bool TutorialObjects::TutorialActive
	IL_672d: brfalse.s IL_6776

	IL_672f: ldloc.1
	IL_6730: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_6735: ldfld int32 TutorialObjects::TutorialStep
	IL_673a: ldc.i4.4
	IL_673b: bne.un.s IL_6776

	// 			gamePlayer.TutorialSetup.Defending.SetActive(value: true);
	IL_673d: ldloc.1
	IL_673e: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_6743: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject TutorialObjects::Defending
	IL_6748: ldc.i4.1
	IL_6749: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// 			goto IL_6768;
	IL_674e: br.s IL_6768

	// 			<>2__current = null;
	IL_6750: ldarg.0
	IL_6751: ldnull
	IL_6752: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 			<>1__state = 82;
	IL_6757: ldarg.0
	IL_6758: ldc.i4.s 82
	IL_675a: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 			return true;
	IL_675f: ldc.i4.1
	IL_6760: ret

	// 		<>1__state = -1;
	IL_6761: ldarg.0
	IL_6762: ldc.i4.m1
	IL_6763: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'

	// 		if (gamePlayer.TutorialSetup.TutorialStep == 4)
	IL_6768: ldloc.1
	IL_6769: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_676e: ldfld int32 TutorialObjects::TutorialStep
	IL_6773: ldc.i4.4
	IL_6774: beq.s IL_6750

	// 		if (gamePlayer.CanPlayDefense(<currentEnemy>5__2.Model.RangedAttack))
	IL_6776: ldloc.1
	IL_6777: ldarg.0
	IL_6778: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_677d: ldfld class Enemy InGameEnemy::Model
	IL_6782: ldfld bool Enemy::RangedAttack
	IL_6787: call instance bool GamePlayer::CanPlayDefense(bool)
	IL_678c: brfalse IL_7bea

	// 			gamePlayer.CurrentStage = GameStage.PickDefense;
	IL_6791: ldloc.1
	IL_6792: ldc.i4.5
	IL_6793: stfld valuetype GameStage GamePlayer::CurrentStage
	// 			gamePlayer.Pointer.SetCardsActive(cardsActive: true);
	IL_6798: ldloc.1
	IL_6799: ldfld class CardPointer GamePlayer::Pointer
	IL_679e: ldc.i4.1
	IL_679f: callvirt instance void CardPointer::SetCardsActive(bool)
	// 			gamePlayer.Pointer.SetEnemiesActive(enemiesActive: true);
	IL_67a4: ldloc.1
	IL_67a5: ldfld class CardPointer GamePlayer::Pointer
	IL_67aa: ldc.i4.1
	IL_67ab: callvirt instance void CardPointer::SetEnemiesActive(bool)
	// 			if ((bool)gamePlayer.SelectCardText)
	IL_67b0: ldloc.1
	IL_67b1: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectCardText
	IL_67b6: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_67bb: brfalse IL_7bd9

	// 				gamePlayer.SelectCardText.SetActive(value: true);
	IL_67c0: ldloc.1
	IL_67c1: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectCardText
	IL_67c6: ldc.i4.1
	IL_67c7: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// 			goto IL_7bd9;
	IL_67cc: br IL_7bd9

	// 			if (gamePlayer.Focus)
	IL_67d1: ldloc.1
	IL_67d2: ldfld bool GamePlayer::Focus
	IL_67d7: brfalse IL_687e

	// 				int num23 = Mathf.RoundToInt((float)gamePlayer.Stats.MaxStamina * gamePlayer.MulliganCosts[Mathf.Clamp(gamePlayer.MulliganUses, 0, gamePlayer.MulliganCosts.Length - 1)]);
	IL_67dc: ldloc.1
	IL_67dd: ldfld class PlayerStats GamePlayer::Stats
	IL_67e2: ldfld int32 PlayerStats::MaxStamina
	IL_67e7: conv.r4
	IL_67e8: ldloc.1
	IL_67e9: ldfld float32[] GamePlayer::MulliganCosts
	IL_67ee: ldloc.1
	IL_67ef: ldfld int32 GamePlayer::MulliganUses
	IL_67f4: ldc.i4.0
	IL_67f5: ldloc.1
	IL_67f6: ldfld float32[] GamePlayer::MulliganCosts
	IL_67fb: ldlen
	IL_67fc: conv.i4
	IL_67fd: ldc.i4.1
	IL_67fe: sub
	IL_67ff: call int32 [UnityEngine.CoreModule]UnityEngine.Mathf::Clamp(int32, int32, int32)
	IL_6804: ldelem.r4
	IL_6805: mul
	IL_6806: call int32 [UnityEngine.CoreModule]UnityEngine.Mathf::RoundToInt(float32)
	IL_680b: stloc.s 35
	// 				if (num23 < 1)
	IL_680d: ldloc.s 35
	IL_680f: ldc.i4.1
	IL_6810: bge.s IL_6815

	// 					num23 = 1;
	IL_6812: ldc.i4.1
	IL_6813: stloc.s 35

	// 				gamePlayer.Stats.CurrentStamina -= num23;
	IL_6815: ldloc.1
	IL_6816: ldfld class PlayerStats GamePlayer::Stats
	IL_681b: dup
	IL_681c: ldfld int32 PlayerStats::CurrentStamina
	IL_6821: ldloc.s 35
	IL_6823: sub
	IL_6824: stfld int32 PlayerStats::CurrentStamina
	// 				gamePlayer.StartCoroutine(gamePlayer.PlayStaminaChangeFeedback(num23, positive: false, gamePlayer.PlayedCardPos.position, gamePlayer.Stats.CurrentStamina));
	IL_6829: ldloc.1
	IL_682a: ldloc.1
	IL_682b: ldloc.s 35
	IL_682d: ldc.i4.0
	IL_682e: ldloc.1
	IL_682f: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_6834: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_6839: ldloc.1
	IL_683a: ldfld class PlayerStats GamePlayer::Stats
	IL_683f: ldfld int32 PlayerStats::CurrentStamina
	IL_6844: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayStaminaChangeFeedback(int32, bool, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, int32)
	IL_6849: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_684e: pop
	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.DoMulligan());
	IL_684f: ldarg.0
	IL_6850: ldloc.1
	IL_6851: ldloc.1
	IL_6852: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::DoMulligan()
	IL_6857: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_685c: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 83;
	IL_6861: ldarg.0
	IL_6862: ldc.i4.s 83
	IL_6864: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_6869: ldc.i4.1
	IL_686a: ret

	// 		<>1__state = -1;
	IL_686b: ldarg.0
	IL_686c: ldc.i4.m1
	IL_686d: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		gamePlayer.Focus = false;
	IL_6872: ldloc.1
	IL_6873: ldc.i4.0
	IL_6874: stfld bool GamePlayer::Focus
	// 		goto IL_7bd9;
	IL_6879: br IL_7bd9

	// 			if (gamePlayer.CheatRestart)
	IL_687e: ldloc.1
	IL_687f: ldfld bool GamePlayer::CheatRestart
	IL_6884: brfalse.s IL_6895

	// 				gamePlayer.StartCoroutine(gamePlayer.RestartRoom());
	IL_6886: ldloc.1
	IL_6887: ldloc.1
	IL_6888: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::RestartRoom()
	IL_688d: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_6892: pop
	// 				return false;
	IL_6893: ldc.i4.0
	IL_6894: ret

	// 			if (gamePlayer.Stats.ItemEffectToPlay != null)
	IL_6895: ldloc.1
	IL_6896: ldfld class PlayerStats GamePlayer::Stats
	IL_689b: ldfld class Card PlayerStats::ItemEffectToPlay
	IL_68a0: ldnull
	IL_68a1: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_68a6: brfalse IL_6ad2

	// 				if (gamePlayer.Stats.ItemEffectToPlay.RestartsRoom && (bool)gamePlayer.RestartRoomPopup)
	IL_68ab: ldloc.1
	IL_68ac: ldfld class PlayerStats GamePlayer::Stats
	IL_68b1: ldfld class Card PlayerStats::ItemEffectToPlay
	IL_68b6: ldfld bool Card::RestartsRoom
	IL_68bb: brfalse IL_6955

	IL_68c0: ldloc.1
	IL_68c1: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::RestartRoomPopup
	IL_68c6: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_68cb: brfalse IL_6955

	// 					gamePlayer.RestartRoomPopup.SetActive(value: true);
	IL_68d0: ldloc.1
	IL_68d1: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::RestartRoomPopup
	IL_68d6: ldc.i4.1
	IL_68d7: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// 					goto IL_68f6;
	IL_68dc: br.s IL_68f6

	// 			<>2__current = null;
	IL_68de: ldarg.0
	IL_68df: ldnull
	IL_68e0: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 			<>1__state = 84;
	IL_68e5: ldarg.0
	IL_68e6: ldc.i4.s 84
	IL_68e8: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 			return true;
	IL_68ed: ldc.i4.1
	IL_68ee: ret

	// 		<>1__state = -1;
	IL_68ef: ldarg.0
	IL_68f0: ldc.i4.m1
	IL_68f1: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'

	// 		if (gamePlayer.RestartRoomPopup.activeInHierarchy)
	IL_68f6: ldloc.1
	IL_68f7: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::RestartRoomPopup
	IL_68fc: callvirt instance bool [UnityEngine.CoreModule]UnityEngine.GameObject::get_activeInHierarchy()
	IL_6901: brtrue.s IL_68de

	// 		if (gamePlayer.CheatRestart)
	IL_6903: ldloc.1
	IL_6904: ldfld bool GamePlayer::CheatRestart
	IL_6909: brfalse.s IL_691a

	// 			gamePlayer.StartCoroutine(gamePlayer.RestartRoom());
	IL_690b: ldloc.1
	IL_690c: ldloc.1
	IL_690d: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::RestartRoom()
	IL_6912: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_6917: pop
	// 			return false;
	IL_6918: ldc.i4.0
	IL_6919: ret

	// 		gamePlayer.CurrentUsedItem.CurrentUses++;
	IL_691a: ldloc.1
	IL_691b: ldfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	IL_6920: dup
	IL_6921: ldfld int32 InGamePassiveEquipment::CurrentUses
	IL_6926: ldc.i4.1
	IL_6927: add
	IL_6928: stfld int32 InGamePassiveEquipment::CurrentUses
	// 		gamePlayer.Stats.ItemEffectToPlay = null;
	IL_692d: ldloc.1
	IL_692e: ldfld class PlayerStats GamePlayer::Stats
	IL_6933: ldnull
	IL_6934: stfld class Card PlayerStats::ItemEffectToPlay
	// 		gamePlayer.CurrentUsedItem = null;
	IL_6939: ldloc.1
	IL_693a: ldnull
	IL_693b: stfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	// 		gamePlayer.Stats.Graphics.UpdateInventory();
	IL_6940: ldloc.1
	IL_6941: ldfld class PlayerStats GamePlayer::Stats
	IL_6946: ldfld class PlayerStatsGraphics PlayerStats::Graphics
	IL_694b: callvirt instance void PlayerStatsGraphics::UpdateInventory()
	// 		goto IL_7bc1;
	IL_6950: br IL_7bc1

	// 				if ((bool)gamePlayer.itemEffectCard && (bool)gamePlayer.itemEffectCard.gameObject)
	IL_6955: ldloc.1
	IL_6956: ldfld class InGameCard GamePlayer::itemEffectCard
	IL_695b: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_6960: brfalse.s IL_6984

	IL_6962: ldloc.1
	IL_6963: ldfld class InGameCard GamePlayer::itemEffectCard
	IL_6968: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_696d: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_6972: brfalse.s IL_6984

	// 					Object.Destroy(gamePlayer.itemEffectCard.gameObject);
	IL_6974: ldloc.1
	IL_6975: ldfld class InGameCard GamePlayer::itemEffectCard
	IL_697a: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_697f: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

	// 				gamePlayer.itemEffectCard = gamePlayer.Stats.ItemEffectToPlay.SpawnCard(instantiate: true);
	IL_6984: ldloc.1
	IL_6985: ldloc.1
	IL_6986: ldfld class PlayerStats GamePlayer::Stats
	IL_698b: ldfld class Card PlayerStats::ItemEffectToPlay
	IL_6990: ldc.i4.1
	IL_6991: callvirt instance class InGameCard Card::SpawnCard(bool)
	IL_6996: stfld class InGameCard GamePlayer::itemEffectCard
	// 				gamePlayer.itemEffectCard.Graphics.EffectsOriginPos.transform.position = gamePlayer.CurrentUsedItem.transform.position;
	IL_699b: ldloc.1
	IL_699c: ldfld class InGameCard GamePlayer::itemEffectCard
	IL_69a1: ldfld class CardGraphics InGameCard::Graphics
	IL_69a6: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform CardGraphics::EffectsOriginPos
	IL_69ab: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_69b0: ldloc.1
	IL_69b1: ldfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	IL_69b6: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_69bb: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_69c0: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 				if ((bool)gamePlayer.TextPrefabs.EnemySpecial)
	IL_69c5: ldloc.1
	IL_69c6: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_69cb: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_69d0: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_69d5: brfalse.s IL_6a0a

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, gamePlayer.itemEffectCard.Model.InGameName, gamePlayer.PlayedCardPos.position));
	IL_69d7: ldloc.1
	IL_69d8: ldloc.1
	IL_69d9: ldloc.1
	IL_69da: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_69df: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_69e4: ldloc.1
	IL_69e5: ldfld class InGameCard GamePlayer::itemEffectCard
	IL_69ea: ldfld class Card InGameCard::Model
	IL_69ef: ldfld string Card::InGameName
	IL_69f4: ldloc.1
	IL_69f5: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_69fa: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_69ff: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_6a04: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_6a09: pop

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayDefenseCard(gamePlayer.itemEffectCard, <currentEnemy>5__2, -1, specialUse: true, ignoreChain: false));
	IL_6a0a: ldarg.0
	IL_6a0b: ldloc.1
	IL_6a0c: ldloc.1
	IL_6a0d: ldloc.1
	IL_6a0e: ldfld class InGameCard GamePlayer::itemEffectCard
	IL_6a13: ldarg.0
	IL_6a14: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6a19: ldc.i4.m1
	IL_6a1a: ldc.i4.1
	IL_6a1b: ldc.i4.0
	IL_6a1c: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayDefenseCard(class InGameCard, class InGameEnemy, int32, bool, bool)
	IL_6a21: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_6a26: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 85;
	IL_6a2b: ldarg.0
	IL_6a2c: ldc.i4.s 85
	IL_6a2e: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_6a33: ldc.i4.1
	IL_6a34: ret

	// 		<>1__state = -1;
	IL_6a35: ldarg.0
	IL_6a36: ldc.i4.m1
	IL_6a37: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		if ((bool)gamePlayer.alternateMovedCard && Input.GetMouseButton(0))
	IL_6a3c: ldloc.1
	IL_6a3d: ldfld class InGameCard GamePlayer::alternateMovedCard
	IL_6a42: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_6a47: brfalse.s IL_6aa3

	IL_6a49: ldc.i4.0
	IL_6a4a: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButton(int32)
	IL_6a4f: brfalse.s IL_6aa3

	// 			gamePlayer.movedCard = gamePlayer.alternateMovedCard;
	IL_6a51: ldloc.1
	IL_6a52: ldloc.1
	IL_6a53: ldfld class InGameCard GamePlayer::alternateMovedCard
	IL_6a58: stfld class InGameCard GamePlayer::movedCard
	// 			gamePlayer.movedCardInitialPos = gamePlayer.movedCard.transform.position;
	IL_6a5d: ldloc.1
	IL_6a5e: ldloc.1
	IL_6a5f: ldfld class InGameCard GamePlayer::movedCard
	IL_6a64: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_6a69: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_6a6e: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Implicit(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_6a73: stfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 GamePlayer::movedCardInitialPos
	// 			gamePlayer.movedCardOffset = gamePlayer.movedCard.transform.position - gamePlayer.Pointer.transform.position;
	IL_6a78: ldloc.1
	IL_6a79: ldloc.1
	IL_6a7a: ldfld class InGameCard GamePlayer::movedCard
	IL_6a7f: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_6a84: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_6a89: ldloc.1
	IL_6a8a: ldfld class CardPointer GamePlayer::Pointer
	IL_6a8f: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_6a94: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_6a99: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_6a9e: stfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::movedCardOffset

	// 		gamePlayer.alternateMovedCard = null;
	IL_6aa3: ldloc.1
	IL_6aa4: ldnull
	IL_6aa5: stfld class InGameCard GamePlayer::alternateMovedCard
	// 		gamePlayer.Stats.ItemEffectToPlay = null;
	IL_6aaa: ldloc.1
	IL_6aab: ldfld class PlayerStats GamePlayer::Stats
	IL_6ab0: ldnull
	IL_6ab1: stfld class Card PlayerStats::ItemEffectToPlay
	// 		gamePlayer.CurrentUsedItem = null;
	IL_6ab6: ldloc.1
	IL_6ab7: ldnull
	IL_6ab8: stfld class InGamePassiveEquipment GamePlayer::CurrentUsedItem
	// 		gamePlayer.Stats.Graphics.UpdateInventory();
	IL_6abd: ldloc.1
	IL_6abe: ldfld class PlayerStats GamePlayer::Stats
	IL_6ac3: ldfld class PlayerStatsGraphics PlayerStats::Graphics
	IL_6ac8: callvirt instance void PlayerStatsGraphics::UpdateInventory()
	// 		goto IL_7bc1;
	IL_6acd: br IL_7bc1

	// 			if (gamePlayer.PassDefense || gamePlayer.CheckPassAllDefense(gamePlayer.TotalDamageTaken(<currentEnemy>5__2.CurrentAttack, <currentEnemy>5__2.CurrentArmorPiercing)) || !gamePlayer.CanPlayDefense(<currentEnemy>5__2.Model.RangedAttack))
	IL_6ad2: ldloc.1
	IL_6ad3: ldfld bool GamePlayer::PassDefense
	IL_6ad8: brtrue.s IL_6b19

	IL_6ada: ldloc.1
	IL_6adb: ldloc.1
	IL_6adc: ldarg.0
	IL_6add: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6ae2: callvirt instance int32 InGameEnemy::get_CurrentAttack()
	IL_6ae7: ldarg.0
	IL_6ae8: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6aed: ldfld int32 InGameEnemy::CurrentArmorPiercing
	IL_6af2: call instance int32 GamePlayer::TotalDamageTaken(int32, int32)
	IL_6af7: call instance bool GamePlayer::CheckPassAllDefense(int32)
	IL_6afc: brtrue.s IL_6b19

	// 				if ((bool)gamePlayer.SelectCardText)
	IL_6afe: ldloc.1
	IL_6aff: ldarg.0
	IL_6b00: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6b05: ldfld class Enemy InGameEnemy::Model
	IL_6b0a: ldfld bool Enemy::RangedAttack
	IL_6b0f: call instance bool GamePlayer::CanPlayDefense(bool)
	IL_6b14: brtrue IL_700c

	IL_6b19: ldloc.1
	IL_6b1a: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectCardText
	IL_6b1f: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_6b24: brfalse.s IL_6b32

	// 					gamePlayer.SelectCardText.SetActive(value: false);
	IL_6b26: ldloc.1
	IL_6b27: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectCardText
	IL_6b2c: ldc.i4.0
	IL_6b2d: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)

	// 				if (<currentEnemy>5__2.CurrentHP > 0)
	IL_6b32: ldarg.0
	IL_6b33: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6b38: ldfld int32 InGameEnemy::CurrentHP
	IL_6b3d: ldc.i4.0
	IL_6b3e: ble IL_6fb5

	// 					int num24 = <currentEnemy>5__2.CurrentAttack;
	IL_6b43: ldarg.0
	IL_6b44: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6b49: callvirt instance int32 InGameEnemy::get_CurrentAttack()
	IL_6b4e: stloc.s 36
	// 					int num25 = 0;
	IL_6b50: ldc.i4.0
	IL_6b51: stloc.s 37
	// 					if (gamePlayer.CurrentSelfEffects.Count > 0)
	IL_6b53: ldloc.1
	IL_6b54: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_6b59: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_6b5e: ldc.i4.0
	IL_6b5f: ble IL_6bf2

	// 						for (int num26 = 0; num26 < gamePlayer.CurrentSelfEffects.Count; num26++)
	IL_6b64: ldc.i4.0
	IL_6b65: stloc.s 38
	// 							if (gamePlayer.CurrentSelfEffects[num26].DurationType == SelfEffectDurationTypes.HitsOnlyWhenNotDefending)
	IL_6b67: br.s IL_6be0
	// loop start (head: IL_6be0)
		IL_6b69: ldloc.1
		IL_6b6a: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_6b6f: ldloc.s 38
		IL_6b71: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_6b76: ldfld valuetype SelfEffectDurationTypes SelfEffect::DurationType
		IL_6b7b: ldc.i4.2
		IL_6b7c: bne.un.s IL_6bda

		// 								gamePlayer.CurrentSelfEffects[num26].Duration--;
		IL_6b7e: ldloc.1
		IL_6b7f: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_6b84: ldloc.s 38
		IL_6b86: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_6b8b: dup
		IL_6b8c: ldfld int32 SelfEffect::Duration
		IL_6b91: ldc.i4.1
		IL_6b92: sub
		IL_6b93: stfld int32 SelfEffect::Duration
		// 								if ((bool)gamePlayer.CurrentSelfEffects[num26].AssociatedFeedback)
		IL_6b98: ldloc.1
		IL_6b99: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_6b9e: ldloc.s 38
		IL_6ba0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_6ba5: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_6baa: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_6baf: brfalse.s IL_6bda

		// 									gamePlayer.CurrentSelfEffects[num26].AssociatedFeedback.UpdateDuration(gamePlayer.CurrentSelfEffects[num26].Duration);
		IL_6bb1: ldloc.1
		IL_6bb2: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_6bb7: ldloc.s 38
		IL_6bb9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_6bbe: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_6bc3: ldloc.1
		IL_6bc4: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_6bc9: ldloc.s 38
		IL_6bcb: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_6bd0: ldfld int32 SelfEffect::Duration
		IL_6bd5: callvirt instance void SpecialEffectsGraphics::UpdateDuration(int32)

		// 						for (int num26 = 0; num26 < gamePlayer.CurrentSelfEffects.Count; num26++)
		IL_6bda: ldloc.s 38
		IL_6bdc: ldc.i4.1
		IL_6bdd: add
		IL_6bde: stloc.s 38

		// 						for (int num26 = 0; num26 < gamePlayer.CurrentSelfEffects.Count; num26++)
		IL_6be0: ldloc.s 38
		IL_6be2: ldloc.1
		IL_6be3: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_6be8: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
		IL_6bed: blt IL_6b69
	// end loop

	// 					if (gamePlayer.CurrentSelfEffects.Count > 0)
	IL_6bf2: ldloc.1
	IL_6bf3: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_6bf8: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_6bfd: ldc.i4.0
	IL_6bfe: ble.s IL_6c31

	// 						for (int num27 = 0; num27 < gamePlayer.CurrentSelfEffects.Count; num27++)
	IL_6c00: ldc.i4.0
	IL_6c01: stloc.s 39
	// 							num24 -= gamePlayer.CurrentSelfEffects[num27].AbsorbedDamage;
	IL_6c03: br.s IL_6c22
	// loop start (head: IL_6c22)
		IL_6c05: ldloc.s 36
		IL_6c07: ldloc.1
		IL_6c08: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_6c0d: ldloc.s 39
		IL_6c0f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_6c14: ldfld int32 SelfEffect::AbsorbedDamage
		IL_6c19: sub
		IL_6c1a: stloc.s 36
		// 						for (int num27 = 0; num27 < gamePlayer.CurrentSelfEffects.Count; num27++)
		IL_6c1c: ldloc.s 39
		IL_6c1e: ldc.i4.1
		IL_6c1f: add
		IL_6c20: stloc.s 39

		// 						for (int num27 = 0; num27 < gamePlayer.CurrentSelfEffects.Count; num27++)
		IL_6c22: ldloc.s 39
		IL_6c24: ldloc.1
		IL_6c25: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_6c2a: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
		IL_6c2f: blt.s IL_6c05
	// end loop

	// 					if (gamePlayer.Stats.PassiveEquipments.Length != 0)
	IL_6c31: ldloc.1
	IL_6c32: ldfld class PlayerStats GamePlayer::Stats
	IL_6c37: ldfld class InGamePassiveEquipment[] PlayerStats::PassiveEquipments
	IL_6c3c: ldlen
	IL_6c3d: brfalse.s IL_6c8d

	// 						for (int num28 = 0; num28 < gamePlayer.Stats.PassiveEquipments.Length; num28++)
	IL_6c3f: ldc.i4.0
	IL_6c40: stloc.s 40
	// 							if ((bool)gamePlayer.Stats.PassiveEquipments[num28])
	IL_6c42: br.s IL_6c7c
	// loop start (head: IL_6c7c)
		IL_6c44: ldloc.1
		IL_6c45: ldfld class PlayerStats GamePlayer::Stats
		IL_6c4a: ldfld class InGamePassiveEquipment[] PlayerStats::PassiveEquipments
		IL_6c4f: ldloc.s 40
		IL_6c51: ldelem.ref
		IL_6c52: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_6c57: brfalse.s IL_6c76

		// 								num24 -= gamePlayer.Stats.PassiveEquipments[num28].Model.Armor;
		IL_6c59: ldloc.s 36
		IL_6c5b: ldloc.1
		IL_6c5c: ldfld class PlayerStats GamePlayer::Stats
		IL_6c61: ldfld class InGamePassiveEquipment[] PlayerStats::PassiveEquipments
		IL_6c66: ldloc.s 40
		IL_6c68: ldelem.ref
		IL_6c69: ldfld class PassiveEquipment InGamePassiveEquipment::Model
		IL_6c6e: ldfld int32 PassiveEquipment::Armor
		IL_6c73: sub
		IL_6c74: stloc.s 36

		// 						for (int num28 = 0; num28 < gamePlayer.Stats.PassiveEquipments.Length; num28++)
		IL_6c76: ldloc.s 40
		IL_6c78: ldc.i4.1
		IL_6c79: add
		IL_6c7a: stloc.s 40

		// 						for (int num28 = 0; num28 < gamePlayer.Stats.PassiveEquipments.Length; num28++)
		IL_6c7c: ldloc.s 40
		IL_6c7e: ldloc.1
		IL_6c7f: ldfld class PlayerStats GamePlayer::Stats
		IL_6c84: ldfld class InGamePassiveEquipment[] PlayerStats::PassiveEquipments
		IL_6c89: ldlen
		IL_6c8a: conv.i4
		IL_6c8b: blt.s IL_6c44
	// end loop

	// 					num24 += <currentEnemy>5__2.CurrentArmorPiercing;
	IL_6c8d: ldloc.s 36
	IL_6c8f: ldarg.0
	IL_6c90: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6c95: ldfld int32 InGameEnemy::CurrentArmorPiercing
	IL_6c9a: add
	IL_6c9b: stloc.s 36
	// 					if (num24 > <currentEnemy>5__2.CurrentAttack)
	IL_6c9d: ldloc.s 36
	IL_6c9f: ldarg.0
	IL_6ca0: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6ca5: callvirt instance int32 InGameEnemy::get_CurrentAttack()
	IL_6caa: ble.s IL_6cb9

	// 						num24 = <currentEnemy>5__2.CurrentAttack;
	IL_6cac: ldarg.0
	IL_6cad: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6cb2: callvirt instance int32 InGameEnemy::get_CurrentAttack()
	IL_6cb7: stloc.s 36

	// 					if (num24 < 0)
	IL_6cb9: ldloc.s 36
	IL_6cbb: ldc.i4.0
	IL_6cbc: bge.s IL_6cc1

	// 						num24 = 0;
	IL_6cbe: ldc.i4.0
	IL_6cbf: stloc.s 36

	// 					num25 = <currentEnemy>5__2.CurrentAttack - num24;
	IL_6cc1: ldarg.0
	IL_6cc2: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6cc7: callvirt instance int32 InGameEnemy::get_CurrentAttack()
	IL_6ccc: ldloc.s 36
	IL_6cce: sub
	IL_6ccf: stloc.s 37
	// 					gamePlayer.Stats.CurrentHP -= num24;
	IL_6cd1: ldloc.1
	IL_6cd2: ldfld class PlayerStats GamePlayer::Stats
	IL_6cd7: dup
	IL_6cd8: ldfld int32 PlayerStats::CurrentHP
	IL_6cdd: ldloc.s 36
	IL_6cdf: sub
	IL_6ce0: stfld int32 PlayerStats::CurrentHP
	// 					gamePlayer.StartCoroutine(gamePlayer.PlayHealthChangeFeedback(num24, positive: false, num25, noCard: true, <currentEnemy>5__2.transform.position - new Vector3(0f, <currentEnemy>5__2.Graphics.Height, 0f), gamePlayer.Stats.CurrentHP));
	IL_6ce5: ldloc.1
	IL_6ce6: ldloc.1
	IL_6ce7: ldloc.s 36
	IL_6ce9: ldc.i4.0
	IL_6cea: ldloc.s 37
	IL_6cec: ldc.i4.1
	IL_6ced: ldarg.0
	IL_6cee: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6cf3: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_6cf8: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_6cfd: ldc.r4 0.0
	IL_6d02: ldarg.0
	IL_6d03: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6d08: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_6d0d: callvirt instance float32 EnemyGraphics::get_Height()
	IL_6d12: ldc.r4 0.0
	IL_6d17: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_6d1c: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_6d21: ldloc.1
	IL_6d22: ldfld class PlayerStats GamePlayer::Stats
	IL_6d27: ldfld int32 PlayerStats::CurrentHP
	IL_6d2c: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayHealthChangeFeedback(int32, bool, int32, bool, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, int32)
	IL_6d31: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_6d36: pop
	// 					if (num24 > 0)
	IL_6d37: ldloc.s 36
	IL_6d39: ldc.i4.0
	IL_6d3a: ble IL_6dc4

	// 						gamePlayer.Stats.CurrentStamina -= <currentEnemy>5__2.Model.StaminaDrain;
	IL_6d3f: ldloc.1
	IL_6d40: ldfld class PlayerStats GamePlayer::Stats
	IL_6d45: dup
	IL_6d46: ldfld int32 PlayerStats::CurrentStamina
	IL_6d4b: ldarg.0
	IL_6d4c: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6d51: ldfld class Enemy InGameEnemy::Model
	IL_6d56: ldfld int32 Enemy::StaminaDrain
	IL_6d5b: sub
	IL_6d5c: stfld int32 PlayerStats::CurrentStamina
	// 						gamePlayer.StartCoroutine(gamePlayer.PlayStaminaChangeFeedback(<currentEnemy>5__2.Model.StaminaDrain, positive: false, <currentEnemy>5__2.transform.position - new Vector3(0f, <currentEnemy>5__2.Graphics.Height + 1f, 0f), gamePlayer.Stats.CurrentStamina));
	IL_6d61: ldloc.1
	IL_6d62: ldloc.1
	IL_6d63: ldarg.0
	IL_6d64: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6d69: ldfld class Enemy InGameEnemy::Model
	IL_6d6e: ldfld int32 Enemy::StaminaDrain
	IL_6d73: ldc.i4.0
	IL_6d74: ldarg.0
	IL_6d75: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6d7a: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_6d7f: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_6d84: ldc.r4 0.0
	IL_6d89: ldarg.0
	IL_6d8a: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6d8f: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_6d94: callvirt instance float32 EnemyGraphics::get_Height()
	IL_6d99: ldc.r4 1
	IL_6d9e: add
	IL_6d9f: ldc.r4 0.0
	IL_6da4: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_6da9: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_6dae: ldloc.1
	IL_6daf: ldfld class PlayerStats GamePlayer::Stats
	IL_6db4: ldfld int32 PlayerStats::CurrentStamina
	IL_6db9: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayStaminaChangeFeedback(int32, bool, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, int32)
	IL_6dbe: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_6dc3: pop

	// 					if (<currentEnemy>5__2.Model.DamageOverTime.Duration > 0 && num24 > 0)
	IL_6dc4: ldarg.0
	IL_6dc5: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6dca: ldfld class Enemy InGameEnemy::Model
	IL_6dcf: ldfld class DamageOverTimeEffect Enemy::DamageOverTime
	IL_6dd4: ldfld int32 DamageOverTimeEffect::Duration
	IL_6dd9: ldc.i4.0
	IL_6dda: ble IL_6fb5

	IL_6ddf: ldloc.s 36
	IL_6de1: ldc.i4.0
	IL_6de2: ble IL_6fb5

	// 						SelfEffect selfEffect2 = new SelfEffect();
	IL_6de7: newobj instance void SelfEffect::.ctor()
	IL_6dec: stloc.s 41
	// 						selfEffect2.Duration = <currentEnemy>5__2.Model.DamageOverTime.Duration;
	IL_6dee: ldloc.s 41
	IL_6df0: ldarg.0
	IL_6df1: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6df6: ldfld class Enemy InGameEnemy::Model
	IL_6dfb: ldfld class DamageOverTimeEffect Enemy::DamageOverTime
	IL_6e00: ldfld int32 DamageOverTimeEffect::Duration
	IL_6e05: stfld int32 SelfEffect::Duration
	// 						selfEffect2.RegenHP = -<currentEnemy>5__2.Model.DamageOverTime.DamagePerTurn;
	IL_6e0a: ldloc.s 41
	IL_6e0c: ldarg.0
	IL_6e0d: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6e12: ldfld class Enemy InGameEnemy::Model
	IL_6e17: ldfld class DamageOverTimeEffect Enemy::DamageOverTime
	IL_6e1c: ldfld int32 DamageOverTimeEffect::DamagePerTurn
	IL_6e21: neg
	IL_6e22: stfld int32 SelfEffect::RegenHP
	// 						selfEffect2.InGameName = <currentEnemy>5__2.Model.DamageOverTime.EffectName;
	IL_6e27: ldloc.s 41
	IL_6e29: ldarg.0
	IL_6e2a: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6e2f: ldfld class Enemy InGameEnemy::Model
	IL_6e34: ldfld class DamageOverTimeEffect Enemy::DamageOverTime
	IL_6e39: ldfld string DamageOverTimeEffect::EffectName
	IL_6e3e: stfld string SelfEffect::InGameName
	// 						selfEffect2.EffectName = <currentEnemy>5__2.Model.name + "_-1";
	IL_6e43: ldloc.s 41
	IL_6e45: ldarg.0
	IL_6e46: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6e4b: ldfld class Enemy InGameEnemy::Model
	IL_6e50: callvirt instance string [UnityEngine.CoreModule]UnityEngine.Object::get_name()
	IL_6e55: ldstr "_-1"
	IL_6e5a: call string [netstandard]System.String::Concat(string, string)
	IL_6e5f: stfld string SelfEffect::EffectName
	// 						selfEffect2.Stacks = <currentEnemy>5__2.Model.DamageOverTime.Stacks;
	IL_6e64: ldloc.s 41
	IL_6e66: ldarg.0
	IL_6e67: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6e6c: ldfld class Enemy InGameEnemy::Model
	IL_6e71: ldfld class DamageOverTimeEffect Enemy::DamageOverTime
	IL_6e76: ldfld bool DamageOverTimeEffect::Stacks
	IL_6e7b: stfld bool SelfEffect::Stacks
	// 						selfEffect2.StackLimit = <currentEnemy>5__2.Model.DamageOverTime.StackLimit;
	IL_6e80: ldloc.s 41
	IL_6e82: ldarg.0
	IL_6e83: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6e88: ldfld class Enemy InGameEnemy::Model
	IL_6e8d: ldfld class DamageOverTimeEffect Enemy::DamageOverTime
	IL_6e92: ldfld int32 DamageOverTimeEffect::StackLimit
	IL_6e97: stfld int32 SelfEffect::StackLimit
	// 						selfEffect2.Icon = <currentEnemy>5__2.Model.DamageOverTime.Icon;
	IL_6e9c: ldloc.s 41
	IL_6e9e: ldarg.0
	IL_6e9f: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_6ea4: ldfld class Enemy InGameEnemy::Model
	IL_6ea9: ldfld class DamageOverTimeEffect Enemy::DamageOverTime
	IL_6eae: ldfld class [UnityEngine.CoreModule]UnityEngine.Sprite DamageOverTimeEffect::Icon
	IL_6eb3: stfld class [UnityEngine.CoreModule]UnityEngine.Sprite SelfEffect::Icon
	// 						selfEffect2.ComingFromEnemy = true;
	IL_6eb8: ldloc.s 41
	IL_6eba: ldc.i4.1
	IL_6ebb: stfld bool SelfEffect::ComingFromEnemy
	// 						selfEffect2.Description = "Inflicts [DAMAGE] " + Mathf.Abs(selfEffect2.RegenHP) + " for " + selfEffect2.Duration + " turns.";
	IL_6ec0: ldloc.s 41
	IL_6ec2: ldc.i4.5
	IL_6ec3: newarr [netstandard]System.String
	IL_6ec8: dup
	IL_6ec9: ldc.i4.0
	IL_6eca: ldstr "Inflicts [DAMAGE] "
	IL_6ecf: stelem.ref
	IL_6ed0: dup
	IL_6ed1: ldc.i4.1
	IL_6ed2: ldloc.s 41
	IL_6ed4: ldfld int32 SelfEffect::RegenHP
	IL_6ed9: call int32 [UnityEngine.CoreModule]UnityEngine.Mathf::Abs(int32)
	IL_6ede: stloc.3
	IL_6edf: ldloca.s 3
	IL_6ee1: call instance string [netstandard]System.Int32::ToString()
	IL_6ee6: stelem.ref
	IL_6ee7: dup
	IL_6ee8: ldc.i4.2
	IL_6ee9: ldstr " for "
	IL_6eee: stelem.ref
	IL_6eef: dup
	IL_6ef0: ldc.i4.3
	IL_6ef1: ldloc.s 41
	IL_6ef3: ldflda int32 SelfEffect::Duration
	IL_6ef8: call instance string [netstandard]System.Int32::ToString()
	IL_6efd: stelem.ref
	IL_6efe: dup
	IL_6eff: ldc.i4.4
	IL_6f00: ldstr " turns."
	IL_6f05: stelem.ref
	IL_6f06: call string [netstandard]System.String::Concat(string[])
	IL_6f0b: stfld string SelfEffect::Description
	// 						if (gamePlayer.CanAddSelfEffect(selfEffect2.EffectName, selfEffect2.Duration))
	IL_6f10: ldloc.1
	IL_6f11: ldloc.s 41
	IL_6f13: ldfld string SelfEffect::EffectName
	IL_6f18: ldloc.s 41
	IL_6f1a: ldfld int32 SelfEffect::Duration
	IL_6f1f: call instance bool GamePlayer::CanAddSelfEffect(string, int32)
	IL_6f24: brfalse IL_6fb5

	// 							gamePlayer.CurrentSelfEffects.Add(selfEffect2);
	IL_6f29: ldloc.1
	IL_6f2a: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_6f2f: ldloc.s 41
	IL_6f31: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::Add(!0)
	// 							if ((bool)selfEffect2.Icon)
	IL_6f36: ldloc.s 41
	IL_6f38: ldfld class [UnityEngine.CoreModule]UnityEngine.Sprite SelfEffect::Icon
	IL_6f3d: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_6f42: brfalse.s IL_6fb5

	// 								SpecialEffectsGraphics specialEffectsGraphics2 = Object.Instantiate(gamePlayer.EffectPrefab);
	IL_6f44: ldloc.1
	IL_6f45: ldfld class SpecialEffectsGraphics GamePlayer::EffectPrefab
	IL_6f4a: call !!0 [UnityEngine.CoreModule]UnityEngine.Object::Instantiate<class SpecialEffectsGraphics>(!!0)
	IL_6f4f: stloc.s 42
	// 								gamePlayer.CurrentEffectVisuals.Add(specialEffectsGraphics2);
	IL_6f51: ldloc.1
	IL_6f52: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
	IL_6f57: ldloc.s 42
	IL_6f59: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Add(!0)
	// 								specialEffectsGraphics2.transform.SetParent(gamePlayer.EffectsCardPos);
	IL_6f5e: ldloc.s 42
	IL_6f60: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_6f65: ldloc.1
	IL_6f66: ldfld class [UnityEngine.CoreModule]UnityEngine.RectTransform GamePlayer::EffectsCardPos
	IL_6f6b: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::SetParent(class [UnityEngine.CoreModule]UnityEngine.Transform)
	// 								specialEffectsGraphics2.transform.SetAsFirstSibling();
	IL_6f70: ldloc.s 42
	IL_6f72: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_6f77: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::SetAsFirstSibling()
	// 								specialEffectsGraphics2.transform.localScale = Vector3.one;
	IL_6f7c: ldloc.s 42
	IL_6f7e: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_6f83: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_one()
	IL_6f88: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_localScale(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 								gamePlayer.CurrentSelfEffects[gamePlayer.CurrentSelfEffects.Count - 1].AssociatedFeedback = specialEffectsGraphics2;
	IL_6f8d: ldloc.1
	IL_6f8e: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_6f93: ldloc.1
	IL_6f94: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_6f99: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_6f9e: ldc.i4.1
	IL_6f9f: sub
	IL_6fa0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
	IL_6fa5: ldloc.s 42
	IL_6fa7: stfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
	// 								specialEffectsGraphics2.Init(selfEffect2);
	IL_6fac: ldloc.s 42
	IL_6fae: ldloc.s 41
	IL_6fb0: callvirt instance void SpecialEffectsGraphics::Init(class SelfEffect)

	// 				gamePlayer.LastPlayedCard = null;
	IL_6fb5: ldloc.1
	IL_6fb6: ldnull
	IL_6fb7: stfld class Card GamePlayer::LastPlayedCard
	// 				if (gamePlayer.ChainCount > 0)
	IL_6fbc: ldloc.1
	IL_6fbd: ldfld int32 GamePlayer::ChainCount
	IL_6fc2: ldc.i4.0
	IL_6fc3: ble.s IL_6ff7

	// 					if (!gamePlayer.TutorialSetup.TutorialActive && !gamePlayer.TrainingParams)
	IL_6fc5: ldloc.1
	IL_6fc6: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_6fcb: ldfld bool TutorialObjects::TutorialActive
	IL_6fd0: brtrue.s IL_6ff0

	IL_6fd2: ldloc.1
	IL_6fd3: ldfld class TrainingProgram GamePlayer::TrainingParams
	IL_6fd8: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_6fdd: brtrue.s IL_6ff0

	// 						KartridgeStatsManager.SubmitStat("LongestChainPlayed", gamePlayer.ChainCount);
	IL_6fdf: ldstr "LongestChainPlayed"
	IL_6fe4: ldloc.1
	IL_6fe5: ldfld int32 GamePlayer::ChainCount
	IL_6fea: conv.i8
	IL_6feb: call void KartridgeStatsManager::SubmitStat(string, int64)

	// 					gamePlayer.ChainCount = 0;
	IL_6ff0: ldloc.1
	IL_6ff1: ldc.i4.0
	IL_6ff2: stfld int32 GamePlayer::ChainCount

	// 				gamePlayer.SecondToLastPlayedCard = null;
	IL_6ff7: ldloc.1
	IL_6ff8: ldnull
	IL_6ff9: stfld class Card GamePlayer::SecondToLastPlayedCard
	// 				gamePlayer.PassDefense = false;
	IL_6ffe: ldloc.1
	IL_6fff: ldc.i4.0
	IL_7000: stfld bool GamePlayer::PassDefense
	// 				gamePlayer.CurrentStage = GameStage.EnemyTurn;
	IL_7005: ldloc.1
	IL_7006: ldc.i4.4
	IL_7007: stfld valuetype GameStage GamePlayer::CurrentStage

	// 			if (Input.GetMouseButtonDown(1) && (!gamePlayer.TutorialSetup.TutorialActive || gamePlayer.TutorialSetup.TutorialStep >= 9) && (bool)gamePlayer.Pointer.SelectedCard)
	IL_700c: ldc.i4.1
	IL_700d: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButtonDown(int32)
	IL_7012: brfalse IL_7261

	IL_7017: ldloc.1
	IL_7018: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_701d: ldfld bool TutorialObjects::TutorialActive
	IL_7022: brfalse.s IL_7036

	// (no C# code)
	IL_7024: ldloc.1
	IL_7025: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_702a: ldfld int32 TutorialObjects::TutorialStep
	IL_702f: ldc.i4.s 9
	IL_7031: blt IL_7261

	// 				if (gamePlayer.Pointer.SelectedCard.Graphics.ReadyToDiscard)
	IL_7036: ldloc.1
	IL_7037: ldfld class CardPointer GamePlayer::Pointer
	IL_703c: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_7041: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_7046: brfalse IL_7261

	IL_704b: ldloc.1
	IL_704c: ldfld class CardPointer GamePlayer::Pointer
	IL_7051: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_7056: ldfld class CardGraphics InGameCard::Graphics
	IL_705b: callvirt instance bool CardGraphics::get_ReadyToDiscard()
	IL_7060: brfalse IL_723c

	// 					gamePlayer.movedCard = gamePlayer.Pointer.SelectedCard;
	IL_7065: ldloc.1
	IL_7066: ldloc.1
	IL_7067: ldfld class CardPointer GamePlayer::Pointer
	IL_706c: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_7071: stfld class InGameCard GamePlayer::movedCard
	// 					gamePlayer.CanDoMulligan = false;
	IL_7076: ldloc.1
	IL_7077: ldc.i4.0
	IL_7078: stfld bool GamePlayer::CanDoMulligan
	// 					gamePlayer.movedCard.Graphics.StartDiscardParticles();
	IL_707d: ldloc.1
	IL_707e: ldfld class InGameCard GamePlayer::movedCard
	IL_7083: ldfld class CardGraphics InGameCard::Graphics
	IL_7088: callvirt instance void CardGraphics::StartDiscardParticles()
	// 					if ((bool)gamePlayer.SoundObjects.DiscardCard)
	IL_708d: ldloc.1
	IL_708e: ldfld class GameSounds GamePlayer::SoundObjects
	IL_7093: ldfld class RandomSoundPlay GameSounds::DiscardCard
	IL_7098: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_709d: brfalse.s IL_70af

	// 						gamePlayer.SoundObjects.DiscardCard.PlaySound();
	IL_709f: ldloc.1
	IL_70a0: ldfld class GameSounds GamePlayer::SoundObjects
	IL_70a5: ldfld class RandomSoundPlay GameSounds::DiscardCard
	IL_70aa: callvirt instance void RandomSoundPlay::PlaySound()

	// 					<>2__current = gamePlayer.StartCoroutine(CardAnimations.Shrink(gamePlayer.movedCard.Graphics.gameObject, gamePlayer.CardTravellingTime));
	IL_70af: ldarg.0
	IL_70b0: ldloc.1
	IL_70b1: ldloc.1
	IL_70b2: ldfld class InGameCard GamePlayer::movedCard
	IL_70b7: ldfld class CardGraphics InGameCard::Graphics
	IL_70bc: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_70c1: ldloc.1
	IL_70c2: ldfld float32 GamePlayer::CardTravellingTime
	IL_70c7: call class [netstandard]System.Collections.IEnumerator CardAnimations::Shrink(class [UnityEngine.CoreModule]UnityEngine.GameObject, float32)
	IL_70cc: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_70d1: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 					<>1__state = 86;
	IL_70d6: ldarg.0
	IL_70d7: ldc.i4.s 86
	IL_70d9: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 					return true;
	IL_70de: ldc.i4.1
	IL_70df: ret

	// 		<>1__state = -1;
	IL_70e0: ldarg.0
	IL_70e1: ldc.i4.m1
	IL_70e2: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		gamePlayer.movedCard.Graphics.StopDiscardParticles();
	IL_70e7: ldloc.1
	IL_70e8: ldfld class InGameCard GamePlayer::movedCard
	IL_70ed: ldfld class CardGraphics InGameCard::Graphics
	IL_70f2: callvirt instance void CardGraphics::StopDiscardParticles()
	// 		gamePlayer.movedCard.Graphics.CancelDiscard();
	IL_70f7: ldloc.1
	IL_70f8: ldfld class InGameCard GamePlayer::movedCard
	IL_70fd: ldfld class CardGraphics InGameCard::Graphics
	IL_7102: callvirt instance void CardGraphics::CancelDiscard()
	// 		gamePlayer.PlayerHand.Remove(gamePlayer.movedCard);
	IL_7107: ldloc.1
	IL_7108: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_710d: ldloc.1
	IL_710e: ldfld class InGameCard GamePlayer::movedCard
	IL_7113: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameCard>::Remove(!0)
	IL_7118: pop
	// 		gamePlayer.movedCard.transform.position = gamePlayer.DeckPos.position;
	IL_7119: ldloc.1
	IL_711a: ldfld class InGameCard GamePlayer::movedCard
	IL_711f: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_7124: ldloc.1
	IL_7125: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::DeckPos
	IL_712a: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_712f: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 		gamePlayer.movedCard.Graphics.gameObject.SetActive(value: false);
	IL_7134: ldloc.1
	IL_7135: ldfld class InGameCard GamePlayer::movedCard
	IL_713a: ldfld class CardGraphics InGameCard::Graphics
	IL_713f: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_7144: ldc.i4.0
	IL_7145: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// 		gamePlayer.PlayedCards.Add(gamePlayer.movedCard);
	IL_714a: ldloc.1
	IL_714b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayedCards
	IL_7150: ldloc.1
	IL_7151: ldfld class InGameCard GamePlayer::movedCard
	IL_7156: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameCard>::Add(!0)
	// 		if (gamePlayer.PlayerHand.Count > 0)
	IL_715b: ldloc.1
	IL_715c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_7161: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_7166: ldc.i4.0
	IL_7167: ble IL_7233

	// 			<h>5__8 = 0;
	IL_716c: ldarg.0
	IL_716d: ldc.i4.0
	IL_716e: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	// 			goto IL_721d;
	IL_7173: br IL_721d

	// 			if (<h>5__8 == gamePlayer.PlayerHand.Count - 1)
	IL_7178: ldarg.0
	IL_7179: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_717e: ldloc.1
	IL_717f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_7184: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_7189: ldc.i4.1
	IL_718a: sub
	IL_718b: bne.un.s IL_71d9

	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.PlayerHand[<h>5__8].gameObject, gamePlayer.CalculateCardPos(<h>5__8), gamePlayer.CardTravellingTime));
	IL_718d: ldarg.0
	IL_718e: ldloc.1
	IL_718f: ldloc.1
	IL_7190: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_7195: ldarg.0
	IL_7196: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_719b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_71a0: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_71a5: ldloc.1
	IL_71a6: ldarg.0
	IL_71a7: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_71ac: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_71b1: ldloc.1
	IL_71b2: ldfld float32 GamePlayer::CardTravellingTime
	IL_71b7: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_71bc: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_71c1: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 87;
	IL_71c6: ldarg.0
	IL_71c7: ldc.i4.s 87
	IL_71c9: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_71ce: ldc.i4.1
	IL_71cf: ret

	// 		<>1__state = -1;
	IL_71d0: ldarg.0
	IL_71d1: ldc.i4.m1
	IL_71d2: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		goto IL_720d;
	IL_71d7: br.s IL_720d

	// 			gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.PlayerHand[<h>5__8].gameObject, gamePlayer.CalculateCardPos(<h>5__8), gamePlayer.CardTravellingTime));
	IL_71d9: ldloc.1
	IL_71da: ldloc.1
	IL_71db: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_71e0: ldarg.0
	IL_71e1: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_71e6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_71eb: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_71f0: ldloc.1
	IL_71f1: ldarg.0
	IL_71f2: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_71f7: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_71fc: ldloc.1
	IL_71fd: ldfld float32 GamePlayer::CardTravellingTime
	IL_7202: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_7207: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_720c: pop

	// 		<h>5__8++;
	IL_720d: ldarg.0
	IL_720e: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_7213: stloc.3
	// 		if (<h>5__8 < gamePlayer.PlayerHand.Count)
	IL_7214: ldarg.0
	IL_7215: ldloc.3
	IL_7216: ldc.i4.1
	IL_7217: add
	IL_7218: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'

	IL_721d: ldarg.0
	IL_721e: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_7223: ldloc.1
	IL_7224: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_7229: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_722e: blt IL_7178

	// 		gamePlayer.movedCard = null;
	IL_7233: ldloc.1
	IL_7234: ldnull
	IL_7235: stfld class InGameCard GamePlayer::movedCard
	// 		goto IL_7261;
	IL_723a: br.s IL_7261

	// 				gamePlayer.Pointer.SelectedCard.Graphics.PrepareToDiscard();
	IL_723c: ldloc.1
	IL_723d: ldfld class CardPointer GamePlayer::Pointer
	IL_7242: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_7247: ldfld class CardGraphics InGameCard::Graphics
	IL_724c: callvirt instance void CardGraphics::PrepareToDiscard()
	// 				gamePlayer.SoundObjects.DrawCard.PlaySound();
	IL_7251: ldloc.1
	IL_7252: ldfld class GameSounds GamePlayer::SoundObjects
	IL_7257: ldfld class RandomSoundPlay GameSounds::DrawCard
	IL_725c: callvirt instance void RandomSoundPlay::PlaySound()

	// 		if (Input.GetMouseButtonDown(0) && (bool)gamePlayer.Pointer.SelectedCard)
	IL_7261: ldc.i4.0
	IL_7262: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButtonDown(int32)
	IL_7267: brfalse.s IL_72e2

	IL_7269: ldloc.1
	IL_726a: ldfld class CardPointer GamePlayer::Pointer
	IL_726f: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_7274: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_7279: brfalse.s IL_72e2

	// 			gamePlayer.movedCard = gamePlayer.Pointer.SelectedCard;
	IL_727b: ldloc.1
	IL_727c: ldloc.1
	IL_727d: ldfld class CardPointer GamePlayer::Pointer
	IL_7282: callvirt instance class InGameCard CardPointer::get_SelectedCard()
	IL_7287: stfld class InGameCard GamePlayer::movedCard
	// 			gamePlayer.movedCard.Graphics.CancelDiscard();
	IL_728c: ldloc.1
	IL_728d: ldfld class InGameCard GamePlayer::movedCard
	IL_7292: ldfld class CardGraphics InGameCard::Graphics
	IL_7297: callvirt instance void CardGraphics::CancelDiscard()
	// 			gamePlayer.movedCardInitialPos = gamePlayer.movedCard.transform.position;
	IL_729c: ldloc.1
	IL_729d: ldloc.1
	IL_729e: ldfld class InGameCard GamePlayer::movedCard
	IL_72a3: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_72a8: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_72ad: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Implicit(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_72b2: stfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 GamePlayer::movedCardInitialPos
	// 			gamePlayer.movedCardOffset = gamePlayer.movedCard.transform.position - gamePlayer.Pointer.transform.position;
	IL_72b7: ldloc.1
	IL_72b8: ldloc.1
	IL_72b9: ldfld class InGameCard GamePlayer::movedCard
	IL_72be: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_72c3: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_72c8: ldloc.1
	IL_72c9: ldfld class CardPointer GamePlayer::Pointer
	IL_72ce: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_72d3: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_72d8: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_72dd: stfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::movedCardOffset

	// 		if ((bool)gamePlayer.movedCard)
	IL_72e2: ldloc.1
	IL_72e3: ldfld class InGameCard GamePlayer::movedCard
	IL_72e8: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_72ed: brfalse IL_745b

	// 			gamePlayer.mouseButtonDownTimer += Time.deltaTime;
	IL_72f2: ldloc.1
	IL_72f3: ldloc.1
	IL_72f4: ldfld float32 GamePlayer::mouseButtonDownTimer
	IL_72f9: call float32 [UnityEngine.CoreModule]UnityEngine.Time::get_deltaTime()
	IL_72fe: add
	IL_72ff: stfld float32 GamePlayer::mouseButtonDownTimer
	// 			if (!QuitOnBack.isOnAndroid)
	IL_7304: ldsfld bool QuitOnBack::isOnAndroid
	IL_7309: brtrue.s IL_733b

	// 				gamePlayer.movedCard.transform.position = gamePlayer.Pointer.transform.position + gamePlayer.movedCardOffset;
	IL_730b: ldloc.1
	IL_730c: ldfld class InGameCard GamePlayer::movedCard
	IL_7311: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_7316: ldloc.1
	IL_7317: ldfld class CardPointer GamePlayer::Pointer
	IL_731c: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_7321: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_7326: ldloc.1
	IL_7327: ldfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::movedCardOffset
	IL_732c: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_7331: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 			else if (gamePlayer.mouseButtonDownTimer >= 0.2f && gamePlayer.movedCard.Graphics.Playable)
	IL_7336: br IL_7494

	IL_733b: ldloc.1
	IL_733c: ldfld float32 GamePlayer::mouseButtonDownTimer
	IL_7341: ldc.r4 0.2
	IL_7346: blt.un IL_7494

	IL_734b: ldloc.1
	IL_734c: ldfld class InGameCard GamePlayer::movedCard
	IL_7351: ldfld class CardGraphics InGameCard::Graphics
	IL_7356: callvirt instance bool CardGraphics::get_Playable()
	IL_735b: brfalse IL_7494

	// 				TargetTypes targeting = gamePlayer.movedCard.Model.Targeting;
	IL_7360: ldloc.1
	IL_7361: ldfld class InGameCard GamePlayer::movedCard
	IL_7366: ldfld class Card InGameCard::Model
	IL_736b: ldfld valuetype TargetTypes Card::Targeting
	IL_7370: stloc.s 43
	// 				if (targeting == TargetTypes.OneEnemy || targeting == TargetTypes.AreaOfEffect)
	IL_7372: ldloc.s 43
	IL_7374: ldc.i4.1
	IL_7375: beq.s IL_737c

	IL_7377: ldloc.s 43
	IL_7379: ldc.i4.4
	IL_737a: bne.un.s IL_73e2

	// 					if ((bool)gamePlayer.SelectTargetText)
	IL_737c: ldloc.1
	IL_737d: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_7382: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_7387: brfalse IL_7433

	// 						gamePlayer.SelectTargetText.SetActive(value: true);
	IL_738c: ldloc.1
	IL_738d: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_7392: ldc.i4.1
	IL_7393: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// 						gamePlayer.selectTargetTrueText.text = "Drag to a target";
	IL_7398: ldloc.1
	IL_7399: ldfld class [UnityEngine.UI]UnityEngine.UI.Text GamePlayer::selectTargetTrueText
	IL_739e: ldstr "Drag to a target"
	IL_73a3: callvirt instance void [UnityEngine.UI]UnityEngine.UI.Text::set_text(string)
	// 						if (gamePlayer.movedCardInitialPos.x - gamePlayer.MobilePlayedCardPos.transform.position.x > 0f)
	IL_73a8: ldloc.1
	IL_73a9: ldflda valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 GamePlayer::movedCardInitialPos
	IL_73ae: ldfld float32 [UnityEngine.CoreModule]UnityEngine.Vector2::x
	IL_73b3: ldloc.1
	IL_73b4: ldfld class [UnityEngine.Physics2DModule]UnityEngine.BoxCollider2D GamePlayer::MobilePlayedCardPos
	IL_73b9: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_73be: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_73c3: ldfld float32 [UnityEngine.CoreModule]UnityEngine.Vector3::x
	IL_73c8: sub
	IL_73c9: ldc.r4 0.0
	IL_73ce: ble.un.s IL_73d9

	// 							gamePlayer.AlignDragText(0);
	IL_73d0: ldloc.1
	IL_73d1: ldc.i4.0
	IL_73d2: call instance void GamePlayer::AlignDragText(int32)
	// 							gamePlayer.AlignDragText(2);
	IL_73d7: br.s IL_7433

	IL_73d9: ldloc.1
	IL_73da: ldc.i4.2
	IL_73db: call instance void GamePlayer::AlignDragText(int32)
	// 				else if ((bool)gamePlayer.MobileDragUpText)
	IL_73e0: br.s IL_7433

	IL_73e2: ldloc.1
	IL_73e3: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::MobileDragUpText
	IL_73e8: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_73ed: brfalse.s IL_7433

	// 					gamePlayer.MobileDragUpText.SetActive(value: true);
	IL_73ef: ldloc.1
	IL_73f0: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::MobileDragUpText
	IL_73f5: ldc.i4.1
	IL_73f6: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// 					if (gamePlayer.movedCardInitialPos.x - gamePlayer.MobilePlayedCardPos.transform.position.x > 0f)
	IL_73fb: ldloc.1
	IL_73fc: ldflda valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 GamePlayer::movedCardInitialPos
	IL_7401: ldfld float32 [UnityEngine.CoreModule]UnityEngine.Vector2::x
	IL_7406: ldloc.1
	IL_7407: ldfld class [UnityEngine.Physics2DModule]UnityEngine.BoxCollider2D GamePlayer::MobilePlayedCardPos
	IL_740c: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_7411: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_7416: ldfld float32 [UnityEngine.CoreModule]UnityEngine.Vector3::x
	IL_741b: sub
	IL_741c: ldc.r4 0.0
	IL_7421: ble.un.s IL_742c

	// 						gamePlayer.AlignDragText(0);
	IL_7423: ldloc.1
	IL_7424: ldc.i4.0
	IL_7425: call instance void GamePlayer::AlignDragText(int32)
	// 						gamePlayer.AlignDragText(2);
	IL_742a: br.s IL_7433

	IL_742c: ldloc.1
	IL_742d: ldc.i4.2
	IL_742e: call instance void GamePlayer::AlignDragText(int32)

	// 				if ((bool)gamePlayer.discardHint && !gamePlayer.discardHint.SelectedCard)
	IL_7433: ldloc.1
	IL_7434: ldfld class DiscardHint GamePlayer::discardHint
	IL_7439: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_743e: brfalse.s IL_7494

	IL_7440: ldloc.1
	IL_7441: ldfld class DiscardHint GamePlayer::discardHint
	IL_7446: callvirt instance bool DiscardHint::get_SelectedCard()
	IL_744b: brtrue.s IL_7494

	// 					gamePlayer.discardHint.SelectedCard = true;
	IL_744d: ldloc.1
	IL_744e: ldfld class DiscardHint GamePlayer::discardHint
	IL_7453: ldc.i4.1
	IL_7454: callvirt instance void DiscardHint::set_SelectedCard(bool)
	// 		else if (QuitOnBack.isOnAndroid)
	IL_7459: br.s IL_7494

	IL_745b: ldsfld bool QuitOnBack::isOnAndroid
	IL_7460: brfalse.s IL_7494

	// 			if ((bool)gamePlayer.SelectTargetText)
	IL_7462: ldloc.1
	IL_7463: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_7468: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_746d: brfalse.s IL_747b

	// 				gamePlayer.SelectTargetText.SetActive(value: false);
	IL_746f: ldloc.1
	IL_7470: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::SelectTargetText
	IL_7475: ldc.i4.0
	IL_7476: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)

	// 			if ((bool)gamePlayer.MobileDragUpText)
	IL_747b: ldloc.1
	IL_747c: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::MobileDragUpText
	IL_7481: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_7486: brfalse.s IL_7494

	// 				gamePlayer.MobileDragUpText.SetActive(value: false);
	IL_7488: ldloc.1
	IL_7489: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::MobileDragUpText
	IL_748e: ldc.i4.0
	IL_748f: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)

	// 		if (Input.GetMouseButtonUp(0) && (bool)gamePlayer.movedCard)
	IL_7494: ldc.i4.0
	IL_7495: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButtonUp(int32)
	IL_749a: brfalse IL_7bc1

	IL_749f: ldloc.1
	IL_74a0: ldfld class InGameCard GamePlayer::movedCard
	IL_74a5: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_74aa: brfalse IL_7bc1

	// 			if (Vector2.SqrMagnitude(gamePlayer.movedCardInitialPos - (Vector2)gamePlayer.movedCard.transform.position) <= 0.09f && gamePlayer.mouseButtonDownTimer < 0.3f)
	IL_74af: ldloc.1
	IL_74b0: ldfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 GamePlayer::movedCardInitialPos
	IL_74b5: ldloc.1
	IL_74b6: ldfld class InGameCard GamePlayer::movedCard
	IL_74bb: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_74c0: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_74c5: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Implicit(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_74ca: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector2, valuetype [UnityEngine.CoreModule]UnityEngine.Vector2)
	IL_74cf: call float32 [UnityEngine.CoreModule]UnityEngine.Vector2::SqrMagnitude(valuetype [UnityEngine.CoreModule]UnityEngine.Vector2)
	IL_74d4: ldc.r4 0.09
	IL_74d9: bgt.un IL_768e

	IL_74de: ldloc.1
	IL_74df: ldfld float32 GamePlayer::mouseButtonDownTimer
	IL_74e4: ldc.r4 0.3
	IL_74e9: bge.un IL_768e

	// 				if (gamePlayer.movedCard.Model.PlayedAt != PlayMoments.OnAttack && gamePlayer.CanAffordCard(gamePlayer.movedCard) && (!gamePlayer.movedCard.Model.CannotBlockRangedAttacks || !<currentEnemy>5__2.Model.RangedAttack))
	IL_74ee: ldloc.1
	IL_74ef: ldfld class InGameCard GamePlayer::movedCard
	IL_74f4: ldfld class Card InGameCard::Model
	IL_74f9: ldfld valuetype PlayMoments Card::PlayedAt
	IL_74fe: brfalse.s IL_7569

	IL_7500: ldloc.1
	IL_7501: ldloc.1
	IL_7502: ldfld class InGameCard GamePlayer::movedCard
	IL_7507: call instance bool GamePlayer::CanAffordCard(class InGameCard)
	IL_750c: brfalse.s IL_7569

	// (no C# code)
	IL_750e: ldloc.1
	IL_750f: ldfld class InGameCard GamePlayer::movedCard
	IL_7514: ldfld class Card InGameCard::Model
	IL_7519: ldfld bool Card::CannotBlockRangedAttacks
	IL_751e: brfalse.s IL_7532

	// 					<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayDefenseCard(gamePlayer.movedCard, <currentEnemy>5__2, -1, specialUse: false, ignoreChain: false));
	IL_7520: ldarg.0
	IL_7521: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_7526: ldfld class Enemy InGameEnemy::Model
	IL_752b: ldfld bool Enemy::RangedAttack
	IL_7530: brtrue.s IL_7569

	IL_7532: ldarg.0
	IL_7533: ldloc.1
	IL_7534: ldloc.1
	IL_7535: ldloc.1
	IL_7536: ldfld class InGameCard GamePlayer::movedCard
	IL_753b: ldarg.0
	IL_753c: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_7541: ldc.i4.m1
	IL_7542: ldc.i4.0
	IL_7543: ldc.i4.0
	IL_7544: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayDefenseCard(class InGameCard, class InGameEnemy, int32, bool, bool)
	IL_7549: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_754e: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 					<>1__state = 88;
	IL_7553: ldarg.0
	IL_7554: ldc.i4.s 88
	IL_7556: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 					return true;
	IL_755b: ldc.i4.1
	IL_755c: ret

	// 		<>1__state = -1;
	IL_755d: ldarg.0
	IL_755e: ldc.i4.m1
	IL_755f: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		goto IL_7b3f;
	IL_7564: br IL_7b3f

	// 				if (gamePlayer.movedCard.Model.PlayedAt == PlayMoments.OnAttack)
	IL_7569: ldloc.1
	IL_756a: ldfld class InGameCard GamePlayer::movedCard
	IL_756f: ldfld class Card InGameCard::Model
	IL_7574: ldfld valuetype PlayMoments Card::PlayedAt
	IL_7579: brtrue.s IL_75d9

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.NotEnoughStat, "Offensive card", gamePlayer.movedCard.Graphics.EffectsOriginPos.position + new Vector3(0f, gamePlayer.movedCard.Graphics.Height * 0.6f, 0f)));
	IL_757b: ldloc.1
	IL_757c: ldloc.1
	IL_757d: ldloc.1
	IL_757e: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_7583: ldfld class AnimatedText TextObjects::NotEnoughStat
	IL_7588: ldstr "Offensive card"
	IL_758d: ldloc.1
	IL_758e: ldfld class InGameCard GamePlayer::movedCard
	IL_7593: ldfld class CardGraphics InGameCard::Graphics
	IL_7598: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform CardGraphics::EffectsOriginPos
	IL_759d: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_75a2: ldc.r4 0.0
	IL_75a7: ldloc.1
	IL_75a8: ldfld class InGameCard GamePlayer::movedCard
	IL_75ad: ldfld class CardGraphics InGameCard::Graphics
	IL_75b2: callvirt instance float32 CardGraphics::get_Height()
	IL_75b7: ldc.r4 0.6
	IL_75bc: mul
	IL_75bd: ldc.r4 0.0
	IL_75c2: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_75c7: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_75cc: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_75d1: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_75d6: pop
	// 				else if (gamePlayer.movedCard.Model.CannotBlockRangedAttacks && <currentEnemy>5__2.Model.RangedAttack)
	IL_75d7: br.s IL_763f

	IL_75d9: ldloc.1
	IL_75da: ldfld class InGameCard GamePlayer::movedCard
	IL_75df: ldfld class Card InGameCard::Model
	IL_75e4: ldfld bool Card::CannotBlockRangedAttacks
	IL_75e9: brfalse.s IL_762c

	IL_75eb: ldarg.0
	IL_75ec: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_75f1: ldfld class Enemy InGameEnemy::Model
	IL_75f6: ldfld bool Enemy::RangedAttack
	IL_75fb: brfalse.s IL_762c

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.NotEnoughStat, "Cannot block\nranged attacks", gamePlayer.movedCard.Graphics.EffectsOriginPos));
	IL_75fd: ldloc.1
	IL_75fe: ldloc.1
	IL_75ff: ldloc.1
	IL_7600: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_7605: ldfld class AnimatedText TextObjects::NotEnoughStat
	IL_760a: ldstr "Cannot block\nranged attacks"
	IL_760f: ldloc.1
	IL_7610: ldfld class InGameCard GamePlayer::movedCard
	IL_7615: ldfld class CardGraphics InGameCard::Graphics
	IL_761a: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform CardGraphics::EffectsOriginPos
	IL_761f: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, class [UnityEngine.CoreModule]UnityEngine.Transform)
	IL_7624: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_7629: pop
	// 					gamePlayer.StartCoroutine(gamePlayer.DisplayShortages(gamePlayer.movedCard));
	IL_762a: br.s IL_763f

	IL_762c: ldloc.1
	IL_762d: ldloc.1
	IL_762e: ldloc.1
	IL_762f: ldfld class InGameCard GamePlayer::movedCard
	IL_7634: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::DisplayShortages(class InGameCard)
	IL_7639: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_763e: pop

	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.movedCard.gameObject, gamePlayer.CalculateCardPos(gamePlayer.PlayerHand.IndexOf(gamePlayer.movedCard)), gamePlayer.CardTravellingTime));
	IL_763f: ldarg.0
	IL_7640: ldloc.1
	IL_7641: ldloc.1
	IL_7642: ldfld class InGameCard GamePlayer::movedCard
	IL_7647: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_764c: ldloc.1
	IL_764d: ldloc.1
	IL_764e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_7653: ldloc.1
	IL_7654: ldfld class InGameCard GamePlayer::movedCard
	IL_7659: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::IndexOf(!0)
	IL_765e: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_7663: ldloc.1
	IL_7664: ldfld float32 GamePlayer::CardTravellingTime
	IL_7669: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_766e: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_7673: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 89;
	IL_7678: ldarg.0
	IL_7679: ldc.i4.s 89
	IL_767b: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_7680: ldc.i4.1
	IL_7681: ret

	// 		<>1__state = -1;
	IL_7682: ldarg.0
	IL_7683: ldc.i4.m1
	IL_7684: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		goto IL_7b3f;
	IL_7689: br IL_7b3f

	// 			if (gamePlayer.PlayedCardPos.GetComponent<BoxCollider2D>().OverlapPoint(gamePlayer.movedCard.transform.position) || (bool)gamePlayer.Pointer.SelectedEnemy || (QuitOnBack.isOnAndroid && gamePlayer.MobilePlayedCardPos.OverlapPoint(gamePlayer.Pointer.transform.position) && gamePlayer.MobileDragUpText.activeInHierarchy))
	IL_768e: ldloc.1
	IL_768f: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_7694: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.Component::GetComponent<class [UnityEngine.Physics2DModule]UnityEngine.BoxCollider2D>()
	IL_7699: ldloc.1
	IL_769a: ldfld class InGameCard GamePlayer::movedCard
	IL_769f: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_76a4: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_76a9: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Implicit(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_76ae: callvirt instance bool [UnityEngine.Physics2DModule]UnityEngine.Collider2D::OverlapPoint(valuetype [UnityEngine.CoreModule]UnityEngine.Vector2)
	IL_76b3: brtrue.s IL_7706

	IL_76b5: ldloc.1
	IL_76b6: ldfld class CardPointer GamePlayer::Pointer
	IL_76bb: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_76c0: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_76c5: brtrue.s IL_7706

	// (no C# code)
	IL_76c7: ldsfld bool QuitOnBack::isOnAndroid
	IL_76cc: brfalse IL_78a4

	IL_76d1: ldloc.1
	IL_76d2: ldfld class [UnityEngine.Physics2DModule]UnityEngine.BoxCollider2D GamePlayer::MobilePlayedCardPos
	IL_76d7: ldloc.1
	IL_76d8: ldfld class CardPointer GamePlayer::Pointer
	IL_76dd: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_76e2: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_76e7: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Implicit(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_76ec: callvirt instance bool [UnityEngine.Physics2DModule]UnityEngine.Collider2D::OverlapPoint(valuetype [UnityEngine.CoreModule]UnityEngine.Vector2)
	IL_76f1: brfalse IL_78a4

	// 				if (gamePlayer.movedCard.Model.PlayedAt != PlayMoments.OnAttack && gamePlayer.CanAffordCard(gamePlayer.movedCard) && (!gamePlayer.movedCard.Model.CannotBlockRangedAttacks || !<currentEnemy>5__2.Model.RangedAttack))
	IL_76f6: ldloc.1
	IL_76f7: ldfld class [UnityEngine.CoreModule]UnityEngine.GameObject GamePlayer::MobileDragUpText
	IL_76fc: callvirt instance bool [UnityEngine.CoreModule]UnityEngine.GameObject::get_activeInHierarchy()
	IL_7701: brfalse IL_78a4

	IL_7706: ldloc.1
	IL_7707: ldfld class InGameCard GamePlayer::movedCard
	IL_770c: ldfld class Card InGameCard::Model
	IL_7711: ldfld valuetype PlayMoments Card::PlayedAt
	IL_7716: brfalse IL_77ae

	IL_771b: ldloc.1
	IL_771c: ldloc.1
	IL_771d: ldfld class InGameCard GamePlayer::movedCard
	IL_7722: call instance bool GamePlayer::CanAffordCard(class InGameCard)
	IL_7727: brfalse IL_77ae

	// (no C# code)
	IL_772c: ldloc.1
	IL_772d: ldfld class InGameCard GamePlayer::movedCard
	IL_7732: ldfld class Card InGameCard::Model
	IL_7737: ldfld bool Card::CannotBlockRangedAttacks
	IL_773c: brfalse.s IL_7750

	// 					if ((bool)gamePlayer.Pointer.SelectedEnemy && QuitOnBack.isOnAndroid)
	IL_773e: ldarg.0
	IL_773f: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_7744: ldfld class Enemy InGameEnemy::Model
	IL_7749: ldfld bool Enemy::RangedAttack
	IL_774e: brtrue.s IL_77ae

	IL_7750: ldloc.1
	IL_7751: ldfld class CardPointer GamePlayer::Pointer
	IL_7756: callvirt instance class InGameEnemy CardPointer::get_SelectedEnemy()
	IL_775b: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_7760: brfalse.s IL_7770

	IL_7762: ldsfld bool QuitOnBack::isOnAndroid
	IL_7767: brfalse.s IL_7770

	// 						gamePlayer.draggedOnEnemy = true;
	IL_7769: ldloc.1
	IL_776a: ldc.i4.1
	IL_776b: stfld bool GamePlayer::draggedOnEnemy

	// 					<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayDefenseCard(gamePlayer.movedCard, <currentEnemy>5__2, -1, specialUse: false, ignoreChain: false));
	IL_7770: ldarg.0
	IL_7771: ldloc.1
	IL_7772: ldloc.1
	IL_7773: ldloc.1
	IL_7774: ldfld class InGameCard GamePlayer::movedCard
	IL_7779: ldarg.0
	IL_777a: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_777f: ldc.i4.m1
	IL_7780: ldc.i4.0
	IL_7781: ldc.i4.0
	IL_7782: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayDefenseCard(class InGameCard, class InGameEnemy, int32, bool, bool)
	IL_7787: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_778c: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 					<>1__state = 90;
	IL_7791: ldarg.0
	IL_7792: ldc.i4.s 90
	IL_7794: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 					return true;
	IL_7799: ldc.i4.1
	IL_779a: ret

	// 		<>1__state = -1;
	IL_779b: ldarg.0
	IL_779c: ldc.i4.m1
	IL_779d: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		gamePlayer.draggedOnEnemy = false;
	IL_77a2: ldloc.1
	IL_77a3: ldc.i4.0
	IL_77a4: stfld bool GamePlayer::draggedOnEnemy
	// 		goto IL_7b3f;
	IL_77a9: br IL_7b3f

	// 				if (gamePlayer.movedCard.Model.PlayedAt == PlayMoments.OnAttack)
	IL_77ae: ldloc.1
	IL_77af: ldfld class InGameCard GamePlayer::movedCard
	IL_77b4: ldfld class Card InGameCard::Model
	IL_77b9: ldfld valuetype PlayMoments Card::PlayedAt
	IL_77be: brtrue.s IL_77ef

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.NotEnoughStat, "Offensive card", gamePlayer.movedCard.Graphics.EffectsOriginPos));
	IL_77c0: ldloc.1
	IL_77c1: ldloc.1
	IL_77c2: ldloc.1
	IL_77c3: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_77c8: ldfld class AnimatedText TextObjects::NotEnoughStat
	IL_77cd: ldstr "Offensive card"
	IL_77d2: ldloc.1
	IL_77d3: ldfld class InGameCard GamePlayer::movedCard
	IL_77d8: ldfld class CardGraphics InGameCard::Graphics
	IL_77dd: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform CardGraphics::EffectsOriginPos
	IL_77e2: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, class [UnityEngine.CoreModule]UnityEngine.Transform)
	IL_77e7: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_77ec: pop
	// 				else if (gamePlayer.movedCard.Model.CannotBlockRangedAttacks && <currentEnemy>5__2.Model.RangedAttack)
	IL_77ed: br.s IL_7855

	IL_77ef: ldloc.1
	IL_77f0: ldfld class InGameCard GamePlayer::movedCard
	IL_77f5: ldfld class Card InGameCard::Model
	IL_77fa: ldfld bool Card::CannotBlockRangedAttacks
	IL_77ff: brfalse.s IL_7842

	IL_7801: ldarg.0
	IL_7802: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_7807: ldfld class Enemy InGameEnemy::Model
	IL_780c: ldfld bool Enemy::RangedAttack
	IL_7811: brfalse.s IL_7842

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.NotEnoughStat, "Cannot block\nranged attacks", gamePlayer.movedCard.Graphics.EffectsOriginPos));
	IL_7813: ldloc.1
	IL_7814: ldloc.1
	IL_7815: ldloc.1
	IL_7816: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_781b: ldfld class AnimatedText TextObjects::NotEnoughStat
	IL_7820: ldstr "Cannot block\nranged attacks"
	IL_7825: ldloc.1
	IL_7826: ldfld class InGameCard GamePlayer::movedCard
	IL_782b: ldfld class CardGraphics InGameCard::Graphics
	IL_7830: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform CardGraphics::EffectsOriginPos
	IL_7835: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, class [UnityEngine.CoreModule]UnityEngine.Transform)
	IL_783a: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_783f: pop
	// 					gamePlayer.StartCoroutine(gamePlayer.DisplayShortages(gamePlayer.movedCard));
	IL_7840: br.s IL_7855

	IL_7842: ldloc.1
	IL_7843: ldloc.1
	IL_7844: ldloc.1
	IL_7845: ldfld class InGameCard GamePlayer::movedCard
	IL_784a: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::DisplayShortages(class InGameCard)
	IL_784f: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_7854: pop

	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.movedCard.gameObject, gamePlayer.CalculateCardPos(gamePlayer.PlayerHand.IndexOf(gamePlayer.movedCard)), gamePlayer.CardTravellingTime));
	IL_7855: ldarg.0
	IL_7856: ldloc.1
	IL_7857: ldloc.1
	IL_7858: ldfld class InGameCard GamePlayer::movedCard
	IL_785d: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_7862: ldloc.1
	IL_7863: ldloc.1
	IL_7864: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_7869: ldloc.1
	IL_786a: ldfld class InGameCard GamePlayer::movedCard
	IL_786f: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::IndexOf(!0)
	IL_7874: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_7879: ldloc.1
	IL_787a: ldfld float32 GamePlayer::CardTravellingTime
	IL_787f: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_7884: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_7889: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 91;
	IL_788e: ldarg.0
	IL_788f: ldc.i4.s 91
	IL_7891: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_7896: ldc.i4.1
	IL_7897: ret

	// 		<>1__state = -1;
	IL_7898: ldarg.0
	IL_7899: ldc.i4.m1
	IL_789a: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		goto IL_7b3f;
	IL_789f: br IL_7b3f

	// 			if ((gamePlayer.DiscardCardPos.GetComponent<BoxCollider2D>().OverlapPoint(gamePlayer.movedCard.transform.position) || (QuitOnBack.isOnAndroid && gamePlayer.DiscardCardPos.GetComponent<BoxCollider2D>().OverlapPoint(gamePlayer.Pointer.transform.position))) && (!gamePlayer.TutorialSetup.TutorialActive || gamePlayer.TutorialSetup.TutorialStep >= 9))
	IL_78a4: ldloc.1
	IL_78a5: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::DiscardCardPos
	IL_78aa: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.Component::GetComponent<class [UnityEngine.Physics2DModule]UnityEngine.BoxCollider2D>()
	IL_78af: ldloc.1
	IL_78b0: ldfld class InGameCard GamePlayer::movedCard
	IL_78b5: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_78ba: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_78bf: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Implicit(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_78c4: callvirt instance bool [UnityEngine.Physics2DModule]UnityEngine.Collider2D::OverlapPoint(valuetype [UnityEngine.CoreModule]UnityEngine.Vector2)
	IL_78c9: brtrue.s IL_78ff

	IL_78cb: ldsfld bool QuitOnBack::isOnAndroid
	IL_78d0: brfalse IL_7af5

	// (no C# code)
	IL_78d5: ldloc.1
	IL_78d6: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::DiscardCardPos
	IL_78db: callvirt instance !!0 [UnityEngine.CoreModule]UnityEngine.Component::GetComponent<class [UnityEngine.Physics2DModule]UnityEngine.BoxCollider2D>()
	IL_78e0: ldloc.1
	IL_78e1: ldfld class CardPointer GamePlayer::Pointer
	IL_78e6: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_78eb: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_78f0: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Implicit(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_78f5: callvirt instance bool [UnityEngine.Physics2DModule]UnityEngine.Collider2D::OverlapPoint(valuetype [UnityEngine.CoreModule]UnityEngine.Vector2)
	IL_78fa: brfalse IL_7af5

	IL_78ff: ldloc.1
	IL_7900: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_7905: ldfld bool TutorialObjects::TutorialActive
	IL_790a: brfalse.s IL_791e

	// 				gamePlayer.CanDoMulligan = false;
	IL_790c: ldloc.1
	IL_790d: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_7912: ldfld int32 TutorialObjects::TutorialStep
	IL_7917: ldc.i4.s 9
	IL_7919: blt IL_7af5

	IL_791e: ldloc.1
	IL_791f: ldc.i4.0
	IL_7920: stfld bool GamePlayer::CanDoMulligan
	// 				gamePlayer.movedCard.Graphics.StartDiscardParticles();
	IL_7925: ldloc.1
	IL_7926: ldfld class InGameCard GamePlayer::movedCard
	IL_792b: ldfld class CardGraphics InGameCard::Graphics
	IL_7930: callvirt instance void CardGraphics::StartDiscardParticles()
	// 				gamePlayer.StartCoroutine(CardAnimations.Shrink(gamePlayer.movedCard.Graphics.gameObject, gamePlayer.CardTravellingTime));
	IL_7935: ldloc.1
	IL_7936: ldloc.1
	IL_7937: ldfld class InGameCard GamePlayer::movedCard
	IL_793c: ldfld class CardGraphics InGameCard::Graphics
	IL_7941: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_7946: ldloc.1
	IL_7947: ldfld float32 GamePlayer::CardTravellingTime
	IL_794c: call class [netstandard]System.Collections.IEnumerator CardAnimations::Shrink(class [UnityEngine.CoreModule]UnityEngine.GameObject, float32)
	IL_7951: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_7956: pop
	// 				if ((bool)gamePlayer.SoundObjects.DiscardCard)
	IL_7957: ldloc.1
	IL_7958: ldfld class GameSounds GamePlayer::SoundObjects
	IL_795d: ldfld class RandomSoundPlay GameSounds::DiscardCard
	IL_7962: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_7967: brfalse.s IL_7979

	// 					gamePlayer.SoundObjects.DiscardCard.PlaySound();
	IL_7969: ldloc.1
	IL_796a: ldfld class GameSounds GamePlayer::SoundObjects
	IL_796f: ldfld class RandomSoundPlay GameSounds::DiscardCard
	IL_7974: callvirt instance void RandomSoundPlay::PlaySound()

	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.movedCard.gameObject, gamePlayer.DiscardCardPos.position, gamePlayer.CardTravellingTime));
	IL_7979: ldarg.0
	IL_797a: ldloc.1
	IL_797b: ldloc.1
	IL_797c: ldfld class InGameCard GamePlayer::movedCard
	IL_7981: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_7986: ldloc.1
	IL_7987: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::DiscardCardPos
	IL_798c: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_7991: ldloc.1
	IL_7992: ldfld float32 GamePlayer::CardTravellingTime
	IL_7997: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_799c: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_79a1: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 92;
	IL_79a6: ldarg.0
	IL_79a7: ldc.i4.s 92
	IL_79a9: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_79ae: ldc.i4.1
	IL_79af: ret

	// 		<>1__state = -1;
	IL_79b0: ldarg.0
	IL_79b1: ldc.i4.m1
	IL_79b2: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		gamePlayer.movedCard.Graphics.StopDiscardParticles();
	IL_79b7: ldloc.1
	IL_79b8: ldfld class InGameCard GamePlayer::movedCard
	IL_79bd: ldfld class CardGraphics InGameCard::Graphics
	IL_79c2: callvirt instance void CardGraphics::StopDiscardParticles()
	// 		gamePlayer.PlayerHand.Remove(gamePlayer.movedCard);
	IL_79c7: ldloc.1
	IL_79c8: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_79cd: ldloc.1
	IL_79ce: ldfld class InGameCard GamePlayer::movedCard
	IL_79d3: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameCard>::Remove(!0)
	IL_79d8: pop
	// 		gamePlayer.movedCard.transform.position = gamePlayer.DeckPos.position;
	IL_79d9: ldloc.1
	IL_79da: ldfld class InGameCard GamePlayer::movedCard
	IL_79df: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_79e4: ldloc.1
	IL_79e5: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::DeckPos
	IL_79ea: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_79ef: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_position(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 		gamePlayer.movedCard.Graphics.gameObject.SetActive(value: false);
	IL_79f4: ldloc.1
	IL_79f5: ldfld class InGameCard GamePlayer::movedCard
	IL_79fa: ldfld class CardGraphics InGameCard::Graphics
	IL_79ff: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_7a04: ldc.i4.0
	IL_7a05: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)
	// 		gamePlayer.PlayedCards.Add(gamePlayer.movedCard);
	IL_7a0a: ldloc.1
	IL_7a0b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayedCards
	IL_7a10: ldloc.1
	IL_7a11: ldfld class InGameCard GamePlayer::movedCard
	IL_7a16: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class InGameCard>::Add(!0)
	// 		if (gamePlayer.PlayerHand.Count > 0)
	IL_7a1b: ldloc.1
	IL_7a1c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_7a21: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_7a26: ldc.i4.0
	IL_7a27: ble IL_7b3f

	// 			<h>5__8 = 0;
	IL_7a2c: ldarg.0
	IL_7a2d: ldc.i4.0
	IL_7a2e: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	// 			goto IL_7add;
	IL_7a33: br IL_7add

	// 			if (<h>5__8 == gamePlayer.PlayerHand.Count - 1)
	IL_7a38: ldarg.0
	IL_7a39: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_7a3e: ldloc.1
	IL_7a3f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_7a44: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_7a49: ldc.i4.1
	IL_7a4a: sub
	IL_7a4b: bne.un.s IL_7a99

	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.PlayerHand[<h>5__8].gameObject, gamePlayer.CalculateCardPos(<h>5__8), gamePlayer.CardTravellingTime));
	IL_7a4d: ldarg.0
	IL_7a4e: ldloc.1
	IL_7a4f: ldloc.1
	IL_7a50: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_7a55: ldarg.0
	IL_7a56: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_7a5b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_7a60: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_7a65: ldloc.1
	IL_7a66: ldarg.0
	IL_7a67: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_7a6c: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_7a71: ldloc.1
	IL_7a72: ldfld float32 GamePlayer::CardTravellingTime
	IL_7a77: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_7a7c: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_7a81: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 93;
	IL_7a86: ldarg.0
	IL_7a87: ldc.i4.s 93
	IL_7a89: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_7a8e: ldc.i4.1
	IL_7a8f: ret

	// 		<>1__state = -1;
	IL_7a90: ldarg.0
	IL_7a91: ldc.i4.m1
	IL_7a92: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		goto IL_7acd;
	IL_7a97: br.s IL_7acd

	// 			gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.PlayerHand[<h>5__8].gameObject, gamePlayer.CalculateCardPos(<h>5__8), gamePlayer.CardTravellingTime));
	IL_7a99: ldloc.1
	IL_7a9a: ldloc.1
	IL_7a9b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_7aa0: ldarg.0
	IL_7aa1: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_7aa6: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Item(int32)
	IL_7aab: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_7ab0: ldloc.1
	IL_7ab1: ldarg.0
	IL_7ab2: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_7ab7: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_7abc: ldloc.1
	IL_7abd: ldfld float32 GamePlayer::CardTravellingTime
	IL_7ac2: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_7ac7: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_7acc: pop

	// 		<h>5__8++;
	IL_7acd: ldarg.0
	IL_7ace: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_7ad3: stloc.3
	// 		if (<h>5__8 < gamePlayer.PlayerHand.Count)
	IL_7ad4: ldarg.0
	IL_7ad5: ldloc.3
	IL_7ad6: ldc.i4.1
	IL_7ad7: add
	IL_7ad8: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'

	IL_7add: ldarg.0
	IL_7ade: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_7ae3: ldloc.1
	IL_7ae4: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_7ae9: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::get_Count()
	IL_7aee: blt IL_7a38

	// 		goto IL_7b3f;
	IL_7af3: br.s IL_7b3f

	// 			<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(gamePlayer.movedCard.gameObject, gamePlayer.CalculateCardPos(gamePlayer.PlayerHand.IndexOf(gamePlayer.movedCard)), gamePlayer.CardTravellingTime));
	IL_7af5: ldarg.0
	IL_7af6: ldloc.1
	IL_7af7: ldloc.1
	IL_7af8: ldfld class InGameCard GamePlayer::movedCard
	IL_7afd: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_7b02: ldloc.1
	IL_7b03: ldloc.1
	IL_7b04: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameCard> GamePlayer::PlayerHand
	IL_7b09: ldloc.1
	IL_7b0a: ldfld class InGameCard GamePlayer::movedCard
	IL_7b0f: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameCard>::IndexOf(!0)
	IL_7b14: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateCardPos(int32)
	IL_7b19: ldloc.1
	IL_7b1a: ldfld float32 GamePlayer::CardTravellingTime
	IL_7b1f: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_7b24: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_7b29: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 			<>1__state = 94;
	IL_7b2e: ldarg.0
	IL_7b2f: ldc.i4.s 94
	IL_7b31: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 			return true;
	IL_7b36: ldc.i4.1
	IL_7b37: ret

	// 		<>1__state = -1;
	IL_7b38: ldarg.0
	IL_7b39: ldc.i4.m1
	IL_7b3a: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'

	// 		if ((bool)gamePlayer.alternateMovedCard && Input.GetMouseButton(0))
	IL_7b3f: ldloc.1
	IL_7b40: ldfld class InGameCard GamePlayer::alternateMovedCard
	IL_7b45: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_7b4a: brfalse.s IL_7ba8

	IL_7b4c: ldc.i4.0
	IL_7b4d: call bool [UnityEngine.InputLegacyModule]UnityEngine.Input::GetMouseButton(int32)
	IL_7b52: brfalse.s IL_7ba8

	// 			gamePlayer.movedCard = gamePlayer.alternateMovedCard;
	IL_7b54: ldloc.1
	IL_7b55: ldloc.1
	IL_7b56: ldfld class InGameCard GamePlayer::alternateMovedCard
	IL_7b5b: stfld class InGameCard GamePlayer::movedCard
	// 			gamePlayer.movedCardInitialPos = gamePlayer.movedCard.transform.position;
	IL_7b60: ldloc.1
	IL_7b61: ldloc.1
	IL_7b62: ldfld class InGameCard GamePlayer::movedCard
	IL_7b67: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_7b6c: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_7b71: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 [UnityEngine.CoreModule]UnityEngine.Vector2::op_Implicit(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_7b76: stfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector2 GamePlayer::movedCardInitialPos
	// 			gamePlayer.movedCardOffset = gamePlayer.movedCard.transform.position - gamePlayer.Pointer.transform.position;
	IL_7b7b: ldloc.1
	IL_7b7c: ldloc.1
	IL_7b7d: ldfld class InGameCard GamePlayer::movedCard
	IL_7b82: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_7b87: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_7b8c: ldloc.1
	IL_7b8d: ldfld class CardPointer GamePlayer::Pointer
	IL_7b92: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_7b97: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_7b9c: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_7ba1: stfld valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::movedCardOffset
	// 			gamePlayer.movedCard = null;
	IL_7ba6: br.s IL_7baf

	IL_7ba8: ldloc.1
	IL_7ba9: ldnull
	IL_7baa: stfld class InGameCard GamePlayer::movedCard

	// 		gamePlayer.alternateMovedCard = null;
	IL_7baf: ldloc.1
	IL_7bb0: ldnull
	IL_7bb1: stfld class InGameCard GamePlayer::alternateMovedCard
	// 		gamePlayer.mouseButtonDownTimer = 0f;
	IL_7bb6: ldloc.1
	IL_7bb7: ldc.r4 0.0
	IL_7bbc: stfld float32 GamePlayer::mouseButtonDownTimer

	// 		<>2__current = null;
	IL_7bc1: ldarg.0
	IL_7bc2: ldnull
	IL_7bc3: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 		<>1__state = 95;
	IL_7bc8: ldarg.0
	IL_7bc9: ldc.i4.s 95
	IL_7bcb: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		return true;
	IL_7bd0: ldc.i4.1
	IL_7bd1: ret

	// 		<>1__state = -1;
	IL_7bd2: ldarg.0
	IL_7bd3: ldc.i4.m1
	IL_7bd4: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'

	// 		if (gamePlayer.CurrentStage == GameStage.PickDefense)
	IL_7bd9: ldloc.1
	IL_7bda: ldfld valuetype GameStage GamePlayer::CurrentStage
	IL_7bdf: ldc.i4.5
	IL_7be0: beq IL_67d1

	// 		goto IL_80b6;
	IL_7be5: br IL_80b6

	// 		if (<currentEnemy>5__2.CurrentHP > 0)
	IL_7bea: ldarg.0
	IL_7beb: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_7bf0: ldfld int32 InGameEnemy::CurrentHP
	IL_7bf5: ldc.i4.0
	IL_7bf6: ble IL_806d

	// 			int num18 = <currentEnemy>5__2.CurrentAttack;
	IL_7bfb: ldarg.0
	IL_7bfc: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_7c01: callvirt instance int32 InGameEnemy::get_CurrentAttack()
	IL_7c06: stloc.s 44
	// 			int num19 = 0;
	IL_7c08: ldc.i4.0
	IL_7c09: stloc.s 45
	// 			if (gamePlayer.CurrentSelfEffects.Count > 0)
	IL_7c0b: ldloc.1
	IL_7c0c: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_7c11: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_7c16: ldc.i4.0
	IL_7c17: ble IL_7caa

	// 				for (int num20 = 0; num20 < gamePlayer.CurrentSelfEffects.Count; num20++)
	IL_7c1c: ldc.i4.0
	IL_7c1d: stloc.s 46
	// 					if (gamePlayer.CurrentSelfEffects[num20].DurationType == SelfEffectDurationTypes.HitsOnlyWhenNotDefending)
	IL_7c1f: br.s IL_7c98
	// loop start (head: IL_7c98)
		IL_7c21: ldloc.1
		IL_7c22: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_7c27: ldloc.s 46
		IL_7c29: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_7c2e: ldfld valuetype SelfEffectDurationTypes SelfEffect::DurationType
		IL_7c33: ldc.i4.2
		IL_7c34: bne.un.s IL_7c92

		// 						gamePlayer.CurrentSelfEffects[num20].Duration--;
		IL_7c36: ldloc.1
		IL_7c37: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_7c3c: ldloc.s 46
		IL_7c3e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_7c43: dup
		IL_7c44: ldfld int32 SelfEffect::Duration
		IL_7c49: ldc.i4.1
		IL_7c4a: sub
		IL_7c4b: stfld int32 SelfEffect::Duration
		// 						if ((bool)gamePlayer.CurrentSelfEffects[num20].AssociatedFeedback)
		IL_7c50: ldloc.1
		IL_7c51: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_7c56: ldloc.s 46
		IL_7c58: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_7c5d: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_7c62: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_7c67: brfalse.s IL_7c92

		// 							gamePlayer.CurrentSelfEffects[num20].AssociatedFeedback.UpdateDuration(gamePlayer.CurrentSelfEffects[num20].Duration);
		IL_7c69: ldloc.1
		IL_7c6a: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_7c6f: ldloc.s 46
		IL_7c71: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_7c76: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_7c7b: ldloc.1
		IL_7c7c: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_7c81: ldloc.s 46
		IL_7c83: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_7c88: ldfld int32 SelfEffect::Duration
		IL_7c8d: callvirt instance void SpecialEffectsGraphics::UpdateDuration(int32)

		// 				for (int num20 = 0; num20 < gamePlayer.CurrentSelfEffects.Count; num20++)
		IL_7c92: ldloc.s 46
		IL_7c94: ldc.i4.1
		IL_7c95: add
		IL_7c96: stloc.s 46

		// 				for (int num20 = 0; num20 < gamePlayer.CurrentSelfEffects.Count; num20++)
		IL_7c98: ldloc.s 46
		IL_7c9a: ldloc.1
		IL_7c9b: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_7ca0: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
		IL_7ca5: blt IL_7c21
	// end loop

	// 			if (gamePlayer.CurrentSelfEffects.Count > 0)
	IL_7caa: ldloc.1
	IL_7cab: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_7cb0: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_7cb5: ldc.i4.0
	IL_7cb6: ble.s IL_7ce9

	// 				for (int num21 = 0; num21 < gamePlayer.CurrentSelfEffects.Count; num21++)
	IL_7cb8: ldc.i4.0
	IL_7cb9: stloc.s 47
	// 					num18 -= gamePlayer.CurrentSelfEffects[num21].AbsorbedDamage;
	IL_7cbb: br.s IL_7cda
	// loop start (head: IL_7cda)
		IL_7cbd: ldloc.s 44
		IL_7cbf: ldloc.1
		IL_7cc0: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_7cc5: ldloc.s 47
		IL_7cc7: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_7ccc: ldfld int32 SelfEffect::AbsorbedDamage
		IL_7cd1: sub
		IL_7cd2: stloc.s 44
		// 				for (int num21 = 0; num21 < gamePlayer.CurrentSelfEffects.Count; num21++)
		IL_7cd4: ldloc.s 47
		IL_7cd6: ldc.i4.1
		IL_7cd7: add
		IL_7cd8: stloc.s 47

		// 				for (int num21 = 0; num21 < gamePlayer.CurrentSelfEffects.Count; num21++)
		IL_7cda: ldloc.s 47
		IL_7cdc: ldloc.1
		IL_7cdd: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_7ce2: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
		IL_7ce7: blt.s IL_7cbd
	// end loop

	// 			if (gamePlayer.Stats.PassiveEquipments.Length != 0)
	IL_7ce9: ldloc.1
	IL_7cea: ldfld class PlayerStats GamePlayer::Stats
	IL_7cef: ldfld class InGamePassiveEquipment[] PlayerStats::PassiveEquipments
	IL_7cf4: ldlen
	IL_7cf5: brfalse.s IL_7d45

	// 				for (int num22 = 0; num22 < gamePlayer.Stats.PassiveEquipments.Length; num22++)
	IL_7cf7: ldc.i4.0
	IL_7cf8: stloc.s 48
	// 					if ((bool)gamePlayer.Stats.PassiveEquipments[num22])
	IL_7cfa: br.s IL_7d34
	// loop start (head: IL_7d34)
		IL_7cfc: ldloc.1
		IL_7cfd: ldfld class PlayerStats GamePlayer::Stats
		IL_7d02: ldfld class InGamePassiveEquipment[] PlayerStats::PassiveEquipments
		IL_7d07: ldloc.s 48
		IL_7d09: ldelem.ref
		IL_7d0a: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_7d0f: brfalse.s IL_7d2e

		// 						num18 -= gamePlayer.Stats.PassiveEquipments[num22].Model.Armor;
		IL_7d11: ldloc.s 44
		IL_7d13: ldloc.1
		IL_7d14: ldfld class PlayerStats GamePlayer::Stats
		IL_7d19: ldfld class InGamePassiveEquipment[] PlayerStats::PassiveEquipments
		IL_7d1e: ldloc.s 48
		IL_7d20: ldelem.ref
		IL_7d21: ldfld class PassiveEquipment InGamePassiveEquipment::Model
		IL_7d26: ldfld int32 PassiveEquipment::Armor
		IL_7d2b: sub
		IL_7d2c: stloc.s 44

		// 				for (int num22 = 0; num22 < gamePlayer.Stats.PassiveEquipments.Length; num22++)
		IL_7d2e: ldloc.s 48
		IL_7d30: ldc.i4.1
		IL_7d31: add
		IL_7d32: stloc.s 48

		// 				for (int num22 = 0; num22 < gamePlayer.Stats.PassiveEquipments.Length; num22++)
		IL_7d34: ldloc.s 48
		IL_7d36: ldloc.1
		IL_7d37: ldfld class PlayerStats GamePlayer::Stats
		IL_7d3c: ldfld class InGamePassiveEquipment[] PlayerStats::PassiveEquipments
		IL_7d41: ldlen
		IL_7d42: conv.i4
		IL_7d43: blt.s IL_7cfc
	// end loop

	// 			num18 += <currentEnemy>5__2.CurrentArmorPiercing;
	IL_7d45: ldloc.s 44
	IL_7d47: ldarg.0
	IL_7d48: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_7d4d: ldfld int32 InGameEnemy::CurrentArmorPiercing
	IL_7d52: add
	IL_7d53: stloc.s 44
	// 			if (num18 > <currentEnemy>5__2.CurrentAttack)
	IL_7d55: ldloc.s 44
	IL_7d57: ldarg.0
	IL_7d58: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_7d5d: callvirt instance int32 InGameEnemy::get_CurrentAttack()
	IL_7d62: ble.s IL_7d71

	// 				num18 = <currentEnemy>5__2.CurrentAttack;
	IL_7d64: ldarg.0
	IL_7d65: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_7d6a: callvirt instance int32 InGameEnemy::get_CurrentAttack()
	IL_7d6f: stloc.s 44

	// 			if (num18 < 0)
	IL_7d71: ldloc.s 44
	IL_7d73: ldc.i4.0
	IL_7d74: bge.s IL_7d79

	// 				num18 = 0;
	IL_7d76: ldc.i4.0
	IL_7d77: stloc.s 44

	// 			num19 = <currentEnemy>5__2.CurrentAttack - num18;
	IL_7d79: ldarg.0
	IL_7d7a: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_7d7f: callvirt instance int32 InGameEnemy::get_CurrentAttack()
	IL_7d84: ldloc.s 44
	IL_7d86: sub
	IL_7d87: stloc.s 45
	// 			gamePlayer.Stats.CurrentHP -= num18;
	IL_7d89: ldloc.1
	IL_7d8a: ldfld class PlayerStats GamePlayer::Stats
	IL_7d8f: dup
	IL_7d90: ldfld int32 PlayerStats::CurrentHP
	IL_7d95: ldloc.s 44
	IL_7d97: sub
	IL_7d98: stfld int32 PlayerStats::CurrentHP
	// 			gamePlayer.StartCoroutine(gamePlayer.PlayHealthChangeFeedback(num18, positive: false, num19, noCard: true, <currentEnemy>5__2.transform.position - new Vector3(0f, <currentEnemy>5__2.Graphics.Height, 0f), gamePlayer.Stats.CurrentHP));
	IL_7d9d: ldloc.1
	IL_7d9e: ldloc.1
	IL_7d9f: ldloc.s 44
	IL_7da1: ldc.i4.0
	IL_7da2: ldloc.s 45
	IL_7da4: ldc.i4.1
	IL_7da5: ldarg.0
	IL_7da6: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_7dab: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_7db0: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_7db5: ldc.r4 0.0
	IL_7dba: ldarg.0
	IL_7dbb: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_7dc0: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_7dc5: callvirt instance float32 EnemyGraphics::get_Height()
	IL_7dca: ldc.r4 0.0
	IL_7dcf: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_7dd4: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_7dd9: ldloc.1
	IL_7dda: ldfld class PlayerStats GamePlayer::Stats
	IL_7ddf: ldfld int32 PlayerStats::CurrentHP
	IL_7de4: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayHealthChangeFeedback(int32, bool, int32, bool, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, int32)
	IL_7de9: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_7dee: pop
	// 			if (num18 > 0)
	IL_7def: ldloc.s 44
	IL_7df1: ldc.i4.0
	IL_7df2: ble IL_7e7c

	// 				gamePlayer.Stats.CurrentStamina -= <currentEnemy>5__2.Model.StaminaDrain;
	IL_7df7: ldloc.1
	IL_7df8: ldfld class PlayerStats GamePlayer::Stats
	IL_7dfd: dup
	IL_7dfe: ldfld int32 PlayerStats::CurrentStamina
	IL_7e03: ldarg.0
	IL_7e04: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_7e09: ldfld class Enemy InGameEnemy::Model
	IL_7e0e: ldfld int32 Enemy::StaminaDrain
	IL_7e13: sub
	IL_7e14: stfld int32 PlayerStats::CurrentStamina
	// 				gamePlayer.StartCoroutine(gamePlayer.PlayStaminaChangeFeedback(<currentEnemy>5__2.Model.StaminaDrain, positive: false, <currentEnemy>5__2.transform.position - new Vector3(0f, <currentEnemy>5__2.Graphics.Height + 1f, 0f), gamePlayer.Stats.CurrentStamina));
	IL_7e19: ldloc.1
	IL_7e1a: ldloc.1
	IL_7e1b: ldarg.0
	IL_7e1c: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_7e21: ldfld class Enemy InGameEnemy::Model
	IL_7e26: ldfld int32 Enemy::StaminaDrain
	IL_7e2b: ldc.i4.0
	IL_7e2c: ldarg.0
	IL_7e2d: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_7e32: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_7e37: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_7e3c: ldc.r4 0.0
	IL_7e41: ldarg.0
	IL_7e42: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_7e47: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_7e4c: callvirt instance float32 EnemyGraphics::get_Height()
	IL_7e51: ldc.r4 1
	IL_7e56: add
	IL_7e57: ldc.r4 0.0
	IL_7e5c: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_7e61: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Subtraction(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_7e66: ldloc.1
	IL_7e67: ldfld class PlayerStats GamePlayer::Stats
	IL_7e6c: ldfld int32 PlayerStats::CurrentStamina
	IL_7e71: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayStaminaChangeFeedback(int32, bool, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, int32)
	IL_7e76: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_7e7b: pop

	// 			if (<currentEnemy>5__2.Model.DamageOverTime.Duration > 0 && num18 > 0)
	IL_7e7c: ldarg.0
	IL_7e7d: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_7e82: ldfld class Enemy InGameEnemy::Model
	IL_7e87: ldfld class DamageOverTimeEffect Enemy::DamageOverTime
	IL_7e8c: ldfld int32 DamageOverTimeEffect::Duration
	IL_7e91: ldc.i4.0
	IL_7e92: ble IL_806d

	IL_7e97: ldloc.s 44
	IL_7e99: ldc.i4.0
	IL_7e9a: ble IL_806d

	// 				SelfEffect selfEffect = new SelfEffect();
	IL_7e9f: newobj instance void SelfEffect::.ctor()
	IL_7ea4: stloc.s 49
	// 				selfEffect.Duration = <currentEnemy>5__2.Model.DamageOverTime.Duration;
	IL_7ea6: ldloc.s 49
	IL_7ea8: ldarg.0
	IL_7ea9: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_7eae: ldfld class Enemy InGameEnemy::Model
	IL_7eb3: ldfld class DamageOverTimeEffect Enemy::DamageOverTime
	IL_7eb8: ldfld int32 DamageOverTimeEffect::Duration
	IL_7ebd: stfld int32 SelfEffect::Duration
	// 				selfEffect.RegenHP = -<currentEnemy>5__2.Model.DamageOverTime.DamagePerTurn;
	IL_7ec2: ldloc.s 49
	IL_7ec4: ldarg.0
	IL_7ec5: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_7eca: ldfld class Enemy InGameEnemy::Model
	IL_7ecf: ldfld class DamageOverTimeEffect Enemy::DamageOverTime
	IL_7ed4: ldfld int32 DamageOverTimeEffect::DamagePerTurn
	IL_7ed9: neg
	IL_7eda: stfld int32 SelfEffect::RegenHP
	// 				selfEffect.InGameName = <currentEnemy>5__2.Model.DamageOverTime.EffectName;
	IL_7edf: ldloc.s 49
	IL_7ee1: ldarg.0
	IL_7ee2: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_7ee7: ldfld class Enemy InGameEnemy::Model
	IL_7eec: ldfld class DamageOverTimeEffect Enemy::DamageOverTime
	IL_7ef1: ldfld string DamageOverTimeEffect::EffectName
	IL_7ef6: stfld string SelfEffect::InGameName
	// 				selfEffect.EffectName = <currentEnemy>5__2.Model.name + "_-1";
	IL_7efb: ldloc.s 49
	IL_7efd: ldarg.0
	IL_7efe: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_7f03: ldfld class Enemy InGameEnemy::Model
	IL_7f08: callvirt instance string [UnityEngine.CoreModule]UnityEngine.Object::get_name()
	IL_7f0d: ldstr "_-1"
	IL_7f12: call string [netstandard]System.String::Concat(string, string)
	IL_7f17: stfld string SelfEffect::EffectName
	// 				selfEffect.Stacks = <currentEnemy>5__2.Model.DamageOverTime.Stacks;
	IL_7f1c: ldloc.s 49
	IL_7f1e: ldarg.0
	IL_7f1f: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_7f24: ldfld class Enemy InGameEnemy::Model
	IL_7f29: ldfld class DamageOverTimeEffect Enemy::DamageOverTime
	IL_7f2e: ldfld bool DamageOverTimeEffect::Stacks
	IL_7f33: stfld bool SelfEffect::Stacks
	// 				selfEffect.StackLimit = <currentEnemy>5__2.Model.DamageOverTime.StackLimit;
	IL_7f38: ldloc.s 49
	IL_7f3a: ldarg.0
	IL_7f3b: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_7f40: ldfld class Enemy InGameEnemy::Model
	IL_7f45: ldfld class DamageOverTimeEffect Enemy::DamageOverTime
	IL_7f4a: ldfld int32 DamageOverTimeEffect::StackLimit
	IL_7f4f: stfld int32 SelfEffect::StackLimit
	// 				selfEffect.Icon = <currentEnemy>5__2.Model.DamageOverTime.Icon;
	IL_7f54: ldloc.s 49
	IL_7f56: ldarg.0
	IL_7f57: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_7f5c: ldfld class Enemy InGameEnemy::Model
	IL_7f61: ldfld class DamageOverTimeEffect Enemy::DamageOverTime
	IL_7f66: ldfld class [UnityEngine.CoreModule]UnityEngine.Sprite DamageOverTimeEffect::Icon
	IL_7f6b: stfld class [UnityEngine.CoreModule]UnityEngine.Sprite SelfEffect::Icon
	// 				selfEffect.ComingFromEnemy = true;
	IL_7f70: ldloc.s 49
	IL_7f72: ldc.i4.1
	IL_7f73: stfld bool SelfEffect::ComingFromEnemy
	// 				selfEffect.Description = "Inflicts [DAMAGE] " + Mathf.Abs(selfEffect.RegenHP) + " for " + selfEffect.Duration + " turns.";
	IL_7f78: ldloc.s 49
	IL_7f7a: ldc.i4.5
	IL_7f7b: newarr [netstandard]System.String
	IL_7f80: dup
	IL_7f81: ldc.i4.0
	IL_7f82: ldstr "Inflicts [DAMAGE] "
	IL_7f87: stelem.ref
	IL_7f88: dup
	IL_7f89: ldc.i4.1
	IL_7f8a: ldloc.s 49
	IL_7f8c: ldfld int32 SelfEffect::RegenHP
	IL_7f91: call int32 [UnityEngine.CoreModule]UnityEngine.Mathf::Abs(int32)
	IL_7f96: stloc.3
	IL_7f97: ldloca.s 3
	IL_7f99: call instance string [netstandard]System.Int32::ToString()
	IL_7f9e: stelem.ref
	IL_7f9f: dup
	IL_7fa0: ldc.i4.2
	IL_7fa1: ldstr " for "
	IL_7fa6: stelem.ref
	IL_7fa7: dup
	IL_7fa8: ldc.i4.3
	IL_7fa9: ldloc.s 49
	IL_7fab: ldflda int32 SelfEffect::Duration
	IL_7fb0: call instance string [netstandard]System.Int32::ToString()
	IL_7fb5: stelem.ref
	IL_7fb6: dup
	IL_7fb7: ldc.i4.4
	IL_7fb8: ldstr " turns."
	IL_7fbd: stelem.ref
	IL_7fbe: call string [netstandard]System.String::Concat(string[])
	IL_7fc3: stfld string SelfEffect::Description
	// 				if (gamePlayer.CanAddSelfEffect(selfEffect.EffectName, selfEffect.Duration))
	IL_7fc8: ldloc.1
	IL_7fc9: ldloc.s 49
	IL_7fcb: ldfld string SelfEffect::EffectName
	IL_7fd0: ldloc.s 49
	IL_7fd2: ldfld int32 SelfEffect::Duration
	IL_7fd7: call instance bool GamePlayer::CanAddSelfEffect(string, int32)
	IL_7fdc: brfalse IL_806d

	// 					gamePlayer.CurrentSelfEffects.Add(selfEffect);
	IL_7fe1: ldloc.1
	IL_7fe2: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_7fe7: ldloc.s 49
	IL_7fe9: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::Add(!0)
	// 					if ((bool)selfEffect.Icon)
	IL_7fee: ldloc.s 49
	IL_7ff0: ldfld class [UnityEngine.CoreModule]UnityEngine.Sprite SelfEffect::Icon
	IL_7ff5: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_7ffa: brfalse.s IL_806d

	// 						SpecialEffectsGraphics specialEffectsGraphics = Object.Instantiate(gamePlayer.EffectPrefab);
	IL_7ffc: ldloc.1
	IL_7ffd: ldfld class SpecialEffectsGraphics GamePlayer::EffectPrefab
	IL_8002: call !!0 [UnityEngine.CoreModule]UnityEngine.Object::Instantiate<class SpecialEffectsGraphics>(!!0)
	IL_8007: stloc.s 50
	// 						gamePlayer.CurrentEffectVisuals.Add(specialEffectsGraphics);
	IL_8009: ldloc.1
	IL_800a: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
	IL_800f: ldloc.s 50
	IL_8011: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Add(!0)
	// 						specialEffectsGraphics.transform.SetParent(gamePlayer.EffectsCardPos);
	IL_8016: ldloc.s 50
	IL_8018: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_801d: ldloc.1
	IL_801e: ldfld class [UnityEngine.CoreModule]UnityEngine.RectTransform GamePlayer::EffectsCardPos
	IL_8023: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::SetParent(class [UnityEngine.CoreModule]UnityEngine.Transform)
	// 						specialEffectsGraphics.transform.SetAsFirstSibling();
	IL_8028: ldloc.s 50
	IL_802a: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_802f: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::SetAsFirstSibling()
	// 						specialEffectsGraphics.transform.localScale = Vector3.one;
	IL_8034: ldloc.s 50
	IL_8036: callvirt instance class [UnityEngine.CoreModule]UnityEngine.Transform [UnityEngine.CoreModule]UnityEngine.Component::get_transform()
	IL_803b: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::get_one()
	IL_8040: callvirt instance void [UnityEngine.CoreModule]UnityEngine.Transform::set_localScale(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	// 						gamePlayer.CurrentSelfEffects[gamePlayer.CurrentSelfEffects.Count - 1].AssociatedFeedback = specialEffectsGraphics;
	IL_8045: ldloc.1
	IL_8046: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_804b: ldloc.1
	IL_804c: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_8051: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_8056: ldc.i4.1
	IL_8057: sub
	IL_8058: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
	IL_805d: ldloc.s 50
	IL_805f: stfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
	// 						specialEffectsGraphics.Init(selfEffect);
	IL_8064: ldloc.s 50
	IL_8066: ldloc.s 49
	IL_8068: callvirt instance void SpecialEffectsGraphics::Init(class SelfEffect)

	// 		gamePlayer.LastPlayedCard = null;
	IL_806d: ldloc.1
	IL_806e: ldnull
	IL_806f: stfld class Card GamePlayer::LastPlayedCard
	// 		if (gamePlayer.ChainCount > 0)
	IL_8074: ldloc.1
	IL_8075: ldfld int32 GamePlayer::ChainCount
	IL_807a: ldc.i4.0
	IL_807b: ble.s IL_80af

	// 			if (!gamePlayer.TutorialSetup.TutorialActive && !gamePlayer.TrainingParams)
	IL_807d: ldloc.1
	IL_807e: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_8083: ldfld bool TutorialObjects::TutorialActive
	IL_8088: brtrue.s IL_80a8

	IL_808a: ldloc.1
	IL_808b: ldfld class TrainingProgram GamePlayer::TrainingParams
	IL_8090: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_8095: brtrue.s IL_80a8

	// 				KartridgeStatsManager.SubmitStat("LongestChainPlayed", gamePlayer.ChainCount);
	IL_8097: ldstr "LongestChainPlayed"
	IL_809c: ldloc.1
	IL_809d: ldfld int32 GamePlayer::ChainCount
	IL_80a2: conv.i8
	IL_80a3: call void KartridgeStatsManager::SubmitStat(string, int64)

	// 			gamePlayer.ChainCount = 0;
	IL_80a8: ldloc.1
	IL_80a9: ldc.i4.0
	IL_80aa: stfld int32 GamePlayer::ChainCount

	// 		gamePlayer.SecondToLastPlayedCard = null;
	IL_80af: ldloc.1
	IL_80b0: ldnull
	IL_80b1: stfld class Card GamePlayer::SecondToLastPlayedCard

	// 		for (int num14 = gamePlayer.CurrentSelfEffects.Count - 1; num14 >= 0; num14--)
	IL_80b6: ldloc.1
	IL_80b7: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
	IL_80bc: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Count()
	IL_80c1: ldc.i4.1
	IL_80c2: sub
	IL_80c3: stloc.s 51
	// 			if (gamePlayer.CurrentSelfEffects[num14].DurationType != SelfEffectDurationTypes.Turns && gamePlayer.CurrentSelfEffects[num14].Duration == 0)
	IL_80c5: br IL_817f
	// loop start (head: IL_817f)
		IL_80ca: ldloc.1
		IL_80cb: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_80d0: ldloc.s 51
		IL_80d2: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_80d7: ldfld valuetype SelfEffectDurationTypes SelfEffect::DurationType
		IL_80dc: brfalse IL_8179

		IL_80e1: ldloc.1
		IL_80e2: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_80e7: ldloc.s 51
		IL_80e9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_80ee: ldfld int32 SelfEffect::Duration
		IL_80f3: brtrue IL_8179

		// 				if ((bool)gamePlayer.CurrentSelfEffects[num14].AssociatedFeedback)
		IL_80f8: ldloc.1
		IL_80f9: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_80fe: ldloc.s 51
		IL_8100: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_8105: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_810a: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
		IL_810f: brfalse.s IL_816c

		// 					Debug.Log(gamePlayer.CurrentSelfEffects[num14].EffectName + " - Removing during enemy turn because duration is 0");
		IL_8111: ldloc.1
		IL_8112: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_8117: ldloc.s 51
		IL_8119: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_811e: ldfld string SelfEffect::EffectName
		IL_8123: ldstr " - Removing during enemy turn because duration is 0"
		IL_8128: call string [netstandard]System.String::Concat(string, string)
		IL_812d: call void [UnityEngine.CoreModule]UnityEngine.Debug::Log(object)
		// 					gamePlayer.CurrentEffectVisuals.Remove(gamePlayer.CurrentSelfEffects[num14].AssociatedFeedback);
		IL_8132: ldloc.1
		IL_8133: ldfld class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics> GamePlayer::CurrentEffectVisuals
		IL_8138: ldloc.1
		IL_8139: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_813e: ldloc.s 51
		IL_8140: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_8145: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_814a: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class SpecialEffectsGraphics>::Remove(!0)
		IL_814f: pop
		// 					Object.Destroy(gamePlayer.CurrentSelfEffects[num14].AssociatedFeedback.gameObject);
		IL_8150: ldloc.1
		IL_8151: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_8156: ldloc.s 51
		IL_8158: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::get_Item(int32)
		IL_815d: ldfld class SpecialEffectsGraphics SelfEffect::AssociatedFeedback
		IL_8162: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
		IL_8167: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

		// 				gamePlayer.CurrentSelfEffects.RemoveAt(num14);
		IL_816c: ldloc.1
		IL_816d: ldfld class [netstandard]System.Collections.Generic.List`1<class SelfEffect> GamePlayer::CurrentSelfEffects
		IL_8172: ldloc.s 51
		IL_8174: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class SelfEffect>::RemoveAt(int32)

		// 		for (int num14 = gamePlayer.CurrentSelfEffects.Count - 1; num14 >= 0; num14--)
		IL_8179: ldloc.s 51
		IL_817b: ldc.i4.1
		IL_817c: sub
		IL_817d: stloc.s 51

		// 		for (int num14 = gamePlayer.CurrentSelfEffects.Count - 1; num14 >= 0; num14--)
		IL_817f: ldloc.s 51
		IL_8181: ldc.i4.0
		IL_8182: bge IL_80ca
	// end loop

	// 		if (<currentEnemy>5__2.CurrentHP > 0)
	IL_8187: ldarg.0
	IL_8188: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_818d: ldfld int32 InGameEnemy::CurrentHP
	IL_8192: ldc.i4.0
	IL_8193: ble IL_87b5

	// 			<currentEnemy>5__2.Graphics.attacking = false;
	IL_8198: ldarg.0
	IL_8199: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_819e: ldfld class EnemyGraphics InGameEnemy::Graphics
	IL_81a3: ldc.i4.0
	IL_81a4: stfld bool EnemyGraphics::attacking
	// 			if (!gamePlayer.CurrentRoom.DynamicHiddenEnemies.Contains(<currentEnemy>5__2))
	IL_81a9: ldloc.1
	IL_81aa: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_81af: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::DynamicHiddenEnemies
	IL_81b4: ldarg.0
	IL_81b5: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_81ba: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Contains(!0)
	IL_81bf: brtrue.s IL_8210

	// 				<>2__current = gamePlayer.StartCoroutine(CardAnimations.MoveTo(<currentEnemy>5__2.gameObject, gamePlayer.CalculateEnemyPos(gamePlayer.CurrentRoom.CurrentEnemies.IndexOf(<currentEnemy>5__2)), gamePlayer.CardTravellingTime));
	IL_81c1: ldarg.0
	IL_81c2: ldloc.1
	IL_81c3: ldarg.0
	IL_81c4: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_81c9: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_81ce: ldloc.1
	IL_81cf: ldloc.1
	IL_81d0: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_81d5: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_81da: ldarg.0
	IL_81db: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_81e0: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::IndexOf(!0)
	IL_81e5: call instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 GamePlayer::CalculateEnemyPos(int32)
	IL_81ea: ldloc.1
	IL_81eb: ldfld float32 GamePlayer::CardTravellingTime
	IL_81f0: call class [netstandard]System.Collections.IEnumerator CardAnimations::MoveTo(class [UnityEngine.CoreModule]UnityEngine.GameObject, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, float32)
	IL_81f5: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_81fa: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 96;
	IL_81ff: ldarg.0
	IL_8200: ldc.i4.s 96
	IL_8202: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_8207: ldc.i4.1
	IL_8208: ret

	// 		<>1__state = -1;
	IL_8209: ldarg.0
	IL_820a: ldc.i4.m1
	IL_820b: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'

	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.ActivateOnHealthChangeSpecials(<currentEnemy>5__2));
	IL_8210: ldarg.0
	IL_8211: ldloc.1
	IL_8212: ldloc.1
	IL_8213: ldarg.0
	IL_8214: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_8219: ldc.i4.0
	IL_821a: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::ActivateOnHealthChangeSpecials(class InGameEnemy, bool)
	IL_821f: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_8224: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 		<>1__state = 97;
	IL_8229: ldarg.0
	IL_822a: ldc.i4.s 97
	IL_822c: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		return true;
	IL_8231: ldc.i4.1
	IL_8232: ret

	// 		<>1__state = -1;
	IL_8233: ldarg.0
	IL_8234: ldc.i4.m1
	IL_8235: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		if (gamePlayer.CurrentRoom.DynamicHiddenEnemies.Contains(<currentEnemy>5__2) || <currentEnemy>5__2.CurrentHP == 0)
	IL_823a: ldloc.1
	IL_823b: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_8240: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::DynamicHiddenEnemies
	IL_8245: ldarg.0
	IL_8246: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_824b: callvirt instance bool class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::Contains(!0)
	IL_8250: brtrue.s IL_8262

	IL_8252: ldarg.0
	IL_8253: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_8258: ldfld int32 InGameEnemy::CurrentHP
	IL_825d: brtrue IL_8d08

	// 			gamePlayer.triggeredEffects = 0;
	IL_8262: ldloc.1
	IL_8263: ldc.i4.0
	IL_8264: stfld int32 GamePlayer::triggeredEffects
	// 			if (gamePlayer.Stats.HiddenStatsEffectsToTrigger != null && gamePlayer.Stats.HiddenStatsEffectsToTrigger.Count > 0)
	IL_8269: ldloc.1
	IL_826a: ldfld class PlayerStats GamePlayer::Stats
	IL_826f: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_8274: brfalse IL_8578

	IL_8279: ldloc.1
	IL_827a: ldfld class PlayerStats GamePlayer::Stats
	IL_827f: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_8284: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Count()
	IL_8289: ldc.i4.0
	IL_828a: ble IL_8578

	// 				<effectCard>5__7 = null;
	IL_828f: ldarg.0
	IL_8290: ldnull
	IL_8291: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				<h>5__8 = 0;
	IL_8296: ldarg.0
	IL_8297: ldc.i4.0
	IL_8298: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	// 				goto IL_8546;
	IL_829d: br IL_8546

	// 			if (gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].Effects != null)
	IL_82a2: ldloc.1
	IL_82a3: ldfld class PlayerStats GamePlayer::Stats
	IL_82a8: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_82ad: ldarg.0
	IL_82ae: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_82b3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_82b8: ldfld class Card VariableTriggeredEffect::Effects
	IL_82bd: ldnull
	IL_82be: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_82c3: brfalse IL_83a0

	// 				<effectCard>5__7 = gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].Effects.SpawnCard(instantiate: true);
	IL_82c8: ldarg.0
	IL_82c9: ldloc.1
	IL_82ca: ldfld class PlayerStats GamePlayer::Stats
	IL_82cf: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_82d4: ldarg.0
	IL_82d5: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_82da: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_82df: ldfld class Card VariableTriggeredEffect::Effects
	IL_82e4: ldc.i4.1
	IL_82e5: callvirt instance class InGameCard Card::SpawnCard(bool)
	IL_82ea: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				if ((bool)gamePlayer.TextPrefabs.EnemySpecial)
	IL_82ef: ldloc.1
	IL_82f0: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_82f5: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_82fa: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_82ff: brfalse.s IL_8365

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, <effectCard>5__7.Model.InGameName, gamePlayer.PlayedCardPos.position + new Vector3(0f, gamePlayer.effectsTextYOffset * (float)<h>5__8 + gamePlayer.effectsTextYOffset * (float)gamePlayer.triggeredEffects, 0f)));
	IL_8301: ldloc.1
	IL_8302: ldloc.1
	IL_8303: ldloc.1
	IL_8304: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_8309: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_830e: ldarg.0
	IL_830f: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_8314: ldfld class Card InGameCard::Model
	IL_8319: ldfld string Card::InGameName
	IL_831e: ldloc.1
	IL_831f: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_8324: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_8329: ldc.r4 0.0
	IL_832e: ldloc.1
	IL_832f: ldfld float32 GamePlayer::effectsTextYOffset
	IL_8334: ldarg.0
	IL_8335: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_833a: conv.r4
	IL_833b: mul
	IL_833c: ldloc.1
	IL_833d: ldfld float32 GamePlayer::effectsTextYOffset
	IL_8342: ldloc.1
	IL_8343: ldfld int32 GamePlayer::triggeredEffects
	IL_8348: conv.r4
	IL_8349: mul
	IL_834a: add
	IL_834b: ldc.r4 0.0
	IL_8350: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_8355: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_835a: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_835f: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_8364: pop

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayCard(<effectCard>5__7, specialUse: true, ignoreChain: true));
	IL_8365: ldarg.0
	IL_8366: ldloc.1
	IL_8367: ldloc.1
	IL_8368: ldarg.0
	IL_8369: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_836e: ldc.i4.1
	IL_836f: ldc.i4.1
	IL_8370: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayCard(class InGameCard, bool, bool)
	IL_8375: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_837a: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 98;
	IL_837f: ldarg.0
	IL_8380: ldc.i4.s 98
	IL_8382: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_8387: ldc.i4.1
	IL_8388: ret

	// 		<>1__state = -1;
	IL_8389: ldarg.0
	IL_838a: ldc.i4.m1
	IL_838b: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		Object.Destroy(<effectCard>5__7.gameObject);
	IL_8390: ldarg.0
	IL_8391: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_8396: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_839b: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.AddLootFromEnemy(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].UnlockedLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].UpgradeMessage));
	IL_83a0: ldarg.0
	IL_83a1: ldloc.1
	IL_83a2: ldloc.1
	IL_83a3: ldloc.1
	IL_83a4: ldfld class PlayerStats GamePlayer::Stats
	IL_83a9: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_83ae: ldarg.0
	IL_83af: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_83b4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_83b9: ldfld class LootPack[] VariableTriggeredEffect::UnlockedLoot
	IL_83be: ldloc.1
	IL_83bf: ldfld class PlayerStats GamePlayer::Stats
	IL_83c4: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_83c9: ldarg.0
	IL_83ca: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_83cf: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_83d4: ldfld string VariableTriggeredEffect::UpgradeMessage
	IL_83d9: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::AddLootFromEnemy(class LootPack[], string)
	IL_83de: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_83e3: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 		<>1__state = 99;
	IL_83e8: ldarg.0
	IL_83e9: ldc.i4.s 99
	IL_83eb: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		return true;
	IL_83f0: ldc.i4.1
	IL_83f1: ret

	// 		<>1__state = -1;
	IL_83f2: ldarg.0
	IL_83f3: ldc.i4.m1
	IL_83f4: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.AddInRunLoot(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].UnlockedInRunLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].RuleForInRunLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].RandomInRunAmt));
	IL_83f9: ldarg.0
	IL_83fa: ldloc.1
	IL_83fb: ldloc.1
	IL_83fc: ldloc.1
	IL_83fd: ldfld class PlayerStats GamePlayer::Stats
	IL_8402: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_8407: ldarg.0
	IL_8408: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_840d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_8412: ldfld class InRunLoot[] VariableTriggeredEffect::UnlockedInRunLoot
	IL_8417: ldloc.1
	IL_8418: ldfld class PlayerStats GamePlayer::Stats
	IL_841d: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_8422: ldarg.0
	IL_8423: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_8428: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_842d: ldfld valuetype LootRule VariableTriggeredEffect::RuleForInRunLoot
	IL_8432: ldloc.1
	IL_8433: ldfld class PlayerStats GamePlayer::Stats
	IL_8438: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_843d: ldarg.0
	IL_843e: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_8443: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_8448: ldfld int32 VariableTriggeredEffect::RandomInRunAmt
	IL_844d: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::AddInRunLoot(class InRunLoot[], valuetype LootRule, int32)
	IL_8452: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_8457: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 		<>1__state = 100;
	IL_845c: ldarg.0
	IL_845d: ldc.i4.s 100
	IL_845f: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		return true;
	IL_8464: ldc.i4.1
	IL_8465: ret

	// 		<>1__state = -1;
	IL_8466: ldarg.0
	IL_8467: ldc.i4.m1
	IL_8468: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		if (gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects != null && gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects.Length != 0)
	IL_846d: ldloc.1
	IL_846e: ldfld class PlayerStats GamePlayer::Stats
	IL_8473: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_8478: ldarg.0
	IL_8479: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_847e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_8483: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
	IL_8488: brfalse IL_8528

	IL_848d: ldloc.1
	IL_848e: ldfld class PlayerStats GamePlayer::Stats
	IL_8493: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_8498: ldarg.0
	IL_8499: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_849e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_84a3: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
	IL_84a8: ldlen
	IL_84a9: brfalse.s IL_8528

	// 			for (int l = 0; l < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects.Length; l++)
	IL_84ab: ldc.i4.0
	IL_84ac: stloc.s 52
	// 				GameVarManager.ChangeVarValue(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects[l].Variable.VarID, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects[l].ComputeEffect(), updateEffects: true);
	IL_84ae: br.s IL_8507
	// loop start (head: IL_8507)
		IL_84b0: ldloc.1
		IL_84b1: ldfld class PlayerStats GamePlayer::Stats
		IL_84b6: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_84bb: ldarg.0
		IL_84bc: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
		IL_84c1: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_84c6: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_84cb: ldloc.s 52
		IL_84cd: ldelem.ref
		IL_84ce: ldfld class GameVar ChanceHiddenVarEffect::Variable
		IL_84d3: ldfld string GameVar::VarID
		IL_84d8: ldloc.1
		IL_84d9: ldfld class PlayerStats GamePlayer::Stats
		IL_84de: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_84e3: ldarg.0
		IL_84e4: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
		IL_84e9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_84ee: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_84f3: ldloc.s 52
		IL_84f5: ldelem.ref
		IL_84f6: callvirt instance int32 ChanceHiddenVarEffect::ComputeEffect()
		IL_84fb: ldc.i4.1
		IL_84fc: call void GameVarManager::ChangeVarValue(string, int32, bool)
		// 			for (int l = 0; l < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects.Length; l++)
		IL_8501: ldloc.s 52
		IL_8503: ldc.i4.1
		IL_8504: add
		IL_8505: stloc.s 52

		// 			for (int l = 0; l < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects.Length; l++)
		IL_8507: ldloc.s 52
		IL_8509: ldloc.1
		IL_850a: ldfld class PlayerStats GamePlayer::Stats
		IL_850f: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_8514: ldarg.0
		IL_8515: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
		IL_851a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_851f: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_8524: ldlen
		IL_8525: conv.i4
		IL_8526: blt.s IL_84b0
	// end loop

	// 		gamePlayer.triggeredEffects++;
	IL_8528: ldloc.1
	IL_8529: ldloc.1
	IL_852a: ldfld int32 GamePlayer::triggeredEffects
	IL_852f: ldc.i4.1
	IL_8530: add
	IL_8531: stfld int32 GamePlayer::triggeredEffects
	// 		<h>5__8++;
	IL_8536: ldarg.0
	IL_8537: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_853c: stloc.3
	// 		if (<h>5__8 < gamePlayer.Stats.HiddenStatsEffectsToTrigger.Count)
	IL_853d: ldarg.0
	IL_853e: ldloc.3
	IL_853f: ldc.i4.1
	IL_8540: add
	IL_8541: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'

	IL_8546: ldarg.0
	IL_8547: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_854c: ldloc.1
	IL_854d: ldfld class PlayerStats GamePlayer::Stats
	IL_8552: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_8557: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Count()
	IL_855c: blt IL_82a2

	// 		gamePlayer.Stats.HiddenStatsEffectsToTrigger.Clear();
	IL_8561: ldloc.1
	IL_8562: ldfld class PlayerStats GamePlayer::Stats
	IL_8567: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_856c: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::Clear()
	// 		<effectCard>5__7 = null;
	IL_8571: ldarg.0
	IL_8572: ldnull
	IL_8573: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'

	// 		if (gamePlayer.Stats.Specials != null && gamePlayer.Stats.Specials.Count > 0)
	IL_8578: ldloc.1
	IL_8579: ldfld class PlayerStats GamePlayer::Stats
	IL_857e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_8583: brfalse IL_879c

	IL_8588: ldloc.1
	IL_8589: ldfld class PlayerStats GamePlayer::Stats
	IL_858e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_8593: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
	IL_8598: ldc.i4.0
	IL_8599: ble IL_879c

	// 			<h>5__8 = 0;
	IL_859e: ldarg.0
	IL_859f: ldc.i4.0
	IL_85a0: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	// 			goto IL_8781;
	IL_85a5: br IL_8781

	// 			if (gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger.Count > 0)
	IL_85aa: ldloc.1
	IL_85ab: ldfld class PlayerStats GamePlayer::Stats
	IL_85b0: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_85b5: ldarg.0
	IL_85b6: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_85bb: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_85c0: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_85c5: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Count()
	IL_85ca: ldc.i4.0
	IL_85cb: ble IL_8771

	// 				<effectCard>5__7 = null;
	IL_85d0: ldarg.0
	IL_85d1: ldnull
	IL_85d2: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				<y>5__9 = 0;
	IL_85d7: ldarg.0
	IL_85d8: ldc.i4.0
	IL_85d9: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	// 				goto IL_871f;
	IL_85de: br IL_871f

	// 			if (!(gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger[<y>5__9].Effects == null))
	IL_85e3: ldloc.1
	IL_85e4: ldfld class PlayerStats GamePlayer::Stats
	IL_85e9: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_85ee: ldarg.0
	IL_85ef: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_85f4: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_85f9: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_85fe: ldarg.0
	IL_85ff: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_8604: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Item(int32)
	IL_8609: ldfld class Card StatTriggeredEffect::Effects
	IL_860e: ldnull
	IL_860f: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_8614: brtrue IL_870f

	// 				<effectCard>5__7 = gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger[<y>5__9].Effects.SpawnCard(instantiate: true);
	IL_8619: ldarg.0
	IL_861a: ldloc.1
	IL_861b: ldfld class PlayerStats GamePlayer::Stats
	IL_8620: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_8625: ldarg.0
	IL_8626: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_862b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_8630: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_8635: ldarg.0
	IL_8636: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_863b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Item(int32)
	IL_8640: ldfld class Card StatTriggeredEffect::Effects
	IL_8645: ldc.i4.1
	IL_8646: callvirt instance class InGameCard Card::SpawnCard(bool)
	IL_864b: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				if ((bool)gamePlayer.TextPrefabs.EnemySpecial)
	IL_8650: ldloc.1
	IL_8651: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_8656: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_865b: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_8660: brfalse.s IL_86c6

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, <effectCard>5__7.Model.InGameName, gamePlayer.PlayedCardPos.position + new Vector3(0f, gamePlayer.effectsTextYOffset * (float)<y>5__9 + gamePlayer.effectsTextYOffset * (float)gamePlayer.triggeredEffects, 0f)));
	IL_8662: ldloc.1
	IL_8663: ldloc.1
	IL_8664: ldloc.1
	IL_8665: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_866a: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_866f: ldarg.0
	IL_8670: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_8675: ldfld class Card InGameCard::Model
	IL_867a: ldfld string Card::InGameName
	IL_867f: ldloc.1
	IL_8680: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_8685: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_868a: ldc.r4 0.0
	IL_868f: ldloc.1
	IL_8690: ldfld float32 GamePlayer::effectsTextYOffset
	IL_8695: ldarg.0
	IL_8696: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_869b: conv.r4
	IL_869c: mul
	IL_869d: ldloc.1
	IL_869e: ldfld float32 GamePlayer::effectsTextYOffset
	IL_86a3: ldloc.1
	IL_86a4: ldfld int32 GamePlayer::triggeredEffects
	IL_86a9: conv.r4
	IL_86aa: mul
	IL_86ab: add
	IL_86ac: ldc.r4 0.0
	IL_86b1: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_86b6: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_86bb: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_86c0: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_86c5: pop

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayCard(<effectCard>5__7, specialUse: true, ignoreChain: true));
	IL_86c6: ldarg.0
	IL_86c7: ldloc.1
	IL_86c8: ldloc.1
	IL_86c9: ldarg.0
	IL_86ca: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_86cf: ldc.i4.1
	IL_86d0: ldc.i4.1
	IL_86d1: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayCard(class InGameCard, bool, bool)
	IL_86d6: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_86db: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 101;
	IL_86e0: ldarg.0
	IL_86e1: ldc.i4.s 101
	IL_86e3: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_86e8: ldc.i4.1
	IL_86e9: ret

	// 		<>1__state = -1;
	IL_86ea: ldarg.0
	IL_86eb: ldc.i4.m1
	IL_86ec: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		Object.Destroy(<effectCard>5__7.gameObject);
	IL_86f1: ldarg.0
	IL_86f2: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_86f7: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_86fc: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)
	// 		gamePlayer.triggeredEffects++;
	IL_8701: ldloc.1
	IL_8702: ldloc.1
	IL_8703: ldfld int32 GamePlayer::triggeredEffects
	IL_8708: ldc.i4.1
	IL_8709: add
	IL_870a: stfld int32 GamePlayer::triggeredEffects

	// 		<y>5__9++;
	IL_870f: ldarg.0
	IL_8710: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_8715: stloc.3
	// 		if (<y>5__9 < gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger.Count)
	IL_8716: ldarg.0
	IL_8717: ldloc.3
	IL_8718: ldc.i4.1
	IL_8719: add
	IL_871a: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'

	IL_871f: ldarg.0
	IL_8720: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_8725: ldloc.1
	IL_8726: ldfld class PlayerStats GamePlayer::Stats
	IL_872b: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_8730: ldarg.0
	IL_8731: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_8736: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_873b: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_8740: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Count()
	IL_8745: blt IL_85e3

	// 		gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger.Clear();
	IL_874a: ldloc.1
	IL_874b: ldfld class PlayerStats GamePlayer::Stats
	IL_8750: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_8755: ldarg.0
	IL_8756: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_875b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_8760: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_8765: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::Clear()
	// 		<effectCard>5__7 = null;
	IL_876a: ldarg.0
	IL_876b: ldnull
	IL_876c: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'

	// 		<h>5__8++;
	IL_8771: ldarg.0
	IL_8772: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_8777: stloc.3
	// 		if (<h>5__8 < gamePlayer.Stats.Specials.Count)
	IL_8778: ldarg.0
	IL_8779: ldloc.3
	IL_877a: ldc.i4.1
	IL_877b: add
	IL_877c: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'

	IL_8781: ldarg.0
	IL_8782: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_8787: ldloc.1
	IL_8788: ldfld class PlayerStats GamePlayer::Stats
	IL_878d: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_8792: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
	IL_8797: blt IL_85aa

	// 		if (gamePlayer.Stats.CurrentHP <= 0)
	IL_879c: ldloc.1
	IL_879d: ldfld class PlayerStats GamePlayer::Stats
	IL_87a2: ldfld int32 PlayerStats::CurrentHP
	IL_87a7: ldc.i4.0
	IL_87a8: bgt IL_9280

	// 			gamePlayer.GameOver();
	IL_87ad: ldloc.1
	IL_87ae: call instance void GamePlayer::GameOver()
	// 			return false;
	IL_87b3: ldc.i4.0
	IL_87b4: ret

	// 		gamePlayer.triggeredEffects = 0;
	IL_87b5: ldloc.1
	IL_87b6: ldc.i4.0
	IL_87b7: stfld int32 GamePlayer::triggeredEffects
	// 		if (gamePlayer.Stats.HiddenStatsEffectsToTrigger != null && gamePlayer.Stats.HiddenStatsEffectsToTrigger.Count > 0)
	IL_87bc: ldloc.1
	IL_87bd: ldfld class PlayerStats GamePlayer::Stats
	IL_87c2: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_87c7: brfalse IL_8acb

	IL_87cc: ldloc.1
	IL_87cd: ldfld class PlayerStats GamePlayer::Stats
	IL_87d2: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_87d7: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Count()
	IL_87dc: ldc.i4.0
	IL_87dd: ble IL_8acb

	// 			<effectCard>5__7 = null;
	IL_87e2: ldarg.0
	IL_87e3: ldnull
	IL_87e4: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 			<h>5__8 = 0;
	IL_87e9: ldarg.0
	IL_87ea: ldc.i4.0
	IL_87eb: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	// 			goto IL_8a99;
	IL_87f0: br IL_8a99

	// 			if (gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].Effects != null)
	IL_87f5: ldloc.1
	IL_87f6: ldfld class PlayerStats GamePlayer::Stats
	IL_87fb: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_8800: ldarg.0
	IL_8801: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_8806: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_880b: ldfld class Card VariableTriggeredEffect::Effects
	IL_8810: ldnull
	IL_8811: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_8816: brfalse IL_88f3

	// 				<effectCard>5__7 = gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].Effects.SpawnCard(instantiate: true);
	IL_881b: ldarg.0
	IL_881c: ldloc.1
	IL_881d: ldfld class PlayerStats GamePlayer::Stats
	IL_8822: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_8827: ldarg.0
	IL_8828: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_882d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_8832: ldfld class Card VariableTriggeredEffect::Effects
	IL_8837: ldc.i4.1
	IL_8838: callvirt instance class InGameCard Card::SpawnCard(bool)
	IL_883d: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				if ((bool)gamePlayer.TextPrefabs.EnemySpecial)
	IL_8842: ldloc.1
	IL_8843: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_8848: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_884d: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_8852: brfalse.s IL_88b8

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, <effectCard>5__7.Model.InGameName, gamePlayer.PlayedCardPos.position + new Vector3(0f, gamePlayer.effectsTextYOffset * (float)<h>5__8 + gamePlayer.effectsTextYOffset * (float)gamePlayer.triggeredEffects, 0f)));
	IL_8854: ldloc.1
	IL_8855: ldloc.1
	IL_8856: ldloc.1
	IL_8857: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_885c: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_8861: ldarg.0
	IL_8862: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_8867: ldfld class Card InGameCard::Model
	IL_886c: ldfld string Card::InGameName
	IL_8871: ldloc.1
	IL_8872: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_8877: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_887c: ldc.r4 0.0
	IL_8881: ldloc.1
	IL_8882: ldfld float32 GamePlayer::effectsTextYOffset
	IL_8887: ldarg.0
	IL_8888: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_888d: conv.r4
	IL_888e: mul
	IL_888f: ldloc.1
	IL_8890: ldfld float32 GamePlayer::effectsTextYOffset
	IL_8895: ldloc.1
	IL_8896: ldfld int32 GamePlayer::triggeredEffects
	IL_889b: conv.r4
	IL_889c: mul
	IL_889d: add
	IL_889e: ldc.r4 0.0
	IL_88a3: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_88a8: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_88ad: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_88b2: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_88b7: pop

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayCard(<effectCard>5__7, specialUse: true, ignoreChain: true));
	IL_88b8: ldarg.0
	IL_88b9: ldloc.1
	IL_88ba: ldloc.1
	IL_88bb: ldarg.0
	IL_88bc: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_88c1: ldc.i4.1
	IL_88c2: ldc.i4.1
	IL_88c3: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayCard(class InGameCard, bool, bool)
	IL_88c8: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_88cd: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 102;
	IL_88d2: ldarg.0
	IL_88d3: ldc.i4.s 102
	IL_88d5: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_88da: ldc.i4.1
	IL_88db: ret

	// 		<>1__state = -1;
	IL_88dc: ldarg.0
	IL_88dd: ldc.i4.m1
	IL_88de: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		Object.Destroy(<effectCard>5__7.gameObject);
	IL_88e3: ldarg.0
	IL_88e4: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_88e9: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_88ee: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.AddLootFromEnemy(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].UnlockedLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].UpgradeMessage));
	IL_88f3: ldarg.0
	IL_88f4: ldloc.1
	IL_88f5: ldloc.1
	IL_88f6: ldloc.1
	IL_88f7: ldfld class PlayerStats GamePlayer::Stats
	IL_88fc: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_8901: ldarg.0
	IL_8902: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_8907: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_890c: ldfld class LootPack[] VariableTriggeredEffect::UnlockedLoot
	IL_8911: ldloc.1
	IL_8912: ldfld class PlayerStats GamePlayer::Stats
	IL_8917: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_891c: ldarg.0
	IL_891d: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_8922: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_8927: ldfld string VariableTriggeredEffect::UpgradeMessage
	IL_892c: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::AddLootFromEnemy(class LootPack[], string)
	IL_8931: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_8936: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 		<>1__state = 103;
	IL_893b: ldarg.0
	IL_893c: ldc.i4.s 103
	IL_893e: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		return true;
	IL_8943: ldc.i4.1
	IL_8944: ret

	// 		<>1__state = -1;
	IL_8945: ldarg.0
	IL_8946: ldc.i4.m1
	IL_8947: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.AddInRunLoot(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].UnlockedInRunLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].RuleForInRunLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].RandomInRunAmt));
	IL_894c: ldarg.0
	IL_894d: ldloc.1
	IL_894e: ldloc.1
	IL_894f: ldloc.1
	IL_8950: ldfld class PlayerStats GamePlayer::Stats
	IL_8955: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_895a: ldarg.0
	IL_895b: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_8960: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_8965: ldfld class InRunLoot[] VariableTriggeredEffect::UnlockedInRunLoot
	IL_896a: ldloc.1
	IL_896b: ldfld class PlayerStats GamePlayer::Stats
	IL_8970: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_8975: ldarg.0
	IL_8976: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_897b: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_8980: ldfld valuetype LootRule VariableTriggeredEffect::RuleForInRunLoot
	IL_8985: ldloc.1
	IL_8986: ldfld class PlayerStats GamePlayer::Stats
	IL_898b: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_8990: ldarg.0
	IL_8991: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_8996: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_899b: ldfld int32 VariableTriggeredEffect::RandomInRunAmt
	IL_89a0: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::AddInRunLoot(class InRunLoot[], valuetype LootRule, int32)
	IL_89a5: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_89aa: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 		<>1__state = 104;
	IL_89af: ldarg.0
	IL_89b0: ldc.i4.s 104
	IL_89b2: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		return true;
	IL_89b7: ldc.i4.1
	IL_89b8: ret

	// 		<>1__state = -1;
	IL_89b9: ldarg.0
	IL_89ba: ldc.i4.m1
	IL_89bb: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		if (gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects != null && gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects.Length != 0)
	IL_89c0: ldloc.1
	IL_89c1: ldfld class PlayerStats GamePlayer::Stats
	IL_89c6: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_89cb: ldarg.0
	IL_89cc: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_89d1: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_89d6: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
	IL_89db: brfalse IL_8a7b

	IL_89e0: ldloc.1
	IL_89e1: ldfld class PlayerStats GamePlayer::Stats
	IL_89e6: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_89eb: ldarg.0
	IL_89ec: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_89f1: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_89f6: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
	IL_89fb: ldlen
	IL_89fc: brfalse.s IL_8a7b

	// 			for (int k = 0; k < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects.Length; k++)
	IL_89fe: ldc.i4.0
	IL_89ff: stloc.s 53
	// 				GameVarManager.ChangeVarValue(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects[k].Variable.VarID, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects[k].ComputeEffect(), updateEffects: true);
	IL_8a01: br.s IL_8a5a
	// loop start (head: IL_8a5a)
		IL_8a03: ldloc.1
		IL_8a04: ldfld class PlayerStats GamePlayer::Stats
		IL_8a09: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_8a0e: ldarg.0
		IL_8a0f: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
		IL_8a14: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_8a19: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_8a1e: ldloc.s 53
		IL_8a20: ldelem.ref
		IL_8a21: ldfld class GameVar ChanceHiddenVarEffect::Variable
		IL_8a26: ldfld string GameVar::VarID
		IL_8a2b: ldloc.1
		IL_8a2c: ldfld class PlayerStats GamePlayer::Stats
		IL_8a31: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_8a36: ldarg.0
		IL_8a37: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
		IL_8a3c: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_8a41: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_8a46: ldloc.s 53
		IL_8a48: ldelem.ref
		IL_8a49: callvirt instance int32 ChanceHiddenVarEffect::ComputeEffect()
		IL_8a4e: ldc.i4.1
		IL_8a4f: call void GameVarManager::ChangeVarValue(string, int32, bool)
		// 			for (int k = 0; k < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects.Length; k++)
		IL_8a54: ldloc.s 53
		IL_8a56: ldc.i4.1
		IL_8a57: add
		IL_8a58: stloc.s 53

		// 			for (int k = 0; k < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects.Length; k++)
		IL_8a5a: ldloc.s 53
		IL_8a5c: ldloc.1
		IL_8a5d: ldfld class PlayerStats GamePlayer::Stats
		IL_8a62: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_8a67: ldarg.0
		IL_8a68: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
		IL_8a6d: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_8a72: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_8a77: ldlen
		IL_8a78: conv.i4
		IL_8a79: blt.s IL_8a03
	// end loop

	// 		gamePlayer.triggeredEffects++;
	IL_8a7b: ldloc.1
	IL_8a7c: ldloc.1
	IL_8a7d: ldfld int32 GamePlayer::triggeredEffects
	IL_8a82: ldc.i4.1
	IL_8a83: add
	IL_8a84: stfld int32 GamePlayer::triggeredEffects
	// 		<h>5__8++;
	IL_8a89: ldarg.0
	IL_8a8a: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_8a8f: stloc.3
	// 		if (<h>5__8 < gamePlayer.Stats.HiddenStatsEffectsToTrigger.Count)
	IL_8a90: ldarg.0
	IL_8a91: ldloc.3
	IL_8a92: ldc.i4.1
	IL_8a93: add
	IL_8a94: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'

	IL_8a99: ldarg.0
	IL_8a9a: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_8a9f: ldloc.1
	IL_8aa0: ldfld class PlayerStats GamePlayer::Stats
	IL_8aa5: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_8aaa: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Count()
	IL_8aaf: blt IL_87f5

	// 		gamePlayer.Stats.HiddenStatsEffectsToTrigger.Clear();
	IL_8ab4: ldloc.1
	IL_8ab5: ldfld class PlayerStats GamePlayer::Stats
	IL_8aba: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_8abf: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::Clear()
	// 		<effectCard>5__7 = null;
	IL_8ac4: ldarg.0
	IL_8ac5: ldnull
	IL_8ac6: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'

	// 		if (gamePlayer.Stats.Specials != null && gamePlayer.Stats.Specials.Count > 0)
	IL_8acb: ldloc.1
	IL_8acc: ldfld class PlayerStats GamePlayer::Stats
	IL_8ad1: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_8ad6: brfalse IL_8cef

	IL_8adb: ldloc.1
	IL_8adc: ldfld class PlayerStats GamePlayer::Stats
	IL_8ae1: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_8ae6: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
	IL_8aeb: ldc.i4.0
	IL_8aec: ble IL_8cef

	// 			<h>5__8 = 0;
	IL_8af1: ldarg.0
	IL_8af2: ldc.i4.0
	IL_8af3: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	// 			goto IL_8cd4;
	IL_8af8: br IL_8cd4

	// 			if (gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger.Count > 0)
	IL_8afd: ldloc.1
	IL_8afe: ldfld class PlayerStats GamePlayer::Stats
	IL_8b03: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_8b08: ldarg.0
	IL_8b09: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_8b0e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_8b13: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_8b18: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Count()
	IL_8b1d: ldc.i4.0
	IL_8b1e: ble IL_8cc4

	// 				<effectCard>5__7 = null;
	IL_8b23: ldarg.0
	IL_8b24: ldnull
	IL_8b25: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				<y>5__9 = 0;
	IL_8b2a: ldarg.0
	IL_8b2b: ldc.i4.0
	IL_8b2c: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	// 				goto IL_8c72;
	IL_8b31: br IL_8c72

	// 			if (!(gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger[<y>5__9].Effects == null))
	IL_8b36: ldloc.1
	IL_8b37: ldfld class PlayerStats GamePlayer::Stats
	IL_8b3c: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_8b41: ldarg.0
	IL_8b42: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_8b47: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_8b4c: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_8b51: ldarg.0
	IL_8b52: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_8b57: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Item(int32)
	IL_8b5c: ldfld class Card StatTriggeredEffect::Effects
	IL_8b61: ldnull
	IL_8b62: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_8b67: brtrue IL_8c62

	// 				<effectCard>5__7 = gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger[<y>5__9].Effects.SpawnCard(instantiate: true);
	IL_8b6c: ldarg.0
	IL_8b6d: ldloc.1
	IL_8b6e: ldfld class PlayerStats GamePlayer::Stats
	IL_8b73: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_8b78: ldarg.0
	IL_8b79: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_8b7e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_8b83: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_8b88: ldarg.0
	IL_8b89: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_8b8e: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Item(int32)
	IL_8b93: ldfld class Card StatTriggeredEffect::Effects
	IL_8b98: ldc.i4.1
	IL_8b99: callvirt instance class InGameCard Card::SpawnCard(bool)
	IL_8b9e: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				if ((bool)gamePlayer.TextPrefabs.EnemySpecial)
	IL_8ba3: ldloc.1
	IL_8ba4: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_8ba9: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_8bae: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_8bb3: brfalse.s IL_8c19

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, <effectCard>5__7.Model.InGameName, gamePlayer.PlayedCardPos.position + new Vector3(0f, gamePlayer.effectsTextYOffset * (float)<y>5__9 + gamePlayer.effectsTextYOffset * (float)gamePlayer.triggeredEffects, 0f)));
	IL_8bb5: ldloc.1
	IL_8bb6: ldloc.1
	IL_8bb7: ldloc.1
	IL_8bb8: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_8bbd: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_8bc2: ldarg.0
	IL_8bc3: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_8bc8: ldfld class Card InGameCard::Model
	IL_8bcd: ldfld string Card::InGameName
	IL_8bd2: ldloc.1
	IL_8bd3: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_8bd8: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_8bdd: ldc.r4 0.0
	IL_8be2: ldloc.1
	IL_8be3: ldfld float32 GamePlayer::effectsTextYOffset
	IL_8be8: ldarg.0
	IL_8be9: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_8bee: conv.r4
	IL_8bef: mul
	IL_8bf0: ldloc.1
	IL_8bf1: ldfld float32 GamePlayer::effectsTextYOffset
	IL_8bf6: ldloc.1
	IL_8bf7: ldfld int32 GamePlayer::triggeredEffects
	IL_8bfc: conv.r4
	IL_8bfd: mul
	IL_8bfe: add
	IL_8bff: ldc.r4 0.0
	IL_8c04: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_8c09: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_8c0e: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_8c13: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_8c18: pop

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayCard(<effectCard>5__7, specialUse: true, ignoreChain: true));
	IL_8c19: ldarg.0
	IL_8c1a: ldloc.1
	IL_8c1b: ldloc.1
	IL_8c1c: ldarg.0
	IL_8c1d: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_8c22: ldc.i4.1
	IL_8c23: ldc.i4.1
	IL_8c24: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayCard(class InGameCard, bool, bool)
	IL_8c29: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_8c2e: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 105;
	IL_8c33: ldarg.0
	IL_8c34: ldc.i4.s 105
	IL_8c36: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_8c3b: ldc.i4.1
	IL_8c3c: ret

	// 		<>1__state = -1;
	IL_8c3d: ldarg.0
	IL_8c3e: ldc.i4.m1
	IL_8c3f: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		Object.Destroy(<effectCard>5__7.gameObject);
	IL_8c44: ldarg.0
	IL_8c45: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_8c4a: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_8c4f: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)
	// 		gamePlayer.triggeredEffects++;
	IL_8c54: ldloc.1
	IL_8c55: ldloc.1
	IL_8c56: ldfld int32 GamePlayer::triggeredEffects
	IL_8c5b: ldc.i4.1
	IL_8c5c: add
	IL_8c5d: stfld int32 GamePlayer::triggeredEffects

	// 		<y>5__9++;
	IL_8c62: ldarg.0
	IL_8c63: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_8c68: stloc.3
	// 		if (<y>5__9 < gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger.Count)
	IL_8c69: ldarg.0
	IL_8c6a: ldloc.3
	IL_8c6b: ldc.i4.1
	IL_8c6c: add
	IL_8c6d: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'

	IL_8c72: ldarg.0
	IL_8c73: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_8c78: ldloc.1
	IL_8c79: ldfld class PlayerStats GamePlayer::Stats
	IL_8c7e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_8c83: ldarg.0
	IL_8c84: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_8c89: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_8c8e: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_8c93: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Count()
	IL_8c98: blt IL_8b36

	// 		gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger.Clear();
	IL_8c9d: ldloc.1
	IL_8c9e: ldfld class PlayerStats GamePlayer::Stats
	IL_8ca3: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_8ca8: ldarg.0
	IL_8ca9: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_8cae: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_8cb3: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_8cb8: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::Clear()
	// 		<effectCard>5__7 = null;
	IL_8cbd: ldarg.0
	IL_8cbe: ldnull
	IL_8cbf: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'

	// 		<h>5__8++;
	IL_8cc4: ldarg.0
	IL_8cc5: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_8cca: stloc.3
	// 		if (<h>5__8 < gamePlayer.Stats.Specials.Count)
	IL_8ccb: ldarg.0
	IL_8ccc: ldloc.3
	IL_8ccd: ldc.i4.1
	IL_8cce: add
	IL_8ccf: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'

	IL_8cd4: ldarg.0
	IL_8cd5: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_8cda: ldloc.1
	IL_8cdb: ldfld class PlayerStats GamePlayer::Stats
	IL_8ce0: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_8ce5: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
	IL_8cea: blt IL_8afd

	// 		if (gamePlayer.Stats.CurrentHP <= 0)
	IL_8cef: ldloc.1
	IL_8cf0: ldfld class PlayerStats GamePlayer::Stats
	IL_8cf5: ldfld int32 PlayerStats::CurrentHP
	IL_8cfa: ldc.i4.0
	IL_8cfb: bgt IL_9280

	// 			gamePlayer.GameOver();
	IL_8d00: ldloc.1
	IL_8d01: call instance void GamePlayer::GameOver()
	// 			return false;
	IL_8d06: ldc.i4.0
	IL_8d07: ret

	// 		gamePlayer.triggeredEffects = 0;
	IL_8d08: ldloc.1
	IL_8d09: ldc.i4.0
	IL_8d0a: stfld int32 GamePlayer::triggeredEffects
	// 		if (gamePlayer.Stats.HiddenStatsEffectsToTrigger != null && gamePlayer.Stats.HiddenStatsEffectsToTrigger.Count > 0)
	IL_8d0f: ldloc.1
	IL_8d10: ldfld class PlayerStats GamePlayer::Stats
	IL_8d15: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_8d1a: brfalse IL_901e

	IL_8d1f: ldloc.1
	IL_8d20: ldfld class PlayerStats GamePlayer::Stats
	IL_8d25: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_8d2a: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Count()
	IL_8d2f: ldc.i4.0
	IL_8d30: ble IL_901e

	// 			<effectCard>5__7 = null;
	IL_8d35: ldarg.0
	IL_8d36: ldnull
	IL_8d37: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 			<h>5__8 = 0;
	IL_8d3c: ldarg.0
	IL_8d3d: ldc.i4.0
	IL_8d3e: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	// 			goto IL_8fec;
	IL_8d43: br IL_8fec

	// 			if (gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].Effects != null)
	IL_8d48: ldloc.1
	IL_8d49: ldfld class PlayerStats GamePlayer::Stats
	IL_8d4e: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_8d53: ldarg.0
	IL_8d54: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_8d59: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_8d5e: ldfld class Card VariableTriggeredEffect::Effects
	IL_8d63: ldnull
	IL_8d64: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Inequality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_8d69: brfalse IL_8e46

	// 				<effectCard>5__7 = gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].Effects.SpawnCard(instantiate: true);
	IL_8d6e: ldarg.0
	IL_8d6f: ldloc.1
	IL_8d70: ldfld class PlayerStats GamePlayer::Stats
	IL_8d75: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_8d7a: ldarg.0
	IL_8d7b: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_8d80: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_8d85: ldfld class Card VariableTriggeredEffect::Effects
	IL_8d8a: ldc.i4.1
	IL_8d8b: callvirt instance class InGameCard Card::SpawnCard(bool)
	IL_8d90: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				if ((bool)gamePlayer.TextPrefabs.EnemySpecial)
	IL_8d95: ldloc.1
	IL_8d96: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_8d9b: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_8da0: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_8da5: brfalse.s IL_8e0b

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, <effectCard>5__7.Model.InGameName, gamePlayer.PlayedCardPos.position + new Vector3(0f, gamePlayer.effectsTextYOffset * (float)<h>5__8 + gamePlayer.effectsTextYOffset * (float)gamePlayer.triggeredEffects, 0f)));
	IL_8da7: ldloc.1
	IL_8da8: ldloc.1
	IL_8da9: ldloc.1
	IL_8daa: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_8daf: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_8db4: ldarg.0
	IL_8db5: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_8dba: ldfld class Card InGameCard::Model
	IL_8dbf: ldfld string Card::InGameName
	IL_8dc4: ldloc.1
	IL_8dc5: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_8dca: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_8dcf: ldc.r4 0.0
	IL_8dd4: ldloc.1
	IL_8dd5: ldfld float32 GamePlayer::effectsTextYOffset
	IL_8dda: ldarg.0
	IL_8ddb: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_8de0: conv.r4
	IL_8de1: mul
	IL_8de2: ldloc.1
	IL_8de3: ldfld float32 GamePlayer::effectsTextYOffset
	IL_8de8: ldloc.1
	IL_8de9: ldfld int32 GamePlayer::triggeredEffects
	IL_8dee: conv.r4
	IL_8def: mul
	IL_8df0: add
	IL_8df1: ldc.r4 0.0
	IL_8df6: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_8dfb: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_8e00: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_8e05: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_8e0a: pop

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayCard(<effectCard>5__7, specialUse: true, ignoreChain: true));
	IL_8e0b: ldarg.0
	IL_8e0c: ldloc.1
	IL_8e0d: ldloc.1
	IL_8e0e: ldarg.0
	IL_8e0f: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_8e14: ldc.i4.1
	IL_8e15: ldc.i4.1
	IL_8e16: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayCard(class InGameCard, bool, bool)
	IL_8e1b: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_8e20: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 106;
	IL_8e25: ldarg.0
	IL_8e26: ldc.i4.s 106
	IL_8e28: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_8e2d: ldc.i4.1
	IL_8e2e: ret

	// 		<>1__state = -1;
	IL_8e2f: ldarg.0
	IL_8e30: ldc.i4.m1
	IL_8e31: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		Object.Destroy(<effectCard>5__7.gameObject);
	IL_8e36: ldarg.0
	IL_8e37: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_8e3c: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_8e41: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)

	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.AddLootFromEnemy(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].UnlockedLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].UpgradeMessage));
	IL_8e46: ldarg.0
	IL_8e47: ldloc.1
	IL_8e48: ldloc.1
	IL_8e49: ldloc.1
	IL_8e4a: ldfld class PlayerStats GamePlayer::Stats
	IL_8e4f: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_8e54: ldarg.0
	IL_8e55: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_8e5a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_8e5f: ldfld class LootPack[] VariableTriggeredEffect::UnlockedLoot
	IL_8e64: ldloc.1
	IL_8e65: ldfld class PlayerStats GamePlayer::Stats
	IL_8e6a: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_8e6f: ldarg.0
	IL_8e70: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_8e75: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_8e7a: ldfld string VariableTriggeredEffect::UpgradeMessage
	IL_8e7f: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::AddLootFromEnemy(class LootPack[], string)
	IL_8e84: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_8e89: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 		<>1__state = 107;
	IL_8e8e: ldarg.0
	IL_8e8f: ldc.i4.s 107
	IL_8e91: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		return true;
	IL_8e96: ldc.i4.1
	IL_8e97: ret

	// 		<>1__state = -1;
	IL_8e98: ldarg.0
	IL_8e99: ldc.i4.m1
	IL_8e9a: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		<>2__current = gamePlayer.StartCoroutine(gamePlayer.AddInRunLoot(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].UnlockedInRunLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].RuleForInRunLoot, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].RandomInRunAmt));
	IL_8e9f: ldarg.0
	IL_8ea0: ldloc.1
	IL_8ea1: ldloc.1
	IL_8ea2: ldloc.1
	IL_8ea3: ldfld class PlayerStats GamePlayer::Stats
	IL_8ea8: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_8ead: ldarg.0
	IL_8eae: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_8eb3: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_8eb8: ldfld class InRunLoot[] VariableTriggeredEffect::UnlockedInRunLoot
	IL_8ebd: ldloc.1
	IL_8ebe: ldfld class PlayerStats GamePlayer::Stats
	IL_8ec3: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_8ec8: ldarg.0
	IL_8ec9: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_8ece: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_8ed3: ldfld valuetype LootRule VariableTriggeredEffect::RuleForInRunLoot
	IL_8ed8: ldloc.1
	IL_8ed9: ldfld class PlayerStats GamePlayer::Stats
	IL_8ede: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_8ee3: ldarg.0
	IL_8ee4: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_8ee9: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_8eee: ldfld int32 VariableTriggeredEffect::RandomInRunAmt
	IL_8ef3: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::AddInRunLoot(class InRunLoot[], valuetype LootRule, int32)
	IL_8ef8: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_8efd: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 		<>1__state = 108;
	IL_8f02: ldarg.0
	IL_8f03: ldc.i4.s 108
	IL_8f05: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		return true;
	IL_8f0a: ldc.i4.1
	IL_8f0b: ret

	// 		<>1__state = -1;
	IL_8f0c: ldarg.0
	IL_8f0d: ldc.i4.m1
	IL_8f0e: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		if (gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects != null && gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects.Length != 0)
	IL_8f13: ldloc.1
	IL_8f14: ldfld class PlayerStats GamePlayer::Stats
	IL_8f19: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_8f1e: ldarg.0
	IL_8f1f: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_8f24: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_8f29: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
	IL_8f2e: brfalse IL_8fce

	IL_8f33: ldloc.1
	IL_8f34: ldfld class PlayerStats GamePlayer::Stats
	IL_8f39: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_8f3e: ldarg.0
	IL_8f3f: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_8f44: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
	IL_8f49: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
	IL_8f4e: ldlen
	IL_8f4f: brfalse.s IL_8fce

	// 			for (int i = 0; i < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects.Length; i++)
	IL_8f51: ldc.i4.0
	IL_8f52: stloc.s 54
	// 				GameVarManager.ChangeVarValue(gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects[i].Variable.VarID, gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects[i].ComputeEffect(), updateEffects: true);
	IL_8f54: br.s IL_8fad
	// loop start (head: IL_8fad)
		IL_8f56: ldloc.1
		IL_8f57: ldfld class PlayerStats GamePlayer::Stats
		IL_8f5c: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_8f61: ldarg.0
		IL_8f62: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
		IL_8f67: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_8f6c: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_8f71: ldloc.s 54
		IL_8f73: ldelem.ref
		IL_8f74: ldfld class GameVar ChanceHiddenVarEffect::Variable
		IL_8f79: ldfld string GameVar::VarID
		IL_8f7e: ldloc.1
		IL_8f7f: ldfld class PlayerStats GamePlayer::Stats
		IL_8f84: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_8f89: ldarg.0
		IL_8f8a: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
		IL_8f8f: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_8f94: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_8f99: ldloc.s 54
		IL_8f9b: ldelem.ref
		IL_8f9c: callvirt instance int32 ChanceHiddenVarEffect::ComputeEffect()
		IL_8fa1: ldc.i4.1
		IL_8fa2: call void GameVarManager::ChangeVarValue(string, int32, bool)
		// 			for (int i = 0; i < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects.Length; i++)
		IL_8fa7: ldloc.s 54
		IL_8fa9: ldc.i4.1
		IL_8faa: add
		IL_8fab: stloc.s 54

		// 			for (int i = 0; i < gamePlayer.Stats.HiddenStatsEffectsToTrigger[<h>5__8].VariableEffects.Length; i++)
		IL_8fad: ldloc.s 54
		IL_8faf: ldloc.1
		IL_8fb0: ldfld class PlayerStats GamePlayer::Stats
		IL_8fb5: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
		IL_8fba: ldarg.0
		IL_8fbb: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
		IL_8fc0: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Item(int32)
		IL_8fc5: ldfld class ChanceHiddenVarEffect[] VariableTriggeredEffect::VariableEffects
		IL_8fca: ldlen
		IL_8fcb: conv.i4
		IL_8fcc: blt.s IL_8f56
	// end loop

	// 		gamePlayer.triggeredEffects++;
	IL_8fce: ldloc.1
	IL_8fcf: ldloc.1
	IL_8fd0: ldfld int32 GamePlayer::triggeredEffects
	IL_8fd5: ldc.i4.1
	IL_8fd6: add
	IL_8fd7: stfld int32 GamePlayer::triggeredEffects
	// 		<h>5__8++;
	IL_8fdc: ldarg.0
	IL_8fdd: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_8fe2: stloc.3
	// 		if (<h>5__8 < gamePlayer.Stats.HiddenStatsEffectsToTrigger.Count)
	IL_8fe3: ldarg.0
	IL_8fe4: ldloc.3
	IL_8fe5: ldc.i4.1
	IL_8fe6: add
	IL_8fe7: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'

	IL_8fec: ldarg.0
	IL_8fed: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_8ff2: ldloc.1
	IL_8ff3: ldfld class PlayerStats GamePlayer::Stats
	IL_8ff8: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_8ffd: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::get_Count()
	IL_9002: blt IL_8d48

	// 		gamePlayer.Stats.HiddenStatsEffectsToTrigger.Clear();
	IL_9007: ldloc.1
	IL_9008: ldfld class PlayerStats GamePlayer::Stats
	IL_900d: ldfld class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect> PlayerStats::HiddenStatsEffectsToTrigger
	IL_9012: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class VariableTriggeredEffect>::Clear()
	// 		<effectCard>5__7 = null;
	IL_9017: ldarg.0
	IL_9018: ldnull
	IL_9019: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'

	// 		if (gamePlayer.Stats.Specials != null && gamePlayer.Stats.Specials.Count > 0)
	IL_901e: ldloc.1
	IL_901f: ldfld class PlayerStats GamePlayer::Stats
	IL_9024: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_9029: brfalse IL_9242

	IL_902e: ldloc.1
	IL_902f: ldfld class PlayerStats GamePlayer::Stats
	IL_9034: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_9039: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
	IL_903e: ldc.i4.0
	IL_903f: ble IL_9242

	// 			<h>5__8 = 0;
	IL_9044: ldarg.0
	IL_9045: ldc.i4.0
	IL_9046: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	// 			goto IL_9227;
	IL_904b: br IL_9227

	// 			if (gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger.Count > 0)
	IL_9050: ldloc.1
	IL_9051: ldfld class PlayerStats GamePlayer::Stats
	IL_9056: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_905b: ldarg.0
	IL_905c: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_9061: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_9066: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_906b: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Count()
	IL_9070: ldc.i4.0
	IL_9071: ble IL_9217

	// 				<effectCard>5__7 = null;
	IL_9076: ldarg.0
	IL_9077: ldnull
	IL_9078: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				<y>5__9 = 0;
	IL_907d: ldarg.0
	IL_907e: ldc.i4.0
	IL_907f: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	// 				goto IL_91c5;
	IL_9084: br IL_91c5

	// 			if (!(gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger[<y>5__9].Effects == null))
	IL_9089: ldloc.1
	IL_908a: ldfld class PlayerStats GamePlayer::Stats
	IL_908f: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_9094: ldarg.0
	IL_9095: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_909a: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_909f: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_90a4: ldarg.0
	IL_90a5: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_90aa: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Item(int32)
	IL_90af: ldfld class Card StatTriggeredEffect::Effects
	IL_90b4: ldnull
	IL_90b5: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Equality(class [UnityEngine.CoreModule]UnityEngine.Object, class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_90ba: brtrue IL_91b5

	// 				<effectCard>5__7 = gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger[<y>5__9].Effects.SpawnCard(instantiate: true);
	IL_90bf: ldarg.0
	IL_90c0: ldloc.1
	IL_90c1: ldfld class PlayerStats GamePlayer::Stats
	IL_90c6: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_90cb: ldarg.0
	IL_90cc: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_90d1: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_90d6: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_90db: ldarg.0
	IL_90dc: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_90e1: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Item(int32)
	IL_90e6: ldfld class Card StatTriggeredEffect::Effects
	IL_90eb: ldc.i4.1
	IL_90ec: callvirt instance class InGameCard Card::SpawnCard(bool)
	IL_90f1: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	// 				if ((bool)gamePlayer.TextPrefabs.EnemySpecial)
	IL_90f6: ldloc.1
	IL_90f7: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_90fc: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_9101: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_9106: brfalse.s IL_916c

	// 					gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.EnemySpecial, <effectCard>5__7.Model.InGameName, gamePlayer.PlayedCardPos.position + new Vector3(0f, gamePlayer.effectsTextYOffset * (float)<y>5__9 + gamePlayer.effectsTextYOffset * (float)gamePlayer.triggeredEffects, 0f)));
	IL_9108: ldloc.1
	IL_9109: ldloc.1
	IL_910a: ldloc.1
	IL_910b: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_9110: ldfld class AnimatedText TextObjects::EnemySpecial
	IL_9115: ldarg.0
	IL_9116: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_911b: ldfld class Card InGameCard::Model
	IL_9120: ldfld string Card::InGameName
	IL_9125: ldloc.1
	IL_9126: ldfld class [UnityEngine.CoreModule]UnityEngine.Transform GamePlayer::PlayedCardPos
	IL_912b: callvirt instance valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Transform::get_position()
	IL_9130: ldc.r4 0.0
	IL_9135: ldloc.1
	IL_9136: ldfld float32 GamePlayer::effectsTextYOffset
	IL_913b: ldarg.0
	IL_913c: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_9141: conv.r4
	IL_9142: mul
	IL_9143: ldloc.1
	IL_9144: ldfld float32 GamePlayer::effectsTextYOffset
	IL_9149: ldloc.1
	IL_914a: ldfld int32 GamePlayer::triggeredEffects
	IL_914f: conv.r4
	IL_9150: mul
	IL_9151: add
	IL_9152: ldc.r4 0.0
	IL_9157: newobj instance void [UnityEngine.CoreModule]UnityEngine.Vector3::.ctor(float32, float32, float32)
	IL_915c: call valuetype [UnityEngine.CoreModule]UnityEngine.Vector3 [UnityEngine.CoreModule]UnityEngine.Vector3::op_Addition(valuetype [UnityEngine.CoreModule]UnityEngine.Vector3, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_9161: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string, valuetype [UnityEngine.CoreModule]UnityEngine.Vector3)
	IL_9166: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_916b: pop

	// 				<>2__current = gamePlayer.StartCoroutine(gamePlayer.PlayCard(<effectCard>5__7, specialUse: true, ignoreChain: true));
	IL_916c: ldarg.0
	IL_916d: ldloc.1
	IL_916e: ldloc.1
	IL_916f: ldarg.0
	IL_9170: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_9175: ldc.i4.1
	IL_9176: ldc.i4.1
	IL_9177: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayCard(class InGameCard, bool, bool)
	IL_917c: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_9181: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 				<>1__state = 109;
	IL_9186: ldarg.0
	IL_9187: ldc.i4.s 109
	IL_9189: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 				return true;
	IL_918e: ldc.i4.1
	IL_918f: ret

	// 		<>1__state = -1;
	IL_9190: ldarg.0
	IL_9191: ldc.i4.m1
	IL_9192: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 		Object.Destroy(<effectCard>5__7.gameObject);
	IL_9197: ldarg.0
	IL_9198: ldfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'
	IL_919d: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_91a2: call void [UnityEngine.CoreModule]UnityEngine.Object::Destroy(class [UnityEngine.CoreModule]UnityEngine.Object)
	// 		gamePlayer.triggeredEffects++;
	IL_91a7: ldloc.1
	IL_91a8: ldloc.1
	IL_91a9: ldfld int32 GamePlayer::triggeredEffects
	IL_91ae: ldc.i4.1
	IL_91af: add
	IL_91b0: stfld int32 GamePlayer::triggeredEffects

	// 		<y>5__9++;
	IL_91b5: ldarg.0
	IL_91b6: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_91bb: stloc.3
	// 		if (<y>5__9 < gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger.Count)
	IL_91bc: ldarg.0
	IL_91bd: ldloc.3
	IL_91be: ldc.i4.1
	IL_91bf: add
	IL_91c0: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'

	IL_91c5: ldarg.0
	IL_91c6: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<y>5__9'
	IL_91cb: ldloc.1
	IL_91cc: ldfld class PlayerStats GamePlayer::Stats
	IL_91d1: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_91d6: ldarg.0
	IL_91d7: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_91dc: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_91e1: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_91e6: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::get_Count()
	IL_91eb: blt IL_9089

	// 		gamePlayer.Stats.Specials[<h>5__8].EffectsToTrigger.Clear();
	IL_91f0: ldloc.1
	IL_91f1: ldfld class PlayerStats GamePlayer::Stats
	IL_91f6: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_91fb: ldarg.0
	IL_91fc: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_9201: callvirt instance !0 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Item(int32)
	IL_9206: ldfld class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect> InGameSpecialStat::EffectsToTrigger
	IL_920b: callvirt instance void class [netstandard]System.Collections.Generic.List`1<class StatTriggeredEffect>::Clear()
	// 		<effectCard>5__7 = null;
	IL_9210: ldarg.0
	IL_9211: ldnull
	IL_9212: stfld class InGameCard GamePlayer/'<EnemyTurn>d__173'::'<effectCard>5__7'

	// 		<h>5__8++;
	IL_9217: ldarg.0
	IL_9218: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_921d: stloc.3
	// 		if (<h>5__8 < gamePlayer.Stats.Specials.Count)
	IL_921e: ldarg.0
	IL_921f: ldloc.3
	IL_9220: ldc.i4.1
	IL_9221: add
	IL_9222: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'

	IL_9227: ldarg.0
	IL_9228: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<h>5__8'
	IL_922d: ldloc.1
	IL_922e: ldfld class PlayerStats GamePlayer::Stats
	IL_9233: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat> PlayerStats::Specials
	IL_9238: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameSpecialStat>::get_Count()
	IL_923d: blt IL_9050

	// 		if (gamePlayer.Stats.CurrentHP <= 0)
	IL_9242: ldloc.1
	IL_9243: ldfld class PlayerStats GamePlayer::Stats
	IL_9248: ldfld int32 PlayerStats::CurrentHP
	IL_924d: ldc.i4.0
	IL_924e: bgt.s IL_9258

	// 			gamePlayer.GameOver();
	IL_9250: ldloc.1
	IL_9251: call instance void GamePlayer::GameOver()
	// 			return false;
	IL_9256: ldc.i4.0
	IL_9257: ret

	// 		<x>5__6++;
	IL_9258: ldarg.0
	IL_9259: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_925e: stloc.3
	// 		if (<x>5__6 < <currentEnemy>5__2.CurrentFury + 1)
	IL_925f: ldarg.0
	IL_9260: ldloc.3
	IL_9261: ldc.i4.1
	IL_9262: add
	IL_9263: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'

	IL_9268: ldarg.0
	IL_9269: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<x>5__6'
	IL_926e: ldarg.0
	IL_926f: ldfld class InGameEnemy GamePlayer/'<EnemyTurn>d__173'::'<currentEnemy>5__2'
	IL_9274: ldfld int32 InGameEnemy::CurrentFury
	IL_9279: ldc.i4.1
	IL_927a: add
	IL_927b: blt IL_4b5f

	// 		<tmpSpecialsToActivate>5__5 = null;
	IL_9280: ldarg.0
	IL_9281: ldnull
	IL_9282: stfld class [netstandard]System.Collections.Generic.List`1<int32> GamePlayer/'<EnemyTurn>d__173'::'<tmpSpecialsToActivate>5__5'

	// 		<i>5__3++;
	IL_9287: ldarg.0
	IL_9288: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<i>5__3'
	IL_928d: stloc.3
	// 		if (<i>5__3 < gamePlayer.currentEnemies.Count)
	IL_928e: ldarg.0
	IL_928f: ldloc.3
	IL_9290: ldc.i4.1
	IL_9291: add
	IL_9292: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<i>5__3'

	IL_9297: ldarg.0
	IL_9298: ldfld int32 GamePlayer/'<EnemyTurn>d__173'::'<i>5__3'
	IL_929d: ldloc.1
	IL_929e: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> GamePlayer::currentEnemies
	IL_92a3: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_92a8: blt IL_0593

	// 		gamePlayer.PassAllDefense = false;
	IL_92ad: ldloc.1
	IL_92ae: ldc.i4.0
	IL_92af: stfld bool GamePlayer::PassAllDefense
	// 		gamePlayer.currentEnemyIndex = 0;
	IL_92b4: ldloc.1
	IL_92b5: ldc.i4.0
	IL_92b6: stfld int32 GamePlayer::currentEnemyIndex
	// 		if ((bool)gamePlayer.Stats.Graphics.EndTurnButtonText)
	IL_92bb: ldloc.1
	IL_92bc: ldfld class PlayerStats GamePlayer::Stats
	IL_92c1: ldfld class PlayerStatsGraphics PlayerStats::Graphics
	IL_92c6: ldfld class [UnityEngine.UI]UnityEngine.UI.Text PlayerStatsGraphics::EndTurnButtonText
	IL_92cb: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_92d0: brfalse.s IL_92ec

	// 			gamePlayer.Stats.Graphics.EndTurnButtonText.text = "End Turn";
	IL_92d2: ldloc.1
	IL_92d3: ldfld class PlayerStats GamePlayer::Stats
	IL_92d8: ldfld class PlayerStatsGraphics PlayerStats::Graphics
	IL_92dd: ldfld class [UnityEngine.UI]UnityEngine.UI.Text PlayerStatsGraphics::EndTurnButtonText
	IL_92e2: ldstr "End Turn"
	IL_92e7: callvirt instance void [UnityEngine.UI]UnityEngine.UI.Text::set_text(string)

	// 		if ((bool)gamePlayer.Stats.Graphics.PassAllButton)
	IL_92ec: ldloc.1
	IL_92ed: ldfld class PlayerStats GamePlayer::Stats
	IL_92f2: ldfld class PlayerStatsGraphics PlayerStats::Graphics
	IL_92f7: ldfld class [UnityEngine.UI]UnityEngine.UI.Button PlayerStatsGraphics::PassAllButton
	IL_92fc: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_9301: brfalse.s IL_931e

	// 			gamePlayer.Stats.Graphics.PassAllButton.gameObject.SetActive(value: false);
	IL_9303: ldloc.1
	IL_9304: ldfld class PlayerStats GamePlayer::Stats
	IL_9309: ldfld class PlayerStatsGraphics PlayerStats::Graphics
	IL_930e: ldfld class [UnityEngine.UI]UnityEngine.UI.Button PlayerStatsGraphics::PassAllButton
	IL_9313: callvirt instance class [UnityEngine.CoreModule]UnityEngine.GameObject [UnityEngine.CoreModule]UnityEngine.Component::get_gameObject()
	IL_9318: ldc.i4.0
	IL_9319: callvirt instance void [UnityEngine.CoreModule]UnityEngine.GameObject::SetActive(bool)

	// 		if (!ambushTurn || gamePlayer.Ambush())
	IL_931e: ldarg.0
	IL_931f: ldfld bool GamePlayer/'<EnemyTurn>d__173'::ambushTurn
	IL_9324: brfalse.s IL_932e

	IL_9326: ldloc.1
	IL_9327: call instance bool GamePlayer::Ambush()
	IL_932c: brfalse.s IL_9377

	// 			gamePlayer.LastPlayedCard = null;
	IL_932e: ldloc.1
	IL_932f: ldnull
	IL_9330: stfld class Card GamePlayer::LastPlayedCard
	// 			if (gamePlayer.ChainCount > 0)
	IL_9335: ldloc.1
	IL_9336: ldfld int32 GamePlayer::ChainCount
	IL_933b: ldc.i4.0
	IL_933c: ble.s IL_9370

	// 				if (!gamePlayer.TutorialSetup.TutorialActive && !gamePlayer.TrainingParams)
	IL_933e: ldloc.1
	IL_933f: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_9344: ldfld bool TutorialObjects::TutorialActive
	IL_9349: brtrue.s IL_9369

	IL_934b: ldloc.1
	IL_934c: ldfld class TrainingProgram GamePlayer::TrainingParams
	IL_9351: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_9356: brtrue.s IL_9369

	// 					KartridgeStatsManager.SubmitStat("LongestChainPlayed", gamePlayer.ChainCount);
	IL_9358: ldstr "LongestChainPlayed"
	IL_935d: ldloc.1
	IL_935e: ldfld int32 GamePlayer::ChainCount
	IL_9363: conv.i8
	IL_9364: call void KartridgeStatsManager::SubmitStat(string, int64)

	// 				gamePlayer.ChainCount = 0;
	IL_9369: ldloc.1
	IL_936a: ldc.i4.0
	IL_936b: stfld int32 GamePlayer::ChainCount

	// 			gamePlayer.SecondToLastPlayedCard = null;
	IL_9370: ldloc.1
	IL_9371: ldnull
	IL_9372: stfld class Card GamePlayer::SecondToLastPlayedCard

	// 		if (gamePlayer.OnlyPassiveEnemiesRemaining)
	IL_9377: ldloc.1
	IL_9378: call instance bool GamePlayer::get_OnlyPassiveEnemiesRemaining()
	IL_937d: brfalse.s IL_93a2

	// 			<>2__current = gamePlayer.StartCoroutine(gamePlayer.ClearRoomOfPassiveEnemies());
	IL_937f: ldarg.0
	IL_9380: ldloc.1
	IL_9381: ldloc.1
	IL_9382: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::ClearRoomOfPassiveEnemies()
	IL_9387: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_938c: stfld object GamePlayer/'<EnemyTurn>d__173'::'<>2__current'
	// 			<>1__state = 110;
	IL_9391: ldarg.0
	IL_9392: ldc.i4.s 110
	IL_9394: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'
	// 			return true;
	IL_9399: ldc.i4.1
	IL_939a: ret

	// 			<>1__state = -1;
	IL_939b: ldarg.0
	IL_939c: ldc.i4.m1
	IL_939d: stfld int32 GamePlayer/'<EnemyTurn>d__173'::'<>1__state'

	// 	if (gamePlayer.CurrentRoom.CurrentEnemies.Count == 0 && gamePlayer.CurrentRoom.DynamicHiddenEnemies.Count == 0)
	IL_93a2: ldloc.1
	IL_93a3: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_93a8: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_93ad: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_93b2: brtrue.s IL_93d8

	IL_93b4: ldloc.1
	IL_93b5: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_93ba: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::DynamicHiddenEnemies
	IL_93bf: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_93c4: brtrue.s IL_93d8

	// 		gamePlayer.StartCoroutine(gamePlayer.EndBattle());
	IL_93c6: ldloc.1
	IL_93c7: ldloc.1
	IL_93c8: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::EndBattle()
	IL_93cd: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_93d2: pop
	// 	else if (!ambushTurn)
	IL_93d3: br IL_9464

	IL_93d8: ldarg.0
	IL_93d9: ldfld bool GamePlayer/'<EnemyTurn>d__173'::ambushTurn
	IL_93de: brtrue.s IL_93f1

	// 		gamePlayer.StartCoroutine(gamePlayer.TurnBeginning(1, firstTurn: false));
	IL_93e0: ldloc.1
	IL_93e1: ldloc.1
	IL_93e2: ldc.i4.1
	IL_93e3: ldc.i4.0
	IL_93e4: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::TurnBeginning(int32, bool)
	IL_93e9: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_93ee: pop
	// 		if (gamePlayer.Ambush() && (bool)gamePlayer.TextPrefabs.YourTurn && gamePlayer.CurrentRoom.CurrentEnemies.Count > 0)
	IL_93ef: br.s IL_9464

	IL_93f1: ldloc.1
	IL_93f2: call instance bool GamePlayer::Ambush()
	IL_93f7: brfalse.s IL_943b

	IL_93f9: ldloc.1
	IL_93fa: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_93ff: ldfld class AnimatedText TextObjects::YourTurn
	IL_9404: call bool [UnityEngine.CoreModule]UnityEngine.Object::op_Implicit(class [UnityEngine.CoreModule]UnityEngine.Object)
	IL_9409: brfalse.s IL_943b

	// 			gamePlayer.StartCoroutine(gamePlayer.PlayText(gamePlayer.TextPrefabs.YourTurn, "Your Turn"));
	IL_940b: ldloc.1
	IL_940c: ldfld class InGameRoom GamePlayer::CurrentRoom
	IL_9411: ldfld class [netstandard]System.Collections.Generic.List`1<class InGameEnemy> InGameRoom::CurrentEnemies
	IL_9416: callvirt instance int32 class [netstandard]System.Collections.Generic.List`1<class InGameEnemy>::get_Count()
	IL_941b: ldc.i4.0
	IL_941c: ble.s IL_943b

	IL_941e: ldloc.1
	IL_941f: ldloc.1
	IL_9420: ldloc.1
	IL_9421: ldfld class TextObjects GamePlayer::TextPrefabs
	IL_9426: ldfld class AnimatedText TextObjects::YourTurn
	IL_942b: ldstr "Your Turn"
	IL_9430: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PlayText(class AnimatedText, string)
	IL_9435: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_943a: pop

	// 		gamePlayer.CurrentStage = GameStage.PickCard;
	IL_943b: ldloc.1
	IL_943c: ldc.i4.2
	IL_943d: stfld valuetype GameStage GamePlayer::CurrentStage
	// 		if (!gamePlayer.TutorialSetup.TutorialActive)
	IL_9442: ldloc.1
	IL_9443: ldfld class TutorialObjects GamePlayer::TutorialSetup
	IL_9448: ldfld bool TutorialObjects::TutorialActive
	IL_944d: brtrue.s IL_9457

	// 			gamePlayer.SaveGame(GameOver: false, newSave: true);
	IL_944f: ldloc.1
	IL_9450: ldc.i4.0
	IL_9451: ldc.i4.1
	IL_9452: call instance void GamePlayer::SaveGame(bool, bool)

	// 		gamePlayer.StartCoroutine(gamePlayer.PickCard());
	IL_9457: ldloc.1
	IL_9458: ldloc.1
	IL_9459: call instance class [netstandard]System.Collections.IEnumerator GamePlayer::PickCard()
	IL_945e: call instance class [UnityEngine.CoreModule]UnityEngine.Coroutine [UnityEngine.CoreModule]UnityEngine.MonoBehaviour::StartCoroutine(class [netstandard]System.Collections.IEnumerator)
	IL_9463: pop

	// 	return false;
	IL_9464: ldc.i4.0
	IL_9465: ret
} // end of method '<EnemyTurn>d__173'::MoveNext
