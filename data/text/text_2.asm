_TradeWentToText::
	text_ram wStringBuffer
	text "は　ぶじ"
	line "@"
	text_ram wLinkEnemyTrainerName
	text "に　ひきとられました"
	done

_TradeForText::
	text "<PLAYER>が"
	line "@"
	text_ram wStringBuffer
	text "を　おくったかわりに"
	done

_TradeSendsText::
	text_ram wLinkEnemyTrainerName
	text "は"
	line "@"
	text_ram wNameBuffer
	text "を　くれます"
	done

_TradeWavesFarewellText::
	text_ram wLinkEnemyTrainerName
	text "が"
	line "なごりを　おしみながら"
	done

_TradeTransferredText::
	text_ram wNameBuffer
	text "を"
	line "おくってきます"
	done

_TradeTakeCareText::
	text_ram wNameBuffer
	text "を"
	line "かわいがってやってください"
	done

_TradeWillTradeText::
	text "これから"
	line "@"
	text_ram wLinkEnemyTrainerName
	text "の@"
	text_ram wNameBuffer
	text "と"
	done

_TradeforText::
	text "<PLAYER>の@"
	text_ram wStringBuffer
	text "を"
	line "こうかんします！"
	done

_PlaySlotMachineText::
	text "スロットマシーンが　ある！"
	line "あそびますか？"
	done

_OutOfCoinsSlotMachineText::
	text "コインが"
	line "なくなっちゃった<⋯>"
	done

_BetHowManySlotMachineText::
	text "コインを"
	line "なんまい　かけますか？"
	done

_StartSlotMachineText::
	text "スタート！"
	done

_NotEnoughCoinsSlotMachineText::
	text "コインが　たりません！"
	prompt

_OneMoreGoSlotMachineText::
	text "もう　１かい"
	line "あそびますか？"
	done

_LinedUpText::
	text "が　そろった！"
	line "コイン@"
	text_ram wStringBuffer
	text "まい　いただき！"
	done

_NotThisTimeText::
	text "はずれー"
	prompt

_DexSeenOwnedText::
	text "#ずかん:みつけたかず@"
	text_decimal wDexRatingNumMonsSeen, 1, 3
	text_start
	line "　　　　　　　つかまえたかず@"
	text_decimal wDexRatingNumMonsOwned, 1, 3
	text_end

_DexRatingText::
	text "#ずかん　ひょうか:"
	done

_GymStatueText1::
	text_ram wGymCityName
	text "　#　ジム"
	line "@"
	text_ram wGymLeaderName
	text "　にんてい　<TRAINER>！"
	cont "<RIVAL>"
	done

_GymStatueText2::
	text_ram wGymCityName
	text "　#　ジム"
	line "@"
	text_ram wGymLeaderName
	text "　にんてい　<TRAINER>！"
	cont "<RIVAL>　<PLAYER>"
	done

_ViridianCityPokecenterGuyText::
	text "#センターに　あずけると"
	line "つかれて　うごけない"
	cont "#も　げんきに　なるよ！"
	done

_PewterCityPokecenterGuyText::
	text "ほぁーひゃ<⋯>！"

	para "プリンの　うたごえを　きくと<⋯>"
	line "たいていの　#は　ねむくなる"

	para "<⋯>そして"
	line "ぼくも<⋯>ぐー<⋯>"
	done

_CeruleanPokecenterGuyText::
	text "マサキ　にいちゃん"
	line "#　いっぱい　もってるよ！"

	para "めずらしい　#も"
	line "あつめてるって"
	done

_LavenderPokecenterGuyText::
	text "カラカラの　しゅぞくは"
	line "ほねを　かぶってる　だろ？"

	para "あれが　たかく　うれるんだって"
	done

_MtMoonPokecenterBenchGuyText::
	text "#を　たくさん　つかまえて"
	line "もちきれない　ときは"

	para "<PC>　つうしんで"
	line "あずけると　いいよ"
	done

_RockTunnelPokecenterGuyText::
	text "シオン　タウンで"
	line "ゆうれい　#が　でるって"
	cont "みんな　さわいでるよ"
	done

_VermilionPokecenterGuyText::
	text "たしかに　レベルの　たかい"
	line "#は　つよい　けど<⋯>"

	para "#の　タイプに　よって"
	line "にがてな　あいてが　ある　みたい"

	para "ぜったいに　つよい　#は"
	line "なかなか　いない　みたいだ"
	done

_CeladonCityPokecenterGuyText::
	text "ぼくも　じてんしゃ　もってたら"
	line "サイクリング　ロード　いきたーい！"
	done

_FuchsiaCityPokecenterGuyText::
	text "にいちゃん"
	line "#　ずかん　つくってる　なら"
	cont "サファリ　ゾーン　いくと　いいよ"

	para "めずらしい　#が"
	line "たくさん　はんしょく　してるって"
	done

_CinnabarPokecenterGuyText::
	text "しんかキャンセル　した　あとも"
	line "#は　わざを　おぼえるよ"

	para "わざを　おぼえさせて　いってから"
	line "しんか　させるのも　コツさ"
	done

_SaffronCityPokecenterGuyText1::
	text "あーあ<⋯>"
	line "#　してんのうが　きて"
	cont "<ROCKET>を　やっつけて"
	cont "くれると　いいな"
	done

_SaffronCityPokecenterGuyText2::
	text "<ROCKET>　にげてったね！"
	line "これからは　そと　あるいても"
	cont "ちっとも　こわくない！"
	cont "よかったね！"
	done

_CeladonCityHotelText::
	text "わーい！　りょこう　だぞー！"
	line "おねえちゃん　だいすき！"
	done

_BookcaseText::
	text "ほんだなに　ならんでいるのは"
	line "#の　ほん　ばかりだ"
	done

_NewBicycleText::
	text "ピッカピカの　じてんしゃだ！"
	done

_PushStartText::
	text "スタート　ボタンを　プシュ！"
	line "おすと　メニューが　ひらくなり"
	done

_SaveOptionText::
	text "セーブするには　#　レポート"
	line "こまめに　かくと　いいなり"
	done

_StrengthsAndWeaknessesText::
	text "#は　タイプに　よって"
	line "とくいな　タイプ"
	cont "にがてな　タイプが　いるなり"
	done

_TimesUpText::
	text "アナウンス『ピンポーン！"

	para "じかんが　きました！"
	prompt

_GameOverText::
	text "アナウンス『サファリ　ゲーム"
	line "おわり　でーす！"
	done

_CinnabarGymQuizIntroText::
	text "#　クイズ！"

	para "せいかい　すると　ドアが　あいて"
	line "つぎへ　すすめます！"

	para "まちがえたら　でしの　<TRAINER>と"
	line "たたかって　いただきます！"

	para "ここの　リーダーに　あう　まで"
	line "#の　たいりょくを"
	cont "とって　おきたいなら！"

	para "がんばって　こたえて　ください！"
	line "では　おこたえ　ください！"
	prompt

_CinnabarQuizQuestionsText1::
	text "#　キャタピーが　しんかすると"
	line "バタフリーに　なる？"
	done

_CinnabarQuizQuestionsText2::
	text "#　リーグ　にんてい"
	line "バッジは　ぜんぶで　９しゅるい？"
	done

_CinnabarQuizQuestionsText3::
	text "ニョロモは　３かい　しんかする"
	line "#　である？"
	done

_CinnabarQuizQuestionsText4::
	text "かみなり　タイプの　わざを"
	line "くりだした　とき"

	para "じめん　タイプの　#には"
	line "よく　きく？"
	done

_CinnabarQuizQuestionsText5::
	text "おなじ　レベルの　おなじ　#"
	line "でも　つかまえる　たびに"
	cont "つよさは　ちがう？"
	done

_CinnabarQuizQuestionsText6::
	text "「<TM>２８」とは"
	line "「しねしねこうせん」である？"
	done

_CinnabarGymQuizIncorrectText::
	text "ばか　はずれです<⋯>"
	prompt

_MagazinesText::
	text "#　ざっしが　ならんでる！"

	para "<⋯>#　てちょう"

	para "<⋯>#　グラフ"
	done

_BillsHouseMonitorText::
	text "<PC>の　がめんに"
	line "てんそうマシンと　でてます！"
	done

_BillsHousePokemonListText1::
	text "マサキくんの"
	line "おきにいり　#　リスト！"
	prompt

_BillsHousePokemonListText2::
	text "どれを　みせて　もらい　ますか？"
	done

_OakLabEmailText::
	text "<PC>を　みると"
	line "なんと　でんしメールが　きていた！"

	para "<⋯>　<⋯>　<⋯>"

	para "#を　つよく　そだてて"
	line "たたかう　#　<TRAINER>！"
	cont "ここに　さいきょうの"
	cont "<TRAINER>が　あつまり　ました"

	para "ばしょは　セキエイ　こうげんの"
	line "#　リーグ　ほんぶ　です！"
	cont "オーキドはかせも"
	cont "いちど　ごらん　ください"
	cont "<⋯>　#　リーグ　より"
	cont "<⋯>　<⋯>　<⋯>"
	done

_GameCornerCoinCaseText::
	text "コインケースを　もってない！"
	done

_GameCornerNoCoinsText::
	text "コインを　もってない！"
	done

_GameCornerOutOfOrderText::
	text "こしょう　ちゅう！"
	line "<⋯>　ざんねん　だけど　こわれてる"
	done

_GameCornerOutToLunchText::
	text "おしょくじ　ちゅう！"
	line "<⋯>　の　フダが　かけてある！"
	done

_GameCornerSomeonesKeysText::
	text "カギが　おいてある<⋯>"
	line "きっと　これは　だれかの　だいだ！"
	done

_JustAMomentText::
	text "ちょっと　まってね"
	done

_TurnPageText::
	text "つぎのページ　あけちゃおうか？"
	done

_ViridianSchoolNotebookText1::
	text "ノートを　のぞいた！"

	para "１ページめ　<⋯>"

	para "#は"
	line "モンスターボールで　つかまえて"
	cont "６つまで　もち　あるける"

	para "#を　そだてて　たたかわせる"
	line "ひとを　#　<TRAINER>という"
	prompt

_ViridianSchoolNotebookText2::
	text "２ページめ　<⋯>"

	para "#を　つかまえる　ときは"
	line "まず　よわらせてから！"
	cont "どくや　やけどで"

	para "よわらせても　いいよ！"
	line "げんきだと　うまく　とれないかも"
	prompt

_ViridianSchoolNotebookText3::
	text "３ページめ　<⋯>"

	para "#どうしを　たたかわせ"
	line "かつことは　<TRAINER>に　とって"
	cont "さいこうの　よろこび　である！"

	para "かくちの　#　ジムでは"
	line "いつも　はげしい"
	cont "たたかいが　くりひろげられてる！"
	prompt

_ViridianSchoolNotebookText4::
	text "４ページめ　<⋯>"

	para "#<TRAINER>の　もくひょうは"
	line "かくちの　ジムに　いる"

	para "つよい　<TRAINER>"
	line "８にんしゅうを　たおすこと！"

	para "さらに　#リーグ　ほんぶには"
	line "<⋯>　もうれつに　つよい！"

	para "してんのうが　くんりん　してる！"
	prompt

_EnemiesOnEverySideText::
	text "しめん　そか"
	done

_WhatGoesAroundComesAroundText::
	text "いんが　おうほう"
	done

_FightingDojoText::
	text "かくとう　どうじょう！"
	done

_IndigoPlateauHQText::
	text "セキエイこうげん"
	line "#リーグ　ほんぶ"
	done

_RedBedroomSNESText::
	text "<PLAYER>は"
	line "ファミコンを　してる！"
	cont "<⋯>　<⋯>　よし！"
	cont "そろそろ　でかけよう！"
	done

_Route15UpstairsBinocularsText::
	text "ぼうえんきょうを　のぞいた<⋯>"

	para "おおきな　とりが"
	line "キラキラ　ひかりながら"
	cont "うみの　ほうへ　とんでいく<⋯>"
	done

_AerodactylFossilText::
	text "めずらしい　こだい　#"
	line "プテラの　カセキ"
	done

_KabutopsFossilText::
	text "めずらしい　こだい　#"
	line "カブトプスの　カセキ"
	done

_LinkCableHelpText1::
	text "<⋯>　#　こうざ！"

	para "つうしん　ケーブルを　つかった"
	line "あそびかた　に　ついて"
	prompt

_LinkCableHelpText2::
	text "どの　こうもくを　よみますか？"
	done

_LinkCableInfoText1::
	text "ともだちの　ゲームボーイと"
	line "ケーブルで　つないだら"
	cont "#　センター　みぎがわの"
	cont "カウンターの　おねえさんが"
	cont "あんない　してくれます"
	prompt

_LinkCableInfoText2::
	text "コロシアムは"
	line "ともだちと　たいせん　するとき"
	cont "はいる　へや　です"
	prompt

_LinkCableInfoText3::
	text "トレードセンターは　ともだちと"
	line "#を　こうかん　する　とき"
	cont "はいる　へや　です"
	prompt

_ViridianSchoolBlackboardText1::
	text "こくばんに"
	line "#が　たたかってる　とき"
	cont "おこる　たいちょうの"
	cont "へんかに　ついて　かかれてる"
	prompt

_ViridianSchoolBlackboardText2::
	text "どの　こうもくを　みますか？"
	done

_ViridianBlackboardSleepText::
	text "ねてしまうと　その　あいだは"
	line "こうげき　できません！"

	para "たたかい　おわっても　ねたまま"
	line "ねむけざましで　めが　さめます"
	prompt

_ViridianBlackboardPoisonText::
	text "どくを　くらうと"
	line "たいりょくが　へって　いきます"

	para "たたかい　おわっても"
	line "どくは　のこりますが"
	cont "どくけしで　きえます！"
	prompt

_ViridianBlackboardPrlzText::
	text "マヒすると　わざが"
	line "ときどき　でなく　なります！"

	para "たたかい　おわっても"
	line "マヒは　のこります"
	cont "また　マヒなおしで　なおります"
	prompt

_ViridianBlackboardBurnText::
	text "やけどは　たいりょくが　へって"
	line "こうげきりょくと　すばやさも"
	cont "さがって　しまいます！"

	para "たたかい　おわっても"
	line "やけどは　のこります"
	cont "また　やけどなおしで　なおります"
	prompt

_ViridianBlackboardFrozenText::
	text "こおって　しまうと"
	line "まったく　うごけなく　なります！"

	para "たたかい　おわっても　こおってます"
	line "こおりなおしで　とかさないと"
	cont "#が　かわいそう"
	prompt

_VermilionGymTrashText::
	text "ガサゴソ<⋯>！"
	line "なかは　ゴミ　ばっかり！"
	done

_VermilionGymTrashSuccessText2::
	text "ガサゴソ<⋯>！"
	line "おっと！　ゴミばこの　そこに"
	cont "また　スイッチが　あった！"
	cont "おして　みよう！　<⋯>　ポチッとな"
	prompt

_HiddenItemBagFullText::
	text "しかし　<PLAYER>は"
	line "どうぐを　もう　もてない！"
	done

_IndigoPlateauStatuesText1::
	text "ここは　セキエイ　こうげん"
	prompt

_IndigoPlateauStatuesText2::
	text "#　<TRAINER>の　ちょうてん！"
	line "#　リーグ　ほんぶ"
	done

_IndigoPlateauStatuesText3::
	text "#の　さいこう　きかん"
	line "#　リーグ　ほんぶ"
	done

_PokemonBooksText::
	text "#の　ほんが　いっぱい！"
	done

_DiglettSculptureText::
	text "ぶつだん　だ<⋯>"
	done

_ElevatorText::
	text "ここは　エレベーターだ！"
	done

_PokemonStuffText::
	text "わあ！　#グッズが"
	line "たくさん　そろってるぞ！"
	done

_WildRanText::
	text "やせいの@"
	text_ram wEnemyMonNick
	text "は　にげだした！"
	prompt

_EnemyRanText::
	text "てきの@"
	text_ram wEnemyMonNick
	text "は　にげだした！"
	prompt

_HurtByPoisonText::
	text "<USER>は"
	line "どくの　ダメージを　うけている！"
	prompt

_HurtByBurnText::
	text "<USER>は"
	line "やけどの　ダメージを　うけている！"
	prompt

_HurtByLeechSeedText::
	text "やどりぎが　<USER>の"
	line "たいりょくを　うばう！"
	prompt

_EnemyMonFaintedText::
	text "てきの　@"
	text_ram wEnemyMonNick
	text "は　たおれた！"
	prompt

_MoneyForWinningText::
	text "<PLAYER>は　しょうきんとして"
	line "@"
	text_bcd wAmountMoneyWon, 3 | LEADING_ZEROES | LEFT_ALIGN
	text "円　てにいれた！"
	prompt

_TrainerDefeatedText::
	text_ram wTrainerName
	text "との"
	line "しょうぶに　かった！"
	prompt

_PlayerMonFaintedText::
	text_ram wBattleMonNick
	text "は　たおれた！"
	prompt

_UseNextMonText::
	text "つぎの　#をつかいますか？"
	done

_Rival1WinText::
	text "<RIVAL>『やりー！"
	line "やっぱ　おれって　てんさい？"
	prompt

_PlayerBlackedOutText2::
	text "<PLAYER>の　てもとには"
	line "たたかえる　#が　いない！"

	para "<PLAYER>は"
	line "めのまえが　まっくらに　なった！"
	prompt

_LinkBattleLostText::
	text_ram wTrainerName
	text "との"
	line "しょうぶに　まけた！"
	prompt

_TrainerAboutToUseText::
	text_ram wTrainerName
	text "は　@"
	text_ram wEnemyMonNick
	text "を"
	line "くりだそうと　しているようだ"

	para "<PLAYER>も　#を"
	line "とりかえますか？"
	done

_TrainerSentOutText::
	text_ram wTrainerName
	text "は"
	line "@"
	text_ram wEnemyMonNick
	text "を　くりだした！"
	done

_NoWillText::
	text "たたかう　きりょくが　ない！"
	prompt

_CantEscapeText::
	text "にげられない！"
	prompt

_NoRunningText::
	text "ダメだ！"
	line "しょうぶの　さいちゅうに"
	cont "あいてに　せなかは　みせられない！"
	prompt

_GotAwayText::
	text "うまく　にげきれた！"
	prompt

_ItemsCantBeUsedHereText::
	text "ここでは　どうぐを"
	line "つかうことは　できません"
	prompt

_AlreadyOutText::
	text_ram wBattleMonNick
	text "はもうでています"
	prompt

_MoveNoPPText::
	text "わざの　のこりポイントが　ない！"
	prompt

_MoveDisabledText::
	text "わざを　ふうじられている！"
	prompt

_NoMovesLeftText::
	text_ram wBattleMonNick
	text "は　だすことの　できる"
	line "わざが　ない！"
	done

_MultiHitText::
	text "あいてに　@"
	text_decimal wPlayerNumHits, 1, 1
	text "かい　あたった！"
	prompt

_ScaredText::
	text_ram wBattleMonNick
	text "は　こわがっている！"
	line "わざを　だすことが　できない！"
	prompt

_GetOutText::
	text "ゆうれい『タチサレ<⋯>タチサレ<⋯>"
	prompt

_FastAsleepText::
	text "<USER>は"
	line "ぐうぐう　ねむっている"
	prompt

_WokeUpText::
	text "<USER>は　めをさました！"
	prompt

_IsFrozenText::
	text "<USER>は"
	line "こおって　しまって　うごかない！"
	prompt

_FullyParalyzedText::
	text "<USER>は"
	line "からだが　しびれて　うごけない"
	prompt

_FlinchedText::
	text "<USER>は　ひるんだ！"
	prompt

_MustRechargeText::
	text "こうげきの　はんどうで"
	line "<USER>は　うごけない！"
	prompt

_DisabledNoMoreText::
	text "<USER>の"
	line "かなしばりが　とけた！"
	prompt

_IsConfusedText::
	text "<USER>は"
	line "こんらんしている！"
	prompt

_HurtItselfText::
	text "わけも　わからず"
	line "じぶんを　こうげきした！"
	prompt

_ConfusedNoMoreText::
	text "<USER>の"
	line "こんらんが　とけた！"
	prompt

_UnleashedEnergyText::
	text "<USER>の"
	line "がまんが　とかれた！"
	prompt

_ThrashingAboutText::
	text "<USER>は　あばれている"
	done

_AttackContinuesText::
	text "<USER>の　こうげきは"
	line "まだ　つづいている"
	done

_CantMoveText::
	text "<USER>は"
	line "みうごきが　とれない！"
	prompt

_MoveIsDisabledText::
	text "<USER>は　かなしばりで"
	line "@"
	text_ram wNameBuffer
	text "がだせない！"
	prompt

_EndUsedMove1Text::
	text "を　つかった！"
	done

_EndUsedMove2Text::
	text "を　した！"
	done

_EndUsedMove3Text::
	text "した！"
	done

_EndUsedMove4Text::
	text "　こうげき！"
	done

_EndUsedMove5Text::
	text "！"
	done

_AttackMissedText::
	text "しかし　<USER>の"
	line "こうげきは　はずれた！"
	prompt

_KeptGoingAndCrashedText::
	text "いきおい　あまって"
	line "<USER>は"
	cont "じめんに　ぶつかった！"
	prompt

_UnaffectedText::
	text "<TARGET>には"
	line "ぜんぜんきいてない！"
	prompt

_DoesntAffectMonText::
	text "<TARGET>には"
	line "こうかが　ない　みたいだ<⋯>"
	prompt

_CriticalHitText::
	text "きゅうしょに　あたった！"
	prompt

_OHKOText::
	text "いちげき　ひっさつ！"
	prompt

_LoafingAroundText::
	text_ram wBattleMonNick
	text "は　なまけている"
	prompt

_BeganToNapText::
	text_ram wBattleMonNick
	text "は　ひるねをはじめた！"
	prompt

_WontObeyText::
	text_ram wBattleMonNick
	text "は　いうことを　きかない"
	prompt

_TurnedAwayText::
	text_ram wBattleMonNick
	text "は　そっぽを　むいた"
	prompt

_IgnoredOrdersText::
	text_ram wBattleMonNick
	text "は　しらんぷりをした"
	prompt

_SubstituteTookDamageText::
	text "<TARGET>に　かわって"
	line "ぶんしんが　こうげきを　うけた！"
	prompt

_SubstituteBrokeText::
	text "<TARGET>の　ぶんしんは"
	line "きえてしまった<⋯>"
	prompt

_BuildingRageText::
	text "<USER>の　いかりの"
	line "ボルテージが　あがっていく！"
	prompt

_MirrorMoveFailedText::
	text "しかし　オウムがえしは"
	next "しっぱいにおわった！"
	prompt

_HitXTimesText::
	text_decimal wEnemyNumHits, 1, 1
	text "かい　ダメージをうけた！"
	prompt

_ExpPointsText::
	text_start
	line "@"
	text_decimal wExpAmountGained, 2, 4
	text "　けいけんちを　もらった！"
	prompt

_WildMonAppearedText::
	text "あ！　やせいの"
	line "@"
	text_ram wEnemyMonNick
	text "が　とびだしてきた！"
	prompt

_HookedMonAttackedText::
	text "つりあげた　@"
	text_ram wEnemyMonNick
	text "が"
	line "とびかかってきた！"
	prompt

_EnemyAppearedText::
	text_ram wEnemyMonNick
	text "が　"
	line "あらわれた！"
	prompt

_TrainerWantsToFightText::
	text_ram wTrainerName
	text "が"
	line "しょうぶを　しかけてきた！"
	prompt

_UnveiledGhostText::
	text "シルフスコープが　ゆうれいの"
	line "しょうたいを　みやぶった！"
	prompt

_GhostCantBeIDdText::
	text "だめだ！　ゆうれい　#の"
	line "しょうたいが　わからない！"
	prompt

_PlayerMon1Text::
	text_ram wBattleMonNick
	text "！"
	done

_ComeBackText::
	text_start
	line "もどれ！"
	done

_SuperEffectiveText::
	text "こうかは　ばつぐんだ！"
	prompt

_NotVeryEffectiveText::
	text "こうかは　いまひとつの　ようだ"
	prompt

_SafariZoneEatingText::
	text "やせいの@"
	text_ram wEnemyMonNick
	text "は"
	line "エサを　たべてる！"
	prompt

_SafariZoneAngryText::
	text "やせいの@"
	text_ram wEnemyMonNick
	text "は"
	line "おこってる！"
	prompt

_PickUpPayDayMoneyText::
	text "<PLAYER>は　@"
	text_bcd wTotalPayDayMoney, 3 | LEADING_ZEROES | LEFT_ALIGN
	text "円"
	line "ひろった！"
	prompt

_ClearSaveDataText::
	text "すべての　セーブデータエリアを"
	line "クリア　しますか？"
	done

_WhichFloorText::
	text "なんかいへ　いきますか？"
	done

_PartyMenuNormalText::
	text "#を　えらんで　ください"
	done

_PartyMenuItemUseText::
	text "どの#に　つかいますか？"
	done

_PartyMenuBattleText::
	text "どの#を　だしますか？"
	done

_PartyMenuUseTMText::
	text "どの#に　おしえますか？"
	done

_PartyMenuSwapMonText::
	text "どこに　いどうしますか？"
	done

_PotionText::
	text_ram wNameBuffer
	text "の　たいりょくが"
	line "@"
	text_decimal wHPBarHPDifference, 2, 3
	text "　かいふくした"
	done

_AntidoteText::
	text_ram wNameBuffer
	text "の　どくは"
	line "きれい　さっぱり　なくなった！"
	done

_ParlyzHealText::
	text_ram wNameBuffer
	text "の　からだの"
	line "しびれが　とれた"
	done

_BurnHealText::
	text_ram wNameBuffer
	text "の"
	line "やけどが　なおった"
	done

_IceHealText::
	text_ram wNameBuffer
	text "の　からだの"
	line "こおりが　とけた"
	done

_AwakeningText::
	text_ram wNameBuffer
	text "は"
	line "めを　さました"
	done

_FullHealText::
	text_ram wNameBuffer
	text "は"
	line "けんこうになった！"
	done

_ReviveText::
	text_ram wNameBuffer
	text "は"
	line "げんきを　とりもどした！"
	done

_TurnedOnPC1Text::
	text "<PLAYER>は"
	line "<PC>の　スイッチを　いれた！"
	prompt

_AccessedBillsPCText::
	text "マサキの　<PC>と　つないだ！"

	para "#の　あずかり　システムを　"
	line "よびだした！"
	prompt

_AccessedSomeonesPCText::
	text "だれかの　<PC>と　つないだ！"

	para "#の　あずかり　システムを　"
	line "よびだした！"
	prompt

_AccessedMyPCText::
	text "じぶんの　<PC>と　つないだ！"

	para "どうぐの　あずかり　システムを　"
	line "よびだした！"
	prompt

_TurnedOnPC2Text::
	text "<PLAYER>は"
	line "<PC>の　スイッチを　いれた！"
	prompt

_WhatDoYouWantText::
	text "なにを　しますか？"
	done

_WhatToDepositText::
	text "なにを　あずけますか？"
	done

_DepositHowManyText::
	text "いくつ　あずけますか？"
	done

_ItemWasStoredText::
	text "<PC>つうしんで"
	line "@"
	text_ram wNameBuffer
	text "を　あずけた！"
	prompt

_NothingToDepositText::
	text "あずけられる　どうぐを"
	line "もっていません！"
	prompt

_NoRoomToStoreText::
	text "どうぐが　いっぱいです"
	line "もう　あずけられません！"
	prompt

_WhatToWithdrawText::
	text "なにを　ひきだしますか？"
	done

_WithdrawHowManyText::
	text "いくつ　ひきだしますか？"
	done

_WithdrewItemText::
	text "<PC>つうしんで"
	line "@"
	text_ram wNameBuffer
	text "を　ひきだした！"
	prompt

_NothingStoredText::
	text "なにも　あずけていません！"
	prompt

_CantCarryMoreText::
	text "どうぐが　いっぱいです"
	line "もう　もてません！"
	prompt

_WhatToTossText::
	text "なにを　すてますか？"
	done

_TossHowManyText::
	text "いくつ　すてますか？"
	done

_AccessedHoFPCText::
	text "#リーグ　ホストと　つないだ！"

	para "でんどう　いり　リスト"
	line "かんり　システムを　よびだした！"
	prompt

_SwitchOnText::
	text "スイッチ　オン！"
	prompt

_WhatText::
	text "なんに　するん？"
	done

_DepositWhichMonText::
	text "どの　#を"
	line "あずけたいんや？"
	done

_MonWasStoredText::
	text_ram wStringBuffer
	text "を　ボックス@"
	text_ram wBoxNumString
	text "に"
	line "あずけた！"
	prompt

_CantDepositLastMonText::
	text "それ　あずけたら"
	line "こまるん　ちゃう？"
	prompt

_BoxFullText::
	text "あちゃ！　ウチは"
	line "#で　いっぱいや"
	prompt

_MonIsTakenOutText::
	text_ram wStringBuffer
	text "を"
	line "また　つれていく　ことにした！"
	cont "@"
	text_ram wStringBuffer
	text "を　うけとった！"
	prompt

_NoMonText::
	text "なに？"
	line "ウチは　なんも　あずかっとらんで？"
	prompt

_CantTakeMonText::
	text "そんなん　いうても"
	line "#　もちきれへんやんけ！"

	para "とりあえず　あずけるか　にがすか"
	line "したら　ええんちゃう？"
	prompt

_ReleaseWhichMonText::
	text "どの　#を"
	line "にがすんや？"
	done

_OnceReleasedText::
	text "にがすと　@"
	text_ram wStringBuffer
	text "は"
	line "もう　もどってこんで　ええんか？"
	done

_MonWasReleasedText::
	text_ram wStringBuffer
	text "を"
	line "そとに　にがして　あげた！"
	cont "ばいばい　@"
	text_ram wStringBuffer
	text "！"
	prompt

_ExchangeCoinsForPrizesText::
	text "コインを"
	line "けいひんと　こうかんするよ"
	prompt

_WhichPrizeText::
	text "なにと　こうかんする？"
	done

_SoYouWantPrizeText::
	text_ram wNameBuffer
	text "で"
	line "いいんだね？"
	done

_GetDexRatedText::
	text "げんざいの　#ずかんを"
	line "ひょうか　して　もらい　ますか？"
	done

_AccessedOaksPCText::
	text "オーキドの　<PC>と　つないだ！"

	para "#　ずかん"
	line "ひょうか　システムを　よびだした！"
	prompt

_WhereWouldYouLikeText::
	text "どちらの　へやに"
	line "いきますか？"
	done

_PleaseWaitText::
	text "それでは　これより"
	line "ごあんない　いたします"
	done

_LinkCanceledText::
	text "つうしんは　キャンセル　されました"
	done

_OakSpeechText1::
	text "はじめまして！"
	line "ポケット　モンスターの　せかいへ"
	cont "ようこそ！"

	para "わたしの　なまえは　オーキド"
	line "みんなからは　#　はかせと"
	cont "したわれて　おるよ"
	prompt

_IntroducePlayerText::
	text "では　はじめに　きみの　なまえを"
	line "おしえて　もらおう！"
	prompt

_IntroduceRivalText::
	text "こいつは　わたしの　まご"
	line "きみの　おさななじみであり"
	cont "ライバル　である"

	para "···えーと？"
	line "なまえは　なんて　いったかな？"
	prompt

_OakSpeechText3::
	text "<PLAYER>！"

	para "いよいよ　これから　"
	line "きみの　ものがたりの　はじまりだ！"

	para "ゆめと　ぼうけんと！"
	line "ポケット　モンスターの　せかいへ！"
	cont "レッツ　ゴー！"
	done

_DoYouWantToNicknameText::
	text_ram wNameBuffer
	text "に"
	line "ニックネームを　つけますか？"
	done

_YourNameIsText::
	text "ふむ···"
	line "<PLAYER>　と　いうんだな！"
	prompt

_HisNameIsText::
	text "そうだ　そうだ！　おもいだしたぞ"
	line "<RIVAL>　という　なまえだ"
	prompt

_WillBeTradedText::
	text_ram wNameOfPlayerMonToBeTraded
	text "　と　@"
	text_ram wNameBuffer
	text "　を"
	line "こうかんします"
	done

_ContCharText::
	text "<_CONT>@"
	text_end
