; CHS: copied from pokegoldjpn (CHS branch, constants/charmap.asm) by ai_misc/port_charmap_chs.py:
; Latin letters and half-width punctuation as CHSFont8 codes, in the main charmap.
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
	charmap "'d", $21, $d0
	charmap "'l", $21, $d1
	charmap "'m", $21, $d2
	charmap "'r", $21, $d3
	charmap "'s", $21, $d4
	charmap "'t", $21, $d5
	charmap "'v", $21, $d6
	charmap "'", $21, $e0
	charmap "!", $21, $e7
	charmap ",", $21, $f4
	; charmap ":", $01, $0b ; as "：" ; CHS: charmap.asm maps it
	charmap " ", $7f ; ASCII space, as in pokegoldjpn (constants/charmap.asm)
	charmap "…", $21, $df ; as in pokegoldjpn: CHSFont8's ellipsis (tile $75's glyph)
	charmap "¥", $f0 ; CHS: tile $f0 of the Japanese font is ¥ (was 円), as in the English games
	charmap "0", $f6 ; as "０" (pokeredCHS texts)
	charmap "1", $f7 ; as "１" (pokeredCHS texts)
	charmap "2", $f8 ; as "２" (pokeredCHS texts)
	charmap "3", $f9 ; as "３" (pokeredCHS texts)
	charmap "4", $fa ; as "４" (pokeredCHS texts)
	charmap "5", $fb ; as "５" (pokeredCHS texts)
	charmap "6", $fc ; as "６" (pokeredCHS texts)
	charmap "7", $fd ; as "７" (pokeredCHS texts)
	charmap "8", $fe ; as "８" (pokeredCHS texts)
	charmap "9", $ff ; as "９" (pokeredCHS texts)
	charmap ".", $f2 ; as "．" (pokeredCHS texts)
	charmap "/", $f3 ; as "／" (pokeredCHS texts)
	charmap "%", $21, $8f, $21, $8f ; pokeredCHS's PP glyph: "PP" in CHSFont8
	charmap "Ｋ", $21, $8a ; as "K"
	charmap "Ｏ", $21, $8e ; as "O"
	charmap "Ｑ", $21, $90 ; as "Q"
