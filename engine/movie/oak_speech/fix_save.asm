; CHS: Down+Select+B on the title screen. A save holds ROM addresses of the map
; it was made on (wCurMapScriptPtr and others), so loading it in another ROM can
; crash. This moves the saved position to the Hall of Fame: on Continue, every
; version of the game then flies the player to Pallet Town and loads the map
; from its own ROM (MainMenu). Same as 仅修复位置 in the web save converter.

DEF sFixSaveMain  EQUS "sMainData - wMainDataStart + "
DEF sFixSaveParty EQUS "sPartyData - wPartyDataStart + "

DoFixSaveDialogue:
	call ClearScreen
	call RunDefaultPaletteCommand
	call LoadFontTilePatterns
	call LoadTextBoxTilePatterns
	ld hl, FixSaveConfirmText
	call FixSave_NoYes
	jp z, Init
	call FixSave_Check
	jr c, .result
	and a
	jr nz, .fix
	ld hl, FixSaveNoHoFTeamText
	call FixSave_NoYes
	jp z, Init
.fix
	call FixSave
	ld hl, FixSaveSuccessText
.result
	call PrintText
.wait ; not a prompt: its arrow would cover the last hanzi of a full line
	call DelayFrame
	call JoypadLowSensitivity
	ldh a, [hJoy5]
	and PAD_A | PAD_B
	jr z, .wait
	jp Init

FixSave_NoYes:
; Print the text at hl and ask. Return z for No.
	call PrintText
	ld a, PAD_B
	ld [wJoyIgnore], a
	hlcoord 14, 7
	lb bc, 8, 15
	ld a, NO_YES_MENU
	ld [wTwoOptionMenuID], a
	ld a, TWO_OPTION_MENU
	ld [wTextBoxID], a
	call DisplayTextBoxID
	xor a
	ld [wJoyIgnore], a
	ld a, [wCurrentMenuItem]
	and a
	ret

FixSave_OpenSave:
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	ld a, BMODE_ADVANCED
	ld [rBMODE], a
	ld a, BANK("Save Data")
	ld [rRAMB], a
	ret

FixSave_Check:
; Return carry and the reason in hl if the save cannot be fixed,
; else the number of Hall of Fame teams in a.
	call FixSave_OpenSave
	call FixSave_CalcCheckSum
	ld hl, sMainDataCheckSum
	cp [hl]
	ld hl, FixSaveNoSaveText
	jr nz, .no

; The Safari Zone steps would go on counting down after the warp.
	ld a, [sFixSaveMain wEventFlags + EVENT_IN_SAFARI_ZONE / 8]
	bit EVENT_IN_SAFARI_ZONE % 8, a
	ld hl, FixSaveSafariZoneText
	jr nz, .no

; The Hall of Fame team would be empty.
	ld a, [sFixSaveParty wPartyCount]
	and a
	ld hl, FixSaveNoMonText
	jr z, .no

	ld a, [sFixSaveMain wNumHoFTeams]
	ld b, a
	and a ; no carry
	jr FixSave_CloseSave
.no
	scf
	; fallthrough
FixSave_CloseSave:
; keeps the flags, b and hl; a = b
	ld a, BMODE_SIMPLE
	ld [rBMODE], a
	ASSERT RAMG_SRAM_DISABLE == BMODE_SIMPLE
	ld [rRAMG], a
	ld a, b
	ret

FixSave:
	call FixSave_OpenSave
; stop surfing or cycling, as HandleFlyWarpOrDungeonWarp
	xor a
	ld [sFixSaveMain wWalkBikeSurfState], a
	ld hl, sFixSaveMain wStatusFlags6
	res BIT_ALWAYS_ON_BIKE, [hl]

; MainMenu only warps when there is a Hall of Fame team: record the party if
; there is none (the story goes by event flags, not by the number of teams).
	ld hl, sFixSaveMain wNumHoFTeams
	ld a, [hl]
	and a
	jr nz, .hasTeam
	inc [hl]
	call FixSave_RecordHoFTeam
.hasTeam
	ld a, HALL_OF_FAME
	ld [sFixSaveMain wCurMap], a
	call FixSave_CalcCheckSum
	ld [sMainDataCheckSum], a
	jr FixSave_CloseSave

FixSave_CalcCheckSum:
; as CalcCheckSum on the game data
	ld hl, sGameData
	ld bc, sGameDataEnd - sGameData
	ld d, 0
.loop
	ld a, [hli]
	add d
	ld d, a
	dec bc
	ld a, b
	or c
	jr nz, .loop
	ld a, d
	cpl
	ret

FixSave_RecordHoFTeam:
; Write the saved party as the first Hall of Fame team. Keeps the save's SRAM bank.
	ld hl, wHallOfFame
	ld bc, HOF_TEAM
	xor a
	call FillMemory
	ld de, wHallOfFame
	ld c, 0 ; party index
.mon
	ld a, [sFixSaveParty wPartyCount]
	cp c
	jr z, .end
	ld a, c
	cp PARTY_LENGTH
	jr z, .copy
	push bc
	ld b, 0
	ld hl, sFixSaveParty wPartySpecies
	add hl, bc
	ld a, [hl]
	ld [de], a
	inc de
	ld a, c
	ld hl, sFixSaveParty wPartyMon1Level
	ld bc, PARTYMON_STRUCT_LENGTH
	call AddNTimes
	ld a, [hl]
	ld [de], a
	inc de
	pop bc
	push bc
	ld a, c
	ld hl, sFixSaveParty wPartyMonNicks
	ld bc, NAME_LENGTH
	call AddNTimes
	ld bc, NAME_LENGTH
	call CopyData
	ld hl, HOF_MON - 2 - NAME_LENGTH
	add hl, de
	ld d, h
	ld e, l
	pop bc
	inc c
	jr .mon
.end
	ld a, c
	cp PARTY_LENGTH
	jr z, .copy
	ld a, -1
	ld [de], a
.copy
	ASSERT BANK(sHallOfFame) == 0
	xor a
	ld [rRAMB], a
	ld hl, wHallOfFame
	ld de, sHallOfFame
	ld bc, HOF_TEAM
	call CopyData
	ld a, BANK("Save Data")
	ld [rRAMB], a
	ret

FixSaveConfirmText:
	text "要修复串档死机吗？这将会"
	line "把主角传送到真新镇！"
	done

FixSaveNoHoFTeamText:
	text "当前游戏还未通关，继续"
	line "修复将会写入名人堂队伍。"

	para "游戏不会被视作通关，"
	line "但会提前出现名人堂菜单。"
	cont "确定要修复吗？"
	done

FixSaveNoSaveText:
	text "无法修复，因为"
	line "没有可以修复的存档。"
	done

FixSaveSafariZoneText:
	text "无法修复，因为"
	line "当前位于狩猎地带！"
	done

FixSaveNoMonText:
	text "无法修复，因为"
	line "当前没有宝可梦！"
	done

FixSaveSuccessText:
	text "修复成功，存档可安全打开"
	line "或是安全地迁移至其他游戏"
	done
