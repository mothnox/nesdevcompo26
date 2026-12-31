.include "nes.inc"
.include "global.inc"
.include "macros.inc"

.segment "CODE"
.proc reset_handler
	sei
	cld	; clear decimal mode in case of third-party consoles
	ldx #FRAMECNTRF_IRQ_DISABLE
	stx FRAMECNTR_CTRL ; disable APU frame IRQ
	ldx #$ff
	txs ; set stack pointer to $01ff
	inx
	ppuctrl_stx
	stx PPUMASK
	stx DMC_FREQ

	bit PPUSTATUS

@waitvblank1:
	bit PPUSTATUS
	bpl @waitvblank1

	; TODO: set up mapper (if needed) and audio

	txa
@clrmem:
	sta $00,x
	sta $100,x
	sta $200,x
	sta $300,x
	sta $400,x
	sta $500,x
	sta $600,x
	sta $700,x
	inx
	bne @clrmem

@waitvblank2:
	bit PPUSTATUS
	bpl @waitvblank2

	; TODO: nametables, pattern tables, etc.

	jmp titlescreen
.endproc
