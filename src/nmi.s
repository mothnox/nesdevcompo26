.include "nes.inc"
.include "global.inc"

.segment "ZEROPAGE"
vblank_flag: .res 1
ppuctrl: .res 1

.segment "CODE"
.proc nmi_handler
	lda #1
	sta vblank_flag
; update animations
; load any queued tile or palette data
; set up DMC IRQ if necessary
	jsr read_input
	rti
.endproc
