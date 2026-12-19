
bin/clang-O3:     file format elf64-littleaarch64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

0000000000401a7c <crc32>:
  401a7c:	a9bc7bfd 	stp	x29, x30, [sp, #-64]!
  401a80:	a9015ffc 	stp	x28, x23, [sp, #16]
  401a84:	a90257f6 	stp	x22, x21, [sp, #32]
  401a88:	a9034ff4 	stp	x20, x19, [sp, #48]
  401a8c:	910003fd 	mov	x29, sp
  401a90:	d14013ff 	sub	sp, sp, #0x4, lsl #12
  401a94:	aa0103f3 	mov	x19, x1
  401a98:	2a0003f4 	mov	w20, w0
  401a9c:	12800016 	mov	w22, #0xffffffff            	// #-1
  401aa0:	d0000017 	adrp	x23, 403000 <append_entry+0x80>
  401aa4:	9120a2f7 	add	x23, x23, #0x828
  401aa8:	910003e1 	mov	x1, sp
  401aac:	2a1403e0 	mov	w0, w20
  401ab0:	52880002 	mov	w2, #0x4000                	// #16384
  401ab4:	97fffdef 	bl	401270 <read@plt>
  401ab8:	36f80180 	tbz	w0, #31, 401ae8 <crc32+0x6c>
  401abc:	97fffdf9 	bl	4012a0 <__errno_location@plt>
  401ac0:	aa0003f5 	mov	x21, x0
  401ac4:	b94002a8 	ldr	w8, [x21]
  401ac8:	71002d1f 	cmp	w8, #0xb
  401acc:	7a441904 	ccmp	w8, #0x4, #0x4, ne	// ne = any
  401ad0:	54000201 	b.ne	401b10 <crc32+0x94>  // b.any
  401ad4:	910003e1 	mov	x1, sp
  401ad8:	2a1403e0 	mov	w0, w20
  401adc:	52880002 	mov	w2, #0x4000                	// #16384
  401ae0:	97fffde4 	bl	401270 <read@plt>
  401ae4:	37ffff00 	tbnz	w0, #31, 401ac4 <crc32+0x48>
  401ae8:	34000220 	cbz	w0, 401b2c <crc32+0xb0>
  401aec:	910003e8 	mov	x8, sp
  401af0:	38401509 	ldrb	w9, [x8], #1
  401af4:	71000400 	subs	w0, w0, #0x1
  401af8:	4a160129 	eor	w9, w9, w22
  401afc:	92401d29 	and	x9, x9, #0xff
  401b00:	b8697ae9 	ldr	w9, [x23, x9, lsl #2]
  401b04:	4a562136 	eor	w22, w9, w22, lsr #8
  401b08:	54ffff41 	b.ne	401af0 <crc32+0x74>  // b.any
  401b0c:	17ffffe7 	b	401aa8 <crc32+0x2c>
  401b10:	52800020 	mov	w0, #0x1                   	// #1
  401b14:	914013ff 	add	sp, sp, #0x4, lsl #12
  401b18:	a9434ff4 	ldp	x20, x19, [sp, #48]
  401b1c:	a94257f6 	ldp	x22, x21, [sp, #32]
  401b20:	a9415ffc 	ldp	x28, x23, [sp, #16]
  401b24:	a8c47bfd 	ldp	x29, x30, [sp], #64
  401b28:	d65f03c0 	ret
  401b2c:	2a3603e8 	mvn	w8, w22
  401b30:	b9000268 	str	w8, [x19]
  401b34:	914013ff 	add	sp, sp, #0x4, lsl #12
  401b38:	a9434ff4 	ldp	x20, x19, [sp, #48]
  401b3c:	a94257f6 	ldp	x22, x21, [sp, #32]
  401b40:	a9415ffc 	ldp	x28, x23, [sp, #16]
  401b44:	a8c47bfd 	ldp	x29, x30, [sp], #64
  401b48:	d65f03c0 	ret

Disassembly of section .fini:
