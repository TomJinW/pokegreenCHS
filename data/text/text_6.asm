_SurfingGotOnText::
	text "<PLAYER>乘上了"
	line "@"
	text_ram wBattleMenuCurrentPP
	text "！"
	prompt

_SurfingNoPlaceToGetOffText::
	text "没有可以"
	line "下来的地方！"
	prompt

_VitaminStatRoseText::
	text_ram wBattleMenuCurrentPP
	text "的"
	line "@"
	text_ram wStringBuffer
	text "基础点数提高了！"
	prompt

_VitaminNoEffectText::
	text "就算使用"
	line "也不会有效果哦。"
	prompt

_ThrewBaitText::
	text "<PLAYER>"
	line "投出了诱饵！"
	done

_ThrewRockText::
	text "<PLAYER>"
	line "投出了石块！"
	done

_PlayedFluteNoEffectText::
	text "吹响了"
	line "#之笛。"
	para "嗯嗯！"
	line "多么优美的声音！"
	prompt

_FluteWokeUpText::
	text "所有#"
	line "都醒过来了！"
	prompt

_CoinCaseNumCoinsText::
	text "你的代币数量：@"
	text_bcd wPlayerCoins, 2 | LEADING_ZEROES | LEFT_ALIGN
	text_start
	prompt

_ItemfinderFoundItemText::
	text "哦！"
	line "机器有反应了！"
	cont "附近埋着道具！"
	prompt

_ItemfinderFoundNothingText::
	text "…… …… 呼！"
	line "……毫无反应。"
	prompt

_RaisePPWhichTechniqueText::
	text "增加哪个"
	line "招式的点数？"
	done

_RestorePPWhichTechniqueText::
	text "要回复"
	line "哪个招式？"
	done

_PPMaxedOutText::
	text_ram wStringBuffer
	text_start
	line "无法再增加了。"
	prompt

_PPIncreasedText::
	text_ram wStringBuffer
	text "的"
	line "招式点数增加了！"
	prompt

_PPRestoredText::
	text "招式点数回复了！"
	prompt

_BootedUpTMText::
	text "启动了招式学习器！"
	prompt

_BootedUpHMText::
	text "启动了秘传学习器！"
	prompt

_TeachMachineMoveText::
	text "里面记录着"
	line "@"
	text_ram wStringBuffer
	text "！"
	para "要让#学习"
	line "@"
	text_ram wStringBuffer
	text "吗？"
	done

_MonCannotLearnMachineMoveText::
	text_ram wBattleMenuCurrentPP
	text "和"
	line "@"
	text_ram wStringBuffer
	text "不匹配！"
	para "@"
	text_ram wStringBuffer
	text_start
	line "是学不会的！"
	prompt

_ItemUseNotTimeText::
	text "博士说过……"
	line "<PLAYER>！"
	cont "这种东西"
	cont "是要看场合来"
	cont "用的啊！"
	prompt

_ItemUseNotYoursToUseText::
	text "重要的寄存物品"
	line "是无法使用的！"
	prompt

_ItemUseNoEffectText::
	text "就算使用"
	line "也不会有效果哦。"
	prompt

_ThrowBallAtTrainerMonText1::
	text "球被训练家击飞了！"
	prompt

_ThrowBallAtTrainerMonText2::
	text "拿别人东西的是小偷！"
	prompt

_NoCyclingAllowedHereText::
	text "这里不能骑自行车。"
	prompt

_NoSurfingHereText::
	text "不能使用"
	line "@"
	text_ram wBattleMenuCurrentPP
	text "冲浪！"
	prompt

_BoxFullCannotThrowBallText::
	text "盒子已满"
	line "无法使用！"
	prompt
