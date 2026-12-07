; CHS: name tokens, as in pokegoldjpn (CHS branch, data/pokemon/names_chs.asm).
;
; A Pokémon name is stored as MON_NAME_TOKEN (ぉ), the national Pokédex number
; (as in pokegoldjpn, so that tokens mean the same in both games) as two bytes
; $80-$8F and $C0-$CF (high nibble first), and two reserved $80
; bytes: five bytes, a Japanese name field. The high nibble byte is $Ch when
; the name follows the CHS_OPT_MON_NAMES_JP option (GetMonName) and $8h when it
; is always the Chinese name (nicknames, GetMonNameForNickname).
; JP_NAME_TOKEN (ぇ) and a Japanese name (up to NAME_TOKEN_JP_LENGTH
; characters) show its Chinese name from JPNameTokens (preset names).
; A save keeps only these Japanese bytes, so the Japanese games read it as is.
; The low nibble byte is $9l instead of $8l for #092, #126 and #185, whose
; $8l tokens read as unwanted words in the Japanese games (GetMonName).

DEF MON_NAME_CHS_LENGTH EQU 11 ; up to 5 hanzi (10 bytes) and "@"

MACRO mon_name_chs
.mon_name_chs\@:
	db \1, "@"
	ds MON_NAME_CHS_LENGTH - (@ - .mon_name_chs\@), '@'
ENDM

SECTION "Chinese Pokemon Names", ROMX

PokemonNamesCHS::
	table_width MON_NAME_CHS_LENGTH
INCLUDE "data/pokemon/names_chs_table.asm"
	assert_table_length NUM_POKEMON + 1 ; Gen 2 species cannot come to Gen 1

_PlaceNameToken::
; de = a name token in ROM bank b (PlaceNameToken, home/text.asm), hl = where
; to place the name. Return b = the bytes the token takes after its first byte
; and hl after the name, or b = 0 (hl kept) if it is not a token.
	push de
	push hl
	add sp, -5 ; a copy of the token's five bytes
	ld hl, sp+0
	push hl
	ld h, d
	ld l, e
	pop de
	ld a, b
	ld bc, 5
	call DFSFarCopyBytes
	ld hl, sp+0
	ld d, h
	ld e, l
	ld hl, sp+5 ; the saved hl
	ld a, [hli]
	ld h, [hl]
	ld l, a
	call .PlaceCopy
	add sp, 5 + 2 ; the copy and the saved hl
	pop de
	ret

.PlaceCopy:
	ld a, [de]
	inc de
	cp MON_NAME_TOKEN
	jr z, .mon

; JP_NAME_TOKEN and a Japanese name from JPNameTokens: its Chinese name
	push hl
	ld hl, JPNameTokens
.entry
	ld a, [hl]
	cp -1
	jr z, .not_jp_token
	push de
	push hl
.compare
	ld a, [hli]
	cp '@'
	jr z, .found
	ld b, a
	ld a, [de]
	inc de
	cp b
	jr z, .compare
	pop hl
	pop de
.skip_japanese
	ld a, [hli]
	cp '@'
	jr nz, .skip_japanese
.skip_chinese
	ld a, [hli]
	cp '@'
	jr nz, .skip_chinese
	jr .entry

.found
	pop bc ; the entry
	ld a, l
	sub c
	dec a ; the Japanese name's length
	pop de ; the copy
	ld d, h ; the Chinese name
	ld e, l
	pop hl
	push af
	call PlaceString ; the name is in this bank
	ld h, b
	ld l, c
	pop af
	ld b, a
	ret

.not_jp_token
	pop hl
.not_token
	ld b, 0
	ret

.mon
; MON_NAME_TOKEN and a species: its Chinese name, or with $Ch and
; CHS_OPT_MON_NAMES_JP its Japanese name
	push hl
	ld h, d
	ld l, e
	call ParseMonNameToken
	pop hl
	jr c, .not_token
	ld b, a
	bit 6, d
	jr z, .chinese
	ld a, [wCHSOptions]
	bit CHS_OPT_MON_NAMES_JP, a
	jr nz, .japanese
.chinese
	ld a, b
	call GetMonNameCHSPointer
	call PlaceString ; the name is in this bank
	ld h, b
	ld l, c
.mon_done
	ld b, 4
	ret

.japanese
; copy the Japanese name (MonsterNames, another bank) to the stack and place it
	ld a, b
	call DexToSpecies
	jr c, .chinese ; not a Gen 1 species: the placeholder
	ld b, a
	push hl
	add sp, -NAME_LENGTH
	ld a, b
	dec a
	ld l, a
	ld h, 0
	ld b, h
	ld c, l
	add hl, hl
	add hl, hl
	add hl, bc
	assert NAME_LENGTH - 1 == 5
	ld bc, MonsterNames
	add hl, bc
	push hl
	ld hl, sp+2
	ld d, h
	ld e, l
	pop hl
	ld a, BANK(MonsterNames)
	ld bc, NAME_LENGTH - 1
	call DFSFarCopyBytes
	ld hl, sp+NAME_LENGTH - 1
	ld [hl], '@'
	ld hl, sp+0
	ld d, h ; de = the stack buffer
	ld e, l
	ld hl, sp+NAME_LENGTH ; the saved hl
	ld a, [hli]
	ld h, [hl]
	ld l, a
	call PlaceString
	ld h, b
	ld l, c
	add sp, NAME_LENGTH + 2
	jr .mon_done

GetMonNameCHSPointer:
; de = PokemonNamesCHS + a * MON_NAME_CHS_LENGTH (11), or the placeholder
; (entry 0) past NUM_POKEMON; hl is kept
	cp NUM_POKEMON + 1
	jr c, .ok
	xor a
.ok
	push hl
	ld l, a
	ld h, 0
	ld d, h
	ld e, l
	add hl, hl
	add hl, hl
	add hl, de
	add hl, hl
	add hl, de
	assert MON_NAME_CHS_LENGTH == 11
	ld de, PokemonNamesCHS
	add hl, de
	ld d, h
	ld e, l
	pop hl
	ret

ParseMonNameToken::
; hl = the four bytes after MON_NAME_TOKEN: the species' high nibble byte
; ($8h: always the Chinese name; $Ch: the name follows CHS_OPT_MON_NAMES_JP),
; its low nibble byte ($80 and up) and two bytes left as they are. Return
; a = the species, d = the high nibble byte and hl after the token, or carry
; if it is not a token.
	ld a, [hli]
	ld d, a
	and $b0
	cp $80
	jr nz, .not_token
	ld a, [hli]
	bit 7, a
	jr z, .not_token
	and $0f
	ld e, a
	inc hl
	inc hl
	ld a, d
	and $0f
	swap a
	or e ; nc
	ret

.not_token
	scf
	ret

MakeMonNameToken::
; CHS (GetMonName): the name token of species [wNamedObjectIndex] (internal
; index) in wNameBuffer, c = $80 or $C0 for its high nibble byte; carry if the
; species has no Pokédex number (a glitch species).
	ld a, [wNamedObjectIndex] ; internal index
	dec a
	ld e, a
	ld d, 0
	ld hl, PokedexOrder
	add hl, de
	ld a, BANK(PokedexOrder)
	call DFSGetFarByte
	and a
	scf
	ret z ; a glitch species
	ld b, a ; national Pokédex number
	ld hl, wNameBuffer
	ld a, MON_NAME_TOKEN
	ld [hli], a
	ld a, b
	swap a
	and $0f
	or c
	ld [hli], a
; the low nibble byte is $8l, or $9l for the species whose $8l reads as an
; unwanted Japanese word in the Japanese games (ParseMonNameToken takes both)
	ld c, $80
	ld a, b
	cp DEX_GASTLY ; ぉカスアア
	jr z, .avoid_word
	cp DEX_MAGMAR ; ぉクソアア
	jr nz, .low_nibble
.avoid_word
	ld c, $90
.low_nibble
	and $0f
	or c
	ld [hli], a
	ld a, $80
	ld [hli], a
	ld [hli], a
	ld [hl], '@'
	and a ; nc
	ret

IsDefaultMonNickname::
; CHS: return z if the nickname at de (callfar passes the address in hl) is the species [wNamedObjectIndex]'s
; name: just a MON_NAME_TOKEN of that species (either flavor), or its Japanese
; name (the Japanese games store that). RenameEvolvedMon.
	ld h, d
	ld l, e
	ld a, [hl]
	cp MON_NAME_TOKEN
	jr nz, .japanese
	push hl
	inc hl
	call ParseMonNameToken
	ld b, a
	ld c, [hl] ; the byte after the token
	pop hl
	jr c, .japanese
	ld a, c
	cp '@'
	ret nz
	push bc
	ld a, [wNamedObjectIndex]
	call SpeciesToDex
	pop bc
	cp b
	ret

.japanese
; compare with MonsterNames (another bank), copied to the stack
	push hl ; the nickname
	add sp, -NAME_LENGTH
	ld a, [wNamedObjectIndex]
	dec a
	ld l, a
	ld h, 0
	ld b, h
	ld c, l
	add hl, hl
	add hl, hl
	add hl, bc
	assert NAME_LENGTH - 1 == 5
	ld bc, MonsterNames
	add hl, bc
	push hl
	ld hl, sp+2
	ld d, h
	ld e, l
	pop hl
	ld a, BANK(MonsterNames)
	ld bc, NAME_LENGTH - 1
	call DFSFarCopyBytes
	ld a, '@'
	ld [de], a
	ld hl, sp+0
	ld d, h
	ld e, l
	ld hl, sp+NAME_LENGTH ; the saved nickname pointer
	ld a, [hli]
	ld h, [hl]
	ld l, a
.compare
	ld a, [de]
	inc de
	cp [hl]
	inc hl
	jr nz, .different
	cp '@'
	jr nz, .compare
	xor a
	jr .done
.different
	ld a, 1
.done
	add sp, NAME_LENGTH + 2
	and a
	ret

SpeciesToDex:
; a = the national Pokédex number of internal index a (PokedexOrder)
	dec a
	ld e, a
	ld d, 0
	ld hl, PokedexOrder
	add hl, de
	ld a, BANK(PokedexOrder)
	jp DFSGetFarByte

DexToSpecies:
; a = the internal index of national Pokédex number a, or carry if no Gen 1
; species has it; bc, de and hl are kept
	and a
	jr z, .none
	push bc
	push hl
	ld b, a
	ld c, 0 ; internal index - 1
	ld hl, PokedexOrder
.loop
	ld a, BANK(PokedexOrder)
	call DFSGetFarByte
	cp b
	jr z, .found
	inc hl
	inc c
	ld a, c
	cp NUM_POKEMON_INDEXES
	jr c, .loop
	pop hl
	pop bc
.none
	scf
	ret

.found
	ld a, c
	inc a
	pop hl
	pop bc
	and a ; nc
	ret

MACRO jp_name_token
	db \1, "@", \2, "@"
	assert STRLEN(\1) <= NAME_TOKEN_JP_LENGTH, "too long: \1"
ENDM

JPNameTokens:
; the Japanese names after JP_NAME_TOKEN (up to NAME_TOKEN_JP_LENGTH
; characters, so a token fits a name field) and their Chinese names: all of
; pokegoldjpn's, so that the same bytes show the same name in both games
INCLUDE "data/pokemon/jp_name_tokens.asm"
	; Gen 1 only: names whose Chinese does not fit their buffer
	jp_name_token "おじい", "老爷爷" ; the old man (wPlayerName, NAME_LENGTH)
	jp_name_token "マチス", "马志士" ; Lt. Surge (wGymLeaderName, NAME_LENGTH)
	jp_name_token "ゆうれ", "幽灵" ; the ghost (wEnemyMonNick)
	jp_name_token "けつばん", "缺号" ; the glitch species (GetMonName)
	db -1 ; end
