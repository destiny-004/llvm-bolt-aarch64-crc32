
bin/gzip:     file format elf64-littleaarch64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .text:

000000000040b000 <flush_window>:
  40b000:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
  40b004:	910003fd 	mov	x29, sp
  40b008:	f9000bf3 	str	x19, [sp, #16]
  40b00c:	90000153 	adrp	x19, 433000 <dfname+0x240>
  40b010:	b941e262 	ldr	w2, [x19, #480]
  40b014:	35000082 	cbnz	w2, 40b024 <flush_window+0x24>
  40b018:	f9400bf3 	ldr	x19, [sp, #16]
  40b01c:	a8c27bfd 	ldp	x29, x30, [sp], #32
  40b020:	d65f03c0 	ret
  40b024:	b0000127 	adrp	x7, 430000 <memcpy@GLIBC_2.17>
  40b028:	b0000241 	adrp	x1, 454000 <window>
  40b02c:	91000021 	add	x1, x1, #0x0
  40b030:	f0000005 	adrp	x5, 40e000 <_IO_stdin_used+0xfc0>
  40b034:	f94308e3 	ldr	x3, [x7, #1552]
  40b038:	8b224026 	add	x6, x1, w2, uxtw
  40b03c:	aa0103e4 	mov	x4, x1
  40b040:	9134c0a5 	add	x5, x5, #0xd30
  40b044:	d503201f 	nop
  40b048:	38401480 	ldrb	w0, [x4], #1
  40b04c:	4a030000 	eor	w0, w0, w3
  40b050:	92401c00 	and	x0, x0, #0xff
  40b054:	f86078a0 	ldr	x0, [x5, x0, lsl #3]
  40b058:	ca432003 	eor	x3, x0, x3, lsr #8
  40b05c:	eb06009f 	cmp	x4, x6
  40b060:	54ffff41 	b.ne	40b048 <flush_window+0x48>  // b.any
  40b064:	90000140 	adrp	x0, 433000 <dfname+0x240>
  40b068:	f90308e3 	str	x3, [x7, #1552]
  40b06c:	b941cc00 	ldr	w0, [x0, #460]
  40b070:	97ffffb4 	bl	40af40 <write_buf>
  40b074:	b901e27f 	str	wzr, [x19, #480]
  40b078:	f9400bf3 	ldr	x19, [sp, #16]
  40b07c:	a8c27bfd 	ldp	x29, x30, [sp], #32
  40b080:	d65f03c0 	ret

Disassembly of section .fini:
