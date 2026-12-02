_DaycareGentlemanIntroText::
	text "这里是培育屋。"
	line "你有什么想要培育的"
	cont "#吗？"
	done

_DaycareGentlemanWhichMonText::
	text "那么，你有什么"
	line "想要培育的#吗？"
	prompt

_DaycareGentlemanWillLookAfterMonText::
	text "那么，我会照顾好"
	line "@"
	text_ram wBattleMenuCurrentPP
	text "的。"
	prompt

_DaycareGentlemanComeSeeMeInAWhileText::
	text "你什么时候有时间了"
	line "再过来吧。"
	done

_DaycareGentlemanMonHasGrownText::
	text "你的@"
	text_ram wBattleMenuCurrentPP
	text_start
	line "成长了许多哦。"
	para "它的等级差不多"
	line "提高了@"
	text_decimal wDayCareNumLevelsGrown, 1, 3
	text "级。"
	para "我果然是天才吧！"
	prompt

_DaycareGentlemanOweMoneyText::
	text "如果领回#，"
	line "需要支付费用¥@"
	text_bcd wDayCareTotalCost, 2 | LEADING_ZEROES | LEFT_ALIGN
	text "哦。"
	done

_DaycareGentlemanGotMonBackText::
	text "<PLAYER>从培育屋"
	line "领回了@"
	text_ram wDayCareMonName
	text "！"
	done

_DaycareGentlemanMonNeedsMoreTimeText::
	text "什么嘛，已经来了吗。"
	line "你的@"
	text_ram wBattleMenuCurrentPP
	text_start
	cont "还需要时间来成长哦。"
	prompt
