; CHS: code and data of the Chinese localization that live outside the original banks

SECTION "DFS Home", ROM0
INCLUDE "home/dfs.asm"

INCLUDE "engine/dfs/dfs.asm"
INCLUDE "engine/dfs/moves_string.asm"
INCLUDE "engine/dfs/staticize.asm"
INCLUDE "gfx/chs_font.asm"

INCLUDE "data/pokemon/names_chs.asm"

; CHS: moved out of the full ROM0 to make room (read by GetMapHeaderPointer)
SECTION "Map Header Pointers", ROMX
INCLUDE "data/maps/map_header_pointers.asm"

; CHS: moved out of the full bank 1 (read through BANK(ItemNames))
SECTION "Item Names", ROMX
INCLUDE "data/items/names.asm"
INCLUDE "data/text/unused_names.asm"

; CHS: the Pokédex texts, too long for the Pokédex bank
SECTION "Pokedex Text", ROMX
PlaceDexText::
; de = the text (in this section)
	push de
	callfar DFSStaticizeDexData ; CHS: the three lines can need the whole DFS cache
	pop de
	hlcoord 1, 11
	jp PlaceString

INCLUDE "data/pokemon/dex_text.asm"

SECTION "Link Overseas", ROMX

INCLUDE "engine/link/link_overseas.asm"

SECTION "Japanese Save", ROMX

INCLUDE "engine/menus/japanese_save.asm"


; The last byte of bank $3F: the ROM is 1 MB (64 banks).
SECTION "ROM Size", ROMX[$7FFF], BANK[$3F]
	db $ff
