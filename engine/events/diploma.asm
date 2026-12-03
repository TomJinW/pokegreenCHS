DEF CIRCLE_TILE_ID EQU $70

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
	ld c, 6 ; CHS: 6 texts (was 5)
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
	farcall DFSStaticizeDiploma ; CHS
	pop hl
	inc hl
	pop bc
	dec c
	jr nz, .placeTextLoop
	hlcoord 10, 4 ; CHS: after "玩家" (pokeredCHS; was AdjustToPlayerNameLength)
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
	call ReloadMapData ; CHS: the text took map tiles (DFSStaticizeDiploma; pokeredCHS)
	call Delay3
	jp GBPalNormal

AdjustToPlayerNameLength: ; CHS: unused (the name is at 10, 4)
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
	; CHS: pokeredCHS's layout and text
	diploma_text  5,  2, DiplomaText
	diploma_text  3,  4, DiplomaPlayer
	diploma_text 15,  4, DiplomaSama
	diploma_text  2,  6, DiplomaCongrats
	diploma_text  2, 12, DiplomaCongrats2
	diploma_text  9, 16, DiplomaGameFreak

DiplomaText:
	db CIRCLE_TILE_ID, "　　奖状　　", CIRCLE_TILE_ID, "@"

DiplomaPlayer:
	db "玩家@"

DiplomaSama:
	db "@" ; CHS (was さま)

DiplomaCongrats:
	db   "您出色地完成了"
	next "#图鉴！"
	next "为表彰您取得的@"

DiplomaCongrats2:
	db   "这一伟大功绩，"
	next "特发此状，以资鼓励！@"

DiplomaGameFreak:
	db "GAME FREAK@"
