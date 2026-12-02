_FileDataDestroyedText::
	text "フアイルの　データが"
	line "こわれています！"
	prompt

_WouldYouLikeToSaveText::
	text "ここまでの　かつやくを"
	line "#レポートに　かきこみますか？"
	done

_GameSavedText::
	text "<PLAYER>は"
	line "レポートに　しっかり　かきのこした！"
	done

_OlderFileWillBeErasedText::
	text "まえに　かかれた　レポートが"
	line "きえて　しまいますが"
	cont "うえから　かいても　いいですか？"
	done

_WhenYouChangeBoxText::
	text "#　ボックスを　かえると"
	line "どうじに　レポートが　かかれます"

	para "<⋯>　それでも　いいですか？"
	done

_ChooseABoxText::
	text "#　ボックスを　"
	line "えらんでください@"
	text_end

_EvolvedText::
	text "おめでとう！　@"
	text_ram wStringBuffer
	text "は"
	done

_IntoText::
	text_start
	line "@"
	text_ram wNameBuffer
	text "に　しんかした"
	done

_StoppedEvolvingText::
	text "あれ<⋯>？"
	line "@"
	text_ram wStringBuffer
	text "の　へんかが　とまった！"
	prompt

_IsEvolvingText::
	text "<⋯>　おや！？"
	line "@"
	text_ram wStringBuffer
	text "の　ようすが<⋯>！"
	done

_FellAsleepText::
	text "<TARGET>は"
	line "ねむってしまった！"
	prompt

_AlreadyAsleepText::
	text "<TARGET>は　すでに"
	line "ねむっている"
	prompt

_PoisonedText::
	text "<TARGET>は　どくをあびた！"
	prompt

_BadlyPoisonedText::
	text "<TARGET>は"
	line "もうどくをあびた！"
	prompt

_BurnedText::
	text "<TARGET>は"
	line "やけどをおった！"
	prompt

_FrozenText::
	text "<TARGET>は"
	line "こおりづけになった！"
	prompt

_FireDefrostedText::
	text "ほのおをあびて<TARGET>の"
	line "こおりが　とけた！"
	prompt

_RoseText::
	text "　あがった！"
	prompt

_FellText::
	text "　さがった！"
	prompt

_RanFromBattleText::
	text "<USER>は　せんとうから"
	line "りだつした！"
	prompt

_RanAwayScaredText::
	text "<TARGET>は　おじけずいて"
	line "にげだした！"
	prompt

_WasBlownAwayText::
	text "<TARGET>は　ふきとばされた！"
	prompt

_MadeWhirlwindText::
	text "の　まわりで"
	line "くうきが　うずを　まく！"
	prompt

_TookInSunlightText::
	text "は"
	line "ひかりを　きゅうしゅうした！"
	prompt

_LoweredItsHeadText::
	text "は"
	line "くびを　ひっこめた！"
	prompt

_SkyAttackGlowingText::
	text "を"
	line "はげしい　ひかりが　つつむ！"
	prompt

_FlewUpHighText::
	text "は"
	line "そらたかく　とびあがった！"
	prompt

_DugAHoleText::
	text "は"
	line "あなをほって　ちちゅうに　もぐった！"
	prompt

_BecameConfusedText::
	text "<TARGET>は"
	line "こんらんした！"
	prompt

_MimicLearnedMoveText::
	text "<USER>は"
	line "@"
	text_ram wNameBuffer
	text "を　おぼえた！"
	prompt

_MoveWasDisabledText::
	text "<TARGET>の"
	line "@"
	text_ram wNameBuffer
	text "を　ふうじこめた！"
	prompt

_NothingHappenedText::
	text "しかし　なにもおこらない"
	prompt

_NoEffectText::
	text "しかし　こうかが　なかった！"
	prompt

_ButItFailedText::
	text "しかし　うまく　きまらなかった！"
	prompt

_DidntAffectText::
	text "しかし　<TARGET>には"
	line "きかなかった！"
	prompt

_IsUnaffectedText::
	text "<TARGET>は"
	line "へいきな　かおを　している！"
	prompt

_ParalyzedMayNotAttackText::
	text "<TARGET>は　まひして"
	line "わざが　でにくくなった！"
	prompt

_SubstituteText::
	text "<USER>の"
	line "ぶんしんが　あらわれた"
	prompt

_HasSubstituteText::
	text "しかし　<USER>の"
	line "みがわりは　すでに　でていた！"
	prompt

_TooWeakSubstituteText::
	text "しかし　ぶんしんを　だすには"
	line "たいりょくが　たりなかった！"
	prompt

_CoinsScatteredText::
	text "こばんが　あたりに　ちらばった！"
	prompt

_WasSeededText::
	text "<TARGET>に"
	line "たねを　うえつけた！"
	prompt

_EvadedAttackText::
	text "<TARGET>は"
	line "こうげきを　かわした！"
	prompt

_HitWithRecoilText::
	text "<USER>は　こうげきの"
	line "はんどうを　うけた！"
	prompt

_ConvertedTypeText::
	text "<TARGET>の　ぞくせいを"
	line "じぶんに　はりつけた！"
	prompt

_StatusChangesEliminatedText::
	text "すべての　ステータスが"
	line "もとに　もどった！"
	prompt

_StartedSleepingEffect::
	text "<USER>は"
	line "ねむりはじめた！"
	done

_FellAsleepBecameHealthyText::
	text "<USER>は　けんこうになって"
	line "ねむりはじめた！"
	done

_RegainedHealthText::
	text "<USER>は　たいりょくを"
	line "かいふくした！"
	prompt

_TransformedText::
	text "<USER>は"
	line "@"
	text_ram wNameBuffer
	text "に　へんしんした！"
	prompt

_LightScreenProtectedText::
	text "<USER>は"
	line "とくしゅこうげきに　つよくなった！"
	prompt

_ReflectGainedArmorText::
	text "<USER>は"
	line "だげきこうげきに　つよくなった！"
	prompt

_ShroudedInMistText::
	text "<USER>は"
	line "しろい　きりに　つつまれた！"
	prompt

_SuckedHealthText::
	text "<TARGET>から"
	line "たいりょくを　すいとった！"
	prompt

_DreamWasEatenText::
	text "<TARGET>の"
	line "ゆめを　くった！"
	prompt

_TradeCenterOpponentText::
	text "！"
	done

_ColosseumOpponentText::
	text "！"
	done
