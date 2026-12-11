; CHS: a save holds ROM addresses of the map it was made on, which Continue uses
; as they are (LoadMapHeader returns early for BIT_NO_PREVIOUS_MAP). They differ
; in every version, so take them from this ROM: a save from the Japanese game or
; from an older build can then continue where it is. Nothing else is touched (no
; objects, warps or position); a save made by this very ROM does not change.
; wTrainerHeaderPtr and the Pikachu animation pointers are always set before use.

RefreshSavedMapPointers:
	ld a, [wCurMap]
	ld c, a
	ld b, 0
	ld hl, MapHeaderBanks
	add hl, bc
	ld de, hMapROMBank
	ld bc, 1
	ld a, BANK(MapHeaderBanks)
	call FarCopyData

; the blocks, text and script pointers
	call GetMapHeaderPointer
	ld de, wCurMapDataPtr - wCurMapHeader
	add hl, de
	ld de, wCurMapDataPtr
	ld bc, wCurMapConnections - wCurMapDataPtr
	call .Copy

; the connected maps' blocks
	inc hl
	ld a, [wCurMapConnections]
	bit NORTH_F, a
	ld de, wNorthConnectionStripSrc
	call nz, .CopyConnection
	ld a, [wCurMapConnections]
	bit SOUTH_F, a
	ld de, wSouthConnectionStripSrc
	call nz, .CopyConnection
	ld a, [wCurMapConnections]
	bit WEST_F, a
	ld de, wWestConnectionStripSrc
	call nz, .CopyConnection
	ld a, [wCurMapConnections]
	bit EAST_F, a
	ld de, wEastConnectionStripSrc
	call nz, .CopyConnection

; the tileset's bank and pointers
	ld a, [wCurMapTileset]
	res BIT_NO_PREVIOUS_MAP, a
	ld hl, Tilesets
	ld bc, 12 ; size of a tileset header
	call AddNTimes
	ld de, wTilesetBank
	ld bc, wTilesetTalkingOverTiles - wTilesetBank
	ld a, BANK(Tilesets)
	jp FarCopyData

.CopyConnection:
; Copy the strip pointer of the connection at hl to de. Return with hl at the next one.
	inc hl ; connected map
	ld bc, wNorthConnectionStripDest - wNorthConnectionStripSrc
	call .Copy
	ld bc, wSouthConnectionHeader - wNorthConnectionStripDest
	add hl, bc
	ret

.Copy:
	ldh a, [hMapROMBank]
	jp FarCopyData
