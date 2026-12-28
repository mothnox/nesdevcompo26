; for now it's set up to use CHR-ROM, but we can switch over to CHR-RAM later if we decide we want to.
.segment "CHR"
	.incbin "obj/nes/bg.chr"

