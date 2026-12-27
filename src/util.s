.include "nes.inc"
.include "global.inc"

.segment "ZEROPAGE"
src:	.res 2
dest:	.res 2
count: 	.res 1

.segment "CODE"
; Actually, most of these are very inefficient. We should avoid using them. Might remove later. Consider super-deprecated.

; a = value to set to, x = num bytes, dest = start address
; trashes y, sets x to 0
.proc memset_tiny
	ldy #0
@loop:
	sta (dest),y
	iny
	dex
	bne @loop
	rts
.endproc

; a = value to set to, x = LO(num bytes), count = HI(num bytes), dest = start address
; trashes y, sets x to 0
.proc memset
	ldy #0
loop:
	sta (dest),y
	iny
	beq inc_dest
	dex
	bne loop
    ; dec count
	; bne loop
	rts
inc_dest:
	; inc hi(dest)
	; jmp loop
	
.endproc

; x = num bytes, src = source address, dest = destination address
; trashes a, y. sets x to 0
.proc memcopy_tiny
	ldy #0
@loop:
	lda (src),y
	sta (dest),y
	iny
	dex
	bne @loop
	rts
.endproc

; x = LO(num bytes), count = HI(num bytes), dest = start address
; trashes a, y. sets x to 0
.proc memcopy
	ldy #0
	inc count
loop:
	lda (src),y
	sta (dest),y
	iny
	beq inc_dest
continue:
	dex
	bne loop
    dec count
	bne loop
	rts
inc_dest:
	inc dest+1
	jmp continue
.endproc
