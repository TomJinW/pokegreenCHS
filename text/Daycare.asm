_DaycareGentlemanIntroText::
	text "わたしは　そだてやさん"
	line "なにか　そだてて　みるかね？"
	done

_DaycareGentlemanWhichMonText::
	text "それでは"
	line "なにを　そだてて　みるかね？"
	prompt

_DaycareGentlemanWillLookAfterMonText::
	text "わかった"
	line "しばらく@"
	text_ram wNameBuffer
	text "を　あずかろう"
	prompt

_DaycareGentlemanComeSeeMeInAWhileText::
	text "てきとうに　じかんが　たったら"
	line "また　きなさい"
	done

_DaycareGentlemanMonHasGrownText::
	text "おまえの　@"
	text_ram wNameBuffer
	text_start
	line "ずいぶんと　せいちょうしたぞ"

	para "そうだな　レベルで　いうと"
	line "@"
	text_decimal wDayCareNumLevelsGrown, 1, 3
	text "くらい　そだってるな"

	para "やっぱり　わたしは　てんさいだ！"
	prompt

_DaycareGentlemanOweMoneyText::
	text "<⋯>で　#を　ひきとるなら"
	line "りょうきんは　@"
	text_bcd wDayCareTotalCost, 2 | LEADING_ZEROES | LEFT_ALIGN
	text "円　だよ"
	done

_DaycareGentlemanGotMonBackText::
	text "<PLAYER>は　そだてやさんから"
	line "@"
	text_ram wDayCareMonName
	text "を　ひきとった！"
	done

_DaycareGentlemanMonNeedsMoreTimeText::
	text "なんだ　もう　きたのか"
	line "おまえの　@"
	text_ram wNameBuffer
	text "は<⋯>"

	para "まだ　じかんが　かかるぞ"
	prompt
