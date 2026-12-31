.include "nes.inc"
.include "global.inc"
.include "macros.inc"
.include "charmap.inc"

.segment "CODE"
.proc titlescreen
; set up titlescreen
; NOTE: assumes we're in vblank (fine if we got here from `reset_handler`)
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

	ppuctrl_set PPUCTRLF_NMI_ENABLE
; display titlescreen

loop:
; wait for vblank
wait_vblank:
	lda vblank_flag
	beq wait_vblank
	lda #0
	sta vblank_flag

; loop if no input
; TODO: actual menu
	
	lda #KEYF_A
	bit joypad
	beq loop
	
	jmp main
.endproc

.segment "RODATA"
title_palette:
	.byt $0F, $00, $10, $20
test_tilemap:
	.byt "HELLO WORLD"
