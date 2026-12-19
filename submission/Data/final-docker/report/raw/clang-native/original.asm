
bin/clang-native:     file format elf64-littleaarch64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

0000000000401a40 <crc32>:
  401a40:	a9bc7bfd 	stp	x29, x30, [sp, #-64]!
  401a44:	a9015ffc 	stp	x28, x23, [sp, #16]
  401a48:	a90257f6 	stp	x22, x21, [sp, #32]
  401a4c:	a9034ff4 	stp	x20, x19, [sp, #48]
  401a50:	910003fd 	mov	x29, sp
  401a54:	d14013ff 	sub	sp, sp, #0x4, lsl #12
  401a58:	aa0103f3 	mov	x19, x1
  401a5c:	2a0003f4 	mov	w20, w0
  401a60:	12800016 	mov	w22, #0xffffffff            	// #-1
  401a64:	d0000017 	adrp	x23, 403000 <_IO_stdin_used+0x50>
  401a68:	911ea2f7 	add	x23, x23, #0x7a8
  401a6c:	910003e1 	mov	x1, sp
  401a70:	2a1403e0 	mov	w0, w20
  401a74:	52880002 	mov	w2, #0x4000                	// #16384
  401a78:	97fffdfe 	bl	401270 <read@plt>
  401a7c:	36f80180 	tbz	w0, #31, 401aac <crc32+0x6c>
  401a80:	97fffe08 	bl	4012a0 <__errno_location@plt>
  401a84:	aa0003f5 	mov	x21, x0
  401a88:	b94002a8 	ldr	w8, [x21]
  401a8c:	71002d1f 	cmp	w8, #0xb
  401a90:	7a441904 	ccmp	w8, #0x4, #0x4, ne	// ne = any
  401a94:	54000201 	b.ne	401ad4 <crc32+0x94>  // b.any
  401a98:	910003e1 	mov	x1, sp
  401a9c:	2a1403e0 	mov	w0, w20
  401aa0:	52880002 	mov	w2, #0x4000                	// #16384
  401aa4:	97fffdf3 	bl	401270 <read@plt>
  401aa8:	37ffff00 	tbnz	w0, #31, 401a88 <crc32+0x48>
  401aac:	34000220 	cbz	w0, 401af0 <crc32+0xb0>
  401ab0:	910003e8 	mov	x8, sp
  401ab4:	38401509 	ldrb	w9, [x8], #1
  401ab8:	71000400 	subs	w0, w0, #0x1
  401abc:	4a160129 	eor	w9, w9, w22
  401ac0:	92401d29 	and	x9, x9, #0xff
  401ac4:	b8697ae9 	ldr	w9, [x23, x9, lsl #2]
  401ac8:	4a562136 	eor	w22, w9, w22, lsr #8
  401acc:	54ffff41 	b.ne	401ab4 <crc32+0x74>  // b.any
  401ad0:	17ffffe7 	b	401a6c <crc32+0x2c>
  401ad4:	52800020 	mov	w0, #0x1                   	// #1
  401ad8:	914013ff 	add	sp, sp, #0x4, lsl #12
  401adc:	a9434ff4 	ldp	x20, x19, [sp, #48]
  401ae0:	a94257f6 	ldp	x22, x21, [sp, #32]
  401ae4:	a9415ffc 	ldp	x28, x23, [sp, #16]
  401ae8:	a8c47bfd 	ldp	x29, x30, [sp], #64
  401aec:	d65f03c0 	ret
  401af0:	2a3603e8 	mvn	w8, w22
  401af4:	b9000268 	str	w8, [x19]
  401af8:	17fffff8 	b	401ad8 <crc32+0x98>

Disassembly of section .fini:
