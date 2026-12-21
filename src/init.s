.include "nes.inc"
.include "global.inc"

.segment "CODE"
.proc reset_handler
	jmp reset_handler
.endproc
