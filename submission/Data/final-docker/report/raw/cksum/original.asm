
bin/cksum:     file format elf64-littleaarch64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

0000000000407630 <crc32_update_no_xor>:
  407630:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
  407634:	f27df04b 	ands	x11, x2, #0xfffffffffffffff8
  407638:	910003fd 	mov	x29, sp
  40763c:	a90153f3 	stp	x19, x20, [sp, #16]
  407640:	2a0003f3 	mov	w19, w0
  407644:	540009c0 	b.eq	40777c <crc32_update_no_xor+0x14c>  // b.none
  407648:	f0000063 	adrp	x3, 416000 <base64_to_int+0xe0>
  40764c:	91018063 	add	x3, x3, #0x60
  407650:	d2800005 	mov	x5, #0x0                   	// #0
  407654:	d503201f 	nop
  407658:	f8656824 	ldr	x4, [x1, x5]
  40765c:	2a1303e0 	mov	w0, w19
  407660:	910020a5 	add	x5, x5, #0x8
  407664:	ca040000 	eor	x0, x0, x4
  407668:	92401c08 	and	x8, x0, #0xff
  40766c:	d370dc04 	ubfx	x4, x0, #48, #8
  407670:	d368bc0a 	ubfx	x10, x0, #40, #8
  407674:	9108014a 	add	x10, x10, #0x200
  407678:	911c0108 	add	x8, x8, #0x700
  40767c:	d378fc0d 	lsr	x13, x0, #56
  407680:	91040084 	add	x4, x4, #0x100
  407684:	d3609c07 	ubfx	x7, x0, #32, #8
  407688:	53187c09 	lsr	w9, w0, #24
  40768c:	d3505c06 	ubfx	x6, x0, #16, #8
  407690:	910c00e7 	add	x7, x7, #0x300
  407694:	91100129 	add	x9, x9, #0x400
  407698:	d3483c00 	ubfx	x0, x0, #8, #8
  40769c:	b86a786c 	ldr	w12, [x3, x10, lsl #2]
  4076a0:	91180000 	add	x0, x0, #0x600
  4076a4:	b868786a 	ldr	w10, [x3, x8, lsl #2]
  4076a8:	911400c6 	add	x6, x6, #0x500
  4076ac:	b8647864 	ldr	w4, [x3, x4, lsl #2]
  4076b0:	b86d7868 	ldr	w8, [x3, x13, lsl #2]
  4076b4:	b8677867 	ldr	w7, [x3, x7, lsl #2]
  4076b8:	4a0c0084 	eor	w4, w4, w12
  4076bc:	4a0a0108 	eor	w8, w8, w10
  4076c0:	b8697869 	ldr	w9, [x3, x9, lsl #2]
  4076c4:	4a080084 	eor	w4, w4, w8
  4076c8:	b8667866 	ldr	w6, [x3, x6, lsl #2]
  4076cc:	b8607868 	ldr	w8, [x3, x0, lsl #2]
  4076d0:	4a0900e0 	eor	w0, w7, w9
  4076d4:	4a000080 	eor	w0, w4, w0
  4076d8:	4a0800c4 	eor	w4, w6, w8
  4076dc:	4a040013 	eor	w19, w0, w4
  4076e0:	eb05017f 	cmp	x11, x5
  4076e4:	54fffba8 	b.hi	407658 <crc32_update_no_xor+0x28>  // b.pmore
  4076e8:	eb05005f 	cmp	x2, x5
  4076ec:	540000a8 	b.hi	407700 <crc32_update_no_xor+0xd0>  // b.pmore
  4076f0:	2a1303e0 	mov	w0, w19
  4076f4:	a94153f3 	ldp	x19, x20, [sp, #16]
  4076f8:	a8c37bfd 	ldp	x29, x30, [sp], #48
  4076fc:	d65f03c0 	ret
  407700:	cb050054 	sub	x20, x2, x5
  407704:	8b050021 	add	x1, x1, x5
  407708:	d2800103 	mov	x3, #0x8                   	// #8
  40770c:	aa1403e2 	mov	x2, x20
  407710:	9100a3e0 	add	x0, sp, #0x28
  407714:	97ffea2b 	bl	401fc0 <__memcpy_chk@plt>
  407718:	f94017e0 	ldr	x0, [sp, #40]
  40771c:	531d7281 	lsl	w1, w20, #3
  407720:	d1000684 	sub	x4, x20, #0x1
  407724:	f100129f 	cmp	x20, #0x4
  407728:	2a1303e5 	mov	w5, w19
  40772c:	f0000063 	adrp	x3, 416000 <base64_to_int+0xe0>
  407730:	1ac12673 	lsr	w19, w19, w1
  407734:	531d7084 	lsl	w4, w4, #3
  407738:	1a9f3273 	csel	w19, w19, wzr, cc	// cc = lo, ul, last
  40773c:	91018063 	add	x3, x3, #0x60
  407740:	ca0000a5 	eor	x5, x5, x0
  407744:	d2800000 	mov	x0, #0x0                   	// #0
  407748:	d378dc02 	lsl	x2, x0, #8
  40774c:	9ac424a1 	lsr	x1, x5, x4
  407750:	8b210041 	add	x1, x2, w1, uxtb
  407754:	91000400 	add	x0, x0, #0x1
  407758:	51002084 	sub	w4, w4, #0x8
  40775c:	b8617861 	ldr	w1, [x3, x1, lsl #2]
  407760:	4a010273 	eor	w19, w19, w1
  407764:	eb00029f 	cmp	x20, x0
  407768:	54ffff01 	b.ne	407748 <crc32_update_no_xor+0x118>  // b.any
  40776c:	2a1303e0 	mov	w0, w19
  407770:	a94153f3 	ldp	x19, x20, [sp, #16]
  407774:	a8c37bfd 	ldp	x29, x30, [sp], #48
  407778:	d65f03c0 	ret
  40777c:	d2800005 	mov	x5, #0x0                   	// #0
  407780:	17ffffda 	b	4076e8 <crc32_update_no_xor+0xb8>

Disassembly of section .fini:
