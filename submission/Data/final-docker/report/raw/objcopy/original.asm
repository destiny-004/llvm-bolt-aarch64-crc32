
bin/objcopy:     file format elf64-littleaarch64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

0000000000425630 <bfd_fill_in_gnu_debuglink_section>:
  425630:	d2840a0c 	mov	x12, #0x2050                	// #8272
  425634:	cb2c63ff 	sub	sp, sp, x12
  425638:	f100003f 	cmp	x1, #0x0
  42563c:	fa401844 	ccmp	x2, #0x0, #0x4, ne	// ne = any
  425640:	a9007bfd 	stp	x29, x30, [sp]
  425644:	910003fd 	mov	x29, sp
  425648:	fa401804 	ccmp	x0, #0x0, #0x4, ne	// ne = any
  42564c:	54000b00 	b.eq	4257ac <bfd_fill_in_gnu_debuglink_section+0x17c>  // b.none
  425650:	a90153f3 	stp	x19, x20, [sp, #16]
  425654:	d2800013 	mov	x19, #0x0                   	// #0
  425658:	a9025bf5 	stp	x21, x22, [sp, #32]
  42565c:	aa0203f5 	mov	x21, x2
  425660:	aa0003f6 	mov	x22, x0
  425664:	aa0203e0 	mov	x0, x2
  425668:	a90363f7 	stp	x23, x24, [sp, #48]
  42566c:	aa0103f7 	mov	x23, x1
  425670:	f0000678 	adrp	x24, 4f4000 <__PRETTY_FUNCTION__.3+0x428>
  425674:	b0000581 	adrp	x1, 4d6000 <.LC26+0x3678>
  425678:	911dc318 	add	x24, x24, #0x770
  42567c:	913b4021 	add	x1, x1, #0xed0
  425680:	a9046bf9 	stp	x25, x26, [sp, #64]
  425684:	97ffe694 	bl	41f0d4 <_bfd_real_fopen>
  425688:	910143f9 	add	x25, sp, #0x50
  42568c:	aa0003f4 	mov	x20, x0
  425690:	b4000960 	cbz	x0, 4257bc <bfd_fill_in_gnu_debuglink_section+0x18c>
  425694:	aa1403e3 	mov	x3, x20
  425698:	aa1903e0 	mov	x0, x25
  42569c:	d2840002 	mov	x2, #0x2000                	// #8192
  4256a0:	d2800021 	mov	x1, #0x1                   	// #1
  4256a4:	97ff731b 	bl	402310 <fread@plt>
  4256a8:	b40002c0 	cbz	x0, 425700 <bfd_fill_in_gnu_debuglink_section+0xd0>
  4256ac:	d503201f 	nop
  4256b0:	8b000321 	add	x1, x25, x0
  4256b4:	d2407e64 	eor	x4, x19, #0xffffffff
  4256b8:	eb19003f 	cmp	x1, x25
  4256bc:	54000149 	b.ls	4256e4 <bfd_fill_in_gnu_debuglink_section+0xb4>  // b.plast
  4256c0:	aa1903e5 	mov	x5, x25
  4256c4:	d503201f 	nop
  4256c8:	384014a3 	ldrb	w3, [x5], #1
  4256cc:	ca040063 	eor	x3, x3, x4
  4256d0:	92401c63 	and	x3, x3, #0xff
  4256d4:	f8637b00 	ldr	x0, [x24, x3, lsl #3]
  4256d8:	ca442004 	eor	x4, x0, x4, lsr #8
  4256dc:	eb05003f 	cmp	x1, x5
  4256e0:	54ffff41 	b.ne	4256c8 <bfd_fill_in_gnu_debuglink_section+0x98>  // b.any
  4256e4:	2a2403f3 	mvn	w19, w4
  4256e8:	aa1403e3 	mov	x3, x20
  4256ec:	aa1903e0 	mov	x0, x25
  4256f0:	d2840002 	mov	x2, #0x2000                	// #8192
  4256f4:	d2800021 	mov	x1, #0x1                   	// #1
  4256f8:	97ff7306 	bl	402310 <fread@plt>
  4256fc:	b5fffda0 	cbnz	x0, 4256b0 <bfd_fill_in_gnu_debuglink_section+0x80>
  425700:	aa1403e0 	mov	x0, x20
  425704:	97ff725f 	bl	402080 <fclose@plt>
  425708:	aa1503e0 	mov	x0, x21
  42570c:	94028b9d 	bl	4c8580 <lbasename>
  425710:	aa0003f9 	mov	x25, x0
  425714:	97ff71f3 	bl	401ee0 <strlen@plt>
  425718:	91001018 	add	x24, x0, #0x4
  42571c:	aa0003f5 	mov	x21, x0
  425720:	927ef718 	and	x24, x24, #0xfffffffffffffffc
  425724:	9100131a 	add	x26, x24, #0x4
  425728:	aa1a03e0 	mov	x0, x26
  42572c:	97fff8e5 	bl	423ac0 <bfd_malloc>
  425730:	aa0003f4 	mov	x20, x0
  425734:	b4000540 	cbz	x0, 4257dc <bfd_fill_in_gnu_debuglink_section+0x1ac>
  425738:	aa1903e1 	mov	x1, x25
  42573c:	aa1503e2 	mov	x2, x21
  425740:	97ff71cc 	bl	401e70 <memcpy@plt>
  425744:	cb150302 	sub	x2, x24, x21
  425748:	52800001 	mov	w1, #0x0                   	// #0
  42574c:	8b150280 	add	x0, x20, x21
  425750:	97ff726c 	bl	402100 <memset@plt>
  425754:	f94006c2 	ldr	x2, [x22, #8]
  425758:	8b180281 	add	x1, x20, x24
  42575c:	aa1303e0 	mov	x0, x19
  425760:	f9402842 	ldr	x2, [x2, #80]
  425764:	d63f0040 	blr	x2
  425768:	aa1703e1 	mov	x1, x23
  42576c:	aa1a03e4 	mov	x4, x26
  425770:	aa1603e0 	mov	x0, x22
  425774:	aa1403e2 	mov	x2, x20
  425778:	d2800003 	mov	x3, #0x0                   	// #0
  42577c:	940004a1 	bl	426a00 <bfd_set_section_contents>
  425780:	2a0003e1 	mov	w1, w0
  425784:	12001c00 	and	w0, w0, #0xff
  425788:	36000361 	tbz	w1, #0, 4257f4 <bfd_fill_in_gnu_debuglink_section+0x1c4>
  42578c:	a94153f3 	ldp	x19, x20, [sp, #16]
  425790:	a9425bf5 	ldp	x21, x22, [sp, #32]
  425794:	a94363f7 	ldp	x23, x24, [sp, #48]
  425798:	a9446bf9 	ldp	x25, x26, [sp, #64]
  42579c:	d2840a0c 	mov	x12, #0x2050                	// #8272
  4257a0:	a9407bfd 	ldp	x29, x30, [sp]
  4257a4:	8b2c63ff 	add	sp, sp, x12
  4257a8:	d65f03c0 	ret
  4257ac:	528000a0 	mov	w0, #0x5                   	// #5
  4257b0:	97ffdfdd 	bl	41d724 <bfd_set_error>
  4257b4:	52800000 	mov	w0, #0x0                   	// #0
  4257b8:	17fffff9 	b	42579c <bfd_fill_in_gnu_debuglink_section+0x16c>
  4257bc:	52800020 	mov	w0, #0x1                   	// #1
  4257c0:	97ffdfd9 	bl	41d724 <bfd_set_error>
  4257c4:	a94153f3 	ldp	x19, x20, [sp, #16]
  4257c8:	52800000 	mov	w0, #0x0                   	// #0
  4257cc:	a9425bf5 	ldp	x21, x22, [sp, #32]
  4257d0:	a94363f7 	ldp	x23, x24, [sp, #48]
  4257d4:	a9446bf9 	ldp	x25, x26, [sp, #64]
  4257d8:	17fffff1 	b	42579c <bfd_fill_in_gnu_debuglink_section+0x16c>
  4257dc:	a94153f3 	ldp	x19, x20, [sp, #16]
  4257e0:	52800000 	mov	w0, #0x0                   	// #0
  4257e4:	a9425bf5 	ldp	x21, x22, [sp, #32]
  4257e8:	a94363f7 	ldp	x23, x24, [sp, #48]
  4257ec:	a9446bf9 	ldp	x25, x26, [sp, #64]
  4257f0:	17ffffeb 	b	42579c <bfd_fill_in_gnu_debuglink_section+0x16c>
  4257f4:	aa1403e0 	mov	x0, x20
  4257f8:	97ff72ca 	bl	402320 <free@plt>
  4257fc:	a94153f3 	ldp	x19, x20, [sp, #16]
  425800:	52800000 	mov	w0, #0x0                   	// #0
  425804:	a9425bf5 	ldp	x21, x22, [sp, #32]
  425808:	a94363f7 	ldp	x23, x24, [sp, #48]
  42580c:	a9446bf9 	ldp	x25, x26, [sp, #64]
  425810:	17ffffe3 	b	42579c <bfd_fill_in_gnu_debuglink_section+0x16c>

Disassembly of section .fini:
