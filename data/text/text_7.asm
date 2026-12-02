_ThrewAwayItemText::
	text_ram wNameBuffer
	text "を"
	line "すてました！"
	prompt

_IsItOKToTossItemText::
	text_ram wStringBuffer
	text "を　すてます"
	line "ほんとに　よろしいですか？"
	prompt

_TooImportantToTossText::
	text "それは　とても　たいせつなモノです"
	line "すてることは　できません！"
	prompt

_AlreadyKnowsText::
	text_ram wNameBuffer
	text "は　すでに"
	line "@"
	text_ram wStringBuffer
	text "を　おぼえています"
	prompt

_ConnectCableText::
	text "じゃあ"
	line "ケーブルを　つないで<⋯>と"
	prompt

_WannaTrade1Text::
	text "おれ　@"
	text_ram wInGameTradeGiveMonName
	text "　さがしてるんだ！"

	para "きみ　もってたら　@"
	text_ram wInGameTradeReceiveMonName
	text "と"
	line "こうかんしようぜ？"
	done

_NoTrade1Text::
	text "そんなー"
	line "<⋯>まっ　いっか"
	done

_WrongMon1Text::
	text "<⋯>なんだ"
	line "@"
	text_ram wInGameTradeGiveMonName
	text "じゃ　ないじゃん"

	para "もし　つかまえたら"
	line "まっさきに　ここへ　こいよ！"
	done

_Thanks1Text::
	text "サンキュー"
	done

_AfterTrade1Text::
	text "おれの　やった"
	line "@"
	text_ram wInGameTradeReceiveMonName
	text "　イイだろ？"
	done

_WannaTrade2Text::
	text "これこれ"
	line "きみ　@"
	text_ram wInGameTradeGiveMonName
	text "　もっとる？"

	para "わしの　@"
	text_ram wInGameTradeReceiveMonName
	text "と"
	line "こうかん　しないか？"
	done

_NoTrade2Text::
	text "まー　ムリに　とは　いわんが<⋯>"
	done

_WrongMon2Text::
	text "<⋯>む？"
	line "@"
	text_ram wInGameTradeGiveMonName
	text "では　ないじゃないか"

	para "てに　いれた　ときは"
	line "よろしく　たのむよ"
	done

_Thanks2Text::
	text "ありがとよ"
	done

_AfterTrade2Text::
	text "こうかんした　@"
	text_ram wInGameTradeReceiveMonName
	text_start
	line "つよくなったかい？"
	done

_WannaTrade3Text::
	text "ねー　きみ"
	line "@"
	text_ram wInGameTradeGiveMonName
	text "　もってる？"

	para "わたしの　@"
	text_ram wInGameTradeReceiveMonName
	text "と"
	line "とりかえて　くれない？"
	done

_NoTrade3Text::
	text "イヤなら　しょーがないな"
	done

_WrongMon3Text::
	text "<⋯>　これ"
	line "@"
	text_ram wInGameTradeGiveMonName
	text "じゃ　ないわー"

	para "てに　いれたら"
	line "ぜったい　とりかえてよねっ！"
	done

_Thanks3Text::
	text "ありがとね"
	done

_AfterTrade3Text::
	text_ram wInGameTradeReceiveMonName
	text "　げんき？"
	line "わたしの　@"
	text_ram wInGameTradeGiveMonName
	text "は　げんきよ"
	done

_UsedCutText::
	text_ram wNameBuffer
	text "は"
	line "いあいぎりで　きりまくった！"
	prompt
