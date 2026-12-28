.include "nes.inc"
.include "global.inc"
.include "macros.inc"
.include "charmap.inc"

.segment "CODE"
.proc titlescreen
; set up titlescreen
	load_palette title_palette, 0

	lda #$21
	sta PPUADDR
	lda #$AA
	sta PPUADDR
	ldx #0
	ldy #11
@copy:
	lda test_tilemap,x
	sta PPUDATA
	inx
	dey
	bne @copy

	lda #0
	sta PPUSCROLL
	sta PPUSCROLL
	lda #PPUMASKF_BG_ENABLE
	sta PPUMASK

@loop:
; display titlescreen
; loop if no input


	jmp @loop
.endproc

.segment "RODATA"
title_palette:
	.byt $0F, $00, $10, $20
test_tilemap:
	.byt "HELLO WORLD"
