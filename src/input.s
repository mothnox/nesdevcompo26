.include "nes.inc"
.include "global.inc"

.segment "ZEROPAGE"
joypad: .res 1

.segment "CODE"
.proc read_once
	lda #$01
	sta JOY1
	sta joypad
	lsr a
	sta JOY1
loop:
	lda JOY1
	lsr a
	rol joypad
	bcc loop
	rts
.endproc
.proc read_input
	jsr read_once
reread:
	ldx joypad
	jsr read_once
	cpx joypad
	bne reread
	rts
.endproc
