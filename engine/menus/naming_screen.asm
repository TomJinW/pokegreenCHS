AskName:
	call SaveScreenTilesToBuffer1
	call GetPredefRegisters
	push hl
	ld a, [wIsInBattle]
	dec a
	hlcoord 0, 0 ; CHS: column 0 too, where a 5-hanzi enemy name starts (was 1, 0)
	ld b, 4
	ld c, 11 ; CHS (was 10)
	call z, ClearScreenArea ; only if in wild battle
	ld a, [wCurPartySpecies]
	ld [wNamedObjectIndex], a
	call GetMonNameForNickname ; CHS: also the nickname if none is given
	ld hl, DoYouWantToNicknameText
	call PrintText
	hlcoord 14, 7
	lb bc, 8, 15
	ld a, TWO_OPTION_MENU
	ld [wTextBoxID], a
	call DisplayTextBoxID
	pop hl
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .declinedNickname
	ld a, [wUpdateSpritesEnabled]
	push af
	xor a
	ld [wUpdateSpritesEnabled], a
	push hl
	ld a, NAME_MON_SCREEN
	ld [wNamingScreenType], a
	call DisplayNamingScreen
	ld a, [wIsInBattle]
	and a
	jr nz, .inBattle
	ldh a, [hDFSPartyStaticTiles] ; CHS: the prompt used map tiles $00 up
	and a
	call nz, ReloadTilesetTilePatternsLCDOff ; ReloadMapSpriteTilePatterns turns the LCD on
	call ReloadMapSpriteTilePatterns
.inBattle
	call LoadScreenTilesFromBuffer1
	call RedrawHUDNamesAfterNaming ; CHS
	pop hl
	pop af
	ld [wUpdateSpritesEnabled], a
	ld a, [wStringBuffer]
	cp '@'
	ret nz
; CHS: an empty name: the default again, as the naming screen's prompt
; (GetMonName) replaced it in wNameBuffer with a token that follows the option
	ld a, [wCurPartySpecies]
	ld [wNamedObjectIndex], a
	call GetMonNameForNickname ; keeps hl
.declinedNickname
	ld d, h
	ld e, l
	ld hl, wNameBuffer
	ld bc, NAME_LENGTH
	jp CopyData

DoYouWantToNicknameText:
	text_far _DoYouWantToNicknameText
	text_end

DisplayNameRaterScreen::
	ld hl, wBuffer
	xor a
	ld [wUpdateSpritesEnabled], a
	ld a, NAME_MON_SCREEN
	ld [wNamingScreenType], a
	call DisplayNamingScreen
	call GBPalWhiteOutWithDelay3
	call RestoreScreenTilesAndReloadTilePatterns
	call LoadGBPal
	ld a, [wStringBuffer]
	cp '@'
	jr z, .playerCancelled
	ld hl, wPartyMonNicks
	ld bc, NAME_LENGTH
	ld a, [wWhichPokemon]
	call AddNTimes
	ld e, l
	ld d, h
	ld hl, wBuffer
	ld bc, NAME_LENGTH
	call CopyData
	and a
	ret
.playerCancelled
	scf
	ret

RedrawHUDNamesAfterNaming:
; CHS: the naming screen loaded the kana into the whole DFS cache, so the
; battle screen restored from buffer 1 shows other glyphs in the HUD names
; and the text box
	ld a, [wIsInBattle]
	and a
	ret z
	hlcoord 1, 13 ; and the old question in the text box
	lb bc, 4, 18
	call ClearScreenArea
	ld a, [wTempByteValue] ; PrintLevelCommon uses it (it is wNamedObjectIndex too)
	push af
	callfar RedrawEnemyHUDName
	ld a, [wBattleType]
	and a ; old man and Safari Zone battles have no player HUD
	jr nz, .done
	callfar RedrawPlayerHUDName
.done
	pop af
	ld [wTempByteValue], a
	ret

; CHS: the naming screen keeps tiles $80-$ff for the kana (the keyboard and the
; entry write them directly). The Chinese prompt goes to tiles $00 up
; (DFSStaticizeNamingPrompt, $00-$1b) and a name token in the entry to tiles
; $1c-$2b, the front pic's tiles ($00-$30), which are free in battle after a
; catch; outside battles they are the map's, which are loaded again
; afterwards (hDFSPartyStaticTiles)
DEF NAMINGSCREEN_ENTRY_TILES EQU $1c ; a name token in the entry (NamingScreen_OriginalName)
DEF NAMINGSCREEN_KANA_LABELS EQU $2c ; 平 假 名 片 原, the last one $30
DEF NAMINGSCREEN_ORIGINAL_X EQU 7 ; the cursor column of 原名 on the bottom row

DisplayNamingScreen:
	push hl
	ld hl, wStatusFlags5
	set BIT_NO_TEXT_DELAY, [hl]
	call GBPalWhiteOutWithDelay3
	call ClearScreen
	call UpdateSprites
	ld b, SET_PAL_GENERIC
	call RunPaletteCommand
	call LoadHpBarAndStatusTilePatterns
	farcall LoadMonPartySpriteGfx
	hlcoord 0, 4
	ld b, 11
	ld c, 18
	call TextBoxBorder
	call PrintNamingText
	callfar DFSStaticizeNamingPrompt ; CHS: the prompt leaves the DFS cache for tiles $00 up
	call LoadFontTilePatterns ; CHS: $80-$ff are the kana again, as the keyboard writes them directly
	call LoadEDTile ; CHS: after the font, whose tile $f0 is ₽ (was before it)
	ld de, NamingScreenKanaLabels ; CHS: 平 假 名 片 原 (pokegoldjpn)
	ld hl, vChars2 tile NAMINGSCREEN_KANA_LABELS
	lb bc, BANK(NamingScreenKanaLabels), 5
	call CopyVideoDataDouble
	ld a, 3
	ld [wTopMenuItemY], a
	ld a, 1
	ld [wTopMenuItemX], a
	ld [wLastMenuItem], a
	ld [wCurrentMenuItem], a
	ld a, $ff
	ld [wMenuWatchedKeys], a
	ld a, 8
	ld [wMaxMenuItem], a
	ld a, '@'
	ld [wStringBuffer], a
	xor a
	ld hl, wNamingScreenSubmitName
	ld [hli], a
	ld [hli], a
	ld [wAnimCounter], a
.selectReturnPoint
	call PrintAlphabet
	call GBPalNormal
.ABStartReturnPoint
	ld a, [wNamingScreenSubmitName]
	and a
	jr nz, .submitNickname
	call PrintNicknameAndUnderscores
.dPadReturnPoint
	call PlaceMenuCursor
.inputLoop
	ld a, [wCurrentMenuItem]
	push af
	farcall AnimatePartyMon_ForceSpeed1
	pop af
	ld [wCurrentMenuItem], a
	call JoypadLowSensitivity
	ldh a, [hJoyPressed]
	and a
	jr z, .inputLoop
	ld hl, .namingScreenButtonFunctions
.checkForPressedButton
	sla a
	jr c, .foundPressedButton
	inc hl
	inc hl
	inc hl
	inc hl
	jr .checkForPressedButton
.foundPressedButton
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [hli]
	ld h, [hl]
	ld l, a
	push de
	jp hl

.submitNickname
	pop de
	ld hl, wStringBuffer
	ld bc, NAME_LENGTH
	call CopyData
	call GBPalWhiteOutWithDelay3
	call ClearScreen
	call ClearSprites
	call RunDefaultPaletteCommand
	call GBPalNormal
	xor a
	ld [wAnimCounter], a
	ld hl, wStatusFlags5
	res BIT_NO_TEXT_DELAY, [hl]
	ld a, [wIsInBattle]
	and a
	jp z, LoadTextBoxTilePatterns
	jpfar LoadHudTilePatterns

.namingScreenButtonFunctions
	dw .dPadReturnPoint
	dw .pressedDown
	dw .dPadReturnPoint
	dw .pressedUp
	dw .dPadReturnPoint
	dw .pressedLeft
	dw .dPadReturnPoint
	dw .pressedRight
	dw .ABStartReturnPoint
	dw .pressedStart
	dw .selectReturnPoint
	dw .pressedSelect
	dw .ABStartReturnPoint
	dw .pressedB
	dw .ABStartReturnPoint
	dw .pressedA

.pressedA_changedCase
	pop de
	ld de, .selectReturnPoint
	push de
.pressedSelect
	ld a, [wAlphabetCase]
	xor $1
	ld [wAlphabetCase], a
	ret

.pressedStart
	ld a, 1
	ld [wNamingScreenSubmitName], a
	ret

.pressedA
	ld a, [wCurrentMenuItem]
	cp 6 ; "ED" row
	jr nz, .didNotPressED
	ld a, [wTopMenuItemX]
	cp $11 ; "ED" column
	jr z, .pressedStart
.didNotPressED
	ld a, [wCurrentMenuItem]
	cp $7 ; case switch row
	jr nz, .didNotPressCaseSwitch
	ld a, [wTopMenuItemX]
	cp $1 ; case switch column
	jr z, .pressedA_changedCase
	cp NAMINGSCREEN_ORIGINAL_X ; CHS: 原名
	jp z, NamingScreen_OriginalName
.didNotPressCaseSwitch
	ld hl, wMenuCursorLocation
	ld a, [hli]
	ld h, [hl]
	ld l, a
	inc hl
	ld a, [hl]
	ld [wNamingScreenLetter], a
	call CalcStringLength
	ld a, [wNamingScreenLetter]
	cp '゛'
	ld de, Dakutens
	jr z, .dakutensAndHandakutens
	cp '゜'
	ld de, Handakutens
	jr z, .dakutensAndHandakutens
	ld a, [wNamingScreenNameLength]
	cp NAME_LENGTH - 1
	jr c, .addLetter
	ret

.dakutensAndHandakutens
	push hl
	call DakutensAndHandakutens
	pop hl
	ret nc
	dec hl
.addLetter
	ld a, [wNamingScreenLetter]
	ld [hli], a
	ld [hl], '@'
	ld a, SFX_PRESS_AB
	call PlaySound
	ret
.pressedB
	ld a, [wNamingScreenNameLength]
	and a
	ret z
	ld a, [wStringBuffer]
	cp MON_NAME_TOKEN ; CHS: a name token goes as a whole
	jp z, NamingScreen_ClearTokenEntry
	call CalcStringLength
	dec hl
	ld [hl], '@'
	ret
.pressedRight
	ld a, [wCurrentMenuItem]
	cp $7
	jr z, .bottomRowLeftRight ; CHS (was ret z: can't scroll right on bottom row)
	ld a, [wTopMenuItemX]
	cp $11 ; max
	jp z, .wrapToFirstColumn
	inc a
	inc a
	jr .done
.wrapToFirstColumn
	ld a, $1
	jr .done
.pressedLeft
	ld a, [wCurrentMenuItem]
	cp $7
	jr z, .bottomRowLeftRight ; CHS (was ret z: can't scroll left on bottom row)
	ld a, [wTopMenuItemX]
	dec a
	jp z, .wrapToLastColumn
	dec a
	jr .done
.wrapToLastColumn
	ld a, $11 ; max
	jr .done
.bottomRowLeftRight
; CHS: on the bottom row, nicknames have 原名 beside the case switch
	ld a, [wNamingScreenType]
	cp NAME_MON_SCREEN
	ret nz
	ld a, [wTopMenuItemX]
	xor 1 ^ NAMINGSCREEN_ORIGINAL_X
	jr .done
.pressedUp
	ld a, [wCurrentMenuItem]
	dec a
	ld [wCurrentMenuItem], a
	and a
	ret nz
	ld a, $7 ; wrap to bottom row
	ld [wCurrentMenuItem], a
	ld a, $1 ; force left column
	jr .done
.pressedDown
	ld a, [wCurrentMenuItem]
	inc a
	ld [wCurrentMenuItem], a
	cp $8
	jr nz, .wrapToTopRow
	ld a, $1
	ld [wCurrentMenuItem], a
	jr .done
.wrapToTopRow
	cp $7
	ret nz
	ld a, $1
.done
	ld [wTopMenuItemX], a
	jp EraseMenuCursor

LoadEDTile:
	ld de, ED_Tile
	ld hl, vFont tile $70
; CHS: BANK(ED_Tile) (was BANK("Home"), which only works where writing $0 to
; rROMB selects bank 1: MBC1 and MBC3, not an MBC5 cartridge)
	lb bc, BANK(ED_Tile), (ED_TileEnd - ED_Tile) / TILE_1BPP_SIZE
	jp CopyVideoDataDouble

ED_Tile:
	INCBIN "gfx/font/ED.1bpp"
ED_TileEnd:

PrintAlphabet:
	xor a
	ldh [hAutoBGTransferEnabled], a
	ld a, [wAlphabetCase]
	and a
	ld de, HiraganaCharacters
	jr nz, .lowercase
	ld de, KatakanaCharacters
.lowercase
	hlcoord 2, 5
	lb bc, 6, 9 ; 6 rows, 9 columns
.outerLoop
	push bc
.innerLoop
	ld a, [de]
	ld [hli], a
	inc hl
	inc de
	dec c
	jr nz, .innerLoop
	ld bc, SCREEN_WIDTH + 2
	add hl, bc
	pop bc
	dec b
	jr nz, .outerLoop
; CHS: "平假名" or "片假名" (the other keyboard) in tiles from pokegoldjpn
; (was かな or カナ, then にゅうりょく at 5, 17)
	ld a, [wAlphabetCase]
	and a
	ld a, NAMINGSCREEN_KANA_LABELS + 3 ; 片 (on the hiragana keyboard)
	jr nz, .label
	ld a, NAMINGSCREEN_KANA_LABELS ; 平
.label
	ld [hli], a
	ld a, NAMINGSCREEN_KANA_LABELS + 1 ; 假
	ld [hli], a
	inc a ; 名
	ld [hl], a
	ld a, [wNamingScreenType]
	cp NAME_MON_SCREEN
	jr nz, .noOriginalName
	hlcoord NAMINGSCREEN_ORIGINAL_X + 1, 17 ; CHS: 原名
	ld [hl], NAMINGSCREEN_KANA_LABELS + 4 ; 原
	inc hl
	ld [hl], NAMINGSCREEN_KANA_LABELS + 2 ; 名
.noOriginalName
	ld a, $1
	ldh [hAutoBGTransferEnabled], a
	jp Delay3

INCLUDE "data/text/kana.asm"

NamingScreenKanaLabels: ; CHS: 平 假 名 片
INCBIN "gfx/naming_screen/kana_labels.1bpp"

PrintNicknameAndUnderscores:
	call CalcStringLength
	ld a, c
	ld [wNamingScreenNameLength], a
	ld a, [wStringBuffer]
	cp MON_NAME_TOKEN ; CHS: drawn once (NamingScreen_OriginalName): the DFS
	jr z, .full       ; cache holds the keyboard's kana
	hlcoord 13, 1
	lb bc, 2, 5
	call ClearScreenArea
	hlcoord 13, 2
	ld de, wStringBuffer
	call PlaceString
	hlcoord 13, 3
	ld a, $76 ; underscore tile id
	ld b, NAME_LENGTH - 1
.placeUnderscoreLoop
	ld [hli], a
	dec b
	jr nz, .placeUnderscoreLoop
	ld a, [wNamingScreenNameLength]
	cp NAME_LENGTH - 1
	jr nz, .placeRaisedUnderscore ; jump if empty spaces remain
	; when all spaces are filled, force the cursor onto the ED tile,
	; and keep the last underscore raised
	call .full
	ld a, NAME_LENGTH - 2
	jr .placeRaisedUnderscore
.full
	call EraseMenuCursor
	ld a, $11 ; "ED" x coord
	ld [wTopMenuItemX], a
	ld a, $6 ; "ED" y coord
	ld [wCurrentMenuItem], a
	ret
.placeRaisedUnderscore
	hlcoord 13, 3
	add l
	ld l, a
	ld [hl], $77 ; raised underscore tile id
	ret

NamingScreen_OriginalName:
; CHS: 原名: the entry becomes the Pokémon's own name as a nickname
; (GetMonNameForNickname: a name token, or the Japanese name with
; CHS_OPT_MON_NAMES_JP, which is typed kana like any other entry)
	call NamingScreen_ClearTokenEntry
	ld a, [wCurPartySpecies]
	ld [wNamedObjectIndex], a
	call GetMonNameForNickname
	ld hl, wNameBuffer
	ld de, wStringBuffer
	ld bc, NAME_LENGTH
	call CopyData
	ld a, [wStringBuffer]
	cp MON_NAME_TOKEN
	ret nz
; a token shows Chinese, up to 5 hanzi (8 tiles): below the prompt's lines, over
; the underscores, then moved out of the DFS cache, which gets the kana back;
; the screen shows it only then
	xor a
	ldh [hAutoBGTransferEnabled], a
	hlcoord 12, 3
	ld de, wStringBuffer
	call PlaceString
	callfar DFSStaticizeNamingEntry
	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	ret

NamingScreen_ClearTokenEntry:
; CHS: an empty entry (a token is deleted as a whole); the next input loop
; draws the underscores again
	ld a, '@'
	ld [wStringBuffer], a
	hlcoord 12, 1
	lb bc, 3, 8
	jp ClearScreenArea

DakutensAndHandakutens:
	push de
	call CalcStringLength
	dec hl
	ld a, [hl]
	pop hl
	ld de, $2
	call IsInArray
	ret nc
	inc hl
	ld a, [hl]
	ld [wNamingScreenLetter], a
	ret

INCLUDE "data/text/dakutens.asm"

; calculates the length of the string at wStringBuffer and stores it in c
CalcStringLength:
	ld hl, wStringBuffer
	ld c, $0
.loop
	ld a, [hl]
	cp '@'
	ret z
	inc hl
	inc c
	jr .loop

PrintNamingText:
	hlcoord 1, 2
	ld a, [wNamingScreenType]
	ld de, YourTextString
	and a
	jr z, .notNickname
	ld de, RivalsTextString
	dec a
	jr z, .notNickname
	ld a, [wCurPartySpecies]
	ld [wMonPartySpriteSpecies], a
	push af
	farcall WriteMonPartySpriteOAMBySpecies
	pop af
	ld [wNamedObjectIndex], a
	call GetMonName
	call IncreaseDFSStack ; CHS: one DFS string, so that 的 joins the name's last hanzi: the prompt
	hlcoord 4, 1          ; stays in the 12 columns of DFSStaticizeNamingPrompt with five hanzi
	call PlaceString
	ld h, b ; CHS: 的 right after the name (was の one tile after it)
	ld l, c
	ld de, .NoText
	call PlaceString
	call DecreaseDFSStack
	hlcoord 4, 3
	ld de, NicknameTextString
	jr .placeString
.NoText:
	db "的@"
.notNickname
	call IncreaseDFSStack ; CHS: one DFS string, so that 的名字 follows 你's
	call PlaceString      ; half tile (was a half-tile gap)
	ld l, c
	ld h, b
	ld de, NameTextString
	call PlaceString
	jp DecreaseDFSStack
.placeString
	jp PlaceString

YourTextString:
	db "你@"

RivalsTextString:
	db "劲敌@"

NameTextString:
	db "的名字？@"

NicknameTextString:
	db "昵称？@"
