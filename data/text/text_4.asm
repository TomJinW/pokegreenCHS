_PokemartGreetingText::
	text "ようこそ！"
	next "おさがしものですか？"
	done

_PokemonFaintedText::
	text_ram wNameBuffer
	text "は　ちからつきた"
	done

_PlayerBlackedOutText::
	text "<PLAYER>の　てもとには"
	line "たたかえる#が　もういない！"

	para "<PLAYER>は"
	line "めのまえが　まっくらに　なった！"
	prompt

_RepelWoreOffText::
	text "スプレーの　こうかがきれた"
	done

_PokemartBuyingGreetingText::
	text "ゆっくり　ごらんになって　ください"
	done

_PokemartTellBuyPriceText::
	text_ram wStringBuffer
	text "ですね"
	line "@"
	text_bcd hMoney, 3 | LEADING_ZEROES | LEFT_ALIGN
	text "円に　なりますが？"
	done

_PokemartBoughtItemText::
	text "はい　どうぞ"
	line "まいど　ありがとう　ございます"
	prompt

_PokemartNotEnoughMoneyText::
	text "おかねが　たりないようですね"
	prompt

_PokemartItemBagFullText::
	text "それいじょう　もちきれませんね"
	line "いらないモノを　せいりしてください"
	prompt

_PokemonSellingGreetingText::
	text "どれを　うっていただけますか？"
	done

_PokemartTellSellPriceText::
	text "それでしたら　@"
	text_bcd hMoney, 3 | LEADING_ZEROES | LEFT_ALIGN
	text "円で　"
	line "おひきとりいたしましょう"
	done

_PokemartItemBagEmptyText::
	text "かいとれる　しなものは"
	line "おもちで　ないようです"
	prompt

_PokemartUnsellableItemText::
	text "<⋯>そのしなものに　おねだんを"
	line "おつけするわけには　まいりません"
	prompt

_PokemartThankYouText::
	text "ありがとう　ございました"
	done

_PokemartAnythingElseText::
	text "そのほかに　わたくしどもで"
	line "おちからに　なれることは？"
	done

_WhichMoveToForgetText::
	text "どの　わざを"
	next "わすれさせたい？"
	done

_AbandonLearningText::
	text "それでは<⋯>　@"
	text_ram wStringBuffer
	text "を"
	line "おぼえるのを　あきらめますか？"
	done

_DidNotLearnText::
	text_ram wLearnMoveMonName
	text "は　@"
	text_ram wStringBuffer
	text "を"
	line "おぼえずに　おわった！"
	prompt

_TryingToLearnText::
	text_ram wLearnMoveMonName
	text "は　あたらしく"
	line "@"
	text_ram wStringBuffer
	text "を　おぼえたい<⋯>！"

	para "しかし　@"
	text_ram wLearnMoveMonName
	text "は　わざを　４つ"
	line "おぼえるので　せいいっぱいだ！"

	para "@"
	text_ram wStringBuffer
	text "の　かわりに"
	line "ほかの　わざを　わすれさせますか？"
	done

_HMCantDeleteText::
	text "それは　たいせつなわざです"
	line "わすれさせることは　できません！"
	prompt

_PokemonCenterWelcomeText::
	text "ようこそ！"
	line "#センターへ"

	para "ここでは　#の"
	line "たいりょく　かいふくを　いたします"
	prompt

_NeedYourPokemonText::
	text "それでは"
	line "あずからせて　いただきます！"
	done

_PokemonFightingFitText::
	text "おまちどうさまでした！"
	line "おあずかりした　#は"
	cont "みんな　げんきに　なりましたよ！"
	prompt

_CableClubNPCAreaReservedFor2FriendsLinkedByCableText::
	text "こちらは　ともだちと"
	line "つうしんケーブルを　つないだ"

	para "かたがたを　とくべつに！"
	line "ごあんない　いたして　おります"
	done

_CableClubNPCWelcomeText::
	text "つうしん　ケーブル　クラブに"
	line "ようこそ！"
	done

_CableClubNPCPleaseApplyHereHaveToSaveText::
	text "うけつけは　こちらです"

	para "つうしんを　はじめるまえに"
	line "レポートを　かきます"
	done
