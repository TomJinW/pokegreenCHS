; CHS: charmap CHS8, the default charmap with the 128 8x8 glyphs of CHSFont8
; (gfx/chs_font/font8.png: pokeredCHS's font.png, ai_misc/font8_redchs.py) as DFS_FONT8_LEAD codes: tile n
; is $21, $80 + n. Use it with
;	pushc
;	setcharmap CHS8
;	db "濒死@"
;	popc
; Names as in pokegoldCHS; the 8x8 hanzi go by their own character, so in
; CHS8 they replace the 12x12 ones.

NEWCHARMAP CHS8, main
	charmap "A", $21, $80
	charmap "B", $21, $81
	charmap "C", $21, $82
	charmap "D", $21, $83
	charmap "E", $21, $84
	charmap "F", $21, $85
	charmap "G", $21, $86
	charmap "H", $21, $87
	charmap "I", $21, $88
	charmap "J", $21, $89
	charmap "K", $21, $8a
	charmap "L", $21, $8b
	charmap "M", $21, $8c
	charmap "N", $21, $8d
	charmap "O", $21, $8e
	charmap "P", $21, $8f
	charmap "Q", $21, $90
	charmap "R", $21, $91
	charmap "S", $21, $92
	charmap "T", $21, $93
	charmap "U", $21, $94
	charmap "V", $21, $95
	charmap "W", $21, $96
	charmap "X", $21, $97
	charmap "Y", $21, $98
	charmap "Z", $21, $99
	charmap "(", $21, $9a
	charmap ")", $21, $9b
	charmap ":", $21, $9c
	charmap ";", $21, $9d
	charmap "[", $21, $9e
	charmap "]", $21, $9f
	charmap "a", $21, $a0
	charmap "b", $21, $a1
	charmap "c", $21, $a2
	charmap "d", $21, $a3
	charmap "e", $21, $a4
	charmap "f", $21, $a5
	charmap "g", $21, $a6
	charmap "h", $21, $a7
	charmap "i", $21, $a8
	charmap "j", $21, $a9
	charmap "k", $21, $aa
	charmap "l", $21, $ab
	charmap "m", $21, $ac
	charmap "n", $21, $ad
	charmap "o", $21, $ae
	charmap "p", $21, $af
	charmap "q", $21, $b0
	charmap "r", $21, $b1
	charmap "s", $21, $b2
	charmap "t", $21, $b3
	charmap "u", $21, $b4
	charmap "v", $21, $b5
	charmap "w", $21, $b6
	charmap "x", $21, $b7
	charmap "y", $21, $b8
	charmap "z", $21, $b9
	charmap "濒", $21, $c0
	charmap "死", $21, $c1
	charmap "睡", $21, $c2
	charmap "眠", $21, $c3
	charmap "中", $21, $c4
	charmap "毒", $21, $c5
	; CHS: were Ö/Ü/ä (unused): the small ぁ/ぃ/ぉ of the Japanese map texts, as in
	; the main charmap (their old tiles $76/$6e/$78 are reused)
	charmap "灼", $21, $c6
	charmap "伤", $21, $c7
	charmap "冰", $21, $c8
	charmap "冻", $21, $c9
	charmap "麻", $21, $ca
	charmap "痹", $21, $cb
	charmap "'d", $21, $bb
	charmap "'l", $21, $bc
	charmap "'m", $21, $e5
	charmap "'r", $21, $e4
	charmap "'s", $21, $bd
	charmap "'t", $21, $be
	charmap "'v", $21, $bf
	charmap "…", $21, $cc ; CHS: the Japanese ellipsis (tile $75's glyph); also the default charmap's "…"
	charmap "'", $21, $e0
	charmap "<PK>", $21, $e1
	charmap "<MN>", $21, $e2
	charmap "-", $21, $e3
	charmap "有", $21, $d4
	charmap "?", $21, $e6
	charmap "!", $21, $e7
	charmap ".", $21, $e8
	charmap "▷", $21, $ec
	charmap "▶", $21, $ed
	charmap "▼", $21, $ee
	charmap "♂", $21, $ef
	charmap "¥", $21, $f0
	charmap "×", $21, $f1
	charmap "<DOT>", $21, $f2
	charmap "/", $21, $f3
	charmap ",", $21, $f4
	charmap "♀", $21, $f5
	charmap "0", $21, $f6
	charmap "1", $21, $f7
	charmap "2", $21, $f8
	charmap "3", $21, $f9
	charmap "4", $21, $fa
	charmap "5", $21, $fb
	charmap "6", $21, $fc
	charmap "7", $21, $fd
	charmap "8", $21, $fe
	charmap "9", $21, $ff
	charmap "零", $21, $d0
	charmap "花", $21, $d1
	charmap "钱", $21, $d2
	charmap "代", $21, $ce
	charmap "币", $21, $cf
	charmap "子", $21, $cd
	charmap "◀", $21, $eb
