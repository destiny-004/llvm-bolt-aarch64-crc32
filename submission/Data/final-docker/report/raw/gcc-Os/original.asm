
bin/gcc-Os:     file format elf64-littleaarch64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

00000000004019b0 <crc32>:
  4019b0:	d288060c 	mov	x12, #0x4030                	// #16432
  4019b4:	cb2c63ff 	sub	sp, sp, x12
  4019b8:	a9007bfd 	stp	x29, x30, [sp]
  4019bc:	910003fd 	mov	x29, sp
  4019c0:	a90153f3 	stp	x19, x20, [sp, #16]
  4019c4:	aa0103f4 	mov	x20, x1
  4019c8:	12800013 	mov	w19, #0xffffffff            	// #-1
  4019cc:	f90013f5 	str	x21, [sp, #32]
  4019d0:	2a0003f5 	mov	w21, w0
  4019d4:	9100c3e1 	add	x1, sp, #0x30
  4019d8:	2a1503e0 	mov	w0, w21
  4019dc:	d2880002 	mov	x2, #0x4000                	// #16384
  4019e0:	97fffe10 	bl	401220 <read@plt>
  4019e4:	7100001f 	cmp	w0, #0x0
  4019e8:	540001aa 	b.ge	401a1c <crc32+0x6c>  // b.tcont
  4019ec:	97fffe19 	bl	401250 <__errno_location@plt>
  4019f0:	b9400000 	ldr	w0, [x0]
  4019f4:	7100101f 	cmp	w0, #0x4
  4019f8:	7a4b1804 	ccmp	w0, #0xb, #0x4, ne	// ne = any
  4019fc:	54fffec0 	b.eq	4019d4 <crc32+0x24>  // b.none
  401a00:	52800020 	mov	w0, #0x1                   	// #1
  401a04:	a9407bfd 	ldp	x29, x30, [sp]
  401a08:	d288060c 	mov	x12, #0x4030                	// #16432
  401a0c:	a94153f3 	ldp	x19, x20, [sp, #16]
  401a10:	f94013f5 	ldr	x21, [sp, #32]
  401a14:	8b2c63ff 	add	sp, sp, x12
  401a18:	d65f03c0 	ret
  401a1c:	540001c0 	b.eq	401a54 <crc32+0xa4>  // b.none
  401a20:	51000402 	sub	w2, w0, #0x1
  401a24:	9100c3e1 	add	x1, sp, #0x30
  401a28:	d0000000 	adrp	x0, 403000 <_IO_stdin_used+0x3fc>
  401a2c:	910dd000 	add	x0, x0, #0x374
  401a30:	38401423 	ldrb	w3, [x1], #1
  401a34:	51000442 	sub	w2, w2, #0x1
  401a38:	4a130063 	eor	w3, w3, w19
  401a3c:	92401c63 	and	x3, x3, #0xff
  401a40:	b8637803 	ldr	w3, [x0, x3, lsl #2]
  401a44:	4a532073 	eor	w19, w3, w19, lsr #8
  401a48:	3100045f 	cmn	w2, #0x1
  401a4c:	54ffff21 	b.ne	401a30 <crc32+0x80>  // b.any
  401a50:	17ffffe1 	b	4019d4 <crc32+0x24>
  401a54:	2a3303f3 	mvn	w19, w19
  401a58:	b9000293 	str	w19, [x20]
  401a5c:	17ffffea 	b	401a04 <crc32+0x54>

Disassembly of section .fini:
