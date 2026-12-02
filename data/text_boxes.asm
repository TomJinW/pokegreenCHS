TextBoxFunctionTable:
	; text box ID, function address
	dbw MONEY_BOX,           DisplayMoneyBox
	dbw BUY_SELL_QUIT_MENU,  DoBuySellQuitMenu
	dbw FIELD_MOVE_MON_MENU, DisplayFieldMoveMonMenu
	db -1 ; end

TextBoxCoordTable:
	; text box ID, upper-left X, upper-left Y, lower-right X, lower-right Y
	db MESSAGE_BOX,       0, 12, 19, 17
	db MENU_TEMPLATE_03,  0,  0, 19, 14
	db MENU_TEMPLATE_07,  0,  0, 11,  6
	db LIST_MENU_BOX,     4,  2, 19, 12
	db MENU_TEMPLATE_10,  7,  0, 19, 17
	db MON_SPRITE_POPUP,  6,  4, 14, 13
	db -1 ; end

MACRO text_box_text
	db \1 ; text box ID
	db \2, \3, \4, \5 ; text box coordinates
	dw \6 ; text pointer
	db \7, \8 ; text coordinates
ENDM

TextBoxTextAndCoordTable:
	; text box ID, upper-left X, upper-left Y, lower-right X, lower-right Y, text pointer, text X, text Y
	text_box_text JP_MOCHIMONO_MENU_TEMPLATE,         0,  0, 14, 17, MochimonoText,            3,  0
	text_box_text USE_TOSS_MENU_TEMPLATE,            14,  9, 19, 14, UseTossText,             16, 11 ; CHS: one row up for two-row hanzi (was 14, 10)
	text_box_text JP_SAVE_MESSAGE_MENU_TEMPLATE,      0,  0,  7,  5, SaveMessageText,          2,  2
	text_box_text JP_SPEED_OPTIONS_MENU_TEMPLATE,     0,  6,  5, 10, SpeedOptionsText,         2,  7
	text_box_text BATTLE_MENU_TEMPLATE,               8, 12, 19, 17, BattleMenuText,          10, 14 ; CHS: was 9, 11
	text_box_text SAFARI_BATTLE_MENU_TEMPLATE,        0, 12, 19, 17, SafariZoneBattleMenuText, 2, 14
	text_box_text SWITCH_STATS_CANCEL_MENU_TEMPLATE, 11, 10, 19, 17, SwitchStatsCancelText,   13, 12 ; CHS: one row up (was 11, 11)
	text_box_text BUY_SELL_QUIT_MENU_TEMPLATE,        0,  0, 11,  7, BuySellQuitText,          2,  2 ; CHS: text one row down, box one taller and wider (pokeredCHS; was 10, 6 / 2, 1)
	text_box_text MONEY_BOX_TEMPLATE,                11,  0, 19,  2, MoneyText,               14,  0
	text_box_text JP_AH_MENU_TEMPLATE,                7,  6, 11, 10, AhText,                   8,  8
	text_box_text JP_POKEDEX_MENU_TEMPLATE,          11,  8, 19, 17, PokedexMenuText,         12, 10

BuySellQuitText:
	db   "购买"
	next "出售"
	next "什么也不需要@" ; CHS (pokeredCHS)

	db "@" ; unused

UseTossText:
	db   "使用"
	next "丢弃@"

SaveMessageText:
	db   "记录"
	next "信息@"

SpeedOptionsText:
	db   "快"
	next "慢@"

MoneyText: ; CHS: on the box border (row 0): 8x8 glyphs only
PUSHC CHS8
	db "零花钱@"
POPC

MochimonoText:
	db "道具@"

MainMenuText:
	db   "继续游戏"
	next "从头开始@"

BattleMenuText:
	db   "战斗　　　道具"
	next "#　逃走@"

SafariZoneBattleMenuText:
	db   "狩猎球×　　　　　诱饵"
	next "石块　　　　　　　　逃走@"

SwitchStatsCancelText:
	db   "替换"
	next "查看能力"
	next "取消@"

AhText:
	db "啊！@"

PokedexMenuText:
	db   "资料"
	next "叫声"
	next "分布"
	next "取消@"
