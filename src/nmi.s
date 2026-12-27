.include "nes.inc"
.include "global.inc"

.segment "CODE"
.proc nmi_handler
; update animations
; load any queued tile or palette data
; set up DMC IRQ if necessary
	rti
.endproc
