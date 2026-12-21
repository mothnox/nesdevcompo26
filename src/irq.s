.include "nes.inc"
.include "global.inc"

.segment "CODE"
.proc irq_handler
	rti
.endproc
