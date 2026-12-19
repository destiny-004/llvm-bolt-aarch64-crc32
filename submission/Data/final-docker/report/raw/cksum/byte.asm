
results/cksum/byte:     file format elf64-littleaarch64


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
  800994:	540009a0 	b.eq	800ac8 <crc32_update_no_xor+0x148>  // b.none
  800998:	d0ffe0a3 	adrp	x3, 416000 <base64_to_int+0xe0>
  80099c:	91018063 	add	x3, x3, #0x60
  8009a0:	d2800005 	mov	x5, #0x0                   	// #0
  8009a4:	f8656824 	ldr	x4, [x1, x5]
  8009a8:	2a1303e0 	mov	w0, w19
  8009ac:	910020a5 	add	x5, x5, #0x8
  8009b0:	ca040000 	eor	x0, x0, x4
  8009b4:	92401c08 	and	x8, x0, #0xff
  8009b8:	d370dc04 	ubfx	x4, x0, #48, #8
  8009bc:	d368bc0a 	ubfx	x10, x0, #40, #8
  8009c0:	9108014a 	add	x10, x10, #0x200
  8009c4:	911c0108 	add	x8, x8, #0x700
  8009c8:	d378fc0d 	lsr	x13, x0, #56
  8009cc:	91040084 	add	x4, x4, #0x100
  8009d0:	d3609c07 	ubfx	x7, x0, #32, #8
  8009d4:	53187c09 	lsr	w9, w0, #24
  8009d8:	d3505c06 	ubfx	x6, x0, #16, #8
  8009dc:	910c00e7 	add	x7, x7, #0x300
  8009e0:	91100129 	add	x9, x9, #0x400
  8009e4:	d3483c00 	ubfx	x0, x0, #8, #8
  8009e8:	b86a786c 	ldr	w12, [x3, x10, lsl #2]
  8009ec:	91180000 	add	x0, x0, #0x600
  8009f0:	b868786a 	ldr	w10, [x3, x8, lsl #2]
  8009f4:	911400c6 	add	x6, x6, #0x500
  8009f8:	b8647864 	ldr	w4, [x3, x4, lsl #2]
  8009fc:	b86d7868 	ldr	w8, [x3, x13, lsl #2]
  800a00:	b8677867 	ldr	w7, [x3, x7, lsl #2]
  800a04:	4a0c0084 	eor	w4, w4, w12
  800a08:	4a0a0108 	eor	w8, w8, w10
  800a0c:	b8697869 	ldr	w9, [x3, x9, lsl #2]
  800a10:	4a080084 	eor	w4, w4, w8
  800a14:	b8667866 	ldr	w6, [x3, x6, lsl #2]
  800a18:	b8607868 	ldr	w8, [x3, x0, lsl #2]
  800a1c:	4a0900e0 	eor	w0, w7, w9
  800a20:	4a000080 	eor	w0, w4, w0
  800a24:	4a0800c4 	eor	w4, w6, w8
  800a28:	4a040013 	eor	w19, w0, w4
  800a2c:	eb05017f 	cmp	x11, x5
  800a30:	54fffba8 	b.hi	8009a4 <crc32_update_no_xor+0x24>  // b.pmore
  800a34:	eb05005f 	cmp	x2, x5
  800a38:	540000a8 	b.hi	800a4c <crc32_update_no_xor+0xcc>  // b.pmore
  800a3c:	2a1303e0 	mov	w0, w19
  800a40:	a94153f3 	ldp	x19, x20, [sp, #16]
  800a44:	a8c37bfd 	ldp	x29, x30, [sp], #48
  800a48:	d65f03c0 	ret
  800a4c:	cb050054 	sub	x20, x2, x5
  800a50:	8b050021 	add	x1, x1, x5
  800a54:	d2800103 	mov	x3, #0x8                   	// #8
  800a58:	aa1403e2 	mov	x2, x20
  800a5c:	9100a3e0 	add	x0, sp, #0x28
  800a60:	9400063d 	bl	802354 <__AArch64_forward_ADRPThunk___memcpy_chk@PLT_51>
  800a64:	f94017e0 	ldr	x0, [sp, #40]
  800a68:	531d7281 	lsl	w1, w20, #3
  800a6c:	d1000684 	sub	x4, x20, #0x1
  800a70:	f100129f 	cmp	x20, #0x4
  800a74:	2a1303e5 	mov	w5, w19
  800a78:	d0ffe0a3 	adrp	x3, 416000 <base64_to_int+0xe0>
  800a7c:	1ac12673 	lsr	w19, w19, w1
  800a80:	531d7084 	lsl	w4, w4, #3
  800a84:	1a9f3273 	csel	w19, w19, wzr, cc	// cc = lo, ul, last
  800a88:	91018063 	add	x3, x3, #0x60
  800a8c:	ca0000a5 	eor	x5, x5, x0
  800a90:	d2800000 	mov	x0, #0x0                   	// #0
  800a94:	d378dc02 	lsl	x2, x0, #8
  800a98:	9ac424a1 	lsr	x1, x5, x4
  800a9c:	8b210041 	add	x1, x2, w1, uxtb
  800aa0:	91000400 	add	x0, x0, #0x1
  800aa4:	51002084 	sub	w4, w4, #0x8
  800aa8:	b8617861 	ldr	w1, [x3, x1, lsl #2]
  800aac:	4a010273 	eor	w19, w19, w1
  800ab0:	eb00029f 	cmp	x20, x0
  800ab4:	54ffff01 	b.ne	800a94 <crc32_update_no_xor+0x114>  // b.any
  800ab8:	2a1303e0 	mov	w0, w19
  800abc:	a94153f3 	ldp	x19, x20, [sp, #16]
  800ac0:	a8c37bfd 	ldp	x29, x30, [sp], #48
  800ac4:	d65f03c0 	ret
  800ac8:	14000588 	b	8020e8 <crc32_update_no_xor.cold.0>

Disassembly of section .text.cold:
