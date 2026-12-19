
results/clang-native/off:     file format elf64-littleaarch64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .bolt.org.text:

Disassembly of section .fini:

Disassembly of section .text:

00000000008007c0 <crc32>:
  8007c0:	a9bc7bfd 	stp	x29, x30, [sp, #-64]!
  8007c4:	a9015ffc 	stp	x28, x23, [sp, #16]
  8007c8:	a90257f6 	stp	x22, x21, [sp, #32]
  8007cc:	a9034ff4 	stp	x20, x19, [sp, #48]
  8007d0:	910003fd 	mov	x29, sp
  8007d4:	d14013ff 	sub	sp, sp, #0x4, lsl #12
  8007d8:	aa0103f3 	mov	x19, x1
  8007dc:	2a0003f4 	mov	w20, w0
  8007e0:	12800016 	mov	w22, #0xffffffff            	// #-1
  8007e4:	f0ffe017 	adrp	x23, 403000 <_IO_stdin_used+0x50>
  8007e8:	911ea2f7 	add	x23, x23, #0x7a8
  8007ec:	910003e1 	mov	x1, sp
  8007f0:	2a1403e0 	mov	w0, w20
  8007f4:	52880002 	mov	w2, #0x4000                	// #16384
  8007f8:	940001c8 	bl	800f18 <__AArch64_forward_ADRPThunk_read@PLT_26>
  8007fc:	37f80260 	tbnz	w0, #31, 800848 <crc32+0x88>
  800800:	35000120 	cbnz	w0, 800824 <crc32+0x64>
  800804:	2a3603e8 	mvn	w8, w22
  800808:	b9000268 	str	w8, [x19]
  80080c:	914013ff 	add	sp, sp, #0x4, lsl #12
  800810:	a9434ff4 	ldp	x20, x19, [sp, #48]
  800814:	a94257f6 	ldp	x22, x21, [sp, #32]
  800818:	a9415ffc 	ldp	x28, x23, [sp, #16]
  80081c:	a8c47bfd 	ldp	x29, x30, [sp], #64
  800820:	d65f03c0 	ret
  800824:	910003e8 	mov	x8, sp
  800828:	38401509 	ldrb	w9, [x8], #1
  80082c:	71000400 	subs	w0, w0, #0x1
  800830:	4a160129 	eor	w9, w9, w22
  800834:	92401d29 	and	x9, x9, #0xff
  800838:	b8697ae9 	ldr	w9, [x23, x9, lsl #2]
  80083c:	4a562136 	eor	w22, w9, w22, lsr #8
  800840:	54ffff41 	b.ne	800828 <crc32+0x68>  // b.any
  800844:	17ffffea 	b	8007ec <crc32+0x2c>
  800848:	140000a5 	b	800adc <crc32.cold.0>

Disassembly of section .text.cold:
