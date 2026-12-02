MACRO two_option_menu
	db \1, \2, \3
	dw \4
ENDM

TwoOptionMenuStrings:
; entries correspond to *_MENU constants
	table_width 5
	; width, height, blank line before first menu item?, text pointer
	two_option_menu 4, 3, FALSE, .YesNoMenu
	two_option_menu 4, 3, FALSE, .NorthWestMenu
	two_option_menu 4, 3, FALSE, .SouthEastMenu
	two_option_menu 6, 3, FALSE, .YesNoMenu
	two_option_menu 4, 3, FALSE, .NorthEastMenu
	two_option_menu 5, 3, FALSE, .TradeCancelMenu
	two_option_menu 5, 4, TRUE,  .HealCancelMenu
	two_option_menu 4, 3, FALSE, .NoYesMenu
	assert_table_length NUM_TWO_OPTION_MENUS

.NoYesMenu:
	db   "否"
	next "是@"

.YesNoMenu:
	db   "是"
	next "否@"

.NorthWestMenu:
	db   "北"
	next "西@"

.SouthEastMenu:
	db   "南"
	next "东@"

.NorthEastMenu:
	db   "北"
	next "东@"

.TradeCancelMenu:
	db   "交换"
	next "取消@"

.HealCancelMenu:
	db   "治疗"
	next "取消@"
