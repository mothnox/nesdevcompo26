.ifndef MACROS_INC
.define MACROS_INC

; TODO: fix makefile to check for changes to macros

.macro stxw word, address ; store (via x) `word` in `address`
; TODO: check for zeropage
	ldx #.LOBYTE(word)
	stx address
	ldx #.HIBYTE(word)
	stx address+1
.endmacro

; NOTE: possible to save ROM space (at the cost of a lesser amount of RAM space) by putting the code in RAM and rewriting the source address, but simpler to do it this way unless we really need to squeeze out more bytes
.macro load_palette address, idx ; load 4 colors from `address` to palette RAM + idx
	lda #$3f
	sta PPUADDR
	lda #$20+idx
	sta PPUADDR
	ldx #0

	lda address,x
	inx
	sta PPUDATA
	lda address,x
	inx
	sta PPUDATA
	lda address,x
	inx
	sta PPUDATA
	lda address,x
	sta PPUDATA

.endmacro

.macro load_palettes address ; load all palettes from `address`
.endmacro

.endif
