_ThrewAwayItemText::
	text "丢弃了"
	line "@"
	text_ram wBattleMenuCurrentPP
	text "。"
	prompt

_IsItOKToTossItemText::
	text "即将丢弃"
	line "@"
	text_ram wStringBuffer
	text "，可以吗？"
	prompt

_TooImportantToTossText::
	text "这个东西"
	line "至关重要，"
	para "千万不能丢弃！"
	prompt

_AlreadyKnowsText::
	text_ram wBattleMenuCurrentPP
	text "已经学会了"
	line "@"
	text_ram wStringBuffer
	text "！"
	prompt

_ConnectCableText::
	text "嗯，就像这样"
	line "用连接线连接……"
	prompt

_WannaTrade1Text::
	text "我正在找"
	line "@"
	text_ram wInGameTradeGiveMonName
	text "！"
	para "你有的话，能不能和我的"
	line "@"
	text_ram wInGameTradeReceiveMonName
	text "交换呢？"
	done

_NoTrade1Text::
	text "……"
	line "什么嘛。"
	done

_WrongMon1Text::
	text "那才不是"
	line "@"
	text_ram wInGameTradeGiveMonName
	text "！"
	para "等你捉到以后，"
	line "再来我这里吧！"
	done

_Thanks1Text::
	text "Thank you."
	done

_AfterTrade1Text::
	text "我的"
	line "@"
	text_ram wInGameTradeReceiveMonName
	text "很不错吧？"
	done

_WannaTrade2Text::
	text "这边这边，"
	line "你有@"
	text_ram wInGameTradeGiveMonName
	text "吗？"
	para "不和老夫的@"
	text_ram wInGameTradeReceiveMonName
	text_start
	line "交换吗？"
	done

_NoTrade2Text::
	text "算了，不行的话"
	line "就没什么好说的了。"
	done

_WrongMon2Text::
	text "但这并不是"
	line "@"
	text_ram wInGameTradeGiveMonName
	text "啊。"
	para "等你有的时候"
	line "请多关照一下哦。"
	done

_Thanks2Text::
	text "谢谢哦！"
	done

_AfterTrade2Text::
	text "交换过来的@"
	text_ram wInGameTradeReceiveMonName
	text_start
	line "变强了吗？"
	done

_WannaTrade3Text::
	text "喂——你有"
	line "@"
	text_ram wInGameTradeGiveMonName
	text "吗？"
	para "要和我的"
	line "@"
	text_ram wInGameTradeReceiveMonName
	text "交换吗？"
	done

_NoTrade3Text::
	text "不要的话，"
	line "就没办法了呢。"
	done

_WrongMon3Text::
	text "……你并没有"
	line "@"
	text_ram wInGameTradeGiveMonName
	text "啊。"
	para "如果你捉到了，"
	line "记得来和我交换！"
	done

_Thanks3Text::
	text "非常感谢！"
	done

_AfterTrade3Text::
	text_ram wInGameTradeReceiveMonName
	text_start
	line "过得还好吗？"
	para "我的@"
	text_ram wInGameTradeGiveMonName
	text_start
	line "很有精神哦！"
	done

_UsedCutText::
	text_ram wBattleMenuCurrentPP
	text_start
	line "使用了居合斩！"
	prompt
