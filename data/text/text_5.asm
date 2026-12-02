_CableClubNPCPleaseComeAgainText::
	text "欢迎下次再来！"
	done

_CableClubNPCMakingPreparationsText::
	text "我们仍在准备中，"
	line "请您稍后再来吧。"
	done

_CanMoveBouldersText::
	text "多亏了"
	line "@"
	text_ram wBattleMenuCurrentPP
	text "的怪力，"
	cont "现在可以推动石块了！"
	prompt

_CurrentTooFastText::
	text "不行，"
	line "水流过于湍急！"
	prompt

_CyclingIsFunText::
	text "难得骑上了自行车了，"
	line "……就不要冲浪了吧。"
	prompt

_CannotUseItemsHereText::
	text "不能在这里"
	line "使用道具！"
	prompt

_CannotGetOffHereText::
	text "这里不能下来。"
	prompt

_SentToBoxText::
	text "由于#已满！"
	line "@"
	text_ram wBoxMonNicks
	text "被传送至"
	cont "电脑的@"
	text_ram wStringBuffer
	text "号盒子！"
	done

_BoxIsFullText::
	text "由于#已满！"
	para "#盒子也已满"
	line "且无法存入更多#！"
	para "请在#中心"
	line "更换为其他盒子！"
	done
