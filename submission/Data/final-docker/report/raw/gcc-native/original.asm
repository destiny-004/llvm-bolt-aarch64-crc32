
bin/gcc-native:     file format elf64-littleaarch64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

0000000000401a50 <crc32>:
  401a50:	d288060c 	mov	x12, #0x4030                	// #16432
  401a54:	cb2c63ff 	sub	sp, sp, x12
  401a58:	a9007bfd 	stp	x29, x30, [sp]
  401a5c:	910003fd 	mov	x29, sp
  401a60:	a90153f3 	stp	x19, x20, [sp, #16]
  401a64:	2a0003f3 	mov	w19, w0
  401a68:	aa0103f4 	mov	x20, x1
  401a6c:	f90013f5 	str	x21, [sp, #32]
  401a70:	12800015 	mov	w21, #0xffffffff            	// #-1
  401a74:	d2880002 	mov	x2, #0x4000                	// #16384
  401a78:	9100c3e1 	add	x1, sp, #0x30
  401a7c:	2a1303e0 	mov	w0, w19
  401a80:	97fffe00 	bl	401280 <read@plt>
  401a84:	7100001f 	cmp	w0, #0x0
  401a88:	540001aa 	b.ge	401abc <crc32+0x6c>  // b.tcont
  401a8c:	97fffe09 	bl	4012b0 <__errno_location@plt>
  401a90:	b9400000 	ldr	w0, [x0]
  401a94:	7100101f 	cmp	w0, #0x4
  401a98:	7a4b1804 	ccmp	w0, #0xb, #0x4, ne	// ne = any
  401a9c:	54fffec0 	b.eq	401a74 <crc32+0x24>  // b.none
  401aa0:	d288060c 	mov	x12, #0x4030                	// #16432
  401aa4:	a9407bfd 	ldp	x29, x30, [sp]
  401aa8:	a94153f3 	ldp	x19, x20, [sp, #16]
  401aac:	f94013f5 	ldr	x21, [sp, #32]
  401ab0:	52800020 	mov	w0, #0x1                   	// #1
  401ab4:	8b2c63ff 	add	sp, sp, x12
  401ab8:	d65f03c0 	ret
  401abc:	540001e0 	b.eq	401af8 <crc32+0xa8>  // b.none
  401ac0:	51000403 	sub	w3, w0, #0x1
  401ac4:	d0000004 	adrp	x4, 403000 <_IO_stdin_used+0xa0>
  401ac8:	9100c3e0 	add	x0, sp, #0x30
  401acc:	91000463 	add	x3, x3, #0x1
  401ad0:	911f4084 	add	x4, x4, #0x7d0
  401ad4:	8b030003 	add	x3, x0, x3
  401ad8:	38401402 	ldrb	w2, [x0], #1
  401adc:	4a150042 	eor	w2, w2, w21
  401ae0:	92401c42 	and	x2, x2, #0xff
  401ae4:	b8627881 	ldr	w1, [x4, x2, lsl #2]
  401ae8:	4a552035 	eor	w21, w1, w21, lsr #8
  401aec:	eb00007f 	cmp	x3, x0
  401af0:	54ffff41 	b.ne	401ad8 <crc32+0x88>  // b.any
  401af4:	17ffffe0 	b	401a74 <crc32+0x24>
  401af8:	2a3503f5 	mvn	w21, w21
  401afc:	d288060c 	mov	x12, #0x4030                	// #16432
  401b00:	a9407bfd 	ldp	x29, x30, [sp]
  401b04:	b9000295 	str	w21, [x20]
  401b08:	a94153f3 	ldp	x19, x20, [sp, #16]
  401b0c:	f94013f5 	ldr	x21, [sp, #32]
  401b10:	8b2c63ff 	add	sp, sp, x12
  401b14:	d65f03c0 	ret

Disassembly of section .fini:
