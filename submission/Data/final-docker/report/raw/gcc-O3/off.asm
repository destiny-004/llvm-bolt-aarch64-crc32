
results/gcc-O3/off:     file format elf64-littleaarch64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .bolt.org.text:

Disassembly of section .fini:

Disassembly of section .text:

0000000000800718 <crc32>:
  800718:	d288060c 	mov	x12, #0x4030                	// #16432
  80071c:	cb2c63ff 	sub	sp, sp, x12
  800720:	a9007bfd 	stp	x29, x30, [sp]
  800724:	910003fd 	mov	x29, sp
  800728:	a90153f3 	stp	x19, x20, [sp, #16]
  80072c:	2a0003f3 	mov	w19, w0
  800730:	aa0103f4 	mov	x20, x1
  800734:	f90013f5 	str	x21, [sp, #32]
  800738:	12800015 	mov	w21, #0xffffffff            	// #-1
  80073c:	9100c3e1 	add	x1, sp, #0x30
  800740:	2a1303e0 	mov	w0, w19
  800744:	d2880002 	mov	x2, #0x4000                	// #16384
  800748:	940001fc 	bl	800f38 <__AArch64_forward_ADRPThunk_read@PLT_33>
  80074c:	7100001f 	cmp	w0, #0x0
  800750:	5400030b 	b.lt	8007b0 <crc32+0x98>  // b.tstop
  800754:	540001e0 	b.eq	800790 <crc32+0x78>  // b.none
  800758:	51000403 	sub	w3, w0, #0x1
  80075c:	9100c3e0 	add	x0, sp, #0x30
  800760:	91000463 	add	x3, x3, #0x1
  800764:	f0ffe004 	adrp	x4, 403000 <_IO_stdin_used+0x90>
  800768:	8b030003 	add	x3, x0, x3
  80076c:	911f8084 	add	x4, x4, #0x7e0
  800770:	38401402 	ldrb	w2, [x0], #1
  800774:	4a150042 	eor	w2, w2, w21
  800778:	92401c42 	and	x2, x2, #0xff
  80077c:	b8627881 	ldr	w1, [x4, x2, lsl #2]
  800780:	4a552035 	eor	w21, w1, w21, lsr #8
  800784:	eb03001f 	cmp	x0, x3
  800788:	54ffff41 	b.ne	800770 <crc32+0x58>  // b.any
  80078c:	17ffffec 	b	80073c <crc32+0x24>
  800790:	2a3503f5 	mvn	w21, w21
  800794:	b9000295 	str	w21, [x20]
  800798:	a9407bfd 	ldp	x29, x30, [sp]
  80079c:	d288060c 	mov	x12, #0x4030                	// #16432
  8007a0:	a94153f3 	ldp	x19, x20, [sp, #16]
  8007a4:	f94013f5 	ldr	x21, [sp, #32]
  8007a8:	8b2c63ff 	add	sp, sp, x12
  8007ac:	d65f03c0 	ret
  8007b0:	14000156 	b	800d08 <crc32.cold.0>

Disassembly of section .text.cold:
