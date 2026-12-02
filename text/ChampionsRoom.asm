_ChampionsRoomRivalIntroText::
	text "<RIVAL>『よおーッ！　<PLAYER>！"
	line "<PLAYER>も　きたか！"
	cont "<⋯>　はッはッ　うれしいぜ！"

	para "ライバルの　おまえが　よわいと"
	line "はりあい　ないからな！"

	para "おれは　ずかん　あつめ　ながら"
	line "かんぺきな　#を　さがした！"

	para "いろんな　タイプの　#に"
	line "かち　まくる　ような"
	cont "コンビネーションを　さがした！"

	para "<⋯>　そして　いま！"

	para "おれは　#　リーグの"
	line "ちょうてんに　いる！"

	para "<PLAYER>！"
	line "この　いみが　わかるか？"

	para "<⋯>　<⋯>　<⋯>"
	line "<⋯>　わかった！　おしえてやる！"

	para "この　おれさまが！"
	line "せかいで　いちばん！"
	cont "つよいって　こと　なんだよ！"
	done

_RivalDefeatedText::
	text "<⋯>　ばかな！"
	line "ほんとに　おわったのか！"
	cont "ぜんりょくを　かけたのに　まけた！"

	para "せっかく　#　リーグの"
	line "ちょうてんに　たったのに　よう！"

	para "もう<⋯>！"
	line "おれさまの　てんかは　おわりかよ！"
	cont "<⋯>　そりゃ　ないぜ！"
	prompt

_RivalVictoryText::
	text "はーはッ！"
	line "かった！　かった！　かった！"

	para "<PLAYER>に　まける　ような"
	line "おれさま　では　なーい！"

	para "ま！　#の"
	line "てんさい　<RIVAL>さま　あいてに"
	cont "ここまで　よく　がんばった！"

	para "ほめて　つかわす！"
	line "はーッ！　はーはッはッ！"
	prompt

_ChampionsRoomRivalAfterBattleText::
	text "なぜ<⋯>"
	line "なぜ　まけてしまったんだ<⋯>"

	para "おれの　そだてかた<⋯>"
	line "まちがってなんか　いないはずなのに"

	para "しょうが　ないぜ<⋯>"
	line "おまえが　#　リーグ"
	cont "しん　チャンピオンだ<⋯>！"

	para "<⋯>　<⋯>　<⋯>"
	line "<⋯>　みとめたく　ねーけど"
	done

_ChampionsRoomOakText::
	text "オーキド『<PLAYER>！"
	done

_ChampionsRoomOakCongratulatesPlayerText::
	text "オーキド『とうとう　かったな！"
	line "#　リーグ　せいは！"
	cont "こころ　から　おめでとう！"

	para "はじめて　@"
	text_ram wNameBuffer
	text "を　もらって"
	line "#　ずかん　あつめに"
	cont "でかけた　ころと　くらべると"
	cont "たくましく　なったな！"

	para "<⋯>　いやいや！"
	line "<PLAYER>は　おとなに　なった！"
	done

_ChampionsRoomOakDisappointedWithRivalText::
	text "オーキド『<RIVAL><⋯>！"
	line "<⋯>　ざんねんだ！"

	para "おまえが　してんのうに　かったと"
	line "きいて　ここに　とんで　きたのに"

	para "#　リーグに　ついて　みたら"
	line "おまえは　まけとった！"

	para "<RIVAL>よ<⋯>！"
	line "なぜ　まけたのか　わかるか？"
	cont "<⋯>　<⋯>　<⋯>"

	para "おまえが　#　たちへの"
	line "しんらいと　あいじょうを"
	cont "わすれとる　からだ！"

	para "それでは　どんなに　がんばっても"
	line "トップ　には　たてんぞ！"
	done

_ChampionsRoomOakComeWithMeText::
	text "オーキド『<PLAYER>！"

	para "#　リーグを　せいは　したのは"
	line "ひとりの　ちから　では　ないことを"
	cont "<⋯>　おまえは　わかっとるな！"

	para "<PLAYER>と　#の"
	line "ぜつみょうな　コンビネーション！"
	cont "みごと　だったぞ！"

	para "それでは<⋯>　<PLAYER>！"
	line "わたしに　ついて　きなさい！"
	done
