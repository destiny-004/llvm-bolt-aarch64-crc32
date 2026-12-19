
results/gzip14/byte:     file format elf64-littleaarch64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .bolt.org.text:

Disassembly of section .fini:

Disassembly of section .text:

00000000008012dc <crc32_update_no_xor>:
  8012dc:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
  8012e0:	f27df04b 	ands	x11, x2, #0xfffffffffffffff8
  8012e4:	910003fd 	mov	x29, sp
  8012e8:	a90153f3 	stp	x19, x20, [sp, #16]
  8012ec:	2a0003f3 	mov	w19, w0
  8012f0:	540009a0 	b.eq	801424 <crc32_update_no_xor+0x148>  // b.none
  8012f4:	b0ffe063 	adrp	x3, 40e000 <configuration_table+0x20>
  8012f8:	91214063 	add	x3, x3, #0x850
  8012fc:	d2800005 	mov	x5, #0x0                   	// #0
  801300:	f8656824 	ldr	x4, [x1, x5]
  801304:	2a1303e0 	mov	w0, w19
  801308:	910020a5 	add	x5, x5, #0x8
  80130c:	ca040000 	eor	x0, x0, x4
  801310:	92401c08 	and	x8, x0, #0xff
  801314:	d370dc04 	ubfx	x4, x0, #48, #8
  801318:	d368bc0a 	ubfx	x10, x0, #40, #8
  80131c:	9108014a 	add	x10, x10, #0x200
  801320:	911c0108 	add	x8, x8, #0x700
  801324:	d378fc0d 	lsr	x13, x0, #56
  801328:	91040084 	add	x4, x4, #0x100
  80132c:	d3609c07 	ubfx	x7, x0, #32, #8
  801330:	53187c09 	lsr	w9, w0, #24
  801334:	d3505c06 	ubfx	x6, x0, #16, #8
  801338:	910c00e7 	add	x7, x7, #0x300
  80133c:	91100129 	add	x9, x9, #0x400
  801340:	d3483c00 	ubfx	x0, x0, #8, #8
  801344:	b86a786c 	ldr	w12, [x3, x10, lsl #2]
  801348:	91180000 	add	x0, x0, #0x600
  80134c:	b868786a 	ldr	w10, [x3, x8, lsl #2]
  801350:	911400c6 	add	x6, x6, #0x500
  801354:	b8647864 	ldr	w4, [x3, x4, lsl #2]
  801358:	b86d7868 	ldr	w8, [x3, x13, lsl #2]
  80135c:	b8677867 	ldr	w7, [x3, x7, lsl #2]
  801360:	4a0c0084 	eor	w4, w4, w12
  801364:	4a0a0108 	eor	w8, w8, w10
  801368:	b8697869 	ldr	w9, [x3, x9, lsl #2]
  80136c:	4a080084 	eor	w4, w4, w8
  801370:	b8667866 	ldr	w6, [x3, x6, lsl #2]
  801374:	b8607868 	ldr	w8, [x3, x0, lsl #2]
  801378:	4a0900e0 	eor	w0, w7, w9
  80137c:	4a000080 	eor	w0, w4, w0
  801380:	4a0800c4 	eor	w4, w6, w8
  801384:	4a040013 	eor	w19, w0, w4
  801388:	eb05017f 	cmp	x11, x5
  80138c:	54fffba8 	b.hi	801300 <crc32_update_no_xor+0x24>  // b.pmore
  801390:	eb05005f 	cmp	x2, x5
  801394:	540000a8 	b.hi	8013a8 <crc32_update_no_xor+0xcc>  // b.pmore
  801398:	2a1303e0 	mov	w0, w19
  80139c:	a94153f3 	ldp	x19, x20, [sp, #16]
  8013a0:	a8c37bfd 	ldp	x29, x30, [sp], #48
  8013a4:	d65f03c0 	ret
  8013a8:	cb050054 	sub	x20, x2, x5
  8013ac:	8b050021 	add	x1, x1, x5
  8013b0:	d2800103 	mov	x3, #0x8                   	// #8
  8013b4:	aa1403e2 	mov	x2, x20
  8013b8:	9100a3e0 	add	x0, sp, #0x28
  8013bc:	94000a40 	bl	803cbc <__AArch64_forward_ADRPThunk___memcpy_chk@PLT_31>
  8013c0:	f94017e0 	ldr	x0, [sp, #40]
  8013c4:	531d7281 	lsl	w1, w20, #3
  8013c8:	d1000684 	sub	x4, x20, #0x1
  8013cc:	f100129f 	cmp	x20, #0x4
  8013d0:	2a1303e5 	mov	w5, w19
  8013d4:	b0ffe063 	adrp	x3, 40e000 <configuration_table+0x20>
  8013d8:	1ac12673 	lsr	w19, w19, w1
  8013dc:	531d7084 	lsl	w4, w4, #3
  8013e0:	1a9f3273 	csel	w19, w19, wzr, cc	// cc = lo, ul, last
  8013e4:	91214063 	add	x3, x3, #0x850
  8013e8:	ca0000a5 	eor	x5, x5, x0
  8013ec:	d2800000 	mov	x0, #0x0                   	// #0
  8013f0:	d378dc02 	lsl	x2, x0, #8
  8013f4:	9ac424a1 	lsr	x1, x5, x4
  8013f8:	8b210041 	add	x1, x2, w1, uxtb
  8013fc:	91000400 	add	x0, x0, #0x1
  801400:	51002084 	sub	w4, w4, #0x8
  801404:	b8617861 	ldr	w1, [x3, x1, lsl #2]
  801408:	4a010273 	eor	w19, w19, w1
  80140c:	eb00029f 	cmp	x20, x0
  801410:	54ffff01 	b.ne	8013f0 <crc32_update_no_xor+0x114>  // b.any
  801414:	2a1303e0 	mov	w0, w19
  801418:	a94153f3 	ldp	x19, x20, [sp, #16]
  80141c:	a8c37bfd 	ldp	x29, x30, [sp], #48
  801420:	d65f03c0 	ret
  801424:	d2800005 	mov	x5, #0x0                   	// #0
  801428:	17ffffda 	b	801390 <crc32_update_no_xor+0xb4>

Disassembly of section .text.cold:
