
results/cksum/slice8:     file format elf64-littleaarch64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .bolt.org.text:

Disassembly of section .fini:

Disassembly of section .text:

0000000000800980 <crc32_update_no_xor>:
  800980:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
  800984:	f27df04b 	ands	x11, x2, #0xfffffffffffffff8
  800988:	910003fd 	mov	x29, sp
  80098c:	a90153f3 	stp	x19, x20, [sp, #16]
  800990:	2a0003f3 	mov	w19, w0
  800994:	540005c0 	b.eq	800a4c <crc32_update_no_xor+0xcc>  // b.none
  800998:	d0ffe0a3 	adrp	x3, 416000 <base64_to_int+0xe0>
  80099c:	91018063 	add	x3, x3, #0x60
  8009a0:	d2800005 	mov	x5, #0x0                   	// #0
  8009a4:	f8656824 	ldr	x4, [x1, x5]
  8009a8:	9ac44e73 	crc32x	w19, w19, x4
  8009ac:	910020a5 	add	x5, x5, #0x8
  8009b0:	eb05017f 	cmp	x11, x5
  8009b4:	54ffff88 	b.hi	8009a4 <crc32_update_no_xor+0x24>  // b.pmore
  8009b8:	eb05005f 	cmp	x2, x5
  8009bc:	540000a8 	b.hi	8009d0 <crc32_update_no_xor+0x50>  // b.pmore
  8009c0:	2a1303e0 	mov	w0, w19
  8009c4:	a94153f3 	ldp	x19, x20, [sp, #16]
  8009c8:	a8c37bfd 	ldp	x29, x30, [sp], #48
  8009cc:	d65f03c0 	ret
  8009d0:	cb050054 	sub	x20, x2, x5
  8009d4:	8b050021 	add	x1, x1, x5
  8009d8:	d2800103 	mov	x3, #0x8                   	// #8
  8009dc:	aa1403e2 	mov	x2, x20
  8009e0:	9100a3e0 	add	x0, sp, #0x28
  8009e4:	9400063c 	bl	8022d4 <__AArch64_forward_ADRPThunk___memcpy_chk@PLT_51>
  8009e8:	f94017e0 	ldr	x0, [sp, #40]
  8009ec:	531d7281 	lsl	w1, w20, #3
  8009f0:	d1000684 	sub	x4, x20, #0x1
  8009f4:	f100129f 	cmp	x20, #0x4
  8009f8:	2a1303e5 	mov	w5, w19
  8009fc:	d0ffe0a3 	adrp	x3, 416000 <base64_to_int+0xe0>
  800a00:	1ac12673 	lsr	w19, w19, w1
  800a04:	531d7084 	lsl	w4, w4, #3
  800a08:	1a9f3273 	csel	w19, w19, wzr, cc	// cc = lo, ul, last
  800a0c:	91018063 	add	x3, x3, #0x60
  800a10:	ca0000a5 	eor	x5, x5, x0
  800a14:	d2800000 	mov	x0, #0x0                   	// #0
  800a18:	d378dc02 	lsl	x2, x0, #8
  800a1c:	9ac424a1 	lsr	x1, x5, x4
  800a20:	8b210041 	add	x1, x2, w1, uxtb
  800a24:	91000400 	add	x0, x0, #0x1
  800a28:	51002084 	sub	w4, w4, #0x8
  800a2c:	b8617861 	ldr	w1, [x3, x1, lsl #2]
  800a30:	4a010273 	eor	w19, w19, w1
  800a34:	eb00029f 	cmp	x20, x0
  800a38:	54ffff01 	b.ne	800a18 <crc32_update_no_xor+0x98>  // b.any
  800a3c:	2a1303e0 	mov	w0, w19
  800a40:	a94153f3 	ldp	x19, x20, [sp, #16]
  800a44:	a8c37bfd 	ldp	x29, x30, [sp], #48
  800a48:	d65f03c0 	ret
  800a4c:	14000587 	b	802068 <crc32_update_no_xor.cold.0>

Disassembly of section .text.cold:
