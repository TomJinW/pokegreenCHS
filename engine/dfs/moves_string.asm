; CHS: the move list of the battle move menu, the forget-move menu and the
; status screen. FormatMovesString wrote the four names joined by <NEXT> into
; wMovesString, NUM_MOVES * MOVE_NAME_LENGTH (32) bytes: four Chinese names
; (up to 5 hanzi, 10 bytes each) do not fit, and no free WRAM is left for a
; bigger buffer. FormatMovesString now only counts the moves, and this places
; each name (or "ー" for an empty slot) two rows apart, as <NEXT> did.

PlaceMovesString::
; de = where the first name goes
	ld h, d
	ld l, e
	ld de, wMoves
	ld b, NUM_MOVES
.loop
	push bc
	push de
	push hl
	ld a, [de]
	and a
	ld de, .NoMove
	jr z, .place
	ld [wNamedObjectIndex], a
	call GetMoveName ; de = wNameBuffer
.place
	pop hl
	push hl
	call PlaceString
	pop hl
	ld bc, 2 * SCREEN_WIDTH
	add hl, bc
	pop de
	inc de
	pop bc
	dec b
	jr nz, .loop
	ret

.NoMove:
	db "ー@"
