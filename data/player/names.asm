; see constants/player_constants.asm

DefaultNamesPlayer:
	db "自己决定" ; CHS
FOR n, 1, NUM_PLAYER_NAMES + 1
	next "ぇ{PLAYERNAME{d:n}}" ; CHS: shown as the Chinese name
ENDR
	db "@"

DefaultNamesRival:
	db "自己决定" ; CHS
FOR n, 1, NUM_PLAYER_NAMES + 1
	next "ぇ{RIVALNAME{d:n}}" ; CHS: shown as the Chinese name
ENDR
	db "@"
