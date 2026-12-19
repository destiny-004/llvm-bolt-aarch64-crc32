
results/gzip/byte:     file format elf64-littleaarch64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .bolt.org.text:

Disassembly of section .fini:

Disassembly of section .text:

0000000000800500 <flush_window>:
  800500:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
  800504:	910003fd 	mov	x29, sp
  800508:	f9000bf3 	str	x19, [sp, #16]
  80050c:	f0ffe193 	adrp	x19, 433000 <dfname+0x240>
  800510:	b941e262 	ldr	w2, [x19, #480]
  800514:	340002e2 	cbz	w2, 800570 <flush_window+0x70>
  800518:	90ffe187 	adrp	x7, 430000 <memcpy@GLIBC_2.17>
  80051c:	90ffe2a1 	adrp	x1, 454000 <window>
  800520:	91000021 	add	x1, x1, #0x0
  800524:	d0ffe065 	adrp	x5, 40e000 <_IO_stdin_used+0xfc0>
  800528:	f94308e3 	ldr	x3, [x7, #1552]
  80052c:	8b224026 	add	x6, x1, w2, uxtw
  800530:	aa0103e4 	mov	x4, x1
  800534:	9134c0a5 	add	x5, x5, #0xd30
  800538:	38401480 	ldrb	w0, [x4], #1
  80053c:	4a030000 	eor	w0, w0, w3
  800540:	1ac043e0 	crc32b	w0, wzr, w0
  800544:	ca432003 	eor	x3, x0, x3, lsr #8
  800548:	eb06009f 	cmp	x4, x6
  80054c:	54ffff61 	b.ne	800538 <flush_window+0x38>  // b.any
  800550:	f0ffe180 	adrp	x0, 433000 <dfname+0x240>
  800554:	f90308e3 	str	x3, [x7, #1552]
  800558:	b941cc00 	ldr	w0, [x0, #460]
  80055c:	94000009 	bl	800580 <write_buf>
  800560:	b901e27f 	str	wzr, [x19, #480]
  800564:	f9400bf3 	ldr	x19, [sp, #16]
  800568:	a8c27bfd 	ldp	x29, x30, [sp], #32
  80056c:	d65f03c0 	ret
  800570:	14000694 	b	801fc0 <flush_window.cold.0>

Disassembly of section .text.cold:
