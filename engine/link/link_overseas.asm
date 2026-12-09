; CHS: trades with a European/American Gen 1 game (including its Chinese
; translation pokeredCHS), as pokegoldjpn does (engine/link/link_overseas.asm),
; chosen at the Cable Club receptionist (CHS_OPT_LINK_OVERSEAS, LinkMenu).
; Its party data has 11-byte names; the Pokémon themselves (species, party
; structs, patch lists) and the random numbers are the same as ours. Link
; battles are not supported.
; - The player name goes and comes as <TRAINER> ($5d in both charmaps).
; - OT names go as they are ('@'-padded to 11 bytes) and come back cut to
;   NAME_LENGTH - 1 bytes, so that a Pokémon traded back keeps its own.
; - Pokémon names: with Chinese names (options) pokeredCHS's Chinese name, with
;   the original names the English name; the received names become our own
;   name of each species (GetMonNameForNickname). Nicknames are not kept.
; - Nothing sent holds $14-$16 or $fd-$ff, which the other game's link code or
;   pokeredCHS's text treat specially: the name tables have none, OT names go
;   only up to their '@', and LinkOverseas_SafeByte guards their bytes.
; The European/American party data is built and received in wOverworldMap,
; which ReturnToCableClubRoom loads again (LoadMapData).

DEF OVERSEAS_NAME_LENGTH EQU 11
DEF NUM_OVERSEAS_MON_NAMES EQU 190 ; internal species with a name in the tables

LinkOverseas_PrepSendParty::
; Build the European/American party data at wOverworldMap from ours, after
; CableClub_DoBattleOrTradeAgain patched the party structs.
	ld de, wOverworldMap
	ld a, SERIAL_PREAMBLE_BYTE
	ld b, SERIAL_PREAMBLE_LENGTH
.preamble
	ld [de], a
	inc de
	dec b
	jr nz, .preamble
	ld c, OVERSEAS_NAME_LENGTH
	call LinkOverseas_PlaceTrainerName
; party count, species and the patched party structs
	assert wPartyCount + 1 + PARTY_LENGTH + 1 == wPartyMons
	assert wPartyMons + PARTY_LENGTH * PARTYMON_STRUCT_LENGTH == wPartyMonOT
	ld hl, wPartyCount
	ld bc, 1 + PARTY_LENGTH + 1 + PARTY_LENGTH * PARTYMON_STRUCT_LENGTH
	call CopyData
; OT names as they are up to their '@', then '@' up to 11 bytes (what follows
; the '@' in our 6 bytes is never sent)
	ld hl, wPartyMonOT
	ld b, PARTY_LENGTH
.ot
	push hl
	ld c, OVERSEAS_NAME_LENGTH
.otByte
	ld a, [hli]
	cp '@'
	jr z, .otPad
	call LinkOverseas_SafeByte
	ld [de], a
	inc de
	dec c
	ld a, c
	cp OVERSEAS_NAME_LENGTH - (NAME_LENGTH - 1)
	jr nz, .otByte ; at most NAME_LENGTH - 1 characters
	ld a, '@'
.otPad
	ld [de], a
	inc de
	dec c
	jr nz, .otPad
	pop hl
	ld a, b
	ld bc, NAME_LENGTH
	add hl, bc
	ld b, a
	dec b
	jr nz, .ot
; Pokémon names
	ld hl, wPartySpecies
	ld a, [wPartyCount]
	ld c, a
	ld b, 0
.names
	ld a, b
	cp c
	ld a, 0 ; no name past the party
	jr nc, .gotSpecies
	ld a, [hl]
.gotSpecies
	push hl
	push bc
	call LinkOverseas_PlaceMonName
	pop bc
	pop hl
	inc hl
	inc b
	ld a, b
	cp PARTY_LENGTH
	jr nz, .names
	xor a ; the 3 bytes after the names
	ld [de], a
	inc de
	ld [de], a
	inc de
	ld [de], a
	ret

LinkOverseas_SafeByte:
; a = a byte the other game can take: $14-$16 and $fd-$ff become a space.
; Real characters never are: the Japanese charmap leaves $14-$18 unused (ド is
; $13, バ $19) and $fd-$ff are digits, which names cannot have.
	cp $14
	ret c
	cp $17
	jr c, .space
	cp SERIAL_PREAMBLE_BYTE
	ret c
.space
	ld a, '　'
	ret

LinkOverseas_PlaceTrainerName:
; <TRAINER> and '@' up to c bytes at de; de advances.
	ld a, '<TRAINER>'
	ld [de], a
	inc de
	dec c
	ld a, '@'
.loop
	ld [de], a
	inc de
	dec c
	jr nz, .loop
	ret

LinkOverseas_PlaceMonName:
; The 11-byte name of species a for the other game at de; de advances.
; An internal species 1-190; anything else is an empty name.
	and a
	jr z, .empty
	cp NUM_OVERSEAS_MON_NAMES + 1
	jr nc, .empty
	dec a
	ld l, a
	ld h, 0
	ld b, h
	ld c, l
	add hl, hl
	add hl, hl
	add hl, bc
	add hl, hl ; (species - 1) * 10
	ld bc, LinkOverseasMonNamesCHS
	ld a, [wCHSOptions]
	bit CHS_OPT_MON_NAMES_JP, a
	jr z, .gotTable
	ld bc, LinkOverseasMonNamesEN
.gotTable
	add hl, bc
	ld bc, OVERSEAS_NAME_LENGTH - 1
	call CopyData
	ld a, '@'
	ld [de], a
	inc de
	ret

.empty
	ld a, '@'
	ld c, OVERSEAS_NAME_LENGTH
.emptyLoop
	ld [de], a
	inc de
	dec c
	jr nz, .emptyLoop
	ret

LinkOverseas_ConvertReceivedParty::
; The other game's party data, received at wOverworldMap +
; LINK_OVERSEAS_RECEIVE_OFFSET, becomes ours at wSerialEnemyDataBlock, as
; CableClub_DoBattleOrTradeAgain reads it: three bytes, the name, then the
; party (count, species and structs, OT names, Pokémon names) up to
; wTrainerHeaderPtr, without SERIAL_NO_DATA_BYTE.
	ld hl, wOverworldMap + LINK_OVERSEAS_RECEIVE_OFFSET + 3
.findStart
	ld a, [hli]
	and a
	jr z, .findStart
	cp SERIAL_PREAMBLE_BYTE
	jr z, .findStart
	cp SERIAL_NO_DATA_BYTE
	jr z, .findStart
	dec hl
	ld c, OVERSEAS_NAME_LENGTH ; their name
	call .skip
	ld de, wSerialEnemyDataBlock
	ld a, SERIAL_PREAMBLE_BYTE
	ld [de], a
	inc de
	ld [de], a
	inc de
	ld [de], a
	inc de
	push hl
	ld c, NAME_LENGTH
	call LinkOverseas_PlaceTrainerName
	pop hl
	assert wSerialEnemyDataBlock + 3 + NAME_LENGTH == wEnemyPartyCount
	assert wEnemyPartyCount + 1 + PARTY_LENGTH + 1 == wEnemyMons
	ld bc, 1 + PARTY_LENGTH + 1 + PARTY_LENGTH * PARTYMON_STRUCT_LENGTH
.copyParty
	ld a, [hli]
	cp SERIAL_NO_DATA_BYTE
	jr z, .copyParty
	ld [de], a
	inc de
	dec bc
	ld a, b
	or c
	jr nz, .copyParty
; their OT names cut to NAME_LENGTH - 1 bytes
	assert wEnemyMons + PARTY_LENGTH * PARTYMON_STRUCT_LENGTH == wEnemyMonOT
	ld b, PARTY_LENGTH
.ot
	ld c, NAME_LENGTH - 1
.otByte
	ld a, [hli]
	cp SERIAL_NO_DATA_BYTE
	jr z, .otByte
	ld [de], a
	inc de
	dec c
	jr nz, .otByte
	push hl
	push bc
	ld h, d
	ld l, e
	ld bc, -(NAME_LENGTH - 1)
	add hl, bc
	call LinkOverseas_FixCutName
	pop bc
	pop hl
	ld a, '@'
	ld [de], a
	inc de
	ld c, OVERSEAS_NAME_LENGTH - (NAME_LENGTH - 1)
	call .skip
	dec b
	jr nz, .ot
; our own names of the species instead of theirs
	assert wEnemyMonOT + PARTY_LENGTH * NAME_LENGTH == wEnemyMonNicks
	assert wEnemyMonNicks + PARTY_LENGTH * NAME_LENGTH == wTrainerHeaderPtr
	ld a, [wEnemyPartyCount]
	cp PARTY_LENGTH + 1
	jr c, .countOK
	ld a, PARTY_LENGTH
.countOK
	ld c, a
	ld b, 0
	ld hl, wEnemyPartySpecies
.names
	ld a, b
	cp c
	jr nc, .emptyName
	ld a, [hl]
	and a
	jr z, .emptyName
	cp NUM_OVERSEAS_MON_NAMES + 1
	jr nc, .emptyName
	push hl
	push bc
	push de
	ld [wNamedObjectIndex], a
	call GetMonNameForNickname
	ld hl, wNameBuffer
	pop de
	ld bc, NAME_LENGTH
	call CopyData
	pop bc
	pop hl
	jr .nextName
.emptyName
	push bc
	ld a, '@'
	ld c, NAME_LENGTH
.emptyLoop
	ld [de], a
	inc de
	dec c
	jr nz, .emptyLoop
	pop bc
.nextName
	inc hl
	inc b
	ld a, b
	cp PARTY_LENGTH
	jr nz, .names
	ret

.skip
; skip c bytes at hl, not counting SERIAL_NO_DATA_BYTE
	ld a, [hli]
	cp SERIAL_NO_DATA_BYTE
	jr z, .skip
	dec c
	jr nz, .skip
	ret

LinkOverseas_FixCutName:
; CHS: hl = an OT name cut to NAME_LENGTH - 1 bytes. Read as our codes, a lead
; byte left alone at the end (a two-byte code of the other game's Chinese
; translation cut in two) would take the '@' after it as its second byte and
; print on into the next name: it becomes '@'.
	ld c, NAME_LENGTH - 1
.loop
	ld a, [hli]
	call IsDFSLeadByte
	jr nc, .next
	dec c
	jr z, .lone
	inc hl ; its second byte
.next
	dec c
	jr nz, .loop
	ret

.lone
	dec hl
	ld [hl], '@'
	ret

PrintOverseasLinkSignText::
; CHS: the panel on the counter beside the link receptionist of every Pokémon
; Center (hidden event at 10, 2) and of the Indigo Plateau Lobby (12, 6), as
; pokegoldjpn's on its Pokémon Center 2F pillar.
; The text is in this bank: predef texts are read from the caller's.
	ld a, [wSpritePlayerStateData1FacingDirection]
	cp SPRITE_FACING_UP
	ret nz
	call EnableAutoTextBoxDrawing
	tx_pre_jump OverseasLinkSignText

OverseasLinkSignText::
	text "本汉化版为日版汉化"
	line "和欧美版（汉化）联机事项"

	para "跨语言交换时，宝可梦"
	line "昵称将会被重置成原名"

	para "传给欧美版（汉化）时，"
	line "初训家名称将会完整保留"

	para "欧美版（汉化）传给日版时"
	line "过长的初训家名会永久截断"

	para "游戏设置里可以选择中文"
	line "模式，或者是原文模式"

	para "根据设置，重设的宝可梦名"
	line "会自动变成中文英文或日文"

	para "不支持和欧美版（汉化）"
	line "进行对战"
	done

INCLUDE "data/pokemon/overseas_names.asm"
