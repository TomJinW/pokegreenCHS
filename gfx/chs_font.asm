; CHS: dynamic-font (DFS) glyphs, 12x12 1bpp, 18 bytes each (format as in
; pokegoldCHS). DFS_C_<lead>_L holds second bytes $00-$7F of that lead byte,
; DFS_C_<lead>_H second bytes $80-$FF; glyph = label + (second & $7F) * 18.
; Lead bytes $01-$04, $17, $18, $1d, $1f, $20, $22, $24, $25; second bytes $01-$4A and $60-$FC,
; except $14-$16.
; Lead byte $21: second bytes $01-$4A (except $14-$16) and $60-$7E only (its $80-$FF are the
; 8x8 font CHSFont8), so DFS_C_21_H is DFS_C_21_L.
;
; Glyphs from Fusion Pixel Font 12px monospaced zh_Hans, version 2026.11.10,
; Copyright (c) 2022, TakWolf (https://takwolf.com), with glyphs from Ark Pixel
; Font; licensed under the SIL Open Font License, Version 1.1.
; License text: gfx/chs_font/OFL.txt (and gfx/chs_font/LICENSES/ for the fonts
; Fusion Pixel draws from).
;
; The PP item name glyphs (charmap tokens <PP多> etc., the last codes) are cut
; from a picture drawn with MuzaiPixel (https://github.com/DWNfonts/MuzaiPixel),
; Copyright (c) 2022-2023, DWNfonts, with Reserved Font Name MuzaiPixel;
; Copyright (c) 2014-2021, Num Kadoma; licensed under the SIL Open Font
; License, Version 1.1: gfx/chs_font/LICENSES/MuzaiPixel-LICENSE.md.

SECTION "Chinese Fonts 1", ROMX
DFS_C_01_L::
INCBIN "gfx/chs_font/ChineseFonts_01_L.bin"
DFS_C_01_H::
INCBIN "gfx/chs_font/ChineseFonts_01_H.bin"
DFS_C_02_L::
INCBIN "gfx/chs_font/ChineseFonts_02_L.bin"
DFS_C_02_H::
INCBIN "gfx/chs_font/ChineseFonts_02_H.bin"
DFS_C_03_L::
INCBIN "gfx/chs_font/ChineseFonts_03_L.bin"
DFS_C_03_H::
INCBIN "gfx/chs_font/ChineseFonts_03_H.bin"
DFS_C_04_L::
INCBIN "gfx/chs_font/ChineseFonts_04_L.bin"

SECTION "Chinese Fonts 2", ROMX
DFS_C_04_H::
INCBIN "gfx/chs_font/ChineseFonts_04_H.bin"
DFS_C_1D_L::
INCBIN "gfx/chs_font/ChineseFonts_1D_L.bin"
DFS_C_1D_H::
INCBIN "gfx/chs_font/ChineseFonts_1D_H.bin"
DFS_C_24_L::
INCBIN "gfx/chs_font/ChineseFonts_24_L.bin"
DFS_C_24_H::
INCBIN "gfx/chs_font/ChineseFonts_24_H.bin"
DFS_C_25_L::
INCBIN "gfx/chs_font/ChineseFonts_25_L.bin"
DFS_C_25_H::
INCBIN "gfx/chs_font/ChineseFonts_25_H.bin"

SECTION "Chinese Fonts 3", ROMX
DFS_C_17_L::
INCBIN "gfx/chs_font/ChineseFonts_17_L.bin"
DFS_C_17_H::
INCBIN "gfx/chs_font/ChineseFonts_17_H.bin"
DFS_C_18_L::
INCBIN "gfx/chs_font/ChineseFonts_18_L.bin"
DFS_C_18_H::
INCBIN "gfx/chs_font/ChineseFonts_18_H.bin"
DFS_C_20_L::
INCBIN "gfx/chs_font/ChineseFonts_20_L.bin"
DFS_C_20_H::
INCBIN "gfx/chs_font/ChineseFonts_20_H.bin"
DFS_C_22_L::
INCBIN "gfx/chs_font/ChineseFonts_22_L.bin"

SECTION "Chinese Fonts 4", ROMX
DFS_C_22_H::
INCBIN "gfx/chs_font/ChineseFonts_22_H.bin"
DFS_C_21_L::
DFS_C_21_H:: ; unused: $21 $80-$FF is the 8x8 font
INCBIN "gfx/chs_font/ChineseFonts_21_L.bin"

; CHS: lead byte $1F (2026-12-05); the banks above are full (layout.link)
SECTION "Chinese Fonts 5", ROMX
DFS_C_1F_L::
INCBIN "gfx/chs_font/ChineseFonts_1F_L.bin"
DFS_C_1F_H::
INCBIN "gfx/chs_font/ChineseFonts_1F_H.bin"
