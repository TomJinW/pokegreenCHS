SECTION "Sprite Buffers", SRAM

sSpriteBuffer0:: ds SPRITEBUFFERSIZE
sSpriteBuffer1:: ds SPRITEBUFFERSIZE
sSpriteBuffer2:: ds SPRITEBUFFERSIZE

	ds $100

sHallOfFame:: ds HOF_TEAM * HOF_TEAM_CAPACITY

; CHS: the DFS state, in the space the Japanese layout leaves unused after the
; Hall of Fame (as in pokeredCHS). sDFSUsed and sDFSCache start at $xx00, the
; cache on an even page: entries are found by the low byte (Find8FontCacheEng).
	ds 8
sDFSFreeEng:: db ; entry with one free single-byte half, or $ff
sDFSRaw4Font:: ds 6 ; a 4x12 glyph strip
sDFSCombineAddr:: dw ; tilemap address where the next hanzi can share a tile
	ds 7
sDFS8Font:: ds 2 * TILE_SIZE ; the 8x16 cell being built
; CHS: the screen under a two-option menu (DisplayTwoOptionMenu): its box
; is at most 8 x 7 tiles with the border (TwoOptionMenuStrings, plus the row
; a menu without a blank line gets)
sTwoOptionMenuTiles:: ds 8 * 7
	ds $70 - 8 * 7 ; up to $b900
sDFSUsed:: ; one byte per cache entry; bit 0: on screen
	ds DFS_CACHE_NUM
	ds $100 - DFS_CACHE_NUM
sDFSCache:: ; per cache entry, the two codes it holds
	ds DFS_CACHE_NUM * DFS_CACHE_SIZE
	ds $100 - DFS_CACHE_NUM * DFS_CACHE_SIZE
; sDFSCache as it was when the screen was saved to wTileMapBackup and
; wTileMapBackup2 (DFSSaveScreenCache)
sDFSCacheBackup1:: ds DFS_CACHE_NUM * DFS_CACHE_SIZE
sDFSCacheBackup2:: ds DFS_CACHE_NUM * DFS_CACHE_SIZE

	assert LOW(sDFSCache) == 0 && HIGH(sDFSCache) % 2 == 0, "sDFSCache must start on an even page"
	assert LOW(sDFSUsed) == 0, "sDFSUsed must start at $xx00"


SECTION "Save Data", SRAM

	ds $598

sGameData::
sPlayerName::  ds NAME_LENGTH
sMainData::    ds wMainDataEnd - wMainDataStart
sSpriteData::  ds wSpriteDataEnd - wSpriteDataStart
sPartyData::   ds wPartyDataEnd - wPartyDataStart
sCurBoxData::  ds wBoxDataEnd - wBoxDataStart
sTileAnimations:: db
sGameDataEnd::
sMainDataCheckSum:: db


; The PC boxes will not fit into one SRAM bank,
; so they use multiple SECTIONs
DEF box_n = 0
MACRO boxes
	REPT \1
		DEF box_n += 1
	sBox{d:box_n}:: ds wBoxDataEnd - wBoxDataStart
	ENDR
ENDM

SECTION "Saved Boxes 1", SRAM

; sBox1 - sBox4
	boxes 4
sBank2AllBoxesChecksum:: db

SECTION "Saved Boxes 2", SRAM

; sBox5 - sBox8
	boxes 4
sBank3AllBoxesChecksum:: db

; All 8 boxes fit within 2 SRAM banks
	ASSERT box_n == NUM_BOXES, \
		"boxes: Expected {d:NUM_BOXES} total boxes, got {d:box_n}"

ENDSECTION
