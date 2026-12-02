_FileDataDestroyedText::
	text "记录的内容"
	line "已损坏！"
	prompt

_WouldYouLikeToSaveText::
	text "要保存目前为止的"
	line "#记录吗？"
	done

_GameSavedText::
	text "<PLAYER>"
	line "完好地写下了记录！"
	done

_OlderFileWillBeErasedText::
	text "即将删除"
	line "之前的#记录"
	cont "可以吗？"
	done

_WhenYouChangeBoxText::
	text "更换盒子时"
	line "将会写入记录。"
	cont "可以吗？"
	done

_ChooseABoxText::
	text "请选择"
	line "盒子。@"
	text_end

_EvolvedText::
	text "恭喜！@"
	text_ram wStringBuffer
	text_start
	done

_IntoText::
	text_start
	line "进化为@"
	text_ram wBattleMenuCurrentPP
	text "了！"
	done

_StoppedEvolvingText::
	text "什么……？@"
	text_ram wStringBuffer
	text_start
	line "的变化停止了！"
	prompt

_IsEvolvingText::
	text "哦……？"
	line "@"
	text_ram wStringBuffer
	text "的样子！"
	done

_FellAsleepText::
	text "<TARGET>"
	line "睡着了！"
	prompt

_AlreadyAsleepText::
	text "<TARGET>"
	line "已经睡着了！"
	prompt

_PoisonedText::
	text "<TARGET>"
	line "中毒了！"
	prompt

_BadlyPoisonedText::
	text "<TARGET>"
	line "中剧毒了！"
	prompt

_BurnedText::
	text "<TARGET>"
	line "被灼伤了！"
	prompt

_FrozenText::
	text "<TARGET>"
	line "冻住了！"
	prompt

_FireDefrostedText::
	text "火焰融化了"
	line "<TARGET>"
	cont "的冰冻！"
	prompt

_RoseText::
	text "提高了！"
	prompt

_FellText::
	text "降低了！"
	prompt

_RanFromBattleText::
	text "<USER>"
	line "脱离了战斗！"
	prompt

_RanAwayScaredText::
	text "<TARGET>"
	line "胆怯得逃走了！"
	prompt

_WasBlownAwayText::
	text "<TARGET>"
	line "被吹飞了！"
	prompt

_MadeWhirlwindText::
	text "<USER>"
	line "周围的空气产生了旋涡！"
	prompt

_TookInSunlightText::
	text "<USER>"
	line "吸收了光！"
	prompt

_LoweredItsHeadText::
	text "<USER>"
	line "把头缩了进去！"
	prompt

_SkyAttackGlowingText::
	text "强光包围了"
	line "<USER>！"
	prompt

_FlewUpHighText::
	text "<USER>"
	line "飞向了高空！"
	prompt

_DugAHoleText::
	text "<USER>"
	line "钻入了地里！"
	prompt

_BecameConfusedText::
	text "<TARGET>"
	line "混乱了！"
	prompt

_MimicLearnedMoveText::
	text "<USER>"
	line "学会了@"
	text_ram wBattleMenuCurrentPP
	text "！"
	prompt

_MoveWasDisabledText::
	text "封住了<TARGET>"
	line "的@"
	text_ram wBattleMenuCurrentPP
	text "！"
	prompt

_NothingHappenedText::
	text "但是，没有效果！"
	prompt

_NoEffectText::
	text "但是，什么也没有发生！"
	prompt

_ButItFailedText::
	text "但是招式失败了！"
	prompt

_DidntAffectText::
	text "但是对<TARGET>"
	line "没有起到效果！"
	prompt

_IsUnaffectedText::
	text "<TARGET>"
	line "摆出了事不关己的表情！"
	prompt

_ParalyzedMayNotAttackText::
	text "<TARGET>"
	line "麻痹了，很难使出招式！"
	prompt

_SubstituteText::
	text "替身出现了！"
	prompt

_HasSubstituteText::
	text "<USER>的"
	line "替身已经出现了！"
	prompt

_TooWeakSubstituteText::
	text "体力已经"
	line "不够放出替身了！"
	prompt

_CoinsScatteredText::
	text "金币散落一地！"
	prompt

_WasSeededText::
	text "将种子种在"
	line "<TARGET>身上！"
	prompt

_EvadedAttackText::
	text "<TARGET>"
	line "避开了攻击！"
	prompt

_HitWithRecoilText::
	text "<USER>受到了"
	line "反作用力造成的伤害！"
	prompt

_ConvertedTypeText::
	text "变成了<TARGET>"
	line "的属性！"
	prompt

_StatusChangesEliminatedText::
	text "所有能力都复原了！"
	prompt

_StartedSleepingEffect::
	text "<USER>"
	line "睡着了！"
	done

_FellAsleepBecameHealthyText::
	text "<USER>睡着了"
	line "并且变得精力充沛！"
	done

_RegainedHealthText::
	text "<USER>"
	line "回复了体力！"
	prompt

_TransformedText::
	text "<USER>"
	line "变身成了@"
	text_ram wBattleMenuCurrentPP
	text "！"
	prompt

_LightScreenProtectedText::
	text "<USER>的"
	line "特殊抗性提高了！"
	prompt

_ReflectGainedArmorText::
	text "<USER>的"
	line "物理抗性提高了！"
	prompt

_ShroudedInMistText::
	text "<USER>"
	line "被白雾包围了！"
	prompt

_SuckedHealthText::
	text "从<TARGET>"
	line "那里吸取了体力！"
	prompt

_DreamWasEatenText::
	text "<TARGET>的梦"
	line "被吃掉了！"
	prompt

_TradeCenterOpponentText::
	text "！"
	done

_ColosseumOpponentText::
	text "！"
	done
