
results/objcopy/slice8:     file format elf64-littleaarch64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .bolt.org.text:

Disassembly of section .fini:

Disassembly of section .text:

000000000080a340 <bfd_fill_in_gnu_debuglink_section>:
  80a340:	d2840a0c 	mov	x12, #0x2050                	// #8272
  80a344:	cb2c63ff 	sub	sp, sp, x12
  80a348:	f100003f 	cmp	x1, #0x0
  80a34c:	fa401844 	ccmp	x2, #0x0, #0x4, ne	// ne = any
  80a350:	a9007bfd 	stp	x29, x30, [sp]
  80a354:	910003fd 	mov	x29, sp
  80a358:	fa401804 	ccmp	x0, #0x0, #0x4, ne	// ne = any
  80a35c:	54000b20 	b.eq	80a4c0 <bfd_fill_in_gnu_debuglink_section+0x180>  // b.none
  80a360:	a90153f3 	stp	x19, x20, [sp, #16]
  80a364:	d2800013 	mov	x19, #0x0                   	// #0
  80a368:	a9025bf5 	stp	x21, x22, [sp, #32]
  80a36c:	aa0203f5 	mov	x21, x2
  80a370:	aa0003f6 	mov	x22, x0
  80a374:	aa0203e0 	mov	x0, x2
  80a378:	a90363f7 	stp	x23, x24, [sp, #48]
  80a37c:	aa0103f7 	mov	x23, x1
  80a380:	d0ffe758 	adrp	x24, 4f4000 <__PRETTY_FUNCTION__.3+0x428>
  80a384:	90ffe661 	adrp	x1, 4d6000 <.LC26+0x3678>
  80a388:	911dc318 	add	x24, x24, #0x770
  80a38c:	913b4021 	add	x1, x1, #0xed0
  80a390:	a9046bf9 	stp	x25, x26, [sp, #64]
  80a394:	97fffbfb 	bl	809380 <_bfd_real_fopen>
  80a398:	910143f9 	add	x25, sp, #0x50
  80a39c:	aa0003f4 	mov	x20, x0
  80a3a0:	b4000920 	cbz	x0, 80a4c4 <bfd_fill_in_gnu_debuglink_section+0x184>
  80a3a4:	aa1403e3 	mov	x3, x20
  80a3a8:	aa1903e0 	mov	x0, x25
  80a3ac:	d2840002 	mov	x2, #0x2000                	// #8192
  80a3b0:	d2800021 	mov	x1, #0x1                   	// #1
  80a3b4:	94003fa8 	bl	81a254 <__AArch64_forward_ADRPThunk_fread@PLT_22>
  80a3b8:	b40001c0 	cbz	x0, 80a3f0 <bfd_fill_in_gnu_debuglink_section+0xb0>
  80a3bc:	14000008 	b	80a3dc <bfd_fill_in_gnu_debuglink_section+0x9c>
  80a3c0:	2a2403f3 	mvn	w19, w4
  80a3c4:	aa1403e3 	mov	x3, x20
  80a3c8:	aa1903e0 	mov	x0, x25
  80a3cc:	d2840002 	mov	x2, #0x2000                	// #8192
  80a3d0:	d2800021 	mov	x1, #0x1                   	// #1
  80a3d4:	94003fa0 	bl	81a254 <__AArch64_forward_ADRPThunk_fread@PLT_22>
  80a3d8:	b40000c0 	cbz	x0, 80a3f0 <bfd_fill_in_gnu_debuglink_section+0xb0>
  80a3dc:	8b000321 	add	x1, x25, x0
  80a3e0:	d2407e64 	eor	x4, x19, #0xffffffff
  80a3e4:	eb19003f 	cmp	x1, x25
  80a3e8:	54fffec9 	b.ls	80a3c0 <bfd_fill_in_gnu_debuglink_section+0x80>  // b.plast
  80a3ec:	1400002c 	b	80a49c <bfd_fill_in_gnu_debuglink_section+0x15c>
  80a3f0:	aa1403e0 	mov	x0, x20
  80a3f4:	94004010 	bl	81a434 <__AArch64_forward_ADRPThunk_fclose@PLT_62>
  80a3f8:	aa1503e0 	mov	x0, x21
  80a3fc:	94000035 	bl	80a4d0 <lbasename>
  80a400:	aa0003f9 	mov	x25, x0
  80a404:	94003f5e 	bl	81a17c <__AArch64_forward_ADRPThunk_strlen@PLT_4>
  80a408:	91001018 	add	x24, x0, #0x4
  80a40c:	aa0003f5 	mov	x21, x0
  80a410:	927ef718 	and	x24, x24, #0xfffffffffffffffc
  80a414:	9100131a 	add	x26, x24, #0x4
  80a418:	aa1a03e0 	mov	x0, x26
  80a41c:	97ffda79 	bl	800e00 <bfd_malloc>
  80a420:	aa0003f4 	mov	x20, x0
  80a424:	b4000520 	cbz	x0, 80a4c8 <bfd_fill_in_gnu_debuglink_section+0x188>
  80a428:	aa1903e1 	mov	x1, x25
  80a42c:	aa1503e2 	mov	x2, x21
  80a430:	94003f5c 	bl	81a1a0 <__AArch64_forward_ADRPThunk_memcpy@PLT_7>
  80a434:	cb150302 	sub	x2, x24, x21
  80a438:	52800001 	mov	w1, #0x0                   	// #0
  80a43c:	8b150280 	add	x0, x20, x21
  80a440:	94003f5b 	bl	81a1ac <__AArch64_forward_ADRPThunk_memset@PLT_8>
  80a444:	f94006c2 	ldr	x2, [x22, #8]
  80a448:	8b180281 	add	x1, x20, x24
  80a44c:	aa1303e0 	mov	x0, x19
  80a450:	f9402842 	ldr	x2, [x2, #80]
  80a454:	d63f0040 	blr	x2
  80a458:	aa1703e1 	mov	x1, x23
  80a45c:	aa1a03e4 	mov	x4, x26
  80a460:	aa1603e0 	mov	x0, x22
  80a464:	aa1403e2 	mov	x2, x20
  80a468:	d2800003 	mov	x3, #0x0                   	// #0
  80a46c:	97ffddf5 	bl	801c40 <bfd_set_section_contents>
  80a470:	2a0003e1 	mov	w1, w0
  80a474:	12001c00 	and	w0, w0, #0xff
  80a478:	360002a1 	tbz	w1, #0, 80a4cc <bfd_fill_in_gnu_debuglink_section+0x18c>
  80a47c:	a94153f3 	ldp	x19, x20, [sp, #16]
  80a480:	a9425bf5 	ldp	x21, x22, [sp, #32]
  80a484:	a94363f7 	ldp	x23, x24, [sp, #48]
  80a488:	a9446bf9 	ldp	x25, x26, [sp, #64]
  80a48c:	d2840a0c 	mov	x12, #0x2050                	// #8272
  80a490:	a9407bfd 	ldp	x29, x30, [sp]
  80a494:	8b2c63ff 	add	sp, sp, x12
  80a498:	d65f03c0 	ret
  80a49c:	aa1903e5 	mov	x5, x25
  80a4a0:	384014a3 	ldrb	w3, [x5], #1
  80a4a4:	ca040063 	eor	x3, x3, x4
  80a4a8:	92401c63 	and	x3, x3, #0xff
  80a4ac:	f8637b00 	ldr	x0, [x24, x3, lsl #3]
  80a4b0:	ca442004 	eor	x4, x0, x4, lsr #8
  80a4b4:	eb05003f 	cmp	x1, x5
  80a4b8:	54ffff41 	b.ne	80a4a0 <bfd_fill_in_gnu_debuglink_section+0x160>  // b.any
  80a4bc:	17ffffc1 	b	80a3c0 <bfd_fill_in_gnu_debuglink_section+0x80>
  80a4c0:	140034b0 	b	817780 <bfd_fill_in_gnu_debuglink_section.cold.0>
  80a4c4:	140034b3 	b	817790 <bfd_fill_in_gnu_debuglink_section.cold.0+0x10>
  80a4c8:	140034ba 	b	8177b0 <bfd_fill_in_gnu_debuglink_section.cold.0+0x30>
  80a4cc:	140034bf 	b	8177c8 <bfd_fill_in_gnu_debuglink_section.cold.0+0x48>

Disassembly of section .text.cold:
