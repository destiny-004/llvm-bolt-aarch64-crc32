
results/gcc-native/off:     file format elf64-littleaarch64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .bolt.org.text:

Disassembly of section .fini:

Disassembly of section .text:

0000000000800754 <crc32>:
  800754:	d288060c 	mov	x12, #0x4030                	// #16432
  800758:	cb2c63ff 	sub	sp, sp, x12
  80075c:	a9007bfd 	stp	x29, x30, [sp]
  800760:	910003fd 	mov	x29, sp
  800764:	a90153f3 	stp	x19, x20, [sp, #16]
  800768:	2a0003f3 	mov	w19, w0
  80076c:	aa0103f4 	mov	x20, x1
  800770:	f90013f5 	str	x21, [sp, #32]
  800774:	12800015 	mov	w21, #0xffffffff            	// #-1
  800778:	d2880002 	mov	x2, #0x4000                	// #16384
  80077c:	9100c3e1 	add	x1, sp, #0x30
  800780:	2a1303e0 	mov	w0, w19
  800784:	940001fd 	bl	800f78 <__AArch64_forward_ADRPThunk_read@PLT_33>
  800788:	7100001f 	cmp	w0, #0x0
  80078c:	5400030b 	b.lt	8007ec <crc32+0x98>  // b.tstop
  800790:	540001e0 	b.eq	8007cc <crc32+0x78>  // b.none
  800794:	51000403 	sub	w3, w0, #0x1
  800798:	f0ffe004 	adrp	x4, 403000 <_IO_stdin_used+0xa0>
  80079c:	9100c3e0 	add	x0, sp, #0x30
  8007a0:	91000463 	add	x3, x3, #0x1
  8007a4:	911f4084 	add	x4, x4, #0x7d0
  8007a8:	8b030003 	add	x3, x0, x3
  8007ac:	38401402 	ldrb	w2, [x0], #1
  8007b0:	4a150042 	eor	w2, w2, w21
  8007b4:	92401c42 	and	x2, x2, #0xff
  8007b8:	b8627881 	ldr	w1, [x4, x2, lsl #2]
  8007bc:	4a552035 	eor	w21, w1, w21, lsr #8
  8007c0:	eb00007f 	cmp	x3, x0
  8007c4:	54ffff41 	b.ne	8007ac <crc32+0x58>  // b.any
  8007c8:	17ffffec 	b	800778 <crc32+0x24>
  8007cc:	2a3503f5 	mvn	w21, w21
  8007d0:	d288060c 	mov	x12, #0x4030                	// #16432
  8007d4:	a9407bfd 	ldp	x29, x30, [sp]
  8007d8:	b9000295 	str	w21, [x20]
  8007dc:	a94153f3 	ldp	x19, x20, [sp, #16]
  8007e0:	f94013f5 	ldr	x21, [sp, #32]
  8007e4:	8b2c63ff 	add	sp, sp, x12
  8007e8:	d65f03c0 	ret
  8007ec:	14000157 	b	800d48 <crc32.cold.0>

Disassembly of section .text.cold:
