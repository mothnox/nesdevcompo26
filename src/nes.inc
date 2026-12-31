;
; NES I/O definitions
; Copyright 2010 Damian Yerrick
;
; Copying and distribution of this file, with or without
; modification, are permitted in any medium without royalty provided
; the copyright notice and this notice are preserved in all source
; code copies.  This file is offered as-is, without any warranty.
;

.ifndef NES_INC
.define NES_INC 1

PPUCTRL = $2000
PPUCTRL_NT_MASK    = %00000011 ; base nametable address (offset from $2000 by NT_MASK * $400)
PPUCTRL_VRAM_INC  = %00000100  ; VRAM address increment per read/write of PPUDATA
PPUCTRL_OBJ_ADDR   = %00001000 ; sprite pattern table address for 8x8 sprites
PPUCTRL_BG_ADDR    = %00010000 ; background pattern table address
PPUCTRL_OBJ_SIZE   = %00100000
PPUCTRL_PPU_MODE   = %01000000 ; Should ALWAYS be set to 0 (risk of damaging PPU/EXT pins)
PPUCTRL_NMI_ENABLE = %10000000 ; Vblank NMI enable

NT_2000 = $00
NT_2400 = $01
NT_2800 = $02
NT_2C00 = $03

PPUMASK = $2001

PPUMASK_GRAYSCALE  = %00000001
PPUMASK_BG_CLIP    = %00000010
PPUMASK_OBJ_CLIP   = %00000100
PPUMASK_BG_ENABLE  = %00001000
PPUMASK_OBJ_ENABLE = %00010000
.ifndef REGION_PAL
PPUMASK_TINT_R     = %00100000
PPUMASK_TINT_G     = %01000000
.else
PPUMASK_TINT_G     = %00100000
PPUMASK_TINT_R     = %01000000
.endif
PPUMASK_TINT_B     = %10000000

PPUSTATUS = $2002

PPUSTATUS_VBLANK         = %10000000 ; unreliable for detecting vblank
PPUSTATUS_SPRITE0HIT     = %01000000
PPUSTATUS_SPRITEOVERFLOW = %00100000

OAMADDR = $2003
; Don't worry about $2004; let OAM_DMA do the work for you.
PPUSCROLL = $2005
PPUADDR = $2006
PPUDATA = $2007

OAM_DMA = $4014
SNDCHN = $4015
JOY1 = $4016
JOY2 = $4017 ; read only (see FRAMECNTR_CTRL)

KEY_A      = %10000000
KEY_B      = %01000000
KEY_SELECT = %00100000
KEY_START  = %00010000
KEY_UP     = %00001000
KEY_DOWN   = %00000100
KEY_LEFT   = %00000010
KEY_RIGHT  = %00000001

; APU registers
SQ1_VOL = $4000
SQ1_SWEEP = $4001
SQ1_LO = $4002
SQ1_HI = $4003

SQ2_VOL = $4004
SQ2_SWEEP = $4005
SQ2_LOW = $4006
SQ2_HI = $4007

TRI_LINEAR = $4008
TRI_LO = $400A
TRI_HI = $400B

NOISE_VOL = $400C
NOISE_LO = $400E
NOISE_HI = $400F

DMC_FREQ = $4010

DMC_IRQ        = %10000000
DMC_SAMPLELOOP = %01000000
DMC_RATE_MASK  = %00001111

DMC_RAW = $4011
DMC_START = $4012
DMC_LEN = $4013

FRAMECNTR_CTRL = $4017 ; write only (see JOY2)

FRAMECNTR_SYNC_MODE   = %10000000
FRAMECNTR_IRQ_DISABLE = %01000000

.endif
