_PokemartGreetingText::
	text "欢迎光临！"
	next "请问您想要什么？"
	done

_PokemonFaintedText::
	text_ram wBattleMenuCurrentPP
	text_start
	line "倒下了！"
	done

_PlayerBlackedOutText::
	text "<PLAYER>的手上"
	line "没有可以战斗的#！"
	para "<PLAYER>的眼前"
	line "一片漆黑！"
	prompt

_RepelWoreOffText::
	text "喷雾的效果消失了。"
	done

_PokemartBuyingGreetingText::
	text "请慢慢挑选。"
	done

_PokemartTellBuyPriceText::
	text_ram wStringBuffer
	text "吗？"
	line "一共是¥@"
	text_bcd hMoney, 3 | LEADING_ZEROES | LEFT_ALIGN
	text "。"
	cont "可以吗？"
	done

_PokemartBoughtItemText::
	text "请拿好。"
	line "谢谢惠顾。"
	prompt

_PokemartNotEnoughMoneyText::
	text "您的钱不够呢！"
	prompt

_PokemartItemBagFullText::
	text "您已经拿不下了呢！"
	prompt

_PokemonSellingGreetingText::
	text "要卖什么呢？"
	done

_PokemartTellSellPriceText::
	text "那么，我退您"
	line "¥@"
	text_bcd hMoney, 3 | LEADING_ZEROES | LEFT_ALIGN
	text "吧。"
	done

_PokemartItemBagEmptyText::
	text "您没有任何"
	line "可以出售的道具。"
	prompt

_PokemartUnsellableItemText::
	text "我不能收购"
	line "那个道具。"
	prompt

_PokemartThankYouText::
	text "欢迎再次光临！"
	done

_PokemartAnythingElseText::
	text "还有什么"
	line "其他需要吗？"
	done

_WhichMoveToForgetText::
	text "要忘记"
	next "哪个招式呢？"
	done

_AbandonLearningText::
	text "那么，要放弃学习"
	line "@"
	text_ram wStringBuffer
	text "吗？"
	done

_DidNotLearnText::
	text_ram wLearnMoveMonName
	text "没有学习"
	line "@"
	text_ram wStringBuffer
	text "就结束了！"
	prompt

_TryingToLearnText::
	text_ram wLearnMoveMonName
	text_start
	line "想要学习@"
	text_ram wStringBuffer
	text "！"
	para "但是，@"
	text_ram wLearnMoveMonName
	text_start
	line "已经学习了４个招式。"
	para "为了学习@"
	text_ram wStringBuffer
	text_start
	line "要忘记其他的招式吗？"
	done

_HMCantDeleteText::
	text "这是非常重要的招式"
	line "无法忘记！"
	prompt

_PokemonCenterWelcomeText::
	text "欢迎光临！"
	line "这里是#中心。"
	para "我们能让您的#"
	line "完全恢复健康！"
	prompt

_NeedYourPokemonText::
	text "那么，"
	line "就交给我吧！"
	done

_PokemonFightingFitText::
	text "交给我的#"
	line "全都变得精力充沛了哦！"
	prompt

_CableClubNPCAreaReservedFor2FriendsLinkedByCableText::
	text "这里是留给"
	line "使用连接线的两位朋友"
	cont "而专门设置的地方。"
	done

_CableClubNPCWelcomeText::
	text "欢迎来到"
	line "连接线俱乐部！"
	done

_CableClubNPCPleaseApplyHereHaveToSaveText::
	text "请在这里登记。"
	para "在开始连接之前，"
	line "必须先进行记录。"
	done
