	.syntax	unified
	.eabi_attribute	67, "2.09"	@ Tag_conformance
	.cpu	cortex-m7
	.eabi_attribute	6, 13	@ Tag_CPU_arch
	.eabi_attribute	7, 77	@ Tag_CPU_arch_profile
	.eabi_attribute	8, 0	@ Tag_ARM_ISA_use
	.eabi_attribute	9, 2	@ Tag_THUMB_ISA_use
	.fpu	fpv5-d16
	.eabi_attribute	36, 1	@ Tag_FP_HP_extension
	.eabi_attribute	34, 1	@ Tag_CPU_unaligned_access
	.eabi_attribute	17, 1	@ Tag_ABI_PCS_GOT_use
	.eabi_attribute	20, 1	@ Tag_ABI_FP_denormal
	.eabi_attribute	21, 0	@ Tag_ABI_FP_exceptions
	.eabi_attribute	23, 3	@ Tag_ABI_FP_number_model
	.eabi_attribute	24, 1	@ Tag_ABI_align_needed
	.eabi_attribute	25, 1	@ Tag_ABI_align_preserved
	.eabi_attribute	28, 1	@ Tag_ABI_VFP_args
	.eabi_attribute	38, 1	@ Tag_ABI_FP_16bit_format
	.eabi_attribute	18, 4	@ Tag_ABI_PCS_wchar_t
	.eabi_attribute	26, 2	@ Tag_ABI_enum_size
	.eabi_attribute	14, 0	@ Tag_ABI_PCS_R9_use
	.file	"te_util.c"
	.file	1 "D:\\1\\work\\dev\\fibroscan\\cwmwfe\\rf_modulus\\c\\core" "te_util.c"
	.file	2 "D:\\1\\work\\dev\\fibroscan\\cwmwfe\\rf_modulus\\c\\core" "te_core.h"
	.file	3 "D:\\1\\work\\dev\\fibroscan\\cwmwfe\\.venv\\Lib\\site-packages\\ziglang\\lib\\libc\\include\\arm-linux-musl/bits" "alltypes.h"
	.section	.text.te_take,"ax",%progbits
	.globl	te_take                         @ -- Begin function te_take
	.p2align	3
	.type	te_take,%function
	.code	16
	.thumb_func
te_take:                                @ @te_take
.Lfunc_begin0:
	.loc	1 5 0                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:5:0
	.fnstart
	.cfi_sections .debug_frame
	.cfi_startproc
@ %bb.0:
	@DEBUG_VALUE: te_take:a <- $r0
	@DEBUG_VALUE: te_take:bytes <- $r1
	.save	{r7, lr}
	push	{r7, lr}
	.cfi_def_cfa_offset 8
	.cfi_offset lr, -4
	.cfi_offset r7, -8
	.setfp	r7, sp
	mov	r7, sp
	.cfi_def_cfa_register r7
.Ltmp0:
	.loc	1 6 20 prologue_end             @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:6:20
	ldr	r3, [r0, #8]
	.loc	1 6 24 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:6:24
	adds	r3, #31
.Ltmp1:
	.loc	1 8 12                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:8:12
	ldr.w	r12, [r0]
.Ltmp2:
	.loc	1 6 43 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:6:43
	bic	r3, r3, #31
.Ltmp3:
	@DEBUG_VALUE: te_take:o <- $r3
	.loc	1 8 17                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:8:17
	cmp.w	r12, #0
.Ltmp4:
	.loc	1 7 16                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:7:16
	add	r1, r3
.Ltmp5:
	@DEBUG_VALUE: te_take:bytes <- [DW_OP_LLVM_entry_value 1] $r1
	.loc	1 7 12 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:7:12
	str	r1, [r0, #8]
.Ltmp6:
	.loc	1 8 17 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:8:17
	beq	.LBB0_3
.Ltmp7:
@ %bb.1:
	@DEBUG_VALUE: te_take:bytes <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_take:o <- $r3
	@DEBUG_VALUE: te_take:a <- $r0
	.loc	1 9 21                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:9:21
	ldr	r2, [r0, #4]
	.loc	1 9 16 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:9:16
	cmp	r1, r2
	bls	.LBB0_4
.Ltmp8:
@ %bb.2:
	@DEBUG_VALUE: te_take:bytes <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_take:o <- $r3
	@DEBUG_VALUE: te_take:a <- $r0
	.loc	1 0 16                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:16
	movs	r1, #1
.Ltmp9:
	.loc	1 9 36 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:9:36
	str	r1, [r0, #12]
.Ltmp10:
.LBB0_3:
	@DEBUG_VALUE: te_take:bytes <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_take:o <- $r3
	@DEBUG_VALUE: te_take:a <- $r0
	.loc	1 0 36 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:36
	movs	r0, #0
.Ltmp11:
	@DEBUG_VALUE: te_take:a <- [DW_OP_LLVM_entry_value 1] $r0
	.loc	1 11 1 epilogue_begin is_stmt 1 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:11:1
	pop	{r7, pc}
.Ltmp12:
.LBB0_4:
	@DEBUG_VALUE: te_take:bytes <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_take:o <- $r3
	@DEBUG_VALUE: te_take:a <- $r0
	.loc	1 10 20                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:10:20
	add.w	r0, r12, r3
.Ltmp13:
	@DEBUG_VALUE: te_take:a <- [DW_OP_LLVM_entry_value 1] $r0
	.loc	1 11 1 epilogue_begin           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:11:1
	pop	{r7, pc}
.Ltmp14:
.Lfunc_end0:
	.size	te_take, .Lfunc_end0-te_take
	.cfi_endproc
	.fnend
                                        @ -- End function
	.section	.text.te_kth,"ax",%progbits
	.globl	te_kth                          @ -- Begin function te_kth
	.p2align	3
	.type	te_kth,%function
	.code	16
	.thumb_func
te_kth:                                 @ @te_kth
.Lfunc_begin1:
	.loc	1 15 0                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:15:0
	.fnstart
	.cfi_startproc
@ %bb.0:
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_kth:n <- $r1
	@DEBUG_VALUE: te_kth:k <- $r2
	.save	{r4, r5, r6, r7, lr}
	push	{r4, r5, r6, r7, lr}
	.cfi_def_cfa_offset 20
	.cfi_offset lr, -4
	.cfi_offset r7, -8
	.cfi_offset r6, -12
	.cfi_offset r5, -16
	.cfi_offset r4, -20
	.setfp	r7, sp, #12
	add	r7, sp, #12
	.cfi_def_cfa r7, 8
	.save	{r8, r9, r10, r11}
	push.w	{r8, r9, r10, r11}
	.cfi_offset r11, -24
	.cfi_offset r10, -28
	.cfi_offset r9, -32
	.cfi_offset r8, -36
	.pad	#12
	sub	sp, #12
.Ltmp15:
	@DEBUG_VALUE: te_kth:m <- [DW_OP_constu 1, DW_OP_minus, DW_OP_stack_value] $r1
	.loc	1 17 5 prologue_end             @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:17:5
	cmp	r1, #2
.Ltmp16:
	@DEBUG_VALUE: te_kth:l <- 0
	.loc	1 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:5
	str	r2, [sp]                        @ 4-byte Spill
.Ltmp17:
	@DEBUG_VALUE: te_kth:k <- [$sp+0]
	add.w	r2, r0, r2, lsl #3
	.loc	1 17 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:17:5
	str	r2, [sp, #4]                    @ 4-byte Spill
	blt.w	.LBB1_25
.Ltmp18:
@ %bb.1:
	@DEBUG_VALUE: te_kth:k <- [$sp+0]
	@DEBUG_VALUE: te_kth:l <- 0
	@DEBUG_VALUE: te_kth:m <- [DW_OP_constu 1, DW_OP_minus, DW_OP_stack_value] $r1
	@DEBUG_VALUE: te_kth:n <- $r1
	@DEBUG_VALUE: te_kth:a <- $r0
	.loc	1 16 22 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:16:22
	subs	r3, r1, #1
.Ltmp19:
	@DEBUG_VALUE: te_kth:m <- $r3
	.loc	1 17 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:17:5
	add.w	r9, r0, #24
	sub.w	r10, r0, #24
	movs	r2, #0
	b	.LBB1_3
.Ltmp20:
	.loc	1 0 5 is_stmt 0                 @ :0:5
.Ltmp21:
	.p2align	3
.LBB1_2:                                @   in Loop: Header=BB1_3 Depth=1
	@DEBUG_VALUE: j <- $r1
	@DEBUG_VALUE: i <- $lr
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:m <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_kth:l <- $r2
	@DEBUG_VALUE: te_kth:k <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	ldr	r3, [sp]                        @ 4-byte Reload
.Ltmp22:
	.loc	1 25 15 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:25:15
	cmp	r1, r3
	it	lt
	movlt	r2, lr
.Ltmp23:
	@DEBUG_VALUE: te_kth:l <- $r2
	.loc	1 26 15                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:26:15
	cmp	r3, lr
	ldr	r3, [sp, #8]                    @ 4-byte Reload
	it	lt
	movlt	r3, r1
.Ltmp24:
	@DEBUG_VALUE: te_kth:m <- $r3
	.loc	1 17 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:17:5
	cmp	r2, r3
	bge.w	.LBB1_25
.Ltmp25:
.LBB1_3:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB1_5 Depth 2
                                        @       Child Loop BB1_6 Depth 3
                                        @       Child Loop BB1_15 Depth 3
	@DEBUG_VALUE: te_kth:m <- $r3
	@DEBUG_VALUE: te_kth:k <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_kth:m <- $r3
	@DEBUG_VALUE: te_kth:l <- $r2
	.loc	1 18 20                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:18:20
	ldr	r1, [sp, #4]                    @ 4-byte Reload
.Ltmp26:
	@DEBUG_VALUE: te_kth:n <- [DW_OP_LLVM_entry_value 1] $r1
	.loc	1 0 20 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:20
	mov	lr, r2
	str	r3, [sp, #8]                    @ 4-byte Spill
.Ltmp27:
	@DEBUG_VALUE: te_kth:m <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: j <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	1 18 20                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:18:20
	vldr	d0, [r1]
.Ltmp28:
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: i <- $r2
	@DEBUG_VALUE: j <- $r3
	.loc	1 0 20                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:20
	mov	r1, r3
	b	.LBB1_5
.Ltmp29:
	.p2align	3
.LBB1_4:                                @   in Loop: Header=BB1_5 Depth=2
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:m <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_kth:l <- $r2
	@DEBUG_VALUE: te_kth:k <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: i <- $lr
	@DEBUG_VALUE: j <- $r1
	.loc	1 24 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:24:9
	cmp	lr, r1
	bgt	.LBB1_2
.Ltmp30:
.LBB1_5:                                @   Parent Loop BB1_3 Depth=1
                                        @ =>  This Loop Header: Depth=2
                                        @       Child Loop BB1_6 Depth 3
                                        @       Child Loop BB1_15 Depth 3
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:m <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_kth:l <- $r2
	@DEBUG_VALUE: te_kth:k <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: i <- $lr
	@DEBUG_VALUE: j <- $r1
	.loc	1 21 13 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:13
	add.w	r3, r9, lr, lsl #3
	mov	r8, lr
.Ltmp31:
	@DEBUG_VALUE: i <- $r8
	@DEBUG_VALUE: i <- $r8
	@DEBUG_VALUE: i <- $r8
	.loc	1 0 13                          @ :0:13
.Ltmp32:
	.p2align	3
.LBB1_6:                                @   Parent Loop BB1_3 Depth=1
                                        @     Parent Loop BB1_5 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	@DEBUG_VALUE: i <- $r8
	@DEBUG_VALUE: j <- $r1
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:m <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_kth:l <- $r2
	@DEBUG_VALUE: te_kth:k <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: i <- $r8
	.loc	1 21 20 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:20
	vldr	d1, [r3, #-24]
	.loc	1 21 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:31
	add.w	r6, r8, #1
.Ltmp33:
	@DEBUG_VALUE: i <- $r6
	.loc	1 21 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:13
	vcmp.f64	d1, d0
	vmrs	APSR_nzcv, fpscr
	bpl	.LBB1_11
.Ltmp34:
@ %bb.7:                                @   in Loop: Header=BB1_6 Depth=3
	@DEBUG_VALUE: i <- $r6
	@DEBUG_VALUE: j <- $r1
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:m <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_kth:l <- $r2
	@DEBUG_VALUE: te_kth:k <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: i <- $r6
	.loc	1 21 20                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:20
	vldr	d1, [r3, #-16]
	.loc	1 21 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:31
	add.w	r4, r8, #2
.Ltmp35:
	@DEBUG_VALUE: i <- $r4
	.loc	1 21 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:13
	vcmp.f64	d1, d0
	vmrs	APSR_nzcv, fpscr
	bpl	.LBB1_12
.Ltmp36:
@ %bb.8:                                @   in Loop: Header=BB1_6 Depth=3
	@DEBUG_VALUE: i <- $r4
	@DEBUG_VALUE: j <- $r1
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:m <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_kth:l <- $r2
	@DEBUG_VALUE: te_kth:k <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: i <- $r4
	.loc	1 21 20                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:20
	vldr	d1, [r3, #-8]
.Ltmp37:
	@DEBUG_VALUE: i <- [DW_OP_plus_uconst 3, DW_OP_stack_value] $r8
	.loc	1 21 13 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:13
	vcmp.f64	d1, d0
	vmrs	APSR_nzcv, fpscr
	bpl	.LBB1_13
.Ltmp38:
@ %bb.9:                                @   in Loop: Header=BB1_6 Depth=3
	@DEBUG_VALUE: i <- [DW_OP_plus_uconst 3, DW_OP_stack_value] $r8
	@DEBUG_VALUE: j <- $r1
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:m <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_kth:l <- $r2
	@DEBUG_VALUE: te_kth:k <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: i <- [DW_OP_plus_uconst 3, DW_OP_stack_value] $r8
	.loc	1 21 20 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:20
	vldr	d1, [r3]
	.loc	1 21 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:31
	add.w	r8, r8, #4
.Ltmp39:
	@DEBUG_VALUE: i <- $r8
	.loc	1 21 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:13
	adds	r3, #32
	vcmp.f64	d1, d0
	vmrs	APSR_nzcv, fpscr
	bmi	.LBB1_6
.Ltmp40:
@ %bb.10:                               @   in Loop: Header=BB1_5 Depth=2
	@DEBUG_VALUE: i <- $r8
	@DEBUG_VALUE: j <- $r1
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:m <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_kth:l <- $r2
	@DEBUG_VALUE: te_kth:k <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	.loc	1 21 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:13
	sub.w	r11, r3, #32
	sub.w	lr, r8, #1
	b	.LBB1_14
.Ltmp41:
	.loc	1 0 13 is_stmt 0                @ :0:13
.Ltmp42:
	.p2align	3
.LBB1_11:                               @   in Loop: Header=BB1_5 Depth=2
	@DEBUG_VALUE: i <- $r6
	@DEBUG_VALUE: j <- $r1
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:m <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_kth:l <- $r2
	@DEBUG_VALUE: te_kth:k <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	add.w	r11, r0, r8, lsl #3
	mov	lr, r8
	mov	r8, r6
.Ltmp43:
	@DEBUG_VALUE: i <- $r8
	@DEBUG_VALUE: i <- $r8
	.loc	1 22 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:13
	b	.LBB1_14
.Ltmp44:
	.loc	1 0 13                          @ :0:13
.Ltmp45:
	.p2align	3
.LBB1_12:                               @   in Loop: Header=BB1_5 Depth=2
	@DEBUG_VALUE: i <- $r4
	@DEBUG_VALUE: j <- $r1
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:m <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_kth:l <- $r2
	@DEBUG_VALUE: te_kth:k <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	.loc	1 21 0 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21
	add.w	r11, r0, r6, lsl #3
	mov	lr, r6
	mov	r8, r4
.Ltmp46:
	@DEBUG_VALUE: i <- $r8
	@DEBUG_VALUE: i <- $r8
	.loc	1 21 13 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:13
	b	.LBB1_14
.Ltmp47:
	.loc	1 0 13                          @ :0:13
.Ltmp48:
	.p2align	3
.LBB1_13:                               @   in Loop: Header=BB1_5 Depth=2
	@DEBUG_VALUE: i <- [DW_OP_plus_uconst 3, DW_OP_stack_value] $r8
	@DEBUG_VALUE: j <- $r1
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:m <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_kth:l <- $r2
	@DEBUG_VALUE: te_kth:k <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	.loc	1 21 0 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21
	add.w	r11, r0, r4, lsl #3
	.loc	1 21 13 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:13
	add.w	r8, r8, #3
.Ltmp49:
	.loc	1 0 13                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:13
	mov	lr, r4
.Ltmp50:
.LBB1_14:                               @   in Loop: Header=BB1_5 Depth=2
	@DEBUG_VALUE: j <- $r1
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:m <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_kth:l <- $r2
	@DEBUG_VALUE: te_kth:k <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	.loc	1 22 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:13
	add.w	r3, r10, r1, lsl #3
.Ltmp51:
	.loc	1 0 13                          @ :0:13
.Ltmp52:
	.p2align	3
.LBB1_15:                               @   Parent Loop BB1_3 Depth=1
                                        @     Parent Loop BB1_5 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	@DEBUG_VALUE: j <- $r1
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:m <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_kth:l <- $r2
	@DEBUG_VALUE: te_kth:k <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: j <- $r1
	.loc	1 22 24 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:24
	vldr	d2, [r3, #24]
	.loc	1 22 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:31
	subs	r5, r1, #1
.Ltmp53:
	@DEBUG_VALUE: j <- $r5
	.loc	1 22 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:13
	vcmp.f64	d0, d2
	vmrs	APSR_nzcv, fpscr
	bpl	.LBB1_20
.Ltmp54:
@ %bb.16:                               @   in Loop: Header=BB1_15 Depth=3
	@DEBUG_VALUE: j <- $r5
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:m <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_kth:l <- $r2
	@DEBUG_VALUE: te_kth:k <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: j <- $r5
	.loc	1 22 24                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:24
	vldr	d2, [r3, #16]
	.loc	1 22 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:31
	subs	r4, r1, #2
.Ltmp55:
	@DEBUG_VALUE: j <- $r4
	.loc	1 22 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:13
	vcmp.f64	d0, d2
	vmrs	APSR_nzcv, fpscr
	bpl	.LBB1_21
.Ltmp56:
@ %bb.17:                               @   in Loop: Header=BB1_15 Depth=3
	@DEBUG_VALUE: j <- $r4
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:m <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_kth:l <- $r2
	@DEBUG_VALUE: te_kth:k <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: j <- $r4
	.loc	1 22 24                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:24
	vldr	d2, [r3, #8]
.Ltmp57:
	@DEBUG_VALUE: j <- [DW_OP_constu 3, DW_OP_minus, DW_OP_stack_value] $r1
	.loc	1 22 13 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:13
	vcmp.f64	d0, d2
	vmrs	APSR_nzcv, fpscr
	bpl	.LBB1_22
.Ltmp58:
@ %bb.18:                               @   in Loop: Header=BB1_15 Depth=3
	@DEBUG_VALUE: j <- [DW_OP_constu 3, DW_OP_minus, DW_OP_stack_value] $r1
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:m <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_kth:l <- $r2
	@DEBUG_VALUE: te_kth:k <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: j <- [DW_OP_constu 3, DW_OP_minus, DW_OP_stack_value] $r1
	.loc	1 22 24 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:24
	vldr	d2, [r3]
	.loc	1 22 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:31
	subs	r1, #4
.Ltmp59:
	@DEBUG_VALUE: j <- $r1
	.loc	1 22 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:13
	subs	r3, #32
	vcmp.f64	d0, d2
	vmrs	APSR_nzcv, fpscr
	bmi	.LBB1_15
.Ltmp60:
@ %bb.19:                               @   in Loop: Header=BB1_5 Depth=2
	@DEBUG_VALUE: j <- $r1
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:m <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_kth:l <- $r2
	@DEBUG_VALUE: te_kth:k <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	.loc	1 22 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:13
	adds	r3, #32
	add.w	r12, r1, #1
	mov	r5, r1
.Ltmp61:
	@DEBUG_VALUE: j <- $r5
	@DEBUG_VALUE: j <- $r5
	.loc	1 0 13 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:13
	b	.LBB1_23
.Ltmp62:
	.p2align	3
.LBB1_20:                               @   in Loop: Header=BB1_5 Depth=2
	@DEBUG_VALUE: j <- $r5
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:m <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_kth:l <- $r2
	@DEBUG_VALUE: te_kth:k <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	add.w	r3, r0, r1, lsl #3
	mov	r12, r1
.Ltmp63:
	.loc	1 23 19                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:23:19
	b	.LBB1_23
.Ltmp64:
	.loc	1 0 19                          @ :0:19
.Ltmp65:
	.p2align	3
.LBB1_21:                               @   in Loop: Header=BB1_5 Depth=2
	@DEBUG_VALUE: j <- $r4
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:m <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_kth:l <- $r2
	@DEBUG_VALUE: te_kth:k <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	.loc	1 22 0 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22
	add.w	r3, r0, r5, lsl #3
	mov	r12, r5
	mov	r5, r4
.Ltmp66:
	@DEBUG_VALUE: j <- $r5
	@DEBUG_VALUE: j <- $r5
	.loc	1 22 13 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:13
	b	.LBB1_23
.Ltmp67:
	.loc	1 0 13                          @ :0:13
.Ltmp68:
	.p2align	3
.LBB1_22:                               @   in Loop: Header=BB1_5 Depth=2
	@DEBUG_VALUE: j <- [DW_OP_constu 3, DW_OP_minus, DW_OP_stack_value] $r1
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:m <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_kth:l <- $r2
	@DEBUG_VALUE: te_kth:k <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	.loc	1 22 0 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22
	add.w	r3, r0, r4, lsl #3
	.loc	1 22 13 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:13
	subs	r5, r1, #3
	mov	r12, r4
.Ltmp69:
.LBB1_23:                               @   in Loop: Header=BB1_5 Depth=2
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:m <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_kth:l <- $r2
	@DEBUG_VALUE: te_kth:k <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	.loc	1 23 19 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:23:19
	cmp	lr, r12
	mov	r1, r12
	bgt.w	.LBB1_4
.Ltmp70:
@ %bb.24:                               @   in Loop: Header=BB1_5 Depth=2
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:m <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_kth:l <- $r2
	@DEBUG_VALUE: te_kth:k <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: w <- $d1
	.loc	1 0 19 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:19
	mov	lr, r8
.Ltmp71:
	@DEBUG_VALUE: i <- $lr
	mov	r1, r5
.Ltmp72:
	@DEBUG_VALUE: j <- $r1
	.loc	1 23 49 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:23:49
	vstr	d2, [r11]
	.loc	1 23 62                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:23:62
	vstr	d1, [r3]
.Ltmp73:
	@DEBUG_VALUE: i <- $r8
	@DEBUG_VALUE: j <- $r5
	.loc	1 0 62 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:62
	b	.LBB1_4
.Ltmp74:
.LBB1_25:
	@DEBUG_VALUE: te_kth:k <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	.loc	1 28 12 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:28:12
	ldr	r0, [sp, #4]                    @ 4-byte Reload
.Ltmp75:
	@DEBUG_VALUE: te_kth:a <- [DW_OP_LLVM_entry_value 1] $r0
	vldr	d0, [r0]
	.loc	1 28 5 epilogue_begin is_stmt 0 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:28:5
	add	sp, #12
.Ltmp76:
	pop.w	{r8, r9, r10, r11}
	pop	{r4, r5, r6, r7, pc}
.Ltmp77:
.Lfunc_end1:
	.size	te_kth, .Lfunc_end1-te_kth
	.cfi_endproc
	.fnend
                                        @ -- End function
	.section	.text.te_median,"ax",%progbits
	.globl	te_median                       @ -- Begin function te_median
	.p2align	3
	.type	te_median,%function
	.code	16
	.thumb_func
te_median:                              @ @te_median
.Lfunc_begin2:
	.loc	1 32 0 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:32:0
	.fnstart
	.cfi_startproc
@ %bb.0:
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: te_median:n <- $r1
	vldr	d0, .LCPI2_1
.Ltmp78:
	.loc	1 35 11 prologue_end            @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:35:11
	cmp	r1, #1
.Ltmp79:
	.loc	1 43 1                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:43:1
	it	lt
	bxlt	lr
.Ltmp80:
.LBB2_1:
	@DEBUG_VALUE: te_median:n <- $r1
	@DEBUG_VALUE: te_median:a <- $r0
	.loc	1 0 1 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:1
	.save	{r4, r5, r6, r7, lr}
	push	{r4, r5, r6, r7, lr}
	.cfi_def_cfa_offset 20
	.cfi_offset lr, -4
	.cfi_offset r7, -8
	.cfi_offset r6, -12
	.cfi_offset r5, -16
	.cfi_offset r4, -20
	.setfp	r7, sp, #12
	add	r7, sp, #12
	.cfi_def_cfa r7, 8
	.save	{r8, r9, r10, r11}
	push.w	{r8, r9, r10, r11}
	.cfi_offset r11, -24
	.cfi_offset r10, -28
	.cfi_offset r9, -32
	.cfi_offset r8, -36
	.pad	#16
	sub	sp, #16
	movw	r12, #0
.Ltmp81:
	.loc	1 36 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:36:5
	add.w	r2, r0, #16
	movs	r3, #0
	movt	r12, #32752
.Ltmp82:
.LBB2_2:                                @ =>This Inner Loop Header: Depth=1
	@DEBUG_VALUE: te_median:n <- $r1
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: te_median:i <- [DW_OP_consts 18446744073709551612, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_stack_value] $r3
	.loc	1 36 39 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:36:39
	ldrd	r6, r5, [r2, #-16]
	.loc	1 36 33 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:36:33
	bic	r5, r5, #-2147483648
	rsbs	r6, r6, #0
	sbcs.w	r6, r12, r5
.Ltmp83:
	@DEBUG_VALUE: te_median:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r3
	blo.w	.LBB2_71
.Ltmp84:
@ %bb.3:                                @   in Loop: Header=BB2_2 Depth=1
	@DEBUG_VALUE: te_median:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r3
	@DEBUG_VALUE: te_median:n <- $r1
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: te_median:i <- [DW_OP_consts 18446744073709551612, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 1, DW_OP_plus, DW_OP_stack_value] $r3
	.loc	1 36 19 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:36:19
	adds	r6, r1, r3
.Ltmp85:
	.loc	1 36 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:36:5
	cmp	r6, #1
	beq	.LBB2_10
.Ltmp86:
@ %bb.4:                                @   in Loop: Header=BB2_2 Depth=1
	@DEBUG_VALUE: te_median:i <- [DW_OP_consts 18446744073709551612, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 1, DW_OP_plus, DW_OP_stack_value] $r3
	@DEBUG_VALUE: te_median:n <- $r1
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: te_median:i <- [DW_OP_consts 18446744073709551612, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 1, DW_OP_plus, DW_OP_stack_value] $r3
	.loc	1 36 39                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:36:39
	ldrd	r5, r4, [r2, #-8]
	.loc	1 36 33 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:36:33
	bic	r4, r4, #-2147483648
	rsbs	r5, r5, #0
	sbcs.w	r5, r12, r4
.Ltmp87:
	@DEBUG_VALUE: te_median:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r3
	blo.w	.LBB2_71
.Ltmp88:
@ %bb.5:                                @   in Loop: Header=BB2_2 Depth=1
	@DEBUG_VALUE: te_median:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r3
	@DEBUG_VALUE: te_median:n <- $r1
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: te_median:i <- [DW_OP_consts 18446744073709551612, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 2, DW_OP_plus, DW_OP_stack_value] $r3
	.loc	1 36 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:36:5
	cmp	r6, #2
	beq	.LBB2_10
.Ltmp89:
@ %bb.6:                                @   in Loop: Header=BB2_2 Depth=1
	@DEBUG_VALUE: te_median:i <- [DW_OP_consts 18446744073709551612, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 2, DW_OP_plus, DW_OP_stack_value] $r3
	@DEBUG_VALUE: te_median:n <- $r1
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: te_median:i <- [DW_OP_consts 18446744073709551612, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 2, DW_OP_plus, DW_OP_stack_value] $r3
	.loc	1 36 39                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:36:39
	ldrd	r5, r4, [r2]
	.loc	1 36 33 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:36:33
	bic	r4, r4, #-2147483648
	rsbs	r5, r5, #0
	sbcs.w	r5, r12, r4
.Ltmp90:
	@DEBUG_VALUE: te_median:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r3
	blo.w	.LBB2_71
.Ltmp91:
@ %bb.7:                                @   in Loop: Header=BB2_2 Depth=1
	@DEBUG_VALUE: te_median:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r3
	@DEBUG_VALUE: te_median:n <- $r1
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: te_median:i <- [DW_OP_consts 18446744073709551612, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 3, DW_OP_plus, DW_OP_stack_value] $r3
	.loc	1 36 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:36:5
	cmp	r6, #3
	beq	.LBB2_10
.Ltmp92:
@ %bb.8:                                @   in Loop: Header=BB2_2 Depth=1
	@DEBUG_VALUE: te_median:i <- [DW_OP_consts 18446744073709551612, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 3, DW_OP_plus, DW_OP_stack_value] $r3
	@DEBUG_VALUE: te_median:n <- $r1
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: te_median:i <- [DW_OP_consts 18446744073709551612, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 3, DW_OP_plus, DW_OP_stack_value] $r3
	.loc	1 36 39                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:36:39
	ldrd	r6, r5, [r2, #8]
	.loc	1 36 33 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:36:33
	bic	r5, r5, #-2147483648
	rsbs	r6, r6, #0
	sbcs.w	r6, r12, r5
.Ltmp93:
	@DEBUG_VALUE: te_median:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r3
	blo.w	.LBB2_71
.Ltmp94:
@ %bb.9:                                @   in Loop: Header=BB2_2 Depth=1
	@DEBUG_VALUE: te_median:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r3
	@DEBUG_VALUE: te_median:n <- $r1
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: te_median:i <- [DW_OP_consts 18446744073709551612, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r3
	.loc	1 36 19 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:36:19
	subs	r3, #4
.Ltmp95:
	adds	r2, #32
	adds	r6, r1, r3
.Ltmp96:
	.loc	1 36 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:36:5
	bne	.LBB2_2
.Ltmp97:
.LBB2_10:
	@DEBUG_VALUE: te_median:n <- $r1
	@DEBUG_VALUE: te_median:a <- $r0
	.loc	1 38 11                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:11
	lsls	r2, r1, #31
	sub.w	r12, r1, #1
.Ltmp98:
	.loc	1 37 11                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:37:11
	lsr.w	r2, r1, #1
.Ltmp99:
	@DEBUG_VALUE: te_median:h <- $r2
	.loc	1 0 11 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:11
	str	r2, [sp, #12]                   @ 4-byte Spill
.Ltmp100:
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	.loc	1 38 11 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:11
	bne.w	.LBB2_35
.Ltmp101:
@ %bb.11:
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:n <- $r1
	@DEBUG_VALUE: te_median:a <- $r0
	.loc	1 0 11 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:11
	str	r1, [sp]                        @ 4-byte Spill
.Ltmp102:
	@DEBUG_VALUE: te_median:n <- [$sp+0]
	.loc	1 39 25                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:25
	subs	r1, r2, #1
.Ltmp103:
	.loc	1 17 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:17:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	add.w	r11, r0, #24
	sub.w	r8, r0, #24
	mov.w	r10, #0
	str	r1, [sp, #4]                    @ 4-byte Spill
	add.w	r1, r0, r1, lsl #3
	str	r1, [sp, #8]                    @ 4-byte Spill
.Ltmp104:
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_kth:n <- [$sp+0]
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:l <- 0
	.loc	1 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:5
	b	.LBB2_13
.Ltmp105:
	.p2align	3
.LBB2_12:                               @   in Loop: Header=BB2_13 Depth=1
	@DEBUG_VALUE: j <- $r9
	@DEBUG_VALUE: i <- $r5
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r10
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:n <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_median:n <- [$sp+0]
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	.loc	1 25 15 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:25:15 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	cmp	r9, r1
	it	lt
	movlt	r10, r5
.Ltmp106:
	@DEBUG_VALUE: te_kth:l <- $r10
	.loc	1 0 15 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:15
	ldr	r2, [sp, #12]                   @ 4-byte Reload
.Ltmp107:
	.loc	1 26 15 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:26:15 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	cmp	r2, r5
	it	le
	movle	r12, r9
.Ltmp108:
	@DEBUG_VALUE: te_kth:m <- $r12
	.loc	1 17 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:17:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	cmp	r10, r12
	bge.w	.LBB2_61
.Ltmp109:
.LBB2_13:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB2_15 Depth 2
                                        @       Child Loop BB2_16 Depth 3
                                        @       Child Loop BB2_25 Depth 3
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:n <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_median:n <- [$sp+0]
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:l <- $r10
	.loc	1 18 20                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:18:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	mov	r5, r10
	mov	r9, r12
	vldr	d0, [r1]
.Ltmp110:
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: i <- $r10
	@DEBUG_VALUE: j <- $r12
	.loc	1 0 20 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:20
	b	.LBB2_15
.Ltmp111:
	.p2align	3
.LBB2_14:                               @   in Loop: Header=BB2_15 Depth=2
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r10
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:n <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_median:n <- [$sp+0]
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: i <- $r5
	@DEBUG_VALUE: j <- $r9
	.loc	1 24 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:24:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	cmp	r5, r9
	bgt	.LBB2_12
.Ltmp112:
.LBB2_15:                               @   Parent Loop BB2_13 Depth=1
                                        @ =>  This Loop Header: Depth=2
                                        @       Child Loop BB2_16 Depth 3
                                        @       Child Loop BB2_25 Depth 3
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r10
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:n <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_median:n <- [$sp+0]
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: i <- $r5
	@DEBUG_VALUE: j <- $r9
	.loc	1 21 13 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	add.w	r3, r11, r5, lsl #3
	mov	r6, r5
.Ltmp113:
	@DEBUG_VALUE: i <- $r6
	@DEBUG_VALUE: i <- $r6
	@DEBUG_VALUE: i <- $r6
	.loc	1 0 13                          @ :0:13
.Ltmp114:
	.p2align	3
.LBB2_16:                               @   Parent Loop BB2_13 Depth=1
                                        @     Parent Loop BB2_15 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	@DEBUG_VALUE: i <- $r6
	@DEBUG_VALUE: j <- $r9
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r10
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:n <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_median:n <- [$sp+0]
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: i <- $r6
	.loc	1 21 20 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	vldr	d1, [r3, #-24]
	.loc	1 21 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	adds	r1, r6, #1
.Ltmp115:
	@DEBUG_VALUE: i <- $r1
	.loc	1 21 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	vcmp.f64	d1, d0
	vmrs	APSR_nzcv, fpscr
	bpl	.LBB2_21
.Ltmp116:
@ %bb.17:                               @   in Loop: Header=BB2_16 Depth=3
	@DEBUG_VALUE: i <- $r1
	@DEBUG_VALUE: j <- $r9
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r10
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:n <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_median:n <- [$sp+0]
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: i <- $r1
	.loc	1 21 20                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	vldr	d1, [r3, #-16]
	.loc	1 21 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	adds	r2, r6, #2
.Ltmp117:
	@DEBUG_VALUE: i <- $r2
	.loc	1 21 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	vcmp.f64	d1, d0
	vmrs	APSR_nzcv, fpscr
	bpl	.LBB2_22
.Ltmp118:
@ %bb.18:                               @   in Loop: Header=BB2_16 Depth=3
	@DEBUG_VALUE: i <- $r2
	@DEBUG_VALUE: j <- $r9
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r10
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:n <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_median:n <- [$sp+0]
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: i <- $r2
	.loc	1 21 20                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	vldr	d1, [r3, #-8]
.Ltmp119:
	@DEBUG_VALUE: i <- [DW_OP_plus_uconst 3, DW_OP_stack_value] $r6
	.loc	1 21 13 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	vcmp.f64	d1, d0
	vmrs	APSR_nzcv, fpscr
	bpl	.LBB2_23
.Ltmp120:
@ %bb.19:                               @   in Loop: Header=BB2_16 Depth=3
	@DEBUG_VALUE: i <- [DW_OP_plus_uconst 3, DW_OP_stack_value] $r6
	@DEBUG_VALUE: j <- $r9
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r10
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:n <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_median:n <- [$sp+0]
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: i <- [DW_OP_plus_uconst 3, DW_OP_stack_value] $r6
	.loc	1 21 20 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	vldr	d1, [r3]
	.loc	1 21 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	adds	r6, #4
.Ltmp121:
	@DEBUG_VALUE: i <- $r6
	.loc	1 21 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	adds	r3, #32
	vcmp.f64	d1, d0
	vmrs	APSR_nzcv, fpscr
	bmi	.LBB2_16
.Ltmp122:
@ %bb.20:                               @   in Loop: Header=BB2_15 Depth=2
	@DEBUG_VALUE: i <- $r6
	@DEBUG_VALUE: j <- $r9
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r10
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:n <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_median:n <- [$sp+0]
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	.loc	1 21 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	sub.w	r4, r3, #32
	subs	r5, r6, #1
	b	.LBB2_24
.Ltmp123:
	.loc	1 0 13 is_stmt 0                @ :0:13
.Ltmp124:
	.p2align	3
.LBB2_21:                               @   in Loop: Header=BB2_15 Depth=2
	@DEBUG_VALUE: i <- $r1
	@DEBUG_VALUE: j <- $r9
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r10
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:n <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_median:n <- [$sp+0]
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	add.w	r4, r0, r6, lsl #3
	mov	r5, r6
	mov	r6, r1
.Ltmp125:
	@DEBUG_VALUE: i <- $r6
	@DEBUG_VALUE: i <- $r6
	.loc	1 22 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	b	.LBB2_24
.Ltmp126:
	.loc	1 0 13                          @ :0:13
.Ltmp127:
	.p2align	3
.LBB2_22:                               @   in Loop: Header=BB2_15 Depth=2
	@DEBUG_VALUE: i <- $r2
	@DEBUG_VALUE: j <- $r9
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r10
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:n <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_median:n <- [$sp+0]
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	.loc	1 21 0 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	add.w	r4, r0, r1, lsl #3
	mov	r5, r1
	mov	r6, r2
.Ltmp128:
	@DEBUG_VALUE: i <- $r6
	@DEBUG_VALUE: i <- $r6
	.loc	1 21 13 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	b	.LBB2_24
.Ltmp129:
	.loc	1 0 13                          @ :0:13
.Ltmp130:
	.p2align	3
.LBB2_23:                               @   in Loop: Header=BB2_15 Depth=2
	@DEBUG_VALUE: i <- [DW_OP_plus_uconst 3, DW_OP_stack_value] $r6
	@DEBUG_VALUE: j <- $r9
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r10
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:n <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_median:n <- [$sp+0]
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	.loc	1 21 0 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	add.w	r4, r0, r2, lsl #3
	.loc	1 21 13 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	adds	r6, #3
.Ltmp131:
	.loc	1 0 13                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:13
	mov	r5, r2
.Ltmp132:
.LBB2_24:                               @   in Loop: Header=BB2_15 Depth=2
	@DEBUG_VALUE: j <- $r9
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r10
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:n <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_median:n <- [$sp+0]
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	.loc	1 22 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	add.w	r1, r8, r9, lsl #3
.Ltmp133:
	.loc	1 0 13                          @ :0:13
.Ltmp134:
	.p2align	3
.LBB2_25:                               @   Parent Loop BB2_13 Depth=1
                                        @     Parent Loop BB2_15 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	@DEBUG_VALUE: j <- $r9
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r10
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:n <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_median:n <- [$sp+0]
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: j <- $r9
	.loc	1 22 24 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:24 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	vldr	d2, [r1, #24]
	.loc	1 22 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	sub.w	r3, r9, #1
.Ltmp135:
	@DEBUG_VALUE: j <- $r3
	.loc	1 22 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	vcmp.f64	d0, d2
	vmrs	APSR_nzcv, fpscr
	bpl	.LBB2_30
.Ltmp136:
@ %bb.26:                               @   in Loop: Header=BB2_25 Depth=3
	@DEBUG_VALUE: j <- $r3
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r10
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:n <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_median:n <- [$sp+0]
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: j <- $r3
	.loc	1 22 24                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:24 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	vldr	d2, [r1, #16]
	.loc	1 22 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	sub.w	r2, r9, #2
.Ltmp137:
	@DEBUG_VALUE: j <- $r2
	.loc	1 22 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	vcmp.f64	d0, d2
	vmrs	APSR_nzcv, fpscr
	bpl	.LBB2_31
.Ltmp138:
@ %bb.27:                               @   in Loop: Header=BB2_25 Depth=3
	@DEBUG_VALUE: j <- $r2
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r10
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:n <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_median:n <- [$sp+0]
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: j <- $r2
	.loc	1 22 24                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:24 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	vldr	d2, [r1, #8]
.Ltmp139:
	@DEBUG_VALUE: j <- [DW_OP_constu 3, DW_OP_minus, DW_OP_stack_value] $r9
	.loc	1 22 13 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	vcmp.f64	d0, d2
	vmrs	APSR_nzcv, fpscr
	bpl	.LBB2_32
.Ltmp140:
@ %bb.28:                               @   in Loop: Header=BB2_25 Depth=3
	@DEBUG_VALUE: j <- [DW_OP_constu 3, DW_OP_minus, DW_OP_stack_value] $r9
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r10
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:n <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_median:n <- [$sp+0]
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: j <- [DW_OP_constu 3, DW_OP_minus, DW_OP_stack_value] $r9
	.loc	1 22 24 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:24 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	vldr	d2, [r1]
	.loc	1 22 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	sub.w	r9, r9, #4
.Ltmp141:
	@DEBUG_VALUE: j <- $r9
	.loc	1 22 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	subs	r1, #32
	vcmp.f64	d0, d2
	vmrs	APSR_nzcv, fpscr
	bmi	.LBB2_25
.Ltmp142:
@ %bb.29:                               @   in Loop: Header=BB2_15 Depth=2
	@DEBUG_VALUE: j <- $r9
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r10
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:n <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_median:n <- [$sp+0]
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	.loc	1 22 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	add.w	lr, r1, #32
	add.w	r1, r9, #1
	mov	r3, r9
	b	.LBB2_33
.Ltmp143:
	.loc	1 0 13 is_stmt 0                @ :0:13
.Ltmp144:
	.p2align	3
.LBB2_30:                               @   in Loop: Header=BB2_15 Depth=2
	@DEBUG_VALUE: j <- $r3
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r10
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:n <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_median:n <- [$sp+0]
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	add.w	lr, r0, r9, lsl #3
	mov	r1, r9
.Ltmp145:
	.loc	1 23 19                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:23:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	b	.LBB2_33
.Ltmp146:
	.loc	1 0 19                          @ :0:19
.Ltmp147:
	.p2align	3
.LBB2_31:                               @   in Loop: Header=BB2_15 Depth=2
	@DEBUG_VALUE: j <- $r2
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r10
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:n <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_median:n <- [$sp+0]
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	.loc	1 22 0 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	add.w	lr, r0, r3, lsl #3
	mov	r1, r3
	mov	r3, r2
	.loc	1 22 13 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	b	.LBB2_33
.Ltmp148:
	.loc	1 0 13                          @ :0:13
.Ltmp149:
	.p2align	3
.LBB2_32:                               @   in Loop: Header=BB2_15 Depth=2
	@DEBUG_VALUE: j <- [DW_OP_constu 3, DW_OP_minus, DW_OP_stack_value] $r9
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r10
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:n <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_median:n <- [$sp+0]
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	.loc	1 22 0 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	add.w	lr, r0, r2, lsl #3
	.loc	1 22 13 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	sub.w	r3, r9, #3
	mov	r1, r2
.Ltmp150:
.LBB2_33:                               @   in Loop: Header=BB2_15 Depth=2
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r10
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:n <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_median:n <- [$sp+0]
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	.loc	1 23 19 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:23:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	cmp	r5, r1
	mov	r9, r1
	bgt.w	.LBB2_14
.Ltmp151:
@ %bb.34:                               @   in Loop: Header=BB2_15 Depth=2
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r10
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:n <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_median:n <- [$sp+0]
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: w <- $d1
	.loc	1 0 19 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:19
	mov	r5, r6
.Ltmp152:
	@DEBUG_VALUE: i <- $r5
	mov	r9, r3
.Ltmp153:
	@DEBUG_VALUE: j <- $r9
	.loc	1 23 49 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:23:49 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	vstr	d2, [r4]
	.loc	1 23 62                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:23:62 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	vstr	d1, [lr]
.Ltmp154:
	@DEBUG_VALUE: i <- $r6
	@DEBUG_VALUE: j <- $r3
	.loc	1 0 62 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:62
	b	.LBB2_14
.Ltmp155:
.LBB2_35:
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:n <- $r1
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_kth:n <- undef
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_kth:m <- [DW_OP_constu 1, DW_OP_minus, DW_OP_stack_value] undef
	@DEBUG_VALUE: te_kth:l <- 0
	.loc	1 17 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:17:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	cmp.w	r12, #0
	beq.w	.LBB2_70
.Ltmp156:
@ %bb.36:
	@DEBUG_VALUE: te_kth:l <- 0
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:n <- $r1
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: te_kth:m <- $r12
	.loc	1 17 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:17:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	add.w	r10, r0, #24
	sub.w	r11, r0, #24
	mov.w	r8, #0
	add.w	r1, r0, r2, lsl #3
.Ltmp157:
	@DEBUG_VALUE: te_median:n <- [DW_OP_LLVM_entry_value 1] $r1
	str	r1, [sp, #8]                    @ 4-byte Spill
	b	.LBB2_38
.Ltmp158:
	.loc	1 0 5 is_stmt 0                 @ :0:5
.Ltmp159:
	.p2align	3
.LBB2_37:                               @   in Loop: Header=BB2_38 Depth=1
	@DEBUG_VALUE: j <- $r1
	@DEBUG_VALUE: i <- $lr
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r8
	@DEBUG_VALUE: te_median:n <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	ldr	r2, [sp, #12]                   @ 4-byte Reload
.Ltmp160:
	.loc	1 25 15 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:25:15 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	cmp	r1, r2
	it	lt
	movlt	r8, lr
.Ltmp161:
	@DEBUG_VALUE: te_kth:l <- $r8
	.loc	1 26 15                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:26:15 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	cmp	r2, lr
	it	lt
	movlt	r12, r1
.Ltmp162:
	@DEBUG_VALUE: te_kth:m <- $r12
	.loc	1 17 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:17:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	cmp	r8, r12
	bge.w	.LBB2_70
.Ltmp163:
.LBB2_38:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB2_40 Depth 2
                                        @       Child Loop BB2_41 Depth 3
                                        @       Child Loop BB2_50 Depth 3
	@DEBUG_VALUE: te_median:n <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:l <- $r8
	.loc	1 18 20                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:18:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	mov	lr, r8
	vldr	d0, [r1]
.Ltmp164:
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: i <- $r8
	@DEBUG_VALUE: j <- $r12
	.loc	1 0 20 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:20
	mov	r1, r12
	b	.LBB2_40
.Ltmp165:
	.p2align	3
.LBB2_39:                               @   in Loop: Header=BB2_40 Depth=2
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r8
	@DEBUG_VALUE: te_median:n <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: i <- $lr
	@DEBUG_VALUE: j <- $r1
	.loc	1 24 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:24:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	cmp	lr, r1
	bgt	.LBB2_37
.Ltmp166:
.LBB2_40:                               @   Parent Loop BB2_38 Depth=1
                                        @ =>  This Loop Header: Depth=2
                                        @       Child Loop BB2_41 Depth 3
                                        @       Child Loop BB2_50 Depth 3
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r8
	@DEBUG_VALUE: te_median:n <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: i <- $lr
	@DEBUG_VALUE: j <- $r1
	.loc	1 21 13 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	add.w	r3, r10, lr, lsl #3
	mov	r2, lr
.Ltmp167:
	@DEBUG_VALUE: i <- $r2
	.loc	1 0 13                          @ :0:13
.Ltmp168:
	.p2align	3
.LBB2_41:                               @   Parent Loop BB2_38 Depth=1
                                        @     Parent Loop BB2_40 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	@DEBUG_VALUE: i <- $r2
	@DEBUG_VALUE: j <- $r1
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r8
	@DEBUG_VALUE: te_median:n <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: i <- $r2
	.loc	1 21 20 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	vldr	d1, [r3, #-24]
	.loc	1 21 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	adds	r4, r2, #1
.Ltmp169:
	@DEBUG_VALUE: i <- $r4
	.loc	1 21 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	vcmp.f64	d1, d0
	vmrs	APSR_nzcv, fpscr
	bpl	.LBB2_46
.Ltmp170:
@ %bb.42:                               @   in Loop: Header=BB2_41 Depth=3
	@DEBUG_VALUE: i <- $r4
	@DEBUG_VALUE: j <- $r1
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r8
	@DEBUG_VALUE: te_median:n <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: i <- $r4
	.loc	1 21 20                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	vldr	d1, [r3, #-16]
	.loc	1 21 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	adds	r6, r2, #2
.Ltmp171:
	@DEBUG_VALUE: i <- $r6
	.loc	1 21 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	vcmp.f64	d1, d0
	vmrs	APSR_nzcv, fpscr
	bpl	.LBB2_47
.Ltmp172:
@ %bb.43:                               @   in Loop: Header=BB2_41 Depth=3
	@DEBUG_VALUE: i <- $r6
	@DEBUG_VALUE: j <- $r1
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r8
	@DEBUG_VALUE: te_median:n <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: i <- $r6
	.loc	1 21 20                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	vldr	d1, [r3, #-8]
.Ltmp173:
	@DEBUG_VALUE: i <- [DW_OP_plus_uconst 3, DW_OP_stack_value] $r2
	.loc	1 21 13 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	vcmp.f64	d1, d0
	vmrs	APSR_nzcv, fpscr
	bpl	.LBB2_48
.Ltmp174:
@ %bb.44:                               @   in Loop: Header=BB2_41 Depth=3
	@DEBUG_VALUE: i <- [DW_OP_plus_uconst 3, DW_OP_stack_value] $r2
	@DEBUG_VALUE: j <- $r1
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r8
	@DEBUG_VALUE: te_median:n <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: i <- [DW_OP_plus_uconst 3, DW_OP_stack_value] $r2
	.loc	1 21 20 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	vldr	d1, [r3]
	.loc	1 21 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	adds	r2, #4
.Ltmp175:
	@DEBUG_VALUE: i <- $r2
	.loc	1 21 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	adds	r3, #32
	vcmp.f64	d1, d0
	vmrs	APSR_nzcv, fpscr
	bmi	.LBB2_41
.Ltmp176:
@ %bb.45:                               @   in Loop: Header=BB2_40 Depth=2
	@DEBUG_VALUE: i <- $r2
	@DEBUG_VALUE: j <- $r1
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r8
	@DEBUG_VALUE: te_median:n <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	.loc	1 21 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	sub.w	r5, r3, #32
	sub.w	lr, r2, #1
	b	.LBB2_49
.Ltmp177:
	.loc	1 0 13 is_stmt 0                @ :0:13
.Ltmp178:
	.p2align	3
.LBB2_46:                               @   in Loop: Header=BB2_40 Depth=2
	@DEBUG_VALUE: i <- $r4
	@DEBUG_VALUE: j <- $r1
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r8
	@DEBUG_VALUE: te_median:n <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	add.w	r5, r0, r2, lsl #3
	mov	lr, r2
	mov	r2, r4
	.loc	1 22 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	b	.LBB2_49
.Ltmp179:
	.loc	1 0 13                          @ :0:13
.Ltmp180:
	.p2align	3
.LBB2_47:                               @   in Loop: Header=BB2_40 Depth=2
	@DEBUG_VALUE: i <- $r6
	@DEBUG_VALUE: j <- $r1
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r8
	@DEBUG_VALUE: te_median:n <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	.loc	1 21 0 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	add.w	r5, r0, r4, lsl #3
	mov	lr, r4
	mov	r2, r6
	.loc	1 21 13 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	b	.LBB2_49
.Ltmp181:
	.loc	1 0 13                          @ :0:13
.Ltmp182:
	.p2align	3
.LBB2_48:                               @   in Loop: Header=BB2_40 Depth=2
	@DEBUG_VALUE: i <- [DW_OP_plus_uconst 3, DW_OP_stack_value] $r2
	@DEBUG_VALUE: j <- $r1
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r8
	@DEBUG_VALUE: te_median:n <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	.loc	1 21 0 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	add.w	r5, r0, r6, lsl #3
	.loc	1 21 13 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:21:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	adds	r2, #3
.Ltmp183:
	.loc	1 0 13                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:13
	mov	lr, r6
.Ltmp184:
.LBB2_49:                               @   in Loop: Header=BB2_40 Depth=2
	@DEBUG_VALUE: j <- $r1
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r8
	@DEBUG_VALUE: te_median:n <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	.loc	1 22 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	add.w	r4, r11, r1, lsl #3
.Ltmp185:
	.loc	1 0 13                          @ :0:13
.Ltmp186:
	.p2align	3
.LBB2_50:                               @   Parent Loop BB2_38 Depth=1
                                        @     Parent Loop BB2_40 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	@DEBUG_VALUE: j <- $r1
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r8
	@DEBUG_VALUE: te_median:n <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: j <- $r1
	.loc	1 22 24 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:24 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	vldr	d2, [r4, #24]
	.loc	1 22 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	subs	r3, r1, #1
.Ltmp187:
	@DEBUG_VALUE: j <- $r3
	.loc	1 22 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	vcmp.f64	d0, d2
	vmrs	APSR_nzcv, fpscr
	bpl	.LBB2_55
.Ltmp188:
@ %bb.51:                               @   in Loop: Header=BB2_50 Depth=3
	@DEBUG_VALUE: j <- $r3
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r8
	@DEBUG_VALUE: te_median:n <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: j <- $r3
	.loc	1 22 24                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:24 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	vldr	d2, [r4, #16]
	.loc	1 22 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	subs	r6, r1, #2
.Ltmp189:
	@DEBUG_VALUE: j <- $r6
	.loc	1 22 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	vcmp.f64	d0, d2
	vmrs	APSR_nzcv, fpscr
	bpl	.LBB2_56
.Ltmp190:
@ %bb.52:                               @   in Loop: Header=BB2_50 Depth=3
	@DEBUG_VALUE: j <- $r6
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r8
	@DEBUG_VALUE: te_median:n <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: j <- $r6
	.loc	1 22 24                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:24 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	vldr	d2, [r4, #8]
.Ltmp191:
	@DEBUG_VALUE: j <- [DW_OP_constu 3, DW_OP_minus, DW_OP_stack_value] $r1
	.loc	1 22 13 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	vcmp.f64	d0, d2
	vmrs	APSR_nzcv, fpscr
	bpl	.LBB2_58
.Ltmp192:
@ %bb.53:                               @   in Loop: Header=BB2_50 Depth=3
	@DEBUG_VALUE: j <- [DW_OP_constu 3, DW_OP_minus, DW_OP_stack_value] $r1
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r8
	@DEBUG_VALUE: te_median:n <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: j <- [DW_OP_constu 3, DW_OP_minus, DW_OP_stack_value] $r1
	.loc	1 22 24 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:24 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	vldr	d2, [r4]
	.loc	1 22 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	subs	r1, #4
.Ltmp193:
	@DEBUG_VALUE: j <- $r1
	.loc	1 22 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	subs	r4, #32
	vcmp.f64	d0, d2
	vmrs	APSR_nzcv, fpscr
	bmi	.LBB2_50
.Ltmp194:
@ %bb.54:                               @   in Loop: Header=BB2_40 Depth=2
	@DEBUG_VALUE: j <- $r1
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r8
	@DEBUG_VALUE: te_median:n <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	.loc	1 22 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	adds	r4, #32
	add.w	r9, r1, #1
	mov	r3, r1
	b	.LBB2_59
.Ltmp195:
	.loc	1 0 13 is_stmt 0                @ :0:13
.Ltmp196:
	.p2align	3
.LBB2_55:                               @   in Loop: Header=BB2_40 Depth=2
	@DEBUG_VALUE: j <- $r3
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r8
	@DEBUG_VALUE: te_median:n <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	add.w	r4, r0, r1, lsl #3
	mov	r9, r1
.Ltmp197:
	.loc	1 23 19                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:23:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	b	.LBB2_59
.Ltmp198:
	.loc	1 0 19                          @ :0:19
.Ltmp199:
	.p2align	3
.LBB2_56:                               @   in Loop: Header=BB2_40 Depth=2
	@DEBUG_VALUE: j <- $r6
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r8
	@DEBUG_VALUE: te_median:n <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	.loc	1 22 0 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	add.w	r4, r0, r3, lsl #3
	mov	r9, r3
	mov	r3, r6
	.loc	1 22 13 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	b	.LBB2_59
.Ltmp200:
	.loc	1 0 13                          @ :0:13
.Ltmp201:
	.p2align	3
@ %bb.57:
.LCPI2_1:
	.long	0                               @ double NaN
	.long	2146959360
	.p2align	3
.LBB2_58:                               @   in Loop: Header=BB2_40 Depth=2
.Ltmp202:
	@DEBUG_VALUE: j <- [DW_OP_constu 3, DW_OP_minus, DW_OP_stack_value] $r1
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r8
	@DEBUG_VALUE: te_median:n <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	.loc	1 22 0 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	add.w	r4, r0, r6, lsl #3
	.loc	1 22 13 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:22:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	subs	r3, r1, #3
	mov	r9, r6
.Ltmp203:
.LBB2_59:                               @   in Loop: Header=BB2_40 Depth=2
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r8
	@DEBUG_VALUE: te_median:n <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	.loc	1 23 19 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:23:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	cmp	lr, r9
	mov	r1, r9
	bgt.w	.LBB2_39
.Ltmp204:
@ %bb.60:                               @   in Loop: Header=BB2_40 Depth=2
	@DEBUG_VALUE: x <- $d0
	@DEBUG_VALUE: te_kth:l <- $r8
	@DEBUG_VALUE: te_median:n <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: w <- $d1
	.loc	1 0 19 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:19
	mov	lr, r2
.Ltmp205:
	@DEBUG_VALUE: i <- $lr
	mov	r1, r3
.Ltmp206:
	@DEBUG_VALUE: j <- $r1
	.loc	1 23 49 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:23:49 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	vstr	d2, [r5]
	.loc	1 23 62                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:23:62 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	vstr	d1, [r4]
.Ltmp207:
	@DEBUG_VALUE: i <- $r2
	@DEBUG_VALUE: j <- $r3
	.loc	1 0 62 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:62
	b	.LBB2_39
.Ltmp208:
.LBB2_61:
	@DEBUG_VALUE: te_kth:l <- $r10
	@DEBUG_VALUE: te_kth:m <- $r12
	@DEBUG_VALUE: te_kth:n <- [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_median:n <- [$sp+0]
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	.loc	1 28 12 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:28:12 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	ldr	r1, [sp, #8]                    @ 4-byte Reload
.Ltmp209:
	.loc	1 41 0                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:41
	adds	r3, r2, #1
	ldr	r4, [sp]                        @ 4-byte Reload
.Ltmp210:
	@DEBUG_VALUE: te_median:n <- $r4
	.loc	1 28 12                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:28:12 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:39:10 ]
	vldr	d0, [r1]
.Ltmp211:
	@DEBUG_VALUE: te_median:lo <- $d0
	.loc	1 40 10 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:40:10
	add.w	r1, r0, r2, lsl #3
.Ltmp212:
	.loc	1 41 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:41:5
	cmp	r3, r4
.Ltmp213:
	.loc	1 40 10                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:40:10
	vldr	d1, [r1]
.Ltmp214:
	@DEBUG_VALUE: te_median:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r2
	@DEBUG_VALUE: te_median:hi <- $d1
	@DEBUG_VALUE: te_median:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r2
	.loc	1 41 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:41:5
	bge	.LBB2_69
.Ltmp215:
@ %bb.62:
	@DEBUG_VALUE: te_median:hi <- $d1
	@DEBUG_VALUE: te_median:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r2
	@DEBUG_VALUE: te_median:lo <- $d0
	@DEBUG_VALUE: te_median:n <- $r4
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	.loc	1 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:5
	mov	r5, r2
.Ltmp216:
	@DEBUG_VALUE: te_median:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r5
	.loc	1 41 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:41:5
	subs	r1, r2, r4
	movs	r2, #3
	subs	r6, r4, r5
	bics.w	r1, r2, r1
	sub.w	r2, r6, #2
	beq	.LBB2_66
.Ltmp217:
@ %bb.63:
	@DEBUG_VALUE: te_median:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r5
	@DEBUG_VALUE: te_median:hi <- $d1
	@DEBUG_VALUE: te_median:lo <- $d0
	@DEBUG_VALUE: te_median:n <- $r4
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: te_median:hi <- $d1
	.loc	1 41 37 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:41:37
	add.w	r3, r0, r3, lsl #3
	vldr	d2, [r3]
.Ltmp218:
	.loc	1 41 0 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:41
	adds	r3, r5, #2
.Ltmp219:
	@DEBUG_VALUE: te_median:i <- $r3
	.loc	1 41 42 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:41:42
	vcmp.f64	d1, d2
	vmrs	APSR_nzcv, fpscr
	vselgt.f64	d1, d2, d1
.Ltmp220:
	@DEBUG_VALUE: te_median:hi <- $d1
	@DEBUG_VALUE: te_median:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
	.loc	1 41 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:41:5
	cmp	r1, #1
	beq	.LBB2_66
.Ltmp221:
@ %bb.64:
	@DEBUG_VALUE: te_median:hi <- $d1
	@DEBUG_VALUE: te_median:lo <- $d0
	@DEBUG_VALUE: te_median:n <- $r4
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: te_median:hi <- $d1
	.loc	1 41 37                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:41:37
	add.w	r3, r0, r3, lsl #3
	vldr	d2, [r3]
.Ltmp222:
	.loc	1 41 0 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:41
	adds	r3, r5, #3
.Ltmp223:
	@DEBUG_VALUE: te_median:i <- $r3
	.loc	1 41 42 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:41:42
	vcmp.f64	d1, d2
	vmrs	APSR_nzcv, fpscr
	vselgt.f64	d1, d2, d1
.Ltmp224:
	@DEBUG_VALUE: te_median:hi <- $d1
	@DEBUG_VALUE: te_median:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
	.loc	1 41 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:41:5
	cmp	r1, #2
	beq	.LBB2_66
.Ltmp225:
@ %bb.65:
	@DEBUG_VALUE: te_median:hi <- $d1
	@DEBUG_VALUE: te_median:lo <- $d0
	@DEBUG_VALUE: te_median:n <- $r4
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	@DEBUG_VALUE: te_median:hi <- $d1
	.loc	1 41 37                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:41:37
	add.w	r1, r0, r3, lsl #3
.Ltmp226:
	.loc	1 41 0 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:41
	adds	r3, r5, #4
.Ltmp227:
	@DEBUG_VALUE: te_median:i <- $r3
	.loc	1 41 37                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:41:37
	vldr	d2, [r1]
	.loc	1 41 42 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:41:42
	vcmp.f64	d1, d2
	vmrs	APSR_nzcv, fpscr
	vselgt.f64	d1, d2, d1
.Ltmp228:
	@DEBUG_VALUE: te_median:hi <- $d1
	@DEBUG_VALUE: te_median:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
.LBB2_66:
	@DEBUG_VALUE: te_median:hi <- $d1
	@DEBUG_VALUE: te_median:lo <- $d0
	@DEBUG_VALUE: te_median:n <- $r4
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	.loc	1 41 5 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:41:5
	cmp	r2, #3
	blo	.LBB2_69
.Ltmp229:
@ %bb.67:
	@DEBUG_VALUE: te_median:hi <- $d1
	@DEBUG_VALUE: te_median:lo <- $d0
	@DEBUG_VALUE: te_median:n <- $r4
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	add.w	r0, r0, r3, lsl #3
.Ltmp230:
	@DEBUG_VALUE: te_median:a <- [DW_OP_LLVM_entry_value 1] $r0
	sub.w	r1, r0, #32
	subs	r0, r4, r3
.Ltmp231:
	.loc	1 0 5                           @ :0:5
.Ltmp232:
	.p2align	3
.LBB2_68:                               @ =>This Inner Loop Header: Depth=1
	@DEBUG_VALUE: te_median:hi <- $d1
	@DEBUG_VALUE: te_median:lo <- $d0
	@DEBUG_VALUE: te_median:n <- $r4
	@DEBUG_VALUE: te_median:a <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:hi <- $d1
	.loc	1 41 37 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:41:37
	vldr	d2, [r1, #32]
	.loc	1 41 42 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:41:42
	vcmp.f64	d1, d2
	vmrs	APSR_nzcv, fpscr
	vselgt.f64	d1, d2, d1
.Ltmp233:
	@DEBUG_VALUE: te_median:hi <- $d1
	.loc	1 41 37                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:41:37
	vldr	d2, [r1, #40]
	.loc	1 41 42 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:41:42
	vcmp.f64	d1, d2
	vmrs	APSR_nzcv, fpscr
	vselgt.f64	d1, d2, d1
.Ltmp234:
	@DEBUG_VALUE: te_median:hi <- $d1
	.loc	1 41 37 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:41:37
	vldr	d2, [r1, #48]
	.loc	1 41 42 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:41:42
	vcmp.f64	d1, d2
	vmrs	APSR_nzcv, fpscr
	vselgt.f64	d1, d2, d1
.Ltmp235:
	@DEBUG_VALUE: te_median:hi <- $d1
	.loc	1 41 37 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:41:37
	vldr	d2, [r1, #56]
	adds	r1, #32
.Ltmp236:
	@DEBUG_VALUE: te_median:i <- [DW_OP_plus_uconst 3, DW_OP_stack_value] undef
	.loc	1 41 42 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:41:42
	vcmp.f64	d1, d2
	vmrs	APSR_nzcv, fpscr
	vselgt.f64	d1, d2, d1
.Ltmp237:
	@DEBUG_VALUE: te_median:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 18446744073709551584, DW_OP_consts 8, DW_OP_LLVM_arg 0, DW_OP_mul, DW_OP_plus, DW_OP_LLVM_arg 0, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_LLVM_arg 0, DW_OP_plus, DW_OP_plus, DW_OP_stack_value] undef
	@DEBUG_VALUE: te_median:hi <- $d1
	.loc	1 41 23                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:41:23
	subs	r0, #4
.Ltmp238:
	.loc	1 41 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:41:5
	bne	.LBB2_68
.Ltmp239:
.LBB2_69:
	@DEBUG_VALUE: te_median:hi <- $d1
	@DEBUG_VALUE: te_median:lo <- $d0
	@DEBUG_VALUE: te_median:n <- $r4
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	.loc	1 42 16                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:42:16
	vadd.f64	d0, d0, d1
.Ltmp240:
	.loc	1 0 16 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:16
	vmov.f64	d1, #5.000000e-01
.Ltmp241:
	.loc	1 42 22                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:42:22
	vmul.f64	d0, d0, d1
	b	.LBB2_71
.Ltmp242:
.LBB2_70:
	@DEBUG_VALUE: te_kth:k <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_kth:a <- $r0
	@DEBUG_VALUE: te_median:h <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_median:a <- $r0
	.loc	1 28 12 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:28:12 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:38:23 ]
	add.w	r0, r0, r2, lsl #3
.Ltmp243:
	@DEBUG_VALUE: te_median:a <- [DW_OP_LLVM_entry_value 1] $r0
	vldr	d0, [r0]
.Ltmp244:
.LBB2_71:
	.loc	1 0 12 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:12
	add	sp, #16
	pop.w	{r8, r9, r10, r11}
	pop.w	{r4, r5, r6, r7, lr}
	.loc	1 43 1 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:43:1
	bx	lr
.Ltmp245:
@ %bb.72:
.Lfunc_end2:
	.size	te_median, .Lfunc_end2-te_median
	.cfi_endproc
	.fnend
                                        @ -- End function
	.section	.text.te_np_mod,"ax",%progbits
	.globl	te_np_mod                       @ -- Begin function te_np_mod
	.p2align	3
	.type	te_np_mod,%function
	.code	16
	.thumb_func
te_np_mod:                              @ @te_np_mod
.Lfunc_begin3:
	.loc	1 46 0                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:46:0
	.fnstart
	.cfi_startproc
@ %bb.0:
	@DEBUG_VALUE: te_np_mod:a <- $d0
	@DEBUG_VALUE: te_np_mod:b <- $d1
	.save	{r7, lr}
	push	{r7, lr}
	.cfi_def_cfa_offset 8
	.cfi_offset lr, -4
	.cfi_offset r7, -8
	.setfp	r7, sp
	mov	r7, sp
	.cfi_def_cfa_register r7
	.vsave	{d8}
	vpush	{d8}
	.cfi_offset d8, -16
	vmov.f64	d8, d1
.Ltmp246:
	@DEBUG_VALUE: te_np_mod:b <- $d8
	.loc	1 47 16 prologue_end            @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:47:16
	bl	fmod
.Ltmp247:
	@DEBUG_VALUE: te_np_mod:a <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_np_mod:m <- $d0
	.loc	1 48 11                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:48:11
	vcmp.f64	d0, #0
	vmrs	APSR_nzcv, fpscr
	beq	.LBB3_2
.Ltmp248:
@ %bb.1:
	@DEBUG_VALUE: te_np_mod:m <- $d0
	@DEBUG_VALUE: te_np_mod:a <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_np_mod:b <- $d8
	.loc	1 49 16                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:49:16
	vcmp.f64	d8, #0
	movs	r0, #0
	vmrs	APSR_nzcv, fpscr
	mov.w	r1, #0
	.loc	1 49 23 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:49:23
	vcmp.f64	d0, #0
	.loc	1 49 16                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:49:16
	it	mi
	movmi	r1, #1
	.loc	1 49 23                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:49:23
	vmrs	APSR_nzcv, fpscr
	it	pl
	movpl	r0, #1
	vadd.f64	d1, d8, d0
	eors	r1, r0
	vseleq.f64	d0, d1, d0
.Ltmp249:
	@DEBUG_VALUE: te_np_mod:m <- $d0
	.loc	1 53 5 epilogue_begin is_stmt 1 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:53:5
	vpop	{d8}
.Ltmp250:
	@DEBUG_VALUE: te_np_mod:b <- [DW_OP_LLVM_entry_value 1] $d1
	pop	{r7, pc}
.Ltmp251:
.LBB3_2:
	@DEBUG_VALUE: te_np_mod:m <- $d0
	@DEBUG_VALUE: te_np_mod:a <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_np_mod:b <- $d8
	.loc	1 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:5
	vldr	d0, .LCPI3_0
.Ltmp252:
	.loc	1 51 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:51:13
	vmov	r0, r1, d8
	vmov	r0, r2, d0
	lsrs	r1, r1, #31
	bfi	r2, r1, #31, #1
	vmov	d0, r0, r2
.Ltmp253:
	@DEBUG_VALUE: te_np_mod:m <- $d0
	.loc	1 53 5 epilogue_begin           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:53:5
	vpop	{d8}
.Ltmp254:
	@DEBUG_VALUE: te_np_mod:b <- [DW_OP_LLVM_entry_value 1] $d1
	pop	{r7, pc}
.Ltmp255:
	.loc	1 0 5 is_stmt 0                 @ :0:5
.Ltmp256:
	.p2align	3
@ %bb.3:
.LCPI3_0:
	.long	0                               @ double 0
	.long	0
.Lfunc_end3:
	.size	te_np_mod, .Lfunc_end3-te_np_mod
	.cfi_endproc
	.fnend
                                        @ -- End function
	.section	.text.te_unwrap_corr,"ax",%progbits
	.globl	te_unwrap_corr                  @ -- Begin function te_unwrap_corr
	.p2align	3
	.type	te_unwrap_corr,%function
	.code	16
	.thumb_func
te_unwrap_corr:                         @ @te_unwrap_corr
.Lfunc_begin4:
	.loc	1 58 0 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:58:0
	.fnstart
	.cfi_startproc
@ %bb.0:
	@DEBUG_VALUE: te_unwrap_corr:dd <- $d0
	.save	{r7, lr}
	push	{r7, lr}
	.cfi_def_cfa_offset 8
	.cfi_offset lr, -4
	.cfi_offset r7, -8
	.setfp	r7, sp
	mov	r7, sp
	.cfi_def_cfa_register r7
	.vsave	{d8, d9, d10}
	vpush	{d8, d9, d10}
	.cfi_offset d10, -16
	.cfi_offset d9, -24
	.cfi_offset d8, -32
.Ltmp257:
	.loc	1 60 9 prologue_end             @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:60:9
	vabs.f64	d1, d0
	vldr	d9, .LCPI4_1
	.loc	1 60 18 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:60:18
	vcmp.f64	d1, d9
	vmrs	APSR_nzcv, fpscr
	bpl	.LBB4_2
.Ltmp258:
@ %bb.1:
	@DEBUG_VALUE: te_unwrap_corr:dd <- $d0
	.loc	1 0 18                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:18
	vldr	d0, .LCPI4_0
.Ltmp259:
	@DEBUG_VALUE: te_unwrap_corr:dd <- [DW_OP_LLVM_entry_value 1] $d0
	.loc	1 64 1 epilogue_begin is_stmt 1 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:64:1
	vpop	{d8, d9, d10}
	pop	{r7, pc}
.Ltmp260:
.LBB4_2:
	@DEBUG_VALUE: te_unwrap_corr:dd <- $d0
	.loc	1 61 26 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:61:26
	vadd.f64	d1, d0, d9
.Ltmp261:
	@DEBUG_VALUE: te_np_mod:a <- $d1
	@DEBUG_VALUE: te_np_mod:b <- 6.283185e+00
	.loc	1 0 26                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:26
	vmov.f64	d10, d0
.Ltmp262:
	@DEBUG_VALUE: te_unwrap_corr:dd <- $d10
	vldr	d8, .LCPI4_2
.Ltmp263:
	.loc	1 47 16 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:47:16 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:61:13 ]
	vmov.f64	d0, d1
	vmov.f64	d1, d8
.Ltmp264:
	bl	fmod
.Ltmp265:
	@DEBUG_VALUE: te_np_mod:m <- $d0
	.loc	1 48 11                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:48:11 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:61:13 ]
	vadd.f64	d1, d0, d8
	vcmp.f64	d0, #0
	vmrs	APSR_nzcv, fpscr
	vldr	d2, .LCPI4_3
.Ltmp266:
	@DEBUG_VALUE: te_np_mod:m <- undef
	it	pl
	vmovpl.f64	d1, d0
.Ltmp267:
	.loc	1 61 48                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:61:48
	vadd.f64	d0, d1, d2
.Ltmp268:
	.loc	1 48 11                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:48:11 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:61:13 ]
	vmov.f64	d1, d2
	@DEBUG_VALUE: te_np_mod:b <- 6.283185e+00
	it	ne
	vmovne.f64	d1, d0
.Ltmp269:
	@DEBUG_VALUE: te_unwrap_corr:ddmod <- $d1
	.loc	1 62 25                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:62:25
	vcmp.f64	d1, d2
	vmrs	APSR_nzcv, fpscr
	vcmp.f64	d10, #0
	vseleq.f64	d0, d9, d1
	vmrs	APSR_nzcv, fpscr
	vselgt.f64	d0, d0, d1
.Ltmp270:
	@DEBUG_VALUE: te_unwrap_corr:ddmod <- $d0
	.loc	1 63 18                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:63:18
	vsub.f64	d0, d0, d10
.Ltmp271:
	.loc	1 64 1 epilogue_begin           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:64:1
	vpop	{d8, d9, d10}
.Ltmp272:
	@DEBUG_VALUE: te_unwrap_corr:dd <- [DW_OP_LLVM_entry_value 1] $d0
	pop	{r7, pc}
.Ltmp273:
	.loc	1 0 1 is_stmt 0                 @ :0:1
.Ltmp274:
	.p2align	3
@ %bb.3:
.LCPI4_0:
	.long	0                               @ double 0
	.long	0
.LCPI4_1:
	.long	1413754136                      @ double 3.1415926535897931
	.long	1074340347
.LCPI4_2:
	.long	1413754136                      @ double 6.2831853071795862
	.long	1075388923
.LCPI4_3:
	.long	1413754136                      @ double -3.1415926535897931
	.long	3221823995
.Lfunc_end4:
	.size	te_unwrap_corr, .Lfunc_end4-te_unwrap_corr
	.cfi_endproc
	.fnend
                                        @ -- End function
	.section	.text.te_support_centers,"ax",%progbits
	.globl	te_support_centers              @ -- Begin function te_support_centers
	.p2align	3
	.type	te_support_centers,%function
	.code	16
	.thumb_func
te_support_centers:                     @ @te_support_centers
.Lfunc_begin5:
	.fnstart
	.cfi_startproc
@ %bb.0:
	@DEBUG_VALUE: te_support_centers:lo <- $d0
	@DEBUG_VALUE: te_support_centers:hi <- $d1
	@DEBUG_VALUE: te_support_centers:h <- $d2
	@DEBUG_VALUE: te_support_centers:step_frac <- $d3
	@DEBUG_VALUE: te_support_centers:out <- $r0
	.loc	1 69 23 prologue_end is_stmt 1  @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:69:23
	vadd.f64	d0, d0, d2
.Ltmp275:
	@DEBUG_VALUE: te_support_centers:lo <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_support_centers:first <- $d0
	.loc	1 69 38                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:69:38
	vsub.f64	d4, d1, d2
.Ltmp276:
	@DEBUG_VALUE: te_support_centers:last <- $d4
	.loc	1 0 38 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:38
	vldr	d1, .LCPI5_0
.Ltmp277:
	@DEBUG_VALUE: te_support_centers:hi <- [DW_OP_LLVM_entry_value 1] $d1
	.loc	1 71 22 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:71:22
	vadd.f64	d1, d0, d1
	.loc	1 71 14 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:71:14
	vcmp.f64	d4, d1
	vmrs	APSR_nzcv, fpscr
	@DEBUG_VALUE: te_support_centers:out <- $r0
	bpl	.LBB5_2
.Ltmp278:
@ %bb.1:
	@DEBUG_VALUE: te_support_centers:hi <- [DW_OP_LLVM_entry_value 1] $d1
	@DEBUG_VALUE: te_support_centers:last <- $d4
	@DEBUG_VALUE: te_support_centers:first <- $d0
	@DEBUG_VALUE: te_support_centers:lo <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_support_centers:out <- $r0
	@DEBUG_VALUE: te_support_centers:step_frac <- $d3
	@DEBUG_VALUE: te_support_centers:h <- $d2
	.loc	1 0 14                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:14
	movs	r0, #0
.Ltmp279:
	.loc	1 80 1 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:80:1
	bx	lr
.Ltmp280:
.LBB5_2:
	@DEBUG_VALUE: te_support_centers:hi <- [DW_OP_LLVM_entry_value 1] $d1
	@DEBUG_VALUE: te_support_centers:last <- $d4
	@DEBUG_VALUE: te_support_centers:first <- $d0
	@DEBUG_VALUE: te_support_centers:lo <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_support_centers:out <- $r0
	@DEBUG_VALUE: te_support_centers:step_frac <- $d3
	@DEBUG_VALUE: te_support_centers:h <- $d2
	.loc	1 0 1 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:1
	.save	{r4, r6, r7, lr}
	push	{r4, r6, r7, lr}
	.cfi_def_cfa_offset 16
	.cfi_offset lr, -4
	.cfi_offset r7, -8
	.cfi_offset r6, -12
	.cfi_offset r4, -16
	.setfp	r7, sp, #8
	add	r7, sp, #8
	.cfi_def_cfa r7, 8
	.loc	1 72 22 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:72:22
	vmul.f64	d1, d2, d3
.Ltmp281:
	@DEBUG_VALUE: te_support_centers:step <- $d1
	.loc	1 0 22 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:22
	mov	lr, r0
.Ltmp282:
	@DEBUG_VALUE: te_support_centers:out <- $lr
	.loc	1 74 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:74:9
	cmp	r0, #0
.Ltmp283:
	.loc	1 73 26                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:73:26
	vsub.f64	d2, d4, d0
.Ltmp284:
	@DEBUG_VALUE: te_support_centers:h <- [DW_OP_LLVM_entry_value 1] $d2
	.loc	1 0 26 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:26
	vldr	d4, .LCPI5_1
.Ltmp285:
	.loc	1 73 35                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:73:35
	vdiv.f64	d3, d2, d1
.Ltmp286:
	@DEBUG_VALUE: te_support_centers:step_frac <- [DW_OP_LLVM_entry_value 1] $d3
	.loc	1 73 42                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:73:42
	vadd.f64	d3, d3, d4
	.loc	1 73 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:73:9
	vcvtm.s32.f64	s6, d3
	vmov	r1, s6
	.loc	1 73 50                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:73:50
	add.w	r0, r1, #1
.Ltmp287:
	@DEBUG_VALUE: te_support_centers:n <- $r0
	.loc	1 74 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:74:9
	beq.w	.LBB5_12
.Ltmp288:
@ %bb.3:
	@DEBUG_VALUE: te_support_centers:n <- $r0
	@DEBUG_VALUE: te_support_centers:step_frac <- [DW_OP_LLVM_entry_value 1] $d3
	@DEBUG_VALUE: te_support_centers:h <- [DW_OP_LLVM_entry_value 1] $d2
	@DEBUG_VALUE: te_support_centers:out <- $lr
	@DEBUG_VALUE: te_support_centers:step <- $d1
	@DEBUG_VALUE: te_support_centers:hi <- [DW_OP_LLVM_entry_value 1] $d1
	@DEBUG_VALUE: te_support_centers:first <- $d0
	@DEBUG_VALUE: te_support_centers:lo <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_support_centers:cl <- undef
	@DEBUG_VALUE: te_support_centers:sh <- undef
	@DEBUG_VALUE: te_support_centers:i <- 0
	.loc	1 77 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:9
	cmp	r1, #0
	bmi.w	.LBB5_12
.Ltmp289:
@ %bb.4:
	@DEBUG_VALUE: te_support_centers:i <- 0
	@DEBUG_VALUE: te_support_centers:n <- $r0
	@DEBUG_VALUE: te_support_centers:step_frac <- [DW_OP_LLVM_entry_value 1] $d3
	@DEBUG_VALUE: te_support_centers:h <- [DW_OP_LLVM_entry_value 1] $d2
	@DEBUG_VALUE: te_support_centers:out <- $lr
	@DEBUG_VALUE: te_support_centers:step <- $d1
	@DEBUG_VALUE: te_support_centers:hi <- [DW_OP_LLVM_entry_value 1] $d1
	@DEBUG_VALUE: te_support_centers:first <- $d0
	@DEBUG_VALUE: te_support_centers:lo <- [DW_OP_LLVM_entry_value 1] $d0
	.loc	1 0 9 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:9
	vcvt.f64.s32	d3, s6
	.loc	1 77 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:9
	cmp	r1, #3
	vmov.f64	d4, d0
	and	r12, r0, #3
	vfma.f64	d4, d1, d3
.Ltmp290:
	@DEBUG_VALUE: te_support_centers:cl <- $d4
	.loc	1 0 9                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:9
	vsub.f64	d3, d4, d0
	vsub.f64	d2, d2, d3
	vmov.f64	d3, #5.000000e-01
.Ltmp291:
	vmul.f64	d2, d2, d3
.Ltmp292:
	@DEBUG_VALUE: te_support_centers:sh <- $d2
	.loc	1 77 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:9
	bhs	.LBB5_6
.Ltmp293:
@ %bb.5:
	@DEBUG_VALUE: te_support_centers:sh <- $d2
	@DEBUG_VALUE: te_support_centers:cl <- $d4
	@DEBUG_VALUE: te_support_centers:i <- 0
	@DEBUG_VALUE: te_support_centers:n <- $r0
	@DEBUG_VALUE: te_support_centers:step_frac <- [DW_OP_LLVM_entry_value 1] $d3
	@DEBUG_VALUE: te_support_centers:h <- [DW_OP_LLVM_entry_value 1] $d2
	@DEBUG_VALUE: te_support_centers:out <- $lr
	@DEBUG_VALUE: te_support_centers:step <- $d1
	@DEBUG_VALUE: te_support_centers:hi <- [DW_OP_LLVM_entry_value 1] $d1
	@DEBUG_VALUE: te_support_centers:first <- $d0
	@DEBUG_VALUE: te_support_centers:lo <- [DW_OP_LLVM_entry_value 1] $d0
	.loc	1 0 9                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:9
	movs	r3, #0
	.loc	1 77 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:9
	b	.LBB5_9
.Ltmp294:
.LBB5_6:
	@DEBUG_VALUE: te_support_centers:sh <- $d2
	@DEBUG_VALUE: te_support_centers:cl <- $d4
	@DEBUG_VALUE: te_support_centers:i <- 0
	@DEBUG_VALUE: te_support_centers:n <- $r0
	@DEBUG_VALUE: te_support_centers:step_frac <- [DW_OP_LLVM_entry_value 1] $d3
	@DEBUG_VALUE: te_support_centers:h <- [DW_OP_LLVM_entry_value 1] $d2
	@DEBUG_VALUE: te_support_centers:out <- $lr
	@DEBUG_VALUE: te_support_centers:step <- $d1
	@DEBUG_VALUE: te_support_centers:hi <- [DW_OP_LLVM_entry_value 1] $d1
	@DEBUG_VALUE: te_support_centers:first <- $d0
	@DEBUG_VALUE: te_support_centers:lo <- [DW_OP_LLVM_entry_value 1] $d0
	.loc	1 0 9                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:9
	vmov.f64	d3, #4.000000e+00
	.loc	1 77 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:9
	bic	r2, r0, #3
	sub.w	r1, lr, #32
	movs	r3, #0
	vldr	d4, .LCPI5_2
.Ltmp295:
	.loc	1 0 9                           @ :0:9
.Ltmp296:
	.p2align	3
.LBB5_7:                                @ =>This Inner Loop Header: Depth=1
	@DEBUG_VALUE: te_support_centers:sh <- $d2
	@DEBUG_VALUE: te_support_centers:n <- $r0
	@DEBUG_VALUE: te_support_centers:step_frac <- [DW_OP_LLVM_entry_value 1] $d3
	@DEBUG_VALUE: te_support_centers:h <- [DW_OP_LLVM_entry_value 1] $d2
	@DEBUG_VALUE: te_support_centers:out <- $lr
	@DEBUG_VALUE: te_support_centers:step <- $d1
	@DEBUG_VALUE: te_support_centers:hi <- [DW_OP_LLVM_entry_value 1] $d1
	@DEBUG_VALUE: te_support_centers:first <- $d0
	@DEBUG_VALUE: te_support_centers:lo <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_support_centers:i <- $r3
	.loc	1 77 49 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:49
	vmov.f64	d5, d0
	.loc	1 77 58 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:58
	adds	r4, r3, #1
	.loc	1 77 49                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:49
	vmov.f64	d6, d0
	vfma.f64	d5, d1, d4
	.loc	1 77 29                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:29
	vadd.f64	d4, d4, d3
	.loc	1 77 69 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:69
	vadd.f64	d5, d2, d5
	.loc	1 77 40 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:40
	vstr	d5, [r1, #32]
.Ltmp297:
	@DEBUG_VALUE: te_support_centers:i <- [DW_OP_constu 1, DW_OP_or, DW_OP_stack_value] $r3
	.loc	1 77 58                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:58
	vmov	s10, r4
	adds	r4, r3, #2
	vmov	s14, r4
	adds	r4, r3, #3
	.loc	1 77 29 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:29
	adds	r3, #4
.Ltmp298:
	@DEBUG_VALUE: te_support_centers:i <- $r3
	.loc	1 77 58 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:58
	vcvt.f64.u32	d5, s10
.Ltmp299:
	.loc	1 77 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:9
	cmp	r2, r3
.Ltmp300:
	.loc	1 77 58 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:58
	vcvt.f64.u32	d7, s14
	.loc	1 77 49                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:49
	vfma.f64	d6, d1, d5
	vmov.f64	d5, d0
	.loc	1 77 69 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:69
	vadd.f64	d6, d2, d6
	.loc	1 77 40 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:40
	vstr	d6, [r1, #40]
.Ltmp301:
	@DEBUG_VALUE: te_support_centers:i <- [DW_OP_constu 2, DW_OP_or, DW_OP_stack_value] $r3
	.loc	1 77 58                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:58
	vmov	s12, r4
	.loc	1 77 40 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:40
	add.w	r4, r1, #32
	.loc	1 77 49 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:49
	vfma.f64	d5, d1, d7
	.loc	1 77 58                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:58
	vcvt.f64.u32	d6, s12
	.loc	1 77 69 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:69
	vadd.f64	d5, d2, d5
	.loc	1 77 40 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:40
	vstr	d5, [r1, #48]
.Ltmp302:
	@DEBUG_VALUE: te_support_centers:i <- [DW_OP_constu 3, DW_OP_or, DW_OP_stack_value] $r3
	.loc	1 77 49                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:49
	vmov.f64	d5, d0
	vfma.f64	d5, d1, d6
	.loc	1 77 69 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:69
	vadd.f64	d5, d2, d5
	.loc	1 77 40 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:40
	vstr	d5, [r1, #56]
	mov	r1, r4
.Ltmp303:
	.loc	1 77 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:9
	bne	.LBB5_7
.Ltmp304:
@ %bb.8:
	@DEBUG_VALUE: te_support_centers:i <- [DW_OP_constu 3, DW_OP_or, DW_OP_stack_value] $r3
	@DEBUG_VALUE: te_support_centers:sh <- $d2
	@DEBUG_VALUE: te_support_centers:n <- $r0
	@DEBUG_VALUE: te_support_centers:step_frac <- [DW_OP_LLVM_entry_value 1] $d3
	@DEBUG_VALUE: te_support_centers:h <- [DW_OP_LLVM_entry_value 1] $d2
	@DEBUG_VALUE: te_support_centers:out <- $lr
	@DEBUG_VALUE: te_support_centers:step <- $d1
	@DEBUG_VALUE: te_support_centers:hi <- [DW_OP_LLVM_entry_value 1] $d1
	@DEBUG_VALUE: te_support_centers:first <- $d0
	@DEBUG_VALUE: te_support_centers:lo <- [DW_OP_LLVM_entry_value 1] $d0
	cmp.w	r12, #0
	beq	.LBB5_12
.Ltmp305:
.LBB5_9:
	@DEBUG_VALUE: te_support_centers:sh <- $d2
	@DEBUG_VALUE: te_support_centers:n <- $r0
	@DEBUG_VALUE: te_support_centers:step_frac <- [DW_OP_LLVM_entry_value 1] $d3
	@DEBUG_VALUE: te_support_centers:h <- [DW_OP_LLVM_entry_value 1] $d2
	@DEBUG_VALUE: te_support_centers:out <- $lr
	@DEBUG_VALUE: te_support_centers:step <- $d1
	@DEBUG_VALUE: te_support_centers:hi <- [DW_OP_LLVM_entry_value 1] $d1
	@DEBUG_VALUE: te_support_centers:first <- $d0
	@DEBUG_VALUE: te_support_centers:lo <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_support_centers:i <- $r3
	.loc	1 77 58                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:58
	vmov	s6, r3
	.loc	1 77 33 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:33
	add.w	r1, lr, r3, lsl #3
	.loc	1 77 49                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:49
	vmov.f64	d4, d0
.Ltmp306:
	.loc	1 77 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:9
	cmp.w	r12, #1
.Ltmp307:
	.loc	1 77 58                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:58
	vcvt.f64.u32	d3, s6
	.loc	1 77 49                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:49
	vfma.f64	d4, d1, d3
	.loc	1 77 69 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:69
	vadd.f64	d3, d2, d4
	.loc	1 77 40 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:40
	vstr	d3, [r1]
.Ltmp308:
	@DEBUG_VALUE: te_support_centers:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r3
	.loc	1 77 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:9
	beq	.LBB5_12
.Ltmp309:
@ %bb.10:
	@DEBUG_VALUE: te_support_centers:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r3
	@DEBUG_VALUE: te_support_centers:sh <- $d2
	@DEBUG_VALUE: te_support_centers:n <- $r0
	@DEBUG_VALUE: te_support_centers:step_frac <- [DW_OP_LLVM_entry_value 1] $d3
	@DEBUG_VALUE: te_support_centers:h <- [DW_OP_LLVM_entry_value 1] $d2
	@DEBUG_VALUE: te_support_centers:out <- $lr
	@DEBUG_VALUE: te_support_centers:step <- $d1
	@DEBUG_VALUE: te_support_centers:hi <- [DW_OP_LLVM_entry_value 1] $d1
	@DEBUG_VALUE: te_support_centers:first <- $d0
	@DEBUG_VALUE: te_support_centers:lo <- [DW_OP_LLVM_entry_value 1] $d0
	.loc	1 77 29                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:29
	adds	r1, r3, #1
.Ltmp310:
	@DEBUG_VALUE: te_support_centers:i <- $r1
	.loc	1 77 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:9
	cmp.w	r12, #2
.Ltmp311:
	.loc	1 77 58 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:58
	vmov	s6, r1
	.loc	1 77 49                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:49
	vmov.f64	d4, d0
	.loc	1 77 33                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:33
	add.w	r1, lr, r1, lsl #3
.Ltmp312:
	.loc	1 77 58                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:58
	vcvt.f64.u32	d3, s6
	.loc	1 77 49                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:49
	vfma.f64	d4, d1, d3
	.loc	1 77 69 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:69
	vadd.f64	d3, d2, d4
	.loc	1 77 40 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:40
	vstr	d3, [r1]
.Ltmp313:
	@DEBUG_VALUE: te_support_centers:i <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r3
	.loc	1 0 40                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:40
	it	eq
	popeq	{r4, r6, r7, pc}
.Ltmp314:
.LBB5_11:
	@DEBUG_VALUE: te_support_centers:i <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r3
	@DEBUG_VALUE: te_support_centers:sh <- $d2
	@DEBUG_VALUE: te_support_centers:n <- $r0
	@DEBUG_VALUE: te_support_centers:step_frac <- [DW_OP_LLVM_entry_value 1] $d3
	@DEBUG_VALUE: te_support_centers:h <- [DW_OP_LLVM_entry_value 1] $d2
	@DEBUG_VALUE: te_support_centers:out <- $lr
	@DEBUG_VALUE: te_support_centers:step <- $d1
	@DEBUG_VALUE: te_support_centers:hi <- [DW_OP_LLVM_entry_value 1] $d1
	@DEBUG_VALUE: te_support_centers:first <- $d0
	@DEBUG_VALUE: te_support_centers:lo <- [DW_OP_LLVM_entry_value 1] $d0
	.loc	1 77 29 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:29
	adds	r1, r3, #2
.Ltmp315:
	@DEBUG_VALUE: te_support_centers:i <- $r1
	.loc	1 77 58 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:58
	vmov	s6, r1
	.loc	1 77 33                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:33
	add.w	r1, lr, r1, lsl #3
.Ltmp316:
	.loc	1 77 58                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:58
	vcvt.f64.u32	d3, s6
	.loc	1 77 49                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:49
	vfma.f64	d0, d1, d3
.Ltmp317:
	.loc	1 77 69 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:69
	vadd.f64	d0, d2, d0
	.loc	1 77 40 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:77:40
	vstr	d0, [r1]
.Ltmp318:
	@DEBUG_VALUE: te_support_centers:i <- [DW_OP_plus_uconst 3, DW_OP_stack_value] undef
.LBB5_12:
	@DEBUG_VALUE: te_support_centers:n <- $r0
	@DEBUG_VALUE: te_support_centers:step_frac <- [DW_OP_LLVM_entry_value 1] $d3
	@DEBUG_VALUE: te_support_centers:h <- [DW_OP_LLVM_entry_value 1] $d2
	@DEBUG_VALUE: te_support_centers:out <- $lr
	@DEBUG_VALUE: te_support_centers:step <- $d1
	@DEBUG_VALUE: te_support_centers:hi <- [DW_OP_LLVM_entry_value 1] $d1
	@DEBUG_VALUE: te_support_centers:lo <- [DW_OP_LLVM_entry_value 1] $d0
	.loc	1 0 40                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:40
	pop	{r4, r6, r7, pc}
.Ltmp319:
	.p2align	3
@ %bb.13:
.LCPI5_0:
	.long	2167269905                      @ double -9.9999999999999998E-13
	.long	3178338201
.LCPI5_1:
	.long	3894859413                      @ double 1.0000000000000001E-9
	.long	1041313291
.LCPI5_2:
	.long	0                               @ double 0
	.long	0
.Lfunc_end5:
	.size	te_support_centers, .Lfunc_end5-te_support_centers
	.cfi_endproc
	.fnend
                                        @ -- End function
	.section	.text.te_linspace,"ax",%progbits
	.globl	te_linspace                     @ -- Begin function te_linspace
	.p2align	3
	.type	te_linspace,%function
	.code	16
	.thumb_func
te_linspace:                            @ @te_linspace
.Lfunc_begin6:
	.loc	1 84 0 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:84:0
	.fnstart
	.cfi_startproc
@ %bb.0:
	@DEBUG_VALUE: te_linspace:a <- $d0
	@DEBUG_VALUE: te_linspace:b <- $d1
	@DEBUG_VALUE: te_linspace:n <- $r0
	@DEBUG_VALUE: te_linspace:out <- $r1
	.save	{r4, r6, r7, lr}
	push	{r4, r6, r7, lr}
	.cfi_def_cfa_offset 16
	.cfi_offset lr, -4
	.cfi_offset r7, -8
	.cfi_offset r6, -12
	.cfi_offset r4, -16
	.setfp	r7, sp, #8
	add	r7, sp, #8
	.cfi_def_cfa r7, 8
	.vsave	{d8}
	vpush	{d8}
	.cfi_offset d8, -24
.Ltmp320:
	.loc	1 88 33 prologue_end            @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:88:33
	subs.w	lr, r0, #1
.Ltmp321:
	.loc	1 87 11                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:87:11
	beq	.LBB6_4
.Ltmp322:
@ %bb.1:
	@DEBUG_VALUE: te_linspace:out <- $r1
	@DEBUG_VALUE: te_linspace:n <- $r0
	@DEBUG_VALUE: te_linspace:b <- $d1
	@DEBUG_VALUE: te_linspace:a <- $d0
	@DEBUG_VALUE: te_linspace:step <- undef
	@DEBUG_VALUE: te_linspace:i <- 0
	.loc	1 89 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:5
	cmp	r0, #1
	blt	.LBB6_11
.Ltmp323:
@ %bb.2:
	@DEBUG_VALUE: te_linspace:i <- 0
	@DEBUG_VALUE: te_linspace:out <- $r1
	@DEBUG_VALUE: te_linspace:n <- $r0
	@DEBUG_VALUE: te_linspace:b <- $d1
	@DEBUG_VALUE: te_linspace:a <- $d0
	.loc	1 0 0 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0
	vmov	s6, lr
.Ltmp324:
	.loc	1 89 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:5
	cmp	r0, #4
.Ltmp325:
	.loc	1 0 0                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0
	vsub.f64	d2, d1, d0
.Ltmp326:
	.loc	1 89 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:5
	and	r12, r0, #3
.Ltmp327:
	.loc	1 0 0                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0
	vcvt.f64.s32	d3, s6
	vdiv.f64	d2, d2, d3
.Ltmp328:
	@DEBUG_VALUE: te_linspace:step <- $d2
	.loc	1 89 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:5
	bhs	.LBB6_5
.Ltmp329:
@ %bb.3:
	@DEBUG_VALUE: te_linspace:step <- $d2
	@DEBUG_VALUE: te_linspace:i <- 0
	@DEBUG_VALUE: te_linspace:out <- $r1
	@DEBUG_VALUE: te_linspace:n <- $r0
	@DEBUG_VALUE: te_linspace:b <- $d1
	@DEBUG_VALUE: te_linspace:a <- $d0
	.loc	1 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:5
	movs	r0, #0
.Ltmp330:
	@DEBUG_VALUE: te_linspace:n <- [DW_OP_LLVM_entry_value 1] $r0
	.loc	1 89 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:5
	b	.LBB6_8
.Ltmp331:
.LBB6_4:
	@DEBUG_VALUE: te_linspace:out <- $r1
	@DEBUG_VALUE: te_linspace:n <- $r0
	@DEBUG_VALUE: te_linspace:b <- $d1
	@DEBUG_VALUE: te_linspace:a <- $d0
	.loc	1 87 26 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:87:26
	vstr	d0, [r1]
.Ltmp332:
	.loc	1 91 1 epilogue_begin           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:91:1
	vpop	{d8}
	pop	{r4, r6, r7, pc}
.Ltmp333:
.LBB6_5:
	@DEBUG_VALUE: te_linspace:step <- $d2
	@DEBUG_VALUE: te_linspace:i <- 0
	@DEBUG_VALUE: te_linspace:out <- $r1
	@DEBUG_VALUE: te_linspace:n <- $r0
	@DEBUG_VALUE: te_linspace:b <- $d1
	@DEBUG_VALUE: te_linspace:a <- $d0
	.loc	1 0 1 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:1
	movw	r2, #65532
	vmov.f64	d3, #4.000000e+00
	movt	r2, #32767
.Ltmp334:
	.loc	1 89 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:5
	and.w	r3, r0, r2
	sub.w	r2, r1, #32
	vldr	d4, .LCPI6_0
	movs	r0, #0
.Ltmp335:
	@DEBUG_VALUE: te_linspace:n <- [DW_OP_LLVM_entry_value 1] $r0
	.loc	1 0 5                           @ :0:5
.Ltmp336:
	.p2align	3
.LBB6_6:                                @ =>This Inner Loop Header: Depth=1
	@DEBUG_VALUE: te_linspace:n <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_linspace:step <- $d2
	@DEBUG_VALUE: te_linspace:out <- $r1
	@DEBUG_VALUE: te_linspace:b <- $d1
	@DEBUG_VALUE: te_linspace:a <- $d0
	@DEBUG_VALUE: te_linspace:i <- $r0
	.loc	1 89 38                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:38
	adds	r4, r0, #1
	vmov	s12, r4
	adds	r4, r0, #2
	.loc	1 89 55                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:55
	vmov.f64	d5, d0
	.loc	1 89 38                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:38
	vmov	s16, r4
	adds	r4, r0, #3
	.loc	1 89 25 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:25
	adds	r0, #4
.Ltmp337:
	@DEBUG_VALUE: te_linspace:i <- $r0
	.loc	1 89 55 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:55
	vfma.f64	d5, d4, d2
.Ltmp338:
	.loc	1 89 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:5
	cmp	r3, r0
.Ltmp339:
	.loc	1 89 38 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:38
	vcvt.f64.u32	d6, s12
	.loc	1 89 36 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:36
	vstr	d5, [r2, #32]
	.loc	1 89 38 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:38
	vmov	s10, r4
	vcvt.f64.u32	d8, s16
	.loc	1 89 55                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:55
	vmov.f64	d7, d0
	.loc	1 89 36 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:36
	add.w	r4, r2, #32
.Ltmp340:
	@DEBUG_VALUE: te_linspace:i <- [DW_OP_constu 1, DW_OP_or, DW_OP_stack_value] $r0
	.loc	1 89 38 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:38
	vcvt.f64.u32	d5, s10
	.loc	1 89 55                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:55
	vfma.f64	d7, d6, d2
.Ltmp341:
	@DEBUG_VALUE: te_linspace:i <- [DW_OP_constu 2, DW_OP_or, DW_OP_stack_value] $r0
	vmov.f64	d6, d0
	vfma.f64	d6, d8, d2
.Ltmp342:
	@DEBUG_VALUE: te_linspace:i <- [DW_OP_constu 3, DW_OP_or, DW_OP_stack_value] $r0
	.loc	1 89 25 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:25
	vadd.f64	d4, d4, d3
	.loc	1 89 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:36
	vstr	d6, [r2, #48]
	.loc	1 89 55 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:55
	vmov.f64	d6, d0
	vfma.f64	d6, d5, d2
	.loc	1 89 36 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:36
	vstr	d7, [r2, #40]
	.loc	1 89 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:36
	vstr	d6, [r2, #56]
	mov	r2, r4
.Ltmp343:
	.loc	1 89 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:5
	bne	.LBB6_6
.Ltmp344:
@ %bb.7:
	@DEBUG_VALUE: te_linspace:i <- [DW_OP_constu 3, DW_OP_or, DW_OP_stack_value] $r0
	@DEBUG_VALUE: te_linspace:n <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_linspace:step <- $d2
	@DEBUG_VALUE: te_linspace:out <- $r1
	@DEBUG_VALUE: te_linspace:b <- $d1
	@DEBUG_VALUE: te_linspace:a <- $d0
	cmp.w	r12, #0
	beq	.LBB6_11
.Ltmp345:
.LBB6_8:
	@DEBUG_VALUE: te_linspace:n <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_linspace:step <- $d2
	@DEBUG_VALUE: te_linspace:out <- $r1
	@DEBUG_VALUE: te_linspace:b <- $d1
	@DEBUG_VALUE: te_linspace:a <- $d0
	@DEBUG_VALUE: te_linspace:i <- $r0
	.loc	1 89 38 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:38
	vmov	s6, r0
	.loc	1 89 29                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:29
	add.w	r2, r1, r0, lsl #3
	.loc	1 89 55                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:55
	vmov.f64	d4, d0
.Ltmp346:
	.loc	1 89 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:5
	cmp.w	r12, #1
.Ltmp347:
	.loc	1 89 38 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:38
	vcvt.f64.u32	d3, s6
	.loc	1 89 55 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:55
	vfma.f64	d4, d3, d2
	.loc	1 89 36 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:36
	vstr	d4, [r2]
.Ltmp348:
	@DEBUG_VALUE: te_linspace:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r0
	.loc	1 89 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:5
	beq	.LBB6_11
.Ltmp349:
@ %bb.9:
	@DEBUG_VALUE: te_linspace:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r0
	@DEBUG_VALUE: te_linspace:n <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_linspace:step <- $d2
	@DEBUG_VALUE: te_linspace:out <- $r1
	@DEBUG_VALUE: te_linspace:b <- $d1
	@DEBUG_VALUE: te_linspace:a <- $d0
	.loc	1 89 25                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:25
	adds	r2, r0, #1
.Ltmp350:
	@DEBUG_VALUE: te_linspace:i <- $r2
	.loc	1 89 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:5
	cmp.w	r12, #2
.Ltmp351:
	.loc	1 89 38 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:38
	vmov	s6, r2
	.loc	1 89 29                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:29
	add.w	r2, r1, r2, lsl #3
.Ltmp352:
	.loc	1 89 55 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:55
	vmov.f64	d4, d0
	.loc	1 89 38 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:38
	vcvt.f64.u32	d3, s6
	.loc	1 89 55                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:55
	vfma.f64	d4, d3, d2
	.loc	1 89 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:36
	vstr	d4, [r2]
.Ltmp353:
	@DEBUG_VALUE: te_linspace:i <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r0
	.loc	1 89 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:5
	beq	.LBB6_11
.Ltmp354:
@ %bb.10:
	@DEBUG_VALUE: te_linspace:i <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r0
	@DEBUG_VALUE: te_linspace:n <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_linspace:step <- $d2
	@DEBUG_VALUE: te_linspace:out <- $r1
	@DEBUG_VALUE: te_linspace:b <- $d1
	@DEBUG_VALUE: te_linspace:a <- $d0
	.loc	1 89 25                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:25
	adds	r0, #2
.Ltmp355:
	@DEBUG_VALUE: te_linspace:i <- $r0
	.loc	1 89 38 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:38
	vmov	s6, r0
	.loc	1 89 29                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:29
	add.w	r0, r1, r0, lsl #3
.Ltmp356:
	.loc	1 89 38                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:38
	vcvt.f64.u32	d3, s6
	.loc	1 89 55 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:55
	vfma.f64	d0, d3, d2
.Ltmp357:
	@DEBUG_VALUE: te_linspace:a <- [DW_OP_LLVM_entry_value 1] $d0
	.loc	1 89 36 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:89:36
	vstr	d0, [r0]
.Ltmp358:
	@DEBUG_VALUE: te_linspace:i <- [DW_OP_plus_uconst 3, DW_OP_stack_value] undef
.LBB6_11:
	@DEBUG_VALUE: te_linspace:out <- $r1
	@DEBUG_VALUE: te_linspace:b <- $d1
	.loc	1 90 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:90:5
	add.w	r0, r1, lr, lsl #3
	.loc	1 90 16 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:90:16
	vstr	d1, [r0]
	.loc	1 91 1 epilogue_begin is_stmt 1 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:91:1
	vpop	{d8}
	pop	{r4, r6, r7, pc}
.Ltmp359:
	.loc	1 0 1 is_stmt 0                 @ :0:1
.Ltmp360:
	.p2align	3
@ %bb.12:
.LCPI6_0:
	.long	0                               @ double 0
	.long	0
.Lfunc_end6:
	.size	te_linspace, .Lfunc_end6-te_linspace
	.cfi_endproc
	.fnend
                                        @ -- End function
	.section	.text.te_f32_decimal,"ax",%progbits
	.globl	te_f32_decimal                  @ -- Begin function te_f32_decimal
	.p2align	3
	.type	te_f32_decimal,%function
	.code	16
	.thumb_func
te_f32_decimal:                         @ @te_f32_decimal
.Lfunc_begin7:
	.loc	1 101 0 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:101:0
	.fnstart
	.cfi_startproc
@ %bb.0:
	@DEBUG_VALUE: te_f32_decimal:f <- $s0
	.save	{r4, r5, r7, lr}
	push	{r4, r5, r7, lr}
	.cfi_def_cfa_offset 16
	.cfi_offset lr, -4
	.cfi_offset r7, -8
	.cfi_offset r5, -12
	.cfi_offset r4, -16
	.setfp	r7, sp, #8
	add	r7, sp, #8
	.cfi_def_cfa r7, 8
	.vsave	{d8, d9}
	vpush	{d8, d9}
	.cfi_offset d9, -24
	.cfi_offset d8, -32
.Ltmp361:
	.loc	1 102 16 prologue_end           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:102:16
	vcvt.f64.f32	d9, s0
.Ltmp362:
	@DEBUG_VALUE: te_f32_decimal:x <- $d9
	.loc	1 0 16 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:16
	vmov.f32	s16, s0
.Ltmp363:
	@DEBUG_VALUE: te_f32_decimal:f <- $s16
	.loc	1 104 16 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:104:16
	vcmp.f32	s0, #0
	vmrs	APSR_nzcv, fpscr
	vmov.f64	d0, d9
	beq.w	.LBB7_24
	bvs.w	.LBB7_24
	b	.LBB7_1
.Ltmp364:
.LBB7_1:
	@DEBUG_VALUE: te_f32_decimal:f <- $s16
	@DEBUG_VALUE: te_f32_decimal:x <- $d9
	.loc	1 0 16 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:16
	vmov	r0, r1, d9
	bic	r1, r1, #-2147483648
	eor	r1, r1, #1879048192
	eor	r1, r1, #267386880
	orrs	r0, r1
	clz	r0, r0
	lsrs	r0, r0, #5
	.loc	1 104 16 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:104:16
	bne	.LBB7_23
.Ltmp365:
@ %bb.2:
	@DEBUG_VALUE: te_f32_decimal:f <- $s16
	@DEBUG_VALUE: te_f32_decimal:x <- $d9
	.loc	1 0 16 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:16
	vabs.f64	d0, d9
.Ltmp366:
	@DEBUG_VALUE: te_f32_decimal:ax <- $d0
	.loc	1 106 22 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:106:22
	bl	log10
.Ltmp367:
	.loc	1 106 11                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:106:11
	vcvtm.s32.f64	s0, d0
	movs	r2, #1
	vmov.f64	d1, #1.000000e+00
	movs	r3, #0
	vmov.f64	d2, #1.000000e+01
	adr.w	r12, .LCPI7_0
	vmov	lr, s0
.Ltmp368:
	@DEBUG_VALUE: te_f32_decimal:e10 <- $lr
	@DEBUG_VALUE: te_f32_decimal:p <- 1
	.loc	1 108 19                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:108:19
	mvn.w	r1, lr
.Ltmp369:
	.loc	1 0 19 is_stmt 0                @ :0:19
.Ltmp370:
	.p2align	3
.LBB7_3:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB7_10 Depth 2
                                        @     Child Loop BB7_19 Depth 2
	@DEBUG_VALUE: te_f32_decimal:e10 <- $lr
	@DEBUG_VALUE: te_f32_decimal:f <- $s16
	@DEBUG_VALUE: te_f32_decimal:x <- $d9
	@DEBUG_VALUE: te_f32_decimal:p <- $r2
	.loc	1 108 19 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:108:19
	adds	r0, r2, r1
.Ltmp371:
	@DEBUG_VALUE: te_f32_decimal:s <- $r0
	.loc	1 109 20                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:109:20
	sub.w	r4, r0, #23
	cmn.w	r4, #45
	blo	.LBB7_23
.Ltmp372:
@ %bb.4:                                @   in Loop: Header=BB7_3 Depth=1
	@DEBUG_VALUE: te_f32_decimal:s <- $r0
	@DEBUG_VALUE: te_f32_decimal:p <- $r2
	@DEBUG_VALUE: te_f32_decimal:e10 <- $lr
	@DEBUG_VALUE: te_f32_decimal:f <- $s16
	@DEBUG_VALUE: te_f32_decimal:x <- $d9
	.loc	1 110 15                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:110:15
	cmp	r0, #0
	bmi	.LBB7_9
.Ltmp373:
@ %bb.5:                                @   in Loop: Header=BB7_3 Depth=1
	@DEBUG_VALUE: te_f32_decimal:s <- $r0
	@DEBUG_VALUE: te_f32_decimal:p <- $r2
	@DEBUG_VALUE: te_f32_decimal:e10 <- $lr
	@DEBUG_VALUE: te_f32_decimal:f <- $s16
	@DEBUG_VALUE: te_f32_decimal:x <- $d9
	.loc	1 0 15 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:15
	vmov.f64	d0, d1
.Ltmp374:
	@DEBUG_VALUE: te_pow10i:p <- 1.000000e+00
	@DEBUG_VALUE: te_pow10i:k <- [DW_OP_constu 1, DW_OP_minus, DW_OP_stack_value] $r0
	.loc	1 96 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:96:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:110:28 ]
	beq	.LBB7_20
.Ltmp375:
@ %bb.6:                                @   in Loop: Header=BB7_3 Depth=1
	@DEBUG_VALUE: te_pow10i:k <- [DW_OP_constu 1, DW_OP_minus, DW_OP_stack_value] $r0
	@DEBUG_VALUE: te_pow10i:p <- 1.000000e+00
	@DEBUG_VALUE: te_f32_decimal:s <- $r0
	@DEBUG_VALUE: te_f32_decimal:p <- $r2
	@DEBUG_VALUE: te_f32_decimal:e10 <- $lr
	@DEBUG_VALUE: te_f32_decimal:f <- $s16
	@DEBUG_VALUE: te_f32_decimal:x <- $d9
	.loc	1 0 0 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0
	sub.w	r4, r3, lr
	@DEBUG_VALUE: te_pow10i:k <- [DW_OP_constu 1, DW_OP_minus, DW_OP_stack_value] $r0
.Ltmp376:
	.loc	1 96 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:96:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:110:28 ]
	ands	r4, r4, #3
	beq	.LBB7_15
.Ltmp377:
@ %bb.7:                                @   in Loop: Header=BB7_3 Depth=1
	@DEBUG_VALUE: te_pow10i:k <- [DW_OP_constu 1, DW_OP_minus, DW_OP_stack_value] $r0
	@DEBUG_VALUE: te_pow10i:p <- 1.000000e+00
	@DEBUG_VALUE: te_f32_decimal:s <- $r0
	@DEBUG_VALUE: te_f32_decimal:p <- $r2
	@DEBUG_VALUE: te_f32_decimal:e10 <- $lr
	@DEBUG_VALUE: te_f32_decimal:f <- $s16
	@DEBUG_VALUE: te_f32_decimal:x <- $d9
	@DEBUG_VALUE: te_pow10i:p <- 1.000000e+01
	@DEBUG_VALUE: te_pow10i:k <- [DW_OP_constu 1, DW_OP_minus, DW_OP_stack_value] undef
	.loc	1 96 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:96:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:110:28 ]
	cmp	r4, #1
	bne	.LBB7_16
.Ltmp378:
@ %bb.8:                                @   in Loop: Header=BB7_3 Depth=1
	@DEBUG_VALUE: te_pow10i:p <- 1.000000e+01
	@DEBUG_VALUE: te_f32_decimal:s <- $r0
	@DEBUG_VALUE: te_f32_decimal:p <- $r2
	@DEBUG_VALUE: te_f32_decimal:e10 <- $lr
	@DEBUG_VALUE: te_f32_decimal:f <- $s16
	@DEBUG_VALUE: te_f32_decimal:x <- $d9
	.loc	1 96 0                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:96 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:110:28 ]
	subs	r0, #1
.Ltmp379:
	@DEBUG_VALUE: te_pow10i:k <- [DW_OP_constu 1, DW_OP_minus, DW_OP_stack_value] $r0
	.loc	1 0 0 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:0
	vmov.f64	d0, d2
	.loc	1 96 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:96:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:110:28 ]
	b	.LBB7_17
.Ltmp380:
	.loc	1 0 5                           @ :0:5
.Ltmp381:
	.p2align	3
.LBB7_9:                                @   in Loop: Header=BB7_3 Depth=1
	@DEBUG_VALUE: te_f32_decimal:s <- $r0
	@DEBUG_VALUE: te_f32_decimal:p <- $r2
	@DEBUG_VALUE: te_f32_decimal:e10 <- $lr
	@DEBUG_VALUE: te_f32_decimal:f <- $s16
	@DEBUG_VALUE: te_f32_decimal:x <- $d9
	vmov.f64	d0, d1
	@DEBUG_VALUE: te_pow10i:k <- [DW_OP_constu 1, DW_OP_minus, DW_OP_stack_value] $r0
.Ltmp382:
	.loc	1 111 38                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:111:38
	rsbs	r0, r0, #0
.Ltmp383:
	@DEBUG_VALUE: te_pow10i:p <- 1.000000e+00
	.loc	1 0 38                          @ :0:38
.Ltmp384:
	.p2align	3
.LBB7_10:                               @   Parent Loop BB7_3 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	@DEBUG_VALUE: te_f32_decimal:p <- $r2
	@DEBUG_VALUE: te_f32_decimal:e10 <- $lr
	@DEBUG_VALUE: te_f32_decimal:f <- $s16
	@DEBUG_VALUE: te_f32_decimal:x <- $d9
	@DEBUG_VALUE: te_pow10i:k <- [DW_OP_constu 1, DW_OP_minus, DW_OP_stack_value] $r0
	@DEBUG_VALUE: te_pow10i:p <- $d0
	.loc	1 96 23 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:96:23 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:111:28 ]
	vmul.f64	d0, d0, d2
.Ltmp385:
	@DEBUG_VALUE: te_pow10i:p <- $d0
	@DEBUG_VALUE: te_pow10i:k <- [DW_OP_constu 1, DW_OP_minus, DW_OP_constu 1, DW_OP_minus, DW_OP_stack_value] $r0
	.loc	1 96 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:96:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:111:28 ]
	cmp	r0, #2
	blo	.LBB7_14
.Ltmp386:
@ %bb.11:                               @   in Loop: Header=BB7_10 Depth=2
	@DEBUG_VALUE: te_pow10i:k <- [DW_OP_constu 1, DW_OP_minus, DW_OP_constu 1, DW_OP_minus, DW_OP_stack_value] $r0
	@DEBUG_VALUE: te_pow10i:p <- $d0
	@DEBUG_VALUE: te_f32_decimal:p <- $r2
	@DEBUG_VALUE: te_f32_decimal:e10 <- $lr
	@DEBUG_VALUE: te_f32_decimal:f <- $s16
	@DEBUG_VALUE: te_f32_decimal:x <- $d9
	@DEBUG_VALUE: te_pow10i:k <- [DW_OP_constu 2, DW_OP_minus, DW_OP_stack_value] $r0
	@DEBUG_VALUE: te_pow10i:p <- $d0
	.loc	1 96 23                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:96:23 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:111:28 ]
	vmul.f64	d0, d0, d2
.Ltmp387:
	@DEBUG_VALUE: te_pow10i:p <- $d0
	@DEBUG_VALUE: te_pow10i:k <- [DW_OP_constu 2, DW_OP_minus, DW_OP_constu 1, DW_OP_minus, DW_OP_stack_value] $r0
	.loc	1 96 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:96:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:111:28 ]
	cmp	r0, #3
	blt	.LBB7_14
.Ltmp388:
@ %bb.12:                               @   in Loop: Header=BB7_10 Depth=2
	@DEBUG_VALUE: te_pow10i:k <- [DW_OP_constu 2, DW_OP_minus, DW_OP_constu 1, DW_OP_minus, DW_OP_stack_value] $r0
	@DEBUG_VALUE: te_pow10i:p <- $d0
	@DEBUG_VALUE: te_f32_decimal:p <- $r2
	@DEBUG_VALUE: te_f32_decimal:e10 <- $lr
	@DEBUG_VALUE: te_f32_decimal:f <- $s16
	@DEBUG_VALUE: te_f32_decimal:x <- $d9
	@DEBUG_VALUE: te_pow10i:k <- [DW_OP_constu 3, DW_OP_minus, DW_OP_stack_value] $r0
	@DEBUG_VALUE: te_pow10i:p <- $d0
	.loc	1 96 23                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:96:23 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:111:28 ]
	vmul.f64	d0, d0, d2
.Ltmp389:
	@DEBUG_VALUE: te_pow10i:p <- $d0
	@DEBUG_VALUE: te_pow10i:k <- [DW_OP_constu 3, DW_OP_minus, DW_OP_constu 1, DW_OP_minus, DW_OP_stack_value] $r0
	.loc	1 96 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:96:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:111:28 ]
	beq	.LBB7_14
.Ltmp390:
@ %bb.13:                               @   in Loop: Header=BB7_10 Depth=2
	@DEBUG_VALUE: te_pow10i:k <- [DW_OP_constu 3, DW_OP_minus, DW_OP_constu 1, DW_OP_minus, DW_OP_stack_value] $r0
	@DEBUG_VALUE: te_pow10i:p <- $d0
	@DEBUG_VALUE: te_f32_decimal:p <- $r2
	@DEBUG_VALUE: te_f32_decimal:e10 <- $lr
	@DEBUG_VALUE: te_f32_decimal:f <- $s16
	@DEBUG_VALUE: te_f32_decimal:x <- $d9
	@DEBUG_VALUE: te_pow10i:k <- [DW_OP_constu 3, DW_OP_minus, DW_OP_stack_value] $r0
	@DEBUG_VALUE: te_pow10i:p <- $d0
	.loc	1 96 23                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:96:23 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:111:28 ]
	vmul.f64	d0, d0, d2
.Ltmp391:
	@DEBUG_VALUE: te_pow10i:p <- $d0
	@DEBUG_VALUE: te_pow10i:k <- [DW_OP_constu 1, DW_OP_minus, DW_OP_stack_value] undef
	.loc	1 96 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:96:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:111:28 ]
	subs	r0, #4
.Ltmp392:
	@DEBUG_VALUE: te_pow10i:k <- $r0
	.loc	1 96 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:96:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:111:28 ]
	bgt	.LBB7_10
.Ltmp393:
.LBB7_14:                               @   in Loop: Header=BB7_3 Depth=1
	@DEBUG_VALUE: te_f32_decimal:p <- $r2
	@DEBUG_VALUE: te_f32_decimal:e10 <- $lr
	@DEBUG_VALUE: te_f32_decimal:f <- $s16
	@DEBUG_VALUE: te_f32_decimal:x <- $d9
	@DEBUG_VALUE: te_f32_decimal:sc <- $d0
	.loc	1 111 54                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:111:54
	vdiv.f64	d3, d9, d0
	.loc	1 111 47 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:111:47
	vrintx.f64	d3, d3
	.loc	1 111 60                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:111:60
	vmul.f64	d0, d0, d3
.Ltmp394:
	@DEBUG_VALUE: te_f32_decimal:d <- $d0
	.loc	1 0 60                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:60
	b	.LBB7_21
.Ltmp395:
.LBB7_15:                               @   in Loop: Header=BB7_3 Depth=1
	@DEBUG_VALUE: te_pow10i:k <- [DW_OP_constu 1, DW_OP_minus, DW_OP_stack_value] $r0
	@DEBUG_VALUE: te_pow10i:p <- 1.000000e+00
	@DEBUG_VALUE: te_f32_decimal:s <- $r0
	@DEBUG_VALUE: te_f32_decimal:p <- $r2
	@DEBUG_VALUE: te_f32_decimal:e10 <- $lr
	@DEBUG_VALUE: te_f32_decimal:f <- $s16
	@DEBUG_VALUE: te_f32_decimal:x <- $d9
	@DEBUG_VALUE: te_pow10i:k <- [DW_OP_constu 1, DW_OP_minus, DW_OP_stack_value] $r0
	vmov.f64	d0, d1
.Ltmp396:
	.loc	1 96 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:96:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:110:28 ]
	b	.LBB7_17
.Ltmp397:
.LBB7_16:                               @   in Loop: Header=BB7_3 Depth=1
	@DEBUG_VALUE: te_pow10i:p <- 1.000000e+01
	@DEBUG_VALUE: te_f32_decimal:s <- $r0
	@DEBUG_VALUE: te_f32_decimal:p <- $r2
	@DEBUG_VALUE: te_f32_decimal:e10 <- $lr
	@DEBUG_VALUE: te_f32_decimal:f <- $s16
	@DEBUG_VALUE: te_f32_decimal:x <- $d9
	@DEBUG_VALUE: te_pow10i:p <- 1.000000e+02
	@DEBUG_VALUE: te_pow10i:k <- [DW_OP_constu 1, DW_OP_minus, DW_OP_stack_value] undef
	.loc	1 96 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:96:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:110:28 ]
	cmp	r4, #2
	mov	r4, r12
	sub.w	r5, r0, #3
	itt	eq
	addeq	r4, #8
	subeq	r5, r0, #2
	vldr	d0, [r4]
	mov	r0, r5
.Ltmp398:
.LBB7_17:                               @   in Loop: Header=BB7_3 Depth=1
	@DEBUG_VALUE: te_f32_decimal:p <- $r2
	@DEBUG_VALUE: te_f32_decimal:e10 <- $lr
	@DEBUG_VALUE: te_f32_decimal:f <- $s16
	@DEBUG_VALUE: te_f32_decimal:x <- $d9
	sub.w	r4, lr, r3
	cmn.w	r4, #4
	bhi	.LBB7_20
.Ltmp399:
@ %bb.18:                               @   in Loop: Header=BB7_3 Depth=1
	@DEBUG_VALUE: te_f32_decimal:p <- $r2
	@DEBUG_VALUE: te_f32_decimal:e10 <- $lr
	@DEBUG_VALUE: te_f32_decimal:f <- $s16
	@DEBUG_VALUE: te_f32_decimal:x <- $d9
	adds	r0, #4
.Ltmp400:
	.loc	1 0 5 is_stmt 0                 @ :0:5
.Ltmp401:
	.p2align	3
.LBB7_19:                               @   Parent Loop BB7_3 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	@DEBUG_VALUE: te_f32_decimal:p <- $r2
	@DEBUG_VALUE: te_f32_decimal:e10 <- $lr
	@DEBUG_VALUE: te_f32_decimal:f <- $s16
	@DEBUG_VALUE: te_f32_decimal:x <- $d9
	@DEBUG_VALUE: te_pow10i:p <- $d0
	@DEBUG_VALUE: te_pow10i:k <- [DW_OP_constu 1, DW_OP_minus, DW_OP_stack_value] $r0
	.loc	1 96 23 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:96:23 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:110:28 ]
	vmul.f64	d0, d0, d2
.Ltmp402:
	@DEBUG_VALUE: te_pow10i:p <- $d0
	@DEBUG_VALUE: te_pow10i:k <- [DW_OP_constu 2, DW_OP_minus, DW_OP_stack_value] $r0
	.loc	1 96 16                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:96:16 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:110:28 ]
	subs	r0, #4
.Ltmp403:
	.loc	1 96 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:96:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:110:28 ]
	cmp	r0, #4
	.loc	1 96 23                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:96:23 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:110:28 ]
	vmul.f64	d0, d0, d2
.Ltmp404:
	@DEBUG_VALUE: te_pow10i:p <- $d0
	@DEBUG_VALUE: te_pow10i:k <- [DW_OP_constu 3, DW_OP_minus, DW_OP_stack_value] $r0
	.loc	1 96 23                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:96:23 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:110:28 ]
	vmul.f64	d0, d0, d2
.Ltmp405:
	@DEBUG_VALUE: te_pow10i:p <- $d0
	@DEBUG_VALUE: te_pow10i:k <- [DW_OP_constu 8, DW_OP_minus, DW_OP_stack_value] $r0
	.loc	1 96 23                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:96:23 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:110:28 ]
	vmul.f64	d0, d0, d2
.Ltmp406:
	@DEBUG_VALUE: te_pow10i:p <- $d0
	@DEBUG_VALUE: te_pow10i:k <- [DW_OP_constu 1, DW_OP_minus, DW_OP_stack_value] $r0
	.loc	1 96 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:96:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:110:28 ]
	bgt	.LBB7_19
.Ltmp407:
.LBB7_20:                               @   in Loop: Header=BB7_3 Depth=1
	@DEBUG_VALUE: te_f32_decimal:p <- $r2
	@DEBUG_VALUE: te_f32_decimal:e10 <- $lr
	@DEBUG_VALUE: te_f32_decimal:f <- $s16
	@DEBUG_VALUE: te_f32_decimal:x <- $d9
	@DEBUG_VALUE: te_f32_decimal:sc <- $d0
	.loc	1 110 54                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:110:54
	vmul.f64	d3, d0, d9
	.loc	1 110 47 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:110:47
	vrintx.f64	d3, d3
	.loc	1 110 60                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:110:60
	vdiv.f64	d0, d3, d0
.Ltmp408:
	@DEBUG_VALUE: te_f32_decimal:d <- $d0
.LBB7_21:                               @   in Loop: Header=BB7_3 Depth=1
	@DEBUG_VALUE: te_f32_decimal:d <- $d0
	@DEBUG_VALUE: te_f32_decimal:p <- $r2
	@DEBUG_VALUE: te_f32_decimal:e10 <- $lr
	@DEBUG_VALUE: te_f32_decimal:f <- $s16
	@DEBUG_VALUE: te_f32_decimal:x <- $d9
	@DEBUG_VALUE: te_f32_decimal:d <- $d0
	.loc	1 112 13 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:112:13
	vcvt.f32.f64	s6, d0
.Ltmp409:
	@DEBUG_VALUE: te_f32_decimal:p <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r2
	.loc	1 112 22 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:112:22
	vcmp.f32	s16, s6
	vmrs	APSR_nzcv, fpscr
	beq	.LBB7_24
.Ltmp410:
@ %bb.22:                               @   in Loop: Header=BB7_3 Depth=1
	@DEBUG_VALUE: te_f32_decimal:p <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r2
	@DEBUG_VALUE: te_f32_decimal:d <- $d0
	@DEBUG_VALUE: te_f32_decimal:e10 <- $lr
	@DEBUG_VALUE: te_f32_decimal:f <- $s16
	@DEBUG_VALUE: te_f32_decimal:x <- $d9
	.loc	1 107 26 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:107:26
	adds	r2, #1
.Ltmp411:
	@DEBUG_VALUE: te_f32_decimal:p <- $r2
	.loc	1 107 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:107:5
	adds	r3, #1
	cmp	r2, #10
	bne	.LBB7_3
.Ltmp412:
.LBB7_23:
	@DEBUG_VALUE: te_f32_decimal:f <- $s16
	@DEBUG_VALUE: te_f32_decimal:x <- $d9
	.loc	1 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:5
	vmov.f64	d0, d9
.Ltmp413:
.LBB7_24:
	@DEBUG_VALUE: te_f32_decimal:f <- $s16
	@DEBUG_VALUE: te_f32_decimal:x <- $d9
	.loc	1 115 1 epilogue_begin is_stmt 1 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:115:1
	vpop	{d8, d9}
.Ltmp414:
	@DEBUG_VALUE: te_f32_decimal:f <- [DW_OP_LLVM_entry_value 1] $s0
	pop	{r4, r5, r7, pc}
.Ltmp415:
	.loc	1 0 1 is_stmt 0                 @ :0:1
.Ltmp416:
	.p2align	3
@ %bb.25:
.LCPI7_0:
	.long	0                               @ double 1000
	.long	1083129856
	.long	0                               @ double 100
	.long	1079574528
.Lfunc_end7:
	.size	te_f32_decimal, .Lfunc_end7-te_f32_decimal
	.cfi_endproc
	.fnend
                                        @ -- End function
	.section	.text.te_strerror,"ax",%progbits
	.globl	te_strerror                     @ -- Begin function te_strerror
	.p2align	3
	.type	te_strerror,%function
	.code	16
	.thumb_func
te_strerror:                            @ @te_strerror
.Lfunc_begin8:
	.loc	1 118 0 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:118:0
	.fnstart
	.cfi_startproc
@ %bb.0:
	@DEBUG_VALUE: te_strerror:err <- $r0
	.save	{r7, lr}
	push	{r7, lr}
	.cfi_def_cfa_offset 8
	.cfi_offset lr, -4
	.cfi_offset r7, -8
	.setfp	r7, sp
	mov	r7, sp
	.cfi_def_cfa_register r7
.Ltmp417:
	.loc	1 119 5 prologue_end            @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:119:5
	adds	r0, #5
.Ltmp418:
	@DEBUG_VALUE: te_strerror:err <- [DW_OP_LLVM_entry_value 1] $r0
	cmp	r0, #5
	bhi	.LBB8_2
.Ltmp419:
@ %bb.1:
	@DEBUG_VALUE: te_strerror:err <- [DW_OP_LLVM_entry_value 1] $r0
	.loc	1 119 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:119:5
	movw	r1, :lower16:.Lswitch.table.te_strerror
	movt	r1, :upper16:.Lswitch.table.te_strerror
	ldr.w	r0, [r1, r0, lsl #2]
	.loc	1 128 1 epilogue_begin          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:128:1
	pop	{r7, pc}
.Ltmp420:
.LBB8_2:
	@DEBUG_VALUE: te_strerror:err <- [DW_OP_LLVM_entry_value 1] $r0
	.loc	1 0 1 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:0:1
	movw	r0, :lower16:.L.str.6
	movt	r0, :upper16:.L.str.6
	.loc	1 128 1 epilogue_begin is_stmt 1 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_util.c:128:1
	pop	{r7, pc}
.Ltmp421:
.Lfunc_end8:
	.size	te_strerror, .Lfunc_end8-te_strerror
	.cfi_endproc
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"ok"
	.size	.L.str, 3

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"invalid argument or configuration"
	.size	.L.str.1, 34

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"memory region too small"
	.size	.L.str.2, 24

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"output depth grid + Loupas window exceeds the RF depth range"
	.size	.L.str.3, 61

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"call out of sequence"
	.size	.L.str.4, 21

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"empty test-function bank (ROI too small)"
	.size	.L.str.5, 41

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"unknown error"
	.size	.L.str.6, 14

	.type	.Lswitch.table.te_strerror,%object @ @switch.table.te_strerror
	.section	.rodata..Lswitch.table.te_strerror,"a",%progbits
	.p2align	2, 0x0
.Lswitch.table.te_strerror:
	.long	.L.str.5
	.long	.L.str.4
	.long	.L.str.3
	.long	.L.str.2
	.long	.L.str.1
	.long	.L.str
	.size	.Lswitch.table.te_strerror, 24

	.file	4 "D:\\1\\work\\dev\\fibroscan\\cwmwfe\\rf_modulus\\c\\core" "te_internal.h"
	.section	.debug_loc,"",%progbits
.Ldebug_loc0:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Lfunc_begin0-.Lfunc_begin0
	.long	.Ltmp11-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp11-.Lfunc_begin0
	.long	.Ltmp12-.Lfunc_begin0
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	80                              @ DW_OP_reg0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp12-.Lfunc_begin0
	.long	.Ltmp13-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp13-.Lfunc_begin0
	.long	.Lfunc_end0-.Lfunc_begin0
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	80                              @ DW_OP_reg0
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc1:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Lfunc_begin0-.Lfunc_begin0
	.long	.Ltmp5-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp5-.Lfunc_begin0
	.long	.Lfunc_end0-.Lfunc_begin0
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	81                              @ DW_OP_reg1
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc2:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp3-.Lfunc_begin0
	.long	.Lfunc_end0-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	0
	.long	0
.Ldebug_loc3:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Lfunc_begin1-.Lfunc_begin1
	.long	.Ltmp75-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp75-.Lfunc_begin1
	.long	.Lfunc_end1-.Lfunc_begin1
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	80                              @ DW_OP_reg0
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc4:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Lfunc_begin1-.Lfunc_begin1
	.long	.Ltmp20-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp26-.Lfunc_begin1
	.long	.Ltmp29-.Lfunc_begin1
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	81                              @ DW_OP_reg1
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc5:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Lfunc_begin1-.Lfunc_begin1
	.long	.Ltmp17-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp17-.Lfunc_begin1
	.long	.Ltmp76-.Lfunc_begin1
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	0                               @ 0
	.long	0
	.long	0
.Ldebug_loc6:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Ltmp15-.Lfunc_begin1
	.long	.Ltmp19-.Lfunc_begin1
	.short	3                               @ Loc expr size
	.byte	113                             @ DW_OP_breg1
	.byte	127                             @ -1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp19-.Lfunc_begin1
	.long	.Ltmp20-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp20-.Lfunc_begin1
	.long	.Ltmp24-.Lfunc_begin1
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	8                               @ 8
	.long	.Ltmp24-.Lfunc_begin1
	.long	.Ltmp27-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp27-.Lfunc_begin1
	.long	.Ltmp74-.Lfunc_begin1
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	8                               @ 8
	.long	0
	.long	0
.Ldebug_loc7:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Ltmp16-.Lfunc_begin1
	.long	.Ltmp20-.Lfunc_begin1
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp20-.Lfunc_begin1
	.long	.Ltmp74-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	0
	.long	0
.Ldebug_loc8:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Ltmp20-.Lfunc_begin1
	.long	.Ltmp25-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp27-.Lfunc_begin1
	.long	.Ltmp28-.Lfunc_begin1
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	8                               @ 8
	.long	.Ltmp28-.Lfunc_begin1
	.long	.Ltmp29-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp29-.Lfunc_begin1
	.long	.Ltmp53-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp53-.Lfunc_begin1
	.long	.Ltmp55-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp55-.Lfunc_begin1
	.long	.Ltmp57-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	.Ltmp57-.Lfunc_begin1
	.long	.Ltmp59-.Lfunc_begin1
	.short	3                               @ Loc expr size
	.byte	113                             @ DW_OP_breg1
	.byte	125                             @ -3
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp59-.Lfunc_begin1
	.long	.Ltmp61-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp61-.Lfunc_begin1
	.long	.Ltmp64-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp64-.Lfunc_begin1
	.long	.Ltmp66-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	.Ltmp66-.Lfunc_begin1
	.long	.Ltmp67-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp67-.Lfunc_begin1
	.long	.Ltmp69-.Lfunc_begin1
	.short	3                               @ Loc expr size
	.byte	113                             @ DW_OP_breg1
	.byte	125                             @ -3
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp72-.Lfunc_begin1
	.long	.Ltmp73-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp73-.Lfunc_begin1
	.long	.Ltmp74-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	0
	.long	0
.Ldebug_loc9:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Ltmp20-.Lfunc_begin1
	.long	.Ltmp25-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	94                              @ DW_OP_reg14
	.long	.Ltmp28-.Lfunc_begin1
	.long	.Ltmp29-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp29-.Lfunc_begin1
	.long	.Ltmp31-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	94                              @ DW_OP_reg14
	.long	.Ltmp31-.Lfunc_begin1
	.long	.Ltmp33-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	88                              @ DW_OP_reg8
	.long	.Ltmp33-.Lfunc_begin1
	.long	.Ltmp35-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	.Ltmp35-.Lfunc_begin1
	.long	.Ltmp37-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	.Ltmp37-.Lfunc_begin1
	.long	.Ltmp39-.Lfunc_begin1
	.short	3                               @ Loc expr size
	.byte	120                             @ DW_OP_breg8
	.byte	3                               @ 3
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp39-.Lfunc_begin1
	.long	.Ltmp41-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	88                              @ DW_OP_reg8
	.long	.Ltmp41-.Lfunc_begin1
	.long	.Ltmp43-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	.Ltmp43-.Lfunc_begin1
	.long	.Ltmp44-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	88                              @ DW_OP_reg8
	.long	.Ltmp44-.Lfunc_begin1
	.long	.Ltmp46-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	.Ltmp46-.Lfunc_begin1
	.long	.Ltmp47-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	88                              @ DW_OP_reg8
	.long	.Ltmp47-.Lfunc_begin1
	.long	.Ltmp49-.Lfunc_begin1
	.short	3                               @ Loc expr size
	.byte	120                             @ DW_OP_breg8
	.byte	3                               @ 3
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp71-.Lfunc_begin1
	.long	.Ltmp73-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	94                              @ DW_OP_reg14
	.long	.Ltmp73-.Lfunc_begin1
	.long	.Ltmp74-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	88                              @ DW_OP_reg8
	.long	0
	.long	0
.Ldebug_loc10:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Ltmp20-.Lfunc_begin1
	.long	.Ltmp25-.Lfunc_begin1
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp28-.Lfunc_begin1
	.long	.Ltmp74-.Lfunc_begin1
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc11:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Lfunc_begin2-.Lfunc_begin2
	.long	.Ltmp200-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp202-.Lfunc_begin2
	.long	.Ltmp230-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp230-.Lfunc_begin2
	.long	.Ltmp239-.Lfunc_begin2
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	80                              @ DW_OP_reg0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp242-.Lfunc_begin2
	.long	.Ltmp243-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp243-.Lfunc_begin2
	.long	.Ltmp244-.Lfunc_begin2
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	80                              @ DW_OP_reg0
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc12:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Lfunc_begin2-.Lfunc_begin2
	.long	.Ltmp102-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp102-.Lfunc_begin2
	.long	.Ltmp155-.Lfunc_begin2
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	0                               @ 0
	.long	.Ltmp155-.Lfunc_begin2
	.long	.Ltmp157-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp157-.Lfunc_begin2
	.long	.Ltmp200-.Lfunc_begin2
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	81                              @ DW_OP_reg1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp202-.Lfunc_begin2
	.long	.Ltmp208-.Lfunc_begin2
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	81                              @ DW_OP_reg1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp208-.Lfunc_begin2
	.long	.Ltmp210-.Lfunc_begin2
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	0                               @ 0
	.long	.Ltmp210-.Lfunc_begin2
	.long	.Ltmp242-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	0
	.long	0
.Ldebug_loc13:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp82-.Lfunc_begin2
	.long	.Ltmp83-.Lfunc_begin2
	.short	9                               @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	124                             @ -4
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp83-.Lfunc_begin2
	.long	.Ltmp84-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp84-.Lfunc_begin2
	.long	.Ltmp87-.Lfunc_begin2
	.short	12                              @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	124                             @ -4
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	1                               @ 1
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp87-.Lfunc_begin2
	.long	.Ltmp88-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp88-.Lfunc_begin2
	.long	.Ltmp90-.Lfunc_begin2
	.short	12                              @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	124                             @ -4
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	2                               @ 2
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp90-.Lfunc_begin2
	.long	.Ltmp91-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp91-.Lfunc_begin2
	.long	.Ltmp93-.Lfunc_begin2
	.short	12                              @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	124                             @ -4
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	3                               @ 3
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp93-.Lfunc_begin2
	.long	.Ltmp94-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp94-.Lfunc_begin2
	.long	.Ltmp95-.Lfunc_begin2
	.short	12                              @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	124                             @ -4
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp214-.Lfunc_begin2
	.long	.Ltmp216-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	114                             @ DW_OP_breg2
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp216-.Lfunc_begin2
	.long	.Ltmp219-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	117                             @ DW_OP_breg5
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp219-.Lfunc_begin2
	.long	.Ltmp220-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp223-.Lfunc_begin2
	.long	.Ltmp224-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp227-.Lfunc_begin2
	.long	.Ltmp228-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	0
	.long	0
.Ldebug_loc14:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp99-.Lfunc_begin2
	.long	.Ltmp100-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp100-.Lfunc_begin2
	.long	.Ltmp200-.Lfunc_begin2
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	12                              @ 12
	.long	.Ltmp202-.Lfunc_begin2
	.long	.Ltmp244-.Lfunc_begin2
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	12                              @ 12
	.long	0
	.long	0
.Ldebug_loc15:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp104-.Lfunc_begin2
	.long	.Ltmp155-.Lfunc_begin2
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	4                               @ 4
	.long	.Ltmp208-.Lfunc_begin2
	.long	.Ltmp215-.Lfunc_begin2
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	4                               @ 4
	.long	0
	.long	0
.Ldebug_loc16:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp104-.Lfunc_begin2
	.long	.Ltmp155-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp208-.Lfunc_begin2
	.long	.Ltmp215-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	0
	.long	0
.Ldebug_loc17:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp104-.Lfunc_begin2
	.long	.Ltmp155-.Lfunc_begin2
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	0                               @ 0
	.long	.Ltmp208-.Lfunc_begin2
	.long	.Ltmp215-.Lfunc_begin2
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	0                               @ 0
	.long	0
	.long	0
.Ldebug_loc18:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp104-.Lfunc_begin2
	.long	.Ltmp155-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	92                              @ DW_OP_reg12
	.long	.Ltmp208-.Lfunc_begin2
	.long	.Ltmp215-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	92                              @ DW_OP_reg12
	.long	0
	.long	0
.Ldebug_loc19:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp104-.Lfunc_begin2
	.long	.Ltmp105-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp105-.Lfunc_begin2
	.long	.Ltmp155-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	90                              @ DW_OP_reg10
	.long	.Ltmp208-.Lfunc_begin2
	.long	.Ltmp215-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	90                              @ DW_OP_reg10
	.long	0
	.long	0
.Ldebug_loc20:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp105-.Lfunc_begin2
	.long	.Ltmp109-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	89                              @ DW_OP_reg9
	.long	.Ltmp110-.Lfunc_begin2
	.long	.Ltmp111-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	92                              @ DW_OP_reg12
	.long	.Ltmp111-.Lfunc_begin2
	.long	.Ltmp135-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	89                              @ DW_OP_reg9
	.long	.Ltmp135-.Lfunc_begin2
	.long	.Ltmp137-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp137-.Lfunc_begin2
	.long	.Ltmp139-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp139-.Lfunc_begin2
	.long	.Ltmp141-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	121                             @ DW_OP_breg9
	.byte	125                             @ -3
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp141-.Lfunc_begin2
	.long	.Ltmp143-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	89                              @ DW_OP_reg9
	.long	.Ltmp143-.Lfunc_begin2
	.long	.Ltmp146-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp146-.Lfunc_begin2
	.long	.Ltmp148-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp148-.Lfunc_begin2
	.long	.Ltmp150-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	121                             @ DW_OP_breg9
	.byte	125                             @ -3
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp153-.Lfunc_begin2
	.long	.Ltmp154-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	89                              @ DW_OP_reg9
	.long	.Ltmp154-.Lfunc_begin2
	.long	.Ltmp155-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	0
	.long	0
.Ldebug_loc21:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp105-.Lfunc_begin2
	.long	.Ltmp109-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp110-.Lfunc_begin2
	.long	.Ltmp111-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	90                              @ DW_OP_reg10
	.long	.Ltmp111-.Lfunc_begin2
	.long	.Ltmp113-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp113-.Lfunc_begin2
	.long	.Ltmp115-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	.Ltmp115-.Lfunc_begin2
	.long	.Ltmp117-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp117-.Lfunc_begin2
	.long	.Ltmp119-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp119-.Lfunc_begin2
	.long	.Ltmp121-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	118                             @ DW_OP_breg6
	.byte	3                               @ 3
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp121-.Lfunc_begin2
	.long	.Ltmp123-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	.Ltmp123-.Lfunc_begin2
	.long	.Ltmp125-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp125-.Lfunc_begin2
	.long	.Ltmp126-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	.Ltmp126-.Lfunc_begin2
	.long	.Ltmp128-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp128-.Lfunc_begin2
	.long	.Ltmp129-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	.Ltmp129-.Lfunc_begin2
	.long	.Ltmp131-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	118                             @ DW_OP_breg6
	.byte	3                               @ 3
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp152-.Lfunc_begin2
	.long	.Ltmp154-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp154-.Lfunc_begin2
	.long	.Ltmp155-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	0
	.long	0
.Ldebug_loc22:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp105-.Lfunc_begin2
	.long	.Ltmp109-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp110-.Lfunc_begin2
	.long	.Ltmp155-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc23:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp155-.Lfunc_begin2
	.long	.Ltmp200-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp202-.Lfunc_begin2
	.long	.Ltmp208-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp242-.Lfunc_begin2
	.long	.Ltmp243-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	0
	.long	0
.Ldebug_loc24:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp155-.Lfunc_begin2
	.long	.Ltmp200-.Lfunc_begin2
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	12                              @ 12
	.long	.Ltmp202-.Lfunc_begin2
	.long	.Ltmp208-.Lfunc_begin2
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	12                              @ 12
	.long	.Ltmp242-.Lfunc_begin2
	.long	.Ltmp244-.Lfunc_begin2
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	12                              @ 12
	.long	0
	.long	0
.Ldebug_loc25:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp156-.Lfunc_begin2
	.long	.Ltmp200-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	92                              @ DW_OP_reg12
	.long	.Ltmp202-.Lfunc_begin2
	.long	.Ltmp208-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	92                              @ DW_OP_reg12
	.long	0
	.long	0
.Ldebug_loc26:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp155-.Lfunc_begin2
	.long	.Ltmp158-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp158-.Lfunc_begin2
	.long	.Ltmp200-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	88                              @ DW_OP_reg8
	.long	.Ltmp202-.Lfunc_begin2
	.long	.Ltmp208-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	88                              @ DW_OP_reg8
	.long	0
	.long	0
.Ldebug_loc27:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp158-.Lfunc_begin2
	.long	.Ltmp163-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp164-.Lfunc_begin2
	.long	.Ltmp165-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	92                              @ DW_OP_reg12
	.long	.Ltmp165-.Lfunc_begin2
	.long	.Ltmp187-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp187-.Lfunc_begin2
	.long	.Ltmp189-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp189-.Lfunc_begin2
	.long	.Ltmp191-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	.Ltmp191-.Lfunc_begin2
	.long	.Ltmp193-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	113                             @ DW_OP_breg1
	.byte	125                             @ -3
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp193-.Lfunc_begin2
	.long	.Ltmp195-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp195-.Lfunc_begin2
	.long	.Ltmp198-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp198-.Lfunc_begin2
	.long	.Ltmp200-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	.Ltmp202-.Lfunc_begin2
	.long	.Ltmp203-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	113                             @ DW_OP_breg1
	.byte	125                             @ -3
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp206-.Lfunc_begin2
	.long	.Ltmp207-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp207-.Lfunc_begin2
	.long	.Ltmp208-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	0
	.long	0
.Ldebug_loc28:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp158-.Lfunc_begin2
	.long	.Ltmp163-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	94                              @ DW_OP_reg14
	.long	.Ltmp164-.Lfunc_begin2
	.long	.Ltmp165-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	88                              @ DW_OP_reg8
	.long	.Ltmp165-.Lfunc_begin2
	.long	.Ltmp167-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	94                              @ DW_OP_reg14
	.long	.Ltmp167-.Lfunc_begin2
	.long	.Ltmp169-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp169-.Lfunc_begin2
	.long	.Ltmp171-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	.Ltmp171-.Lfunc_begin2
	.long	.Ltmp173-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	.Ltmp173-.Lfunc_begin2
	.long	.Ltmp175-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	114                             @ DW_OP_breg2
	.byte	3                               @ 3
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp175-.Lfunc_begin2
	.long	.Ltmp177-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp177-.Lfunc_begin2
	.long	.Ltmp179-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	.Ltmp179-.Lfunc_begin2
	.long	.Ltmp181-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	.Ltmp181-.Lfunc_begin2
	.long	.Ltmp183-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	114                             @ DW_OP_breg2
	.byte	3                               @ 3
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp205-.Lfunc_begin2
	.long	.Ltmp207-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	94                              @ DW_OP_reg14
	.long	.Ltmp207-.Lfunc_begin2
	.long	.Ltmp208-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	0
	.long	0
.Ldebug_loc29:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp158-.Lfunc_begin2
	.long	.Ltmp163-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp164-.Lfunc_begin2
	.long	.Ltmp200-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp202-.Lfunc_begin2
	.long	.Ltmp208-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc30:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp211-.Lfunc_begin2
	.long	.Ltmp240-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc31:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp214-.Lfunc_begin2
	.long	.Ltmp241-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc32:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Lfunc_begin3-.Lfunc_begin3
	.long	.Ltmp247-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp247-.Lfunc_begin3
	.long	.Ltmp255-.Lfunc_begin3
	.short	6                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	3                               @ 3
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc33:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Lfunc_begin3-.Lfunc_begin3
	.long	.Ltmp246-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.long	.Ltmp246-.Lfunc_begin3
	.long	.Ltmp250-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	136                             @ 264
	.byte	2                               @ 
	.long	.Ltmp250-.Lfunc_begin3
	.long	.Ltmp251-.Lfunc_begin3
	.short	6                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	3                               @ 3
	.byte	144                             @ DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp251-.Lfunc_begin3
	.long	.Ltmp254-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	136                             @ 264
	.byte	2                               @ 
	.long	.Ltmp254-.Lfunc_begin3
	.long	.Ltmp255-.Lfunc_begin3
	.short	6                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	3                               @ 3
	.byte	144                             @ DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc34:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp247-.Lfunc_begin3
	.long	.Ltmp252-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp253-.Lfunc_begin3
	.long	.Ltmp255-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc35:
	.long	-1
	.long	.Lfunc_begin4                   @   base address
	.long	.Lfunc_begin4-.Lfunc_begin4
	.long	.Ltmp259-.Lfunc_begin4
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp259-.Lfunc_begin4
	.long	.Ltmp260-.Lfunc_begin4
	.short	6                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	3                               @ 3
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp260-.Lfunc_begin4
	.long	.Ltmp262-.Lfunc_begin4
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp262-.Lfunc_begin4
	.long	.Ltmp272-.Lfunc_begin4
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	138                             @ 266
	.byte	2                               @ 
	.long	.Ltmp272-.Lfunc_begin4
	.long	.Ltmp273-.Lfunc_begin4
	.short	6                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	3                               @ 3
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc36:
	.long	-1
	.long	.Lfunc_begin4                   @   base address
	.long	.Ltmp261-.Lfunc_begin4
	.long	.Ltmp264-.Lfunc_begin4
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc37:
	.long	-1
	.long	.Lfunc_begin4                   @   base address
	.long	.Ltmp265-.Lfunc_begin4
	.long	.Ltmp266-.Lfunc_begin4
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc38:
	.long	-1
	.long	.Lfunc_begin4                   @   base address
	.long	.Ltmp269-.Lfunc_begin4
	.long	.Ltmp270-.Lfunc_begin4
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.long	.Ltmp270-.Lfunc_begin4
	.long	.Ltmp271-.Lfunc_begin4
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc39:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Lfunc_begin5-.Lfunc_begin5
	.long	.Ltmp275-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp275-.Lfunc_begin5
	.long	.Ltmp319-.Lfunc_begin5
	.short	6                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	3                               @ 3
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc40:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Lfunc_begin5-.Lfunc_begin5
	.long	.Ltmp277-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.long	.Ltmp277-.Lfunc_begin5
	.long	.Ltmp319-.Lfunc_begin5
	.short	6                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	3                               @ 3
	.byte	144                             @ DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc41:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Lfunc_begin5-.Lfunc_begin5
	.long	.Ltmp284-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	.Ltmp284-.Lfunc_begin5
	.long	.Ltmp319-.Lfunc_begin5
	.short	6                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	3                               @ 3
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc42:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Lfunc_begin5-.Lfunc_begin5
	.long	.Ltmp286-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	.Ltmp286-.Lfunc_begin5
	.long	.Ltmp319-.Lfunc_begin5
	.short	6                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	3                               @ 3
	.byte	144                             @ DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc43:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Lfunc_begin5-.Lfunc_begin5
	.long	.Ltmp279-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp280-.Lfunc_begin5
	.long	.Ltmp282-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp282-.Lfunc_begin5
	.long	.Ltmp319-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	94                              @ DW_OP_reg14
	.long	0
	.long	0
.Ldebug_loc44:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp275-.Lfunc_begin5
	.long	.Ltmp317-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc45:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp276-.Lfunc_begin5
	.long	.Ltmp285-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	132                             @ 260
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc46:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp281-.Lfunc_begin5
	.long	.Ltmp319-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc47:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp287-.Lfunc_begin5
	.long	.Ltmp319-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	0
	.long	0
.Ldebug_loc48:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp290-.Lfunc_begin5
	.long	.Ltmp295-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	132                             @ 260
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc49:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp292-.Lfunc_begin5
	.long	.Ltmp318-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc50:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp288-.Lfunc_begin5
	.long	.Ltmp295-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp295-.Lfunc_begin5
	.long	.Ltmp297-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp297-.Lfunc_begin5
	.long	.Ltmp298-.Lfunc_begin5
	.short	5                               @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	0                               @ 0
	.byte	49                              @ DW_OP_lit1
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp298-.Lfunc_begin5
	.long	.Ltmp301-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp301-.Lfunc_begin5
	.long	.Ltmp302-.Lfunc_begin5
	.short	5                               @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	0                               @ 0
	.byte	50                              @ DW_OP_lit2
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp302-.Lfunc_begin5
	.long	.Ltmp305-.Lfunc_begin5
	.short	5                               @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	0                               @ 0
	.byte	51                              @ DW_OP_lit3
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp305-.Lfunc_begin5
	.long	.Ltmp308-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp308-.Lfunc_begin5
	.long	.Ltmp310-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp310-.Lfunc_begin5
	.long	.Ltmp312-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp313-.Lfunc_begin5
	.long	.Ltmp315-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	2                               @ 2
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp315-.Lfunc_begin5
	.long	.Ltmp316-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	0
	.long	0
.Ldebug_loc51:
	.long	-1
	.long	.Lfunc_begin6                   @   base address
	.long	.Lfunc_begin6-.Lfunc_begin6
	.long	.Ltmp357-.Lfunc_begin6
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp357-.Lfunc_begin6
	.long	.Ltmp358-.Lfunc_begin6
	.short	6                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	3                               @ 3
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc52:
	.long	-1
	.long	.Lfunc_begin6                   @   base address
	.long	.Lfunc_begin6-.Lfunc_begin6
	.long	.Ltmp330-.Lfunc_begin6
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp330-.Lfunc_begin6
	.long	.Ltmp331-.Lfunc_begin6
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	80                              @ DW_OP_reg0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp331-.Lfunc_begin6
	.long	.Ltmp335-.Lfunc_begin6
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp335-.Lfunc_begin6
	.long	.Ltmp358-.Lfunc_begin6
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	80                              @ DW_OP_reg0
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc53:
	.long	-1
	.long	.Lfunc_begin6                   @   base address
	.long	.Ltmp328-.Lfunc_begin6
	.long	.Ltmp331-.Lfunc_begin6
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	.Ltmp333-.Lfunc_begin6
	.long	.Ltmp358-.Lfunc_begin6
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc54:
	.long	-1
	.long	.Lfunc_begin6                   @   base address
	.long	.Ltmp322-.Lfunc_begin6
	.long	.Ltmp331-.Lfunc_begin6
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp333-.Lfunc_begin6
	.long	.Ltmp335-.Lfunc_begin6
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp335-.Lfunc_begin6
	.long	.Ltmp340-.Lfunc_begin6
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp340-.Lfunc_begin6
	.long	.Ltmp341-.Lfunc_begin6
	.short	5                               @ Loc expr size
	.byte	112                             @ DW_OP_breg0
	.byte	0                               @ 0
	.byte	49                              @ DW_OP_lit1
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp341-.Lfunc_begin6
	.long	.Ltmp342-.Lfunc_begin6
	.short	5                               @ Loc expr size
	.byte	112                             @ DW_OP_breg0
	.byte	0                               @ 0
	.byte	50                              @ DW_OP_lit2
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp342-.Lfunc_begin6
	.long	.Ltmp345-.Lfunc_begin6
	.short	5                               @ Loc expr size
	.byte	112                             @ DW_OP_breg0
	.byte	0                               @ 0
	.byte	51                              @ DW_OP_lit3
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp345-.Lfunc_begin6
	.long	.Ltmp348-.Lfunc_begin6
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp348-.Lfunc_begin6
	.long	.Ltmp350-.Lfunc_begin6
	.short	3                               @ Loc expr size
	.byte	112                             @ DW_OP_breg0
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp350-.Lfunc_begin6
	.long	.Ltmp352-.Lfunc_begin6
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp353-.Lfunc_begin6
	.long	.Ltmp355-.Lfunc_begin6
	.short	3                               @ Loc expr size
	.byte	112                             @ DW_OP_breg0
	.byte	2                               @ 2
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp355-.Lfunc_begin6
	.long	.Ltmp356-.Lfunc_begin6
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	0
	.long	0
.Ldebug_loc55:
	.long	-1
	.long	.Lfunc_begin7                   @   base address
	.long	.Lfunc_begin7-.Lfunc_begin7
	.long	.Ltmp363-.Lfunc_begin7
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp363-.Lfunc_begin7
	.long	.Ltmp414-.Lfunc_begin7
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	136                             @ 264
	.byte	2                               @ 
	.long	.Ltmp414-.Lfunc_begin7
	.long	.Ltmp415-.Lfunc_begin7
	.short	6                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	3                               @ 3
	.byte	144                             @ super-register DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc56:
	.long	-1
	.long	.Lfunc_begin7                   @   base address
	.long	.Ltmp362-.Lfunc_begin7
	.long	.Ltmp414-.Lfunc_begin7
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	137                             @ 265
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc57:
	.long	-1
	.long	.Lfunc_begin7                   @   base address
	.long	.Ltmp366-.Lfunc_begin7
	.long	.Ltmp367-.Lfunc_begin7
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc58:
	.long	-1
	.long	.Lfunc_begin7                   @   base address
	.long	.Ltmp368-.Lfunc_begin7
	.long	.Ltmp412-.Lfunc_begin7
	.short	1                               @ Loc expr size
	.byte	94                              @ DW_OP_reg14
	.long	0
	.long	0
.Ldebug_loc59:
	.long	-1
	.long	.Lfunc_begin7                   @   base address
	.long	.Ltmp368-.Lfunc_begin7
	.long	.Ltmp369-.Lfunc_begin7
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp369-.Lfunc_begin7
	.long	.Ltmp409-.Lfunc_begin7
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp409-.Lfunc_begin7
	.long	.Ltmp411-.Lfunc_begin7
	.short	3                               @ Loc expr size
	.byte	114                             @ DW_OP_breg2
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp411-.Lfunc_begin7
	.long	.Ltmp412-.Lfunc_begin7
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	0
	.long	0
.Ldebug_loc60:
	.long	-1
	.long	.Lfunc_begin7                   @   base address
	.long	.Ltmp371-.Lfunc_begin7
	.long	.Ltmp379-.Lfunc_begin7
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp380-.Lfunc_begin7
	.long	.Ltmp383-.Lfunc_begin7
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp395-.Lfunc_begin7
	.long	.Ltmp398-.Lfunc_begin7
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	0
	.long	0
.Ldebug_loc61:
	.long	-1
	.long	.Lfunc_begin7                   @   base address
	.long	.Ltmp374-.Lfunc_begin7
	.long	.Ltmp377-.Lfunc_begin7
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	240                             @ ð
	.byte	63 @ ?
	.long	.Ltmp377-.Lfunc_begin7
	.long	.Ltmp380-.Lfunc_begin7
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	36                              @ $
	.byte	64                              @ @
	.long	.Ltmp395-.Lfunc_begin7
	.long	.Ltmp397-.Lfunc_begin7
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	240                             @ ð
	.byte	63 @ ?
	.long	.Ltmp397-.Lfunc_begin7
	.long	.Ltmp398-.Lfunc_begin7
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	89                              @ Y
	.byte	64                              @ @
	.long	.Ltmp400-.Lfunc_begin7
	.long	.Ltmp407-.Lfunc_begin7
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc62:
	.long	-1
	.long	.Lfunc_begin7                   @   base address
	.long	.Ltmp374-.Lfunc_begin7
	.long	.Ltmp377-.Lfunc_begin7
	.short	3                               @ Loc expr size
	.byte	112                             @ DW_OP_breg0
	.byte	127                             @ -1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp379-.Lfunc_begin7
	.long	.Ltmp380-.Lfunc_begin7
	.short	3                               @ Loc expr size
	.byte	112                             @ DW_OP_breg0
	.byte	127                             @ -1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp395-.Lfunc_begin7
	.long	.Ltmp397-.Lfunc_begin7
	.short	3                               @ Loc expr size
	.byte	112                             @ DW_OP_breg0
	.byte	127                             @ -1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp400-.Lfunc_begin7
	.long	.Ltmp402-.Lfunc_begin7
	.short	3                               @ Loc expr size
	.byte	112                             @ DW_OP_breg0
	.byte	127                             @ -1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp402-.Lfunc_begin7
	.long	.Ltmp403-.Lfunc_begin7
	.short	3                               @ Loc expr size
	.byte	112                             @ DW_OP_breg0
	.byte	126                             @ -2
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp404-.Lfunc_begin7
	.long	.Ltmp405-.Lfunc_begin7
	.short	3                               @ Loc expr size
	.byte	112                             @ DW_OP_breg0
	.byte	125                             @ -3
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp405-.Lfunc_begin7
	.long	.Ltmp406-.Lfunc_begin7
	.short	3                               @ Loc expr size
	.byte	112                             @ DW_OP_breg0
	.byte	120                             @ -8
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp406-.Lfunc_begin7
	.long	.Ltmp407-.Lfunc_begin7
	.short	3                               @ Loc expr size
	.byte	112                             @ DW_OP_breg0
	.byte	127                             @ -1
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc63:
	.long	-1
	.long	.Lfunc_begin7                   @   base address
	.long	.Ltmp383-.Lfunc_begin7
	.long	.Ltmp385-.Lfunc_begin7
	.short	3                               @ Loc expr size
	.byte	112                             @ DW_OP_breg0
	.byte	127                             @ -1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp385-.Lfunc_begin7
	.long	.Ltmp386-.Lfunc_begin7
	.short	5                               @ Loc expr size
	.byte	112                             @ DW_OP_breg0
	.byte	127                             @ -1
	.byte	49                              @ DW_OP_lit1
	.byte	28                              @ DW_OP_minus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp386-.Lfunc_begin7
	.long	.Ltmp387-.Lfunc_begin7
	.short	3                               @ Loc expr size
	.byte	112                             @ DW_OP_breg0
	.byte	126                             @ -2
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp387-.Lfunc_begin7
	.long	.Ltmp388-.Lfunc_begin7
	.short	5                               @ Loc expr size
	.byte	112                             @ DW_OP_breg0
	.byte	126                             @ -2
	.byte	49                              @ DW_OP_lit1
	.byte	28                              @ DW_OP_minus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp388-.Lfunc_begin7
	.long	.Ltmp389-.Lfunc_begin7
	.short	3                               @ Loc expr size
	.byte	112                             @ DW_OP_breg0
	.byte	125                             @ -3
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp389-.Lfunc_begin7
	.long	.Ltmp390-.Lfunc_begin7
	.short	5                               @ Loc expr size
	.byte	112                             @ DW_OP_breg0
	.byte	125                             @ -3
	.byte	49                              @ DW_OP_lit1
	.byte	28                              @ DW_OP_minus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp390-.Lfunc_begin7
	.long	.Ltmp391-.Lfunc_begin7
	.short	3                               @ Loc expr size
	.byte	112                             @ DW_OP_breg0
	.byte	125                             @ -3
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp392-.Lfunc_begin7
	.long	.Ltmp393-.Lfunc_begin7
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	0
	.long	0
.Ldebug_loc64:
	.long	-1
	.long	.Lfunc_begin7                   @   base address
	.long	.Ltmp393-.Lfunc_begin7
	.long	.Ltmp394-.Lfunc_begin7
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp407-.Lfunc_begin7
	.long	.Ltmp408-.Lfunc_begin7
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc65:
	.long	-1
	.long	.Lfunc_begin7                   @   base address
	.long	.Ltmp394-.Lfunc_begin7
	.long	.Ltmp395-.Lfunc_begin7
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp408-.Lfunc_begin7
	.long	.Ltmp412-.Lfunc_begin7
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc66:
	.long	-1
	.long	.Lfunc_begin8                   @   base address
	.long	.Lfunc_begin8-.Lfunc_begin8
	.long	.Ltmp418-.Lfunc_begin8
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp418-.Lfunc_begin8
	.long	.Lfunc_end8-.Lfunc_begin8
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	80                              @ DW_OP_reg0
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
	.section	.debug_abbrev,"",%progbits
	.byte	1                               @ Abbreviation Code
	.byte	17                              @ DW_TAG_compile_unit
	.byte	1                               @ DW_CHILDREN_yes
	.byte	37                              @ DW_AT_producer
	.byte	14                              @ DW_FORM_strp
	.byte	19                              @ DW_AT_language
	.byte	5                               @ DW_FORM_data2
	.byte	3                               @ DW_AT_name
	.byte	14                              @ DW_FORM_strp
	.byte	16                              @ DW_AT_stmt_list
	.byte	23                              @ DW_FORM_sec_offset
	.byte	27                              @ DW_AT_comp_dir
	.byte	14                              @ DW_FORM_strp
	.byte	17                              @ DW_AT_low_pc
	.byte	1                               @ DW_FORM_addr
	.byte	85                              @ DW_AT_ranges
	.byte	23                              @ DW_FORM_sec_offset
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	2                               @ Abbreviation Code
	.byte	52                              @ DW_TAG_variable
	.byte	0                               @ DW_CHILDREN_no
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	58                              @ DW_AT_decl_file
	.byte	11                              @ DW_FORM_data1
	.byte	59                              @ DW_AT_decl_line
	.byte	11                              @ DW_FORM_data1
	.byte	2                               @ DW_AT_location
	.byte	24                              @ DW_FORM_exprloc
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	3                               @ Abbreviation Code
	.byte	1                               @ DW_TAG_array_type
	.byte	1                               @ DW_CHILDREN_yes
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	4                               @ Abbreviation Code
	.byte	33                              @ DW_TAG_subrange_type
	.byte	0                               @ DW_CHILDREN_no
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	55                              @ DW_AT_count
	.byte	11                              @ DW_FORM_data1
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	5                               @ Abbreviation Code
	.byte	36                              @ DW_TAG_base_type
	.byte	0                               @ DW_CHILDREN_no
	.byte	3                               @ DW_AT_name
	.byte	14                              @ DW_FORM_strp
	.byte	62                              @ DW_AT_encoding
	.byte	11                              @ DW_FORM_data1
	.byte	11                              @ DW_AT_byte_size
	.byte	11                              @ DW_FORM_data1
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	6                               @ Abbreviation Code
	.byte	36                              @ DW_TAG_base_type
	.byte	0                               @ DW_CHILDREN_no
	.byte	3                               @ DW_AT_name
	.byte	14                              @ DW_FORM_strp
	.byte	11                              @ DW_AT_byte_size
	.byte	11                              @ DW_FORM_data1
	.byte	62                              @ DW_AT_encoding
	.byte	11                              @ DW_FORM_data1
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	7                               @ Abbreviation Code
	.byte	4                               @ DW_TAG_enumeration_type
	.byte	1                               @ DW_CHILDREN_yes
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	11                              @ DW_AT_byte_size
	.byte	11                              @ DW_FORM_data1
	.byte	58                              @ DW_AT_decl_file
	.byte	11                              @ DW_FORM_data1
	.byte	59                              @ DW_AT_decl_line
	.byte	11                              @ DW_FORM_data1
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	8                               @ Abbreviation Code
	.byte	40                              @ DW_TAG_enumerator
	.byte	0                               @ DW_CHILDREN_no
	.byte	3                               @ DW_AT_name
	.byte	14                              @ DW_FORM_strp
	.byte	28                              @ DW_AT_const_value
	.byte	13                              @ DW_FORM_sdata
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	9                               @ Abbreviation Code
	.byte	22                              @ DW_TAG_typedef
	.byte	0                               @ DW_CHILDREN_no
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	3                               @ DW_AT_name
	.byte	14                              @ DW_FORM_strp
	.byte	58                              @ DW_AT_decl_file
	.byte	11                              @ DW_FORM_data1
	.byte	59                              @ DW_AT_decl_line
	.byte	11                              @ DW_FORM_data1
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	10                              @ Abbreviation Code
	.byte	15                              @ DW_TAG_pointer_type
	.byte	0                               @ DW_CHILDREN_no
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	11                              @ Abbreviation Code
	.byte	46                              @ DW_TAG_subprogram
	.byte	1                               @ DW_CHILDREN_yes
	.byte	17                              @ DW_AT_low_pc
	.byte	1                               @ DW_FORM_addr
	.byte	18                              @ DW_AT_high_pc
	.byte	6                               @ DW_FORM_data4
	.byte	64                              @ DW_AT_frame_base
	.byte	24                              @ DW_FORM_exprloc
	.ascii	"\227B"                         @ DW_AT_GNU_all_call_sites
	.byte	25                              @ DW_FORM_flag_present
	.byte	3                               @ DW_AT_name
	.byte	14                              @ DW_FORM_strp
	.byte	58                              @ DW_AT_decl_file
	.byte	11                              @ DW_FORM_data1
	.byte	59                              @ DW_AT_decl_line
	.byte	11                              @ DW_FORM_data1
	.byte	39                              @ DW_AT_prototyped
	.byte	25                              @ DW_FORM_flag_present
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	63                              @ DW_AT_external
	.byte	25                              @ DW_FORM_flag_present
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	12                              @ Abbreviation Code
	.byte	5                               @ DW_TAG_formal_parameter
	.byte	0                               @ DW_CHILDREN_no
	.byte	2                               @ DW_AT_location
	.byte	23                              @ DW_FORM_sec_offset
	.byte	3                               @ DW_AT_name
	.byte	14                              @ DW_FORM_strp
	.byte	58                              @ DW_AT_decl_file
	.byte	11                              @ DW_FORM_data1
	.byte	59                              @ DW_AT_decl_line
	.byte	11                              @ DW_FORM_data1
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	13                              @ Abbreviation Code
	.byte	52                              @ DW_TAG_variable
	.byte	0                               @ DW_CHILDREN_no
	.byte	2                               @ DW_AT_location
	.byte	23                              @ DW_FORM_sec_offset
	.byte	3                               @ DW_AT_name
	.byte	14                              @ DW_FORM_strp
	.byte	58                              @ DW_AT_decl_file
	.byte	11                              @ DW_FORM_data1
	.byte	59                              @ DW_AT_decl_line
	.byte	11                              @ DW_FORM_data1
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	14                              @ Abbreviation Code
	.byte	46                              @ DW_TAG_subprogram
	.byte	1                               @ DW_CHILDREN_yes
	.byte	17                              @ DW_AT_low_pc
	.byte	1                               @ DW_FORM_addr
	.byte	18                              @ DW_AT_high_pc
	.byte	6                               @ DW_FORM_data4
	.byte	64                              @ DW_AT_frame_base
	.byte	24                              @ DW_FORM_exprloc
	.ascii	"\227B"                         @ DW_AT_GNU_all_call_sites
	.byte	25                              @ DW_FORM_flag_present
	.byte	49                              @ DW_AT_abstract_origin
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	15                              @ Abbreviation Code
	.byte	5                               @ DW_TAG_formal_parameter
	.byte	0                               @ DW_CHILDREN_no
	.byte	2                               @ DW_AT_location
	.byte	23                              @ DW_FORM_sec_offset
	.byte	49                              @ DW_AT_abstract_origin
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	16                              @ Abbreviation Code
	.byte	52                              @ DW_TAG_variable
	.byte	0                               @ DW_CHILDREN_no
	.byte	2                               @ DW_AT_location
	.byte	23                              @ DW_FORM_sec_offset
	.byte	49                              @ DW_AT_abstract_origin
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	17                              @ Abbreviation Code
	.byte	11                              @ DW_TAG_lexical_block
	.byte	1                               @ DW_CHILDREN_yes
	.byte	85                              @ DW_AT_ranges
	.byte	23                              @ DW_FORM_sec_offset
	.byte	49                              @ DW_AT_abstract_origin
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	18                              @ Abbreviation Code
	.byte	11                              @ DW_TAG_lexical_block
	.byte	1                               @ DW_CHILDREN_yes
	.byte	17                              @ DW_AT_low_pc
	.byte	1                               @ DW_FORM_addr
	.byte	18                              @ DW_AT_high_pc
	.byte	6                               @ DW_FORM_data4
	.byte	49                              @ DW_AT_abstract_origin
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	19                              @ Abbreviation Code
	.byte	52                              @ DW_TAG_variable
	.byte	0                               @ DW_CHILDREN_no
	.byte	2                               @ DW_AT_location
	.byte	24                              @ DW_FORM_exprloc
	.byte	49                              @ DW_AT_abstract_origin
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	20                              @ Abbreviation Code
	.byte	46                              @ DW_TAG_subprogram
	.byte	1                               @ DW_CHILDREN_yes
	.byte	3                               @ DW_AT_name
	.byte	14                              @ DW_FORM_strp
	.byte	58                              @ DW_AT_decl_file
	.byte	11                              @ DW_FORM_data1
	.byte	59                              @ DW_AT_decl_line
	.byte	11                              @ DW_FORM_data1
	.byte	39                              @ DW_AT_prototyped
	.byte	25                              @ DW_FORM_flag_present
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	63                              @ DW_AT_external
	.byte	25                              @ DW_FORM_flag_present
	.byte	32                              @ DW_AT_inline
	.byte	11                              @ DW_FORM_data1
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	21                              @ Abbreviation Code
	.byte	5                               @ DW_TAG_formal_parameter
	.byte	0                               @ DW_CHILDREN_no
	.byte	3                               @ DW_AT_name
	.byte	14                              @ DW_FORM_strp
	.byte	58                              @ DW_AT_decl_file
	.byte	11                              @ DW_FORM_data1
	.byte	59                              @ DW_AT_decl_line
	.byte	11                              @ DW_FORM_data1
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	22                              @ Abbreviation Code
	.byte	52                              @ DW_TAG_variable
	.byte	0                               @ DW_CHILDREN_no
	.byte	3                               @ DW_AT_name
	.byte	14                              @ DW_FORM_strp
	.byte	58                              @ DW_AT_decl_file
	.byte	11                              @ DW_FORM_data1
	.byte	59                              @ DW_AT_decl_line
	.byte	11                              @ DW_FORM_data1
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	23                              @ Abbreviation Code
	.byte	11                              @ DW_TAG_lexical_block
	.byte	1                               @ DW_CHILDREN_yes
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	24                              @ Abbreviation Code
	.byte	15                              @ DW_TAG_pointer_type
	.byte	0                               @ DW_CHILDREN_no
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	25                              @ Abbreviation Code
	.byte	29                              @ DW_TAG_inlined_subroutine
	.byte	1                               @ DW_CHILDREN_yes
	.byte	49                              @ DW_AT_abstract_origin
	.byte	19                              @ DW_FORM_ref4
	.byte	85                              @ DW_AT_ranges
	.byte	23                              @ DW_FORM_sec_offset
	.byte	88                              @ DW_AT_call_file
	.byte	11                              @ DW_FORM_data1
	.byte	89                              @ DW_AT_call_line
	.byte	11                              @ DW_FORM_data1
	.byte	87                              @ DW_AT_call_column
	.byte	11                              @ DW_FORM_data1
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	26                              @ Abbreviation Code
	.byte	5                               @ DW_TAG_formal_parameter
	.byte	0                               @ DW_CHILDREN_no
	.byte	28                              @ DW_AT_const_value
	.byte	15                              @ DW_FORM_udata
	.byte	49                              @ DW_AT_abstract_origin
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	27                              @ Abbreviation Code
	.byte	46                              @ DW_TAG_subprogram
	.byte	1                               @ DW_CHILDREN_yes
	.byte	17                              @ DW_AT_low_pc
	.byte	1                               @ DW_FORM_addr
	.byte	18                              @ DW_AT_high_pc
	.byte	6                               @ DW_FORM_data4
	.byte	64                              @ DW_AT_frame_base
	.byte	24                              @ DW_FORM_exprloc
	.ascii	"\227B"                         @ DW_AT_GNU_all_call_sites
	.byte	25                              @ DW_FORM_flag_present
	.byte	3                               @ DW_AT_name
	.byte	14                              @ DW_FORM_strp
	.byte	58                              @ DW_AT_decl_file
	.byte	11                              @ DW_FORM_data1
	.byte	59                              @ DW_AT_decl_line
	.byte	11                              @ DW_FORM_data1
	.byte	39                              @ DW_AT_prototyped
	.byte	25                              @ DW_FORM_flag_present
	.byte	63                              @ DW_AT_external
	.byte	25                              @ DW_FORM_flag_present
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	28                              @ Abbreviation Code
	.byte	5                               @ DW_TAG_formal_parameter
	.byte	0                               @ DW_CHILDREN_no
	.byte	2                               @ DW_AT_location
	.byte	24                              @ DW_FORM_exprloc
	.byte	3                               @ DW_AT_name
	.byte	14                              @ DW_FORM_strp
	.byte	58                              @ DW_AT_decl_file
	.byte	11                              @ DW_FORM_data1
	.byte	59                              @ DW_AT_decl_line
	.byte	11                              @ DW_FORM_data1
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	29                              @ Abbreviation Code
	.byte	46                              @ DW_TAG_subprogram
	.byte	1                               @ DW_CHILDREN_yes
	.byte	3                               @ DW_AT_name
	.byte	14                              @ DW_FORM_strp
	.byte	58                              @ DW_AT_decl_file
	.byte	11                              @ DW_FORM_data1
	.byte	59                              @ DW_AT_decl_line
	.byte	11                              @ DW_FORM_data1
	.byte	39                              @ DW_AT_prototyped
	.byte	25                              @ DW_FORM_flag_present
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	32                              @ DW_AT_inline
	.byte	11                              @ DW_FORM_data1
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	30                              @ Abbreviation Code
	.byte	29                              @ DW_TAG_inlined_subroutine
	.byte	1                               @ DW_CHILDREN_yes
	.byte	49                              @ DW_AT_abstract_origin
	.byte	19                              @ DW_FORM_ref4
	.byte	17                              @ DW_AT_low_pc
	.byte	1                               @ DW_FORM_addr
	.byte	18                              @ DW_AT_high_pc
	.byte	6                               @ DW_FORM_data4
	.byte	88                              @ DW_AT_call_file
	.byte	11                              @ DW_FORM_data1
	.byte	89                              @ DW_AT_call_line
	.byte	11                              @ DW_FORM_data1
	.byte	87                              @ DW_AT_call_column
	.byte	11                              @ DW_FORM_data1
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	31                              @ Abbreviation Code
	.byte	38                              @ DW_TAG_const_type
	.byte	0                               @ DW_CHILDREN_no
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	32                              @ Abbreviation Code
	.byte	19                              @ DW_TAG_structure_type
	.byte	1                               @ DW_CHILDREN_yes
	.byte	11                              @ DW_AT_byte_size
	.byte	11                              @ DW_FORM_data1
	.byte	58                              @ DW_AT_decl_file
	.byte	11                              @ DW_FORM_data1
	.byte	59                              @ DW_AT_decl_line
	.byte	11                              @ DW_FORM_data1
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	33                              @ Abbreviation Code
	.byte	13                              @ DW_TAG_member
	.byte	0                               @ DW_CHILDREN_no
	.byte	3                               @ DW_AT_name
	.byte	14                              @ DW_FORM_strp
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	58                              @ DW_AT_decl_file
	.byte	11                              @ DW_FORM_data1
	.byte	59                              @ DW_AT_decl_line
	.byte	11                              @ DW_FORM_data1
	.byte	56                              @ DW_AT_data_member_location
	.byte	11                              @ DW_FORM_data1
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	0                               @ EOM(3)
	.section	.debug_info,"",%progbits
.Lcu_begin0:
	.long	.Ldebug_info_end0-.Ldebug_info_start0 @ Length of Unit
.Ldebug_info_start0:
	.short	4                               @ DWARF version number
	.long	.debug_abbrev                   @ Offset Into Abbrev. Section
	.byte	4                               @ Address Size (in bytes)
	.byte	1                               @ Abbrev [1] 0xb:0x717 DW_TAG_compile_unit
	.long	.Linfo_string0                  @ DW_AT_producer
	.short	12                              @ DW_AT_language
	.long	.Linfo_string1                  @ DW_AT_name
	.long	.Lline_table_start0             @ DW_AT_stmt_list
	.long	.Linfo_string2                  @ DW_AT_comp_dir
	.long	0                               @ DW_AT_low_pc
	.long	.Ldebug_ranges7                 @ DW_AT_ranges
	.byte	2                               @ Abbrev [2] 0x26:0xd DW_TAG_variable
	.long	51                              @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	120                             @ DW_AT_decl_line
	.byte	5                               @ DW_AT_location
	.byte	3
	.long	.L.str
	.byte	3                               @ Abbrev [3] 0x33:0xc DW_TAG_array_type
	.long	63                              @ DW_AT_type
	.byte	4                               @ Abbrev [4] 0x38:0x6 DW_TAG_subrange_type
	.long	70                              @ DW_AT_type
	.byte	3                               @ DW_AT_count
	.byte	0                               @ End Of Children Mark
	.byte	5                               @ Abbrev [5] 0x3f:0x7 DW_TAG_base_type
	.long	.Linfo_string3                  @ DW_AT_name
	.byte	8                               @ DW_AT_encoding
	.byte	1                               @ DW_AT_byte_size
	.byte	6                               @ Abbrev [6] 0x46:0x7 DW_TAG_base_type
	.long	.Linfo_string4                  @ DW_AT_name
	.byte	8                               @ DW_AT_byte_size
	.byte	7                               @ DW_AT_encoding
	.byte	2                               @ Abbrev [2] 0x4d:0xd DW_TAG_variable
	.long	90                              @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	121                             @ DW_AT_decl_line
	.byte	5                               @ DW_AT_location
	.byte	3
	.long	.L.str.1
	.byte	3                               @ Abbrev [3] 0x5a:0xc DW_TAG_array_type
	.long	63                              @ DW_AT_type
	.byte	4                               @ Abbrev [4] 0x5f:0x6 DW_TAG_subrange_type
	.long	70                              @ DW_AT_type
	.byte	34                              @ DW_AT_count
	.byte	0                               @ End Of Children Mark
	.byte	2                               @ Abbrev [2] 0x66:0xd DW_TAG_variable
	.long	115                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	122                             @ DW_AT_decl_line
	.byte	5                               @ DW_AT_location
	.byte	3
	.long	.L.str.2
	.byte	3                               @ Abbrev [3] 0x73:0xc DW_TAG_array_type
	.long	63                              @ DW_AT_type
	.byte	4                               @ Abbrev [4] 0x78:0x6 DW_TAG_subrange_type
	.long	70                              @ DW_AT_type
	.byte	24                              @ DW_AT_count
	.byte	0                               @ End Of Children Mark
	.byte	2                               @ Abbrev [2] 0x7f:0xd DW_TAG_variable
	.long	140                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	123                             @ DW_AT_decl_line
	.byte	5                               @ DW_AT_location
	.byte	3
	.long	.L.str.3
	.byte	3                               @ Abbrev [3] 0x8c:0xc DW_TAG_array_type
	.long	63                              @ DW_AT_type
	.byte	4                               @ Abbrev [4] 0x91:0x6 DW_TAG_subrange_type
	.long	70                              @ DW_AT_type
	.byte	61                              @ DW_AT_count
	.byte	0                               @ End Of Children Mark
	.byte	2                               @ Abbrev [2] 0x98:0xd DW_TAG_variable
	.long	165                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	124                             @ DW_AT_decl_line
	.byte	5                               @ DW_AT_location
	.byte	3
	.long	.L.str.4
	.byte	3                               @ Abbrev [3] 0xa5:0xc DW_TAG_array_type
	.long	63                              @ DW_AT_type
	.byte	4                               @ Abbrev [4] 0xaa:0x6 DW_TAG_subrange_type
	.long	70                              @ DW_AT_type
	.byte	21                              @ DW_AT_count
	.byte	0                               @ End Of Children Mark
	.byte	2                               @ Abbrev [2] 0xb1:0xd DW_TAG_variable
	.long	190                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	125                             @ DW_AT_decl_line
	.byte	5                               @ DW_AT_location
	.byte	3
	.long	.L.str.5
	.byte	3                               @ Abbrev [3] 0xbe:0xc DW_TAG_array_type
	.long	63                              @ DW_AT_type
	.byte	4                               @ Abbrev [4] 0xc3:0x6 DW_TAG_subrange_type
	.long	70                              @ DW_AT_type
	.byte	41                              @ DW_AT_count
	.byte	0                               @ End Of Children Mark
	.byte	2                               @ Abbrev [2] 0xca:0xd DW_TAG_variable
	.long	215                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	126                             @ DW_AT_decl_line
	.byte	5                               @ DW_AT_location
	.byte	3
	.long	.L.str.6
	.byte	3                               @ Abbrev [3] 0xd7:0xc DW_TAG_array_type
	.long	63                              @ DW_AT_type
	.byte	4                               @ Abbrev [4] 0xdc:0x6 DW_TAG_subrange_type
	.long	70                              @ DW_AT_type
	.byte	14                              @ DW_AT_count
	.byte	0                               @ End Of Children Mark
	.byte	7                               @ Abbrev [7] 0xe3:0x2d DW_TAG_enumeration_type
	.long	272                             @ DW_AT_type
	.byte	4                               @ DW_AT_byte_size
	.byte	2                               @ DW_AT_decl_file
	.byte	49                              @ DW_AT_decl_line
	.byte	8                               @ Abbrev [8] 0xeb:0x6 DW_TAG_enumerator
	.long	.Linfo_string6                  @ DW_AT_name
	.byte	0                               @ DW_AT_const_value
	.byte	8                               @ Abbrev [8] 0xf1:0x6 DW_TAG_enumerator
	.long	.Linfo_string7                  @ DW_AT_name
	.byte	127                             @ DW_AT_const_value
	.byte	8                               @ Abbrev [8] 0xf7:0x6 DW_TAG_enumerator
	.long	.Linfo_string8                  @ DW_AT_name
	.byte	126                             @ DW_AT_const_value
	.byte	8                               @ Abbrev [8] 0xfd:0x6 DW_TAG_enumerator
	.long	.Linfo_string9                  @ DW_AT_name
	.byte	125                             @ DW_AT_const_value
	.byte	8                               @ Abbrev [8] 0x103:0x6 DW_TAG_enumerator
	.long	.Linfo_string10                 @ DW_AT_name
	.byte	124                             @ DW_AT_const_value
	.byte	8                               @ Abbrev [8] 0x109:0x6 DW_TAG_enumerator
	.long	.Linfo_string11                 @ DW_AT_name
	.byte	123                             @ DW_AT_const_value
	.byte	0                               @ End Of Children Mark
	.byte	5                               @ Abbrev [5] 0x110:0x7 DW_TAG_base_type
	.long	.Linfo_string5                  @ DW_AT_name
	.byte	5                               @ DW_AT_encoding
	.byte	4                               @ DW_AT_byte_size
	.byte	9                               @ Abbrev [9] 0x117:0xb DW_TAG_typedef
	.long	290                             @ DW_AT_type
	.long	.Linfo_string13                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	43                              @ DW_AT_decl_line
	.byte	5                               @ Abbrev [5] 0x122:0x7 DW_TAG_base_type
	.long	.Linfo_string12                 @ DW_AT_name
	.byte	7                               @ DW_AT_encoding
	.byte	4                               @ DW_AT_byte_size
	.byte	10                              @ Abbrev [10] 0x129:0x1 DW_TAG_pointer_type
	.byte	5                               @ Abbrev [5] 0x12a:0x7 DW_TAG_base_type
	.long	.Linfo_string14                 @ DW_AT_name
	.byte	4                               @ DW_AT_encoding
	.byte	8                               @ DW_AT_byte_size
	.byte	5                               @ Abbrev [5] 0x131:0x7 DW_TAG_base_type
	.long	.Linfo_string15                 @ DW_AT_name
	.byte	4                               @ DW_AT_encoding
	.byte	4                               @ DW_AT_byte_size
	.byte	11                              @ Abbrev [11] 0x138:0x43 DW_TAG_subprogram
	.long	.Lfunc_begin0                   @ DW_AT_low_pc
	.long	.Lfunc_end0-.Lfunc_begin0       @ DW_AT_high_pc
	.byte	1                               @ DW_AT_frame_base
	.byte	87
                                        @ DW_AT_GNU_all_call_sites
	.long	.Linfo_string30                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	4                               @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.long	297                             @ DW_AT_type
                                        @ DW_AT_external
	.byte	12                              @ Abbrev [12] 0x14d:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc0                    @ DW_AT_location
	.long	.Linfo_string17                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	4                               @ DW_AT_decl_line
	.long	1744                            @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x15c:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc1                    @ DW_AT_location
	.long	.Linfo_string43                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	4                               @ DW_AT_decl_line
	.long	279                             @ DW_AT_type
	.byte	13                              @ Abbrev [13] 0x16b:0xf DW_TAG_variable
	.long	.Ldebug_loc2                    @ DW_AT_location
	.long	.Linfo_string44                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	6                               @ DW_AT_decl_line
	.long	279                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	14                              @ Abbrev [14] 0x17b:0x79 DW_TAG_subprogram
	.long	.Lfunc_begin1                   @ DW_AT_low_pc
	.long	.Lfunc_end1-.Lfunc_begin1       @ DW_AT_high_pc
	.byte	1                               @ DW_AT_frame_base
	.byte	87
                                        @ DW_AT_GNU_all_call_sites
	.long	500                             @ DW_AT_abstract_origin
	.byte	15                              @ Abbrev [15] 0x18a:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc3                    @ DW_AT_location
	.long	512                             @ DW_AT_abstract_origin
	.byte	15                              @ Abbrev [15] 0x193:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc4                    @ DW_AT_location
	.long	523                             @ DW_AT_abstract_origin
	.byte	15                              @ Abbrev [15] 0x19c:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc5                    @ DW_AT_location
	.long	534                             @ DW_AT_abstract_origin
	.byte	16                              @ Abbrev [16] 0x1a5:0x9 DW_TAG_variable
	.long	.Ldebug_loc6                    @ DW_AT_location
	.long	545                             @ DW_AT_abstract_origin
	.byte	16                              @ Abbrev [16] 0x1ae:0x9 DW_TAG_variable
	.long	.Ldebug_loc7                    @ DW_AT_location
	.long	556                             @ DW_AT_abstract_origin
	.byte	17                              @ Abbrev [17] 0x1b7:0x3c DW_TAG_lexical_block
	.long	.Ldebug_ranges0                 @ DW_AT_ranges
	.long	567                             @ DW_AT_abstract_origin
	.byte	16                              @ Abbrev [16] 0x1c0:0x9 DW_TAG_variable
	.long	.Ldebug_loc8                    @ DW_AT_location
	.long	568                             @ DW_AT_abstract_origin
	.byte	16                              @ Abbrev [16] 0x1c9:0x9 DW_TAG_variable
	.long	.Ldebug_loc9                    @ DW_AT_location
	.long	579                             @ DW_AT_abstract_origin
	.byte	16                              @ Abbrev [16] 0x1d2:0x9 DW_TAG_variable
	.long	.Ldebug_loc10                   @ DW_AT_location
	.long	590                             @ DW_AT_abstract_origin
	.byte	18                              @ Abbrev [18] 0x1db:0x17 DW_TAG_lexical_block
	.long	.Ltmp72                         @ DW_AT_low_pc
	.long	.Ltmp74-.Ltmp72                 @ DW_AT_high_pc
	.long	601                             @ DW_AT_abstract_origin
	.byte	19                              @ Abbrev [19] 0x1e8:0x9 DW_TAG_variable
	.byte	3                               @ DW_AT_location
	.byte	144
	.ascii	"\201\002"
	.long	602                             @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	20                              @ Abbrev [20] 0x1f4:0x74 DW_TAG_subprogram
	.long	.Linfo_string16                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	14                              @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.long	298                             @ DW_AT_type
                                        @ DW_AT_external
	.byte	1                               @ DW_AT_inline
	.byte	21                              @ Abbrev [21] 0x200:0xb DW_TAG_formal_parameter
	.long	.Linfo_string17                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	14                              @ DW_AT_decl_line
	.long	616                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0x20b:0xb DW_TAG_formal_parameter
	.long	.Linfo_string18                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	14                              @ DW_AT_decl_line
	.long	272                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0x216:0xb DW_TAG_formal_parameter
	.long	.Linfo_string19                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	14                              @ DW_AT_decl_line
	.long	272                             @ DW_AT_type
	.byte	22                              @ Abbrev [22] 0x221:0xb DW_TAG_variable
	.long	.Linfo_string20                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	16                              @ DW_AT_decl_line
	.long	272                             @ DW_AT_type
	.byte	22                              @ Abbrev [22] 0x22c:0xb DW_TAG_variable
	.long	.Linfo_string21                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	16                              @ DW_AT_decl_line
	.long	272                             @ DW_AT_type
	.byte	23                              @ Abbrev [23] 0x237:0x30 DW_TAG_lexical_block
	.byte	22                              @ Abbrev [22] 0x238:0xb DW_TAG_variable
	.long	.Linfo_string22                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	19                              @ DW_AT_decl_line
	.long	272                             @ DW_AT_type
	.byte	22                              @ Abbrev [22] 0x243:0xb DW_TAG_variable
	.long	.Linfo_string23                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	19                              @ DW_AT_decl_line
	.long	272                             @ DW_AT_type
	.byte	22                              @ Abbrev [22] 0x24e:0xb DW_TAG_variable
	.long	.Linfo_string24                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	18                              @ DW_AT_decl_line
	.long	298                             @ DW_AT_type
	.byte	23                              @ Abbrev [23] 0x259:0xd DW_TAG_lexical_block
	.byte	22                              @ Abbrev [22] 0x25a:0xb DW_TAG_variable
	.long	.Linfo_string25                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	23                              @ DW_AT_decl_line
	.long	298                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	24                              @ Abbrev [24] 0x268:0x5 DW_TAG_pointer_type
	.long	298                             @ DW_AT_type
	.byte	11                              @ Abbrev [11] 0x26d:0x153 DW_TAG_subprogram
	.long	.Lfunc_begin2                   @ DW_AT_low_pc
	.long	.Lfunc_end2-.Lfunc_begin2       @ DW_AT_high_pc
	.byte	1                               @ DW_AT_frame_base
	.byte	87
                                        @ DW_AT_GNU_all_call_sites
	.long	.Linfo_string31                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	31                              @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.long	298                             @ DW_AT_type
                                        @ DW_AT_external
	.byte	12                              @ Abbrev [12] 0x282:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc11                   @ DW_AT_location
	.long	.Linfo_string17                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	31                              @ DW_AT_decl_line
	.long	616                             @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x291:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc12                   @ DW_AT_location
	.long	.Linfo_string18                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	31                              @ DW_AT_decl_line
	.long	272                             @ DW_AT_type
	.byte	13                              @ Abbrev [13] 0x2a0:0xf DW_TAG_variable
	.long	.Ldebug_loc13                   @ DW_AT_location
	.long	.Linfo_string23                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	33                              @ DW_AT_decl_line
	.long	272                             @ DW_AT_type
	.byte	13                              @ Abbrev [13] 0x2af:0xf DW_TAG_variable
	.long	.Ldebug_loc14                   @ DW_AT_location
	.long	.Linfo_string45                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	33                              @ DW_AT_decl_line
	.long	272                             @ DW_AT_type
	.byte	13                              @ Abbrev [13] 0x2be:0xf DW_TAG_variable
	.long	.Ldebug_loc30                   @ DW_AT_location
	.long	.Linfo_string46                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	34                              @ DW_AT_decl_line
	.long	298                             @ DW_AT_type
	.byte	13                              @ Abbrev [13] 0x2cd:0xf DW_TAG_variable
	.long	.Ldebug_loc31                   @ DW_AT_location
	.long	.Linfo_string47                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	34                              @ DW_AT_decl_line
	.long	298                             @ DW_AT_type
	.byte	25                              @ Abbrev [25] 0x2dc:0x6d DW_TAG_inlined_subroutine
	.long	500                             @ DW_AT_abstract_origin
	.long	.Ldebug_ranges1                 @ DW_AT_ranges
	.byte	1                               @ DW_AT_call_file
	.byte	38                              @ DW_AT_call_line
	.byte	23                              @ DW_AT_call_column
	.byte	15                              @ Abbrev [15] 0x2e8:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc23                   @ DW_AT_location
	.long	512                             @ DW_AT_abstract_origin
	.byte	15                              @ Abbrev [15] 0x2f1:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc24                   @ DW_AT_location
	.long	534                             @ DW_AT_abstract_origin
	.byte	16                              @ Abbrev [16] 0x2fa:0x9 DW_TAG_variable
	.long	.Ldebug_loc25                   @ DW_AT_location
	.long	545                             @ DW_AT_abstract_origin
	.byte	16                              @ Abbrev [16] 0x303:0x9 DW_TAG_variable
	.long	.Ldebug_loc26                   @ DW_AT_location
	.long	556                             @ DW_AT_abstract_origin
	.byte	17                              @ Abbrev [17] 0x30c:0x3c DW_TAG_lexical_block
	.long	.Ldebug_ranges2                 @ DW_AT_ranges
	.long	567                             @ DW_AT_abstract_origin
	.byte	16                              @ Abbrev [16] 0x315:0x9 DW_TAG_variable
	.long	.Ldebug_loc27                   @ DW_AT_location
	.long	568                             @ DW_AT_abstract_origin
	.byte	16                              @ Abbrev [16] 0x31e:0x9 DW_TAG_variable
	.long	.Ldebug_loc28                   @ DW_AT_location
	.long	579                             @ DW_AT_abstract_origin
	.byte	16                              @ Abbrev [16] 0x327:0x9 DW_TAG_variable
	.long	.Ldebug_loc29                   @ DW_AT_location
	.long	590                             @ DW_AT_abstract_origin
	.byte	18                              @ Abbrev [18] 0x330:0x17 DW_TAG_lexical_block
	.long	.Ltmp206                        @ DW_AT_low_pc
	.long	.Ltmp208-.Ltmp206               @ DW_AT_high_pc
	.long	601                             @ DW_AT_abstract_origin
	.byte	19                              @ Abbrev [19] 0x33d:0x9 DW_TAG_variable
	.byte	3                               @ DW_AT_location
	.byte	144
	.ascii	"\201\002"
	.long	602                             @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	25                              @ Abbrev [25] 0x349:0x76 DW_TAG_inlined_subroutine
	.long	500                             @ DW_AT_abstract_origin
	.long	.Ldebug_ranges3                 @ DW_AT_ranges
	.byte	1                               @ DW_AT_call_file
	.byte	39                              @ DW_AT_call_line
	.byte	10                              @ DW_AT_call_column
	.byte	15                              @ Abbrev [15] 0x355:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc16                   @ DW_AT_location
	.long	512                             @ DW_AT_abstract_origin
	.byte	15                              @ Abbrev [15] 0x35e:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc17                   @ DW_AT_location
	.long	523                             @ DW_AT_abstract_origin
	.byte	15                              @ Abbrev [15] 0x367:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc15                   @ DW_AT_location
	.long	534                             @ DW_AT_abstract_origin
	.byte	16                              @ Abbrev [16] 0x370:0x9 DW_TAG_variable
	.long	.Ldebug_loc18                   @ DW_AT_location
	.long	545                             @ DW_AT_abstract_origin
	.byte	16                              @ Abbrev [16] 0x379:0x9 DW_TAG_variable
	.long	.Ldebug_loc19                   @ DW_AT_location
	.long	556                             @ DW_AT_abstract_origin
	.byte	17                              @ Abbrev [17] 0x382:0x3c DW_TAG_lexical_block
	.long	.Ldebug_ranges4                 @ DW_AT_ranges
	.long	567                             @ DW_AT_abstract_origin
	.byte	16                              @ Abbrev [16] 0x38b:0x9 DW_TAG_variable
	.long	.Ldebug_loc20                   @ DW_AT_location
	.long	568                             @ DW_AT_abstract_origin
	.byte	16                              @ Abbrev [16] 0x394:0x9 DW_TAG_variable
	.long	.Ldebug_loc21                   @ DW_AT_location
	.long	579                             @ DW_AT_abstract_origin
	.byte	16                              @ Abbrev [16] 0x39d:0x9 DW_TAG_variable
	.long	.Ldebug_loc22                   @ DW_AT_location
	.long	590                             @ DW_AT_abstract_origin
	.byte	18                              @ Abbrev [18] 0x3a6:0x17 DW_TAG_lexical_block
	.long	.Ltmp153                        @ DW_AT_low_pc
	.long	.Ltmp155-.Ltmp153               @ DW_AT_high_pc
	.long	601                             @ DW_AT_abstract_origin
	.byte	19                              @ Abbrev [19] 0x3b3:0x9 DW_TAG_variable
	.byte	3                               @ DW_AT_location
	.byte	144
	.ascii	"\201\002"
	.long	602                             @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	14                              @ Abbrev [14] 0x3c0:0x2b DW_TAG_subprogram
	.long	.Lfunc_begin3                   @ DW_AT_low_pc
	.long	.Lfunc_end3-.Lfunc_begin3       @ DW_AT_high_pc
	.byte	1                               @ DW_AT_frame_base
	.byte	87
                                        @ DW_AT_GNU_all_call_sites
	.long	1003                            @ DW_AT_abstract_origin
	.byte	15                              @ Abbrev [15] 0x3cf:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc32                   @ DW_AT_location
	.long	1015                            @ DW_AT_abstract_origin
	.byte	15                              @ Abbrev [15] 0x3d8:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc33                   @ DW_AT_location
	.long	1026                            @ DW_AT_abstract_origin
	.byte	16                              @ Abbrev [16] 0x3e1:0x9 DW_TAG_variable
	.long	.Ldebug_loc34                   @ DW_AT_location
	.long	1037                            @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	20                              @ Abbrev [20] 0x3eb:0x2e DW_TAG_subprogram
	.long	.Linfo_string26                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	45                              @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.long	298                             @ DW_AT_type
                                        @ DW_AT_external
	.byte	1                               @ DW_AT_inline
	.byte	21                              @ Abbrev [21] 0x3f7:0xb DW_TAG_formal_parameter
	.long	.Linfo_string17                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	45                              @ DW_AT_decl_line
	.long	298                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0x402:0xb DW_TAG_formal_parameter
	.long	.Linfo_string27                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	45                              @ DW_AT_decl_line
	.long	298                             @ DW_AT_type
	.byte	22                              @ Abbrev [22] 0x40d:0xb DW_TAG_variable
	.long	.Linfo_string20                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	47                              @ DW_AT_decl_line
	.long	298                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	11                              @ Abbrev [11] 0x419:0x61 DW_TAG_subprogram
	.long	.Lfunc_begin4                   @ DW_AT_low_pc
	.long	.Lfunc_end4-.Lfunc_begin4       @ DW_AT_high_pc
	.byte	1                               @ DW_AT_frame_base
	.byte	87
                                        @ DW_AT_GNU_all_call_sites
	.long	.Linfo_string32                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	57                              @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.long	298                             @ DW_AT_type
                                        @ DW_AT_external
	.byte	12                              @ Abbrev [12] 0x42e:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc35                   @ DW_AT_location
	.long	.Linfo_string48                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	57                              @ DW_AT_decl_line
	.long	298                             @ DW_AT_type
	.byte	13                              @ Abbrev [13] 0x43d:0xf DW_TAG_variable
	.long	.Ldebug_loc38                   @ DW_AT_location
	.long	.Linfo_string49                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	59                              @ DW_AT_decl_line
	.long	298                             @ DW_AT_type
	.byte	25                              @ Abbrev [25] 0x44c:0x2d DW_TAG_inlined_subroutine
	.long	1003                            @ DW_AT_abstract_origin
	.long	.Ldebug_ranges5                 @ DW_AT_ranges
	.byte	1                               @ DW_AT_call_file
	.byte	61                              @ DW_AT_call_line
	.byte	13                              @ DW_AT_call_column
	.byte	15                              @ Abbrev [15] 0x458:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc36                   @ DW_AT_location
	.long	1015                            @ DW_AT_abstract_origin
	.byte	26                              @ Abbrev [26] 0x461:0xe DW_TAG_formal_parameter
	.ascii	"\230\332\220\242\265\277\310\214@" @ DW_AT_const_value
	.long	1026                            @ DW_AT_abstract_origin
	.byte	16                              @ Abbrev [16] 0x46f:0x9 DW_TAG_variable
	.long	.Ldebug_loc37                   @ DW_AT_location
	.long	1037                            @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	11                              @ Abbrev [11] 0x47a:0xca DW_TAG_subprogram
	.long	.Lfunc_begin5                   @ DW_AT_low_pc
	.long	.Lfunc_end5-.Lfunc_begin5       @ DW_AT_high_pc
	.byte	1                               @ DW_AT_frame_base
	.byte	87
                                        @ DW_AT_GNU_all_call_sites
	.long	.Linfo_string33                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	67                              @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.long	272                             @ DW_AT_type
                                        @ DW_AT_external
	.byte	12                              @ Abbrev [12] 0x48f:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc39                   @ DW_AT_location
	.long	.Linfo_string46                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	67                              @ DW_AT_decl_line
	.long	298                             @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x49e:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc40                   @ DW_AT_location
	.long	.Linfo_string47                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	67                              @ DW_AT_decl_line
	.long	298                             @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x4ad:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc41                   @ DW_AT_location
	.long	.Linfo_string45                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	67                              @ DW_AT_decl_line
	.long	298                             @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x4bc:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc42                   @ DW_AT_location
	.long	.Linfo_string50                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	67                              @ DW_AT_decl_line
	.long	298                             @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x4cb:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc43                   @ DW_AT_location
	.long	.Linfo_string51                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	67                              @ DW_AT_decl_line
	.long	616                             @ DW_AT_type
	.byte	13                              @ Abbrev [13] 0x4da:0xf DW_TAG_variable
	.long	.Ldebug_loc44                   @ DW_AT_location
	.long	.Linfo_string52                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	69                              @ DW_AT_decl_line
	.long	298                             @ DW_AT_type
	.byte	13                              @ Abbrev [13] 0x4e9:0xf DW_TAG_variable
	.long	.Ldebug_loc45                   @ DW_AT_location
	.long	.Linfo_string53                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	69                              @ DW_AT_decl_line
	.long	298                             @ DW_AT_type
	.byte	13                              @ Abbrev [13] 0x4f8:0xf DW_TAG_variable
	.long	.Ldebug_loc46                   @ DW_AT_location
	.long	.Linfo_string54                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	69                              @ DW_AT_decl_line
	.long	298                             @ DW_AT_type
	.byte	13                              @ Abbrev [13] 0x507:0xf DW_TAG_variable
	.long	.Ldebug_loc47                   @ DW_AT_location
	.long	.Linfo_string18                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	70                              @ DW_AT_decl_line
	.long	272                             @ DW_AT_type
	.byte	13                              @ Abbrev [13] 0x516:0xf DW_TAG_variable
	.long	.Ldebug_loc48                   @ DW_AT_location
	.long	.Linfo_string55                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	69                              @ DW_AT_decl_line
	.long	298                             @ DW_AT_type
	.byte	13                              @ Abbrev [13] 0x525:0xf DW_TAG_variable
	.long	.Ldebug_loc49                   @ DW_AT_location
	.long	.Linfo_string56                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	69                              @ DW_AT_decl_line
	.long	298                             @ DW_AT_type
	.byte	13                              @ Abbrev [13] 0x534:0xf DW_TAG_variable
	.long	.Ldebug_loc50                   @ DW_AT_location
	.long	.Linfo_string23                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	70                              @ DW_AT_decl_line
	.long	272                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	27                              @ Abbrev [27] 0x544:0x6a DW_TAG_subprogram
	.long	.Lfunc_begin6                   @ DW_AT_low_pc
	.long	.Lfunc_end6-.Lfunc_begin6       @ DW_AT_high_pc
	.byte	1                               @ DW_AT_frame_base
	.byte	87
                                        @ DW_AT_GNU_all_call_sites
	.long	.Linfo_string34                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	83                              @ DW_AT_decl_line
                                        @ DW_AT_prototyped
                                        @ DW_AT_external
	.byte	12                              @ Abbrev [12] 0x555:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc51                   @ DW_AT_location
	.long	.Linfo_string17                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	83                              @ DW_AT_decl_line
	.long	298                             @ DW_AT_type
	.byte	28                              @ Abbrev [28] 0x564:0xf DW_TAG_formal_parameter
	.byte	3                               @ DW_AT_location
	.byte	144
	.ascii	"\201\002"
	.long	.Linfo_string27                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	83                              @ DW_AT_decl_line
	.long	298                             @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x573:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc52                   @ DW_AT_location
	.long	.Linfo_string18                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	83                              @ DW_AT_decl_line
	.long	272                             @ DW_AT_type
	.byte	28                              @ Abbrev [28] 0x582:0xd DW_TAG_formal_parameter
	.byte	1                               @ DW_AT_location
	.byte	81
	.long	.Linfo_string51                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	83                              @ DW_AT_decl_line
	.long	616                             @ DW_AT_type
	.byte	13                              @ Abbrev [13] 0x58f:0xf DW_TAG_variable
	.long	.Ldebug_loc53                   @ DW_AT_location
	.long	.Linfo_string54                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	86                              @ DW_AT_decl_line
	.long	298                             @ DW_AT_type
	.byte	13                              @ Abbrev [13] 0x59e:0xf DW_TAG_variable
	.long	.Ldebug_loc54                   @ DW_AT_location
	.long	.Linfo_string23                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	85                              @ DW_AT_decl_line
	.long	272                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	29                              @ Abbrev [29] 0x5ae:0x23 DW_TAG_subprogram
	.long	.Linfo_string28                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	93                              @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.long	298                             @ DW_AT_type
	.byte	1                               @ DW_AT_inline
	.byte	21                              @ Abbrev [21] 0x5ba:0xb DW_TAG_formal_parameter
	.long	.Linfo_string19                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	93                              @ DW_AT_decl_line
	.long	272                             @ DW_AT_type
	.byte	22                              @ Abbrev [22] 0x5c5:0xb DW_TAG_variable
	.long	.Linfo_string29                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	95                              @ DW_AT_decl_line
	.long	298                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	11                              @ Abbrev [11] 0x5d1:0xd0 DW_TAG_subprogram
	.long	.Lfunc_begin7                   @ DW_AT_low_pc
	.long	.Lfunc_end7-.Lfunc_begin7       @ DW_AT_high_pc
	.byte	1                               @ DW_AT_frame_base
	.byte	87
                                        @ DW_AT_GNU_all_call_sites
	.long	.Linfo_string35                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	100                             @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.long	298                             @ DW_AT_type
                                        @ DW_AT_external
	.byte	12                              @ Abbrev [12] 0x5e6:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc55                   @ DW_AT_location
	.long	.Linfo_string57                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	100                             @ DW_AT_decl_line
	.long	305                             @ DW_AT_type
	.byte	13                              @ Abbrev [13] 0x5f5:0xf DW_TAG_variable
	.long	.Ldebug_loc56                   @ DW_AT_location
	.long	.Linfo_string24                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	102                             @ DW_AT_decl_line
	.long	298                             @ DW_AT_type
	.byte	13                              @ Abbrev [13] 0x604:0xf DW_TAG_variable
	.long	.Ldebug_loc57                   @ DW_AT_location
	.long	.Linfo_string58                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	102                             @ DW_AT_decl_line
	.long	298                             @ DW_AT_type
	.byte	13                              @ Abbrev [13] 0x613:0xf DW_TAG_variable
	.long	.Ldebug_loc58                   @ DW_AT_location
	.long	.Linfo_string59                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	103                             @ DW_AT_decl_line
	.long	272                             @ DW_AT_type
	.byte	13                              @ Abbrev [13] 0x622:0xf DW_TAG_variable
	.long	.Ldebug_loc59                   @ DW_AT_location
	.long	.Linfo_string29                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	103                             @ DW_AT_decl_line
	.long	272                             @ DW_AT_type
	.byte	13                              @ Abbrev [13] 0x631:0xf DW_TAG_variable
	.long	.Ldebug_loc60                   @ DW_AT_location
	.long	.Linfo_string60                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	103                             @ DW_AT_decl_line
	.long	272                             @ DW_AT_type
	.byte	13                              @ Abbrev [13] 0x640:0xf DW_TAG_variable
	.long	.Ldebug_loc64                   @ DW_AT_location
	.long	.Linfo_string61                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	102                             @ DW_AT_decl_line
	.long	298                             @ DW_AT_type
	.byte	13                              @ Abbrev [13] 0x64f:0xf DW_TAG_variable
	.long	.Ldebug_loc65                   @ DW_AT_location
	.long	.Linfo_string62                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	102                             @ DW_AT_decl_line
	.long	298                             @ DW_AT_type
	.byte	25                              @ Abbrev [25] 0x65e:0x1f DW_TAG_inlined_subroutine
	.long	1454                            @ DW_AT_abstract_origin
	.long	.Ldebug_ranges6                 @ DW_AT_ranges
	.byte	1                               @ DW_AT_call_file
	.byte	110                             @ DW_AT_call_line
	.byte	28                              @ DW_AT_call_column
	.byte	15                              @ Abbrev [15] 0x66a:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc62                   @ DW_AT_location
	.long	1466                            @ DW_AT_abstract_origin
	.byte	16                              @ Abbrev [16] 0x673:0x9 DW_TAG_variable
	.long	.Ldebug_loc61                   @ DW_AT_location
	.long	1477                            @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	30                              @ Abbrev [30] 0x67d:0x23 DW_TAG_inlined_subroutine
	.long	1454                            @ DW_AT_abstract_origin
	.long	.Ltmp383                        @ DW_AT_low_pc
	.long	.Ltmp393-.Ltmp383               @ DW_AT_high_pc
	.byte	1                               @ DW_AT_call_file
	.byte	111                             @ DW_AT_call_line
	.byte	28                              @ DW_AT_call_column
	.byte	15                              @ Abbrev [15] 0x68d:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc63                   @ DW_AT_location
	.long	1466                            @ DW_AT_abstract_origin
	.byte	19                              @ Abbrev [19] 0x696:0x9 DW_TAG_variable
	.byte	3                               @ DW_AT_location
	.byte	144
	.ascii	"\200\002"
	.long	1477                            @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	11                              @ Abbrev [11] 0x6a1:0x25 DW_TAG_subprogram
	.long	.Lfunc_begin8                   @ DW_AT_low_pc
	.long	.Lfunc_end8-.Lfunc_begin8       @ DW_AT_high_pc
	.byte	1                               @ DW_AT_frame_base
	.byte	87
                                        @ DW_AT_GNU_all_call_sites
	.long	.Linfo_string36                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	117                             @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.long	1734                            @ DW_AT_type
                                        @ DW_AT_external
	.byte	12                              @ Abbrev [12] 0x6b6:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc66                   @ DW_AT_location
	.long	.Linfo_string63                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	117                             @ DW_AT_decl_line
	.long	272                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	24                              @ Abbrev [24] 0x6c6:0x5 DW_TAG_pointer_type
	.long	1739                            @ DW_AT_type
	.byte	31                              @ Abbrev [31] 0x6cb:0x5 DW_TAG_const_type
	.long	63                              @ DW_AT_type
	.byte	24                              @ Abbrev [24] 0x6d0:0x5 DW_TAG_pointer_type
	.long	1749                            @ DW_AT_type
	.byte	9                               @ Abbrev [9] 0x6d5:0xb DW_TAG_typedef
	.long	1760                            @ DW_AT_type
	.long	.Linfo_string42                 @ DW_AT_name
	.byte	4                               @ DW_AT_decl_file
	.byte	33                              @ DW_AT_decl_line
	.byte	32                              @ Abbrev [32] 0x6e0:0x35 DW_TAG_structure_type
	.byte	16                              @ DW_AT_byte_size
	.byte	4                               @ DW_AT_decl_file
	.byte	29                              @ DW_AT_decl_line
	.byte	33                              @ Abbrev [33] 0x6e4:0xc DW_TAG_member
	.long	.Linfo_string37                 @ DW_AT_name
	.long	1813                            @ DW_AT_type
	.byte	4                               @ DW_AT_decl_file
	.byte	30                              @ DW_AT_decl_line
	.byte	0                               @ DW_AT_data_member_location
	.byte	33                              @ Abbrev [33] 0x6f0:0xc DW_TAG_member
	.long	.Linfo_string39                 @ DW_AT_name
	.long	279                             @ DW_AT_type
	.byte	4                               @ DW_AT_decl_file
	.byte	31                              @ DW_AT_decl_line
	.byte	4                               @ DW_AT_data_member_location
	.byte	33                              @ Abbrev [33] 0x6fc:0xc DW_TAG_member
	.long	.Linfo_string40                 @ DW_AT_name
	.long	279                             @ DW_AT_type
	.byte	4                               @ DW_AT_decl_file
	.byte	31                              @ DW_AT_decl_line
	.byte	8                               @ DW_AT_data_member_location
	.byte	33                              @ Abbrev [33] 0x708:0xc DW_TAG_member
	.long	.Linfo_string41                 @ DW_AT_name
	.long	272                             @ DW_AT_type
	.byte	4                               @ DW_AT_decl_file
	.byte	32                              @ DW_AT_decl_line
	.byte	12                              @ DW_AT_data_member_location
	.byte	0                               @ End Of Children Mark
	.byte	24                              @ Abbrev [24] 0x715:0x5 DW_TAG_pointer_type
	.long	1818                            @ DW_AT_type
	.byte	5                               @ Abbrev [5] 0x71a:0x7 DW_TAG_base_type
	.long	.Linfo_string38                 @ DW_AT_name
	.byte	8                               @ DW_AT_encoding
	.byte	1                               @ DW_AT_byte_size
	.byte	0                               @ End Of Children Mark
.Ldebug_info_end0:
	.section	.debug_ranges,"",%progbits
.Ldebug_ranges0:
	.long	.Ltmp22
	.long	.Ltmp24
	.long	.Ltmp25
	.long	.Ltmp74
	.long	0
	.long	0
.Ldebug_ranges1:
	.long	.Ltmp155
	.long	.Ltmp208
	.long	.Ltmp242
	.long	.Ltmp244
	.long	0
	.long	0
.Ldebug_ranges2:
	.long	.Ltmp160
	.long	.Ltmp162
	.long	.Ltmp163
	.long	.Ltmp208
	.long	0
	.long	0
.Ldebug_ranges3:
	.long	.Ltmp103
	.long	.Ltmp155
	.long	.Ltmp208
	.long	.Ltmp209
	.long	.Ltmp210
	.long	.Ltmp211
	.long	0
	.long	0
.Ldebug_ranges4:
	.long	.Ltmp105
	.long	.Ltmp108
	.long	.Ltmp109
	.long	.Ltmp155
	.long	0
	.long	0
.Ldebug_ranges5:
	.long	.Ltmp263
	.long	.Ltmp267
	.long	.Ltmp268
	.long	.Ltmp269
	.long	0
	.long	0
.Ldebug_ranges6:
	.long	.Ltmp374
	.long	.Ltmp375
	.long	.Ltmp376
	.long	.Ltmp380
	.long	.Ltmp396
	.long	.Ltmp407
	.long	0
	.long	0
.Ldebug_ranges7:
	.long	.Lfunc_begin0
	.long	.Lfunc_end0
	.long	.Lfunc_begin1
	.long	.Lfunc_end1
	.long	.Lfunc_begin2
	.long	.Lfunc_end2
	.long	.Lfunc_begin3
	.long	.Lfunc_end3
	.long	.Lfunc_begin4
	.long	.Lfunc_end4
	.long	.Lfunc_begin5
	.long	.Lfunc_end5
	.long	.Lfunc_begin6
	.long	.Lfunc_end6
	.long	.Lfunc_begin7
	.long	.Lfunc_end7
	.long	.Lfunc_begin8
	.long	.Lfunc_end8
	.long	0
	.long	0
	.section	.debug_str,"MS",%progbits,1
.Linfo_string0:
	.asciz	"clang version 22.1.8"          @ string offset=0
.Linfo_string1:
	.asciz	"D:\\1\\work\\dev\\fibroscan\\cwmwfe\\rf_modulus\\c\\core/te_util.c" @ string offset=21
.Linfo_string2:
	.asciz	"D:/1/work/dev/fibroscan/cwmwfe/rf_modulus/c/stm32" @ string offset=80
.Linfo_string3:
	.asciz	"char"                          @ string offset=130
.Linfo_string4:
	.asciz	"__ARRAY_SIZE_TYPE__"           @ string offset=135
.Linfo_string5:
	.asciz	"int"                           @ string offset=155
.Linfo_string6:
	.asciz	"TE_OK"                         @ string offset=159
.Linfo_string7:
	.asciz	"TE_ERR_ARG"                    @ string offset=165
.Linfo_string8:
	.asciz	"TE_ERR_MEM"                    @ string offset=176
.Linfo_string9:
	.asciz	"TE_ERR_GRID"                   @ string offset=187
.Linfo_string10:
	.asciz	"TE_ERR_STATE"                  @ string offset=199
.Linfo_string11:
	.asciz	"TE_ERR_BANK"                   @ string offset=212
.Linfo_string12:
	.asciz	"unsigned int"                  @ string offset=224
.Linfo_string13:
	.asciz	"size_t"                        @ string offset=237
.Linfo_string14:
	.asciz	"double"                        @ string offset=244
.Linfo_string15:
	.asciz	"float"                         @ string offset=251
.Linfo_string16:
	.asciz	"te_kth"                        @ string offset=257
.Linfo_string17:
	.asciz	"a"                             @ string offset=264
.Linfo_string18:
	.asciz	"n"                             @ string offset=266
.Linfo_string19:
	.asciz	"k"                             @ string offset=268
.Linfo_string20:
	.asciz	"m"                             @ string offset=270
.Linfo_string21:
	.asciz	"l"                             @ string offset=272
.Linfo_string22:
	.asciz	"j"                             @ string offset=274
.Linfo_string23:
	.asciz	"i"                             @ string offset=276
.Linfo_string24:
	.asciz	"x"                             @ string offset=278
.Linfo_string25:
	.asciz	"w"                             @ string offset=280
.Linfo_string26:
	.asciz	"te_np_mod"                     @ string offset=282
.Linfo_string27:
	.asciz	"b"                             @ string offset=292
.Linfo_string28:
	.asciz	"te_pow10i"                     @ string offset=294
.Linfo_string29:
	.asciz	"p"                             @ string offset=304
.Linfo_string30:
	.asciz	"te_take"                       @ string offset=306
.Linfo_string31:
	.asciz	"te_median"                     @ string offset=314
.Linfo_string32:
	.asciz	"te_unwrap_corr"                @ string offset=324
.Linfo_string33:
	.asciz	"te_support_centers"            @ string offset=339
.Linfo_string34:
	.asciz	"te_linspace"                   @ string offset=358
.Linfo_string35:
	.asciz	"te_f32_decimal"                @ string offset=370
.Linfo_string36:
	.asciz	"te_strerror"                   @ string offset=385
.Linfo_string37:
	.asciz	"base"                          @ string offset=397
.Linfo_string38:
	.asciz	"unsigned char"                 @ string offset=402
.Linfo_string39:
	.asciz	"cap"                           @ string offset=416
.Linfo_string40:
	.asciz	"off"                           @ string offset=420
.Linfo_string41:
	.asciz	"fail"                          @ string offset=424
.Linfo_string42:
	.asciz	"te_arena_t"                    @ string offset=429
.Linfo_string43:
	.asciz	"bytes"                         @ string offset=440
.Linfo_string44:
	.asciz	"o"                             @ string offset=446
.Linfo_string45:
	.asciz	"h"                             @ string offset=448
.Linfo_string46:
	.asciz	"lo"                            @ string offset=450
.Linfo_string47:
	.asciz	"hi"                            @ string offset=453
.Linfo_string48:
	.asciz	"dd"                            @ string offset=456
.Linfo_string49:
	.asciz	"ddmod"                         @ string offset=459
.Linfo_string50:
	.asciz	"step_frac"                     @ string offset=465
.Linfo_string51:
	.asciz	"out"                           @ string offset=475
.Linfo_string52:
	.asciz	"first"                         @ string offset=479
.Linfo_string53:
	.asciz	"last"                          @ string offset=485
.Linfo_string54:
	.asciz	"step"                          @ string offset=490
.Linfo_string55:
	.asciz	"cl"                            @ string offset=495
.Linfo_string56:
	.asciz	"sh"                            @ string offset=498
.Linfo_string57:
	.asciz	"f"                             @ string offset=501
.Linfo_string58:
	.asciz	"ax"                            @ string offset=503
.Linfo_string59:
	.asciz	"e10"                           @ string offset=506
.Linfo_string60:
	.asciz	"s"                             @ string offset=510
.Linfo_string61:
	.asciz	"sc"                            @ string offset=512
.Linfo_string62:
	.asciz	"d"                             @ string offset=515
.Linfo_string63:
	.asciz	"err"                           @ string offset=517
	.ident	"clang version 22.1.8"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
	.section	.debug_line,"",%progbits
.Lline_table_start0:
