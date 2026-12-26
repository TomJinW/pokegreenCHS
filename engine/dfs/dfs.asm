; CHS: dynamic font (DFS), ported from pokegoldjpn (CHS branch, engine/dfs/dfs.asm),
; which follows pokegoldCHS (dfs/dfs.asm). Not ported: the unmanaged mode
; (NoManagement) and the window-stack restore, which Gen 1 does not have.
;
; Characters printed through PlaceNextChar come here (dfsUnion) with wDFSCode
; holding the character and the 3 bytes after it:
; - a byte from DFS_TILE_STATIC up, or below DFS_TILE_START and not a lead
;   byte, is a fixed font tile;
; - a byte from DFS_TILE_START to DFS_TILE_STATIC - 1 is a Japanese font
;   character drawn into the tile cache (8x8, a half of a cache entry);
; - DFS_FONT8_LEAD and a second byte $80-$ff is the 8x8 glyph
;   (second byte - $80) of CHSFont8, also a half of a cache entry;
; - a lead byte (IsDFSLeadByte) starts a 12x12 Chinese character, drawn as
;   three 4-pixel strips into 8x16 cells: the upper tile goes in the row above.
;   Two hanzi side by side share their middle cell, so they take 3 tiles.
; Cache entries are pairs of font tiles from DFS_TILE_START; sDFSCache holds
; the codes in each entry, sDFSUsed which entries are on screen.
; The lead byte's bits 6-7 select a strip: 00 left, 01 middle, 10 right.

SECTION "DFS", ROMX

dfsClearCache::
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	xor a ; BANK(sDFSCache)
	ld [rRAMB], a
	ld [wDFSCombineCode], a
	ld a, $ff
	ld [sDFSFreeEng], a
	ld hl, sDFSUsed
	ld b, DFS_CACHE_NUM
.loop1
	res 0, [hl]
	inc hl
	dec b
	jr nz, .loop1
	ld hl, sDFSCache
	ld b, DFS_CACHE_NUM
	ld de, DFS_CACHE_SIZE
	ld a, DFS_MASK_CLEAR
.loop2
	ld [hl], a
	add hl, de
	dec b
	jr nz, .loop2
	ld a, RAMG_SRAM_DISABLE
	ld [rRAMG], a
	ret

DFSSetKanaCache::
; The Japanese font has just been loaded into the cache tiles: make each entry
; hold its own two single-byte characters, in use, so that Japanese text finds
; them where screens that write font tiles directly expect them
; (pokegoldCHS: DFSSetAlphabetCache).
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	xor a ; BANK(sDFSCache)
	ld [rRAMB], a
	ld [wDFSCombineCode], a
	ld a, $ff
	ld [sDFSFreeEng], a
	ld hl, sDFSCache
	ld de, sDFSUsed
	lb bc, DFS_TILE_START, DFS_CACHE_NUM
.loop
	xor a
	ld [hli], a
	ld [hl], b
	inc hl
	inc b
	ld [hli], a
	ld [hl], b
	inc hl
	inc b
	inc a
	ld [de], a
	inc de
	dec c
	jr nz, .loop
	ld a, RAMG_SRAM_DISABLE
	ld [rRAMG], a
	ret

_dfsUnion::
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	xor a ; BANK(sDFSCache)
	ld [rRAMB], a

	push de
	push hl
	ld b, h
	ld c, l

	ld hl, wDFSCode
	ld a, [hli]
	cp DFS_TILE_STATIC
	jr nc, StaticSingleCode
	cp DFS_TILE_START
	jr nc, SingleCode
	cp DFS_FONT8_LEAD
	jr nz, .not_font8
	ld a, [hl]
	cp $80
	jp nc, Font8Code
	jr .double ; lead $21 below $80: a 12x12 glyph
.not_font8
	call IsDFSLeadByte
	jr nc, StaticSingleCode
.double
	ld a, [wDFSCombineCode]
	and a
	jr z, .not_combine
	ld a, [sDFSCombineAddr]
	cp c
	jr nz, .not_combine
	ld a, [sDFSCombineAddr + 1]
	cp b
	jp z, CombineDoubleCode
.not_combine
	inc hl
	call IsDFS12x12AtHL ; the next character
	jp c, QuadrupleCode
	jr DoubleCode

StaticSingleCode:
	pop hl
	ld [hli], a
	call PrintLetterDelay
	pop de
	xor a
	ld [wDFSCombineCode], a
	ld a, RAMG_SRAM_DISABLE
	ld [rRAMG], a
	ret

SingleCode:
	ld d, DFS_FONT_JAPANESE
	call SingleCodeMain
	pop hl
	call SingleCodeDrawMap
	call PrintLetterDelay
	pop de
	xor a
	ld [wDFSCombineCode], a
	ld a, RAMG_SRAM_DISABLE
	ld [rRAMG], a
	ret

Font8Code:
; DFS_FONT8_LEAD, then the CHSFont8 glyph
	ld a, [wDFSCode + 1]
	ld d, DFS_FONT8_LEAD
	call SingleCodeMain
	pop hl
	call SingleCodeDrawMap
	call PrintLetterDelay
	pop de
	inc de
	xor a
	ld [wDFSCombineCode], a
	ld a, RAMG_SRAM_DISABLE
	ld [rRAMG], a
	ret

DoubleCode:
; one hanzi: left+middle strips, then the right strip alone (the next hanzi
; may fill the rest of that cell, see CombineDoubleCode)
	ld hl, wDFSCode
	ld a, [hli]
	ld b, a
	ld d, a
	set 6, d
	ld c, [hl]
	ld e, c
	call DoubleCodeMain
	pop hl
	call DoubleCodeDrawMap
	call PrintLetterDelay
	push hl
	ld hl, wDFSCode
	ld a, [hli]
	ld b, a
	set 7, b
	ld c, [hl]
	ld de, $0000
	call DoubleCodeMain
	pop hl
	call DoubleCodeDrawMap
	call PrintLetterDelay
	pop de
	inc de
	ld a, [wDFSCode]
	ld [wDFSCombineCode], a
	ld a, [wDFSCode + 1]
	ld [wDFSCombineCode + 1], a
	ld a, l
	ld [sDFSCombineAddr], a
	ld a, h
	ld [sDFSCombineAddr + 1], a
	ld a, RAMG_SRAM_DISABLE
	ld [rRAMG], a
	ret

CombineDoubleCode:
; the previous hanzi's right strip + this one's left strip, then this one's
; middle+right strips
	ld hl, wDFSCombineCode
	ld a, [hli]
	ld b, a
	set 7, b
	ld c, [hl]
	ld hl, wDFSCode
	ld a, [hli]
	ld d, a
	ld e, [hl]
	call DoubleCodeMain
	pop hl
	dec hl
	call DoubleCodeDrawMap
	call PrintLetterDelay
	push hl
	ld hl, wDFSCode
	ld a, [hli]
	ld b, a
	ld d, a
	set 6, b
	set 7, d
	ld c, [hl]
	ld e, c
	call DoubleCodeMain
	pop hl
	call DoubleCodeDrawMap
	call PrintLetterDelay
	pop de
	inc de
	xor a
	ld [wDFSCombineCode], a
	ld a, RAMG_SRAM_DISABLE
	ld [rRAMG], a
	ret

QuadrupleCode:
; two hanzi in 3 cells
	ld hl, wDFSCode
	ld a, [hli]
	ld b, a
	ld d, a
	set 6, d
	ld c, [hl]
	ld e, c
	call DoubleCodeMain
	pop hl
	call DoubleCodeDrawMap
	call PrintLetterDelay
	push hl
	ld hl, wDFSCode
	ld a, [hli]
	ld b, a
	set 7, b
	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld d, a
	ld e, [hl]
	call DoubleCodeMain
	pop hl
	call DoubleCodeDrawMap
	call PrintLetterDelay
	push hl
	ld hl, wDFSCode + 2
	ld a, [hli]
	ld b, a
	ld d, a
	set 6, b
	set 7, d
	ld c, [hl]
	ld e, c
	call DoubleCodeMain
	pop hl
	call DoubleCodeDrawMap
	call PrintLetterDelay
	pop de
	inc de
	inc de
	inc de
	xor a
	ld [wDFSCombineCode], a
	ld a, RAMG_SRAM_DISABLE
	ld [rRAMG], a
	ret

SingleCodeMain:
; a: 8x8 character, d: its font (DFS_FONT_JAPANESE or DFS_FONT8_LEAD);
; returns a = cache tile offset. A single-byte cache half holds the font in
; its first byte and the character in its second.
	ld b, a
	call Find8FontCacheEng
	ret nc
	call FindFree8FontCacheEng
	jr nc, .hitfree
	call RecoverFree8FontCache
	call FindFree8FontCacheEng
.hitfree
	push af
	call Send8FontToSramEng
	pop af
	push af
	call GetVramAddr
	call SendSram8FontToVram10b
	pop af
	ret

DoubleCodeMain:
; bc, de: the strips of an 8x16 cell (de = 0: none); returns a = cache tile offset
	call Find8FontCache
	ret nc
	call FindFree8FontCache
	jr nc, .hitfree
	call RecoverFree8FontCache
	call FindFree8FontCache
.hitfree
	push af
	call Send8FontToSram
	pop af
	push af
	call GetVramAddr
	call SendSram8FontToVram20b
	pop af
	ret

Find8FontCache:
	ld hl, sDFSCache
	ld a, DFS_CACHE_NUM
.loop
	push af
	ld a, [hli]
	cp b
	jr nz, .next1
	ld a, [hli]
	cp c
	jr nz, .next2
	ld a, [hli]
	cp d
	jr nz, .next3
	ld a, [hl]
	cp e
	jr nz, .next3
	pop hl
	ld a, DFS_CACHE_NUM
	sub h
	ld l, a
	ld h, HIGH(sDFSUsed)
	set 0, [hl]
	ld a, l
	rlca
	ret
.next1
	inc hl
.next2
	inc hl
.next3
	inc hl
	pop af
	dec a
	jr nz, .loop
	scf
	ret

Find8FontCacheEng:
; b: character, d: font. Each half of an entry is checked on its own, as the
; two halves may hold characters of different fonts.
	ld hl, sDFSCache
	ld c, DFS_CACHE_NUM
.loop
	ld a, [hli]
	cp d
	jr nz, .skip_first
	ld a, [hli]
	cp b
	jr z, .target ; hl: third byte
	jr .second
.skip_first
	inc hl
.second
	ld a, [hli]
	cp d
	jr nz, .next3
	ld a, [hl]
	cp b
	jr nz, .next3
.target ; hl: third byte (first half) or fourth byte (second half)
	srl h
	assert HIGH(sDFSCache) & 1 == 0
	rr l
	push af
	srl l
	ld h, HIGH(sDFSUsed)
	set 0, [hl]
	sla l
	pop af
	ld a, 0
	adc a, l
	and a
	ret
.next3
	inc hl
	dec c
	jr nz, .loop
	scf
	ret

FindFree8FontCache:
	ld hl, sDFSUsed
	ld a, DFS_CACHE_NUM
.loop
	bit 0, [hl]
	jr nz, .notfound
	set 0, [hl]
	push hl
	xor a
	sla l
	rla
	sla l
	rla
	add HIGH(sDFSCache)
	ld h, a
	ld a, b
	ld [hli], a
	ld a, c
	ld [hli], a
	ld a, d
	ld [hli], a
	ld [hl], e
	pop hl
	ld a, l
	rlca
	ret
.notfound
	inc hl
	dec a
	jr nz, .loop
	scf
	ret

FindFree8FontCacheEng:
	ld a, [sDFSFreeEng]
	inc a
	jr z, .regular
	push af
	ld l, a
	xor a
	sla l
	rla
	add HIGH(sDFSCache)
	ld h, a
	ld a, d
	ld [hli], a
	ld [hl], b
	ld hl, sDFSFreeEng
	ld [hl], $ff
	pop af
	and a
	ret
.regular
	ld hl, sDFSUsed
	ld a, DFS_CACHE_NUM
.loop
	bit 0, [hl]
	jr nz, .notfound
	set 0, [hl]
	push hl
	xor a
	sla l
	rla
	sla l
	rla
	add HIGH(sDFSCache)
	ld h, a
	ld a, d
	ld [hli], a
	ld a, b
	ld [hli], a
	ld [hl], $ff
	pop hl
	sla l
	xor a
	ld a, l
	ld [sDFSFreeEng], a
	ret
.notfound
	inc hl
	dec a
	jr nz, .loop
	scf
	ret

RecoverFree8FontCache:
; mark as used exactly the entries whose tiles are in wTileMap
	push bc
	push de
	ld c, DFS_CACHE_NUM
	ld hl, sDFSUsed
.loop1
	res 0, [hl]
	inc hl
	dec c
	jr nz, .loop1

	ld bc, SCREEN_AREA + $100
	ld de, wTileMap
.loop2
	ld a, [de]
	bit 7, a
	jr z, .next
	cp DFS_TILE_STATIC
	jr nc, .next
	and %01111110
	rrca
	ld h, HIGH(sDFSUsed)
	ld l, a
	set 0, [hl]
.next
	inc de
	dec c
	jr nz, .loop2
	dec b
	jr nz, .loop2
	ld a, [sDFSFreeEng]
	inc a
	jr z, .alreadyfree
	srl a
	ld h, HIGH(sDFSUsed)
	ld l, a
	bit 0, [hl]
	jr nz, .alreadyfree
	ld a, $ff
	ld [sDFSFreeEng], a
.alreadyfree
	pop de
	pop bc
	ret

Send8FontToSram:
	push de
	call Send4RawFontToSRAM
	call Send4RawFontTo8FontLeft
	pop bc
	ld a, b
	or c
	jr z, .skip
	call Send4RawFontToSRAM
	call Send4RawFontTo8FontRight
.skip
	jp SetFontStyle

Send8FontToSramEng:
; b: 8x8 character, d: its font
	ld h, 0
	ld l, b
	res 7, l
rept 3
	add hl, hl
endr
	ld a, d
	and a ; DFS_FONT_JAPANESE
	ld bc, FontGraphics
	ld a, BANK(FontGraphics)
	jr z, .got_font
	ld bc, CHSFont8
	ld a, BANK(CHSFont8)
.got_font
	add hl, bc
	ld bc, TILE_1BPP_SIZE
	ld de, sDFS8Font
	call FarCopyDataDouble
	jp SetFontStyle

Send4RawFontToSRAM:
; bc: lead byte (with strip bits) and second byte; copy that 4x12 strip
	ld a, b
	push af
	and DFS_MASK_DOUBLE
	sla c
	rla
	ld b, 0
	ld d, b
	ld e, a
	ld hl, FontAB
rept 3
	add hl, de
endr
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [hl]
	ld h, b
	ld l, c
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, bc
	add hl, de
	ld d, a
	pop af
	ld c, 6
	cp $40
	jr c, .c1
	cp $80
	jr c, .c2
	add hl, bc
.c2
	add hl, bc
.c1
	ld a, d
	ld de, sDFSRaw4Font
	jp DFSFarCopyBytes

MACRO fontab
	rept _NARG
		dwb DFS_C_\1_L, BANK(DFS_C_\1_L)
		dwb DFS_C_\1_H, BANK(DFS_C_\1_H)
		shift
	endr
ENDM

IsDFS12x12AtHL::
; Return carry if [hl] starts a 12x12 character: a lead byte, but lead $21 only
; with a second byte below $80 (from $80 it is the 8x8 font). hl is preserved.
; A lead byte right before the "@" does not count: it ends the string (PlaceNextChar).
	inc hl
	ld a, [hl]
	dec hl
	cp '@'
	ret z
	ld a, [hl]
	cp DFS_FONT8_LEAD
	jp nz, IsDFSLeadByte
	inc hl
	ld a, [hl]
	dec hl
	cp $80
	ret

FontAB:
; glyphs of each lead byte: second bytes $00-$7f, then $80-$ff
; (lead bytes that are not used point to DFS_C_01)
	fontab 01, 01, 02, 03, 04, 01, 01, 01, 01, 01, 01, 01, 01, 01, 01, 01 ; $00-$0f
	fontab 01, 01, 01, 01, 01, 01, 01, 17, 18, 01, 01, 01, 01, 1D, 01, 1F ; $10-$1f
	fontab 20, 21, 22, 01, 24, 25 ; $20-$25 ($21: second bytes below $80 only)

Send4RawFontTo8FontLeft:
	ld hl, sDFS8Font
	ld de, sDFSRaw4Font
	ld b, 8
	xor a
.loop1
	ld [hli], a
	dec b
	jr nz, .loop1
	ld b, 6
.loop2
	ld a, [de]
	and $f0
	ld [hli], a
	ld [hli], a
	ld a, [de]
	swap a
	and $f0
	ld [hli], a
	ld [hli], a
	inc de
	dec b
	jr nz, .loop2
	ret

Send4RawFontTo8FontRight:
	ld hl, sDFS8Font + 8
	ld de, sDFSRaw4Font
	ld b, 6
.loop
	ld a, [de]
	swap a
	and $0f
	or [hl]
	ld [hli], a
	ld [hli], a
	ld a, [de]
	and $0f
	or [hl]
	ld [hli], a
	ld [hli], a
	inc de
	dec b
	jr nz, .loop
	ret

SetFontStyle:
	ld a, [wDFSFontSytle]
	and a ; DFS_FONT_STYLE_STANDARD
	ret z
	ld hl, sDFS8Font
	dec a ; DFS_FONT_STYLE_DEX
	jr nz, .OverworldStyle8Font
; DexStyle8Font
	ld b, 2 * TILE_SIZE
.dexloop
	ld a, [hl]
	cpl
	ld [hli], a
	dec b
	jr nz, .dexloop
	ret
.OverworldStyle8Font
	ld b, TILE_SIZE
	ld a, $ff
.owloop
	ld [hli], a
	inc hl
	dec b
	jr nz, .owloop
	ret

GetVramAddr:
; a: cache tile offset; hl = its VRAM address
	swap a
	ld e, a
	and $0f
	ld d, a
	ld a, e
	and $f0
	ld e, a
	ld hl, vFont + (DFS_TILE_START - $80) * TILE_SIZE ; vFont is tile $80
	add hl, de
	ret

SendSram8FontToVram10b:
; copy one tile from sDFS8Font to hl while the PPU is not using VRAM
	ld de, sDFS8Font
	ld c, LOW(rSTAT)
	di
rept TILE_SIZE
.loop\@
	ldh a, [c]
	and STAT_BUSY
	jr nz, .loop\@
	ld a, [de]
	ld [hli], a
	inc de
endr
	reti

SendSram8FontToVram20b:
; copy two tiles from sDFS8Font to hl while the PPU is not using VRAM
	ld de, sDFS8Font
	ld c, LOW(rSTAT)
	di
rept 2 * TILE_SIZE
.loop\@
	ldh a, [c]
	and STAT_BUSY
	jr nz, .loop\@
	ld a, [de]
	ld [hli], a
	inc de
endr
	reti

SingleCodeDrawMap:
	set 7, a
	ld [hli], a
	ret

DoubleCodeDrawMap:
	set 7, a
	ld bc, -SCREEN_WIDTH
	add hl, bc
	ld [hl], a
	inc a
	ld bc, SCREEN_WIDTH
	add hl, bc
	ld [hli], a
	ret

CHSFont8::
; 128 8x8 glyphs (pokegoldCHS gfx/font/font.png): Latin letters, 8x8 hanzi,
; symbols and digits; DFS_FONT8_LEAD codes $80-$ff (charmap CHS8)
INCBIN "gfx/chs_font/font8.1bpp"

; CHS: NOT USED FOR NOW (home/tilemap.asm does not call DFSSaveScreenCache /
; DFSLoadScreenCache): the glyphs redrawn on restoring show for a moment over
; the screen being left (e.g. leaving the options with B).
;
; The screen buffers (SaveScreenTilesToBuffer1/2,
; LoadScreenTilesFromBuffer1/2) keep tile IDs only. Glyphs drawn by the DFS
; are found by those IDs in the cache, so the cache table is saved with the
; tiles, and on restoring every entry that changed in between gets its codes
; back and is drawn again (pokegoldjpn does this per window with its window
; stack, which Gen 1 does not have).

DFSScreenCacheBackup:
; d: buffer (0 or 1); returns hl = its sDFSCacheBackup*, with SRAM bank 0 open
	ld a, RAMG_SRAM_ENABLE
	ld [rRAMG], a
	xor a ; BANK(sDFSCache)
	ld [rRAMB], a
	ld hl, sDFSCacheBackup1
	ld a, d
	and a
	ret z
	ld hl, sDFSCacheBackup2
	ret

_DFSSaveScreenCache::
	call DFSScreenCacheBackup
	ld d, h
	ld e, l
	ld hl, sDFSCache
	ld bc, DFS_CACHE_NUM * DFS_CACHE_SIZE
	call CopyData
	ld a, RAMG_SRAM_DISABLE
	ld [rRAMG], a
	ret

_DFSLoadScreenCache::
	call DFSScreenCacheBackup
	ld de, sDFSCache
	xor a
	ldh [hDFSTemp], a ; entry
.loop
	push hl
	push de
	ld b, DFS_CACHE_SIZE
.compare
	ld a, [de]
	cp [hl]
	jr nz, .changed
	inc hl
	inc de
	dec b
	jr nz, .compare
	jr .next
.changed
	pop de
	pop hl
	push hl
	push de
	ld b, DFS_CACHE_SIZE
.copy
	ld a, [hli]
	ld [de], a
	inc de
	dec b
	jr nz, .copy
	pop hl ; the entry in sDFSCache
	push hl
	call DFSRedrawEntry
.next
	pop de
	pop hl
	ld bc, DFS_CACHE_SIZE
	add hl, bc
	ld a, e
	add c
	ld e, a
	jr nc, .no_carry
	inc d
.no_carry
	ldh a, [hDFSTemp]
	inc a
	ldh [hDFSTemp], a
	cp DFS_CACHE_NUM
	jr nz, .loop
; entries not on screen any more are freed again when the cache is full
; (RecoverFree8FontCache)
	ld a, $ff
	ld [sDFSFreeEng], a
	xor a
	ld [wDFSCombineCode], a
	ld a, RAMG_SRAM_DISABLE
	ld [rRAMG], a
	ret

DFSRedrawEntry:
; Draw cache entry [hDFSTemp] again from its codes at hl, and mark it used.
	ldh a, [hDFSTemp]
	push hl
	ld h, HIGH(sDFSUsed)
	ld l, a
	set 0, [hl]
	pop hl
	ld a, [hli]
	cp DFS_MASK_CLEAR
	ret z
	ld b, a
	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld d, a
	ld e, [hl]
; two single-byte halves (font, character) or one 12x12 cell (two strips)?
	ld a, b
	and a ; DFS_FONT_JAPANESE
	jr z, .single
	cp DFS_FONT8_LEAD
	jr nz, .double
	ld a, c
	cp $80 ; lead $21 from $80 is the 8x8 font
	jr nc, .single
.double
	call Send8FontToSram
	ldh a, [hDFSTemp]
	rlca
	call GetVramAddr
	jp SendSram8FontToVram20b

.single
	push de
	ld d, b ; font
	ld b, c ; character
	call Send8FontToSramEng
	ldh a, [hDFSTemp]
	rlca
	call GetVramAddr
	call SendSram8FontToVram10b
	pop de
	ld a, d
	cp DFS_MASK_CLEAR ; no second half
	ret z
	ld b, e
	call Send8FontToSramEng
	ldh a, [hDFSTemp]
	rlca
	inc a
	call GetVramAddr
	jp SendSram8FontToVram10b
