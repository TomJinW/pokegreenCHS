; CHS: home part of the dynamic font (DFS), as in pokegoldjpn (CHS branch,
; home/dfs.asm). The rest is in engine/dfs/.

IsDFSLeadByte::
; Return carry if a is a lead byte of the two-byte Chinese codes
; ($01-$04, $17, $18, $1d, $1f, $20, $22, $24, $25, and $21: 12x12 below second byte
; $80, the 8x8 font from $80). a is preserved.
; ($1d, $24, $25 were $14-$16, the Japanese Crystal's <PLAY_G>, <MOBILE>, <CR>.)
	assert DFS_FONT8_LEAD == $21
	cp $26
	ret nc
	cp $24 ; $24-$25
	jr nc, .yes
	cp $20
	jr c, .below_20
	cp $23
	ret z ; nc
	jr .yes ; $20-$22
.below_20
	cp $1d
	jr z, .yes
	cp $1f ; CHS: since 2026-12-05 (pokegoldjpn)
	jr z, .yes
	cp $19
	ret nc
	cp $17 ; $17-$18
	jr nc, .yes
	cp $05
	ret nc
	and a
	ret z
.yes
	scf
	ret

PlaceDFSChar::
; Print the character at wDFSCode at hl, not joined to the previous one.
	xor a
	ld [wDFSCombineCode], a
	; fallthrough

dfsUnion::
; Print the character at wDFSCode (with the 3 bytes after it) at hl.
; Returns hl after it and de on its last byte.
	homecall _dfsUnion
	ret

IncreaseDFSStack::
; PlaceString and PrintText nest; a new outermost string does not join its
; first hanzi to the last one printed.
	push af
	ld a, [wDFSStack]
	inc a
	ld [wDFSStack], a
	dec a
	jr nz, .not_bottom
	ld [wDFSCombineCode], a
.not_bottom
	pop af
	ret

DecreaseDFSStack::
	push af
	ld a, [wDFSStack]
	dec a
	ld [wDFSStack], a
	jr nz, .not_bottom
	ld [wDFSCombineCode], a
.not_bottom
	pop af
	ret

DFSFarCopyBytes::
; Copy bc bytes from a:hl to de. Unlike FarCopyData, keeps the bank in HRAM,
; not in wBuffer (the string being printed may be there).
	ldh [hROMBankTemp], a
	ldh a, [hLoadedROMBank]
	push af
	ldh a, [hROMBankTemp]
	ldh [hLoadedROMBank], a
	ld [rROMB], a
	call CopyData
	pop af
	ldh [hLoadedROMBank], a
	ld [rROMB], a
	ret

DFSGetFarByte::
; a = [a:hl]; bc, de and hl are kept
	ldh [hROMBankTemp], a
	ldh a, [hLoadedROMBank]
	push af
	ldh a, [hROMBankTemp]
	ldh [hLoadedROMBank], a
	ld [rROMB], a
	ld a, [hl]
	ldh [hROMBankTemp], a
	pop af
	ldh [hLoadedROMBank], a
	ld [rROMB], a
	ldh a, [hROMBankTemp]
	ret

PlaceDFSCodeAtDE::
; Place the character a at hl through the DFS, with the 3 bytes after de;
; returns hl after it and de on its last byte (PlaceNextChar.RegularKana).
	push hl
	ld hl, wDFSCode
rept 3
	ld [hli], a
	inc de
	ld a, [de]
endr
	ld [hl], a
	dec de
	dec de
	dec de
	pop hl
	jr dfsUnion

DFSPlaceDiacritic::
; Place the diacritic a one line above hl through the DFS (its tile is in the
; DFS cache). Preserves hl and de.
	push hl
	push de
	ld [wDFSCode], a
	ld bc, -SCREEN_WIDTH
	add hl, bc
	call PlaceDFSChar
	pop de
	pop hl
	ret

; (the rest goes in the space left after the "Home" section)
SECTION "DFS Home 2", ROM0

DFSClearCacheAndScreen::
; CHS: the trainer card starts from an empty cache (as pokeredCHS's
; DrawTrainerInfo): its badge numbers go in tiles $e8-$ef, and $e8-$eb are
; the last two cache entries, which the card's text took when earlier screens
; (e.g. the bag) had left the entries before them in use. A home routine in
; place of the caller's ClearScreen, as that bank has no room for a farcall.
	ld b, BANK(dfsClearCache)
	ld hl, dfsClearCache
	call Bankswitch
	jp ClearScreen

DFSResetKanaCache::
; The Japanese font was just loaded over the DFS tiles: the cache holds kana again.
	ld b, BANK(DFSSetKanaCache)
	ld hl, DFSSetKanaCache
	jp Bankswitch

; CHS: not used for now (home/tilemap.asm does not call these): redrawing the
; changed glyphs when a screen is restored shows them for a moment over the
; screen being left (e.g. leaving the options with B), which pokeredCHS avoids.
DFSSaveScreenCache::
; d: 0 (wTileMapBackup) or 1 (wTileMapBackup2), just saved
	ld hl, _DFSSaveScreenCache
	jr DFSScreenCache

DFSLoadScreenCache::
; d: 0 (wTileMapBackup) or 1 (wTileMapBackup2), just restored to wTileMap
	ld hl, _DFSLoadScreenCache
DFSScreenCache:
	assert BANK(_DFSSaveScreenCache) == BANK(_DFSLoadScreenCache)
	ld b, BANK(_DFSSaveScreenCache)
	jp Bankswitch

GetMapHeaderPointer::
; CHS: hl = MapHeaderPointers[wCurMap], read from the table's bank; the map's
; bank stays switched in (LoadMapHeader). MapHeaderPointers was in ROM0.
	ldh a, [hLoadedROMBank]
	push af
	ld a, BANK(MapHeaderPointers)
	ldh [hLoadedROMBank], a
	ld [rROMB], a
	ld a, [wCurMap]
	ld e, a
	ld d, 0
	ld hl, MapHeaderPointers
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	pop af
	ldh [hLoadedROMBank], a
	ld [rROMB], a
	ret
