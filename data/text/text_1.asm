_CardKeyFailText::
	text "……不行！"
	line "没有钥匙卡打不开！"
	done

_NoNibbleText::
	text "钓不到啊……"
	prompt

_NothingHereText::
	text "这里好像"
	line "什么也没有……"
	prompt

_ItsABiteText::
	text "啊！"
	line "咬钩了！咬钩了！"
	prompt

_ExclamationText::
	text "！"
	done

_GroundRoseText::
	text "某处的地面"
	line "隆起来了！"
	done

_BoulderText::
	text "也许使用“怪力”"
	line "就能推动了……"
	done

_MartSignText::
	text "满满都是#的物品！"
	line "友好商店"
	done

_PokeCenterSignText::
	text "回复#的体力！"
	line "#中心"
	done

_NoMoreRoomForItemText::
	text "持有物已满了！"
	done

_OaksAideHiText::
	text "你还记得我吗？"
	line "是我呀……！"
	cont "我是大木博士的助手。"
	para "大木博士吩咐我，等你"
	line "收集到@"
	text_decimal hOaksAideRequirement, 1, 3
	text "种#时，"
	cont "就把@"
	text_ram wOaksAideRewardItemName
	text "交给你！"
	para "……那么，<PLAYER>！"
	line "你捉到的#"
	cont "有@"
	text_decimal hOaksAideRequirement, 1, 3
	text "种以上吗？"
	done

_OaksAideUhOhText::
	text "……我看看！"
	line "你捕捉到的#……"
	cont "啊呀呀？"
	cont "还只有@"
	text_decimal hOaksAideNumMonsOwned, 1, 3
	text "种啊！"
	para "如果还没到@"
	text_decimal hOaksAideRequirement, 1, 3
	text "种，"
	line "我只能以后再把"
	cont "@"
	text_ram wOaksAideRewardItemName
	text "交给你了。"
	done

_OaksAideComeBackText::
	text "……这样啊。"
	para "如果还没到@"
	text_decimal hOaksAideRequirement, 1, 3
	text "种，"
	line "我只能以后再把"
	cont "@"
	text_ram wOaksAideRewardItemName
	text "交给你了。"
	done

_OaksAideHereYouGoText::
	text "……原来如此！"
	line "你捕捉到的#……"
	cont "一共有@"
	text_decimal hOaksAideNumMonsOwned, 1, 3
	text "种啊！"
	cont "祝贺你了！"
	para "那么这个就送给你了！"
	prompt

_OaksAideNoRoomText::
	text "……虽说是这么想的，"
	line "但是行李已满了的话，"
	para "@"
	text_ram wOaksAideRewardItemName
	text_start
	line "就只能下次再给了。"
	done
