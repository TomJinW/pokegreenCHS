PrintStatusAilment::
	ld a, [de]
	bit PSN, a
	jr nz, .psn
	bit BRN, a
	jr nz, .brn
	bit FRZ, a
	jr nz, .frz
	bit PAR, a
	jr nz, .par
	and SLP_MASK
	ret z
	ld de, .SlpText ; CHS: hanzi are placed by PlaceString (was ld_hli_a_string)
	jr .place
.psn
	ld de, .PsnText
	jr .place
.brn
	ld de, .BrnText
	jr .place
.frz
	ld de, .FrzText
	jr .place
.par
	ld de, .ParText
.place
	call PlaceString
	ld a, 1
	and a ; nz: a status was printed
	ret

PUSHC CHS8
.SlpText: db "睡眠@"
.PsnText: db "中毒@"
.BrnText: db "灼伤@"
.FrzText: db "冰冻@"
.ParText: db "麻痹@"
POPC
