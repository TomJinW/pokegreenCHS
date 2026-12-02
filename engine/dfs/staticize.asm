; CHS: DFSStaticize (after pokeredCHS's): a screen with more Chinese than the
; DFS cache holds (54 entries) moves glyph tiles of a part that stays put out
; of the cache. Their tiles are copied to the text box tiles $60-$78 (the
; Ａ-Ｍ letters, small kana, quotes and dots of font_extra, which such a screen
; does not show; $6d, the colon of the play time, is kept) and the tilemap
; points to the copies, so the cache entries are free again (the DFS marks as
; used only the entries whose tiles are in wTileMap). The save prompt needs no
; restoring of its own (as in pokeredCHS): closing the start menu calls
; LoadTextBoxTilePatterns, and the screens it opens meanwhile do not show
; these tiles.

DEF DFS_STATIC_FIRST EQU $60
DEF DFS_STATIC_LAST  EQU $78
DEF DFS_STATIC_KEEP  EQU $6d ; ":" (PrintPlayTime)

DFSStaticize::
; Move the DFS tiles of the b x c tilemap area at hl to the text box tiles
; from a on. Returns a = the next free tile (DFS_STATIC_LAST + 1: all used,
; the rest of the area keeps its DFS tiles).
.row
	push bc
	push hl
.col
	cp DFS_STATIC_LAST + 1
	jr nc, .full
	ld d, a ; the next free tile
	ld a, [hl]
	cp DFS_TILE_STATIC
	jr nc, .next ; a font tile that is not cached
	cp DFS_TILE_START
	jr c, .next ; not a font tile
	ld [hl], d
	push bc
	push hl
	push de
	; de = vChars1 tile a (source), hl = vChars2 tile d (destination)
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, hl
	ld bc, vChars0
	add hl, bc
	push hl
	ld l, d
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, hl
	ld bc, vChars2
	add hl, bc
	pop de
	ld c, LOW(rSTAT)
	ld b, TILE_SIZE
.copy
	di
.wait
	ldh a, [c]
	and STAT_BUSY
	jr nz, .wait
	ld a, [de]
	ld [hli], a
	ei
	inc de
	dec b
	jr nz, .copy
	pop de
	pop hl
	pop bc
	ld a, d
	inc a
	cp DFS_STATIC_KEEP
	jr nz, .stored
	inc a
	jr .stored
.next
	ld a, d
.stored
	inc hl
	dec c
	jr nz, .col
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop bc
	dec b
	jr nz, .row
	ret

.full
	pop hl
	pop bc
	ret

DFSStaticizeSaveInfo::
; The save prompt (PrintSaveScreenText): the info box, the start menu around
; it, the question and the yes/no box need more than the cache. First the
; start menu rows between the info box and the text box (tile rows 10-11):
; the other halves of their cells are covered, so each tile there holds a
; whole entry (as pokeredCHS does); then 宝可梦图鉴 … 只 and 持有徽章 … 枚
; (tile rows 5-6 and 3-4) while tiles are left.
	ld a, DFS_STATIC_FIRST
	hlcoord 12, 10
	lb bc, 2, 8
	call DFSStaticize
	hlcoord 6, 5
	lb bc, 2, 13
	call DFSStaticize
	hlcoord 6, 3
	lb bc, 2, 13
	jp DFSStaticize
