LearnMove:
	call SaveScreenTilesToBuffer1
	ld a, [wWhichPokemon]
	ld hl, wPartyMonNicks
	call GetPartyMonName
	ld hl, wNameBuffer
	ld de, wLearnMoveMonName
	ld bc, NAME_LENGTH
	call CopyData

DontAbandonLearning:
	ld hl, wPartyMon1Moves
	ld bc, PARTYMON_STRUCT_LENGTH
	ld a, [wWhichPokemon]
	call AddNTimes
	ld d, h
	ld e, l
	ld b, NUM_MOVES
.findEmptyMoveSlotLoop
	ld a, [hl]
	and a
	jr z, .next
	inc hl
	dec b
	jr nz, .findEmptyMoveSlotLoop
	push de
	call TryingToLearn
	pop de
	jp c, AbandonLearning
	push hl
	push de
	ld [wNamedObjectIndex], a
	call GetMoveName
	ld hl, OneTwoAndText
	call PrintText
	pop de
	pop hl
.next
	ld a, [wMoveNum]
	ld [hl], a
	ld bc, MON_PP - MON_MOVES
	add hl, bc
	push hl
	push de
	dec a
	ld hl, Moves
	ld bc, MOVE_LENGTH
	call AddNTimes
	ld de, wBuffer
	ld a, BANK(Moves)
	call FarCopyData
	ld a, [wBuffer + MOVE_PP]
	pop de
	pop hl
	ld [hl], a
	ld a, [wIsInBattle]
	and a
	jp z, PrintLearnedMove
	ld a, [wWhichPokemon]
	ld b, a
	ld a, [wPlayerMonNumber]
	cp b
	jp nz, PrintLearnedMove
	ld h, d
	ld l, e
	ld de, wBattleMonMoves
	ld bc, NUM_MOVES
	call CopyData
	ld bc, MON_PP - MON_OTID
	add hl, bc
	ld de, wBattleMonPP
	ld bc, NUM_MOVES
	call CopyData
	jp PrintLearnedMove

AbandonLearning:
	ld hl, AbandonLearningText
	call PrintText
	hlcoord 14, 7
	lb bc, 8, 15
	ld a, TWO_OPTION_MENU
	ld [wTextBoxID], a
	call DisplayTextBoxID ; yes/no menu
	ld a, [wCurrentMenuItem]
	and a
	jp nz, DontAbandonLearning
	ld hl, DidNotLearnText
	call PrintText
	ld b, 0
	ret

PrintLearnedMove:
	ld hl, LearnedMove1Text
	call PrintText
	ld b, 1
	ret

TryingToLearn:
	push hl
	ld hl, TryingToLearnText
	call PrintText
	hlcoord 14, 7
	lb bc, 8, 15
	ld a, TWO_OPTION_MENU
	ld [wTextBoxID], a
	call DisplayTextBoxID ; yes/no menu
	pop hl
	ld a, [wCurrentMenuItem]
	rra
	ret c
	ld bc, -NUM_MOVES
	add hl, bc
	push hl
	ld de, wMoves
	ld bc, NUM_MOVES
	call CopyData
	callfar FormatMovesString
	pop hl
.loop
	push hl
	ld hl, WhichMoveToForgetText
	call PrintText
	hlcoord 9, 8 ; CHS: one tile wider to the left for 5-hanzi names (was 10, 8)
	ld b, 8
	ld c, 9 ; CHS (was 8)
	call TextBoxBorder
	hlcoord 11, 10 ; CHS (was 12, 10)
	ld d, h ; CHS: PlaceMovesString places each name (de = where)
	ld e, l
	callfar PlaceMovesString
	ld hl, wTopMenuItemY
	ld a, 10
	ld [hli], a ; wTopMenuItemY
	ld a, 10 ; CHS (was 11)
	ld [hli], a ; wTopMenuItemX
	xor a
	ld [hli], a ; wCurrentMenuItem
	inc hl
	ld a, [wNumMovesMinusOne]
	ld [hli], a ; wMaxMenuItem
	ld a, PAD_A | PAD_B
	ld [hli], a ; wMenuWatchedKeys
	ld [hl], 0 ; wLastMenuItem
	call HandleMenuInput
	push af
	call LearnMove_RestoreScreen ; CHS (was LoadScreenTilesFromBuffer1)
	pop af
	pop hl
	bit B_PAD_B, a
	jr nz, .cancel
	push hl
	ld a, [wCurrentMenuItem]
	ld c, a
	ld b, 0
	add hl, bc
	ld a, [hl]
	push af
	push bc
	call IsMoveHM
	pop bc
	pop de
	ld a, d
	jr c, .hm
	pop hl
	add hl, bc
	and a
	ret
.hm
	ld hl, HMCantDeleteText
	call PrintText
	pop hl
	jr .loop
.cancel
	scf
	ret

LearnMove_RestoreScreen:
; CHS: the question and the move names took DFS cache entries that the saved
; screen still shows: restore it with the BG transfer off, clear the text box's
; old text, and print the level-up stats box's labels again if it is there
	xor a
	ldh [hAutoBGTransferEnabled], a
	ld hl, wTileMapBackup
	decoord 0, 0
	ld bc, SCREEN_AREA
	call CopyData
	hlcoord 1, 13
	lb bc, 4, 18
	call ClearScreenArea
	ld a, [wTileMap + 2 * SCREEN_WIDTH + 9]
	cp '┌' ; PrintStatsBox's LEVEL_UP_STATS_BOX at 9, 2?
	jr nz, .done
	ld a, [wTileMap + 2 * SCREEN_WIDTH + 19]
	cp '┐'
	jr nz, .done
	farcall PlaceLevelUpStatsBoxLabels
.done
	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	ret

LearnedMove1Text:
	text_ram wLearnMoveMonName
	text "学会了"
	line "@"
	text_ram wStringBuffer
	text "！@"
	sound_get_item_1
	text_promptbutton
	text_end

WhichMoveToForgetText:
	text_far _WhichMoveToForgetText
	text_end

AbandonLearningText:
	text_far _AbandonLearningText
	text_end

DidNotLearnText:
	text_far _DidNotLearnText
	text_end

TryingToLearnText:
	text_far _TryingToLearnText
	text_end

OneTwoAndText:
	text "１，２……@"
	text_pause
	text_asm
	ld a, SFX_SWAP
	call PlaySoundWaitForCurrent
	ld hl, PoofForgotAndText
	ret

PoofForgotAndText:
	text "空！@"
	text_pause
	text_start
	para "@"
	text_ram wLearnMoveMonName
	text_start
	line "把@"
	text_ram wBattleMenuCurrentPP
	text "的使用方法"
	cont "忘得干干净净了！"
	para "于是……！"
	prompt

HMCantDeleteText:
	text_far _HMCantDeleteText
	text_end
