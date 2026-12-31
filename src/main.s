.include "nes.inc"
.include "global.inc"

.segment "CODE"
.proc main
	lda #0
	sta PPUMASK
	
loop:
wait_vblank:
	lda vblank_flag
	beq wait_vblank
	lda #0
	sta vblank_flag

	; wait for input
	; do stuff
	jmp loop
.endproc
