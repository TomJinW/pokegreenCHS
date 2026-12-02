_CardKeyFailText::
	text "<⋯>だめだ！"
	line "カードキーが　ないと　あかない！"
	done

_NoNibbleText::
	text "つれないなー<⋯>"
	prompt

_NothingHereText::
	text "なにも　いない　みたい<⋯>"
	prompt

_ItsABiteText::
	text "おっ！"
	line "ひいてる　ひいてる！"
	prompt

_ExclamationText::
	text "！"
	done

_GroundRoseText::
	text "どこかで　じめんがもりあがった！"
	done

_BoulderText::
	text "「かいりき」　で　うごかせるかも<⋯>"
	done

_MartSignText::
	text "#　グッズが　いっぱい！"
	line "フレンドリィショップ"
	done

_PokeCenterSignText::
	text "#の　たいりょく　かいふく！"
	line "#センター"
	done

_NoMoreRoomForItemText::
	text "もちものが　いっぱい！"
	done

_OaksAideHiText::
	text "ぼく　おぼえてます？"
	line "ほら<⋯>！"
	cont "オーキド　はかせの　じょしゅ　です"

	para "#ずかんが　@"
	text_decimal hOaksAideRequirement, 1, 3
	text "しゅるい"
	line "あつまってる　ようなら"
	cont "@"
	text_ram wOaksAideRewardItemName
	text "を　わたす　よう"
	cont "はかせに　いわれ　ました"

	para "<⋯>　それでは　さっそく"
	line "<PLAYER>くん！"
	cont "つかまえた　#は"
	cont "@"
	text_decimal hOaksAideRequirement, 1, 3
	text "しゅるい　より　おおい　かな？"
	done

_OaksAideUhOhText::
	text "<⋯>　<⋯>　えーと！"
	line "つかまえた　#は<⋯>"
	cont "あれれー？"
	cont "まだ　@"
	text_decimal hOaksAideNumMonsOwned, 1, 3
	text "しゅるい　ですよ！"

	para "@"
	text_decimal hOaksAideRequirement, 1, 3
	text "しゅるいに　たりない　なら"
	line "@"
	text_ram wOaksAideRewardItemName
	text "は"
	cont "また　こんど　ですね"
	done

_OaksAideComeBackText::
	text "<⋯>　<⋯>　そう　ですか"

	para "@"
	text_decimal hOaksAideRequirement, 1, 3
	text "しゅるいに　たりない　なら"
	line "@"
	text_ram wOaksAideRewardItemName
	text "は"
	cont "また　こんど　ですね"
	done

_OaksAideHereYouGoText::
	text "<⋯>　<⋯>　なるほど！"
	line "つかまえた　#は<⋯>"
	cont "@"
	text_decimal hOaksAideNumMonsOwned, 1, 3
	text "しゅるい　ですね！"
	cont "おめでとう！"

	para "それでは"
	line "これを　おわたし　します！"
	prompt

_OaksAideNoRoomText::
	text "<⋯>　<⋯>　と　おもった　けど"
	line "にもつが　いっぱい　だから"
	cont "@"
	text_ram wOaksAideRewardItemName
	text "は"
	cont "また　こんど　ですね"
	done
