SetDebugNewGameParty: ; unreferenced debug leftover
	ld de, DebugNewGameParty
.loop
	ld a, [de]
	cp -1
	ret z
	ld [wCurPartySpecies], a
	inc de
	ld a, [de]
	ld [wCurEnemyLevel], a
	inc de
	call AddPartyMon
	jr .loop

DebugNewGameParty:
	; Exeggutor is the only debug party member shared with Red, Green, and Japanese Blue.
	; "Tsunekazu Ishihara: Exeggutor is my favorite. That's because I was
	; always using this character while I was debugging the program."
	; From https://web.archive.org/web/20000607152840/http://pocket.ign.com/news/14973.html
	db EXEGGUTOR, 90
	db EKANS, 90
	db RHYDON, 5
	db -1 ; end

PrepareNewGameDebug:
IF DEF(_DEBUG)
; CHS (pokeredCHS's DebugStart): the debug new game (DebugMenu's DEBUG)
	xor a ; PLAYER_PARTY_DATA
	ld [wMonDataLocation], a

	; Fly anywhere.
	dec a ; $ff
	ld [wTownVisitedFlag], a
	ld [wTownVisitedFlag + 1], a

	; Get all badges except Earth Badge.
	ld a, ~(1 << BIT_EARTHBADGE)
	ld [wObtainedBadges], a

; CHS: the player's party without the nickname prompts ($10: the upper
; nybble skips AskName), each mon named after its species
	ld a, $10
	ld [wMonDataLocation], a
	ld de, DebugIshiharaTeam
.partyLoop
	ld a, [de]
	cp -1
	jr z, .partyDone
	ld [wCurPartySpecies], a
	inc de
	ld a, [de]
	ld [wCurEnemyLevel], a
	inc de
	push de
	call AddPartyMon
	ld a, [wCurPartySpecies]
	ld [wNamedObjectIndex], a
	call GetMonNameForNickname
	ld a, [wPartyCount]
	dec a
	ld hl, wPartyMonNicks
	ld bc, NAME_LENGTH
	call AddNTimes
	ld d, h
	ld e, l
	ld hl, wNameBuffer
	ld bc, NAME_LENGTH
	call CopyData
	pop de
	jr .partyLoop
.partyDone
	xor a ; PLAYER_PARTY_DATA
	ld [wMonDataLocation], a

	; Exeggutor gets four HM moves.
	ld hl, wPartyMon1Moves
	ld a, FLY
	ld [hli], a
	ld a, CUT
	ld [hli], a
	ld a, SURF
	ld [hli], a
	ld a, STRENGTH
	ld [hl], a
	ld hl, wPartyMon1PP
	ld a, 15
	ld [hli], a
	ld a, 30
	ld [hli], a
	ld a, 15
	ld [hli], a
	ld [hl], a

	; Mew gets Flash.
	ld a, FLASH
	ld [wPartyMon2Moves + 1], a
	ld a, 20
	ld [wPartyMon2PP + 1], a

	; Jolteon gets Thunderbolt.
	ld a, THUNDERBOLT
	ld [wPartyMon3Moves + 3], a
	ld a, 15
	ld [wPartyMon3PP + 3], a

	; Articuno gets Fly.
	ld a, FLY
	ld [wPartyMon5Moves], a
	ld a, 15
	ld [wPartyMon5PP], a

	; Blastoise gets Surf, Ice Beam, Slash and Earthquake.
	ld hl, wPartyMon6Moves
	ld a, SURF
	ld [hli], a
	ld a, ICE_BEAM
	ld [hli], a
	ld a, SLASH
	ld [hli], a
	ld a, EARTHQUAKE
	ld [hl], a
	ld hl, wPartyMon6PP
	ld a, 15
	ld [hli], a
	ld a, 10
	ld [hli], a
	ld a, 20
	ld [hli], a
	ld a, 10
	ld [hl], a

	; Get some debug items.
	ld hl, wNumBagItems
	ld de, DebugItemsList
.itemsLoop
	ld a, [de]
	cp -1
	jr z, .itemsDone
	ld [wCurItem], a
	inc de
	ld a, [de]
	inc de
	ld [wItemQuantity], a
	push de
	push hl
	call AddItemToInventory
	pop hl
	pop de
	jr .itemsLoop
.itemsDone

	; Complete the Pokédex.
	ld hl, wPokedexOwned
	call .setPokedexEntries
	ld hl, wPokedexSeen
	call .setPokedexEntries
	SetEvent EVENT_GOT_POKEDEX

	; Rival chose Squirtle, player chose Charmander.
	ld hl, wRivalStarter
	ld a, STARTER2
	ld [hli], a
	inc hl ; hl = wPlayerStarter
	ld a, STARTER1
	ld [hl], a
	ret

.setPokedexEntries
	ld b, wPokedexOwnedEnd - wPokedexOwned - 1
	ld a, %11111111
.dexLoop
	ld [hli], a
	dec b
	jr nz, .dexLoop
	ld [hl], %01111111
	ret

DebugIshiharaTeam: ; pokeredCHS's IshiharaTeam in debug builds
	db EXEGGUTOR, 95
	db MEW, 5
	db JOLTEON, 95
	db DUGTRIO, 95
	db ARTICUNO, 95
	db BLASTOISE, 100
	db -1 ; end

DebugItemsList:
	db SILPH_SCOPE, 1
	db MAX_ELIXER, 95
	db POKE_FLUTE, 1
	db TOWN_MAP, 1
	db BICYCLE, 1
	db SURFBOARD, 1
	db FULL_RESTORE, 99
	db FULL_HEAL, 99
	db ESCAPE_ROPE, 99
	db RARE_CANDY, 99
	db MASTER_BALL, 99
	db SECRET_KEY, 1
	db CARD_KEY, 1
	db S_S_TICKET, 1
	db LIFT_KEY, 1
	db NUGGET, 95
	db -1 ; end
ELSE
	ret
ENDC
