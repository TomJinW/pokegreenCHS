DEF CIRCLE_TILE_ID EQU $70

MACRO diploma_line
; CHS: \1 at column 2 of row \2, then out of the DFS cache
	ld de, \1
	hlcoord 2, \2
	call PlaceString
	ld d, \2
	farcall DFSStaticizeDiplomaLine
ENDM

DisplayDiploma::
	call SaveScreenTilesToBuffer2
	call GBPalWhiteOutWithDelay3
	call ClearScreen
	xor a
	ld [wUpdateSpritesEnabled], a
	ld hl, wStatusFlags5
	set BIT_NO_TEXT_DELAY, [hl]
	call DisableLCD
	ld hl, CircleTile
	ld de, vChars2 tile CIRCLE_TILE_ID
	ld bc, TILE_SIZE
	ld a, BANK(CircleTile)
	call FarCopyData2
	hlcoord 0, 0
	lb bc, 16, 18
	predef Diploma_TextBoxBorder

	ld hl, DiplomaTextPointersAndCoords
	ld c, 3 ; CHS: the title and "玩家"; the rest below (was 5)
.placeTextLoop
	push bc
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [hli]
	push hl
	ld h, [hl]
	ld l, a
	call PlaceString
	pop hl
	inc hl
	pop bc
	dec c
	jr nz, .placeTextLoop
; CHS: the diploma has more hanzi than the DFS cache holds (54 entries): the
; title and each line of the text move to tiles $00-$5f (DFSStaticize) once
; placed, as many as fit (pokeredCHS); the rest, "GAME FREAK" and the name stay
; in the cache. These are the map's tiles: hDFSPartyStaticTiles has
; RestoreScreenTilesAndReloadTilePatterns load them again.
	ld a, 1
	ldh [hDFSPartyStaticTiles], a
	ld d, 2 ; the title
	farcall DFSStaticizeDiplomaLine
	ld d, 4 ; "玩家"
	farcall DFSStaticizeDiplomaLine
	diploma_line DiplomaCongrats1, 7
	diploma_line DiplomaCongrats2, 9
	diploma_line DiplomaCongrats3, 11
	diploma_line DiplomaCongrats4, 13
	ld de, DiplomaGameFreak
	hlcoord 8, 15 ; CHS: ending in column 17 as ゲームフリーク did (was 11, 15)
	call PlaceString
	call AdjustToPlayerNameLength
	hlcoord 14, 4
	add hl, bc
	ld de, wPlayerName
	call PlaceString
	farcall DrawPlayerCharacter

; Move the player 75 pixels right and set the priority bit so he appears
; behind the background layer.
	ld hl, wShadowOAMSprite00XCoord
	lb bc, $80, $28
.adjustPlayerGfxLoop
	ld a, [hl] ; X
	add 75
	ld [hli], a
	inc hl
	ld a, b
	ld [hli], a ; attributes
	inc hl
	dec c
	jr nz, .adjustPlayerGfxLoop

	call EnableLCD
	farcall LoadTrainerInfoTextBoxTiles
	ld b, SET_PAL_GENERIC
	call RunPaletteCommand
	call Delay3
	call GBPalNormal
	ld a, $90
	ldh [rOBP0], a
	call WaitForTextScrollButtonPress
	ld hl, wStatusFlags5
	res BIT_NO_TEXT_DELAY, [hl]
	call GBPalWhiteOutWithDelay3
	call RestoreScreenTilesAndReloadTilePatterns
	call Delay3
	jp GBPalNormal

AdjustToPlayerNameLength:
; Calculate the position of the player's name,
; so that it ends one space before "Sama" text.
	ld hl, wPlayerName
	lb bc, HIGH(-1), 0
.loop
	ld a, [hli]
	cp '@'
	ret z
	dec c
	jr .loop

MACRO diploma_text
	dw \3
	dwcoord \1, \2
ENDM

DiplomaTextPointersAndCoords:
	; x, y, text
	diploma_text  6,  2, DiplomaText
	diploma_text  3,  4, DiplomaPlayer
	diploma_text 15,  4, DiplomaSama
	; CHS: DiplomaCongrats1-4 and DiplomaGameFreak are placed by DisplayDiploma

DiplomaText:
	db CIRCLE_TILE_ID, "　　奖状　　", CIRCLE_TILE_ID, "@"

DiplomaPlayer:
	db "玩家@"

DiplomaSama:
	db "@" ; CHS (was さま)

DiplomaCongrats1: ; CHS: one string per line (DFSStaticize after each)
	db "您出色地完成了@"
DiplomaCongrats2:
	db "#图鉴！@"
DiplomaCongrats3:
	db "为表彰您的伟大功绩，@"
DiplomaCongrats4:
	db "特发此状，以资鼓励！@"

DiplomaGameFreak:
	db "GAME FREAK@"
