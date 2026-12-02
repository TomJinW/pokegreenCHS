_NameRatersHouseNameRaterWantMeToRateText::
	text "嗨、嗨！"
	line "我是姓名鉴定师。"
	cont "也就是看名字算命的。"
	para "来，让我算算"
	line "你的#的昵称吧。"
	done

_NameRatersHouseNameRaterWhichPokemonText::
	text "你想算哪只"
	line "#的昵称啊？"
	prompt

_NameRatersHouseNameRaterGiveItANiceNameText::
	text_ram wBattleMenuCurrentPP
	text "吗……"
	line "取得不错嘛。"
	para "不过～"
	line "要不要我帮你"
	cont "取个更好的名字啊？"
	cont "怎么样？"
	done

_NameRatersHouseNameRaterWhatShouldWeNameItText::
	text "是吗，那"
	line "取个什么昵称好呢。"
	prompt

_NameRatersHouseNameRaterPokemonHasBeenRenamedText::
	text "好！从今天起"
	line "这只#就叫"
	cont "@"
	text_ram wBuffer
	text "啦！"
	para "不觉得"
	line "比之前的名字更棒吗？"
	cont "太好了太好了！"
	done

_NameRatersHouseNameRaterComeAnyTimeYouLikeText::
	text "这样啊。"
	line "知道了，你有空再来吧。"
	done

_NameRatersHouseNameRaterATrulyImpeccableNameText::
	text_ram wBattleMenuCurrentPP
	text "吗！"
	line "这昵称好听到无可挑剔！"
	para "今后你也要好好爱护"
	line "@"
	text_ram wBattleMenuCurrentPP
	text "哦！"
	done
