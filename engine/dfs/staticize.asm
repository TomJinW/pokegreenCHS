; CHS: DFSStaticize (after pokeredCHS's): a screen with more Chinese than the
; DFS cache holds (54 entries) moves glyph tiles of a part that stays put out
; of the cache. Their tiles are copied to tiles the screen does not show and
; the tilemap points to the copies, so the cache entries are free again (the
; DFS marks as used only the entries whose tiles are in wTileMap):
; - the save prompt: the text box tiles $60-$78 (the Ａ-Ｍ letters, small kana,
;   quotes and dots of font_extra; $6d, the colon of the play time, is kept)
; - the Pokédex: the map tiles $31-$5f ($00-$30 hold the front picture of the
;   data page); leaving the Pokédex reloads the map (ReloadMapData)
; - the mart's buy/sell menu beside the item list: the text box tiles $60-$78;
;   the screens that show :L, № etc. load their tiles again
;   (LoadHpBarAndStatusTilePatterns), so they are not restored (pokeredCHS)
; - the player's PC menu beside the item lists: the text box tiles $60-$78;
;   ExitPlayerPC reloads them (LoadTextBoxTilePatterns)
; - the TM/HM party menu's other learnability result ("能学习！" or "不能学",
;   whichever differs from the first mon's): tiles $60-$6c ($6e is :L); the
;   next party menu loads the HP bar tiles again (PartyMenuInit)
; - the Trade Center's two lists (DFSStaticizeTradeList): tiles $00-$5f, the
;   map's, loaded again with the room (ReturnToCableClubRoom)
; - the diploma (DFSStaticizeDiploma): tiles $00-$5f, the map's; leaving it
;   reloads the map (ReloadMapData)
; - the party menu: tiles $00-$5f (the map tileset, or in battle the two
;   pics); hDFSPartyStaticTiles makes RestoreScreenTilesAndReloadTilePatterns
;   or LoadHudTilePatterns reload them The save prompt needs no
; restoring of its own (as in pokeredCHS): closing the start menu calls
; LoadTextBoxTilePatterns, and the screens it opens meanwhile do not show
; these tiles.

DEF DFS_STATIC_FIRST EQU $60
DEF DFS_STATIC_LAST  EQU $78
DEF DFS_STATIC_KEEP  EQU $6d ; ":" (PrintPlayTime), skipped in any range
DEF DFS_DEX_STATIC_FIRST EQU $31
DEF DFS_DEX_STATIC_LAST  EQU $5f

DFSStaticize::
; Move the DFS tiles of the b x c tilemap area at hl to the tiles a to e.
; Returns a = the next free tile (e + 1: all used, the rest of the area
; keeps its DFS tiles).
.row
	push bc
	push hl
.col
	ld d, a ; the next free tile
	ld a, e
	cp d
	ld a, d
	jr c, .full
	ld a, [hl]
	cp DFS_TILE_STATIC
	jr nc, .next ; a font tile that is not cached
	cp DFS_TILE_START
	jr c, .next ; not a font tile
	ld [hl], d
	push bc
	push hl
	push de
	; de = vChars1 tile a (source), hl = vChars2 tile d (destination)
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, hl
	ld bc, vChars0
	add hl, bc
	push hl
	ld l, d
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, hl
	ld bc, vChars2
	add hl, bc
	pop de
	ld c, LOW(rSTAT)
	ld b, TILE_SIZE
.copy
	di
.wait
	ldh a, [c]
	and STAT_BUSY
	jr nz, .wait
	ld a, [de]
	ld [hli], a
	ei
	inc de
	dec b
	jr nz, .copy
	pop de
	pop hl
	pop bc
	ld a, d
	inc a
	cp DFS_STATIC_KEEP
	jr nz, .stored
	inc a
	jr .stored
.next
	ld a, d
.stored
	inc hl
	dec c
	jr nz, .col
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop bc
	dec b
	jr nz, .row
	ret

.full
	pop hl
	pop bc
	ret

DFSStaticizeSaveInfo::
; The save prompt (PrintSaveScreenText): the info box, the start menu around
; it, the question and the yes/no box need more than the cache. First the
; start menu rows between the info box and the text box (tile rows 10-11):
; the other halves of their cells are covered, so each tile there holds a
; whole entry (as pokeredCHS does); then 宝可梦图鉴 … 只 and 持有徽章 … 枚
; (tile rows 5-6 and 3-4) while tiles are left.
	ld a, DFS_STATIC_FIRST
	ld e, DFS_STATIC_LAST
	hlcoord 12, 10
	lb bc, 2, 8
	call DFSStaticize
	hlcoord 6, 5
	lb bc, 2, 13
	call DFSStaticize
	hlcoord 6, 3
	lb bc, 2, 13
	jp DFSStaticize

DFSStaticizePokedex::
; The Pokédex list (HandlePokedexListMenu): its labels and side menu, so that
; the list's names have the cache to themselves (as pokeredCHS does).
	ld a, DFS_DEX_STATIC_FIRST
	ld e, DFS_DEX_STATIC_LAST
	hlcoord 1, 0 ; 目录
	lb bc, 2, 3
	call DFSStaticize
	hlcoord 15, 1 ; 发现
	lb bc, 2, 3
	call DFSStaticize
	hlcoord 15, 4 ; 捉到
	lb bc, 2, 3
	call DFSStaticize
	hlcoord 16, 9 ; 资料 叫声 分布 退出
	lb bc, 8, 3
	jp DFSStaticize

DFSStaticizeDexData::
; The Pokédex data page (ShowPokedexDataInternal), before its text: the three
; lines of up to 12 hanzi can need all 54 entries, so the labels, the
; category and the name above the divider leave the cache (as pokeredCHS
; does), in the tiles after the front picture ($00-$30).
	ld a, DFS_DEX_STATIC_FIRST
	ld e, DFS_DEX_STATIC_LAST
	hlcoord 9, 5 ; 身高, 体重
	lb bc, 4, 3
	call DFSStaticize
	hlcoord 9, 3 ; the category and 宝可梦
	lb bc, 2, 10
	call DFSStaticize
	hlcoord 9, 1 ; the name
	lb bc, 2, 10
	jp DFSStaticize

DFSStaticizePartyName::
; The party menu (RedrawPartyMenu_), after each name (as pokeredCHS): de = the
; name's coordinates (column 3); its two lines from column 2 take 16 tiles
; from $00 + 16 * the mon's index, so the six names and the message fit.
	ld hl, -SCREEN_WIDTH - 1
	add hl, de
	ldh a, [hPartyMonIndex]
	swap a ; * 16
	ld e, a
	add 15
	ld d, a
	ld a, e
	ld e, d
	lb bc, 2, 8
	call DFSStaticize
	ld a, 1
	ldh [hDFSPartyStaticTiles], a
	ret

DFSStaticizeDiploma::
; The diploma (DisplayDiploma), after each text (as pokeredCHS): its first
; three lines (rows 5-10, columns 2-16) go to tiles $00 on; the rest stays in
; the cache. These are the map's tiles: leaving calls ReloadMapData.
	xor a
	ld e, DFS_STATIC_FIRST - 1
	hlcoord 2, 5
	lb bc, 6, 15
	jp DFSStaticize

DFSStaticizeMartMenu::
; The mart (DisplayPokemartDialogue_), when the item list opens: the buy/sell
; menu's part beside the list (columns 2-4) leaves the cache, the hidden rest
; of its third line is cleared (pokeredCHS); .returnToMainPokemartMenu places
; that line again
	hlcoord 5, 5
	lb bc, 2, 6
	call ClearScreenArea
	ld a, DFS_STATIC_FIRST
	ld e, DFS_STATIC_LAST
	hlcoord 2, 1
	lb bc, 6, 3
	jp DFSStaticize

DFSStaticizePlayerPCMenu::
; The player's PC (PlayerPCWithdraw/Deposit/Toss), before the item list opens:
; the menu's part beside the list (columns 2-3, and the upper halves of the
; first line on row 1) leaves the cache (pokeredCHS). Tiles that are already
; static (the list loop comes here again) are skipped.
	ld a, DFS_STATIC_FIRST
	ld e, DFS_STATIC_LAST
	hlcoord 2, 1
	lb bc, 8, 2
	call DFSStaticize
	hlcoord 4, 1
	lb bc, 1, 6
	call DFSStaticize
; Then the list's empty box is shown before DisplayListMenuID draws the entries
; with auto transfer off: the DFS reuses the cache entries that the tilemap
; buffer no longer holds (under the box, or moved to static tiles), which the
; screen would still show (关机 became 关之 for a moment).
	ld a, LIST_MENU_BOX
	ld [wTextBoxID], a
	call DisplayTextBoxID
	ld a, 1
	ldh [hAutoBGTransferEnabled], a
	jp Delay3

DFSStaticizeLearnText::
; The TM/HM party menu (RedrawPartyMenu_): de = the learnability text's start
; (its lower row). Every line with this result has the same glyphs, so each
; one is moved to the same tiles.
	ld hl, -SCREEN_WIDTH
	add hl, de
	ld a, DFS_STATIC_FIRST
	ld e, $6c
	lb bc, 2, 6
	jp DFSStaticize

DFSStaticizeNamingPrompt::
; The naming screen (DisplayNamingScreen): the prompt (rows 0-3, columns 1-12)
; goes to tiles $00-$1b, so that the DFS cache can hold the kana again. Outside
; battles these are map tiles (the water and flower animations among them):
; hDFSPartyStaticTiles stops the animations and has them loaded again.
	xor a
	ld e, $1b ; then the entry's (DFSStaticizeNamingEntry) and the labels'
	hlcoord 1, 0
	lb bc, 4, 12
	call DFSStaticize
	ld a, [wIsInBattle]
	and a
	ret nz
	inc a
	ldh [hDFSPartyStaticTiles], a
	ret

DFSStaticizeNamingEntry::
; The naming screen's entry when it is a name token (NamingScreen_OriginalName):
; rows 2-3, columns 12-19, to tiles $1c-$2b. Then the kana go back into the
; cache entries it used (the upper tiles on row 2 and the lower ones below):
; only those font tiles are copied, which is quicker than LoadFontTilePatterns
; and leaves the ED key's tile alone.
	hlcoord 12, 2
	lb bc, 8, 0 ; b = columns, c = entries pushed
.collect
	ld a, [hli]
	cp DFS_TILE_START
	jr c, .next
	cp DFS_TILE_STATIC
	jr nc, .next
	push af ; a = the entry's upper tile
	inc c
.next
	dec b
	jr nz, .collect
	push bc
	ld a, $1c
	ld e, $2b
	hlcoord 12, 2
	lb bc, 2, 8
	call DFSStaticize
	pop bc
.reload
	ld a, c
	and a
	jp z, DFSResetKanaCache
	pop af
	push bc
	sub DFS_TILE_START
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl ; * 8: the 1bpp font
	push hl
	ld de, FontGraphics
	add hl, de
	ld d, h
	ld e, l
	pop hl
	add hl, hl ; * 16: VRAM
	ld bc, vFont
	add hl, bc
	lb bc, BANK(FontGraphics), 2
	call CopyVideoDataDouble
	pop bc
	dec c
	jr .reload

DFSStaticizeTradeList::
; The Trade Center's party list from column d (2 or 12): its names (rows 2-13,
; 8 columns) to tiles from e up to $5f, as pokegoldjpn's
; TradeMenu_StaticizeNames; what does not fit stays in the cache. Returns
; e = the next free tile (e is kept by callfar).
	ld a, d
	ld hl, wTileMap + 2 * SCREEN_WIDTH
	add l
	ld l, a
	jr nc, .noCarry
	inc h
.noCarry
	ld a, e
	ld e, $5f
	lb bc, 2 * PARTY_LENGTH, 8
	call DFSStaticize
	ld e, a
	ret
