
bin/gzip14:     file format elf64-littleaarch64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

000000000040b590 <crc32_update_no_xor>:
  40b590:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
  40b594:	f27df04b 	ands	x11, x2, #0xfffffffffffffff8
  40b598:	910003fd 	mov	x29, sp
  40b59c:	a90153f3 	stp	x19, x20, [sp, #16]
  40b5a0:	2a0003f3 	mov	w19, w0
  40b5a4:	540009c0 	b.eq	40b6dc <crc32_update_no_xor+0x14c>  // b.none
  40b5a8:	f0000003 	adrp	x3, 40e000 <configuration_table+0x20>
  40b5ac:	91214063 	add	x3, x3, #0x850
  40b5b0:	d2800005 	mov	x5, #0x0                   	// #0
  40b5b4:	d503201f 	nop
  40b5b8:	f8656824 	ldr	x4, [x1, x5]
  40b5bc:	2a1303e0 	mov	w0, w19
  40b5c0:	910020a5 	add	x5, x5, #0x8
  40b5c4:	ca040000 	eor	x0, x0, x4
  40b5c8:	92401c08 	and	x8, x0, #0xff
  40b5cc:	d370dc04 	ubfx	x4, x0, #48, #8
  40b5d0:	d368bc0a 	ubfx	x10, x0, #40, #8
  40b5d4:	9108014a 	add	x10, x10, #0x200
  40b5d8:	911c0108 	add	x8, x8, #0x700
  40b5dc:	d378fc0d 	lsr	x13, x0, #56
  40b5e0:	91040084 	add	x4, x4, #0x100
  40b5e4:	d3609c07 	ubfx	x7, x0, #32, #8
  40b5e8:	53187c09 	lsr	w9, w0, #24
  40b5ec:	d3505c06 	ubfx	x6, x0, #16, #8
  40b5f0:	910c00e7 	add	x7, x7, #0x300
  40b5f4:	91100129 	add	x9, x9, #0x400
  40b5f8:	d3483c00 	ubfx	x0, x0, #8, #8
  40b5fc:	b86a786c 	ldr	w12, [x3, x10, lsl #2]
  40b600:	91180000 	add	x0, x0, #0x600
  40b604:	b868786a 	ldr	w10, [x3, x8, lsl #2]
  40b608:	911400c6 	add	x6, x6, #0x500
  40b60c:	b8647864 	ldr	w4, [x3, x4, lsl #2]
  40b610:	b86d7868 	ldr	w8, [x3, x13, lsl #2]
  40b614:	b8677867 	ldr	w7, [x3, x7, lsl #2]
  40b618:	4a0c0084 	eor	w4, w4, w12
  40b61c:	4a0a0108 	eor	w8, w8, w10
  40b620:	b8697869 	ldr	w9, [x3, x9, lsl #2]
  40b624:	4a080084 	eor	w4, w4, w8
  40b628:	b8667866 	ldr	w6, [x3, x6, lsl #2]
  40b62c:	b8607868 	ldr	w8, [x3, x0, lsl #2]
  40b630:	4a0900e0 	eor	w0, w7, w9
  40b634:	4a000080 	eor	w0, w4, w0
  40b638:	4a0800c4 	eor	w4, w6, w8
  40b63c:	4a040013 	eor	w19, w0, w4
  40b640:	eb05017f 	cmp	x11, x5
  40b644:	54fffba8 	b.hi	40b5b8 <crc32_update_no_xor+0x28>  // b.pmore
  40b648:	eb05005f 	cmp	x2, x5
  40b64c:	540000a8 	b.hi	40b660 <crc32_update_no_xor+0xd0>  // b.pmore
  40b650:	2a1303e0 	mov	w0, w19
  40b654:	a94153f3 	ldp	x19, x20, [sp, #16]
  40b658:	a8c37bfd 	ldp	x29, x30, [sp], #48
  40b65c:	d65f03c0 	ret
  40b660:	cb050054 	sub	x20, x2, x5
  40b664:	8b050021 	add	x1, x1, x5
  40b668:	d2800103 	mov	x3, #0x8                   	// #8
  40b66c:	aa1403e2 	mov	x2, x20
  40b670:	9100a3e0 	add	x0, sp, #0x28
  40b674:	97ffd86b 	bl	401820 <__memcpy_chk@plt>
  40b678:	f94017e0 	ldr	x0, [sp, #40]
  40b67c:	531d7281 	lsl	w1, w20, #3
  40b680:	d1000684 	sub	x4, x20, #0x1
  40b684:	f100129f 	cmp	x20, #0x4
  40b688:	2a1303e5 	mov	w5, w19
  40b68c:	f0000003 	adrp	x3, 40e000 <configuration_table+0x20>
  40b690:	1ac12673 	lsr	w19, w19, w1
  40b694:	531d7084 	lsl	w4, w4, #3
  40b698:	1a9f3273 	csel	w19, w19, wzr, cc	// cc = lo, ul, last
  40b69c:	91214063 	add	x3, x3, #0x850
  40b6a0:	ca0000a5 	eor	x5, x5, x0
  40b6a4:	d2800000 	mov	x0, #0x0                   	// #0
  40b6a8:	d378dc02 	lsl	x2, x0, #8
  40b6ac:	9ac424a1 	lsr	x1, x5, x4
  40b6b0:	8b210041 	add	x1, x2, w1, uxtb
  40b6b4:	91000400 	add	x0, x0, #0x1
  40b6b8:	51002084 	sub	w4, w4, #0x8
  40b6bc:	b8617861 	ldr	w1, [x3, x1, lsl #2]
  40b6c0:	4a010273 	eor	w19, w19, w1
  40b6c4:	eb00029f 	cmp	x20, x0
  40b6c8:	54ffff01 	b.ne	40b6a8 <crc32_update_no_xor+0x118>  // b.any
  40b6cc:	2a1303e0 	mov	w0, w19
  40b6d0:	a94153f3 	ldp	x19, x20, [sp, #16]
  40b6d4:	a8c37bfd 	ldp	x29, x30, [sp], #48
  40b6d8:	d65f03c0 	ret
  40b6dc:	d2800005 	mov	x5, #0x0                   	// #0
  40b6e0:	17ffffda 	b	40b648 <crc32_update_no_xor+0xb8>

Disassembly of section .fini:
