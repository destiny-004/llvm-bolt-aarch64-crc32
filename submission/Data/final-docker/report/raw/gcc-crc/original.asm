
bin/gcc-crc:     file format elf64-littleaarch64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

0000000000401a40 <crc32>:
  401a40:	d288060c 	mov	x12, #0x4030                	// #16432
  401a44:	cb2c63ff 	sub	sp, sp, x12
  401a48:	a9007bfd 	stp	x29, x30, [sp]
  401a4c:	910003fd 	mov	x29, sp
  401a50:	a90153f3 	stp	x19, x20, [sp, #16]
  401a54:	2a0003f3 	mov	w19, w0
  401a58:	aa0103f4 	mov	x20, x1
  401a5c:	f90013f5 	str	x21, [sp, #32]
  401a60:	12800015 	mov	w21, #0xffffffff            	// #-1
  401a64:	9100c3e1 	add	x1, sp, #0x30
  401a68:	2a1303e0 	mov	w0, w19
  401a6c:	d2880002 	mov	x2, #0x4000                	// #16384
  401a70:	97fffe04 	bl	401280 <read@plt>
  401a74:	7100001f 	cmp	w0, #0x0
  401a78:	540001aa 	b.ge	401aac <crc32+0x6c>  // b.tcont
  401a7c:	97fffe0d 	bl	4012b0 <__errno_location@plt>
  401a80:	b9400000 	ldr	w0, [x0]
  401a84:	7100101f 	cmp	w0, #0x4
  401a88:	7a4b1804 	ccmp	w0, #0xb, #0x4, ne	// ne = any
  401a8c:	54fffec0 	b.eq	401a64 <crc32+0x24>  // b.none
  401a90:	a9407bfd 	ldp	x29, x30, [sp]
  401a94:	52800020 	mov	w0, #0x1                   	// #1
  401a98:	a94153f3 	ldp	x19, x20, [sp, #16]
  401a9c:	d288060c 	mov	x12, #0x4030                	// #16432
  401aa0:	f94013f5 	ldr	x21, [sp, #32]
  401aa4:	8b2c63ff 	add	sp, sp, x12
  401aa8:	d65f03c0 	ret
  401aac:	540001e0 	b.eq	401ae8 <crc32+0xa8>  // b.none
  401ab0:	51000403 	sub	w3, w0, #0x1
  401ab4:	9100c3e0 	add	x0, sp, #0x30
  401ab8:	91000463 	add	x3, x3, #0x1
  401abc:	d0000004 	adrp	x4, 403000 <_IO_stdin_used+0xb0>
  401ac0:	8b030003 	add	x3, x0, x3
  401ac4:	911f0084 	add	x4, x4, #0x7c0
  401ac8:	38401402 	ldrb	w2, [x0], #1
  401acc:	4a150042 	eor	w2, w2, w21
  401ad0:	92401c42 	and	x2, x2, #0xff
  401ad4:	b8627881 	ldr	w1, [x4, x2, lsl #2]
  401ad8:	4a552035 	eor	w21, w1, w21, lsr #8
  401adc:	eb00007f 	cmp	x3, x0
  401ae0:	54ffff41 	b.ne	401ac8 <crc32+0x88>  // b.any
  401ae4:	17ffffe0 	b	401a64 <crc32+0x24>
  401ae8:	2a3503f5 	mvn	w21, w21
  401aec:	b9000295 	str	w21, [x20]
  401af0:	a9407bfd 	ldp	x29, x30, [sp]
  401af4:	d288060c 	mov	x12, #0x4030                	// #16432
  401af8:	a94153f3 	ldp	x19, x20, [sp, #16]
  401afc:	f94013f5 	ldr	x21, [sp, #32]
  401b00:	8b2c63ff 	add	sp, sp, x12
  401b04:	d65f03c0 	ret

Disassembly of section .fini:
