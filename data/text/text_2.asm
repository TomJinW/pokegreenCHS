_TradeWentToText::
	text_ram wStringBuffer
	text "被平安地"
	line "传送到@"
	text_ram wLinkEnemyTrainerName
	text "那里。"
	done

_TradeForText::
	text "代替<PLAYER>送去的"
	line "@"
	text_ram wStringBuffer
	text "，"
	done

_TradeSendsText::
	text_ram wLinkEnemyTrainerName
	text "送来了"
	line "@"
	text_ram wBattleMenuCurrentPP
	text "。"
	done

_TradeWavesFarewellText::
	text_ram wLinkEnemyTrainerName
	text "依依不舍地"
	done

_TradeTransferredText::
	text "送来了@"
	text_ram wBattleMenuCurrentPP
	text "。"
	done

_TradeTakeCareText::
	text "要好好爱护"
	line "@"
	text_ram wBattleMenuCurrentPP
	text "哦！"
	done

_TradeWillTradeText::
	text_ram wLinkEnemyTrainerName
	text "即将用"
	line "@"
	text_ram wBattleMenuCurrentPP
	text_start
	done

_TradeforText::
	text "交换<PLAYER>的"
	line "@"
	text_ram wStringBuffer
	text "。"
	done

_PlaySlotMachineText::
	text "是老虎机！"
	line "要玩吗？"
	done

_OutOfCoinsSlotMachineText::
	text "糟糕！"
	line "代币不够了……"
	done

_BetHowManySlotMachineText::
	text "要投"
	line "多少枚代币？"
	done

_StartSlotMachineText::
	text "开始！"
	done

_NotEnoughCoinsSlotMachineText::
	text "代币"
	line "不够了！"
	prompt

_OneMoreGoSlotMachineText::
	text "要再来一次吗？"
	done

_LinedUpText::
	text "连成了一排！"
	line "赢得了@"
	text_ram wStringBuffer
	text "枚代币！"
	done

_NotThisTimeText::
	text "没中！"
	prompt

_DexSeenOwnedText::
	text "#图鉴 发现:@"
	text_decimal wDexRatingNumMonsSeen, 1, 3
	text_start
	line "捉到:@"
	text_decimal wDexRatingNumMonsOwned, 1, 3
	text_end

_DexRatingText::
	text "#图鉴评价："
	done

_GymStatueText1::
	text_ram wGymCityName
	text "#道馆"
	line "@"
	text_ram wGymLeaderName
	text "认证训练家！"
	cont "<RIVAL>"
	done

_GymStatueText2::
	text_ram wGymCityName
	text "#道馆"
	line "@"
	text_ram wGymLeaderName
	text "认证训练家！"
	cont "<RIVAL> <PLAYER>"
	done

_ViridianCityPokecenterGuyText::
	text "把#寄放在"
	line "#中心，就可以治疗"
	cont "疲劳或者倒下的#呢！"
	done

_PewterCityPokecenterGuyText::
	text "呼呀……！"
	para "只要听到胖丁的歌声……"
	line "大多数的#都会犯困。"
	para "于是……"
	line "我也困了……呼……"
	done

_CeruleanPokecenterGuyText::
	text "正辉哥哥"
	line "有好多#呢！"
	para "稀有的#，"
	line "也是他的收集目标。"
	done

_LavenderPokecenterGuyText::
	text "卡拉卡拉一族"
	line "头上都戴着骨头吧？"
	para "听说那个"
	line "可以卖个好价钱呢。"
	done

_MtMoonPokecenterBenchGuyText::
	text "#捉太多，"
	line "身上装不下的时候，"
	cont "可以连接电脑，"
	cont "把它们寄放在那里。"
	done

_RockTunnelPokecenterGuyText::
	text "大家都嚷着紫苑镇"
	line "出现了幽灵#呢。"
	done

_VermilionPokecenterGuyText::
	text "虽说等级高的#"
	line "实力会强一些……"
	para "好像对它来说也有"
	line "不太好对付的属性。"
	para "看来这个世界上似乎没有"
	line "百分百强大的#啊。"
	done

_CeladonCityPokecenterGuyText::
	text "等我有了自行车，"
	line "我一定要和它"
	cont "一起去自行车道！"
	done

_FuchsiaCityPokecenterGuyText::
	text "大哥哥，"
	line "要收集#图鉴的话，"
	cont "就去狩猎地带吧。"
	para "那里栖息着"
	line "很多少见的#呢。"
	done

_CinnabarPokecenterGuyText::
	text "就算是取消了进化，"
	line "#还是可以"
	cont "学会招式的！"
	para "让#学会招式之后"
	line "再让它进化也是一种诀窍！"
	done

_SaffronCityPokecenterGuyText1::
	text "哎～哎……"
	line "要是#四天王"
	cont "能来把火箭队干掉，"
	cont "那该多好……"
	done

_SaffronCityPokecenterGuyText2::
	text "火箭队逃跑了啊！"
	line "这样一来就再也"
	cont "不用害怕出门了！"
	cont "太好了！"
	done

_CeladonCityHotelText::
	text "哇哦～！旅行咯～！"
	line "姐姐我真的太喜欢你了！"
	done

_BookcaseText::
	text "上面全是"
	line "#的书！"
	done

_NewBicycleText::
	text "锃亮锃亮的自行车！"
	done

_PushStartText::
	text "按下START键"
	line "就能打开菜单！"
	done

_SaveOptionText::
	text "要保存游戏，"
	line "就多多写入记录吧。"
	done

_StrengthsAndWeaknessesText::
	text "由于#属性的不同，"
	line "既有容易战胜的#，"
	cont "也有不好对付的#。"
	done

_TimesUpText::
	text "广播：叮咚～！"
	para "时间到！"
	prompt

_GameOverText::
	text "广播："
	line "狩猎游戏结束了！"
	done

_CinnabarGymQuizIntroText::
	text "#问答！"
	para "回答正确的话，"
	line "门就会打开，"
	cont "就这样前往下一个房间吧！"
	para "回答错误的话，"
	line "就必须和训练家对战！"
	para "如果你想在见到"
	line "这里的道馆馆主之前，"
	cont "尽可能保存体力的话，"
	para "那就请都回答正确吧！"
	line "那么请听题："
	prompt

_CinnabarQuizQuestionsText1::
	text "#绿毛虫进化后，"
	line "会变成巴大蝶？"
	done

_CinnabarQuizQuestionsText2::
	text "#联盟认定徽章，"
	line "一共有９个？"
	done

_CinnabarQuizQuestionsText3::
	text "蚊香蝌蚪"
	line "一共可以进化３次？"
	done

_CinnabarQuizQuestionsText4::
	text "电属性招式，"
	line "对地面属性#"
	cont "效果绝佳？"
	done

_CinnabarQuizQuestionsText5::
	text "相同等级，"
	line "相同种类的#，"
	cont "能力是不一样的？"
	done

_CinnabarQuizQuestionsText6::
	text "招式学习器２８指的是"
	line "“死死光线”这个招式吗？"
	done

_CinnabarGymQuizIncorrectText::
	text "糟糕，你答错了……"
	prompt

_MagazinesText::
	text "这里陈列着#的杂志！"
	para "……#手册"
	para "……#图表"
	done

_BillsHouseMonitorText::
	text "电脑屏幕上"
	line "显示出了传送机器！"
	done

_BillsHousePokemonListText1::
	text "是正辉最喜欢的"
	line "#的列表！"
	prompt

_BillsHousePokemonListText2::
	text "要看哪一只#呢？"
	done

_OakLabEmailText::
	text "看了一下电脑，"
	line "里面竟然有一封邮件！"
	para "……　……　……"
	para "为培育强大的#"
	line "而奋战的#训练家！"
	para "这里聚集了最强训练家"
	line "等着你前来挑战！"
	para "地点位于石英高原的"
	line "#联盟总部！"
	para "希望大木博士"
	line "也能前来拜访。"
	para "……"
	line "#联盟总部敬上"
	done

_GameCornerCoinCaseText::
	text "没有代币盒！"
	done

_GameCornerNoCoinsText::
	text "没有代币！"
	done

_GameCornerOutOfOrderText::
	text "设备故障！"
	line "非常遗憾，已经坏掉了。"
	done

_GameCornerOutToLunchText::
	text "上面贴了个"
	line "设备故障的告示。"
	done

_GameCornerSomeonesKeysText::
	text "上面放了把钥匙，"
	line "肯定这里已经有人了！"
	done

_JustAMomentText::
	text "请您稍等……"
	done

_TurnPageText::
	text "要翻到下一页吗？"
	done

_ViridianSchoolNotebookText1::
	text "偷看了一下笔记！"
	para "第１页……"
	para "用精灵球"
	line "可以捕捉到#。"
	para "最多可以携带"
	line "６只#。"
	para "培育#去战斗的人"
	line "被称为#训练家。"
	prompt

_ViridianSchoolNotebookText2::
	text "第２页……"
	para "捕捉#时，"
	line "首先要做的就是削弱它们！"
	para "让#中毒，烧伤，"
	line "也是削弱它们的好办法！"
	para "要是#精力充沛，"
	line "捕捉就没那么容易了。"
	prompt

_ViridianSchoolNotebookText3::
	text "第３页……"
	para "对训练家来说，"
	line "最大的喜悦莫过于"
	cont "#在对战中获胜了！"
	para "在各个#道馆，"
	line "无论何时都能看到"
	cont "各种激烈的战斗！"
	prompt

_ViridianSchoolNotebookText4::
	text "第４页……"
	para "#训练家的目标"
	line "就是打败各个#道馆的"
	cont "８位强大的训练家！"
	para "之后还有一场"
	line "更加困难的战斗！"
	para "那就是在#联盟总部"
	line "挑战四天王了！"
	prompt

_EnemiesOnEverySideText::
	text "四面楚歌"
	done

_WhatGoesAroundComesAroundText::
	text "因果报应"
	done

_FightingDojoText::
	text "格斗道场！"
	done

_IndigoPlateauHQText::
	text "石英高原"
	line "#联盟总部"
	done

_RedBedroomSNESText::
	text "<PLAYER>正在玩"
	line "Famicom！"
	cont "……"
	cont "是时候出发了！"
	done

_Route15UpstairsBinocularsText::
	text "使用望远镜观看！"
	para "看见一只大鸟闪闪发光，"
	line "朝着大海的方向飞去……"
	done

_AerodactylFossilText::
	text "罕见的古代#"
	line "化石翼龙的化石"
	done

_KabutopsFossilText::
	text "罕见的古代#"
	line "镰刀盔的化石"
	done

_LinkCableHelpText1::
	text "……#讲座！"
	para "关于"
	line "使用连接线游玩的事项"
	prompt

_LinkCableHelpText2::
	text "要读哪个条目？"
	done

_LinkCableInfoText1::
	text "用连接线连接到"
	line "朋友的GAME BOY，"
	cont "之后就到#中心"
	cont "右侧柜台的姐姐那里，"
	cont "让她帮忙吧。"
	prompt

_LinkCableInfoText2::
	text "圆形竞技场是"
	line "用于和朋友对战的设施。"
	prompt

_LinkCableInfoText3::
	text "交换中心是用于"
	line "和朋友交换#的设施。"
	prompt

_ViridianSchoolBlackboardText1::
	text "黑板上写着关于"
	line "#在战斗中的"
	cont "身体状态变化的内容。"
	prompt

_ViridianSchoolBlackboardText2::
	text "要查看"
	line "哪一个项目呢？"
	done

_ViridianBlackboardSleepText::
	text "处于睡眠状态时，"
	line "#将无法攻击！"
	para "即使战斗结束"
	line "也无法解除。"
	para "可以使用解眠药"
	line "让#醒来。"
	prompt

_ViridianBlackboardPoisonText::
	text "中毒状态"
	line "会导致体力减少。"
	para "在战斗结束之后"
	line "毒素也会残留。"
	para "可以使用"
	line "解毒药治愈！"
	prompt

_ViridianBlackboardPrlzText::
	text "处于麻痹状态时，"
	line "有可能会无法使出招式！"
	para "就算战斗结束，"
	line "也会依然处于麻痹状态。"
	para "可以使用"
	line "解麻药治愈。"
	prompt

_ViridianBlackboardBurnText::
	text "灼伤状态"
	line "会造成体力减少，"
	cont "攻击也会降低！"
	para "在战斗结束之后"
	line "灼伤也会残留。"
	para "可以使用"
	line "灼伤药治愈！"
	prompt

_ViridianBlackboardFrozenText::
	text "冰冻状态"
	line "会导致#无法动弹！"
	para "在战斗结束后"
	line "还不使用解冻药的话，"
	cont "#就太可怜了！"
	prompt

_VermilionGymTrashText::
	text "我翻我翻……！"
	line "垃圾箱里只有垃圾！"
	done

_VermilionGymTrashSuccessText2::
	text "我翻我翻……！"
	line "嘿哟！垃圾箱底"
	cont "又有一个开关！"
	cont "按一下试试吧！……啪嗒！"
	prompt

_HiddenItemBagFullText::
	text "但是，<PLAYER>"
	line "已经拿不下道具了！"
	done

_IndigoPlateauStatuesText1::
	text "这里是石英高原。"
	prompt

_IndigoPlateauStatuesText2::
	text "#训练家的顶点！"
	line "#联盟总部。"
	done

_IndigoPlateauStatuesText3::
	text "#最高机构，"
	line "#联盟总部。"
	done

_PokemonBooksText::
	text "上面全是"
	line "#的书！"
	done

_DiglettSculptureText::
	text "是佛坛……"
	done

_ElevatorText::
	text "这里有个电梯！"
	done

_PokemonStuffText::
	text "哇啊！好多好多"
	line "#的物品！"
	done

_WildRanText::
	text "野生的@"
	text_ram wEnemyMonNick
	text_start
	line "逃走了！"
	prompt

_EnemyRanText::
	text "敌方@"
	text_ram wEnemyMonNick
	text_start
	line "逃走了！"
	prompt

_HurtByPoisonText::
	text "<USER>"
	line "受到了毒的伤害！"
	prompt

_HurtByBurnText::
	text "<USER>"
	line "受到了灼伤的伤害！"
	prompt

_HurtByLeechSeedText::
	text "寄生植物夺取了"
	line "<USER>"
	cont "的体力！"
	prompt

_EnemyMonFaintedText::
	text "敌方@"
	text_ram wEnemyMonNick
	text_start
	line "倒下了！"
	prompt

_MoneyForWinningText::
	text "作为奖金，<PLAYER>"
	line "获得了¥@"
	text_bcd wAmountMoneyWon, 3 | LEADING_ZEROES | LEFT_ALIGN
	text "！"
	prompt

_TrainerDefeatedText::
	text "<PLAYER>战胜了"
	line "@"
	text_ram wTrainerName
	text "！"
	prompt

_PlayerMonFaintedText::
	text_ram wBattleMonNick
	text_start
	line "倒下了！"
	prompt

_UseNextMonText::
	text "要使用"
	line "下只#吗？"
	done

_Rival1WinText::
	text "<RIVAL>：太棒了！"
	line "果然我是天才吧？"
	prompt

_PlayerBlackedOutText2::
	text "<PLAYER>的手上"
	line "没有可以战斗的#！"
	para "<PLAYER>的眼前"
	line "一片漆黑！"
	prompt

_LinkBattleLostText::
	text "<PLAYER>输给了"
	line "@"
	text_ram wTrainerName
	text "！"
	prompt

_TrainerAboutToUseText::
	text_ram wTrainerName
	text "正准备派出"
	line "@"
	text_ram wEnemyMonNick
	text "。"
	para "<PLAYER>"
	line "要替换#吗？"
	done

_TrainerSentOutText::
	text_ram wTrainerName
	text "派出了"
	line "@"
	text_ram wEnemyMonNick
	text "！"
	done

_NoWillText::
	text "已经没有精力"
	line "再战了！"
	prompt

_CantEscapeText::
	text "无法逃走！"
	prompt

_NoRunningText::
	text "不行！不能在对战中"
	line "临阵脱逃！"
	prompt

_GotAwayText::
	text "顺利逃走了！"
	prompt

_ItemsCantBeUsedHereText::
	text "这里不能使用道具。"
	prompt

_AlreadyOutText::
	text_ram wBattleMonNick
	text_start
	line "已经在战斗了。"
	prompt

_MoveNoPPText::
	text "这个招式的剩余%"
	line "已经用完了！"
	prompt

_MoveDisabledText::
	text "招式已经"
	line "被封住了！"
	prompt

_NoMovesLeftText::
	text_ram wBattleMonNick
	text_start
	line "没有可用来施展的招式！"
	done

_MultiHitText::
	text "击中对手@"
	text_decimal wPlayerNumHits,1,1
	text "次！"
	prompt

_ScaredText::
	text_ram wBattleMonNick
	text "害怕了！"
	line "无法使出招式！"
	prompt

_GetOutText::
	text "幽灵：离开吧……"
	line "离开吧……"
	prompt

_FastAsleepText::
	text "<USER>"
	line "正在呼呼大睡。"
	prompt

_WokeUpText::
	text "<USER>"
	line "醒过来了！"
	prompt

_IsFrozenText::
	text "<USER>"
	line "因冻住了而无法行动！"
	prompt

_FullyParalyzedText::
	text "<USER>"
	line "因身体麻痹而无法行动。"
	prompt

_FlinchedText::
	text "<USER>"
	line "畏缩了！"
	prompt

_MustRechargeText::
	text "<USER>因攻击"
	line "的反作用力而无法动弹！"
	prompt

_DisabledNoMoreText::
	text "<USER>的"
	line "定身法解除了！"
	prompt

_IsConfusedText::
	text "<USER>"
	line "正在混乱中！"
	prompt

_HurtItselfText::
	text "不知所以地攻击了自己！"
	prompt

_ConfusedNoMoreText::
	text "<USER>的"
	line "混乱解除了！"
	prompt

_UnleashedEnergyText::
	text "<USER>的"
	line "忍耐被解除了！"
	prompt

_ThrashingAboutText::
	text "<USER>"
	line "正在大闹一番！"
	done

_AttackContinuesText::
	text "<USER>"
	line "仍在继续攻击。"
	done

_CantMoveText::
	text "<USER>"
	line "不能动弹！"
	prompt

_MoveIsDisabledText::
	text "<USER>"
	line "因定身法而无法使出"
	cont "@"
	text_ram wBattleMenuCurrentPP
	text "！"
	prompt

_EndUsedMove1Text:: ; CHS: "<USER>" / "使出了<MOVE>！" (MoveNameText)
	text "！"
	done

_EndUsedMove2Text:: ; CHS: "<USER>" / "使出了<MOVE>！" (MoveNameText)
	text "！"
	done

_EndUsedMove3Text:: ; CHS: "<USER>" / "使出了<MOVE>！" (MoveNameText)
	text "！"
	done

_EndUsedMove4Text:: ; CHS: "<USER>" / "使出了<MOVE>！" (MoveNameText)
	text "！"
	done

_EndUsedMove5Text:: ; CHS: "<USER>" / "使出了<MOVE>！" (MoveNameText)
	text "！"
	done

_AttackMissedText::
	text "<USER>的"
	line "攻击失误了！"
	prompt

_KeptGoingAndCrashedText::
	text "<USER>"
	line "因势头过猛而撞到了地面！"
	prompt

_UnaffectedText::
	text "对于<TARGET>"
	line "完全没有效果！"
	prompt

_DoesntAffectMonText::
	text "对于<TARGET>"
	line "好像没有效果……"
	prompt

_CriticalHitText::
	text "击中了要害！"
	prompt

_OHKOText::
	text "一击必杀！"
	prompt

_LoafingAroundText::
	text_ram wBattleMonNick
	text_start
	line "在偷懒！"
	prompt

_BeganToNapText::
	text_ram wBattleMonNick
	text_start
	line "开始睡午觉了！"
	prompt

_WontObeyText::
	text_ram wBattleMonNick
	text_start
	line "不听话！"
	prompt

_TurnedAwayText::
	text_ram wBattleMonNick
	text_start
	line "把头转向了一旁！"
	prompt

_IgnoredOrdersText::
	text_ram wBattleMonNick
	text_start
	line "在装傻！"
	prompt

_SubstituteTookDamageText::
	text "替身代替"
	line "<TARGET>"
	cont "承受了攻击！"
	prompt

_SubstituteBrokeText::
	text "<TARGET>的"
	line "替身消失了……"
	prompt

_BuildingRageText::
	text "<USER>的"
	line "怒气正在上升！"
	prompt

_MirrorMoveFailedText::
	text "但是，鹦鹉学舌"
	next "以失败告终！"
	prompt

_HitXTimesText::
	text "击中@"
	text_decimal wEnemyNumHits, 1, 1
	text "次！"
	prompt

_ExpPointsText:: ; CHS: "<mon>获得了[较多的]" / "<n>经验值！"
	text_start
	line "@"
	text_decimal wExpAmountGained, 2, 4
	text "经验值！"
	prompt

_WildMonAppearedText::
	text "啊！野生的"
	line "@"
	text_ram wEnemyMonNick
	text "扑过来了！"
	prompt

_HookedMonAttackedText::
	text "上钩的@"
	text_ram wEnemyMonNick
	text_start
	line "猛扑过来了！"
	prompt

_EnemyAppearedText::
	text_ram wEnemyMonNick
	text_start
	line "扑过来了！"
	prompt

_TrainerWantsToFightText::
	text_ram wTrainerName
	text_start
	line "前来挑战了！"
	prompt

_UnveiledGhostText::
	text "西尔佛检视镜"
	line "使幽灵现出了原形！"
	prompt

_GhostCantBeIDdText::
	text "不行！无法识破"
	line "幽灵的真面目！"
	prompt

_PlayerMon1Text::
	text_ram wBattleMonNick
	text "！"
	done

_ComeBackText::
	text_start
	line "回来！"
	done

_SuperEffectiveText::
	text "效果绝佳！"
	prompt

_NotVeryEffectiveText::
	text "好像效果不好……"
	prompt

_SafariZoneEatingText::
	text "野生的@"
	text_ram wEnemyMonNick
	text_start
	line "正在吃诱饵！"
	prompt

_SafariZoneAngryText::
	text "野生的@"
	text_ram wEnemyMonNick
	text_start
	line "生气了！"
	prompt

_PickUpPayDayMoneyText::
	text "<PLAYER>捡到了"
	line "¥@"
	text_bcd wTotalPayDayMoney, 3 | LEADING_ZEROES | LEFT_ALIGN
	text "！"
	prompt

_ClearSaveDataText::
	text "要清除全部的"
	line "保存数据区域吗？"
	done

_WhichFloorText::
	text "要去几楼？"
	done

_PartyMenuNormalText::
	text "请选择#。"
	done

_PartyMenuItemUseText::
	text "给哪只#使用？"
	done

_PartyMenuBattleText::
	text "使用哪只#？"
	done

_PartyMenuUseTMText::
	text "要教哪只#？"
	done

_PartyMenuSwapMonText::
	text "移动到哪里？"
	done

_PotionText::
	text_ram wBattleMenuCurrentPP
	text_start
	line "回复了@"
	text_decimal wHPBarHPDifference, 2, 3
	text "体力！"
	done

_AntidoteText::
	text_ram wBattleMenuCurrentPP
	text "的毒"
	line "消失得干干净净！"
	done

_ParlyzHealText::
	text_ram wBattleMenuCurrentPP
	text_start
	line "身上的麻痹状态消除了！"
	done

_BurnHealText::
	text_ram wBattleMenuCurrentPP
	text "的"
	line "灼伤治愈了！"
	done

_IceHealText::
	text_ram wBattleMenuCurrentPP
	text_start
	line "身上的冰融化了！"
	done

_AwakeningText::
	text_ram wBattleMenuCurrentPP
	text_start
	line "醒过来了！"
	done

_FullHealText::
	text_ram wBattleMenuCurrentPP
	text_start
	line "变得健康了！"
	done

_ReviveText::
	text_ram wBattleMenuCurrentPP
	text_start
	line "恢复了活力！"
	done

_TurnedOnPC1Text::
	text "<PLAYER>"
	line "打开了电脑开关！"
	prompt

_AccessedBillsPCText::
	text "连接到了正辉的电脑！"
	para "呼叫了"
	line "#的寄放系统！"
	prompt

_AccessedSomeonesPCText::
	text "连接到了某人的电脑！"
	para "呼叫了"
	line "#的寄放系统！"
	prompt

_AccessedMyPCText::
	text "连接到了自己的电脑！"
	para "呼叫了"
	line "道具寄放系统！"
	prompt

_TurnedOnPC2Text::
	text "<PLAYER>"
	line "打开了电脑开关！"
	prompt

_WhatDoYouWantText::
	text "要做什么呢？"
	done

_WhatToDepositText::
	text "要寄放什么呢？"
	done

_DepositHowManyText::
	text "要寄放多少个？"
	done

_ItemWasStoredText::
	text "已将@"
	text_ram wBattleMenuCurrentPP
	text_start
	line "寄放到电脑中。"
	prompt

_NothingToDepositText::
	text "没有可以寄放的道具！"
	prompt

_NoRoomToStoreText::
	text "道具太多，"
	line "已经寄放不下了！"
	prompt

_WhatToWithdrawText::
	text "要取出什么呢？"
	done

_WithdrawHowManyText::
	text "要取出多少个？"
	done

_WithdrewItemText::
	text "从电脑里取出了"
	line "@"
	text_ram wBattleMenuCurrentPP
	text "。"
	prompt

_NothingStoredText::
	text "电脑里"
	line "没有寄放任何东西！"
	prompt

_CantCarryMoreText::
	text "道具太多，"
	line "已经拿不下了！"
	prompt

_WhatToTossText::
	text "要丢弃什么呢？"
	done

_TossHowManyText::
	text "要丢弃多少个？"
	done

_AccessedHoFPCText::
	text "连接到了"
	line "#联盟主页。"
	para "呼叫了"
	line "名人堂列表管理系统！"
	prompt

_SwitchOnText::
	text "打开开关！"
	prompt

_WhatText::
	text "要做什么？"
	done

_DepositWhichMonText::
	text "要寄放哪只"
	line "#？"
	done

_MonWasStoredText::
	text_ram wStringBuffer
	text_start
	line "已寄放到盒子@"
	text_ram wBoxNumString
	text "。"
	prompt

_CantDepositLastMonText::
	text "寄放最后１只的话，"
	line "会弄出问题的吧？"
	prompt

_BoxFullText::
	text "哎呀！"
	line "我这儿装满了#！"
	prompt

_MonIsTakenOutText::
	text "决定取出@"
	text_ram wStringBuffer
	text "！"
	line "领出@"
	text_ram wStringBuffer
	text "！"
	prompt

_NoMonText::
	text "啥？"
	line "没有#寄放在我这儿？"
	prompt

_CantTakeMonText::
	text "就算你这么说，你也带不了"
	line "更多#了不是？"
	para "总之，要么先寄放#，"
	line "要么放生盒子里的再说？"
	prompt

_ReleaseWhichMonText::
	text "要放生哪只#？"
	done

_OnceReleasedText::
	text "一旦放生了，"
	line "@"
	text_ram wStringBuffer
	text_start
	cont "可就回不来了，行不？"
	done

_MonWasReleasedText::
	text_ram wStringBuffer
	text_start
	line "已被放生。"
	cont "再见，@"
	text_ram wStringBuffer
	text "！"
	prompt

_ExchangeCoinsForPrizesText::
	text "您在这里可以用代币"
	line "兑换成精美奖品！"
	prompt

_WhichPrizeText::
	text "要选择"
	line "哪个奖品呢？"
	done

_SoYouWantPrizeText::
	text "选择@"
	text_ram wBattleMenuCurrentPP
	text_start
	line "没问题吧？"
	done

_GetDexRatedText::
	text "要接收当前"
	line "#图鉴的评价吗？"
	done

_AccessedOaksPCText::
	text "连接到了大木的电脑！"
	para "呼叫了"
	line "#图鉴评价系统！"
	prompt

_WhereWouldYouLikeText::
	text "要去哪里？"
	done

_PleaseWaitText::
	text "好的，请您稍等。" ; CHS: and the other game's version (pokegoldjpn) (was 好的， / 请您稍等。)
	line "（对方为日版）"
	done

_LinkCanceledText::
	text "连接已取消。"
	done

_OakSpeechText1::
IF DEF(_DEBUG)
; CHS: the debug builds' notice instead (pokeredCHS)
DEF DEBUG_BUILD_DATE EQUS STRRPL(STRSLICE(__ISO_8601_LOCAL__, 0, 10), "-", "/")
	text "build: {DEBUG_BUILD_DATE}"
	line "debug"
	para "本版本为Debug测试版，"
	line "请勿外传！！！"
	para "在标题画面按SELECT"
	line "可以打开测试菜单"
	para "在地图上按B移动"
	line "可跳过包括遇怪战斗等事件"
	para "以及玩家可以在任何地方"
	line "使用飞翔切换地图"
	para "战斗中按住上键"
	line "可以让对方立刻倒下"
ELSE
	text "你好！很高兴见到你！"
	line "欢迎来到"
	cont "精灵#的世界！"
	para "我叫大木，大家都"
	line "亲切地称我为#博士。"
ENDC
	prompt

_IntroducePlayerText::
	text "那么，先来说说"
	line "你的名字吧！"
	prompt

_IntroduceRivalText::
	text "这是我的孙子，"
	line "在你很小的时候，"
	cont "他就是你的对手了。"
	para "……呃，"
	line "他是叫什么名字来着？"
	prompt

_OakSpeechText3::
	text "<PLAYER>！"
	para "接下来，"
	line "你的故事就要开始了！"
	para "充满梦想与冒险的"
	line "精灵#世界！"
	cont "Let's go!"
	done

_DoYouWantToNicknameText::
	text "要给@"
	text_ram wBattleMenuCurrentPP
	text_start
	line "起昵称吗？"
	done

_YourNameIsText::
	text "这样啊……原来你叫"
	line "<PLAYER>啊！"
	prompt

_HisNameIsText::
	text "没错，没错！我想起来了，"
	line "原来他的名字叫"
	cont "<RIVAL>啊！"
	prompt

_WillBeTradedText::
	text_ram wNameOfPlayerMonToBeTraded
	text "将和"
	line "@"
	text_ram wBattleMenuCurrentPP
	text_start
	cont "进行交换。"
	done

_ContCharText::
	text "<_CONT>@"
	text_end
