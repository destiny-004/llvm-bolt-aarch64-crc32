
results/gcc-Os/off:     file format elf64-littleaarch64


Disassembly of section .init:

Disassembly of section .plt:

Disassembly of section .bolt.org.text:

Disassembly of section .fini:

Disassembly of section .text:

0000000000800600 <crc32>:
  800600:	d288060c 	mov	x12, #0x4030                	// #16432
  800604:	cb2c63ff 	sub	sp, sp, x12
  800608:	a9007bfd 	stp	x29, x30, [sp]
  80060c:	910003fd 	mov	x29, sp
  800610:	a90153f3 	stp	x19, x20, [sp, #16]
  800614:	aa0103f4 	mov	x20, x1
  800618:	12800013 	mov	w19, #0xffffffff            	// #-1
  80061c:	f90013f5 	str	x21, [sp, #32]
  800620:	2a0003f5 	mov	w21, w0
  800624:	1400000d 	b	800658 <crc32+0x58>
  800628:	51000402 	sub	w2, w0, #0x1
  80062c:	9100c3e1 	add	x1, sp, #0x30
  800630:	f0ffe000 	adrp	x0, 403000 <_IO_stdin_used+0x3fc>
  800634:	910dd000 	add	x0, x0, #0x374
  800638:	38401423 	ldrb	w3, [x1], #1
  80063c:	51000442 	sub	w2, w2, #0x1
  800640:	4a130063 	eor	w3, w3, w19
  800644:	92401c63 	and	x3, x3, #0xff
  800648:	b8637803 	ldr	w3, [x0, x3, lsl #2]
  80064c:	4a532073 	eor	w19, w3, w19, lsr #8
  800650:	3100045f 	cmn	w2, #0x1
  800654:	54ffff21 	b.ne	800638 <crc32+0x38>  // b.any
  800658:	9100c3e1 	add	x1, sp, #0x30
  80065c:	2a1503e0 	mov	w0, w21
  800660:	d2880002 	mov	x2, #0x4000                	// #16384
  800664:	94000203 	bl	800e70 <__AArch64_forward_ADRPThunk_read@PLT_23>
  800668:	7100001f 	cmp	w0, #0x0
  80066c:	5400014b 	b.lt	800694 <crc32+0x94>  // b.tstop
  800670:	54fffdc1 	b.ne	800628 <crc32+0x28>  // b.any
  800674:	2a3303f3 	mvn	w19, w19
  800678:	b9000293 	str	w19, [x20]
  80067c:	a9407bfd 	ldp	x29, x30, [sp]
  800680:	d288060c 	mov	x12, #0x4030                	// #16432
  800684:	a94153f3 	ldp	x19, x20, [sp, #16]
  800688:	f94013f5 	ldr	x21, [sp, #32]
  80068c:	8b2c63ff 	add	sp, sp, x12
  800690:	d65f03c0 	ret
  800694:	140000d2 	b	8009dc <crc32.cold.0>

Disassembly of section .text.cold:
