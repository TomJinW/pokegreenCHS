_CinnabarLabFossilRoomScientist1Text::
	text "はいー！"

	para "わたしは　エラーイ　はかせ"

	para "いつも　めずらしい　カセキ"
	line "けんきゅう　してる　アルよ！"

	para "あなた！"
	line "いい　カセキ　もってるか？"
	prompt

_CinnabarLabFossilRoomScientist1NoFossilsText::
	text "もってない　アルね<⋯>"
	done

_CinnabarLabFossilRoomScientist1GoForAWalkText::
	text "ちょっと　じかん　かかるよ！"

	para "そこらへんを　すこし　"
	line "ブラブラ　してくると　よろしー！"
	done

_CinnabarLabFossilRoomScientist1FossilIsBackToLifeText::
	text "おそいねー！"

	para "もう　カセキ　いきかえったよー！"

	para "やっぱり　カセキは"
	line "@"
	text_ram wStringBuffer
	text "　だった　アルね！"
	prompt

_CinnabarLabFossilRoomScientist1SeesFossilText::
	text "おお！"
	line "それは　@"
	text_ram wNameBuffer
	text "！"

	para "おお　むかしの　#"
	line "@"
	text_ram wStringBuffer
	text "　いう　カセキね！"

	para "わたしの　つくった"
	line "カセキ　さいせい　マシンで"

	para "これ！"
	line "いきかえらせて　みせるね！"
	done

_CinnabarLabFossilRoomScientist1TakesFossilText::
	text "はいー！　じゃ　それ"
	line "はやく　こっちに　よこす　よろし！"

	para "<PLAYER>は　へんな　はかせに"
	line "@"
	text_ram wNameBuffer
	text "を　あずけた！"
	prompt

_CinnabarLabFossilRoomScientist1GoForAWalkText2::
	text "ちょっと　じかん　かかるよ！"

	para "そこらへんを　すこし　"
	line "ブラブラ　してくると　よろしー！"
	done

_CinnabarLabFossilRoomScientist1ComeAgainText::
	text "じゃー！　また　くる　よろし！"
	done
