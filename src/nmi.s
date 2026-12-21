.include "nes.inc"
.include "global.inc"

.segment "CODE"
.proc nmi_handler
; update animations
; set up DMC IRQ if necessary
	rti
.endproc
