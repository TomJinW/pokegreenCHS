_CableClubNPCPleaseComeAgainText::
	text "それでは　また　おこしください"
	done

_CableClubNPCMakingPreparationsText::
	text "こちらは　ただいま"
	line "じゅんびちゅうです"
	done

_CanMoveBouldersText::
	text_ram wNameBuffer
	text "の　かいりきの　おかげで"
	line "いわを　おせるように　なった！"
	prompt

_CurrentTooFastText::
	text "ながれが　はやくて"
	line "ダメだ！"
	prompt

_CyclingIsFunText::
	text "せっかくの　サイクリング！"
	line "<⋯>　なみのりは　やめとこう"
	prompt

_CannotUseItemsHereText::
	text "ここでは　どうぐを"
	line "つかうことは　できません"
	prompt

_CannotGetOffHereText::
	text "おりることが　できない！"
	prompt

_SentToBoxText::
	text "#を　もちきれないので"
	line "<PC>の　ボックス@"
	text_ram wStringBuffer
	text "　に"
	cont "@"
	text_ram wBoxMonNicks
	text "を　てんそうした！"
	done

_BoxIsFullText::
	text "#を　もちきれません！"

	para "ボックスも　いっぱいで"
	line "てんそうできません！"

	para "#センターなどで"
	line "ボックスを　かえてきて　ください"
	done
