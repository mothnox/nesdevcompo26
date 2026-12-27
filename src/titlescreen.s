.include "nes.inc"
.include "global.inc"
.include "macros.inc"

.segment "CODE"
.proc titlescreen
; set up titlescreen
	load_palette title_palette, 0

@loop:
; display titlescreen
; loop if no input

	;stxw $0200, dest
	;lda #$13
	;ldx #128
	;jsr memset_tiny


	jmp @loop
.endproc

.segment "RODATA"
title_palette:
	.byt $0F, $00, $10, $20
