Joypad::
; Update the joypad state variables:
; [hJoyReleased]  keys released since last time
; [hJoyPressed]   keys pressed since last time
; [hJoyHeld] currently pressed keys
	homecall ReadJoypad
	ret

; DEF JOY_PRESS_KEEP_FRAMES EQU 8 ; off, see SampleJoypadVBlank

SampleJoypadVBlank::
; CHS: read the joypad once per frame (from VBlank, as pokered does): the
; buttons held go to [hJoyVBlankLast].
; Commented out here, in ReadJoypad and in JoypadLowSensitivity: those newly
; pressed were also added to [hJoyVBlankPressed] until ReadJoypad took them,
; for up to JOY_PRESS_KEEP_FRAMES frames. It caught taps made while a screen is
; drawn, but also gave the game presses it never saw before right after a
; transition (the second battle with Sabrina). To restore it, uncomment all
; three; hJoyVBlankPressed and hJoyVBlankAge are still reserved.
	ld a, 1 << 5 ; select direction keys
	ldh [rJOYP], a
REPT 6
	ldh a, [rJOYP]
ENDR
	cpl
	and %1111
	swap a
	ld b, a
	ld a, 1 << 4 ; select button keys
	ldh [rJOYP], a
REPT 10
	ldh a, [rJOYP]
ENDR
	cpl
	and %1111
	or b
	ld b, a
	ld a, 1 << 4 | 1 << 5 ; deselect keys
	ldh [rJOYP], a
	ld a, b
	ldh [hJoyVBlankLast], a
	ret
; 	ldh a, [hJoyVBlankLast]
; 	cpl
; 	and b
; 	ld c, a
; 	ld a, b
; 	ldh [hJoyVBlankLast], a
; 	ld a, c
; 	and a
; 	jr z, .noNewPress
; 	ldh a, [hJoyVBlankPressed]
; 	or c
; 	ldh [hJoyVBlankPressed], a
; 	ld a, JOY_PRESS_KEEP_FRAMES
; 	ldh [hJoyVBlankAge], a
; 	ret
; .noNewPress
; 	ldh a, [hJoyVBlankAge]
; 	and a
; 	ret z
; 	dec a
; 	ldh [hJoyVBlankAge], a
; 	ret nz
; 	ldh [hJoyVBlankPressed], a ; a = 0
; 	ret
