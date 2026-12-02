PrintWaitingText::
	hlcoord 3, 9 ; CHS: one row up for two-row hanzi (was 3, 10)
	ld b, 2 ; CHS (was 1)
	ld c, 11
	ld a, [wIsInBattle]
	and a
	jr z, .trade
; battle
	call TextBoxBorder
	jr .border_done
.trade
	call CableClub_TextBoxBorder
.border_done
	hlcoord 4, 11
	ld de, WaitingText
	call PlaceString
	ld c, 50
	jp DelayFrames

WaitingText:
	db "请您稍等……@"
