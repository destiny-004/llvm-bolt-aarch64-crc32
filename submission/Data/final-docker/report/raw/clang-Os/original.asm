
bin/clang-Os:     file format elf64-littleaarch64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

0000000000401a6c <crc32>:
  401a6c:	a9bc7bfd 	stp	x29, x30, [sp, #-64]!
  401a70:	a9015ffc 	stp	x28, x23, [sp, #16]
  401a74:	a90257f6 	stp	x22, x21, [sp, #32]
  401a78:	a9034ff4 	stp	x20, x19, [sp, #48]
  401a7c:	910003fd 	mov	x29, sp
  401a80:	d14013ff 	sub	sp, sp, #0x4, lsl #12
  401a84:	aa0103f3 	mov	x19, x1
  401a88:	2a0003f4 	mov	w20, w0
  401a8c:	12800016 	mov	w22, #0xffffffff            	// #-1
  401a90:	d0000017 	adrp	x23, 403000 <_IO_stdin_used+0x20>
  401a94:	911dd2f7 	add	x23, x23, #0x774
  401a98:	910003e1 	mov	x1, sp
  401a9c:	2a1403e0 	mov	w0, w20
  401aa0:	52880002 	mov	w2, #0x4000                	// #16384
  401aa4:	97fffdeb 	bl	401250 <read@plt>
  401aa8:	36f80180 	tbz	w0, #31, 401ad8 <crc32+0x6c>
  401aac:	97fffdf5 	bl	401280 <__errno_location@plt>
  401ab0:	aa0003f5 	mov	x21, x0
  401ab4:	b94002a8 	ldr	w8, [x21]
  401ab8:	71002d1f 	cmp	w8, #0xb
  401abc:	7a441904 	ccmp	w8, #0x4, #0x4, ne	// ne = any
  401ac0:	54000201 	b.ne	401b00 <crc32+0x94>  // b.any
  401ac4:	910003e1 	mov	x1, sp
  401ac8:	2a1403e0 	mov	w0, w20
  401acc:	52880002 	mov	w2, #0x4000                	// #16384
  401ad0:	97fffde0 	bl	401250 <read@plt>
  401ad4:	37ffff00 	tbnz	w0, #31, 401ab4 <crc32+0x48>
  401ad8:	34000220 	cbz	w0, 401b1c <crc32+0xb0>
  401adc:	910003e8 	mov	x8, sp
  401ae0:	38401509 	ldrb	w9, [x8], #1
  401ae4:	71000400 	subs	w0, w0, #0x1
  401ae8:	4a160129 	eor	w9, w9, w22
  401aec:	92401d29 	and	x9, x9, #0xff
  401af0:	b8697ae9 	ldr	w9, [x23, x9, lsl #2]
  401af4:	4a562136 	eor	w22, w9, w22, lsr #8
  401af8:	54ffff41 	b.ne	401ae0 <crc32+0x74>  // b.any
  401afc:	17ffffe7 	b	401a98 <crc32+0x2c>
  401b00:	52800020 	mov	w0, #0x1                   	// #1
  401b04:	914013ff 	add	sp, sp, #0x4, lsl #12
  401b08:	a9434ff4 	ldp	x20, x19, [sp, #48]
  401b0c:	a94257f6 	ldp	x22, x21, [sp, #32]
  401b10:	a9415ffc 	ldp	x28, x23, [sp, #16]
  401b14:	a8c47bfd 	ldp	x29, x30, [sp], #64
  401b18:	d65f03c0 	ret
  401b1c:	2a3603e8 	mvn	w8, w22
  401b20:	b9000268 	str	w8, [x19]
  401b24:	17fffff8 	b	401b04 <crc32+0x98>

Disassembly of section .fini:
