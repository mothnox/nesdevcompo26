.ifndef GLOBAL_INC
.define GLOBAL_INC

; init.s
.global reset_handler

; irq.s
.global irq_handler

; nmi.s
.global nmi_handler, vblank_flag, ppuctrl

; main.s
.global main

; titlescreen.s
.global titlescreen

; util.s
.global memset_tiny, src, dest

; input.s
.global read_input, joypad

.endif
