Route12SuperRodHouse_Script:
	jp EnableAutoTextBoxDrawing

Route12SuperRodHouse_TextPointers:
	def_text_pointers
	dw_const Route12SuperRodHouseFishingGuruText, TEXT_ROUTE12SUPERRODHOUSE_FISHING_GURU

Route12SuperRodHouseFishingGuruText:
	text_asm
	ld a, [wStatusFlags1]
	bit BIT_GOT_SUPER_ROD, a
	jr nz, .got_item
	ld hl, .DoYouLikeToFishText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .refused
	lb bc, SUPER_ROD, 1
	call GiveItem
	jr nc, .bag_full
	ld hl, wStatusFlags1
	set BIT_GOT_SUPER_ROD, [hl]
	ld hl, .ReceivedSuperRodText
	jr .done
.bag_full
	ld hl, .NoRoomText
	jr .done
.refused
	ld hl, .ThatsDisappointingText
	jr .done
.got_item
	ld hl, .TryFishingText
.done
	call PrintText
	jp TextScriptEnd

.DoYouLikeToFishText:
	text_far _Route12SuperRodHouseFishingGuruDoYouLikeToFishText
	text_end

.ReceivedSuperRodText:
	text "是吗！"
	line "看来我和你很投缘嘛！"
	para "给你这个，"
	line "让你也来体会一下钓鱼吧！"
	para "<PLAYER>从钓鱼大叔"
	line "那里得到了@"
	text_ram wStringBuffer
	text "！@"
	sound_get_item_1
	text_start
	para "钓鱼就是"
	line "属于大人的浪漫！"
	para "无论是海还是河流！"
	line "不需要多加思考，"
	cont "用钓竿钓就完了！"
	done
	text_end

.ThatsDisappointingText:
	text_far _Route12SuperRodHouseFishingGuruThatsDisappointingText
	text_end

.TryFishingText:
	text_far _Route12SuperRodHouseFishingGuruTryFishingText
	text_end

.NoRoomText:
	text_far _Route12SuperRodHouseFishingGuruNoRoomText
	text_end
