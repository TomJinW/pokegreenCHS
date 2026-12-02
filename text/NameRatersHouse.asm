_NameRatersHouseNameRaterWantMeToRateText::
	text "はい　はい！"
	line "わたしは　せいめい　はんだんし"
	cont "いうなれば　なまえの　うらないです"

	para "はい　あなたの　#の"
	line "ニックネーム　うらなって　あげるよ"
	done

_NameRatersHouseNameRaterWhichPokemonText::
	text "どの　#の"
	line "ニックネームを　うらなうかね？"
	prompt

_NameRatersHouseNameRaterGiveItANiceNameText::
	text "うーむ　@"
	text_ram wNameBuffer
	text "か<⋯>"
	line "なかなか"
	cont "いい　ニックネームを　つけたね"

	para "でもねー"
	line "もう　すこしだけ　いい　なまえ"

	para "わたしが　つけて　あげようか？"
	line "どうかな？"
	done

_NameRatersHouseNameRaterWhatShouldWeNameItText::
	text "そうか　では"
	line "どんな　ニックネームに　しようかな"
	prompt

_NameRatersHouseNameRaterPokemonHasBeenRenamedText::
	text "よし　これから"
	line "この　#は　@"
	text_ram wBuffer
	text "だ！"

	para "まえより　いい　なまえ　じゃないか"
	line "よかったな！"
	done

_NameRatersHouseNameRaterComeAnyTimeYouLikeText::
	text "そうか"
	line "わかった　また　きなさいよ"
	done

_NameRatersHouseNameRaterATrulyImpeccableNameText::
	text "うむ　@"
	text_ram wNameBuffer
	text "か！"
	line "これは　すばらしい　ニックネームだ"
	cont "けちの　つけようもない！"

	para "これからも　@"
	text_ram wNameBuffer
	text "を"
	line "かわいがって　あげなさいよ！"
	done
