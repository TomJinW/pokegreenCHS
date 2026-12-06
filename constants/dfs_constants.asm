; CHS: dynamic font (DFS) constants, as in pokegoldjpn (CHS branch), which
; follows pokegoldCHS (dfs/dfs.asm).

; Lead bytes of the two-byte Chinese codes: $01-$04, $17, $18, $1d, $1f, $20, $22, $24, $25
; (IsDFSLeadByte), codes the Japanese charmap leaves unused; glyphs in
; gfx/chs_font. Their second bytes are $01-$4A and $60-$FC, but never $14-$16
; or $FD-$FF.

; Fonts of the 8x8 characters: the Japanese font (single bytes), or the lead
; byte DFS_FONT8_LEAD and a second byte $80-$ff for glyph (second byte - $80)
; of CHSFont8 (gfx/chs_font/font8.png, charmap CHS8).
DEF DFS_FONT_JAPANESE EQU $00
DEF DFS_FONT8_LEAD    EQU $21

; Lead byte of a Pokémon name token (GetPokemonName): the small ぉ, which the
; Japanese keyboard does not offer, so save editors show it as a character
DEF MON_NAME_TOKEN    EQU $78

; Lead byte of a name token with a Japanese name of up to NAME_TOKEN_JP_LENGTH
; characters after it (JPNameTokens): the small ぇ, likewise not on the
; keyboard; the text engine places the Chinese name (preset player names)
DEF JP_NAME_TOKEN        EQU $77
DEF NAME_TOKEN_JP_LENGTH EQU 4 ; NAME_LENGTH - 2

; The DFS tile cache is the font tiles DFS_TILE_START to DFS_TILE_STATIC - 1,
; in pairs: an entry holds a 12x12 glyph cell of two tiles (upper and lower
; half) or two single-byte characters. Tiles from DFS_TILE_STATIC up ($ec:
; ▷▲▼, ♂, ×, ．, ／, ォ, ♀, ０-９) stay the Japanese font and can be written
; directly; characters below that must go through the DFS: $80-$eb, 54 entries.
DEF DFS_TILE_START  EQU $80
DEF DFS_TILE_STATIC EQU $ec
DEF DFS_CACHE_NUM   EQU (DFS_TILE_STATIC - DFS_TILE_START) / 2

; a code is two bytes; a cache entry holds two codes
DEF DFS_CODE_SIZE  EQU 2
DEF DFS_CACHE_SIZE EQU DFS_CODE_SIZE * 2
; value that marks a cache entry as unused
DEF DFS_MASK_CLEAR  EQU %11111111
; the lead byte without the glyph-strip bits (6-7)
DEF DFS_MASK_DOUBLE EQU %00111111

; wCHSOptions bits (saved with the game, 0 in Japanese saves)
	const_def
	const CHS_OPT_MON_NAMES_JP ; 0: Pokémon names in Japanese (GetMonName tokens of $Ch)
	const CHS_OPT_LINK_OVERSEAS ; 1: the Trade Center's other game is European/American (LinkMenu)

; wDFSFontSytle
	const_def
	const DFS_FONT_STYLE_STANDARD
	const DFS_FONT_STYLE_DEX
	const DFS_FONT_STYLE_OVERWORLD
