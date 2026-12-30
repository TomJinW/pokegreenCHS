ReadJoypad::
; CHS: the joypad as VBlank read it (SampleJoypadVBlank), not the hardware:
; with one reader, the buttons pressed since the last call can be added to
; hJoyPressed. A screen that takes frames to draw (the DFS) would otherwise
; miss a tap, or take a release and press again for a held button and repeat
; it (JoypadLowSensitivity). The two bytes are taken with interrupts off.
	di
	ldh a, [hJoyVBlankPressed]
	ld c, a
	xor a
	ldh [hJoyVBlankPressed], a
	ldh a, [hJoyVBlankLast]
	ld b, a
	ei

	and %1111
	cp PAD_BUTTONS ; soft reset
	jr nz, .notSoftReset
	jp TrySoftReset
.notSoftReset
	ldh a, [hJoyLast]
	ld e, a
	xor b
	ld d, a
	and e
	ldh [hJoyReleased], a
	ld a, d
	and b
	or c ; CHS: and the presses VBlank saw since the last call
	ldh [hJoyPressed], a
	ld a, b
	ldh [hJoyLast], a

	ld a, [wStatusFlags5]
	bit BIT_DISABLE_JOYPAD, a
	jr nz, DiscardButtonPresses

	ldh a, [hJoyLast]
	ldh [hJoyHeld], a

	ld a, [wJoyIgnore]
	and a
	ret z

	cpl
	ld b, a
	ldh a, [hJoyHeld]
	and b
	ldh [hJoyHeld], a
	ldh a, [hJoyPressed]
	and b
	ldh [hJoyPressed], a
	ret

DiscardButtonPresses:
	xor a
	ldh [hJoyHeld], a
	ldh [hJoyPressed], a
	ldh [hJoyReleased], a
	ret

TrySoftReset:
	call DelayFrame

	ld a, 1 << 4 + 1 << 5 ; deselect keys
	ldh [rJOYP], a

	ld hl, hSoftReset
	dec [hl]
	jp z, SoftReset

	jp Joypad
