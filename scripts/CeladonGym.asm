CeladonGym_Script:
	ld hl, wCurrentMapScriptFlags
	bit BIT_CUR_MAP_LOADED_2, [hl]
	res BIT_CUR_MAP_LOADED_2, [hl]
	call nz, .LoadNames
	call EnableAutoTextBoxDrawing
	ld hl, CeladonGym_TrainerHeaders
	ld de, CeladonGym_ScriptPointers
	ld a, [wCeladonGymCurScript]
	call ExecuteCurMapScriptInTable
	ld [wCeladonGymCurScript], a
	ret

.LoadNames:
	ld hl, .CityName
	ld de, .LeaderName
	jp LoadGymLeaderAndCityName

.CityName:
	db "玉虹@" ; CHS: GYM_CITY_LENGTH bytes at most

.LeaderName:
	db "莉佳@"

CeladonGymResetScripts:
	xor a ; SCRIPT_CELADONGYM_DEFAULT
	ld [wJoyIgnore], a
	ld [wCeladonGymCurScript], a
	ld [wCurMapScript], a
	ret

CeladonGym_ScriptPointers:
	def_script_pointers
	dw_const CheckFightingMapTrainers,              SCRIPT_CELADONGYM_DEFAULT
	dw_const DisplayEnemyTrainerTextAndStartBattle, SCRIPT_CELADONGYM_START_BATTLE
	dw_const EndTrainerBattle,                      SCRIPT_CELADONGYM_END_BATTLE
	dw_const CeladonGymErikaPostBattleScript,       SCRIPT_CELADONGYM_ERIKA_POST_BATTLE

CeladonGymErikaPostBattleScript:
	ld a, [wIsInBattle]
	cp $ff
	jp z, CeladonGymResetScripts
	ld a, PAD_CTRL_PAD
	ld [wJoyIgnore], a

CeladonGymReceiveTM21:
	ld a, TEXT_CELADONGYM_RAINBOWBADGE_INFO
	ldh [hTextID], a
	call DisplayTextID
	SetEvent EVENT_BEAT_ERIKA
	lb bc, TM_MEGA_DRAIN, 1
	call GiveItem
	jr nc, .BagFull
	ld a, TEXT_CELADONGYM_RECEIVED_TM21
	ldh [hTextID], a
	call DisplayTextID
	SetEvent EVENT_GOT_TM21
	jr .gymVictory
.BagFull
	ld a, TEXT_CELADONGYM_TM21_NO_ROOM
	ldh [hTextID], a
	call DisplayTextID
.gymVictory
	ld hl, wObtainedBadges
	set BIT_RAINBOWBADGE, [hl]
	ld hl, wBeatGymFlags
	set BIT_RAINBOWBADGE, [hl]

	; deactivate gym trainers
	SetEventRange EVENT_BEAT_CELADON_GYM_TRAINER_0, EVENT_BEAT_CELADON_GYM_TRAINER_6

	jp CeladonGymResetScripts

CeladonGym_TextPointers:
	def_text_pointers
	dw_const CeladonGymErikaText,            TEXT_CELADONGYM_ERIKA
	dw_const CeladonGymCooltrainerF1Text,    TEXT_CELADONGYM_COOLTRAINER_F1
	dw_const CeladonGymBeauty1Text,          TEXT_CELADONGYM_BEAUTY1
	dw_const CeladonGymCooltrainerF2Text,    TEXT_CELADONGYM_COOLTRAINER_F2
	dw_const CeladonGymBeauty2Text,          TEXT_CELADONGYM_BEAUTY2
	dw_const CeladonGymCooltrainerF3Text,    TEXT_CELADONGYM_COOLTRAINER_F3
	dw_const CeladonGymBeauty3Text,          TEXT_CELADONGYM_BEAUTY3
	dw_const CeladonGymCooltrainerF4Text,    TEXT_CELADONGYM_COOLTRAINER_F4
	dw_const CeladonGymRainbowBadgeInfoText, TEXT_CELADONGYM_RAINBOWBADGE_INFO
	dw_const CeladonGymReceivedTM21Text,     TEXT_CELADONGYM_RECEIVED_TM21
	dw_const CeladonGymTM21NoRoomText,       TEXT_CELADONGYM_TM21_NO_ROOM

	def_trainers CeladonGym, 2
	trainer EVENT_BEAT_CELADON_GYM_TRAINER_0, 2, CooltrainerF1
	trainer EVENT_BEAT_CELADON_GYM_TRAINER_1, 2, Beauty1
	trainer EVENT_BEAT_CELADON_GYM_TRAINER_2, 4, CooltrainerF2
	trainer EVENT_BEAT_CELADON_GYM_TRAINER_3, 4, Beauty2
	trainer EVENT_BEAT_CELADON_GYM_TRAINER_4, 2, CooltrainerF3
	trainer EVENT_BEAT_CELADON_GYM_TRAINER_5, 2, Beauty3
	trainer EVENT_BEAT_CELADON_GYM_TRAINER_6, 3, CooltrainerF4
	db -1 ; end

CeladonGymErikaText:
	text_asm
	CheckEvent EVENT_BEAT_ERIKA
	jr z, .beforeBeat
	CheckEventReuseA EVENT_GOT_TM21
	jr nz, .afterBeat
	call z, CeladonGymReceiveTM21
	call DisableWaitingAfterTextDisplay
	jr .done
.afterBeat
	ld hl, .PostBattleAdviceText
	call PrintText
	jr .done
.beforeBeat
	ld hl, .PreBattleText
	call PrintText
	ld hl, wStatusFlags3
	set BIT_TALKED_TO_TRAINER, [hl]
	set BIT_PRINT_END_BATTLE_TEXT, [hl]
	ld hl, .ReceivedRainbowBadgeText
	ld de, .ReceivedRainbowBadgeText
	call SaveEndBattleTextPointers
	ldh a, [hSpriteIndex]
	ld [wSpriteIndex], a
	call EngageMapTrainer
	call InitBattleEnemyParameters
	ld a, $4
	ld [wGymLeaderNo], a
	ld a, SCRIPT_CELADONGYM_ERIKA_POST_BATTLE
	ld [wCeladonGymCurScript], a
	ld [wCurMapScript], a
.done
	jp TextScriptEnd

.PreBattleText:
	text_far _CeladonGymErikaPreBattleText
	text_end

.ReceivedRainbowBadgeText:
	text_far _CeladonGymErikaReceivedRainbowBadgeText
	text_end

.PostBattleAdviceText:
	text_far _CeladonGymErikaPostBattleAdviceText
	text_end

CeladonGymRainbowBadgeInfoText:
	text_far _CeladonGymRainbowBadgeInfoText
	text_end

CeladonGymReceivedTM21Text:
	text "<PLAYER>从管理员"
	line "那里得到了@"
	text_ram wStringBuffer
	text "！@"
	sound_get_item_1
	text_start
	para "招式学习器２１是"
	line "“超级吸取”。"
	para "这个优秀的招式能把"
	line "向对方造成的伤害中的一半"
	cont "转化为#的营养。"
	done
	text_end

CeladonGymTM21NoRoomText:
	text_far _CeladonGymTM21NoRoomText
	text_end

CeladonGymCooltrainerF1Text:
	text_asm
	ld hl, CeladonGym_TrainerHeader0
	call TalkToTrainer
	jp TextScriptEnd

CeladonGymCooltrainerF1BattleText:
	text "喂，男生！"
	para "这里只允许"
	line "女生进来呢！"
	done

CeladonGymCooltrainerF1EndBattleText:
	text "你可真粗鲁。"
	prompt

CeladonGymCooltrainerF1AfterBattleText:
	text "呸！"
	line "真希望莉佳能替我"
	cont "好好教训教训你。"
	done

CeladonGymBeauty1Text:
	text_asm
	ld hl, CeladonGym_TrainerHeader1
	call TalkToTrainer
	jp TextScriptEnd

CeladonGymBeauty1BattleText:
	text "哎呀！这里只有女孩，"
	line "我正好觉得有些无聊呢！"
	done

CeladonGymBeauty1EndBattleText:
	text "我讨厌你。"
	prompt

CeladonGymBeauty1AfterBattleText:
	text "草属性不止是对"
	line "水属性有优势哦。"
	para "在我们面前，地面属性和"
	line "岩石属性也只有挨打的份！"
	done

CeladonGymCooltrainerF2Text:
	text_asm
	ld hl, CeladonGym_TrainerHeader2
	call TalkToTrainer
	jp TextScriptEnd

CeladonGymCooltrainerF2BattleText:
	text "嗯？你是不是刚才"
	line "在偷窥这里的男生……？"
	done

CeladonGymCooltrainerF2EndBattleText:
	text "头晕目眩。"
	prompt

CeladonGymCooltrainerF2AfterBattleText:
	text "你"
	line "真的没有偷窥吗？"
	cont "我们最近抓到很多哦。"
	done

CeladonGymBeauty2Text:
	text_asm
	ld hl, CeladonGym_TrainerHeader3
	call TalkToTrainer
	jp TextScriptEnd

CeladonGymBeauty2BattleText:
	text "那个……快看！"
	line "这是我的#！"
	para "草属性#很好的，"
	line "它们很容易培育的。"
	done

CeladonGymBeauty2EndBattleText:
	text "不要啊！"
	prompt

CeladonGymBeauty2AfterBattleText:
	text "我们道馆使用的#"
	line "全部都是草属性的！"
	para "因为这里除了是"
	line "#道馆，"
	cont "还兼做插花教室。"
	done

CeladonGymCooltrainerF3Text:
	text_asm
	ld hl, CeladonGym_TrainerHeader4
	call TalkToTrainer
	jp TextScriptEnd

CeladonGymCooltrainerF3BattleText:
	text "喂！我们讨厌"
	line "虫#或火#！"
	cont "别把它们带到这里来！"
	done

CeladonGymCooltrainerF3EndBattleText:
	text "啊！你这家伙！"
	prompt

CeladonGymCooltrainerF3AfterBattleText:
	text "你听好了！我们的馆主莉佳"
	line "虽然是一名淑女，"
	cont "但也是这里远近闻名的"
	cont "训练家！"
	done

CeladonGymBeauty3Text:
	text_asm
	ld hl, CeladonGym_TrainerHeader5
	call TalkToTrainer
	jp TextScriptEnd

CeladonGymBeauty3BattleText:
	text "你的兴趣是……？"
	line "……对了！"
	cont "让我们玩会#对战吧！"
	done

CeladonGymBeauty3EndBattleText:
	text "你真是本领高强。"
	prompt

CeladonGymBeauty3AfterBattleText:
	text "我下周就要去相亲了。"
	line "如果到时候被邀请进行"
	cont "#对战的话，"
	cont "我可一定得保持风度才行。"
	done

CeladonGymCooltrainerF4Text:
	text_asm
	ld hl, CeladonGym_TrainerHeader6
	call TalkToTrainer
	jp TextScriptEnd

CeladonGymCooltrainerF4BattleText:
	text "欢迎光临玉虹道馆！"
	para "别因为这里全都是女生"
	line "就放松警惕了哦！"
	done

CeladonGymCooltrainerF4EndBattleText:
	text "你可真厉害啊！"
	prompt

CeladonGymCooltrainerF4AfterBattleText:
	text "今天我没带"
	line "厉害的#……"
	para "所以下次再较量时，"
	line "我是不会输给你的。"
	done
