
results/gzip14/slice8:     file format elf64-littleaarch64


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
  8012f0:	540005c0 	b.eq	8013a8 <crc32_update_no_xor+0xcc>  // b.none
  8012f4:	b0ffe063 	adrp	x3, 40e000 <configuration_table+0x20>
  8012f8:	91214063 	add	x3, x3, #0x850
  8012fc:	d2800005 	mov	x5, #0x0                   	// #0
  801300:	f8656824 	ldr	x4, [x1, x5]
  801304:	9ac44e73 	crc32x	w19, w19, x4
  801308:	910020a5 	add	x5, x5, #0x8
  80130c:	eb05017f 	cmp	x11, x5
  801310:	54ffff88 	b.hi	801300 <crc32_update_no_xor+0x24>  // b.pmore
  801314:	eb05005f 	cmp	x2, x5
  801318:	540000a8 	b.hi	80132c <crc32_update_no_xor+0x50>  // b.pmore
  80131c:	2a1303e0 	mov	w0, w19
  801320:	a94153f3 	ldp	x19, x20, [sp, #16]
  801324:	a8c37bfd 	ldp	x29, x30, [sp], #48
  801328:	d65f03c0 	ret
  80132c:	cb050054 	sub	x20, x2, x5
  801330:	8b050021 	add	x1, x1, x5
  801334:	d2800103 	mov	x3, #0x8                   	// #8
  801338:	aa1403e2 	mov	x2, x20
  80133c:	9100a3e0 	add	x0, sp, #0x28
  801340:	94000a3f 	bl	803c3c <__AArch64_forward_ADRPThunk___memcpy_chk@PLT_31>
  801344:	f94017e0 	ldr	x0, [sp, #40]
  801348:	531d7281 	lsl	w1, w20, #3
  80134c:	d1000684 	sub	x4, x20, #0x1
  801350:	f100129f 	cmp	x20, #0x4
  801354:	2a1303e5 	mov	w5, w19
  801358:	b0ffe063 	adrp	x3, 40e000 <configuration_table+0x20>
  80135c:	1ac12673 	lsr	w19, w19, w1
  801360:	531d7084 	lsl	w4, w4, #3
  801364:	1a9f3273 	csel	w19, w19, wzr, cc	// cc = lo, ul, last
  801368:	91214063 	add	x3, x3, #0x850
  80136c:	ca0000a5 	eor	x5, x5, x0
  801370:	d2800000 	mov	x0, #0x0                   	// #0
  801374:	d378dc02 	lsl	x2, x0, #8
  801378:	9ac424a1 	lsr	x1, x5, x4
  80137c:	8b210041 	add	x1, x2, w1, uxtb
  801380:	91000400 	add	x0, x0, #0x1
  801384:	51002084 	sub	w4, w4, #0x8
  801388:	b8617861 	ldr	w1, [x3, x1, lsl #2]
  80138c:	4a010273 	eor	w19, w19, w1
  801390:	eb00029f 	cmp	x20, x0
  801394:	54ffff01 	b.ne	801374 <crc32_update_no_xor+0x98>  // b.any
  801398:	2a1303e0 	mov	w0, w19
  80139c:	a94153f3 	ldp	x19, x20, [sp, #16]
  8013a0:	a8c37bfd 	ldp	x29, x30, [sp], #48
  8013a4:	d65f03c0 	ret
  8013a8:	d2800005 	mov	x5, #0x0                   	// #0
  8013ac:	17ffffda 	b	801314 <crc32_update_no_xor+0x38>

Disassembly of section .text.cold:
