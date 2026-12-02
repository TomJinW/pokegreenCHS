; see constants/player_constants.asm

DefaultNamesPlayerList:
	db "自己决定@" ; CHS
	list_start NAME_LENGTH - 1
FOR n, 1, NUM_PLAYER_NAMES + 1
	li "ぇ{PLAYERNAME{d:n}}" ; CHS: a name token (JPNameTokens)
ENDR
	assert_list_length NUM_PLAYER_NAMES

DefaultNamesRivalList:
	db "自己决定@" ; CHS
	list_start NAME_LENGTH - 1
FOR n, 1, NUM_PLAYER_NAMES + 1
	li "ぇ{RIVALNAME{d:n}}" ; CHS: a name token (JPNameTokens)
ENDR
	assert_list_length NUM_PLAYER_NAMES
