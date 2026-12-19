
results/clang-O3/off:     file format elf64-littleaarch64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .bolt.org.text:

Disassembly of section .fini:

Disassembly of section .text:

0000000000800800 <crc32>:
  800800:	a9bc7bfd 	stp	x29, x30, [sp, #-64]!
  800804:	a9015ffc 	stp	x28, x23, [sp, #16]
  800808:	a90257f6 	stp	x22, x21, [sp, #32]
  80080c:	a9034ff4 	stp	x20, x19, [sp, #48]
  800810:	910003fd 	mov	x29, sp
  800814:	d14013ff 	sub	sp, sp, #0x4, lsl #12
  800818:	aa0103f3 	mov	x19, x1
  80081c:	2a0003f4 	mov	w20, w0
  800820:	12800016 	mov	w22, #0xffffffff            	// #-1
  800824:	f0ffe017 	adrp	x23, 403000 <append_entry+0x80>
  800828:	9120a2f7 	add	x23, x23, #0x828
  80082c:	910003e1 	mov	x1, sp
  800830:	2a1403e0 	mov	w0, w20
  800834:	52880002 	mov	w2, #0x4000                	// #16384
  800838:	940001d3 	bl	800f84 <__AArch64_forward_ADRPThunk_read@PLT_26>
  80083c:	37f80260 	tbnz	w0, #31, 800888 <crc32+0x88>
  800840:	34000140 	cbz	w0, 800868 <crc32+0x68>
  800844:	910003e8 	mov	x8, sp
  800848:	38401509 	ldrb	w9, [x8], #1
  80084c:	71000400 	subs	w0, w0, #0x1
  800850:	4a160129 	eor	w9, w9, w22
  800854:	92401d29 	and	x9, x9, #0xff
  800858:	b8697ae9 	ldr	w9, [x23, x9, lsl #2]
  80085c:	4a562136 	eor	w22, w9, w22, lsr #8
  800860:	54ffff41 	b.ne	800848 <crc32+0x48>  // b.any
  800864:	17fffff2 	b	80082c <crc32+0x2c>
  800868:	2a3603e8 	mvn	w8, w22
  80086c:	b9000268 	str	w8, [x19]
  800870:	914013ff 	add	sp, sp, #0x4, lsl #12
  800874:	a9434ff4 	ldp	x20, x19, [sp, #48]
  800878:	a94257f6 	ldp	x22, x21, [sp, #32]
  80087c:	a9415ffc 	ldp	x28, x23, [sp, #16]
  800880:	a8c47bfd 	ldp	x29, x30, [sp], #64
  800884:	d65f03c0 	ret
  800888:	140000a5 	b	800b1c <crc32.cold.0>

Disassembly of section .text.cold:
