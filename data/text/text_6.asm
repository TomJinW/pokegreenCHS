_SurfingGotOnText::
	text "<PLAYER>は　@"
	text_ram wNameBuffer
	text "にのった！"
	prompt

_SurfingNoPlaceToGetOffText::
	text "おりる　ばしょが　ない！"
	prompt

_VitaminStatRoseText::
	text_ram wNameBuffer
	text "の　@"
	text_ram wStringBuffer
	text "の"
	line "きそ　ポイントが　あがった！"
	prompt

_VitaminNoEffectText::
	text "つかっても　こうかが　ないよ"
	prompt

_ThrewBaitText::
	text "<PLAYER>は　エサを　なげた！"
	done

_ThrewRockText::
	text "<PLAYER>は　いしを　なげた！"
	done

_PlayedFluteNoEffectText::
	text "#のふえを　ふいた！"

	para "うーん！"
	line "すばらしい　ねいろだ！"
	prompt

_FluteWokeUpText::
	text "すべての　#が"
	line "めを　さました！"
	prompt

_CoinCaseNumCoinsText::
	text "あなたの　コイン"
	line "@"
	text_bcd wPlayerCoins, 2 | LEADING_ZEROES | LEFT_ALIGN
	text "まい"
	prompt

_ItemfinderFoundItemText::
	text "おッ！"
	line "マシンが　はんのう　してるぞ！"
	cont "ちかくに　アイテムが　うまってる！"
	prompt

_ItemfinderFoundNothingText::
	text "<⋯>　<⋯>　ふう！"
	line "<⋯>　なんにも　はんのう　しない"
	prompt

_RaisePPWhichTechniqueText::
	text "どのわざの"
	line "ポイントをふやす？"
	done

_RestorePPWhichTechniqueText::
	text "どのわざを"
	line "かいふくする？"
	done

_PPMaxedOutText::
	text_ram wStringBuffer
	text "は　これいじょう"
	line "ふやすことが　できません"
	prompt

_PPIncreasedText::
	text_ram wStringBuffer
	text "の"
	line "わざポイントが　ふえた！"
	prompt

_PPRestoredText::
	text "わざポイントが"
	line "かいふくした！"
	prompt

_BootedUpTMText::
	text "<TM>を　きどうした！"
	prompt

_BootedUpHMText::
	text "ひでんマシンを　きどうした！"
	prompt

_TeachMachineMoveText::
	text "なかには　@"
	text_ram wStringBuffer
	text "が"
	line "きろくされていた！"

	para "@"
	text_ram wStringBuffer
	text "を"
	line "#に　おぼえさせますか？"
	done

_MonCannotLearnMachineMoveText::
	text_ram wNameBuffer
	text "と　@"
	text_ram wStringBuffer
	text "は"
	line "あいしょうが　わるかった！"

	para "@"
	text_ram wStringBuffer
	text "は　おぼえられない！"
	prompt

_ItemUseNotTimeText::
	text "オーキドの　ことば<⋯>"
	line "<PLAYER>よ！　こういうものには"
	cont "つかいどきが　あるのじゃ！"
	prompt

_ItemUseNotYoursToUseText::
	text "たいせつな　あずかりものです！"
	next "つかうことは　できません！"
	prompt

_ItemUseNoEffectText::
	text "つかっても　こうかがないよ"
	prompt

_ThrowBallAtTrainerMonText1::
	text "<TRAINER>に　ボールを　はじかれた！"
	prompt

_ThrowBallAtTrainerMonText2::
	text "ひとの　ものを　とったら　どろぼう！"
	prompt

_NoCyclingAllowedHereText::
	text "ここでは　じてんしゃに"
	next "のることは　できません"
	prompt

_NoSurfingHereText::
	text "ここでは@"
	text_ram wNameBuffer
	text "に"
	line "のることは　できません"
	prompt

_BoxFullCannotThrowBallText::
	text "ボックスに　あずけている　#が"
	line "いっぱいなので　つかえません！"
	prompt
