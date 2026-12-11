; CHS: put the Japanese ROM's addresses of the current map in the save, so that
; the Japanese game can continue from it: it uses the saved addresses as they
; are. Here Continue replaces them with this ROM's (RefreshSavedMapPointers).

DEF sJPSave EQUS "sMainData - wMainDataStart + "

WriteJapaneseMapPointers::
; Called by SaveMainData after the main data is copied and before its checksum
; is calculated, with the save's SRAM bank enabled. WRAM is not changed.
	ld a, [wCurMap]
	cp NUM_MAPS
	ret nc
	ld hl, JPMapPointers
	ld bc, 3 * 2
	call AddNTimes
	inc hl
	ld a, [hld]
	and a
	ret z ; unused map
	ld de, sJPSave wCurMapDataPtr
	ASSERT wCurMapDataPtr + 2 == wCurMapTextPtr && wCurMapTextPtr + 2 == wCurMapScriptPtr
	call CopyData

; the connected maps, if there are any
	ld hl, JPMapConnections
	ld de, 4 * 2
.findMap
	ld a, [hli]
	cp -1
	jr z, .tileset
	ld b, a
	ld a, [wCurMap]
	cp b
	jr z, .connections
	add hl, de
	jr .findMap
.connections
	ld de, sJPSave wNorthConnectionStripSrc
	ld b, 4
.connection
	ld a, [hli]
	ld c, a
	ld a, [hli]
	and a
	jr z, .next ; no connection in this direction
	inc de
	ld [de], a
	dec de
	ld a, c
	ld [de], a
.next
	ld a, e
	add wSouthConnectionHeader - wNorthConnectionHeader
	ld e, a
	jr nc, .noCarry
	inc d
.noCarry
	dec b
	jr nz, .connection

.tileset
	ld a, [wCurMapTileset]
	res BIT_NO_PREVIOUS_MAP, a
	cp NUM_TILESETS
	ret nc
	ld hl, JPTilesetPointers
	ld bc, 1 + 3 * 2
	call AddNTimes
	ld de, sJPSave wTilesetBank
	ASSERT wTilesetBank + 7 == wTilesetTalkingOverTiles
	jp CopyData

INCLUDE "data/maps/jp_save_pointers.asm"
