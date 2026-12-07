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
	.file	"te_xcorr.c"
	.file	1 "D:\\1\\work\\dev\\fibroscan\\cwmwfe\\.venv\\Lib\\site-packages\\ziglang\\lib\\libc\\include\\arm-linux-musl/bits" "alltypes.h"
	.section	.text.te_xcorr,"ax",%progbits
	.globl	te_xcorr                        @ -- Begin function te_xcorr
	.p2align	3
	.type	te_xcorr,%function
	.code	16
	.thumb_func
te_xcorr:                               @ @te_xcorr
.Lfunc_begin0:
	.file	2 "D:\\1\\work\\dev\\fibroscan\\cwmwfe\\rf_modulus\\c\\core" "te_xcorr.c"
	.loc	2 32 0                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:32:0
	.fnstart
	.cfi_sections .debug_frame
	.cfi_startproc
@ %bb.0:
	@DEBUG_VALUE: te_xcorr:c <- $r0
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:tmp <- $r1
	@DEBUG_VALUE: te_xcorr:cc <- $r2
	@DEBUG_VALUE: te_xcorr:lo <- $r3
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
	.pad	#4
	sub	sp, #4
	.vsave	{d8, d9, d10, d11, d12, d13, d14, d15}
	vpush	{d8, d9, d10, d11, d12, d13, d14, d15}
	.cfi_offset d15, -48
	.cfi_offset d14, -56
	.cfi_offset d13, -64
	.cfi_offset d12, -72
	.cfi_offset d11, -80
	.cfi_offset d10, -88
	.cfi_offset d9, -96
	.cfi_offset d8, -104
	.pad	#120
	sub	sp, #120
.Ltmp0:
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	ldrd	r4, r6, [r7, #8]
	mov.w	r8, #0
.Ltmp1:
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	movs	r5, #0
.Ltmp2:
	.loc	2 33 23 prologue_end            @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:33:23
	ldr.w	r11, [r0, #196]
.Ltmp3:
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	.loc	2 40 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:40:9
	str.w	r8, [r6]
	movt	r5, #32760
	.loc	2 41 18 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:18
	ldr.w	r12, [r0, #324]
	.loc	2 39 21 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:39:21
	strd	r8, r5, [r4]
	.loc	2 39 15                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:39:15
	strd	r8, r5, [r3]
	.loc	2 39 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:39:9
	strd	r8, r5, [r2]
	.loc	2 41 24 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:24
	ldr.w	r5, [r0, #204]
.Ltmp4:
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:iz1 <- 0
	@DEBUG_VALUE: range_idx:x <- undef
	.loc	2 0 24                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:24
	str	r3, [sp, #4]                    @ 4-byte Spill
.Ltmp5:
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	.loc	2 22 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:22:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	cmp	r5, #1
	str	r2, [sp, #8]                    @ 4-byte Spill
.Ltmp6:
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	2 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:5
	str	r1, [sp, #108]                  @ 4-byte Spill
.Ltmp7:
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: range_idx:n <- $r5
	@DEBUG_VALUE: range_idx:i <- 0
	.loc	2 34 27 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:34:27
	ldr.w	r10, [r0, #316]
.Ltmp8:
	@DEBUG_VALUE: te_xcorr:U <- $r10
	.loc	2 22 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:22:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	str.w	r10, [sp, #104]                 @ 4-byte Spill
.Ltmp9:
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: range_idx:i <- 0
	blt	.LBB0_3
.Ltmp10:
@ %bb.1:
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: range_idx:i <- 0
	@DEBUG_VALUE: range_idx:n <- $r5
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:iz1 <- 0
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	@DEBUG_VALUE: range_idx:lo <- undef
	@DEBUG_VALUE: range_idx:hi <- undef
	.loc	2 41 28 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:28
	vldr	d1, [r0, #104]
.Ltmp11:
	@DEBUG_VALUE: range_idx:lo <- $d1
	.loc	2 22 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:22:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	cmp	r5, #4
	and	r3, r5, #3
	vldr	d2, .LCPI0_8
.Ltmp12:
	.loc	2 41 45                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:45
	vldr	d3, [r0, #112]
.Ltmp13:
	@DEBUG_VALUE: range_idx:hi <- $d3
	.loc	2 0 45                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:45
	vadd.f64	d2, d1, d2
	vldr	d1, .LCPI0_9
.Ltmp14:
	vadd.f64	d1, d3, d1
.Ltmp15:
	.loc	2 22 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:22:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	bhs	.LBB0_4
.Ltmp16:
@ %bb.2:
	@DEBUG_VALUE: range_idx:hi <- $d3
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: range_idx:i <- 0
	@DEBUG_VALUE: range_idx:n <- $r5
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:iz1 <- 0
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	.loc	2 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:5
	movs	r6, #0
	.loc	2 22 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:22:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	b	.LBB0_19
.Ltmp17:
.LBB0_3:
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: range_idx:i <- 0
	@DEBUG_VALUE: range_idx:n <- $r5
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:iz1 <- 0
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	.loc	2 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:5
	mov.w	r9, #0
	.loc	2 22 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:22:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	b	.LBB0_30
.Ltmp18:
.LBB0_4:
	@DEBUG_VALUE: range_idx:hi <- $d3
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: range_idx:i <- 0
	@DEBUG_VALUE: range_idx:n <- $r5
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:iz1 <- 0
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	.loc	2 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:5
	movw	r1, #65532
	.loc	2 22 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:22:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	add.w	r4, r12, #16
	movt	r1, #32767
	movs	r6, #0
	and.w	r2, r5, r1
	b	.LBB0_6
.Ltmp19:
	.loc	2 0 5 is_stmt 0                 @ :0:5
.Ltmp20:
	.p2align	3
.LBB0_5:                                @   in Loop: Header=BB0_6 Depth=1
	@DEBUG_VALUE: range_idx:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 3, DW_OP_plus, DW_OP_stack_value] $r4, $r12
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	@DEBUG_VALUE: range_idx:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r4, $r12
	.loc	2 22 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:22:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	adds	r6, #4
	adds	r4, #32
.Ltmp21:
	cmp	r2, r6
	beq	.LBB0_18
.Ltmp22:
.LBB0_6:                                @ =>This Inner Loop Header: Depth=1
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	@DEBUG_VALUE: range_idx:i <- $r6
	.loc	2 23 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	vldr	d3, [r4, #-16]
	.loc	2 23 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	vcmp.f64	d3, d2
	vmrs	APSR_nzcv, fpscr
	blt	.LBB0_9
.Ltmp23:
@ %bb.7:                                @   in Loop: Header=BB0_6 Depth=1
	@DEBUG_VALUE: range_idx:i <- $r6
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	.loc	2 23 31 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	vcmp.f64	d3, d1
	vmrs	APSR_nzcv, fpscr
	bhi	.LBB0_9
.Ltmp24:
@ %bb.8:                                @   in Loop: Header=BB0_6 Depth=1
	@DEBUG_VALUE: range_idx:i <- $r6
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	.loc	2 26 9 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:26:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	add.w	r8, r6, #1
.Ltmp25:
	.loc	2 24 19 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:24:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	cmp	r6, r5
	it	lt
	movlt	r5, r6
.Ltmp26:
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:iz1 <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r6
.LBB0_9:                                @   in Loop: Header=BB0_6 Depth=1
	@DEBUG_VALUE: range_idx:i <- $r6
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	@DEBUG_VALUE: range_idx:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 1, DW_OP_plus, DW_OP_stack_value] $r4, $r12
	.loc	2 23 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	vldr	d3, [r4, #-8]
	.loc	2 23 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	vcmp.f64	d3, d2
	vmrs	APSR_nzcv, fpscr
	blt	.LBB0_12
.Ltmp27:
@ %bb.10:                               @   in Loop: Header=BB0_6 Depth=1
	@DEBUG_VALUE: range_idx:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 1, DW_OP_plus, DW_OP_stack_value] $r4, $r12
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	.loc	2 23 31 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	vcmp.f64	d3, d1
	vmrs	APSR_nzcv, fpscr
	bhi	.LBB0_12
.Ltmp28:
@ %bb.11:                               @   in Loop: Header=BB0_6 Depth=1
	@DEBUG_VALUE: range_idx:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 1, DW_OP_plus, DW_OP_stack_value] $r4, $r12
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	.loc	2 0 0 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	adds	r1, r6, #1
.Ltmp29:
	.loc	2 26 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:26:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	add.w	r8, r6, #2
.Ltmp30:
	.loc	2 24 19 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:24:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	cmp	r1, r5
	it	lt
	movlt	r5, r1
.Ltmp31:
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:iz1 <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 2, DW_OP_plus, DW_OP_stack_value] $r4, $r12
.LBB0_12:                               @   in Loop: Header=BB0_6 Depth=1
	@DEBUG_VALUE: range_idx:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 1, DW_OP_plus, DW_OP_stack_value] $r4, $r12
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	@DEBUG_VALUE: range_idx:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 2, DW_OP_plus, DW_OP_stack_value] $r4, $r12
	.loc	2 23 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	vldr	d3, [r4]
	.loc	2 23 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	vcmp.f64	d3, d2
	vmrs	APSR_nzcv, fpscr
	blt	.LBB0_15
.Ltmp32:
@ %bb.13:                               @   in Loop: Header=BB0_6 Depth=1
	@DEBUG_VALUE: range_idx:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 2, DW_OP_plus, DW_OP_stack_value] $r4, $r12
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	.loc	2 23 31 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	vcmp.f64	d3, d1
	vmrs	APSR_nzcv, fpscr
	bhi	.LBB0_15
.Ltmp33:
@ %bb.14:                               @   in Loop: Header=BB0_6 Depth=1
	@DEBUG_VALUE: range_idx:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 2, DW_OP_plus, DW_OP_stack_value] $r4, $r12
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	.loc	2 0 0 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	adds	r1, r6, #2
.Ltmp34:
	.loc	2 26 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:26:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	add.w	r8, r6, #3
.Ltmp35:
	.loc	2 24 19 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:24:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	cmp	r1, r5
	it	lt
	movlt	r5, r1
.Ltmp36:
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:iz1 <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 3, DW_OP_plus, DW_OP_stack_value] $r4, $r12
.LBB0_15:                               @   in Loop: Header=BB0_6 Depth=1
	@DEBUG_VALUE: range_idx:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 2, DW_OP_plus, DW_OP_stack_value] $r4, $r12
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	@DEBUG_VALUE: range_idx:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 3, DW_OP_plus, DW_OP_stack_value] $r4, $r12
	.loc	2 23 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	vldr	d3, [r4, #8]
	.loc	2 23 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	vcmp.f64	d3, d2
	vmrs	APSR_nzcv, fpscr
	blt	.LBB0_5
.Ltmp37:
@ %bb.16:                               @   in Loop: Header=BB0_6 Depth=1
	@DEBUG_VALUE: range_idx:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 3, DW_OP_plus, DW_OP_stack_value] $r4, $r12
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	.loc	2 23 31 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	vcmp.f64	d3, d1
	vmrs	APSR_nzcv, fpscr
	bhi	.LBB0_5
.Ltmp38:
@ %bb.17:                               @   in Loop: Header=BB0_6 Depth=1
	@DEBUG_VALUE: range_idx:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 3, DW_OP_plus, DW_OP_stack_value] $r4, $r12
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	.loc	2 0 0 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	adds	r1, r6, #3
.Ltmp39:
	.loc	2 26 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:26:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	add.w	r8, r6, #4
.Ltmp40:
	.loc	2 24 19 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:24:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	cmp	r1, r5
	it	lt
	movlt	r5, r1
.Ltmp41:
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:iz1 <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r4, $r12
	.loc	2 0 19 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:19
	b	.LBB0_5
.Ltmp42:
.LBB0_18:
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	.loc	2 23 31                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	cmp	r3, #0
	mov	r1, r8
	beq	.LBB0_29
.Ltmp43:
.LBB0_19:
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	@DEBUG_VALUE: range_idx:i <- $r6
	.loc	2 23 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	add.w	r1, r12, r6, lsl #3
	vldr	d3, [r1]
	.loc	2 23 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	vcmp.f64	d3, d2
	vmrs	APSR_nzcv, fpscr
	blt	.LBB0_22
.Ltmp44:
@ %bb.20:
	@DEBUG_VALUE: range_idx:i <- $r6
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	.loc	2 23 31 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	vcmp.f64	d3, d1
	vmrs	APSR_nzcv, fpscr
	bhi	.LBB0_22
.Ltmp45:
@ %bb.21:
	@DEBUG_VALUE: range_idx:i <- $r6
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	.loc	2 25 21                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:25:21 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	add.w	r8, r6, #1
.Ltmp46:
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	.loc	2 24 19                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:24:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	cmp	r6, r5
	it	lt
	movlt	r5, r6
.Ltmp47:
	@DEBUG_VALUE: range_idx:i <- $r5
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	.loc	2 0 19 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:19
	mov	r1, r8
.Ltmp48:
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	@DEBUG_VALUE: range_idx:i <- $r1
	.loc	2 22 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:22:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	cmp	r3, #1
	beq	.LBB0_28
	b	.LBB0_23
.Ltmp49:
.LBB0_22:
	@DEBUG_VALUE: range_idx:i <- $r6
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	.loc	2 22 25                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:22:25 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	adds	r1, r6, #1
.Ltmp50:
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	@DEBUG_VALUE: range_idx:i <- $r1
	.loc	2 22 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:22:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	cmp	r3, #1
	beq	.LBB0_28
.Ltmp51:
.LBB0_23:
	@DEBUG_VALUE: range_idx:i <- $r1
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	@DEBUG_VALUE: range_idx:i <- $r1
	.loc	2 23 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	add.w	r6, r12, r1, lsl #3
	vldr	d3, [r6]
	.loc	2 23 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	vcmp.f64	d3, d2
	vmrs	APSR_nzcv, fpscr
	blt	.LBB0_27
.Ltmp52:
@ %bb.24:
	@DEBUG_VALUE: range_idx:i <- $r1
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	.loc	2 23 31 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	vcmp.f64	d3, d1
	vmrs	APSR_nzcv, fpscr
	bhi	.LBB0_27
.Ltmp53:
@ %bb.25:
	@DEBUG_VALUE: range_idx:i <- $r1
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	.loc	2 25 21                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:25:21 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	add.w	r8, r1, #1
.Ltmp54:
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	.loc	2 24 19                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:24:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	cmp	r1, r5
	it	lt
	movlt	r5, r1
.Ltmp55:
	@DEBUG_VALUE: range_idx:i <- $r5
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	.loc	2 0 19 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:19
	mov	r1, r8
.Ltmp56:
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	@DEBUG_VALUE: range_idx:i <- $r1
	.loc	2 22 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:22:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	cmp	r3, #2
	beq	.LBB0_28
.Ltmp57:
.LBB0_26:
	@DEBUG_VALUE: range_idx:i <- $r1
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	@DEBUG_VALUE: range_idx:i <- $r1
	.loc	2 23 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	add.w	r3, r12, r1, lsl #3
	movs	r6, #0
	.loc	2 23 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	mov	r2, r5
	.loc	2 23 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	vldr	d3, [r3]
	.loc	2 23 18                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:18 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	movs	r3, #0
	vcmp.f64	d3, d2
	vmrs	APSR_nzcv, fpscr
	it	lt
	movlt	r3, #1
	vcmp.f64	d3, d1
	vmrs	APSR_nzcv, fpscr
	it	hi
	movhi	r6, #1
	.loc	2 23 31                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	cmp	r1, r5
	orr.w	r3, r3, r6
	it	lt
	movlt	r2, r1
	adds	r1, #1
.Ltmp58:
	cmp	r3, #0
	mov	r3, r8
	ittt	eq
	moveq	r3, r1
	moveq	r8, r1
.Ltmp59:
	moveq	r5, r2
.Ltmp60:
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	mov	r1, r8
.Ltmp61:
	@DEBUG_VALUE: te_xcorr:iz1 <- undef
	@DEBUG_VALUE: range_idx:i <- undef
	.loc	2 0 31                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:31
	mov	r8, r3
	b	.LBB0_29
.Ltmp62:
.LBB0_27:
	@DEBUG_VALUE: range_idx:i <- $r1
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	.loc	2 22 25 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:22:25 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	adds	r1, #1
.Ltmp63:
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	@DEBUG_VALUE: range_idx:i <- $r1
	.loc	2 22 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:22:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	cmp	r3, #2
	bne	.LBB0_26
.Ltmp64:
.LBB0_28:
	@DEBUG_VALUE: range_idx:i <- $r1
	@DEBUG_VALUE: te_xcorr:iz1 <- $r8
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	.loc	2 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:5
	mov	r1, r8
.Ltmp65:
.LBB0_29:
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	mov.w	r9, #0
.Ltmp66:
	.loc	2 28 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:28:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	cmp	r1, r5
	it	lt
	movlt.w	r9, #1
.Ltmp67:
.LBB0_30:
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- $r5
	@DEBUG_VALUE: te_xcorr:iz1 <- undef
	.loc	2 22 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:22:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	cmp.w	r11, #0
.Ltmp68:
	.loc	2 42 18 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:18
	ldr.w	lr, [r0, #328]
.Ltmp69:
	@DEBUG_VALUE: range_idx:i0 <- undef
	@DEBUG_VALUE: range_idx:i1 <- undef
	@DEBUG_VALUE: te_xcorr:it0 <- $r11
	@DEBUG_VALUE: te_xcorr:it1 <- 0
	.loc	2 0 18                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:18
	str	r5, [sp, #92]                   @ 4-byte Spill
.Ltmp70:
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: range_idx:x <- $lr
	@DEBUG_VALUE: range_idx:n <- $r11
	@DEBUG_VALUE: range_idx:lo <- 0.000000e+00
	@DEBUG_VALUE: range_idx:hi <- $d0
	@DEBUG_VALUE: range_idx:i <- 0
	.loc	2 22 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:22:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	ble	.LBB0_33
.Ltmp71:
@ %bb.31:
	@DEBUG_VALUE: range_idx:i <- 0
	@DEBUG_VALUE: range_idx:hi <- $d0
	@DEBUG_VALUE: range_idx:lo <- 0.000000e+00
	@DEBUG_VALUE: range_idx:n <- $r11
	@DEBUG_VALUE: range_idx:x <- $lr
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:it1 <- 0
	@DEBUG_VALUE: te_xcorr:it0 <- $r11
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	.loc	2 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:5
	vldr	d1, .LCPI0_9
	mov	r10, r12
	.loc	2 22 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:22:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	cmp.w	r11, #4
	vadd.f64	d0, d0, d1
.Ltmp72:
	@DEBUG_VALUE: te_xcorr:roi_t1 <- [DW_OP_LLVM_entry_value 1] $d0
	and	r12, r11, #3
	bhs	.LBB0_34
.Ltmp73:
@ %bb.32:
	@DEBUG_VALUE: te_xcorr:roi_t1 <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: range_idx:i <- 0
	@DEBUG_VALUE: range_idx:lo <- 0.000000e+00
	@DEBUG_VALUE: range_idx:n <- $r11
	@DEBUG_VALUE: range_idx:x <- $lr
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:it1 <- 0
	@DEBUG_VALUE: te_xcorr:it0 <- $r11
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:c <- $r0
	.loc	2 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:5
	movs	r0, #0
.Ltmp74:
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	mov	r3, r11
	movs	r6, #0
	.loc	2 22 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:22:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	b	.LBB0_49
.Ltmp75:
.LBB0_33:
	@DEBUG_VALUE: range_idx:i <- 0
	@DEBUG_VALUE: range_idx:hi <- $d0
	@DEBUG_VALUE: range_idx:lo <- 0.000000e+00
	@DEBUG_VALUE: range_idx:n <- $r11
	@DEBUG_VALUE: range_idx:x <- $lr
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:it1 <- 0
	@DEBUG_VALUE: te_xcorr:it0 <- $r11
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:roi_t1 <- $d0
	@DEBUG_VALUE: te_xcorr:c <- $r0
	@DEBUG_VALUE: te_xcorr:it0 <- $r11
	@DEBUG_VALUE: te_xcorr:it1 <- undef
	.loc	2 43 15 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:43:15
	sub.w	r4, r8, r5
.Ltmp76:
	.loc	2 28 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:28:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	cmp.w	r9, #0
	it	ne
	movne	r4, #0
.Ltmp77:
	@DEBUG_VALUE: te_xcorr:nzr <- $r4
	.loc	2 43 32                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:43:32
	rsb.w	r0, r11, #0
.Ltmp78:
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	.loc	2 0 32 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:32
	mov	r3, r11
.Ltmp79:
	.loc	2 28 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:28:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	b	.LBB0_61
.Ltmp80:
.LBB0_34:
	@DEBUG_VALUE: te_xcorr:roi_t1 <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: range_idx:i <- 0
	@DEBUG_VALUE: range_idx:lo <- 0.000000e+00
	@DEBUG_VALUE: range_idx:n <- $r11
	@DEBUG_VALUE: range_idx:x <- $lr
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:it1 <- 0
	@DEBUG_VALUE: te_xcorr:it0 <- $r11
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:c <- $r0
	.loc	2 0 13                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:13
	movw	r0, #65532
.Ltmp81:
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	.loc	2 22 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:22:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	add.w	r5, lr, #16
	movt	r0, #32767
	mov	r3, r11
	vldr	d1, .LCPI0_8
	and.w	r4, r11, r0
	movs	r0, #0
	movs	r6, #0
	b	.LBB0_36
.Ltmp82:
	.loc	2 0 5 is_stmt 0                 @ :0:5
.Ltmp83:
	.p2align	3
.LBB0_35:                               @   in Loop: Header=BB0_36 Depth=1
	@DEBUG_VALUE: range_idx:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 3, DW_OP_plus, DW_OP_stack_value] $r5, $lr
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:roi_t1 <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: range_idx:lo <- 0.000000e+00
	@DEBUG_VALUE: range_idx:n <- $r11
	@DEBUG_VALUE: range_idx:x <- $lr
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	@DEBUG_VALUE: range_idx:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r5, $lr
	.loc	2 22 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:22:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	adds	r6, #4
	adds	r5, #32
.Ltmp84:
	cmp	r4, r6
	beq	.LBB0_48
.Ltmp85:
.LBB0_36:                               @ =>This Inner Loop Header: Depth=1
	@DEBUG_VALUE: te_xcorr:roi_t1 <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: range_idx:lo <- 0.000000e+00
	@DEBUG_VALUE: range_idx:n <- $r11
	@DEBUG_VALUE: range_idx:x <- $lr
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	@DEBUG_VALUE: range_idx:i <- $r6
	.loc	2 23 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	vldr	d2, [r5, #-16]
	.loc	2 23 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	vcmp.f64	d2, d1
	vmrs	APSR_nzcv, fpscr
	blt	.LBB0_39
.Ltmp86:
@ %bb.37:                               @   in Loop: Header=BB0_36 Depth=1
	@DEBUG_VALUE: range_idx:i <- $r6
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:roi_t1 <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: range_idx:lo <- 0.000000e+00
	@DEBUG_VALUE: range_idx:n <- $r11
	@DEBUG_VALUE: range_idx:x <- $lr
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 23 31 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	vcmp.f64	d2, d0
	vmrs	APSR_nzcv, fpscr
	bhi	.LBB0_39
.Ltmp87:
@ %bb.38:                               @   in Loop: Header=BB0_36 Depth=1
	@DEBUG_VALUE: range_idx:i <- $r6
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:roi_t1 <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: range_idx:lo <- 0.000000e+00
	@DEBUG_VALUE: range_idx:n <- $r11
	@DEBUG_VALUE: range_idx:x <- $lr
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 26 9 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:26:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	adds	r0, r6, #1
.Ltmp88:
	.loc	2 24 19 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:24:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	cmp	r6, r3
	it	lt
	movlt	r3, r6
.Ltmp89:
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:it1 <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r6
.LBB0_39:                               @   in Loop: Header=BB0_36 Depth=1
	@DEBUG_VALUE: range_idx:i <- $r6
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:roi_t1 <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: range_idx:lo <- 0.000000e+00
	@DEBUG_VALUE: range_idx:n <- $r11
	@DEBUG_VALUE: range_idx:x <- $lr
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	@DEBUG_VALUE: range_idx:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 1, DW_OP_plus, DW_OP_stack_value] $r5, $lr
	.loc	2 23 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	vldr	d2, [r5, #-8]
	.loc	2 23 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	vcmp.f64	d2, d1
	vmrs	APSR_nzcv, fpscr
	blt	.LBB0_42
.Ltmp90:
@ %bb.40:                               @   in Loop: Header=BB0_36 Depth=1
	@DEBUG_VALUE: range_idx:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 1, DW_OP_plus, DW_OP_stack_value] $r5, $lr
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:roi_t1 <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: range_idx:lo <- 0.000000e+00
	@DEBUG_VALUE: range_idx:n <- $r11
	@DEBUG_VALUE: range_idx:x <- $lr
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 23 31 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	vcmp.f64	d2, d0
	vmrs	APSR_nzcv, fpscr
	bhi	.LBB0_42
.Ltmp91:
@ %bb.41:                               @   in Loop: Header=BB0_36 Depth=1
	@DEBUG_VALUE: range_idx:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 1, DW_OP_plus, DW_OP_stack_value] $r5, $lr
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:roi_t1 <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: range_idx:lo <- 0.000000e+00
	@DEBUG_VALUE: range_idx:n <- $r11
	@DEBUG_VALUE: range_idx:x <- $lr
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 0 0 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	adds	r0, r6, #1
.Ltmp92:
	.loc	2 24 19 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:24:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	cmp	r0, r3
	it	lt
	movlt	r3, r0
.Ltmp93:
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:it1 <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 2, DW_OP_plus, DW_OP_stack_value] $r5, $lr
	.loc	2 26 9 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:26:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	adds	r0, r6, #2
.Ltmp94:
.LBB0_42:                               @   in Loop: Header=BB0_36 Depth=1
	@DEBUG_VALUE: range_idx:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 1, DW_OP_plus, DW_OP_stack_value] $r5, $lr
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:roi_t1 <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: range_idx:lo <- 0.000000e+00
	@DEBUG_VALUE: range_idx:n <- $r11
	@DEBUG_VALUE: range_idx:x <- $lr
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	@DEBUG_VALUE: range_idx:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 2, DW_OP_plus, DW_OP_stack_value] $r5, $lr
	.loc	2 23 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	vldr	d2, [r5]
	.loc	2 23 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	vcmp.f64	d2, d1
	vmrs	APSR_nzcv, fpscr
	blt	.LBB0_45
.Ltmp95:
@ %bb.43:                               @   in Loop: Header=BB0_36 Depth=1
	@DEBUG_VALUE: range_idx:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 2, DW_OP_plus, DW_OP_stack_value] $r5, $lr
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:roi_t1 <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: range_idx:lo <- 0.000000e+00
	@DEBUG_VALUE: range_idx:n <- $r11
	@DEBUG_VALUE: range_idx:x <- $lr
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 23 31 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	vcmp.f64	d2, d0
	vmrs	APSR_nzcv, fpscr
	bhi	.LBB0_45
.Ltmp96:
@ %bb.44:                               @   in Loop: Header=BB0_36 Depth=1
	@DEBUG_VALUE: range_idx:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 2, DW_OP_plus, DW_OP_stack_value] $r5, $lr
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:roi_t1 <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: range_idx:lo <- 0.000000e+00
	@DEBUG_VALUE: range_idx:n <- $r11
	@DEBUG_VALUE: range_idx:x <- $lr
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 0 0 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	adds	r0, r6, #2
.Ltmp97:
	.loc	2 24 19 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:24:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	cmp	r0, r3
	it	lt
	movlt	r3, r0
.Ltmp98:
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:it1 <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 3, DW_OP_plus, DW_OP_stack_value] $r5, $lr
	.loc	2 26 9 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:26:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	adds	r0, r6, #3
.Ltmp99:
.LBB0_45:                               @   in Loop: Header=BB0_36 Depth=1
	@DEBUG_VALUE: range_idx:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 2, DW_OP_plus, DW_OP_stack_value] $r5, $lr
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:roi_t1 <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: range_idx:lo <- 0.000000e+00
	@DEBUG_VALUE: range_idx:n <- $r11
	@DEBUG_VALUE: range_idx:x <- $lr
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	@DEBUG_VALUE: range_idx:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 3, DW_OP_plus, DW_OP_stack_value] $r5, $lr
	.loc	2 23 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	vldr	d2, [r5, #8]
	.loc	2 23 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	vcmp.f64	d2, d1
	vmrs	APSR_nzcv, fpscr
	blt	.LBB0_35
.Ltmp100:
@ %bb.46:                               @   in Loop: Header=BB0_36 Depth=1
	@DEBUG_VALUE: range_idx:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 3, DW_OP_plus, DW_OP_stack_value] $r5, $lr
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:roi_t1 <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: range_idx:lo <- 0.000000e+00
	@DEBUG_VALUE: range_idx:n <- $r11
	@DEBUG_VALUE: range_idx:x <- $lr
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 23 31 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	vcmp.f64	d2, d0
	vmrs	APSR_nzcv, fpscr
	bhi	.LBB0_35
.Ltmp101:
@ %bb.47:                               @   in Loop: Header=BB0_36 Depth=1
	@DEBUG_VALUE: range_idx:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 3, DW_OP_plus, DW_OP_stack_value] $r5, $lr
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:roi_t1 <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: range_idx:lo <- 0.000000e+00
	@DEBUG_VALUE: range_idx:n <- $r11
	@DEBUG_VALUE: range_idx:x <- $lr
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 0 0 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	adds	r0, r6, #3
.Ltmp102:
	.loc	2 24 19 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:24:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	cmp	r0, r3
	it	lt
	movlt	r3, r0
.Ltmp103:
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:it1 <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r5, $lr
	.loc	2 26 9 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:26:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	adds	r0, r6, #4
	b	.LBB0_35
.Ltmp104:
.LBB0_48:
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:roi_t1 <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: range_idx:lo <- 0.000000e+00
	@DEBUG_VALUE: range_idx:n <- $r11
	@DEBUG_VALUE: range_idx:x <- $lr
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 23 31                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	cmp.w	r12, #0
	mov	r1, r0
	beq	.LBB0_59
.Ltmp105:
.LBB0_49:
	@DEBUG_VALUE: te_xcorr:roi_t1 <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: range_idx:lo <- 0.000000e+00
	@DEBUG_VALUE: range_idx:n <- $r11
	@DEBUG_VALUE: range_idx:x <- $lr
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	@DEBUG_VALUE: range_idx:i <- $r6
	.loc	2 23 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	add.w	r1, lr, r6, lsl #3
	vldr	d1, .LCPI0_8
	vldr	d2, [r1]
	.loc	2 23 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	vcmp.f64	d2, d1
	vmrs	APSR_nzcv, fpscr
	blt	.LBB0_52
.Ltmp106:
@ %bb.50:
	@DEBUG_VALUE: range_idx:i <- $r6
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:roi_t1 <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: range_idx:lo <- 0.000000e+00
	@DEBUG_VALUE: range_idx:n <- $r11
	@DEBUG_VALUE: range_idx:x <- $lr
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 23 31 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	vcmp.f64	d2, d0
	vmrs	APSR_nzcv, fpscr
	bhi	.LBB0_52
.Ltmp107:
@ %bb.51:
	@DEBUG_VALUE: range_idx:i <- $r6
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:roi_t1 <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: range_idx:lo <- 0.000000e+00
	@DEBUG_VALUE: range_idx:n <- $r11
	@DEBUG_VALUE: range_idx:x <- $lr
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 25 21                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:25:21 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	adds	r0, r6, #1
.Ltmp108:
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	.loc	2 24 19                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:24:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	cmp	r6, r3
	it	lt
	movlt	r3, r6
.Ltmp109:
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	.loc	2 0 19 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:19
	mov	r1, r0
.Ltmp110:
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	@DEBUG_VALUE: range_idx:i <- $r1
	.loc	2 22 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:22:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	cmp.w	r12, #1
	beq	.LBB0_58
	b	.LBB0_53
.Ltmp111:
.LBB0_52:
	@DEBUG_VALUE: range_idx:i <- $r6
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:roi_t1 <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: range_idx:lo <- 0.000000e+00
	@DEBUG_VALUE: range_idx:n <- $r11
	@DEBUG_VALUE: range_idx:x <- $lr
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 22 25                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:22:25 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	adds	r1, r6, #1
.Ltmp112:
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	@DEBUG_VALUE: range_idx:i <- $r1
	.loc	2 22 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:22:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	cmp.w	r12, #1
	beq	.LBB0_58
.Ltmp113:
.LBB0_53:
	@DEBUG_VALUE: range_idx:i <- $r1
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:roi_t1 <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: range_idx:lo <- 0.000000e+00
	@DEBUG_VALUE: range_idx:n <- $r11
	@DEBUG_VALUE: range_idx:x <- $lr
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	@DEBUG_VALUE: range_idx:i <- $r1
	.loc	2 23 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	add.w	r4, lr, r1, lsl #3
	vldr	d2, [r4]
	.loc	2 23 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	vcmp.f64	d2, d1
	vmrs	APSR_nzcv, fpscr
	blt	.LBB0_57
.Ltmp114:
@ %bb.54:
	@DEBUG_VALUE: range_idx:i <- $r1
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:roi_t1 <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: range_idx:lo <- 0.000000e+00
	@DEBUG_VALUE: range_idx:n <- $r11
	@DEBUG_VALUE: range_idx:x <- $lr
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 23 31 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	vcmp.f64	d2, d0
	vmrs	APSR_nzcv, fpscr
	bhi	.LBB0_57
.Ltmp115:
@ %bb.55:
	@DEBUG_VALUE: range_idx:i <- $r1
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:roi_t1 <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: range_idx:lo <- 0.000000e+00
	@DEBUG_VALUE: range_idx:n <- $r11
	@DEBUG_VALUE: range_idx:x <- $lr
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 25 21                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:25:21 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	adds	r0, r1, #1
.Ltmp116:
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	.loc	2 24 19                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:24:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	cmp	r1, r3
	it	lt
	movlt	r3, r1
.Ltmp117:
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	.loc	2 0 19 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:19
	mov	r1, r0
.Ltmp118:
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	@DEBUG_VALUE: range_idx:i <- $r1
	.loc	2 22 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:22:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	cmp.w	r12, #2
	beq	.LBB0_58
.Ltmp119:
.LBB0_56:
	@DEBUG_VALUE: range_idx:i <- $r1
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:roi_t1 <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: range_idx:lo <- 0.000000e+00
	@DEBUG_VALUE: range_idx:n <- $r11
	@DEBUG_VALUE: range_idx:x <- $lr
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	@DEBUG_VALUE: range_idx:i <- $r1
	.loc	2 23 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	add.w	r6, lr, r1, lsl #3
	movs	r5, #0
	.loc	2 23 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	mov	r4, r3
	.loc	2 23 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	vldr	d2, [r6]
	.loc	2 23 18                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:18 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	movs	r6, #0
	vcmp.f64	d2, d1
	vmrs	APSR_nzcv, fpscr
	it	lt
	movlt	r6, #1
	vcmp.f64	d2, d0
	vmrs	APSR_nzcv, fpscr
	it	hi
	movhi	r5, #1
	.loc	2 23 31                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:23:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	cmp	r1, r3
	orr.w	r6, r6, r5
	it	lt
	movlt	r4, r1
	adds	r1, #1
.Ltmp120:
	cmp	r6, #0
	mov	r6, r0
	ittt	eq
	moveq	r6, r1
	moveq	r0, r1
.Ltmp121:
	moveq	r3, r4
.Ltmp122:
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	mov	r1, r0
.Ltmp123:
	@DEBUG_VALUE: te_xcorr:it1 <- undef
	@DEBUG_VALUE: range_idx:i <- undef
	.loc	2 0 31                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:31
	mov	r0, r6
	b	.LBB0_59
.Ltmp124:
.LBB0_57:
	@DEBUG_VALUE: range_idx:i <- $r1
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:roi_t1 <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: range_idx:lo <- 0.000000e+00
	@DEBUG_VALUE: range_idx:n <- $r11
	@DEBUG_VALUE: range_idx:x <- $lr
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 22 25 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:22:25 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	adds	r1, #1
.Ltmp125:
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	@DEBUG_VALUE: range_idx:i <- $r1
	.loc	2 22 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:22:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	cmp.w	r12, #2
	bne	.LBB0_56
.Ltmp126:
.LBB0_58:
	@DEBUG_VALUE: range_idx:i <- $r1
	@DEBUG_VALUE: te_xcorr:it1 <- $r0
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:roi_t1 <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: range_idx:lo <- 0.000000e+00
	@DEBUG_VALUE: range_idx:n <- $r11
	@DEBUG_VALUE: range_idx:x <- $lr
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:5
	mov	r1, r0
.Ltmp127:
.LBB0_59:
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:roi_t1 <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: range_idx:lo <- 0.000000e+00
	@DEBUG_VALUE: range_idx:n <- $r11
	@DEBUG_VALUE: range_idx:x <- $lr
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:it1 <- undef
	.loc	2 43 15 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:43:15
	ldr	r2, [sp, #92]                   @ 4-byte Reload
.Ltmp128:
	.loc	2 28 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:28:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	cmp.w	r9, #0
.Ltmp129:
	.loc	2 43 15                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:43:15
	sub.w	r4, r8, r2
.Ltmp130:
	.loc	2 28 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:28:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:41:5 ]
	it	ne
	movne	r4, #0
.Ltmp131:
	@DEBUG_VALUE: te_xcorr:nzr <- $r4
	.loc	2 28 13 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:28:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:42:5 ]
	cmp	r1, r3
	blt	.LBB0_62
.Ltmp132:
@ %bb.60:
	@DEBUG_VALUE: te_xcorr:it0 <- $r3
	@DEBUG_VALUE: te_xcorr:roi_t1 <- [DW_OP_LLVM_entry_value 1] $d0
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:nzr <- $r4
	@DEBUG_VALUE: range_idx:lo <- 0.000000e+00
	@DEBUG_VALUE: range_idx:n <- $r11
	@DEBUG_VALUE: range_idx:x <- $lr
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 0 13                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:13
	mov	r12, r10
	subs	r0, r0, r3
.Ltmp133:
.LBB0_61:
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:nzr <- $r4
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:ntr <- $r0
	.loc	2 44 17 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:44:17
	cmp	r4, #3
	it	ge
	cmpge	r0, #3
	bge	.LBB0_65
.Ltmp134:
.LBB0_62:
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 104 1 epilogue_begin          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:104:1
	add	sp, #120
.Ltmp135:
	vpop	{d8, d9, d10, d11, d12, d13, d14, d15}
	add	sp, #4
	pop.w	{r8, r9, r10, r11}
	pop	{r4, r5, r6, r7, pc}
.Ltmp136:
	.loc	2 0 1 is_stmt 0                 @ :0:1
.Ltmp137:
	.p2align	3
@ %bb.63:
.LCPI0_8:
	.long	3894859413                      @ double -1.0000000000000001E-9
	.long	3188796939
	.p2align	3
@ %bb.64:
.LCPI0_9:
	.long	3894859413                      @ double 1.0000000000000001E-9
	.long	1041313291
	.p2align	1
.LBB0_65:
.Ltmp138:
	@DEBUG_VALUE: te_xcorr:ntr <- $r0
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:nzr <- $r4
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:U <- [DW_OP_plus_uconst 104] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:k0 <- undef
	@DEBUG_VALUE: te_xcorr:mean <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:t <- 0
	ldr	r1, [sp, #92]                   @ 4-byte Reload
	ldr.w	r8, [sp, #104]                  @ 4-byte Reload
.Ltmp139:
	@DEBUG_VALUE: te_xcorr:U <- $r8
	mov	r2, r0
	str.w	r12, [sp, #100]                 @ 4-byte Spill
	add.w	r1, r1, r4, lsr #1
.Ltmp140:
	.loc	2 49 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:5
	and	r5, r2, #3
	mul	r6, r1, r11
	.loc	2 49 10                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:10
	add.w	r0, r8, r3, lsl #2
.Ltmp141:
	.loc	2 47 20                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:47:20
	vldr	d0, [lr]
.Ltmp142:
	.loc	2 49 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:5
	subs	r1, r2, #1
	str	r0, [sp, #76]                   @ 4-byte Spill
.Ltmp143:
	.loc	2 47 10                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:47:10
	vldr	d1, [lr, #8]
	add.w	r9, r0, r6, lsl #2
	movw	r0, #65532
.Ltmp144:
	.loc	2 49 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:5
	cmp	r1, #3
	movt	r0, #32767
	str	r1, [sp, #116]                  @ 4-byte Spill
	str	r2, [sp, #112]                  @ 4-byte Spill
	str	r5, [sp, #88]                   @ 4-byte Spill
	bhs	.LBB0_67
.Ltmp145:
@ %bb.66:
	@DEBUG_VALUE: te_xcorr:U <- $r8
	@DEBUG_VALUE: te_xcorr:t <- 0
	@DEBUG_VALUE: te_xcorr:mean <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:nzr <- $r4
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:5
	vldr	d3, .LCPI0_10
	movs	r1, #0
	.loc	2 49 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:5
	b	.LBB0_71
.Ltmp146:
.LBB0_67:
	@DEBUG_VALUE: te_xcorr:U <- $r8
	@DEBUG_VALUE: te_xcorr:t <- 0
	@DEBUG_VALUE: te_xcorr:mean <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:nzr <- $r4
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 49 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:5
	lsls	r1, r6, #2
	ands	r2, r0
	add.w	r5, r1, r3, lsl #2
	rsbs	r1, r2, #0
	add.w	r2, r5, r8
	vldr	d3, .LCPI0_10
	sub.w	r5, r2, #16
	movs	r2, #0
.Ltmp147:
	.loc	2 0 5 is_stmt 0                 @ :0:5
.Ltmp148:
	.p2align	3
.LBB0_68:                               @ =>This Inner Loop Header: Depth=1
	@DEBUG_VALUE: te_xcorr:U <- $r8
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:nzr <- $r4
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:mean <- $d3
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_consts 18446744073709551612, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_stack_value] $r2
	.loc	2 49 47 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:47
	vldr	s4, [r5, #16]
	vldr	s8, [r5, #20]
	.loc	2 49 39 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:39
	vcvt.f64.f32	d2, s4
.Ltmp149:
	.loc	2 49 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:5
	subs	r2, #4
.Ltmp150:
	cmp	r1, r2
.Ltmp151:
	.loc	2 49 36 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:36
	vadd.f64	d2, d3, d2
.Ltmp152:
	@DEBUG_VALUE: te_xcorr:mean <- $d2
	.loc	2 49 39 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:39
	vcvt.f64.f32	d3, s8
	.loc	2 49 47                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:47
	vldr	s8, [r5, #24]
	.loc	2 49 36 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:36
	vadd.f64	d2, d2, d3
.Ltmp153:
	@DEBUG_VALUE: te_xcorr:mean <- $d2
	.loc	2 49 39 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:39
	vcvt.f64.f32	d3, s8
	.loc	2 49 47                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:47
	vldr	s8, [r5, #28]
	add.w	r5, r5, #16
.Ltmp154:
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_constu 3, DW_OP_or, DW_OP_stack_value] $r2
	.loc	2 49 36 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:36
	vadd.f64	d2, d2, d3
.Ltmp155:
	@DEBUG_VALUE: te_xcorr:mean <- $d2
	.loc	2 49 39 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:39
	vcvt.f64.f32	d3, s8
	.loc	2 49 36 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:36
	vadd.f64	d3, d2, d3
.Ltmp156:
	@DEBUG_VALUE: te_xcorr:mean <- $d3
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_consts 18446744073709551612, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r2
	.loc	2 49 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:5
	bne	.LBB0_68
.Ltmp157:
@ %bb.69:
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_consts 18446744073709551612, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r2
	@DEBUG_VALUE: te_xcorr:mean <- $d3
	@DEBUG_VALUE: te_xcorr:U <- $r8
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:nzr <- $r4
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:5
	ldr	r5, [sp, #88]                   @ 4-byte Reload
	.loc	2 49 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:5
	cbz	r5, .LBB0_74
.Ltmp158:
@ %bb.70:
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_consts 18446744073709551612, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r2
	@DEBUG_VALUE: te_xcorr:mean <- $d3
	@DEBUG_VALUE: te_xcorr:U <- $r8
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:nzr <- $r4
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:5
	rsbs	r1, r2, #0
.Ltmp159:
.LBB0_71:
	@DEBUG_VALUE: te_xcorr:U <- $r8
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:nzr <- $r4
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:mean <- $d3
	@DEBUG_VALUE: te_xcorr:t <- $r1
	.loc	2 49 47 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:47
	add.w	r1, r9, r1, lsl #2
.Ltmp160:
	.loc	2 49 5 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:5
	cmp	r5, #1
.Ltmp161:
	.loc	2 49 47                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:47
	vldr	s4, [r1]
	.loc	2 49 39                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:39
	vcvt.f64.f32	d2, s4
	.loc	2 49 36 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:36
	vadd.f64	d3, d3, d2
.Ltmp162:
	@DEBUG_VALUE: te_xcorr:mean <- $d3
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
	.loc	2 49 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:5
	beq	.LBB0_74
.Ltmp163:
@ %bb.72:
	@DEBUG_VALUE: te_xcorr:mean <- $d3
	@DEBUG_VALUE: te_xcorr:U <- $r8
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:nzr <- $r4
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:mean <- $d3
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
	.loc	2 49 47                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:47
	vldr	s4, [r1, #4]
.Ltmp164:
	.loc	2 49 5 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:5
	cmp	r5, #2
.Ltmp165:
	.loc	2 49 39                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:39
	vcvt.f64.f32	d2, s4
	.loc	2 49 36 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:36
	vadd.f64	d3, d3, d2
.Ltmp166:
	@DEBUG_VALUE: te_xcorr:mean <- $d3
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_plus_uconst 2, DW_OP_stack_value] undef
	.loc	2 49 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:5
	beq	.LBB0_74
.Ltmp167:
@ %bb.73:
	@DEBUG_VALUE: te_xcorr:mean <- $d3
	@DEBUG_VALUE: te_xcorr:U <- $r8
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:nzr <- $r4
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:mean <- $d3
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_plus_uconst 2, DW_OP_stack_value] undef
	.loc	2 49 47                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:47
	vldr	s4, [r1, #8]
	.loc	2 49 39 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:39
	vcvt.f64.f32	d2, s4
	.loc	2 49 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:49:36
	vadd.f64	d3, d3, d2
.Ltmp168:
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_plus_uconst 3, DW_OP_stack_value] undef
.LBB0_74:
	@DEBUG_VALUE: te_xcorr:U <- $r8
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:nzr <- $r4
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 0 36                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:36
	ldr	r1, [sp, #112]                  @ 4-byte Reload
.Ltmp169:
	.loc	2 51 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:5
	ldr	r2, [sp, #116]                  @ 4-byte Reload
.Ltmp170:
	.loc	2 50 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:50:13
	vmov	s4, r1
	.loc	2 0 0                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0
	lsr.w	r10, r4, #1
.Ltmp171:
	@DEBUG_VALUE: te_xcorr:k0 <- $r10
	@DEBUG_VALUE: te_xcorr:row <- undef
	.loc	2 51 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:5
	cmp	r2, #3
.Ltmp172:
	.loc	2 45 49                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:45:49
	lsl.w	r12, r1, #1
.Ltmp173:
	@DEBUG_VALUE: te_xcorr:delay <- undef
	@DEBUG_VALUE: te_xcorr:dt <- undef
	.loc	2 0 49                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:49
	str	r4, [sp, #44]                   @ 4-byte Spill
.Ltmp174:
	@DEBUG_VALUE: te_xcorr:nzr <- [DW_OP_plus_uconst 44] [$sp+0]
	.loc	2 50 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:50:13
	vcvt.f64.u32	d2, s4
	vstr	d2, [sp, #64]                   @ 8-byte Spill
	.loc	2 50 10 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:50:10
	vdiv.f64	d4, d3, d2
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
.Ltmp175:
	@DEBUG_VALUE: te_xcorr:mean <- $d4
	@DEBUG_VALUE: te_xcorr:t <- 0
	.loc	2 51 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:5
	bhs	.LBB0_76
.Ltmp176:
@ %bb.75:
	@DEBUG_VALUE: te_xcorr:mean <- $d4
	@DEBUG_VALUE: te_xcorr:nzr <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: te_xcorr:k0 <- $r10
	@DEBUG_VALUE: te_xcorr:U <- $r8
	@DEBUG_VALUE: te_xcorr:t <- 0
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:5
	vldr	d3, .LCPI0_10
	movs	r1, #0
	.loc	2 51 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:5
	b	.LBB0_80
.Ltmp177:
.LBB0_76:
	@DEBUG_VALUE: te_xcorr:mean <- $d4
	@DEBUG_VALUE: te_xcorr:nzr <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: te_xcorr:k0 <- $r10
	@DEBUG_VALUE: te_xcorr:U <- $r8
	@DEBUG_VALUE: te_xcorr:t <- 0
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:e0 <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 51 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:5
	ands	r1, r0
	lsls	r2, r6, #2
	rsbs	r6, r1, #0
	add.w	r1, r2, r3, lsl #2
	ldr	r0, [sp, #108]                  @ 4-byte Reload
	add	r1, r8
	vldr	d3, .LCPI0_10
	sub.w	r5, r0, #32
	sub.w	r2, r1, #16
	movs	r4, #0
.Ltmp178:
	.loc	2 0 5 is_stmt 0                 @ :0:5
.Ltmp179:
	.p2align	3
.LBB0_77:                               @ =>This Inner Loop Header: Depth=1
	@DEBUG_VALUE: te_xcorr:mean <- $d4
	@DEBUG_VALUE: te_xcorr:nzr <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: te_xcorr:k0 <- $r10
	@DEBUG_VALUE: te_xcorr:U <- $r8
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_consts 18446744073709551612, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_stack_value] $r4
	.loc	2 51 50 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:50
	vldr	s10, [r2, #16]
	vldr	s12, [r2, #20]
	vldr	s14, [r2, #24]
	vldr	s15, [r2, #28]
	.loc	2 51 42 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:42
	vcvt.f64.f32	d5, s10
.Ltmp180:
	.loc	2 51 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:5
	subs	r4, #4
.Ltmp181:
	.loc	2 51 42                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:42
	vcvt.f64.f32	d6, s12
	.loc	2 51 40 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:40
	add.w	r1, r5, #32
	.loc	2 51 42 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:42
	vcvt.f64.f32	d8, s14
	.loc	2 51 50                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:50
	adds	r2, #16
.Ltmp182:
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_consts 18446744073709551612, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 3, DW_OP_plus, DW_OP_stack_value] $r4
	.loc	2 51 42                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:42
	vcvt.f64.f32	d7, s15
.Ltmp183:
	.loc	2 51 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:5
	cmp	r6, r4
.Ltmp184:
	.loc	2 51 87 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:87
	vsub.f64	d5, d5, d4
	vsub.f64	d6, d6, d4
	vsub.f64	d8, d8, d4
	vsub.f64	d7, d7, d4
	.loc	2 51 98 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:98
	vfma.f64	d3, d5, d5
.Ltmp185:
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	.loc	2 51 98                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:98
	vfma.f64	d3, d6, d6
.Ltmp186:
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	.loc	2 51 98                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:98
	vfma.f64	d3, d8, d8
.Ltmp187:
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	.loc	2 51 98                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:98
	vfma.f64	d3, d7, d7
.Ltmp188:
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_consts 18446744073709551612, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r4
	.loc	2 51 40                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:40
	vstr	d5, [r5, #32]
	.loc	2 51 40                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:40
	vstr	d6, [r5, #40]
	.loc	2 51 40                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:40
	vstr	d8, [r5, #48]
	.loc	2 51 40                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:40
	vstr	d7, [r5, #56]
	mov	r5, r1
.Ltmp189:
	.loc	2 51 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:5
	bne	.LBB0_77
.Ltmp190:
@ %bb.78:
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_consts 18446744073709551612, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r4
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:mean <- $d4
	@DEBUG_VALUE: te_xcorr:nzr <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: te_xcorr:k0 <- $r10
	@DEBUG_VALUE: te_xcorr:U <- $r8
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:5
	ldr	r5, [sp, #88]                   @ 4-byte Reload
	.loc	2 51 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:5
	cbz	r5, .LBB0_83
.Ltmp191:
@ %bb.79:
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_consts 18446744073709551612, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r4
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:mean <- $d4
	@DEBUG_VALUE: te_xcorr:nzr <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: te_xcorr:k0 <- $r10
	@DEBUG_VALUE: te_xcorr:U <- $r8
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:5
	rsbs	r1, r4, #0
.Ltmp192:
.LBB0_80:
	@DEBUG_VALUE: te_xcorr:mean <- $d4
	@DEBUG_VALUE: te_xcorr:nzr <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: te_xcorr:k0 <- $r10
	@DEBUG_VALUE: te_xcorr:U <- $r8
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:t <- $r1
	.loc	2 51 50 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:50
	add.w	r2, r9, r1, lsl #2
	ldr	r0, [sp, #108]                  @ 4-byte Reload
.Ltmp193:
	.loc	2 51 5 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:5
	cmp	r5, #1
.Ltmp194:
	.loc	2 51 50                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:50
	vldr	s10, [r2]
	.loc	2 51 33                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:33
	add.w	r2, r0, r1, lsl #3
	.loc	2 51 42                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:42
	vcvt.f64.f32	d5, s10
	.loc	2 51 87 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:87
	vsub.f64	d5, d5, d4
	.loc	2 51 40 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:40
	vstr	d5, [r2]
	.loc	2 51 98 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:98
	vfma.f64	d3, d5, d5
.Ltmp195:
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r1
	.loc	2 51 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:5
	beq	.LBB0_83
.Ltmp196:
@ %bb.81:
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r1
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:mean <- $d4
	@DEBUG_VALUE: te_xcorr:nzr <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: te_xcorr:k0 <- $r10
	@DEBUG_VALUE: te_xcorr:U <- $r8
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 51 27                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:27
	adds	r2, r1, #1
.Ltmp197:
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:t <- $r2
	.loc	2 51 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:5
	cmp	r5, #2
.Ltmp198:
	.loc	2 51 50 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:50
	add.w	r6, r9, r2, lsl #2
	.loc	2 51 33                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:33
	add.w	r2, r0, r2, lsl #3
.Ltmp199:
	.loc	2 51 50                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:50
	vldr	s10, [r6]
	.loc	2 51 42                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:42
	vcvt.f64.f32	d5, s10
	.loc	2 51 87 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:87
	vsub.f64	d5, d5, d4
	.loc	2 51 40 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:40
	vstr	d5, [r2]
	.loc	2 51 98 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:98
	vfma.f64	d3, d5, d5
.Ltmp200:
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r1
	.loc	2 51 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:5
	beq	.LBB0_83
.Ltmp201:
@ %bb.82:
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r1
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:mean <- $d4
	@DEBUG_VALUE: te_xcorr:nzr <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: te_xcorr:k0 <- $r10
	@DEBUG_VALUE: te_xcorr:U <- $r8
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 51 27                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:27
	adds	r1, #2
.Ltmp202:
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:t <- $r1
	.loc	2 51 50 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:50
	add.w	r2, r9, r1, lsl #2
	.loc	2 51 33                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:33
	add.w	r1, r0, r1, lsl #3
.Ltmp203:
	.loc	2 51 50                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:50
	vldr	s10, [r2]
	.loc	2 51 42                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:42
	vcvt.f64.f32	d5, s10
	.loc	2 51 87 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:87
	vsub.f64	d4, d5, d4
.Ltmp204:
	.loc	2 51 40 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:40
	vstr	d4, [r1]
	.loc	2 51 98 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:51:98
	vfma.f64	d3, d4, d4
.Ltmp205:
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_plus_uconst 3, DW_OP_stack_value] undef
.LBB0_83:
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:nzr <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: te_xcorr:k0 <- $r10
	@DEBUG_VALUE: te_xcorr:U <- $r8
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:nl <- $r11
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 52 10                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:52:10
	ldr	r0, [sp, #100]                  @ 4-byte Reload
	ldr	r5, [sp, #112]                  @ 4-byte Reload
	ldr	r2, [sp, #92]                   @ 4-byte Reload
	str.w	r11, [sp, #36]                  @ 4-byte Spill
	ldr	r4, [sp, #108]                  @ 4-byte Reload
	add.w	lr, r0, r2, lsl #3
	add.w	r1, lr, r10, lsl #3
	.loc	2 0 0 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0
	vsub.f64	d5, d1, d0
.Ltmp206:
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	add.w	r0, r4, r5, lsl #3
.Ltmp207:
	@DEBUG_VALUE: te_xcorr:row <- $r0
	vmov.f64	d10, #-2.000000e+00
	.loc	2 52 10                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:52:10
	str	r0, [sp, #96]                   @ 4-byte Spill
.Ltmp208:
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	.loc	2 0 10                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:10
	rsb.w	r0, r5, #1
	str	r0, [sp, #52]                   @ 4-byte Spill
	.loc	2 52 10                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:52:10
	vldr	d2, [r1]
.Ltmp209:
	@DEBUG_VALUE: te_xcorr:z0 <- $d2
	@DEBUG_VALUE: te_xcorr:k <- 0
	.loc	2 53 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:53:5
	mul	r1, r2, r11
	movw	r2, #65532
	movt	r2, #32767
	sub.w	r0, r12, #3
	lsls	r1, r1, #2
	ands	r2, r5
	add.w	r1, r1, r3, lsl #2
.Ltmp210:
	.loc	2 14 5 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	str	r0, [sp, #32]                   @ 4-byte Spill
	vstr	d2, [sp, #56]                   @ 8-byte Spill
.Ltmp211:
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	.loc	2 53 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:53:5
	add	r1, r8
.Ltmp212:
	.loc	2 14 5 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	adds	r0, r5, #1
	vldr	d6, .LCPI0_10
.Ltmp213:
	.loc	2 53 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:53:5
	str	r0, [sp, #28]                   @ 4-byte Spill
	rsb.w	r9, r2, #0
	vldr	d2, .LCPI0_11
	sub.w	r6, r1, #16
	lsl.w	r0, r11, #2
	str	r0, [sp, #48]                   @ 4-byte Spill
	lsls	r0, r5, #3
	str	r0, [sp, #24]                   @ 4-byte Spill
	sub.w	r0, r4, #32
	movs	r3, #0
	ldr.w	r12, [sp, #44]                  @ 4-byte Reload
.Ltmp214:
	@DEBUG_VALUE: te_xcorr:nzr <- $r12
	.loc	2 0 0 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0
	add.w	r10, r4, r5, lsl #4
.Ltmp215:
	@DEBUG_VALUE: te_xcorr:delay <- $r10
	str	r0, [sp, #16]                   @ 4-byte Spill
.Ltmp216:
	.loc	2 53 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:53:5
	add.w	r0, r0, r5, lsl #3
	str	r0, [sp, #20]                   @ 4-byte Spill
	rsbs	r0, r5, #0
	str	r0, [sp, #40]                   @ 4-byte Spill
	add.w	r0, r4, #8
	str	r0, [sp, #12]                   @ 4-byte Spill
	strd	r10, lr, [sp, #80]              @ 8-byte Folded Spill
	b	.LBB0_86
.Ltmp217:
	.loc	2 0 5                           @ :0:5
.Ltmp218:
	.p2align	3
@ %bb.84:
.LCPI0_10:
	.long	0                               @ double 0
	.long	0
	.p2align	3
.LBB0_85:                               @   in Loop: Header=BB0_86 Depth=1
.Ltmp219:
	@DEBUG_VALUE: Lj <- $r3
	@DEBUG_VALUE: jj <- $lr
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: xc_at:L <- $r3
	vdiv.f64	d0, d13, d12
.Ltmp220:
	@DEBUG_VALUE: y0 <- $d0
	ldr.w	r10, [sp, #80]                  @ 4-byte Reload
	ldr	r6, [sp, #104]                  @ 4-byte Reload
	ldr.w	lr, [sp, #84]                   @ 4-byte Reload
.Ltmp221:
	vdiv.f64	d1, d14, d12
.Ltmp222:
	@DEBUG_VALUE: y1 <- $d1
	.loc	2 76 18                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:76:18
	vmov.f64	d4, d0
	.loc	2 75 43 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:43
	vdiv.f64	d2, d15, d12
.Ltmp223:
	@DEBUG_VALUE: y2 <- $d2
	.loc	2 76 18 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:76:18
	vfma.f64	d4, d1, d10
	.loc	2 77 17 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:77:17
	vsub.f64	d0, d0, d2
.Ltmp224:
	.loc	2 76 29                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:76:29
	vadd.f64	d1, d4, d2
.Ltmp225:
	@DEBUG_VALUE: den <- $d1
	.loc	2 0 29 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:29
	vmov.f64	d4, #5.000000e-01
	.loc	2 77 17 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:77:17
	vabs.f64	d2, d1
.Ltmp226:
	vmul.f64	d0, d0, d4
	vdiv.f64	d0, d0, d1
	vldr	d1, .LCPI0_11
.Ltmp227:
	vcmp.f64	d2, d1
	vmrs	APSR_nzcv, fpscr
	vmov.f64	d2, d1
	vmov.f64	d1, #-5.000000e-01
	vselgt.f64	d0, d0, d6
.Ltmp228:
	@DEBUG_VALUE: delta <- $d0
	.loc	2 78 19                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:78:19
	vcmp.f64	d1, d0
	vmrs	APSR_nzcv, fpscr
	vselgt.f64	d0, d1, d0
.Ltmp229:
	@DEBUG_VALUE: delta <- $d0
	.loc	2 80 21 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:80:21
	vmov	s2, r3
	@DEBUG_VALUE: xc_at:L <- $s2
	ldr	r3, [sp, #100]                  @ 4-byte Reload
.Ltmp230:
	.loc	2 79 19 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:79:19
	vcmp.f64	d0, d4
.Ltmp231:
	.loc	2 80 9 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:80:9
	add.w	r0, r10, r3, lsl #3
.Ltmp232:
	.loc	2 79 19 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:79:19
	vmrs	APSR_nzcv, fpscr
.Ltmp233:
	.loc	2 80 21 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:80:21
	vcvt.f64.s32	d1, s2
.Ltmp234:
	.loc	2 53 27 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:53:27
	add.w	r3, r3, #1
.Ltmp235:
	@DEBUG_VALUE: te_xcorr:k <- $r3
	.loc	2 79 19                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:79:19
	vselgt.f64	d0, d4, d0
.Ltmp236:
	@DEBUG_VALUE: delta <- $d0
	.loc	2 53 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:53:5
	cmp	r3, r12
.Ltmp237:
	.loc	2 80 32                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:80:32
	vadd.f64	d0, d0, d1
.Ltmp238:
	.loc	2 80 41 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:80:41
	vmul.f64	d0, d5, d0
	.loc	2 80 18                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:80:18
	vstr	d0, [r0]
.Ltmp239:
	.loc	2 53 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:53:5
	ldr	r0, [sp, #48]                   @ 4-byte Reload
	add	r6, r0
	beq.w	.LBB0_148
.Ltmp240:
.LBB0_86:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_89 Depth 2
                                        @     Child Loop BB0_98 Depth 2
                                        @     Child Loop BB0_113 Depth 2
                                        @       Child Loop BB0_115 Depth 3
                                        @     Child Loop BB0_128 Depth 2
                                        @     Child Loop BB0_138 Depth 2
                                        @     Child Loop BB0_147 Depth 2
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:mean <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:t <- 0
	@DEBUG_VALUE: te_xcorr:k <- $r3
	.loc	2 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:5
	ldr	r0, [sp, #92]                   @ 4-byte Reload
	adds	r1, r3, r0
.Ltmp241:
	.loc	2 57 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:57:9
	ldr	r2, [sp, #116]                  @ 4-byte Reload
	mul	r1, r1, r11
	cmp	r2, #3
	ldr	r2, [sp, #76]                   @ 4-byte Reload
	add.w	r4, r2, r1, lsl #2
	mov.w	r1, #0
	bhs	.LBB0_88
.Ltmp242:
@ %bb.87:                               @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: te_xcorr:k <- $r3
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:t <- 0
	@DEBUG_VALUE: te_xcorr:mean <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 0 9                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:9
	vmov.f64	d12, d6
	ldr	r5, [sp, #88]                   @ 4-byte Reload
	ldr.w	r8, [sp, #96]                   @ 4-byte Reload
	.loc	2 57 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:57:9
	b	.LBB0_92
.Ltmp243:
	.loc	2 0 9                           @ :0:9
.Ltmp244:
	.p2align	3
.LBB0_88:                               @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: te_xcorr:k <- $r3
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:t <- 0
	@DEBUG_VALUE: te_xcorr:mean <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	vmov.f64	d12, d6
	mov	r2, r6
	ldr	r5, [sp, #88]                   @ 4-byte Reload
	ldr.w	r8, [sp, #96]                   @ 4-byte Reload
.Ltmp245:
	.p2align	3
.LBB0_89:                               @   Parent Loop BB0_86 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	@DEBUG_VALUE: te_xcorr:k <- $r3
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:mean <- $d12
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_consts 18446744073709551612, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_stack_value] $r1
	.loc	2 57 51 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:57:51
	vldr	s26, [r2, #16]
	vldr	s28, [r2, #20]
	.loc	2 57 43 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:57:43
	vcvt.f64.f32	d13, s26
.Ltmp246:
	.loc	2 57 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:57:9
	subs	r1, #4
.Ltmp247:
	cmp	r9, r1
.Ltmp248:
	.loc	2 57 40 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:57:40
	vadd.f64	d12, d12, d13
.Ltmp249:
	@DEBUG_VALUE: te_xcorr:mean <- $d12
	.loc	2 57 43 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:57:43
	vcvt.f64.f32	d13, s28
	.loc	2 57 51                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:57:51
	vldr	s28, [r2, #24]
	.loc	2 57 40 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:57:40
	vadd.f64	d12, d12, d13
.Ltmp250:
	@DEBUG_VALUE: te_xcorr:mean <- $d12
	.loc	2 57 43 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:57:43
	vcvt.f64.f32	d13, s28
	.loc	2 57 51                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:57:51
	vldr	s28, [r2, #28]
	add.w	r2, r2, #16
.Ltmp251:
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_constu 3, DW_OP_or, DW_OP_stack_value] $r1
	.loc	2 57 40 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:57:40
	vadd.f64	d12, d12, d13
.Ltmp252:
	@DEBUG_VALUE: te_xcorr:mean <- $d12
	.loc	2 57 43 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:57:43
	vcvt.f64.f32	d13, s28
	.loc	2 57 40 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:57:40
	vadd.f64	d12, d12, d13
.Ltmp253:
	@DEBUG_VALUE: te_xcorr:mean <- $d12
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_consts 18446744073709551612, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r1
	.loc	2 57 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:57:9
	bne	.LBB0_89
.Ltmp254:
@ %bb.90:                               @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_consts 18446744073709551612, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r1
	@DEBUG_VALUE: te_xcorr:mean <- $d12
	@DEBUG_VALUE: te_xcorr:k <- $r3
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	cbz	r5, .LBB0_95
.Ltmp255:
@ %bb.91:                               @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_consts 18446744073709551612, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r1
	@DEBUG_VALUE: te_xcorr:mean <- $d12
	@DEBUG_VALUE: te_xcorr:k <- $r3
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 0 9 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:9
	rsbs	r1, r1, #0
.Ltmp256:
.LBB0_92:                               @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: te_xcorr:k <- $r3
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:mean <- $d12
	@DEBUG_VALUE: te_xcorr:t <- $r1
	.loc	2 57 51 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:57:51
	add.w	r1, r4, r1, lsl #2
.Ltmp257:
	.loc	2 57 9 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:57:9
	cmp	r5, #1
.Ltmp258:
	.loc	2 57 51                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:57:51
	vldr	s26, [r1]
	.loc	2 57 43                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:57:43
	vcvt.f64.f32	d13, s26
	.loc	2 57 40 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:57:40
	vadd.f64	d12, d12, d13
.Ltmp259:
	@DEBUG_VALUE: te_xcorr:mean <- $d12
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
	.loc	2 57 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:57:9
	beq	.LBB0_95
.Ltmp260:
@ %bb.93:                               @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: te_xcorr:mean <- $d12
	@DEBUG_VALUE: te_xcorr:k <- $r3
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:mean <- $d12
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
	.loc	2 57 51                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:57:51
	vldr	s26, [r1, #4]
.Ltmp261:
	.loc	2 57 9 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:57:9
	cmp	r5, #2
.Ltmp262:
	.loc	2 57 43                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:57:43
	vcvt.f64.f32	d13, s26
	.loc	2 57 40 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:57:40
	vadd.f64	d12, d12, d13
.Ltmp263:
	@DEBUG_VALUE: te_xcorr:mean <- $d12
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_plus_uconst 2, DW_OP_stack_value] undef
	.loc	2 57 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:57:9
	beq	.LBB0_95
.Ltmp264:
@ %bb.94:                               @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: te_xcorr:mean <- $d12
	@DEBUG_VALUE: te_xcorr:k <- $r3
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:mean <- $d12
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_plus_uconst 2, DW_OP_stack_value] undef
	.loc	2 57 51                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:57:51
	vldr	s26, [r1, #8]
	.loc	2 57 43 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:57:43
	vcvt.f64.f32	d13, s26
	.loc	2 57 40                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:57:40
	vadd.f64	d12, d12, d13
.Ltmp265:
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_plus_uconst 3, DW_OP_stack_value] undef
.LBB0_95:                               @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: te_xcorr:k <- $r3
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 58 14 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:58:14
	vldr	d0, [sp, #64]                   @ 8-byte Reload
.Ltmp266:
	.loc	2 59 9 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:9
	ldr	r1, [sp, #116]                  @ 4-byte Reload
	str	r6, [sp, #104]                  @ 4-byte Spill
.Ltmp267:
	.loc	2 58 14 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:58:14
	vdiv.f64	d13, d12, d0
.Ltmp268:
	@DEBUG_VALUE: te_xcorr:mean <- $d13
	@DEBUG_VALUE: te_xcorr:t <- 0
	@DEBUG_VALUE: ek <- 0.000000e+00
	.loc	2 59 9 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:9
	cmp	r1, #3
	bhs	.LBB0_97
.Ltmp269:
@ %bb.96:                               @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: ek <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:mean <- $d13
	@DEBUG_VALUE: te_xcorr:k <- $r3
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:t <- 0
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 0 9                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:9
	movs	r1, #0
	vmov.f64	d12, d6
	.loc	2 59 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:9
	b	.LBB0_101
.Ltmp270:
	.loc	2 0 9                           @ :0:9
.Ltmp271:
	.p2align	3
.LBB0_97:                               @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: ek <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:mean <- $d13
	@DEBUG_VALUE: te_xcorr:k <- $r3
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:t <- 0
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	vmov.f64	d12, d6
	mov	r0, r11
	mov	r11, r3
.Ltmp272:
	@DEBUG_VALUE: te_xcorr:k <- $r11
	@DEBUG_VALUE: te_xcorr:k <- $r11
	movs	r2, #0
	ldr	r3, [sp, #20]                   @ 4-byte Reload
.Ltmp273:
	.p2align	3
.LBB0_98:                               @   Parent Loop BB0_86 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	@DEBUG_VALUE: te_xcorr:k <- $r11
	@DEBUG_VALUE: te_xcorr:mean <- $d13
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_consts 18446744073709551612, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_stack_value] $r2
	@DEBUG_VALUE: ek <- $d12
	.loc	2 59 54 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:54
	vldr	s28, [r6, #16]
	vldr	s30, [r6, #20]
	vldr	s22, [r6, #24]
	vldr	s23, [r6, #28]
	.loc	2 59 46 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:46
	vcvt.f64.f32	d14, s28
.Ltmp274:
	.loc	2 59 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:9
	subs	r2, #4
.Ltmp275:
	.loc	2 59 46                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:46
	vcvt.f64.f32	d15, s30
	.loc	2 59 44 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:44
	add.w	r1, r3, #32
	.loc	2 59 46 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:46
	vcvt.f64.f32	d0, s22
	.loc	2 59 54                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:54
	adds	r6, #16
.Ltmp276:
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_consts 18446744073709551612, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 3, DW_OP_plus, DW_OP_stack_value] $r2
	.loc	2 59 46                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:46
	vcvt.f64.f32	d11, s23
.Ltmp277:
	.loc	2 59 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:9
	cmp	r9, r2
.Ltmp278:
	.loc	2 59 90 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:90
	vsub.f64	d14, d14, d13
	vsub.f64	d15, d15, d13
	vsub.f64	d0, d0, d13
	vsub.f64	d11, d11, d13
	.loc	2 59 101 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:101
	vfma.f64	d12, d14, d14
.Ltmp279:
	@DEBUG_VALUE: ek <- $d12
	.loc	2 59 101                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:101
	vfma.f64	d12, d15, d15
.Ltmp280:
	@DEBUG_VALUE: ek <- $d12
	.loc	2 59 101                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:101
	vfma.f64	d12, d0, d0
.Ltmp281:
	@DEBUG_VALUE: ek <- $d12
	.loc	2 59 101                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:101
	vfma.f64	d12, d11, d11
.Ltmp282:
	@DEBUG_VALUE: ek <- $d12
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_consts 18446744073709551612, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r2
	.loc	2 59 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:44
	vstr	d14, [r3, #32]
	.loc	2 59 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:44
	vstr	d15, [r3, #40]
	.loc	2 59 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:44
	vstr	d0, [r3, #48]
	.loc	2 59 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:44
	vstr	d11, [r3, #56]
	mov	r3, r1
.Ltmp283:
	.loc	2 59 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:9
	bne	.LBB0_98
.Ltmp284:
@ %bb.99:                               @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: ek <- $d12
	@DEBUG_VALUE: te_xcorr:k <- $r11
	@DEBUG_VALUE: te_xcorr:mean <- $d13
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_consts 18446744073709551612, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r2
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	cbz	r5, .LBB0_105
.Ltmp285:
@ %bb.100:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: ek <- $d12
	@DEBUG_VALUE: te_xcorr:k <- $r11
	@DEBUG_VALUE: te_xcorr:mean <- $d13
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_consts 18446744073709551612, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r2
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 0 9 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:9
	rsbs	r1, r2, #0
	mov	r3, r11
	mov	r11, r0
.Ltmp286:
.LBB0_101:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: te_xcorr:mean <- $d13
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:t <- $r1
	@DEBUG_VALUE: ek <- $d12
	.loc	2 59 54 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:54
	add.w	r2, r4, r1, lsl #2
.Ltmp287:
	.loc	2 59 9 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:9
	cmp	r5, #1
.Ltmp288:
	.loc	2 59 54                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:54
	vldr	s0, [r2]
	.loc	2 59 37                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:37
	add.w	r2, r8, r1, lsl #3
	.loc	2 59 46                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:46
	vcvt.f64.f32	d0, s0
	.loc	2 59 90 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:90
	vsub.f64	d0, d0, d13
	.loc	2 59 44 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:44
	vstr	d0, [r2]
	.loc	2 59 101 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:101
	vfma.f64	d12, d0, d0
.Ltmp289:
	@DEBUG_VALUE: ek <- $d12
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r1
	.loc	2 59 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:9
	beq	.LBB0_106
.Ltmp290:
@ %bb.102:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: ek <- $d12
	@DEBUG_VALUE: te_xcorr:mean <- $d13
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r1
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 59 31                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:31
	adds	r2, r1, #1
.Ltmp291:
	@DEBUG_VALUE: te_xcorr:t <- $r2
	@DEBUG_VALUE: ek <- $d12
	.loc	2 0 31 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:31
	mov	r0, r3
.Ltmp292:
	.loc	2 59 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:9
	cmp	r5, #2
.Ltmp293:
	.loc	2 59 54 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:54
	add.w	r3, r4, r2, lsl #2
	.loc	2 59 37                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:37
	add.w	r2, r8, r2, lsl #3
.Ltmp294:
	.loc	2 59 54                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:54
	vldr	s0, [r3]
	.loc	2 59 46                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:46
	vcvt.f64.f32	d0, s0
	.loc	2 59 90 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:90
	vsub.f64	d0, d0, d13
	.loc	2 59 44 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:44
	vstr	d0, [r2]
	.loc	2 59 101 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:101
	vfma.f64	d12, d0, d0
.Ltmp295:
	@DEBUG_VALUE: ek <- $d12
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r1
	.loc	2 59 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:9
	beq	.LBB0_104
.Ltmp296:
@ %bb.103:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: ek <- $d12
	@DEBUG_VALUE: te_xcorr:mean <- $d13
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r1
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 59 31                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:31
	adds	r1, #2
.Ltmp297:
	@DEBUG_VALUE: te_xcorr:t <- $r1
	@DEBUG_VALUE: ek <- $d12
	.loc	2 59 54 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:54
	add.w	r2, r4, r1, lsl #2
	.loc	2 59 37                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:37
	add.w	r1, r8, r1, lsl #3
.Ltmp298:
	.loc	2 59 54                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:54
	vldr	s0, [r2]
	.loc	2 59 46                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:46
	vcvt.f64.f32	d0, s0
	.loc	2 59 90 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:90
	vsub.f64	d0, d0, d13
	.loc	2 59 44 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:44
	vstr	d0, [r1]
	.loc	2 59 101 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:59:101
	vfma.f64	d12, d0, d0
.Ltmp299:
	@DEBUG_VALUE: ek <- $d12
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_plus_uconst 3, DW_OP_stack_value] undef
.LBB0_104:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: ek <- $d12
	@DEBUG_VALUE: te_xcorr:mean <- $d13
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 0 101 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:101
	mov	r3, r0
	b	.LBB0_106
.Ltmp300:
.LBB0_105:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: ek <- $d12
	@DEBUG_VALUE: te_xcorr:k <- $r11
	@DEBUG_VALUE: te_xcorr:mean <- $d13
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:t <- [DW_OP_consts 18446744073709551612, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r2
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	mov	r3, r11
	mov	r11, r0
.Ltmp301:
	.p2align	3
.LBB0_106:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: ek <- $d12
	@DEBUG_VALUE: te_xcorr:mean <- $d13
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 61 14 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:61:14
	add.w	r1, lr, r3, lsl #3
	ldr	r0, [sp, #52]                   @ 4-byte Reload
	.loc	2 61 28 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:61:28
	vldr	d1, [sp, #56]                   @ 8-byte Reload
	str	r3, [sp, #100]                  @ 4-byte Spill
	.loc	2 61 14                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:61:14
	vldr	d0, [r1]
	.loc	2 61 28                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:61:28
	vsub.f64	d0, d0, d1
.Ltmp302:
	@DEBUG_VALUE: dz <- $d0
	.loc	2 62 31                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:62:31
	vmov.f64	d1, #6.000000e+00
	.loc	2 60 23                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:60:23
	vmul.f64	d11, d3, d12
	.loc	2 62 19                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:62:19
	vadd.f64	d12, d0, d0
.Ltmp303:
	.loc	2 62 31                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:62:31
	vdiv.f64	d0, d0, d1
.Ltmp304:
	.loc	2 63 68 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:63:68
	vmov.f64	d1, #2.000000e+00
	.loc	2 62 16                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:62:16
	vcmp.f64	d0, d12
	vmrs	APSR_nzcv, fpscr
	.loc	2 63 16                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:63:16
	vcmp.f64	d12, d0
	.loc	2 62 16                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:62:16
	vselgt.f64	d13, d12, d0
.Ltmp305:
	.loc	2 63 16                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:63:16
	vmrs	APSR_nzcv, fpscr
	.loc	2 60 15 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:60:15
	vsqrt.f64	d11, d11
	.loc	2 63 16 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:63:16
	vselgt.f64	d0, d12, d0
	.loc	2 62 63 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:62:63
	vdiv.f64	d12, d13, d5
	.loc	2 63 63                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:63:63
	vdiv.f64	d0, d0, d5
	.loc	2 62 68 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:62:68
	vadd.f64	d12, d12, d10
.Ltmp306:
	@DEBUG_VALUE: llo <- $d12
	.loc	2 63 68                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:63:68
	vadd.f64	d0, d0, d1
.Ltmp307:
	@DEBUG_VALUE: lhi <- $d0
	.loc	2 64 16                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:64:16
	vcvtp.s32.f64	s24, d12
.Ltmp308:
	.loc	2 64 39                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:64:39
	vcvtm.s32.f64	s0, d0
.Ltmp309:
	.loc	2 64 16                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:64:16
	vmov	r6, s24
.Ltmp310:
	@DEBUG_VALUE: lmin <- $r6
	.loc	2 60 29                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:60:29
	vadd.f64	d12, d11, d2
.Ltmp311:
	@DEBUG_VALUE: nrm <- $d12
	.loc	2 64 39                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:64:39
	vmov	r4, s0
.Ltmp312:
	@DEBUG_VALUE: lmax <- $r4
	.loc	2 65 18                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:65:18
	cmp	r0, r6
	it	gt
	movgt	r6, r0
.Ltmp313:
	@DEBUG_VALUE: lmin <- $r6
	@DEBUG_VALUE: te_xcorr:L <- $r6
	.loc	2 0 18 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:18
	ldr	r0, [sp, #116]                  @ 4-byte Reload
.Ltmp314:
	.loc	2 66 18 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:66:18
	cmp	r4, r0
	it	ge
	movge	r4, r0
.Ltmp315:
	@DEBUG_VALUE: lmax <- $r4
	@DEBUG_VALUE: j <- 0
	@DEBUG_VALUE: best <- -INF
	.loc	2 67 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:67:9
	cmp	r6, r4
	ble	.LBB0_108
.Ltmp316:
@ %bb.107:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: best <- -INF
	@DEBUG_VALUE: j <- 0
	@DEBUG_VALUE: te_xcorr:L <- $r6
	@DEBUG_VALUE: lmax <- $r4
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: lmin <- $r6
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 0 9 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:9
	mov.w	lr, #1
	b	.LBB0_120
.Ltmp317:
	.p2align	3
.LBB0_108:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: best <- -INF
	@DEBUG_VALUE: j <- 0
	@DEBUG_VALUE: te_xcorr:L <- $r6
	@DEBUG_VALUE: lmax <- $r4
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: lmin <- $r6
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 67 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:67:9
	ldr	r0, [sp, #112]                  @ 4-byte Reload
	rsb.w	lr, r6, #2
	adds	r1, r0, r6
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	vldr	d13, .LCPI0_12
	add.w	r8, r0, r6, lsl #3
	movs	r5, #0
	b	.LBB0_113
.Ltmp318:
	.loc	2 0 9                           @ :0:9
.Ltmp319:
	.p2align	3
@ %bb.109:
.LCPI0_11:
	.long	3271095129                      @ double 1.0E-300
	.long	27618847
	.p2align	3
@ %bb.110:
.LCPI0_12:
	.long	0                               @ double -Inf
	.long	4293918720
	.p2align	3
@ %bb.111:
.LCPI0_13:
	.long	0                               @ double 0
	.long	0
	.p2align	3
.LBB0_112:                              @   in Loop: Header=BB0_113 Depth=2
.Ltmp320:
	@DEBUG_VALUE: best <- $d13
	@DEBUG_VALUE: j <- $r5
	@DEBUG_VALUE: te_xcorr:L <- $r6
	@DEBUG_VALUE: lmax <- $r4
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 68 48 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:68:48
	vdiv.f64	d0, d14, d12
.Ltmp321:
	@DEBUG_VALUE: v <- $d0
	.loc	2 69 19                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:69:19
	ldr	r0, [sp, #116]                  @ 4-byte Reload
.Ltmp322:
	.loc	2 67 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:67:9
	adds	r1, #1
	sub.w	lr, lr, #1
	add.w	r8, r8, #8
.Ltmp323:
	.loc	2 69 19                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:69:19
	vcmp.f64	d0, d13
	vmrs	APSR_nzcv, fpscr
	it	gt
	addgt	r5, r0, r6
.Ltmp324:
	@DEBUG_VALUE: j <- $r5
	@DEBUG_VALUE: best <- $d13
	vselgt.f64	d13, d0, d13
.Ltmp325:
	.loc	2 67 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:67:9
	cmp	r6, r4
.Ltmp326:
	.loc	2 67 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:67:36
	add.w	r6, r6, #1
.Ltmp327:
	@DEBUG_VALUE: te_xcorr:L <- $r6
	.loc	2 67 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:67:9
	beq	.LBB0_119
.Ltmp328:
.LBB0_113:                              @   Parent Loop BB0_86 Depth=1
                                        @ =>  This Loop Header: Depth=2
                                        @       Child Loop BB0_115 Depth 3
	@DEBUG_VALUE: te_xcorr:L <- $r6
	@DEBUG_VALUE: lmax <- $r4
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 12 16                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:12:16 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:68:24 ]
	bic.w	r2, r6, r6, asr #31
	@DEBUG_VALUE: te_xcorr:L <- $r6
.Ltmp329:
	@DEBUG_VALUE: j <- $r5
	@DEBUG_VALUE: best <- $d13
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:L <- $r6
	.loc	2 12 14 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:12:14 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:68:24 ]
	rsbs	r3, r6, #0
	.loc	2 12 35 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:12:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:68:24 ]
	ldr	r0, [sp, #112]                  @ 4-byte Reload
.Ltmp330:
	@DEBUG_VALUE: xc_at:n <- $r0
	.loc	2 12 14                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:12:14 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:68:24 ]
	and.w	r3, r3, r6, asr #31
.Ltmp331:
	@DEBUG_VALUE: xc_at:t0 <- $r3
	.loc	2 0 14 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:14
	vmov.f64	d14, d6
	.loc	2 12 35 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:12:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:68:24 ]
	subs	r0, r0, r2
.Ltmp332:
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:t1 <- $r0
	@DEBUG_VALUE: xc_at:s <- 0.000000e+00
	@DEBUG_VALUE: xc_at:t <- $r3
	.loc	2 14 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:68:24 ]
	cmp	r3, r0
	bge	.LBB0_112
.Ltmp333:
@ %bb.114:                              @   in Loop: Header=BB0_113 Depth=2
	@DEBUG_VALUE: xc_at:t <- $r3
	@DEBUG_VALUE: xc_at:s <- 0.000000e+00
	@DEBUG_VALUE: xc_at:t1 <- $r0
	@DEBUG_VALUE: xc_at:t0 <- $r3
	@DEBUG_VALUE: xc_at:L <- $r6
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: best <- $d13
	@DEBUG_VALUE: j <- $r5
	@DEBUG_VALUE: te_xcorr:L <- $r6
	@DEBUG_VALUE: lmax <- $r4
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:5
	movs	r3, #0
.Ltmp334:
	add.w	r0, r2, lr
.Ltmp335:
	sub.w	r3, r3, r2, lsl #1
	ldr	r2, [sp, #108]                  @ 4-byte Reload
	vmov.f64	d14, d6
	add.w	r11, r2, r0, lsl #3
	mov	r2, r1
.Ltmp336:
	.p2align	3
.LBB0_115:                              @   Parent Loop BB0_86 Depth=1
                                        @     Parent Loop BB0_113 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	@DEBUG_VALUE: xc_at:L <- $r6
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: best <- $d13
	@DEBUG_VALUE: j <- $r5
	@DEBUG_VALUE: te_xcorr:L <- $r6
	@DEBUG_VALUE: lmax <- $r4
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: xc_at:s <- $d14
	@DEBUG_VALUE: xc_at:t <- undef
	.loc	2 14 36 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:68:24 ]
	add.w	r12, r11, r8
	.loc	2 14 20 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:68:24 ]
	add.w	r10, r3, r2
	.loc	2 14 49                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:49 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:68:24 ]
	vldr	d11, [r11, #-16]
.Ltmp337:
	.loc	2 14 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:68:24 ]
	cmp.w	r10, #1
.Ltmp338:
	.loc	2 14 36 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:68:24 ]
	vldr	d0, [r12, #-16]
	.loc	2 14 33 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:68:24 ]
	vfma.f64	d14, d0, d11
.Ltmp339:
	@DEBUG_VALUE: xc_at:s <- $d14
	.loc	2 14 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:68:24 ]
	beq	.LBB0_112
.Ltmp340:
@ %bb.116:                              @   in Loop: Header=BB0_115 Depth=3
	@DEBUG_VALUE: xc_at:s <- $d14
	@DEBUG_VALUE: xc_at:L <- $r6
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: best <- $d13
	@DEBUG_VALUE: j <- $r5
	@DEBUG_VALUE: te_xcorr:L <- $r6
	@DEBUG_VALUE: lmax <- $r4
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: xc_at:s <- $d14
	@DEBUG_VALUE: xc_at:t <- undef
	.loc	2 14 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:68:24 ]
	vldr	d0, [r12, #-8]
.Ltmp341:
	.loc	2 14 5 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:68:24 ]
	cmp.w	r10, #2
.Ltmp342:
	.loc	2 14 49                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:49 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:68:24 ]
	vldr	d11, [r11, #-8]
	.loc	2 14 33 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:68:24 ]
	vfma.f64	d14, d0, d11
.Ltmp343:
	@DEBUG_VALUE: xc_at:s <- $d14
	.loc	2 14 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:68:24 ]
	beq	.LBB0_112
.Ltmp344:
@ %bb.117:                              @   in Loop: Header=BB0_115 Depth=3
	@DEBUG_VALUE: xc_at:s <- $d14
	@DEBUG_VALUE: xc_at:L <- $r6
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: best <- $d13
	@DEBUG_VALUE: j <- $r5
	@DEBUG_VALUE: te_xcorr:L <- $r6
	@DEBUG_VALUE: lmax <- $r4
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: xc_at:s <- $d14
	@DEBUG_VALUE: xc_at:t <- undef
	.loc	2 14 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:68:24 ]
	vldr	d0, [r12]
.Ltmp345:
	.loc	2 14 5 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:68:24 ]
	cmp.w	r10, #3
.Ltmp346:
	.loc	2 14 49                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:49 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:68:24 ]
	vldr	d11, [r11]
	.loc	2 14 33 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:68:24 ]
	vfma.f64	d14, d0, d11
.Ltmp347:
	@DEBUG_VALUE: xc_at:s <- $d14
	.loc	2 14 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:68:24 ]
	beq	.LBB0_112
.Ltmp348:
@ %bb.118:                              @   in Loop: Header=BB0_115 Depth=3
	@DEBUG_VALUE: xc_at:s <- $d14
	@DEBUG_VALUE: xc_at:L <- $r6
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: best <- $d13
	@DEBUG_VALUE: j <- $r5
	@DEBUG_VALUE: te_xcorr:L <- $r6
	@DEBUG_VALUE: lmax <- $r4
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: xc_at:s <- $d14
	@DEBUG_VALUE: xc_at:t <- undef
	.loc	2 14 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:68:24 ]
	vldr	d0, [r12, #8]
	.loc	2 14 20 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:68:24 ]
	subs	r2, #4
	.loc	2 14 49                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:49 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:68:24 ]
	vldr	d11, [r11, #8]
	.loc	2 14 20                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:68:24 ]
	adds	r0, r3, r2
	add.w	r11, r11, #32
	.loc	2 14 33 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:68:24 ]
	vfma.f64	d14, d0, d11
.Ltmp349:
	@DEBUG_VALUE: xc_at:s <- $d14
	.loc	2 14 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:68:24 ]
	bne	.LBB0_115
	b	.LBB0_112
.Ltmp350:
	.loc	2 0 5 is_stmt 0                 @ :0:5
.Ltmp351:
	.p2align	3
.LBB0_119:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: j <- $r5
	@DEBUG_VALUE: te_xcorr:L <- $r6
	@DEBUG_VALUE: lmax <- $r4
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	ldr.w	lr, [sp, #32]                   @ 4-byte Reload
	.loc	2 71 14 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:71:14
	cmp	r5, lr
	it	lt
	movlt	lr, r5
	cmp	r5, #0
	ldr.w	r11, [sp, #36]                  @ 4-byte Reload
	ldr.w	r12, [sp, #44]                  @ 4-byte Reload
	it	le
	movle.w	lr, #1
.Ltmp352:
.LBB0_120:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: te_xcorr:L <- $r6
	@DEBUG_VALUE: lmax <- $r4
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: jj <- $lr
	.loc	2 72 17                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:72:17
	ldr	r0, [sp, #116]                  @ 4-byte Reload
	sub.w	r3, lr, r0
.Ltmp353:
	@DEBUG_VALUE: Lj <- $r3
	.loc	2 73 38 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:38
	subs	r1, r3, #1
.Ltmp354:
	@DEBUG_VALUE: xc_at:L <- $r1
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	.loc	2 12 14 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:12:14 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	rsb.w	r5, r3, #1
	cmp	r3, #0
	.loc	2 12 35                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:12:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	bic.w	r2, r1, r1, asr #31
	.loc	2 12 14                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:12:14 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	it	gt
	movgt	r5, #0
.Ltmp355:
	@DEBUG_VALUE: xc_at:t0 <- $r5
	@DEBUG_VALUE: xc_at:t <- $r5
	.loc	2 0 14 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:14
	ldr	r6, [sp, #112]                  @ 4-byte Reload
.Ltmp356:
	ldr.w	r10, [sp, #108]                 @ 4-byte Reload
	vmov.f64	d13, d6
	.loc	2 12 35 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:12:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	subs	r0, r6, r2
.Ltmp357:
	@DEBUG_VALUE: xc_at:t1 <- $r0
	@DEBUG_VALUE: xc_at:s <- 0.000000e+00
	.loc	2 14 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	cmp	r5, r0
	bge	.LBB0_129
.Ltmp358:
@ %bb.121:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: xc_at:s <- 0.000000e+00
	@DEBUG_VALUE: xc_at:t1 <- $r0
	@DEBUG_VALUE: xc_at:t <- $r5
	@DEBUG_VALUE: xc_at:t0 <- $r5
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: xc_at:L <- $r1
	@DEBUG_VALUE: Lj <- $r3
	@DEBUG_VALUE: jj <- $lr
	@DEBUG_VALUE: lmax <- $r4
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	adds	r0, r5, r2
.Ltmp359:
	subs	r0, r6, r0
	ands	r6, r0, #3
	beq	.LBB0_125
.Ltmp360:
@ %bb.122:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: xc_at:s <- 0.000000e+00
	@DEBUG_VALUE: xc_at:t <- $r5
	@DEBUG_VALUE: xc_at:t0 <- $r5
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: xc_at:L <- $r1
	@DEBUG_VALUE: Lj <- $r3
	@DEBUG_VALUE: jj <- $lr
	@DEBUG_VALUE: lmax <- $r4
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 0 0 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	ldr	r0, [sp, #96]                   @ 4-byte Reload
.Ltmp361:
	.loc	2 14 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	cmp	r6, #1
.Ltmp362:
	.loc	2 14 33                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	vmov.f64	d13, d6
.Ltmp363:
	.loc	2 0 0 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	add.w	r4, r0, r1, lsl #3
.Ltmp364:
	@DEBUG_VALUE: xc_at:t <- $r5
	@DEBUG_VALUE: xc_at:s <- 0.000000e+00
	.loc	2 14 27 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:27 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	add.w	r1, r5, #1
.Ltmp365:
	@DEBUG_VALUE: xc_at:t <- $r1
	.loc	2 14 36 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	add.w	r0, r4, r5, lsl #3
	vldr	d0, [r0]
	.loc	2 14 49                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:49 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	add.w	r0, r10, r5, lsl #3
	vldr	d11, [r0]
	.loc	2 14 33 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	vfma.f64	d13, d0, d11
.Ltmp366:
	@DEBUG_VALUE: xc_at:s <- $d13
	.loc	2 14 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	beq	.LBB0_126
.Ltmp367:
@ %bb.123:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: xc_at:s <- $d13
	@DEBUG_VALUE: xc_at:t <- $r1
	@DEBUG_VALUE: xc_at:t0 <- $r5
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: Lj <- $r3
	@DEBUG_VALUE: jj <- $lr
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: xc_at:t <- undef
	@DEBUG_VALUE: xc_at:s <- $d13
	.loc	2 14 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	add.w	r0, r4, r1, lsl #3
.Ltmp368:
	.loc	2 14 5 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	cmp	r6, #2
.Ltmp369:
	.loc	2 14 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	vldr	d0, [r0]
	.loc	2 14 49                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:49 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	add.w	r0, r10, r1, lsl #3
	.loc	2 14 27 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:27 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	add.w	r1, r5, #2
.Ltmp370:
	@DEBUG_VALUE: xc_at:t <- $r1
	.loc	2 14 49 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:49 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	vldr	d11, [r0]
	.loc	2 14 33 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	vfma.f64	d13, d0, d11
.Ltmp371:
	@DEBUG_VALUE: xc_at:s <- $d13
	.loc	2 14 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	beq	.LBB0_126
.Ltmp372:
@ %bb.124:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: xc_at:s <- $d13
	@DEBUG_VALUE: xc_at:t <- $r1
	@DEBUG_VALUE: xc_at:t0 <- $r5
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: Lj <- $r3
	@DEBUG_VALUE: jj <- $lr
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: xc_at:t <- undef
	@DEBUG_VALUE: xc_at:s <- $d13
	.loc	2 14 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	add.w	r0, r4, r1, lsl #3
	vldr	d0, [r0]
	.loc	2 14 49 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:49 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	add.w	r0, r10, r1, lsl #3
	.loc	2 14 27                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:27 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	adds	r1, r5, #3
.Ltmp373:
	@DEBUG_VALUE: xc_at:t <- $r1
	.loc	2 14 49                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:49 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	vldr	d11, [r0]
	.loc	2 14 33 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	vfma.f64	d13, d0, d11
.Ltmp374:
	@DEBUG_VALUE: xc_at:s <- $d13
	.loc	2 0 33 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:33
	b	.LBB0_126
.Ltmp375:
.LBB0_125:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: xc_at:s <- 0.000000e+00
	@DEBUG_VALUE: xc_at:t <- $r5
	@DEBUG_VALUE: xc_at:t0 <- $r5
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: xc_at:L <- $r1
	@DEBUG_VALUE: Lj <- $r3
	@DEBUG_VALUE: jj <- $lr
	@DEBUG_VALUE: lmax <- $r4
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	vmov.f64	d13, d6
	mov	r1, r5
.Ltmp376:
.LBB0_126:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: xc_at:t0 <- $r5
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: Lj <- $r3
	@DEBUG_VALUE: jj <- $lr
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	ldr	r6, [sp, #112]                  @ 4-byte Reload
	.loc	2 14 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	subs	r0, r5, r6
	add	r0, r2
	cmn.w	r0, #4
	bhi	.LBB0_129
.Ltmp377:
@ %bb.127:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: xc_at:t0 <- $r5
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: Lj <- $r3
	@DEBUG_VALUE: jj <- $lr
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	ldr	r0, [sp, #40]                   @ 4-byte Reload
	ldr	r4, [sp, #16]                   @ 4-byte Reload
	add	r0, r1
	add.w	r5, r4, r1, lsl #3
.Ltmp378:
	adds	r1, r0, r2
	movs	r0, #16
	add.w	r2, r0, lr, lsl #3
.Ltmp379:
	.loc	2 0 5                           @ :0:5
.Ltmp380:
	.p2align	3
.LBB0_128:                              @   Parent Loop BB0_86 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: Lj <- $r3
	@DEBUG_VALUE: jj <- $lr
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: xc_at:t <- undef
	@DEBUG_VALUE: xc_at:s <- $d13
	.loc	2 14 36 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	adds	r0, r5, r2
	.loc	2 14 20 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	adds	r1, #4
	.loc	2 14 49                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:49 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	vldr	d9, [r5, #32]
	.loc	2 14 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	vldr	d0, [r0, #16]
	vldr	d11, [r0, #24]
	vldr	d14, [r0, #32]
	vldr	d15, [r0, #40]
	.loc	2 14 49                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:49 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	vldr	d2, [r5, #40]
	vldr	d1, [r5, #48]
	vldr	d4, [r5, #56]
	add.w	r5, r5, #32
	.loc	2 14 33 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	vfma.f64	d13, d0, d9
.Ltmp381:
	@DEBUG_VALUE: xc_at:s <- $d13
	.loc	2 14 33                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	vfma.f64	d13, d11, d2
.Ltmp382:
	@DEBUG_VALUE: xc_at:s <- $d13
	.loc	2 14 33                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	vfma.f64	d13, d14, d1
.Ltmp383:
	@DEBUG_VALUE: xc_at:s <- $d13
	.loc	2 14 33                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	vfma.f64	d13, d15, d4
.Ltmp384:
	@DEBUG_VALUE: xc_at:s <- $d13
	.loc	2 14 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:73:14 ]
	bne	.LBB0_128
.Ltmp385:
.LBB0_129:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: Lj <- $r3
	@DEBUG_VALUE: jj <- $lr
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: y0 <- undef
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:L <- $r3
	.loc	2 12 14                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:12:14 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	rsbs	r0, r3, #0
	.loc	2 12 35                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:12:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	bic.w	r2, r3, r3, asr #31
	vmov.f64	d14, d6
	.loc	2 12 14                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:12:14 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	and.w	r4, r0, r3, asr #31
.Ltmp386:
	@DEBUG_VALUE: xc_at:t0 <- $r4
	.loc	2 12 35                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:12:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	subs	r0, r6, r2
.Ltmp387:
	@DEBUG_VALUE: xc_at:t1 <- $r0
	@DEBUG_VALUE: xc_at:s <- 0.000000e+00
	@DEBUG_VALUE: xc_at:t <- $r4
	.loc	2 14 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	cmp	r4, r0
	bge	.LBB0_139
.Ltmp388:
@ %bb.130:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: xc_at:t <- $r4
	@DEBUG_VALUE: xc_at:s <- 0.000000e+00
	@DEBUG_VALUE: xc_at:t1 <- $r0
	@DEBUG_VALUE: xc_at:t0 <- $r4
	@DEBUG_VALUE: xc_at:L <- $r3
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: Lj <- $r3
	@DEBUG_VALUE: jj <- $lr
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	sub.w	r5, lr, r2, lsl #1
	adds	r0, r5, #1
.Ltmp389:
	ands	r6, r0, #3
	beq	.LBB0_135
.Ltmp390:
@ %bb.131:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: xc_at:t <- $r4
	@DEBUG_VALUE: xc_at:s <- 0.000000e+00
	@DEBUG_VALUE: xc_at:t0 <- $r4
	@DEBUG_VALUE: xc_at:L <- $r3
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: Lj <- $r3
	@DEBUG_VALUE: jj <- $lr
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 0 0 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	ldr	r0, [sp, #96]                   @ 4-byte Reload
.Ltmp391:
	.loc	2 14 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	cmp	r6, #1
.Ltmp392:
	.loc	2 14 33                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	vmov.f64	d14, d6
	.loc	2 14 27                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:27 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	add.w	r1, r4, #1
.Ltmp393:
	@DEBUG_VALUE: xc_at:t <- $r1
	.loc	2 0 0 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	add.w	r8, r0, r3, lsl #3
	@DEBUG_VALUE: xc_at:s <- 0.000000e+00
.Ltmp394:
	@DEBUG_VALUE: xc_at:t <- $r4
	.loc	2 14 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	add.w	r0, r8, r4, lsl #3
	vldr	d0, [r0]
	.loc	2 14 49                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:49 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	add.w	r0, r10, r4, lsl #3
	vldr	d1, [r0]
	.loc	2 14 33 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	vfma.f64	d14, d0, d1
.Ltmp395:
	@DEBUG_VALUE: xc_at:s <- $d14
	.loc	2 14 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	beq	.LBB0_134
.Ltmp396:
@ %bb.132:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: xc_at:s <- $d14
	@DEBUG_VALUE: xc_at:t <- $r4
	@DEBUG_VALUE: xc_at:t0 <- $r4
	@DEBUG_VALUE: xc_at:L <- $r3
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: Lj <- $r3
	@DEBUG_VALUE: jj <- $lr
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: xc_at:s <- $d14
	@DEBUG_VALUE: xc_at:t <- undef
	.loc	2 14 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	add.w	r0, r8, r1, lsl #3
.Ltmp397:
	.loc	2 14 5 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	cmp	r6, #2
.Ltmp398:
	.loc	2 14 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	vldr	d0, [r0]
	.loc	2 14 49                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:49 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	add.w	r0, r10, r1, lsl #3
	.loc	2 14 27 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:27 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	add.w	r1, r4, #2
.Ltmp399:
	@DEBUG_VALUE: xc_at:t <- $r1
	.loc	2 14 49 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:49 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	vldr	d1, [r0]
	.loc	2 14 33 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	vfma.f64	d14, d0, d1
.Ltmp400:
	@DEBUG_VALUE: xc_at:s <- $d14
	.loc	2 14 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	beq	.LBB0_134
.Ltmp401:
@ %bb.133:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: xc_at:s <- $d14
	@DEBUG_VALUE: xc_at:t <- $r1
	@DEBUG_VALUE: xc_at:t0 <- $r4
	@DEBUG_VALUE: xc_at:L <- $r3
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: Lj <- $r3
	@DEBUG_VALUE: jj <- $lr
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: xc_at:s <- $d14
	@DEBUG_VALUE: xc_at:t <- undef
	.loc	2 14 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	add.w	r0, r8, r1, lsl #3
	vldr	d0, [r0]
	.loc	2 14 49 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:49 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	add.w	r0, r10, r1, lsl #3
	.loc	2 14 27                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:27 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	adds	r1, r4, #3
.Ltmp402:
	@DEBUG_VALUE: xc_at:t <- $r1
	.loc	2 14 49                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:49 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	vldr	d1, [r0]
	.loc	2 14 33 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	vfma.f64	d14, d0, d1
.Ltmp403:
	@DEBUG_VALUE: xc_at:s <- $d14
.LBB0_134:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: xc_at:s <- $d14
	@DEBUG_VALUE: xc_at:t0 <- $r4
	@DEBUG_VALUE: xc_at:L <- $r3
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: Lj <- $r3
	@DEBUG_VALUE: jj <- $lr
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 0 33 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:33
	ldr.w	r12, [sp, #44]                  @ 4-byte Reload
	b	.LBB0_136
.Ltmp404:
.LBB0_135:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: xc_at:t <- $r4
	@DEBUG_VALUE: xc_at:s <- 0.000000e+00
	@DEBUG_VALUE: xc_at:t0 <- $r4
	@DEBUG_VALUE: xc_at:L <- $r3
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: Lj <- $r3
	@DEBUG_VALUE: jj <- $lr
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	vmov.f64	d14, d6
	mov	r1, r4
.Ltmp405:
.LBB0_136:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: xc_at:t0 <- $r4
	@DEBUG_VALUE: xc_at:L <- $r3
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: Lj <- $r3
	@DEBUG_VALUE: jj <- $lr
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	ldr	r6, [sp, #112]                  @ 4-byte Reload
	.loc	2 14 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	cmp	r5, #3
	blo	.LBB0_139
.Ltmp406:
@ %bb.137:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: xc_at:t0 <- $r4
	@DEBUG_VALUE: xc_at:L <- $r3
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: Lj <- $r3
	@DEBUG_VALUE: jj <- $lr
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	ldr	r0, [sp, #40]                   @ 4-byte Reload
	lsl.w	r5, lr, #3
	add	r0, r1
	add.w	r1, r10, r1, lsl #3
	add	r2, r0
.Ltmp407:
	.loc	2 0 5                           @ :0:5
.Ltmp408:
	.p2align	3
.LBB0_138:                              @   Parent Loop BB0_86 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	@DEBUG_VALUE: xc_at:L <- $r3
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: Lj <- $r3
	@DEBUG_VALUE: jj <- $lr
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: xc_at:s <- $d14
	@DEBUG_VALUE: xc_at:t <- undef
	.loc	2 14 36 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	adds	r0, r1, r5
	.loc	2 14 20 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	adds	r2, #4
	.loc	2 14 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	add.w	r4, r0, #8
	vldr	d4, [r0, #32]
	vldmia	r4, {d0, d1, d2}
	.loc	2 14 49                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:49 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	vldr	d9, [r1]
	vldr	d11, [r1, #8]
	vldr	d15, [r1, #16]
	vldr	d7, [r1, #24]
	.loc	2 14 20                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	add.w	r1, r1, #32
	.loc	2 14 33 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	vfma.f64	d14, d0, d9
.Ltmp409:
	@DEBUG_VALUE: xc_at:s <- $d14
	.loc	2 14 33                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	vfma.f64	d14, d1, d11
.Ltmp410:
	@DEBUG_VALUE: xc_at:s <- $d14
	.loc	2 14 33                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	vfma.f64	d14, d2, d15
.Ltmp411:
	@DEBUG_VALUE: xc_at:s <- $d14
	.loc	2 14 33                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	vfma.f64	d14, d4, d7
.Ltmp412:
	@DEBUG_VALUE: xc_at:s <- $d14
	.loc	2 14 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:74:14 ]
	bne	.LBB0_138
.Ltmp413:
.LBB0_139:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: Lj <- $r3
	@DEBUG_VALUE: jj <- $lr
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: y0 <- undef
	@DEBUG_VALUE: xc_at:L <- $r3
	@DEBUG_VALUE: y1 <- undef
	.loc	2 75 38 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:38
	adds	r1, r3, #1
.Ltmp414:
	@DEBUG_VALUE: xc_at:L <- $r1
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	.loc	2 12 14 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:12:14 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	mov	r4, r3
	cmp.w	r3, #-1
	it	ge
	movge.w	r4, #-1
	.loc	2 12 35                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:12:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	bic.w	r2, r1, r1, asr #31
	vmov.f64	d15, d6
	.loc	2 12 14                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:12:14 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	mvns	r5, r4
.Ltmp415:
	@DEBUG_VALUE: xc_at:t0 <- $r5
	.loc	2 12 35                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:12:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	subs	r0, r6, r2
.Ltmp416:
	@DEBUG_VALUE: xc_at:t1 <- $r0
	@DEBUG_VALUE: xc_at:s <- 0.000000e+00
	@DEBUG_VALUE: xc_at:t <- $r5
	.loc	2 14 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	cmp	r0, r5
	ble.w	.LBB0_85
.Ltmp417:
@ %bb.140:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: xc_at:t <- $r5
	@DEBUG_VALUE: xc_at:s <- 0.000000e+00
	@DEBUG_VALUE: xc_at:t1 <- $r0
	@DEBUG_VALUE: xc_at:t0 <- $r5
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: xc_at:L <- $r1
	@DEBUG_VALUE: Lj <- $r3
	@DEBUG_VALUE: jj <- $lr
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	ldr	r0, [sp, #28]                   @ 4-byte Reload
.Ltmp418:
	add	r0, r4
	subs	r0, r0, r2
	ands	r6, r0, #3
	beq	.LBB0_144
.Ltmp419:
@ %bb.141:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: xc_at:t <- $r5
	@DEBUG_VALUE: xc_at:s <- 0.000000e+00
	@DEBUG_VALUE: xc_at:t0 <- $r5
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: xc_at:L <- $r1
	@DEBUG_VALUE: Lj <- $r3
	@DEBUG_VALUE: jj <- $lr
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 0 0 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	ldr	r0, [sp, #96]                   @ 4-byte Reload
.Ltmp420:
	.loc	2 14 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	cmp	r6, #1
.Ltmp421:
	.loc	2 14 33                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	vmov.f64	d15, d6
.Ltmp422:
	.loc	2 0 0 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	add.w	r1, r0, r1, lsl #3
.Ltmp423:
	@DEBUG_VALUE: xc_at:s <- 0.000000e+00
	@DEBUG_VALUE: xc_at:t <- $r5
	.loc	2 14 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	add.w	r0, r1, r5, lsl #3
	vldr	d0, [r0]
	.loc	2 14 49                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:49 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	add.w	r0, r10, r5, lsl #3
	.loc	2 14 27 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:27 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	rsb.w	r5, r4, #0
.Ltmp424:
	@DEBUG_VALUE: xc_at:t <- $r5
	.loc	2 14 49 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:49 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	vldr	d1, [r0]
	.loc	2 14 33 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	vfma.f64	d15, d0, d1
.Ltmp425:
	@DEBUG_VALUE: xc_at:s <- $d15
	.loc	2 14 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	beq	.LBB0_145
.Ltmp426:
@ %bb.142:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: xc_at:s <- $d15
	@DEBUG_VALUE: xc_at:t <- $r5
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: Lj <- $r3
	@DEBUG_VALUE: jj <- $lr
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: xc_at:s <- $d15
	@DEBUG_VALUE: xc_at:t <- undef
	.loc	2 14 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	add.w	r0, r1, r5, lsl #3
.Ltmp427:
	.loc	2 14 5 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	cmp	r6, #2
.Ltmp428:
	.loc	2 14 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	vldr	d0, [r0]
	.loc	2 14 49                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:49 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	add.w	r0, r10, r5, lsl #3
	.loc	2 14 27 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:27 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	rsb.w	r5, r4, #1
.Ltmp429:
	@DEBUG_VALUE: xc_at:t <- $r5
	.loc	2 14 49 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:49 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	vldr	d1, [r0]
	.loc	2 14 33 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	vfma.f64	d15, d0, d1
.Ltmp430:
	@DEBUG_VALUE: xc_at:s <- $d15
	.loc	2 14 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	beq	.LBB0_145
.Ltmp431:
@ %bb.143:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: xc_at:s <- $d15
	@DEBUG_VALUE: xc_at:t <- $r5
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: Lj <- $r3
	@DEBUG_VALUE: jj <- $lr
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: xc_at:s <- $d15
	@DEBUG_VALUE: xc_at:t <- undef
	.loc	2 14 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	add.w	r0, r1, r5, lsl #3
	vldr	d0, [r0]
	.loc	2 14 49 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:49 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	add.w	r0, r10, r5, lsl #3
	.loc	2 14 27                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:27 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	rsb.w	r5, r4, #2
.Ltmp432:
	@DEBUG_VALUE: xc_at:t <- $r5
	.loc	2 14 49                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:49 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	vldr	d1, [r0]
	.loc	2 14 33 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	vfma.f64	d15, d0, d1
.Ltmp433:
	@DEBUG_VALUE: xc_at:s <- $d15
	.loc	2 0 33 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:33
	b	.LBB0_145
.Ltmp434:
.LBB0_144:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: xc_at:t <- $r5
	@DEBUG_VALUE: xc_at:s <- 0.000000e+00
	@DEBUG_VALUE: xc_at:t0 <- $r5
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: xc_at:L <- $r1
	@DEBUG_VALUE: Lj <- $r3
	@DEBUG_VALUE: jj <- $lr
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	vmov.f64	d15, d6
.Ltmp435:
.LBB0_145:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: xc_at:t <- $r5
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: Lj <- $r3
	@DEBUG_VALUE: jj <- $lr
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	ldr	r0, [sp, #112]                  @ 4-byte Reload
	.loc	2 14 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	add	r0, r4
	subs	r0, r0, r2
	cmp	r0, #3
	blo.w	.LBB0_85
.Ltmp436:
@ %bb.146:                              @   in Loop: Header=BB0_86 Depth=1
	@DEBUG_VALUE: xc_at:t <- $r5
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: Lj <- $r3
	@DEBUG_VALUE: jj <- $lr
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	ldr	r0, [sp, #40]                   @ 4-byte Reload
	ldr	r1, [sp, #12]                   @ 4-byte Reload
	add	r0, r5
	lsl.w	r6, lr, #3
	add.w	r1, r1, r5, lsl #3
	add	r2, r0
.Ltmp437:
	.loc	2 0 5                           @ :0:5
.Ltmp438:
	.p2align	3
.LBB0_147:                              @   Parent Loop BB0_86 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	@DEBUG_VALUE: xc_at:n <- [DW_OP_plus_uconst 112] [$sp+0]
	@DEBUG_VALUE: xc_at:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: xc_at:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: Lj <- $r3
	@DEBUG_VALUE: jj <- $lr
	@DEBUG_VALUE: nrm <- $d12
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: xc_at:s <- $d15
	@DEBUG_VALUE: xc_at:t <- undef
	.loc	2 14 49 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:49 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	sub.w	r0, r1, #8
	.loc	2 14 20 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	adds	r2, #4
	.loc	2 14 49                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:49 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	vldr	d4, [r1, #16]
	vldmia	r0, {d0, d1, d2}
	.loc	2 14 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	add.w	r0, r1, r6
	.loc	2 14 20                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	add.w	r1, r1, #32
	.loc	2 14 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	vldr	d7, [r0, #8]
	vldr	d9, [r0, #16]
	vldr	d11, [r0, #24]
	vldr	d8, [r0, #32]
	.loc	2 14 33 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	vfma.f64	d15, d7, d0
.Ltmp439:
	@DEBUG_VALUE: xc_at:s <- $d15
	.loc	2 14 33                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	vfma.f64	d15, d9, d1
.Ltmp440:
	@DEBUG_VALUE: xc_at:s <- $d15
	.loc	2 14 33                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	vfma.f64	d15, d11, d2
.Ltmp441:
	@DEBUG_VALUE: xc_at:s <- $d15
	.loc	2 14 33                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	vfma.f64	d15, d8, d4
.Ltmp442:
	@DEBUG_VALUE: xc_at:s <- $d15
	.loc	2 14 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:14:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:75:14 ]
	bne	.LBB0_147
	b	.LBB0_85
.Ltmp443:
.LBB0_148:
	@DEBUG_VALUE: te_xcorr:k <- $r3
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 83 5 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:5
	sub.w	r1, r12, #1
	and	r4, r12, #3
	cmp	r1, #3
	bhs	.LBB0_150
.Ltmp444:
@ %bb.149:
	@DEBUG_VALUE: te_xcorr:k <- $r3
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:5
	vldr	d2, .LCPI0_13
	movs	r2, #0
	vmov.f64	d3, d2
.Ltmp445:
	.loc	2 83 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:5
	b	.LBB0_154
.Ltmp446:
.LBB0_150:
	@DEBUG_VALUE: te_xcorr:k <- $r3
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:dt <- $d5
	@DEBUG_VALUE: te_xcorr:e0 <- $d3
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:dm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:zm <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:5
	vldr	d2, .LCPI0_13
	.loc	2 83 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:5
	movw	r2, #65532
	movs	r6, #0
	movt	r2, #32767
	vmov.f64	d3, d2
.Ltmp447:
	and.w	r2, r2, r12
	rsbs	r3, r2, #0
.Ltmp448:
	.loc	2 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:5
	movs	r2, #0
.Ltmp449:
	.p2align	3
.LBB0_151:                              @ =>This Inner Loop Header: Depth=1
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:zm <- $d2
	@DEBUG_VALUE: te_xcorr:dm <- $d3
	@DEBUG_VALUE: te_xcorr:k <- [DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_stack_value] $r6
	.loc	2 83 39 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:39
	add.w	r5, lr, r6
.Ltmp450:
	@DEBUG_VALUE: te_xcorr:k <- [DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 3, DW_OP_plus, DW_OP_stack_value] $r6
	.loc	2 83 5 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:5
	subs	r2, #4
	cmp	r3, r2
.Ltmp451:
	.loc	2 83 39                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:39
	vldmia	r5, {d0, d1}
	vldr	d4, [r5, #16]
	vldr	d5, [r5, #24]
	.loc	2 83 60                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:60
	add.w	r5, r10, r6
.Ltmp452:
	.loc	2 83 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:5
	add.w	r6, r6, #32
.Ltmp453:
	.loc	2 83 36 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:36
	vadd.f64	d0, d2, d0
.Ltmp454:
	@DEBUG_VALUE: te_xcorr:zm <- $d0
	.loc	2 83 60 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:60
	add.w	r0, r5, #8
	vldr	d2, [r5]
	vldmia	r0, {d6, d7, d8}
	.loc	2 83 57 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:57
	vadd.f64	d2, d3, d2
.Ltmp455:
	@DEBUG_VALUE: te_xcorr:dm <- $d2
	.loc	2 83 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:36
	vadd.f64	d0, d0, d1
.Ltmp456:
	@DEBUG_VALUE: te_xcorr:zm <- $d0
	.loc	2 83 57                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:57
	vadd.f64	d1, d2, d6
.Ltmp457:
	@DEBUG_VALUE: te_xcorr:dm <- $d1
	.loc	2 83 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:36
	vadd.f64	d0, d0, d4
.Ltmp458:
	@DEBUG_VALUE: te_xcorr:zm <- $d0
	.loc	2 83 57                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:57
	vadd.f64	d1, d1, d7
.Ltmp459:
	@DEBUG_VALUE: te_xcorr:dm <- $d1
	.loc	2 83 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:36
	vadd.f64	d2, d0, d5
.Ltmp460:
	@DEBUG_VALUE: te_xcorr:zm <- $d2
	.loc	2 83 57                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:57
	vadd.f64	d3, d1, d8
.Ltmp461:
	@DEBUG_VALUE: te_xcorr:dm <- $d3
	@DEBUG_VALUE: te_xcorr:k <- [DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r6
	.loc	2 83 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:5
	bne	.LBB0_151
.Ltmp462:
@ %bb.152:
	@DEBUG_VALUE: te_xcorr:k <- [DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r6
	@DEBUG_VALUE: te_xcorr:dm <- $d3
	@DEBUG_VALUE: te_xcorr:zm <- $d2
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	cbz	r4, .LBB0_157
.Ltmp463:
@ %bb.153:
	@DEBUG_VALUE: te_xcorr:k <- [DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r6
	@DEBUG_VALUE: te_xcorr:dm <- $d3
	@DEBUG_VALUE: te_xcorr:zm <- $d2
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:5
	rsbs	r2, r2, #0
.Ltmp464:
.LBB0_154:
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:zm <- $d2
	@DEBUG_VALUE: te_xcorr:dm <- $d3
	@DEBUG_VALUE: te_xcorr:k <- $r2
	.loc	2 83 39 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:39
	add.w	r3, lr, r2, lsl #3
.Ltmp465:
	.loc	2 83 5 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:5
	cmp	r4, #1
.Ltmp466:
	.loc	2 83 39                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:39
	vldr	d0, [r3]
	.loc	2 83 60                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:60
	add.w	r3, r10, r2, lsl #3
	.loc	2 83 36 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:36
	vadd.f64	d2, d2, d0
.Ltmp467:
	@DEBUG_VALUE: te_xcorr:zm <- $d2
	.loc	2 83 60 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:60
	vldr	d0, [r3]
	.loc	2 83 57 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:57
	vadd.f64	d3, d3, d0
.Ltmp468:
	@DEBUG_VALUE: te_xcorr:dm <- $d3
	@DEBUG_VALUE: te_xcorr:k <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r2
	.loc	2 83 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:5
	beq	.LBB0_157
.Ltmp469:
@ %bb.155:
	@DEBUG_VALUE: te_xcorr:k <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r2
	@DEBUG_VALUE: te_xcorr:dm <- $d3
	@DEBUG_VALUE: te_xcorr:zm <- $d2
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:zm <- $d2
	@DEBUG_VALUE: te_xcorr:dm <- $d3
	@DEBUG_VALUE: te_xcorr:k <- undef
	.loc	2 83 39                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:39
	adds	r3, r2, #1
.Ltmp470:
	.loc	2 83 5 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:5
	cmp	r4, #2
.Ltmp471:
	.loc	2 83 39                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:39
	add.w	r6, lr, r3, lsl #3
	.loc	2 83 60                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:60
	add.w	r3, r10, r3, lsl #3
	.loc	2 83 39                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:39
	vldr	d0, [r6]
	.loc	2 83 36 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:36
	vadd.f64	d2, d2, d0
.Ltmp472:
	@DEBUG_VALUE: te_xcorr:zm <- $d2
	.loc	2 83 60 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:60
	vldr	d0, [r3]
	.loc	2 83 57 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:57
	vadd.f64	d3, d3, d0
.Ltmp473:
	@DEBUG_VALUE: te_xcorr:dm <- $d3
	@DEBUG_VALUE: te_xcorr:k <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r2
	.loc	2 83 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:5
	beq	.LBB0_157
.Ltmp474:
@ %bb.156:
	@DEBUG_VALUE: te_xcorr:k <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r2
	@DEBUG_VALUE: te_xcorr:dm <- $d3
	@DEBUG_VALUE: te_xcorr:zm <- $d2
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:zm <- $d2
	@DEBUG_VALUE: te_xcorr:dm <- $d3
	@DEBUG_VALUE: te_xcorr:k <- undef
	.loc	2 83 39                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:39
	adds	r2, #2
	add.w	r3, lr, r2, lsl #3
	.loc	2 83 60 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:60
	add.w	r2, r10, r2, lsl #3
	.loc	2 83 39                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:39
	vldr	d0, [r3]
	.loc	2 83 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:36
	vadd.f64	d2, d2, d0
.Ltmp475:
	@DEBUG_VALUE: te_xcorr:zm <- $d2
	.loc	2 83 60                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:60
	vldr	d0, [r2]
	.loc	2 83 57 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:83:57
	vadd.f64	d3, d3, d0
.Ltmp476:
	@DEBUG_VALUE: te_xcorr:k <- [DW_OP_plus_uconst 3, DW_OP_stack_value] undef
.LBB0_157:
	@DEBUG_VALUE: te_xcorr:zm <- $d2
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 84 11 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:84:11
	vmov	s0, r12
.Ltmp477:
	.loc	2 85 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:85:5
	cmp	r1, #3
.Ltmp478:
	.loc	2 84 11 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:84:11
	vcvt.f64.u32	d0, s0
	.loc	2 84 8 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:84:8
	vdiv.f64	d5, d2, d0
.Ltmp479:
	@DEBUG_VALUE: te_xcorr:zm <- $d5
	.loc	2 84 27 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:84:27
	vdiv.f64	d3, d3, d0
.Ltmp480:
	@DEBUG_VALUE: te_xcorr:dm <- $d3
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:k <- 0
	.loc	2 85 5 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:85:5
	bhs	.LBB0_159
.Ltmp481:
@ %bb.158:
	@DEBUG_VALUE: te_xcorr:zm <- $d5
	@DEBUG_VALUE: te_xcorr:dm <- $d3
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:k <- 0
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:5
	vldr	d2, .LCPI0_2
	movs	r2, #0
	vmov.f64	d4, d2
	.loc	2 85 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:85:5
	b	.LBB0_163
.Ltmp482:
.LBB0_159:
	@DEBUG_VALUE: te_xcorr:zm <- $d5
	@DEBUG_VALUE: te_xcorr:dm <- $d3
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:k <- 0
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxy <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:sxx <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:5
	vldr	d2, .LCPI0_2
	.loc	2 85 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:85:5
	movw	r2, #65532
	movs	r6, #0
	movt	r2, #32767
	vmov.f64	d4, d2
	and.w	r2, r2, r12
	rsbs	r3, r2, #0
	movs	r2, #0
.Ltmp483:
	.loc	2 0 5                           @ :0:5
.Ltmp484:
	.p2align	3
.LBB0_160:                              @ =>This Inner Loop Header: Depth=1
	@DEBUG_VALUE: te_xcorr:zm <- $d5
	@DEBUG_VALUE: te_xcorr:dm <- $d3
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:sxx <- $d2
	@DEBUG_VALUE: te_xcorr:sxy <- $d4
	@DEBUG_VALUE: te_xcorr:k <- [DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_stack_value] $r6
	.loc	2 86 22                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:86:22
	add.w	r5, lr, r6
.Ltmp485:
	@DEBUG_VALUE: te_xcorr:k <- [DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 3, DW_OP_plus, DW_OP_stack_value] $r6
	.loc	2 85 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:85:5
	subs	r2, #4
	cmp	r3, r2
.Ltmp486:
	.loc	2 86 22 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:86:22
	vldmia	r5, {d0, d1}
	vldr	d6, [r5, #16]
	vldr	d7, [r5, #24]
	.loc	2 88 23                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:88:23
	add.w	r5, r10, r6
.Ltmp487:
	.loc	2 85 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:85:5
	add.w	r6, r6, #32
.Ltmp488:
	.loc	2 86 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:86:36
	vsub.f64	d0, d0, d5
.Ltmp489:
	@DEBUG_VALUE: dzk <- $d0
	.loc	2 88 23 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:88:23
	vldmia	r5, {d8, d9, d10}
	.loc	2 88 32                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:88:32
	vsub.f64	d8, d8, d3
	.loc	2 87 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:87:13
	vfma.f64	d2, d0, d0
.Ltmp490:
	@DEBUG_VALUE: te_xcorr:sxx <- $d2
	.loc	2 88 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:88:13
	vfma.f64	d4, d0, d8
.Ltmp491:
	@DEBUG_VALUE: te_xcorr:sxy <- $d4
	.loc	2 86 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:86:36
	vsub.f64	d0, d1, d5
.Ltmp492:
	@DEBUG_VALUE: dzk <- $d0
	.loc	2 88 32 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:88:32
	vsub.f64	d1, d9, d3
	.loc	2 87 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:87:13
	vfma.f64	d2, d0, d0
.Ltmp493:
	@DEBUG_VALUE: te_xcorr:sxx <- $d2
	.loc	2 88 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:88:13
	vfma.f64	d4, d0, d1
.Ltmp494:
	@DEBUG_VALUE: te_xcorr:sxy <- $d4
	.loc	2 86 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:86:36
	vsub.f64	d0, d6, d5
.Ltmp495:
	@DEBUG_VALUE: dzk <- $d0
	.loc	2 88 32 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:88:32
	vsub.f64	d1, d10, d3
	.loc	2 88 23                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:88:23
	vldr	d11, [r5, #24]
	.loc	2 87 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:87:13
	vfma.f64	d2, d0, d0
.Ltmp496:
	@DEBUG_VALUE: te_xcorr:sxx <- $d2
	.loc	2 88 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:88:13
	vfma.f64	d4, d0, d1
.Ltmp497:
	@DEBUG_VALUE: te_xcorr:sxy <- $d4
	.loc	2 86 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:86:36
	vsub.f64	d0, d7, d5
.Ltmp498:
	@DEBUG_VALUE: dzk <- $d0
	.loc	2 88 32 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:88:32
	vsub.f64	d1, d11, d3
	.loc	2 87 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:87:13
	vfma.f64	d2, d0, d0
.Ltmp499:
	@DEBUG_VALUE: te_xcorr:sxx <- $d2
	.loc	2 88 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:88:13
	vfma.f64	d4, d0, d1
.Ltmp500:
	@DEBUG_VALUE: te_xcorr:sxy <- $d4
	@DEBUG_VALUE: te_xcorr:k <- [DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r6
	.loc	2 85 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:85:5
	bne	.LBB0_160
.Ltmp501:
@ %bb.161:
	@DEBUG_VALUE: te_xcorr:sxy <- $d4
	@DEBUG_VALUE: te_xcorr:sxx <- $d2
	@DEBUG_VALUE: te_xcorr:zm <- $d5
	@DEBUG_VALUE: te_xcorr:k <- [DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r6
	@DEBUG_VALUE: te_xcorr:dm <- $d3
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	cbz	r4, .LBB0_166
.Ltmp502:
@ %bb.162:
	@DEBUG_VALUE: te_xcorr:sxy <- $d4
	@DEBUG_VALUE: te_xcorr:sxx <- $d2
	@DEBUG_VALUE: te_xcorr:zm <- $d5
	@DEBUG_VALUE: te_xcorr:k <- [DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r6
	@DEBUG_VALUE: te_xcorr:dm <- $d3
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:5
	rsbs	r2, r2, #0
.Ltmp503:
.LBB0_163:
	@DEBUG_VALUE: te_xcorr:zm <- $d5
	@DEBUG_VALUE: te_xcorr:dm <- $d3
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:sxx <- $d2
	@DEBUG_VALUE: te_xcorr:sxy <- $d4
	@DEBUG_VALUE: te_xcorr:k <- $r2
	.loc	2 86 22                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:86:22
	add.w	r3, lr, r2, lsl #3
.Ltmp504:
	.loc	2 85 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:85:5
	cmp	r4, #1
.Ltmp505:
	.loc	2 86 22 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:86:22
	vldr	d0, [r3]
	.loc	2 88 23                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:88:23
	add.w	r3, r10, r2, lsl #3
	.loc	2 86 36 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:86:36
	vsub.f64	d0, d0, d5
.Ltmp506:
	@DEBUG_VALUE: dzk <- $d0
	.loc	2 88 23 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:88:23
	vldr	d1, [r3]
	.loc	2 88 32                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:88:32
	vsub.f64	d1, d1, d3
	.loc	2 87 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:87:13
	vfma.f64	d2, d0, d0
.Ltmp507:
	@DEBUG_VALUE: te_xcorr:sxx <- $d2
	.loc	2 88 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:88:13
	vfma.f64	d4, d0, d1
.Ltmp508:
	@DEBUG_VALUE: te_xcorr:sxy <- $d4
	@DEBUG_VALUE: te_xcorr:k <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r2
	.loc	2 85 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:85:5
	beq	.LBB0_166
.Ltmp509:
@ %bb.164:
	@DEBUG_VALUE: dzk <- $d0
	@DEBUG_VALUE: te_xcorr:sxy <- $d4
	@DEBUG_VALUE: te_xcorr:sxx <- $d2
	@DEBUG_VALUE: te_xcorr:zm <- $d5
	@DEBUG_VALUE: te_xcorr:k <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r2
	@DEBUG_VALUE: te_xcorr:dm <- $d3
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:sxx <- $d2
	@DEBUG_VALUE: te_xcorr:sxy <- $d4
	@DEBUG_VALUE: te_xcorr:k <- undef
	.loc	2 86 22 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:86:22
	adds	r3, r2, #1
.Ltmp510:
	.loc	2 85 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:85:5
	cmp	r4, #2
.Ltmp511:
	.loc	2 86 22 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:86:22
	add.w	r6, lr, r3, lsl #3
	.loc	2 88 23                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:88:23
	add.w	r3, r10, r3, lsl #3
	.loc	2 86 22                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:86:22
	vldr	d0, [r6]
.Ltmp512:
	.loc	2 88 23                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:88:23
	vldr	d1, [r3]
	.loc	2 86 36 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:86:36
	vsub.f64	d0, d0, d5
.Ltmp513:
	@DEBUG_VALUE: dzk <- $d0
	.loc	2 88 32 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:88:32
	vsub.f64	d1, d1, d3
	.loc	2 87 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:87:13
	vfma.f64	d2, d0, d0
.Ltmp514:
	@DEBUG_VALUE: te_xcorr:sxx <- $d2
	.loc	2 88 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:88:13
	vfma.f64	d4, d0, d1
.Ltmp515:
	@DEBUG_VALUE: te_xcorr:sxy <- $d4
	@DEBUG_VALUE: te_xcorr:k <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r2
	.loc	2 85 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:85:5
	beq	.LBB0_166
.Ltmp516:
@ %bb.165:
	@DEBUG_VALUE: dzk <- $d0
	@DEBUG_VALUE: te_xcorr:sxy <- $d4
	@DEBUG_VALUE: te_xcorr:sxx <- $d2
	@DEBUG_VALUE: te_xcorr:zm <- $d5
	@DEBUG_VALUE: te_xcorr:k <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r2
	@DEBUG_VALUE: te_xcorr:dm <- $d3
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:sxx <- $d2
	@DEBUG_VALUE: te_xcorr:sxy <- $d4
	@DEBUG_VALUE: te_xcorr:k <- undef
	.loc	2 86 22 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:86:22
	adds	r2, #2
	add.w	r3, lr, r2, lsl #3
	.loc	2 88 23                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:88:23
	add.w	r2, r10, r2, lsl #3
	.loc	2 86 22                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:86:22
	vldr	d0, [r3]
.Ltmp517:
	.loc	2 88 23                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:88:23
	vldr	d1, [r2]
	.loc	2 86 36 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:86:36
	vsub.f64	d0, d0, d5
.Ltmp518:
	@DEBUG_VALUE: dzk <- $d0
	.loc	2 88 32 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:88:32
	vsub.f64	d1, d1, d3
	.loc	2 87 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:87:13
	vfma.f64	d2, d0, d0
.Ltmp519:
	@DEBUG_VALUE: te_xcorr:sxx <- $d2
	.loc	2 88 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:88:13
	vfma.f64	d4, d0, d1
.Ltmp520:
	@DEBUG_VALUE: te_xcorr:k <- [DW_OP_plus_uconst 3, DW_OP_stack_value] undef
.LBB0_166:
	@DEBUG_VALUE: te_xcorr:sxx <- $d2
	@DEBUG_VALUE: te_xcorr:zm <- $d5
	@DEBUG_VALUE: te_xcorr:dm <- $d3
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 90 17                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:90:17
	vdiv.f64	d4, d4, d2
.Ltmp521:
	@DEBUG_VALUE: te_xcorr:slope <- $d4
	.loc	2 92 5 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:5
	cmp	r1, #3
.Ltmp522:
	.loc	2 91 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:91:13
	vfms.f64	d3, d4, d5
.Ltmp523:
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:k <- 0
	@DEBUG_VALUE: te_xcorr:b0 <- $d3
	.loc	2 92 5 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:5
	bhs	.LBB0_168
.Ltmp524:
@ %bb.167:
	@DEBUG_VALUE: te_xcorr:b0 <- $d3
	@DEBUG_VALUE: te_xcorr:slope <- $d4
	@DEBUG_VALUE: te_xcorr:sxx <- $d2
	@DEBUG_VALUE: te_xcorr:zm <- $d5
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:k <- 0
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:5
	vldr	d5, .LCPI0_2
.Ltmp525:
	movs	r1, #0
	.loc	2 92 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:5
	b	.LBB0_172
.Ltmp526:
.LBB0_168:
	@DEBUG_VALUE: te_xcorr:b0 <- $d3
	@DEBUG_VALUE: te_xcorr:slope <- $d4
	@DEBUG_VALUE: te_xcorr:sxx <- $d2
	@DEBUG_VALUE: te_xcorr:zm <- $d5
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:k <- 0
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:rss <- 0.000000e+00
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	movw	r1, #65532
	movs	r3, #0
	movt	r1, #32767
	and.w	r1, r1, r12
	vldr	d5, .LCPI0_2
.Ltmp527:
	rsbs	r2, r1, #0
	movs	r1, #0
.Ltmp528:
	.loc	2 0 5                           @ :0:5
.Ltmp529:
	.p2align	3
.LBB0_169:                              @ =>This Inner Loop Header: Depth=1
	@DEBUG_VALUE: te_xcorr:b0 <- $d3
	@DEBUG_VALUE: te_xcorr:slope <- $d4
	@DEBUG_VALUE: te_xcorr:sxx <- $d2
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:rss <- $d5
	@DEBUG_VALUE: te_xcorr:k <- [DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_stack_value] $r3
	.loc	2 92 69 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:69
	add.w	r6, lr, r3
.Ltmp530:
	.loc	2 92 5 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:5
	subs	r1, #4
.Ltmp531:
	.loc	2 92 59                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:59
	vmov.f64	d8, d3
.Ltmp532:
	.loc	2 92 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:5
	cmp	r2, r1
.Ltmp533:
	.loc	2 92 69                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:69
	vldmia	r6, {d0, d1}
	vldr	d6, [r6, #16]
	.loc	2 92 59                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:59
	vmov.f64	d11, d3
	.loc	2 92 69                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:69
	vldr	d7, [r6, #24]
	.loc	2 92 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:44
	add.w	r6, r10, r3
.Ltmp534:
	.loc	2 92 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:5
	add.w	r3, r3, #32
.Ltmp535:
	.loc	2 92 59                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:59
	vfma.f64	d8, d4, d0
.Ltmp536:
	@DEBUG_VALUE: te_xcorr:k <- [DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 3, DW_OP_plus, DW_OP_stack_value] $r3
	.loc	2 92 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:44
	vldr	d0, [r6]
	.loc	2 92 53 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:53
	vsub.f64	d0, d0, d8
.Ltmp537:
	@DEBUG_VALUE: r <- $d0
	.loc	2 92 59 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:59
	vfma.f64	d11, d4, d1
	.loc	2 92 89 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:89
	vfma.f64	d5, d0, d0
.Ltmp538:
	@DEBUG_VALUE: te_xcorr:rss <- $d5
	.loc	2 92 59 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:59
	vmov.f64	d0, d3
.Ltmp539:
	vfma.f64	d0, d4, d6
	vmov.f64	d6, d3
	vfma.f64	d6, d4, d7
	.loc	2 92 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:44
	vldr	d9, [r6, #8]
	vldr	d10, [r6, #16]
	vldr	d1, [r6, #24]
	.loc	2 92 53 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:53
	vsub.f64	d8, d9, d11
.Ltmp540:
	@DEBUG_VALUE: r <- $d8
	.loc	2 92 53                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:53
	vsub.f64	d0, d10, d0
.Ltmp541:
	@DEBUG_VALUE: r <- $d0
	.loc	2 92 53                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:53
	vsub.f64	d1, d1, d6
.Ltmp542:
	@DEBUG_VALUE: r <- $d1
	.loc	2 92 89                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:89
	vfma.f64	d5, d8, d8
.Ltmp543:
	@DEBUG_VALUE: te_xcorr:rss <- $d5
	.loc	2 92 89                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:89
	vfma.f64	d5, d0, d0
.Ltmp544:
	@DEBUG_VALUE: te_xcorr:rss <- $d5
	.loc	2 92 89                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:89
	vfma.f64	d5, d1, d1
.Ltmp545:
	@DEBUG_VALUE: te_xcorr:rss <- $d5
	@DEBUG_VALUE: te_xcorr:k <- [DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r3
	.loc	2 92 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:5
	bne	.LBB0_169
.Ltmp546:
@ %bb.170:
	@DEBUG_VALUE: te_xcorr:k <- [DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r3
	@DEBUG_VALUE: te_xcorr:rss <- $d5
	@DEBUG_VALUE: te_xcorr:b0 <- $d3
	@DEBUG_VALUE: te_xcorr:slope <- $d4
	@DEBUG_VALUE: te_xcorr:sxx <- $d2
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	cbz	r4, .LBB0_175
.Ltmp547:
@ %bb.171:
	@DEBUG_VALUE: te_xcorr:k <- [DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r3
	@DEBUG_VALUE: te_xcorr:rss <- $d5
	@DEBUG_VALUE: te_xcorr:b0 <- $d3
	@DEBUG_VALUE: te_xcorr:slope <- $d4
	@DEBUG_VALUE: te_xcorr:sxx <- $d2
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:5
	rsbs	r1, r1, #0
.Ltmp548:
.LBB0_172:
	@DEBUG_VALUE: te_xcorr:b0 <- $d3
	@DEBUG_VALUE: te_xcorr:slope <- $d4
	@DEBUG_VALUE: te_xcorr:sxx <- $d2
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:rss <- $d5
	@DEBUG_VALUE: te_xcorr:k <- $r1
	.loc	2 92 69 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:69
	add.w	r2, lr, r1, lsl #3
.Ltmp549:
	.loc	2 92 5 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:5
	cmp	r4, #1
.Ltmp550:
	.loc	2 92 59                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:59
	vmov.f64	d1, d3
	.loc	2 92 69                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:69
	vldr	d0, [r2]
	.loc	2 92 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:44
	add.w	r2, r10, r1, lsl #3
	.loc	2 92 59                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:59
	vfma.f64	d1, d4, d0
	.loc	2 92 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:44
	vldr	d0, [r2]
	.loc	2 92 53 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:53
	vsub.f64	d0, d0, d1
.Ltmp551:
	@DEBUG_VALUE: r <- $d0
	.loc	2 92 89                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:89
	vfma.f64	d5, d0, d0
.Ltmp552:
	@DEBUG_VALUE: te_xcorr:rss <- $d5
	@DEBUG_VALUE: te_xcorr:k <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r1
	.loc	2 92 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:5
	beq	.LBB0_175
.Ltmp553:
@ %bb.173:
	@DEBUG_VALUE: te_xcorr:k <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r1
	@DEBUG_VALUE: r <- $d0
	@DEBUG_VALUE: te_xcorr:rss <- $d5
	@DEBUG_VALUE: te_xcorr:b0 <- $d3
	@DEBUG_VALUE: te_xcorr:slope <- $d4
	@DEBUG_VALUE: te_xcorr:sxx <- $d2
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:rss <- $d5
	@DEBUG_VALUE: te_xcorr:k <- undef
	.loc	2 92 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:44
	adds	r2, r1, #1
.Ltmp554:
	.loc	2 92 5 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:5
	cmp	r4, #2
.Ltmp555:
	.loc	2 92 59                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:59
	vmov.f64	d1, d3
	.loc	2 92 69                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:69
	add.w	r3, lr, r2, lsl #3
	.loc	2 92 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:44
	add.w	r2, r10, r2, lsl #3
	.loc	2 92 69                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:69
	vldr	d0, [r3]
.Ltmp556:
	.loc	2 92 59                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:59
	vfma.f64	d1, d4, d0
	.loc	2 92 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:44
	vldr	d0, [r2]
	.loc	2 92 53 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:53
	vsub.f64	d0, d0, d1
.Ltmp557:
	@DEBUG_VALUE: r <- $d0
	.loc	2 92 89                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:89
	vfma.f64	d5, d0, d0
.Ltmp558:
	@DEBUG_VALUE: te_xcorr:rss <- $d5
	@DEBUG_VALUE: te_xcorr:k <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r1
	.loc	2 92 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:5
	beq	.LBB0_175
.Ltmp559:
@ %bb.174:
	@DEBUG_VALUE: te_xcorr:k <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r1
	@DEBUG_VALUE: r <- $d0
	@DEBUG_VALUE: te_xcorr:rss <- $d5
	@DEBUG_VALUE: te_xcorr:b0 <- $d3
	@DEBUG_VALUE: te_xcorr:slope <- $d4
	@DEBUG_VALUE: te_xcorr:sxx <- $d2
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:rss <- $d5
	@DEBUG_VALUE: te_xcorr:k <- undef
	.loc	2 92 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:44
	adds	r2, r1, #2
	.loc	2 92 69 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:69
	add.w	r1, lr, r2, lsl #3
	.loc	2 92 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:44
	add.w	r0, r10, r2, lsl #3
	.loc	2 92 69                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:69
	vldr	d0, [r1]
.Ltmp560:
	.loc	2 92 59                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:59
	vfma.f64	d3, d4, d0
.Ltmp561:
	.loc	2 92 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:44
	vldr	d0, [r0]
	.loc	2 92 53                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:53
	vsub.f64	d0, d0, d3
.Ltmp562:
	@DEBUG_VALUE: r <- $d0
	.loc	2 92 89 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:92:89
	vfma.f64	d5, d0, d0
.Ltmp563:
	@DEBUG_VALUE: te_xcorr:k <- [DW_OP_plus_uconst 3, DW_OP_stack_value] undef
.LBB0_175:
	@DEBUG_VALUE: te_xcorr:slope <- $d4
	@DEBUG_VALUE: te_xcorr:sxx <- $d2
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_xcorr:s2 <- undef
	@DEBUG_VALUE: te_xcorr:se <- undef
	.loc	2 96 10                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:96:10
	vmov	r3, r2, d4
	movs	r6, #0
	movt	r6, #32752
	bic	r1, r2, #-2147483648
	rsbs	r0, r3, #0
	sbcs.w	r0, r6, r1
	mov.w	r0, #0
	it	lt
	movlt	r0, #1
	cmp	r2, #0
	mov.w	r2, #0
	it	mi
	movmi	r2, #1
	subs	r5, r3, #1
	eor.w	r6, r6, r1
	sbc	r4, r1, #0
	subs.w	r5, r5, #-1
	movw	r5, #65535
	movt	r5, #15
	sbcs.w	r5, r4, r5
	mov.w	r5, #0
	it	lo
	movlo	r5, #1
	orr.w	r4, r3, r1
	orrs	r3, r6
	clz	r4, r4
	ands	r5, r2
	lsrs	r4, r4, #5
	sub.w	r1, r1, #1048576
	orr.w	r6, r4, r5
	movs	r5, #0
	movt	r5, #32736
	clz	r3, r3
	cmp	r1, r5
	mov.w	r1, #0
	lsr.w	r3, r3, #5
	it	lo
	movlo	r1, #1
	orrs	r3, r6
	orrs	r0, r3
	ands	r1, r2
	orrs	r0, r1
	mov.w	r0, #0
	bne.w	.LBB0_62
.Ltmp564:
@ %bb.176:
	@DEBUG_VALUE: te_xcorr:slope <- $d4
	@DEBUG_VALUE: te_xcorr:sxx <- $d2
	@DEBUG_VALUE: te_xcorr:z0 <- [DW_OP_plus_uconst 56] [$sp+0]
	@DEBUG_VALUE: te_xcorr:row <- [DW_OP_plus_uconst 96] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ref <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: te_xcorr:iz0 <- [DW_OP_plus_uconst 92] [$sp+0]
	@DEBUG_VALUE: te_xcorr:tmp <- [DW_OP_plus_uconst 108] [$sp+0]
	@DEBUG_VALUE: te_xcorr:cc <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_xcorr:lo <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_xcorr:ok <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: te_xcorr:hi <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	2 93 25                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:93:25
	sub.w	r1, r12, #2
	.loc	2 93 16 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:93:16
	vmov	s0, r1
.Ltmp565:
	.loc	2 99 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:99:13
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	vmov.f64	d1, #1.000000e+00
.Ltmp566:
	.loc	2 93 16                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:93:16
	vcvt.f64.u32	d0, s0
	vldr	d3, .LCPI0_6
	.loc	2 93 14 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:93:14
	vdiv.f64	d0, d5, d0
.Ltmp567:
	@DEBUG_VALUE: te_xcorr:s2 <- $d0
	.loc	2 98 47 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:98:47
	vmov.f64	d5, d4
.Ltmp568:
	.loc	2 94 18 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:94:18
	vdiv.f64	d0, d0, d2
.Ltmp569:
	.loc	2 98 25 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:98:25
	vdiv.f64	d2, d1, d4
.Ltmp570:
	@DEBUG_VALUE: cs <- $d2
	.loc	2 94 10                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:94:10
	vsqrt.f64	d0, d0
.Ltmp571:
	@DEBUG_VALUE: te_xcorr:se <- $d0
	.loc	2 98 77                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:98:77
	vfma.f64	d4, d0, d3
.Ltmp572:
	@DEBUG_VALUE: hi_s <- $d4
	.loc	2 0 77 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:0:77
	vldr	d3, .LCPI0_5
	.loc	2 98 47 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:98:47
	vfma.f64	d5, d0, d3
.Ltmp573:
	@DEBUG_VALUE: lo_s <- $d5
	.loc	2 99 19 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:99:19
	vdiv.f64	d0, d1, d4
.Ltmp574:
	.loc	2 100 15 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:100:15
	vcmp.f64	d5, #0
	.loc	2 99 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:99:13
	vstr	d0, [r1]
	.loc	2 100 15                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:100:15
	vmrs	APSR_nzcv, fpscr
	vdiv.f64	d0, d1, d5
	.loc	2 100 13                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:100:13
	ldr	r1, [r7, #8]
	vldr	d1, .LCPI0_7
	.loc	2 100 15                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:100:15
	vselgt.f64	d0, d0, d1
	vmov.f64	d1, #5.000000e-01
	.loc	2 100 13                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:100:13
	vstr	d0, [r1]
	vmov.f64	d0, #6.000000e+00
	.loc	2 101 19                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:101:19
	movs	r1, #0
	vcmp.f64	d2, d1
	vmrs	APSR_nzcv, fpscr
	it	gt
	movgt	r1, #1
	.loc	2 101 26 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:101:26
	vcmp.f64	d2, d0
	vmrs	APSR_nzcv, fpscr
	it	mi
	movmi	r0, #1
	.loc	2 102 15 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:102:15
	vselgt.f64	d0, d0, d2
	.loc	2 101 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:101:26
	ands	r0, r1
	.loc	2 101 13                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:101:13
	ldr	r1, [r7, #12]
	.loc	2 102 15                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:102:15
	vcmp.f64	d1, d2
	vmrs	APSR_nzcv, fpscr
	.loc	2 101 13                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:101:13
	str	r0, [r1]
	.loc	2 102 13                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:102:13
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	.loc	2 102 15                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:102:15
	vselgt.f64	d0, d1, d0
	.loc	2 102 13                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_xcorr.c:102:13
	vstr	d0, [r0]
	b.w	.LBB0_62
.Ltmp575:
	.loc	2 0 13 is_stmt 0                @ :0:13
.Ltmp576:
	.p2align	3
@ %bb.177:
.LCPI0_2:
	.long	0                               @ double 0
	.long	0
.LCPI0_5:
	.long	907371971                       @ double -1.959964
	.long	3221183491
.LCPI0_6:
	.long	907371971                       @ double 1.959964
	.long	1073699843
.LCPI0_7:
	.long	0                               @ double +Inf
	.long	2146435072
.Lfunc_end0:
	.size	te_xcorr, .Lfunc_end0-te_xcorr
	.cfi_endproc
	.fnend
                                        @ -- End function
	.file	3 "D:\\1\\work\\dev\\fibroscan\\cwmwfe\\rf_modulus\\c\\core" "te_core.h"
	.file	4 "D:\\1\\work\\dev\\fibroscan\\cwmwfe\\.venv\\Lib\\site-packages\\ziglang\\lib\\include" "__stddef_size_t.h"
	.section	.debug_loc,"",%progbits
.Ldebug_loc0:
	.long	.Lfunc_begin0-.Lfunc_begin0
	.long	.Ltmp74-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp74-.Lfunc_begin0
	.long	.Ltmp75-.Lfunc_begin0
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	80                              @ DW_OP_reg0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp75-.Lfunc_begin0
	.long	.Ltmp78-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp78-.Lfunc_begin0
	.long	.Ltmp80-.Lfunc_begin0
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	80                              @ DW_OP_reg0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp80-.Lfunc_begin0
	.long	.Ltmp81-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp81-.Lfunc_begin0
	.long	.Ltmp136-.Lfunc_begin0
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	80                              @ DW_OP_reg0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp138-.Lfunc_begin0
	.long	.Ltmp217-.Lfunc_begin0
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	80                              @ DW_OP_reg0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp219-.Lfunc_begin0
	.long	.Ltmp318-.Lfunc_begin0
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	80                              @ DW_OP_reg0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp320-.Lfunc_begin0
	.long	.Ltmp575-.Lfunc_begin0
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	80                              @ DW_OP_reg0
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc1:
	.long	.Lfunc_begin0-.Lfunc_begin0
	.long	.Ltmp72-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp72-.Lfunc_begin0
	.long	.Ltmp75-.Lfunc_begin0
	.short	6                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	3                               @ 3
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp75-.Lfunc_begin0
	.long	.Ltmp80-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp80-.Lfunc_begin0
	.long	.Ltmp133-.Lfunc_begin0
	.short	6                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	3                               @ 3
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc2:
	.long	.Lfunc_begin0-.Lfunc_begin0
	.long	.Ltmp7-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp7-.Lfunc_begin0
	.long	.Ltmp135-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	236                             @ 108
	.byte	0                               @ 
	.long	.Ltmp138-.Lfunc_begin0
	.long	.Ltmp217-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	236                             @ 108
	.byte	0                               @ 
	.long	.Ltmp219-.Lfunc_begin0
	.long	.Ltmp318-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	236                             @ 108
	.byte	0                               @ 
	.long	.Ltmp320-.Lfunc_begin0
	.long	.Ltmp575-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	236                             @ 108
	.byte	0                               @ 
	.long	0
	.long	0
.Ldebug_loc3:
	.long	.Lfunc_begin0-.Lfunc_begin0
	.long	.Ltmp6-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp6-.Lfunc_begin0
	.long	.Ltmp135-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	8                               @ 8
	.long	.Ltmp138-.Lfunc_begin0
	.long	.Ltmp217-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	8                               @ 8
	.long	.Ltmp219-.Lfunc_begin0
	.long	.Ltmp318-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	8                               @ 8
	.long	.Ltmp320-.Lfunc_begin0
	.long	.Ltmp575-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	8                               @ 8
	.long	0
	.long	0
.Ldebug_loc4:
	.long	.Lfunc_begin0-.Lfunc_begin0
	.long	.Ltmp5-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp5-.Lfunc_begin0
	.long	.Ltmp135-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	4                               @ 4
	.long	.Ltmp138-.Lfunc_begin0
	.long	.Ltmp217-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	4                               @ 4
	.long	.Ltmp219-.Lfunc_begin0
	.long	.Ltmp318-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	4                               @ 4
	.long	.Ltmp320-.Lfunc_begin0
	.long	.Ltmp575-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	4                               @ 4
	.long	0
	.long	0
.Ldebug_loc5:
	.long	.Ltmp0-.Lfunc_begin0
	.long	.Ltmp136-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	119                             @ DW_OP_breg7
	.byte	8                               @ 8
	.long	.Ltmp138-.Lfunc_begin0
	.long	.Ltmp217-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	119                             @ DW_OP_breg7
	.byte	8                               @ 8
	.long	.Ltmp219-.Lfunc_begin0
	.long	.Ltmp318-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	119                             @ DW_OP_breg7
	.byte	8                               @ 8
	.long	.Ltmp320-.Lfunc_begin0
	.long	.Ltmp575-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	119                             @ DW_OP_breg7
	.byte	8                               @ 8
	.long	0
	.long	0
.Ldebug_loc6:
	.long	.Ltmp0-.Lfunc_begin0
	.long	.Ltmp136-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	119                             @ DW_OP_breg7
	.byte	12                              @ 12
	.long	.Ltmp138-.Lfunc_begin0
	.long	.Ltmp217-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	119                             @ DW_OP_breg7
	.byte	12                              @ 12
	.long	.Ltmp219-.Lfunc_begin0
	.long	.Ltmp318-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	119                             @ DW_OP_breg7
	.byte	12                              @ 12
	.long	.Ltmp320-.Lfunc_begin0
	.long	.Ltmp575-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	119                             @ DW_OP_breg7
	.byte	12                              @ 12
	.long	0
	.long	0
.Ldebug_loc7:
	.long	.Ltmp1-.Lfunc_begin0
	.long	.Ltmp134-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp138-.Lfunc_begin0
	.long	.Ltmp178-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp178-.Lfunc_begin0
	.long	.Ltmp217-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	.Ltmp219-.Lfunc_begin0
	.long	.Ltmp318-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	.Ltmp320-.Lfunc_begin0
	.long	.Ltmp445-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	.Ltmp446-.Lfunc_begin0
	.long	.Ltmp447-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc8:
	.long	.Ltmp1-.Lfunc_begin0
	.long	.Ltmp134-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp138-.Lfunc_begin0
	.long	.Ltmp217-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp219-.Lfunc_begin0
	.long	.Ltmp318-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp320-.Lfunc_begin0
	.long	.Ltmp449-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp449-.Lfunc_begin0
	.long	.Ltmp454-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	.Ltmp454-.Lfunc_begin0
	.long	.Ltmp460-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp460-.Lfunc_begin0
	.long	.Ltmp479-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	.Ltmp479-.Lfunc_begin0
	.long	.Ltmp525-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	133                             @ 261
	.byte	2                               @ 
	.long	.Ltmp526-.Lfunc_begin0
	.long	.Ltmp527-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	133                             @ 261
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc9:
	.long	.Ltmp1-.Lfunc_begin0
	.long	.Ltmp134-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp138-.Lfunc_begin0
	.long	.Ltmp217-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp219-.Lfunc_begin0
	.long	.Ltmp318-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp320-.Lfunc_begin0
	.long	.Ltmp449-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp449-.Lfunc_begin0
	.long	.Ltmp455-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	.Ltmp455-.Lfunc_begin0
	.long	.Ltmp457-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	.Ltmp457-.Lfunc_begin0
	.long	.Ltmp461-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.long	.Ltmp461-.Lfunc_begin0
	.long	.Ltmp476-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	.Ltmp480-.Lfunc_begin0
	.long	.Ltmp523-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc10:
	.long	.Ltmp1-.Lfunc_begin0
	.long	.Ltmp134-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp138-.Lfunc_begin0
	.long	.Ltmp217-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp219-.Lfunc_begin0
	.long	.Ltmp318-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp320-.Lfunc_begin0
	.long	.Ltmp483-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp483-.Lfunc_begin0
	.long	.Ltmp570-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc11:
	.long	.Ltmp1-.Lfunc_begin0
	.long	.Ltmp134-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp138-.Lfunc_begin0
	.long	.Ltmp217-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp219-.Lfunc_begin0
	.long	.Ltmp318-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp320-.Lfunc_begin0
	.long	.Ltmp483-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp483-.Lfunc_begin0
	.long	.Ltmp520-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	132                             @ 260
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc12:
	.long	.Ltmp1-.Lfunc_begin0
	.long	.Ltmp134-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp138-.Lfunc_begin0
	.long	.Ltmp217-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp219-.Lfunc_begin0
	.long	.Ltmp318-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp320-.Lfunc_begin0
	.long	.Ltmp528-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp528-.Lfunc_begin0
	.long	.Ltmp563-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	133                             @ 261
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc13:
	.long	.Ltmp3-.Lfunc_begin0
	.long	.Ltmp134-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	91                              @ DW_OP_reg11
	.long	.Ltmp138-.Lfunc_begin0
	.long	.Ltmp217-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	91                              @ DW_OP_reg11
	.long	0
	.long	0
.Ldebug_loc14:
	.long	.Ltmp4-.Lfunc_begin0
	.long	.Ltmp70-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp70-.Lfunc_begin0
	.long	.Ltmp135-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	220                             @ 92
	.byte	0                               @ 
	.long	.Ltmp138-.Lfunc_begin0
	.long	.Ltmp217-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	220                             @ 92
	.byte	0                               @ 
	.long	.Ltmp219-.Lfunc_begin0
	.long	.Ltmp318-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	220                             @ 92
	.byte	0                               @ 
	.long	.Ltmp320-.Lfunc_begin0
	.long	.Ltmp575-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	220                             @ 92
	.byte	0                               @ 
	.long	0
	.long	0
.Ldebug_loc15:
	.long	.Ltmp4-.Lfunc_begin0
	.long	.Ltmp19-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp19-.Lfunc_begin0
	.long	.Ltmp25-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	88                              @ DW_OP_reg8
	.long	.Ltmp26-.Lfunc_begin0
	.long	.Ltmp30-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	88                              @ DW_OP_reg8
	.long	.Ltmp31-.Lfunc_begin0
	.long	.Ltmp35-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	88                              @ DW_OP_reg8
	.long	.Ltmp36-.Lfunc_begin0
	.long	.Ltmp40-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	88                              @ DW_OP_reg8
	.long	.Ltmp41-.Lfunc_begin0
	.long	.Ltmp42-.Lfunc_begin0
	.short	18                              @ Loc expr size
	.byte	116                             @ DW_OP_breg4
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	16                              @ 16
	.byte	124                             @ DW_OP_breg12
	.byte	0                               @ 0
	.byte	34                              @ DW_OP_plus
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	32                              @ 32
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp42-.Lfunc_begin0
	.long	.Ltmp59-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	88                              @ DW_OP_reg8
	.long	.Ltmp62-.Lfunc_begin0
	.long	.Ltmp65-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	88                              @ DW_OP_reg8
	.long	0
	.long	0
.Ldebug_loc16:
	.long	.Ltmp7-.Lfunc_begin0
	.long	.Ltmp19-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	0
	.long	0
.Ldebug_loc17:
	.long	.Ltmp7-.Lfunc_begin0
	.long	.Ltmp19-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp19-.Lfunc_begin0
	.long	.Ltmp21-.Lfunc_begin0
	.short	18                              @ Loc expr size
	.byte	116                             @ DW_OP_breg4
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	16                              @ 16
	.byte	124                             @ DW_OP_breg12
	.byte	0                               @ 0
	.byte	34                              @ DW_OP_plus
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	32                              @ 32
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp22-.Lfunc_begin0
	.long	.Ltmp26-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	.Ltmp26-.Lfunc_begin0
	.long	.Ltmp31-.Lfunc_begin0
	.short	18                              @ Loc expr size
	.byte	116                             @ DW_OP_breg4
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	16                              @ 16
	.byte	124                             @ DW_OP_breg12
	.byte	0                               @ 0
	.byte	34                              @ DW_OP_plus
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	32                              @ 32
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	1                               @ 1
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp31-.Lfunc_begin0
	.long	.Ltmp36-.Lfunc_begin0
	.short	18                              @ Loc expr size
	.byte	116                             @ DW_OP_breg4
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	16                              @ 16
	.byte	124                             @ DW_OP_breg12
	.byte	0                               @ 0
	.byte	34                              @ DW_OP_plus
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	32                              @ 32
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	2                               @ 2
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp36-.Lfunc_begin0
	.long	.Ltmp42-.Lfunc_begin0
	.short	18                              @ Loc expr size
	.byte	116                             @ DW_OP_breg4
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	16                              @ 16
	.byte	124                             @ DW_OP_breg12
	.byte	0                               @ 0
	.byte	34                              @ DW_OP_plus
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	32                              @ 32
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	3                               @ 3
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp43-.Lfunc_begin0
	.long	.Ltmp47-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	.Ltmp47-.Lfunc_begin0
	.long	.Ltmp48-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp48-.Lfunc_begin0
	.long	.Ltmp49-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp49-.Lfunc_begin0
	.long	.Ltmp50-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	.Ltmp50-.Lfunc_begin0
	.long	.Ltmp55-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp55-.Lfunc_begin0
	.long	.Ltmp56-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp56-.Lfunc_begin0
	.long	.Ltmp58-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp62-.Lfunc_begin0
	.long	.Ltmp65-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	0
	.long	0
.Ldebug_loc18:
	.long	.Ltmp8-.Lfunc_begin0
	.long	.Ltmp9-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	90                              @ DW_OP_reg10
	.long	.Ltmp9-.Lfunc_begin0
	.long	.Ltmp134-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	232                             @ 104
	.byte	0                               @ 
	.long	.Ltmp138-.Lfunc_begin0
	.long	.Ltmp139-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	232                             @ 104
	.byte	0                               @ 
	.long	.Ltmp139-.Lfunc_begin0
	.long	.Ltmp217-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	88                              @ DW_OP_reg8
	.long	0
	.long	0
.Ldebug_loc19:
	.long	.Ltmp11-.Lfunc_begin0
	.long	.Ltmp14-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc20:
	.long	.Ltmp13-.Lfunc_begin0
	.long	.Ltmp17-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	.Ltmp18-.Lfunc_begin0
	.long	.Ltmp19-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc21:
	.long	.Ltmp69-.Lfunc_begin0
	.long	.Ltmp82-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	91                              @ DW_OP_reg11
	.long	.Ltmp82-.Lfunc_begin0
	.long	.Ltmp133-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	0
	.long	0
.Ldebug_loc22:
	.long	.Ltmp69-.Lfunc_begin0
	.long	.Ltmp75-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp80-.Lfunc_begin0
	.long	.Ltmp82-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp82-.Lfunc_begin0
	.long	.Ltmp88-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp89-.Lfunc_begin0
	.long	.Ltmp92-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp93-.Lfunc_begin0
	.long	.Ltmp94-.Lfunc_begin0
	.short	18                              @ Loc expr size
	.byte	117                             @ DW_OP_breg5
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	16                              @ 16
	.byte	126                             @ DW_OP_breg14
	.byte	0                               @ 0
	.byte	34                              @ DW_OP_plus
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	32                              @ 32
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	2                               @ 2
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp94-.Lfunc_begin0
	.long	.Ltmp97-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp98-.Lfunc_begin0
	.long	.Ltmp99-.Lfunc_begin0
	.short	18                              @ Loc expr size
	.byte	117                             @ DW_OP_breg5
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	16                              @ 16
	.byte	126                             @ DW_OP_breg14
	.byte	0                               @ 0
	.byte	34                              @ DW_OP_plus
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	32                              @ 32
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	3                               @ 3
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp99-.Lfunc_begin0
	.long	.Ltmp102-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp103-.Lfunc_begin0
	.long	.Ltmp104-.Lfunc_begin0
	.short	18                              @ Loc expr size
	.byte	117                             @ DW_OP_breg5
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	16                              @ 16
	.byte	126                             @ DW_OP_breg14
	.byte	0                               @ 0
	.byte	34                              @ DW_OP_plus
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	32                              @ 32
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp104-.Lfunc_begin0
	.long	.Ltmp121-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp124-.Lfunc_begin0
	.long	.Ltmp127-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	0
	.long	0
.Ldebug_loc23:
	.long	.Ltmp70-.Lfunc_begin0
	.long	.Ltmp126-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	94                              @ DW_OP_reg14
	.long	.Ltmp127-.Lfunc_begin0
	.long	.Ltmp132-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	94                              @ DW_OP_reg14
	.long	0
	.long	0
.Ldebug_loc24:
	.long	.Ltmp70-.Lfunc_begin0
	.long	.Ltmp126-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	91                              @ DW_OP_reg11
	.long	.Ltmp127-.Lfunc_begin0
	.long	.Ltmp132-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	91                              @ DW_OP_reg11
	.long	0
	.long	0
.Ldebug_loc25:
	.long	.Ltmp70-.Lfunc_begin0
	.long	.Ltmp126-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp127-.Lfunc_begin0
	.long	.Ltmp132-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	0
	.long	0
.Ldebug_loc26:
	.long	.Ltmp70-.Lfunc_begin0
	.long	.Ltmp72-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp75-.Lfunc_begin0
	.long	.Ltmp80-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc27:
	.long	.Ltmp70-.Lfunc_begin0
	.long	.Ltmp82-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp82-.Lfunc_begin0
	.long	.Ltmp84-.Lfunc_begin0
	.short	18                              @ Loc expr size
	.byte	117                             @ DW_OP_breg5
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	16                              @ 16
	.byte	126                             @ DW_OP_breg14
	.byte	0                               @ 0
	.byte	34                              @ DW_OP_plus
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	32                              @ 32
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp85-.Lfunc_begin0
	.long	.Ltmp89-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	.Ltmp89-.Lfunc_begin0
	.long	.Ltmp94-.Lfunc_begin0
	.short	18                              @ Loc expr size
	.byte	117                             @ DW_OP_breg5
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	16                              @ 16
	.byte	126                             @ DW_OP_breg14
	.byte	0                               @ 0
	.byte	34                              @ DW_OP_plus
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	32                              @ 32
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	1                               @ 1
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp94-.Lfunc_begin0
	.long	.Ltmp99-.Lfunc_begin0
	.short	18                              @ Loc expr size
	.byte	117                             @ DW_OP_breg5
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	16                              @ 16
	.byte	126                             @ DW_OP_breg14
	.byte	0                               @ 0
	.byte	34                              @ DW_OP_plus
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	32                              @ 32
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	2                               @ 2
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp99-.Lfunc_begin0
	.long	.Ltmp104-.Lfunc_begin0
	.short	18                              @ Loc expr size
	.byte	117                             @ DW_OP_breg5
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	16                              @ 16
	.byte	126                             @ DW_OP_breg14
	.byte	0                               @ 0
	.byte	34                              @ DW_OP_plus
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	32                              @ 32
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	3                               @ 3
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp105-.Lfunc_begin0
	.long	.Ltmp110-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	.Ltmp110-.Lfunc_begin0
	.long	.Ltmp111-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp111-.Lfunc_begin0
	.long	.Ltmp112-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	.Ltmp112-.Lfunc_begin0
	.long	.Ltmp120-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp124-.Lfunc_begin0
	.long	.Ltmp126-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	0
	.long	0
.Ldebug_loc28:
	.long	.Ltmp77-.Lfunc_begin0
	.long	.Ltmp80-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	.Ltmp131-.Lfunc_begin0
	.long	.Ltmp134-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	.Ltmp138-.Lfunc_begin0
	.long	.Ltmp174-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	.Ltmp174-.Lfunc_begin0
	.long	.Ltmp214-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	44                              @ 44
	.long	.Ltmp214-.Lfunc_begin0
	.long	.Ltmp217-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	92                              @ DW_OP_reg12
	.long	0
	.long	0
.Ldebug_loc29:
	.long	.Ltmp133-.Lfunc_begin0
	.long	.Ltmp134-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp138-.Lfunc_begin0
	.long	.Ltmp141-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	0
	.long	0
.Ldebug_loc30:
	.long	.Ltmp138-.Lfunc_begin0
	.long	.Ltmp217-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	236                             @ 108
	.byte	0                               @ 
	.long	.Ltmp219-.Lfunc_begin0
	.long	.Ltmp318-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	236                             @ 108
	.byte	0                               @ 
	.long	.Ltmp320-.Lfunc_begin0
	.long	.Ltmp575-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	236                             @ 108
	.byte	0                               @ 
	.long	0
	.long	0
.Ldebug_loc31:
	.long	.Ltmp171-.Lfunc_begin0
	.long	.Ltmp215-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	90                              @ DW_OP_reg10
	.long	0
	.long	0
.Ldebug_loc32:
	.long	.Ltmp138-.Lfunc_begin0
	.long	.Ltmp147-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp147-.Lfunc_begin0
	.long	.Ltmp152-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	.Ltmp152-.Lfunc_begin0
	.long	.Ltmp156-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	.Ltmp156-.Lfunc_begin0
	.long	.Ltmp168-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	.Ltmp175-.Lfunc_begin0
	.long	.Ltmp204-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	132                             @ 260
	.byte	2                               @ 
	.long	.Ltmp240-.Lfunc_begin0
	.long	.Ltmp245-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp245-.Lfunc_begin0
	.long	.Ltmp265-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	140                             @ 268
	.byte	2                               @ 
	.long	.Ltmp268-.Lfunc_begin0
	.long	.Ltmp305-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	141                             @ 269
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc33:
	.long	.Ltmp138-.Lfunc_begin0
	.long	.Ltmp147-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp147-.Lfunc_begin0
	.long	.Ltmp150-.Lfunc_begin0
	.short	9                               @ Loc expr size
	.byte	114                             @ DW_OP_breg2
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	124                             @ -4
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp154-.Lfunc_begin0
	.long	.Ltmp156-.Lfunc_begin0
	.short	5                               @ Loc expr size
	.byte	114                             @ DW_OP_breg2
	.byte	0                               @ 0
	.byte	51                              @ DW_OP_lit3
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp156-.Lfunc_begin0
	.long	.Ltmp159-.Lfunc_begin0
	.short	12                              @ Loc expr size
	.byte	114                             @ DW_OP_breg2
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
	.long	.Ltmp159-.Lfunc_begin0
	.long	.Ltmp160-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp175-.Lfunc_begin0
	.long	.Ltmp178-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp178-.Lfunc_begin0
	.long	.Ltmp181-.Lfunc_begin0
	.short	9                               @ Loc expr size
	.byte	116                             @ DW_OP_breg4
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	124                             @ -4
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp182-.Lfunc_begin0
	.long	.Ltmp188-.Lfunc_begin0
	.short	12                              @ Loc expr size
	.byte	116                             @ DW_OP_breg4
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
	.long	.Ltmp188-.Lfunc_begin0
	.long	.Ltmp192-.Lfunc_begin0
	.short	12                              @ Loc expr size
	.byte	116                             @ DW_OP_breg4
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
	.long	.Ltmp192-.Lfunc_begin0
	.long	.Ltmp195-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp195-.Lfunc_begin0
	.long	.Ltmp197-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	113                             @ DW_OP_breg1
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp197-.Lfunc_begin0
	.long	.Ltmp199-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp200-.Lfunc_begin0
	.long	.Ltmp202-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	113                             @ DW_OP_breg1
	.byte	2                               @ 2
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp202-.Lfunc_begin0
	.long	.Ltmp203-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp240-.Lfunc_begin0
	.long	.Ltmp245-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp245-.Lfunc_begin0
	.long	.Ltmp247-.Lfunc_begin0
	.short	9                               @ Loc expr size
	.byte	113                             @ DW_OP_breg1
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	124                             @ -4
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp251-.Lfunc_begin0
	.long	.Ltmp253-.Lfunc_begin0
	.short	5                               @ Loc expr size
	.byte	113                             @ DW_OP_breg1
	.byte	0                               @ 0
	.byte	51                              @ DW_OP_lit3
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp253-.Lfunc_begin0
	.long	.Ltmp256-.Lfunc_begin0
	.short	12                              @ Loc expr size
	.byte	113                             @ DW_OP_breg1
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
	.long	.Ltmp256-.Lfunc_begin0
	.long	.Ltmp257-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp268-.Lfunc_begin0
	.long	.Ltmp273-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp273-.Lfunc_begin0
	.long	.Ltmp275-.Lfunc_begin0
	.short	9                               @ Loc expr size
	.byte	114                             @ DW_OP_breg2
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	124                             @ -4
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp276-.Lfunc_begin0
	.long	.Ltmp282-.Lfunc_begin0
	.short	12                              @ Loc expr size
	.byte	114                             @ DW_OP_breg2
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
	.long	.Ltmp282-.Lfunc_begin0
	.long	.Ltmp286-.Lfunc_begin0
	.short	12                              @ Loc expr size
	.byte	114                             @ DW_OP_breg2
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
	.long	.Ltmp286-.Lfunc_begin0
	.long	.Ltmp289-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp289-.Lfunc_begin0
	.long	.Ltmp291-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	113                             @ DW_OP_breg1
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp291-.Lfunc_begin0
	.long	.Ltmp294-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp295-.Lfunc_begin0
	.long	.Ltmp297-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	113                             @ DW_OP_breg1
	.byte	2                               @ 2
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp297-.Lfunc_begin0
	.long	.Ltmp298-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp300-.Lfunc_begin0
	.long	.Ltmp301-.Lfunc_begin0
	.short	12                              @ Loc expr size
	.byte	114                             @ DW_OP_breg2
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
	.long	0
	.long	0
.Ldebug_loc34:
	.long	.Ltmp207-.Lfunc_begin0
	.long	.Ltmp208-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp208-.Lfunc_begin0
	.long	.Ltmp217-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	224                             @ 96
	.byte	0                               @ 
	.long	.Ltmp219-.Lfunc_begin0
	.long	.Ltmp318-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	224                             @ 96
	.byte	0                               @ 
	.long	.Ltmp320-.Lfunc_begin0
	.long	.Ltmp575-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	224                             @ 96
	.byte	0                               @ 
	.long	0
	.long	0
.Ldebug_loc35:
	.long	.Ltmp215-.Lfunc_begin0
	.long	.Ltmp217-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	90                              @ DW_OP_reg10
	.long	0
	.long	0
.Ldebug_loc36:
	.long	.Ltmp206-.Lfunc_begin0
	.long	.Ltmp217-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	133                             @ 261
	.byte	2                               @ 
	.long	.Ltmp219-.Lfunc_begin0
	.long	.Ltmp318-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	133                             @ 261
	.byte	2                               @ 
	.long	.Ltmp320-.Lfunc_begin0
	.long	.Ltmp449-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	133                             @ 261
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc37:
	.long	.Ltmp209-.Lfunc_begin0
	.long	.Ltmp211-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	.Ltmp211-.Lfunc_begin0
	.long	.Ltmp217-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	56                              @ 56
	.long	.Ltmp219-.Lfunc_begin0
	.long	.Ltmp318-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	56                              @ 56
	.long	.Ltmp320-.Lfunc_begin0
	.long	.Ltmp575-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	56                              @ 56
	.long	0
	.long	0
.Ldebug_loc38:
	.long	.Ltmp209-.Lfunc_begin0
	.long	.Ltmp217-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp235-.Lfunc_begin0
	.long	.Ltmp272-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp272-.Lfunc_begin0
	.long	.Ltmp286-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	91                              @ DW_OP_reg11
	.long	.Ltmp300-.Lfunc_begin0
	.long	.Ltmp301-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	91                              @ DW_OP_reg11
	.long	.Ltmp443-.Lfunc_begin0
	.long	.Ltmp448-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp449-.Lfunc_begin0
	.long	.Ltmp450-.Lfunc_begin0
	.short	9                               @ Loc expr size
	.byte	118                             @ DW_OP_breg6
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	32                              @ 32
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp450-.Lfunc_begin0
	.long	.Ltmp453-.Lfunc_begin0
	.short	12                              @ Loc expr size
	.byte	118                             @ DW_OP_breg6
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	32                              @ 32
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	3                               @ 3
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp461-.Lfunc_begin0
	.long	.Ltmp464-.Lfunc_begin0
	.short	12                              @ Loc expr size
	.byte	118                             @ DW_OP_breg6
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	32                              @ 32
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp464-.Lfunc_begin0
	.long	.Ltmp468-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp468-.Lfunc_begin0
	.long	.Ltmp469-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	114                             @ DW_OP_breg2
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp473-.Lfunc_begin0
	.long	.Ltmp474-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	114                             @ DW_OP_breg2
	.byte	2                               @ 2
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp480-.Lfunc_begin0
	.long	.Ltmp483-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp483-.Lfunc_begin0
	.long	.Ltmp485-.Lfunc_begin0
	.short	9                               @ Loc expr size
	.byte	118                             @ DW_OP_breg6
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	32                              @ 32
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp485-.Lfunc_begin0
	.long	.Ltmp488-.Lfunc_begin0
	.short	12                              @ Loc expr size
	.byte	118                             @ DW_OP_breg6
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	32                              @ 32
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	3                               @ 3
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp500-.Lfunc_begin0
	.long	.Ltmp503-.Lfunc_begin0
	.short	12                              @ Loc expr size
	.byte	118                             @ DW_OP_breg6
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	32                              @ 32
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp503-.Lfunc_begin0
	.long	.Ltmp508-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp508-.Lfunc_begin0
	.long	.Ltmp509-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	114                             @ DW_OP_breg2
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp515-.Lfunc_begin0
	.long	.Ltmp516-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	114                             @ DW_OP_breg2
	.byte	2                               @ 2
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp523-.Lfunc_begin0
	.long	.Ltmp528-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp528-.Lfunc_begin0
	.long	.Ltmp535-.Lfunc_begin0
	.short	9                               @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	32                              @ 32
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp536-.Lfunc_begin0
	.long	.Ltmp545-.Lfunc_begin0
	.short	12                              @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	32                              @ 32
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	3                               @ 3
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp545-.Lfunc_begin0
	.long	.Ltmp548-.Lfunc_begin0
	.short	12                              @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	32                              @ 32
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp548-.Lfunc_begin0
	.long	.Ltmp552-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp552-.Lfunc_begin0
	.long	.Ltmp553-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	113                             @ DW_OP_breg1
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp558-.Lfunc_begin0
	.long	.Ltmp559-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	113                             @ DW_OP_breg1
	.byte	2                               @ 2
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc39:
	.long	.Ltmp219-.Lfunc_begin0
	.long	.Ltmp230-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp353-.Lfunc_begin0
	.long	.Ltmp443-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	0
	.long	0
.Ldebug_loc40:
	.long	.Ltmp219-.Lfunc_begin0
	.long	.Ltmp221-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	94                              @ DW_OP_reg14
	.long	.Ltmp352-.Lfunc_begin0
	.long	.Ltmp443-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	94                              @ DW_OP_reg14
	.long	0
	.long	0
.Ldebug_loc41:
	.long	.Ltmp219-.Lfunc_begin0
	.long	.Ltmp240-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	140                             @ 268
	.byte	2                               @ 
	.long	.Ltmp311-.Lfunc_begin0
	.long	.Ltmp318-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	140                             @ 268
	.byte	2                               @ 
	.long	.Ltmp320-.Lfunc_begin0
	.long	.Ltmp443-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	140                             @ 268
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc42:
	.long	.Ltmp220-.Lfunc_begin0
	.long	.Ltmp224-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc43:
	.long	.Ltmp222-.Lfunc_begin0
	.long	.Ltmp225-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc44:
	.long	.Ltmp223-.Lfunc_begin0
	.long	.Ltmp226-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc45:
	.long	.Ltmp225-.Lfunc_begin0
	.long	.Ltmp227-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc46:
	.long	.Ltmp228-.Lfunc_begin0
	.long	.Ltmp238-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc47:
	.long	.Ltmp268-.Lfunc_begin0
	.long	.Ltmp273-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp273-.Lfunc_begin0
	.long	.Ltmp303-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	140                             @ 268
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc48:
	.long	.Ltmp302-.Lfunc_begin0
	.long	.Ltmp304-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc49:
	.long	.Ltmp306-.Lfunc_begin0
	.long	.Ltmp308-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	140                             @ 268
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc50:
	.long	.Ltmp307-.Lfunc_begin0
	.long	.Ltmp309-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc51:
	.long	.Ltmp310-.Lfunc_begin0
	.long	.Ltmp318-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	0
	.long	0
.Ldebug_loc52:
	.long	.Ltmp312-.Lfunc_begin0
	.long	.Ltmp318-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	.Ltmp320-.Lfunc_begin0
	.long	.Ltmp364-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	.Ltmp375-.Lfunc_begin0
	.long	.Ltmp376-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	0
	.long	0
.Ldebug_loc53:
	.long	.Ltmp313-.Lfunc_begin0
	.long	.Ltmp318-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	.Ltmp320-.Lfunc_begin0
	.long	.Ltmp356-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	0
	.long	0
.Ldebug_loc54:
	.long	.Ltmp315-.Lfunc_begin0
	.long	.Ltmp318-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp320-.Lfunc_begin0
	.long	.Ltmp328-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp329-.Lfunc_begin0
	.long	.Ltmp352-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	0
	.long	0
.Ldebug_loc55:
	.long	.Ltmp315-.Lfunc_begin0
	.long	.Ltmp318-.Lfunc_begin0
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
	.byte	255 @ ÿ
	.long	.Ltmp320-.Lfunc_begin0
	.long	.Ltmp325-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	141                             @ 269
	.byte	2                               @ 
	.long	.Ltmp329-.Lfunc_begin0
	.long	.Ltmp350-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	141                             @ 269
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc56:
	.long	.Ltmp321-.Lfunc_begin0
	.long	.Ltmp328-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc57:
	.long	.Ltmp329-.Lfunc_begin0
	.long	.Ltmp350-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	224                             @ 96
	.byte	0                               @ 
	.long	0
	.long	0
.Ldebug_loc58:
	.long	.Ltmp329-.Lfunc_begin0
	.long	.Ltmp350-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	236                             @ 108
	.byte	0                               @ 
	.long	0
	.long	0
.Ldebug_loc59:
	.long	.Ltmp329-.Lfunc_begin0
	.long	.Ltmp330-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	240                             @ 112
	.byte	0                               @ 
	.long	.Ltmp330-.Lfunc_begin0
	.long	.Ltmp332-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp332-.Lfunc_begin0
	.long	.Ltmp350-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	240                             @ 112
	.byte	0                               @ 
	.long	0
	.long	0
.Ldebug_loc60:
	.long	.Ltmp329-.Lfunc_begin0
	.long	.Ltmp350-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	0
	.long	0
.Ldebug_loc61:
	.long	.Ltmp331-.Lfunc_begin0
	.long	.Ltmp334-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	0
	.long	0
.Ldebug_loc62:
	.long	.Ltmp332-.Lfunc_begin0
	.long	.Ltmp335-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	0
	.long	0
.Ldebug_loc63:
	.long	.Ltmp332-.Lfunc_begin0
	.long	.Ltmp336-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp336-.Lfunc_begin0
	.long	.Ltmp350-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	142                             @ 270
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc64:
	.long	.Ltmp332-.Lfunc_begin0
	.long	.Ltmp334-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	0
	.long	0
.Ldebug_loc65:
	.long	.Ltmp354-.Lfunc_begin0
	.long	.Ltmp365-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp375-.Lfunc_begin0
	.long	.Ltmp376-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	0
	.long	0
.Ldebug_loc66:
	.long	.Ltmp355-.Lfunc_begin0
	.long	.Ltmp378-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	0
	.long	0
.Ldebug_loc67:
	.long	.Ltmp355-.Lfunc_begin0
	.long	.Ltmp365-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp365-.Lfunc_begin0
	.long	.Ltmp367-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp370-.Lfunc_begin0
	.long	.Ltmp372-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp373-.Lfunc_begin0
	.long	.Ltmp375-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp375-.Lfunc_begin0
	.long	.Ltmp376-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	0
	.long	0
.Ldebug_loc68:
	.long	.Ltmp357-.Lfunc_begin0
	.long	.Ltmp359-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	0
	.long	0
.Ldebug_loc69:
	.long	.Ltmp357-.Lfunc_begin0
	.long	.Ltmp366-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp366-.Lfunc_begin0
	.long	.Ltmp375-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	141                             @ 269
	.byte	2                               @ 
	.long	.Ltmp375-.Lfunc_begin0
	.long	.Ltmp376-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp379-.Lfunc_begin0
	.long	.Ltmp385-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	141                             @ 269
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc70:
	.long	.Ltmp386-.Lfunc_begin0
	.long	.Ltmp407-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	0
	.long	0
.Ldebug_loc71:
	.long	.Ltmp387-.Lfunc_begin0
	.long	.Ltmp389-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	0
	.long	0
.Ldebug_loc72:
	.long	.Ltmp387-.Lfunc_begin0
	.long	.Ltmp395-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp395-.Lfunc_begin0
	.long	.Ltmp404-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	142                             @ 270
	.byte	2                               @ 
	.long	.Ltmp404-.Lfunc_begin0
	.long	.Ltmp405-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp407-.Lfunc_begin0
	.long	.Ltmp413-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	142                             @ 270
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc73:
	.long	.Ltmp387-.Lfunc_begin0
	.long	.Ltmp393-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	.Ltmp393-.Lfunc_begin0
	.long	.Ltmp394-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp394-.Lfunc_begin0
	.long	.Ltmp396-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	.Ltmp399-.Lfunc_begin0
	.long	.Ltmp401-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp402-.Lfunc_begin0
	.long	.Ltmp403-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp404-.Lfunc_begin0
	.long	.Ltmp405-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	0
	.long	0
.Ldebug_loc74:
	.long	.Ltmp414-.Lfunc_begin0
	.long	.Ltmp423-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp434-.Lfunc_begin0
	.long	.Ltmp435-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	0
	.long	0
.Ldebug_loc75:
	.long	.Ltmp414-.Lfunc_begin0
	.long	.Ltmp443-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	224                             @ 96
	.byte	0                               @ 
	.long	0
	.long	0
.Ldebug_loc76:
	.long	.Ltmp414-.Lfunc_begin0
	.long	.Ltmp443-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	236                             @ 108
	.byte	0                               @ 
	.long	0
	.long	0
.Ldebug_loc77:
	.long	.Ltmp414-.Lfunc_begin0
	.long	.Ltmp443-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	240                             @ 112
	.byte	0                               @ 
	.long	0
	.long	0
.Ldebug_loc78:
	.long	.Ltmp415-.Lfunc_begin0
	.long	.Ltmp424-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp434-.Lfunc_begin0
	.long	.Ltmp435-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	0
	.long	0
.Ldebug_loc79:
	.long	.Ltmp416-.Lfunc_begin0
	.long	.Ltmp418-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	0
	.long	0
.Ldebug_loc80:
	.long	.Ltmp416-.Lfunc_begin0
	.long	.Ltmp425-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp425-.Lfunc_begin0
	.long	.Ltmp434-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	143                             @ 271
	.byte	2                               @ 
	.long	.Ltmp434-.Lfunc_begin0
	.long	.Ltmp435-.Lfunc_begin0
	.short	10                              @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	8                               @ 8
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp437-.Lfunc_begin0
	.long	.Ltmp443-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	143                             @ 271
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc81:
	.long	.Ltmp416-.Lfunc_begin0
	.long	.Ltmp426-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp429-.Lfunc_begin0
	.long	.Ltmp431-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp432-.Lfunc_begin0
	.long	.Ltmp437-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	0
	.long	0
.Ldebug_loc82:
	.long	.Ltmp489-.Lfunc_begin0
	.long	.Ltmp501-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp506-.Lfunc_begin0
	.long	.Ltmp512-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp513-.Lfunc_begin0
	.long	.Ltmp517-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp518-.Lfunc_begin0
	.long	.Ltmp520-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc83:
	.long	.Ltmp521-.Lfunc_begin0
	.long	.Ltmp572-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	132                             @ 260
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc84:
	.long	.Ltmp523-.Lfunc_begin0
	.long	.Ltmp561-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc85:
	.long	.Ltmp537-.Lfunc_begin0
	.long	.Ltmp539-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp540-.Lfunc_begin0
	.long	.Ltmp541-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	136                             @ 264
	.byte	2                               @ 
	.long	.Ltmp541-.Lfunc_begin0
	.long	.Ltmp542-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp542-.Lfunc_begin0
	.long	.Ltmp546-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.long	.Ltmp551-.Lfunc_begin0
	.long	.Ltmp556-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp557-.Lfunc_begin0
	.long	.Ltmp560-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp562-.Lfunc_begin0
	.long	.Ltmp563-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc86:
	.long	.Ltmp567-.Lfunc_begin0
	.long	.Ltmp569-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc87:
	.long	.Ltmp571-.Lfunc_begin0
	.long	.Ltmp574-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc88:
	.long	.Ltmp570-.Lfunc_begin0
	.long	.Ltmp575-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc89:
	.long	.Ltmp572-.Lfunc_begin0
	.long	.Ltmp575-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	132                             @ 260
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc90:
	.long	.Ltmp573-.Lfunc_begin0
	.long	.Ltmp575-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	133                             @ 261
	.byte	2                               @ 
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
	.byte	18                              @ DW_AT_high_pc
	.byte	6                               @ DW_FORM_data4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	2                               @ Abbreviation Code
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
	.byte	3                               @ Abbreviation Code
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
	.byte	4                               @ Abbreviation Code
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
	.byte	32                              @ DW_AT_inline
	.byte	11                              @ DW_FORM_data1
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	5                               @ Abbreviation Code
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
	.byte	6                               @ Abbreviation Code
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
	.byte	7                               @ Abbreviation Code
	.byte	15                              @ DW_TAG_pointer_type
	.byte	0                               @ DW_CHILDREN_no
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	8                               @ Abbreviation Code
	.byte	38                              @ DW_TAG_const_type
	.byte	0                               @ DW_CHILDREN_no
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	9                               @ Abbreviation Code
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
	.byte	10                              @ Abbreviation Code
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
	.byte	11                              @ Abbreviation Code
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
	.byte	12                              @ Abbreviation Code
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
	.byte	13                              @ Abbreviation Code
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
	.byte	14                              @ Abbreviation Code
	.byte	5                               @ DW_TAG_formal_parameter
	.byte	0                               @ DW_CHILDREN_no
	.byte	2                               @ DW_AT_location
	.byte	23                              @ DW_FORM_sec_offset
	.byte	49                              @ DW_AT_abstract_origin
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	15                              @ Abbreviation Code
	.byte	52                              @ DW_TAG_variable
	.byte	0                               @ DW_CHILDREN_no
	.byte	2                               @ DW_AT_location
	.byte	23                              @ DW_FORM_sec_offset
	.byte	49                              @ DW_AT_abstract_origin
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	16                              @ Abbreviation Code
	.byte	11                              @ DW_TAG_lexical_block
	.byte	1                               @ DW_CHILDREN_yes
	.byte	85                              @ DW_AT_ranges
	.byte	23                              @ DW_FORM_sec_offset
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	17                              @ Abbreviation Code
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
	.byte	18                              @ Abbreviation Code
	.byte	5                               @ DW_TAG_formal_parameter
	.byte	0                               @ DW_CHILDREN_no
	.byte	2                               @ DW_AT_location
	.byte	24                              @ DW_FORM_exprloc
	.byte	49                              @ DW_AT_abstract_origin
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	19                              @ Abbreviation Code
	.byte	19                              @ DW_TAG_structure_type
	.byte	1                               @ DW_CHILDREN_yes
	.byte	11                              @ DW_AT_byte_size
	.byte	5                               @ DW_FORM_data2
	.byte	58                              @ DW_AT_decl_file
	.byte	11                              @ DW_FORM_data1
	.byte	59                              @ DW_AT_decl_line
	.byte	11                              @ DW_FORM_data1
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	20                              @ Abbreviation Code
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
	.byte	21                              @ Abbreviation Code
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
	.byte	5                               @ DW_FORM_data2
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	22                              @ Abbreviation Code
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
	.byte	23                              @ Abbreviation Code
	.byte	1                               @ DW_TAG_array_type
	.byte	1                               @ DW_CHILDREN_yes
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	24                              @ Abbreviation Code
	.byte	33                              @ DW_TAG_subrange_type
	.byte	0                               @ DW_CHILDREN_no
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	55                              @ DW_AT_count
	.byte	11                              @ DW_FORM_data1
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	25                              @ Abbreviation Code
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
	.byte	0                               @ EOM(3)
	.section	.debug_info,"",%progbits
.Lcu_begin0:
	.long	.Ldebug_info_end0-.Ldebug_info_start0 @ Length of Unit
.Ldebug_info_start0:
	.short	4                               @ DWARF version number
	.long	.debug_abbrev                   @ Offset Into Abbrev. Section
	.byte	4                               @ Address Size (in bytes)
	.byte	1                               @ Abbrev [1] 0xb:0xac2 DW_TAG_compile_unit
	.long	.Linfo_string0                  @ DW_AT_producer
	.short	12                              @ DW_AT_language
	.long	.Linfo_string1                  @ DW_AT_name
	.long	.Lline_table_start0             @ DW_AT_stmt_list
	.long	.Linfo_string2                  @ DW_AT_comp_dir
	.long	.Lfunc_begin0                   @ DW_AT_low_pc
	.long	.Lfunc_end0-.Lfunc_begin0       @ DW_AT_high_pc
	.byte	2                               @ Abbrev [2] 0x26:0x7 DW_TAG_base_type
	.long	.Linfo_string3                  @ DW_AT_name
	.byte	4                               @ DW_AT_encoding
	.byte	8                               @ DW_AT_byte_size
	.byte	3                               @ Abbrev [3] 0x2d:0xb DW_TAG_typedef
	.long	56                              @ DW_AT_type
	.long	.Linfo_string5                  @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	43                              @ DW_AT_decl_line
	.byte	2                               @ Abbrev [2] 0x38:0x7 DW_TAG_base_type
	.long	.Linfo_string4                  @ DW_AT_name
	.byte	7                               @ DW_AT_encoding
	.byte	4                               @ DW_AT_byte_size
	.byte	2                               @ Abbrev [2] 0x3f:0x7 DW_TAG_base_type
	.long	.Linfo_string6                  @ DW_AT_name
	.byte	5                               @ DW_AT_encoding
	.byte	4                               @ DW_AT_byte_size
	.byte	4                               @ Abbrev [4] 0x46:0x56 DW_TAG_subprogram
	.long	.Linfo_string7                  @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	18                              @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.byte	1                               @ DW_AT_inline
	.byte	5                               @ Abbrev [5] 0x4e:0xb DW_TAG_formal_parameter
	.long	.Linfo_string8                  @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	18                              @ DW_AT_decl_line
	.long	156                             @ DW_AT_type
	.byte	5                               @ Abbrev [5] 0x59:0xb DW_TAG_formal_parameter
	.long	.Linfo_string9                  @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	18                              @ DW_AT_decl_line
	.long	63                              @ DW_AT_type
	.byte	5                               @ Abbrev [5] 0x64:0xb DW_TAG_formal_parameter
	.long	.Linfo_string10                 @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	18                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	5                               @ Abbrev [5] 0x6f:0xb DW_TAG_formal_parameter
	.long	.Linfo_string11                 @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	18                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	5                               @ Abbrev [5] 0x7a:0xb DW_TAG_formal_parameter
	.long	.Linfo_string12                 @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	18                              @ DW_AT_decl_line
	.long	166                             @ DW_AT_type
	.byte	5                               @ Abbrev [5] 0x85:0xb DW_TAG_formal_parameter
	.long	.Linfo_string13                 @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	18                              @ DW_AT_decl_line
	.long	166                             @ DW_AT_type
	.byte	6                               @ Abbrev [6] 0x90:0xb DW_TAG_variable
	.long	.Linfo_string14                 @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	20                              @ DW_AT_decl_line
	.long	63                              @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	7                               @ Abbrev [7] 0x9c:0x5 DW_TAG_pointer_type
	.long	161                             @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0xa1:0x5 DW_TAG_const_type
	.long	38                              @ DW_AT_type
	.byte	7                               @ Abbrev [7] 0xa6:0x5 DW_TAG_pointer_type
	.long	63                              @ DW_AT_type
	.byte	9                               @ Abbrev [9] 0xab:0x65 DW_TAG_subprogram
	.long	.Linfo_string15                 @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	10                              @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.long	38                              @ DW_AT_type
	.byte	1                               @ DW_AT_inline
	.byte	5                               @ Abbrev [5] 0xb7:0xb DW_TAG_formal_parameter
	.long	.Linfo_string16                 @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	10                              @ DW_AT_decl_line
	.long	156                             @ DW_AT_type
	.byte	5                               @ Abbrev [5] 0xc2:0xb DW_TAG_formal_parameter
	.long	.Linfo_string17                 @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	10                              @ DW_AT_decl_line
	.long	156                             @ DW_AT_type
	.byte	5                               @ Abbrev [5] 0xcd:0xb DW_TAG_formal_parameter
	.long	.Linfo_string9                  @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	10                              @ DW_AT_decl_line
	.long	63                              @ DW_AT_type
	.byte	5                               @ Abbrev [5] 0xd8:0xb DW_TAG_formal_parameter
	.long	.Linfo_string18                 @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	10                              @ DW_AT_decl_line
	.long	63                              @ DW_AT_type
	.byte	6                               @ Abbrev [6] 0xe3:0xb DW_TAG_variable
	.long	.Linfo_string19                 @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	12                              @ DW_AT_decl_line
	.long	63                              @ DW_AT_type
	.byte	6                               @ Abbrev [6] 0xee:0xb DW_TAG_variable
	.long	.Linfo_string20                 @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	12                              @ DW_AT_decl_line
	.long	63                              @ DW_AT_type
	.byte	6                               @ Abbrev [6] 0xf9:0xb DW_TAG_variable
	.long	.Linfo_string21                 @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	13                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	6                               @ Abbrev [6] 0x104:0xb DW_TAG_variable
	.long	.Linfo_string22                 @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	12                              @ DW_AT_decl_line
	.long	63                              @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	10                              @ Abbrev [10] 0x110:0x550 DW_TAG_subprogram
	.long	.Lfunc_begin0                   @ DW_AT_low_pc
	.long	.Lfunc_end0-.Lfunc_begin0       @ DW_AT_high_pc
	.byte	1                               @ DW_AT_frame_base
	.byte	87
                                        @ DW_AT_GNU_all_call_sites
	.long	.Linfo_string23                 @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	31                              @ DW_AT_decl_line
                                        @ DW_AT_prototyped
                                        @ DW_AT_external
	.byte	11                              @ Abbrev [11] 0x121:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc0                    @ DW_AT_location
	.long	.Linfo_string24                 @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	31                              @ DW_AT_decl_line
	.long	1632                            @ DW_AT_type
	.byte	11                              @ Abbrev [11] 0x130:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc1                    @ DW_AT_location
	.long	.Linfo_string109                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	31                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	11                              @ Abbrev [11] 0x13f:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc2                    @ DW_AT_location
	.long	.Linfo_string110                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	31                              @ DW_AT_decl_line
	.long	2616                            @ DW_AT_type
	.byte	11                              @ Abbrev [11] 0x14e:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc3                    @ DW_AT_location
	.long	.Linfo_string111                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	31                              @ DW_AT_decl_line
	.long	2616                            @ DW_AT_type
	.byte	11                              @ Abbrev [11] 0x15d:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc4                    @ DW_AT_location
	.long	.Linfo_string10                 @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	31                              @ DW_AT_decl_line
	.long	2616                            @ DW_AT_type
	.byte	11                              @ Abbrev [11] 0x16c:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc5                    @ DW_AT_location
	.long	.Linfo_string11                 @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	31                              @ DW_AT_decl_line
	.long	2616                            @ DW_AT_type
	.byte	11                              @ Abbrev [11] 0x17b:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc6                    @ DW_AT_location
	.long	.Linfo_string112                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	31                              @ DW_AT_decl_line
	.long	166                             @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x18a:0xf DW_TAG_variable
	.long	.Ldebug_loc7                    @ DW_AT_location
	.long	.Linfo_string113                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	36                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x199:0xf DW_TAG_variable
	.long	.Ldebug_loc8                    @ DW_AT_location
	.long	.Linfo_string114                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	37                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x1a8:0xf DW_TAG_variable
	.long	.Ldebug_loc9                    @ DW_AT_location
	.long	.Linfo_string115                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	37                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x1b7:0xf DW_TAG_variable
	.long	.Ldebug_loc10                   @ DW_AT_location
	.long	.Linfo_string116                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	37                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x1c6:0xf DW_TAG_variable
	.long	.Ldebug_loc11                   @ DW_AT_location
	.long	.Linfo_string117                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	37                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x1d5:0xf DW_TAG_variable
	.long	.Ldebug_loc12                   @ DW_AT_location
	.long	.Linfo_string118                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	37                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x1e4:0xf DW_TAG_variable
	.long	.Ldebug_loc13                   @ DW_AT_location
	.long	.Linfo_string53                 @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	33                              @ DW_AT_decl_line
	.long	2749                            @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x1f3:0xf DW_TAG_variable
	.long	.Ldebug_loc14                   @ DW_AT_location
	.long	.Linfo_string119                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	35                              @ DW_AT_decl_line
	.long	63                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x202:0xf DW_TAG_variable
	.long	.Ldebug_loc15                   @ DW_AT_location
	.long	.Linfo_string120                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	35                              @ DW_AT_decl_line
	.long	63                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x211:0xf DW_TAG_variable
	.long	.Ldebug_loc18                   @ DW_AT_location
	.long	.Linfo_string121                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	34                              @ DW_AT_decl_line
	.long	2754                            @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x220:0xf DW_TAG_variable
	.long	.Ldebug_loc21                   @ DW_AT_location
	.long	.Linfo_string122                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	35                              @ DW_AT_decl_line
	.long	63                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x22f:0xf DW_TAG_variable
	.long	.Ldebug_loc22                   @ DW_AT_location
	.long	.Linfo_string123                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	35                              @ DW_AT_decl_line
	.long	63                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x23e:0xf DW_TAG_variable
	.long	.Ldebug_loc28                   @ DW_AT_location
	.long	.Linfo_string124                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	35                              @ DW_AT_decl_line
	.long	63                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x24d:0xf DW_TAG_variable
	.long	.Ldebug_loc29                   @ DW_AT_location
	.long	.Linfo_string125                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	35                              @ DW_AT_decl_line
	.long	63                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x25c:0xf DW_TAG_variable
	.long	.Ldebug_loc30                   @ DW_AT_location
	.long	.Linfo_string17                 @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	36                              @ DW_AT_decl_line
	.long	2616                            @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x26b:0xf DW_TAG_variable
	.long	.Ldebug_loc31                   @ DW_AT_location
	.long	.Linfo_string126                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	35                              @ DW_AT_decl_line
	.long	63                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x27a:0xf DW_TAG_variable
	.long	.Ldebug_loc32                   @ DW_AT_location
	.long	.Linfo_string127                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	36                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x289:0xf DW_TAG_variable
	.long	.Ldebug_loc33                   @ DW_AT_location
	.long	.Linfo_string22                 @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	35                              @ DW_AT_decl_line
	.long	63                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x298:0xf DW_TAG_variable
	.long	.Ldebug_loc34                   @ DW_AT_location
	.long	.Linfo_string16                 @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	36                              @ DW_AT_decl_line
	.long	2616                            @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x2a7:0xf DW_TAG_variable
	.long	.Ldebug_loc35                   @ DW_AT_location
	.long	.Linfo_string128                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	36                              @ DW_AT_decl_line
	.long	2616                            @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x2b6:0xf DW_TAG_variable
	.long	.Ldebug_loc36                   @ DW_AT_location
	.long	.Linfo_string129                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	36                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x2c5:0xf DW_TAG_variable
	.long	.Ldebug_loc37                   @ DW_AT_location
	.long	.Linfo_string130                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	37                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x2d4:0xf DW_TAG_variable
	.long	.Ldebug_loc38                   @ DW_AT_location
	.long	.Linfo_string131                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	35                              @ DW_AT_decl_line
	.long	63                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x2e3:0xf DW_TAG_variable
	.long	.Ldebug_loc53                   @ DW_AT_location
	.long	.Linfo_string18                 @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	35                              @ DW_AT_decl_line
	.long	63                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x2f2:0xf DW_TAG_variable
	.long	.Ldebug_loc83                   @ DW_AT_location
	.long	.Linfo_string150                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	37                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x301:0xf DW_TAG_variable
	.long	.Ldebug_loc84                   @ DW_AT_location
	.long	.Linfo_string151                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	37                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x310:0xf DW_TAG_variable
	.long	.Ldebug_loc86                   @ DW_AT_location
	.long	.Linfo_string153                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	37                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x31f:0xf DW_TAG_variable
	.long	.Ldebug_loc87                   @ DW_AT_location
	.long	.Linfo_string154                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	37                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	13                              @ Abbrev [13] 0x32e:0x31 DW_TAG_inlined_subroutine
	.long	70                              @ DW_AT_abstract_origin
	.long	.Ldebug_ranges0                 @ DW_AT_ranges
	.byte	2                               @ DW_AT_call_file
	.byte	41                              @ DW_AT_call_line
	.byte	5                               @ DW_AT_call_column
	.byte	14                              @ Abbrev [14] 0x33a:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc16                   @ DW_AT_location
	.long	89                              @ DW_AT_abstract_origin
	.byte	14                              @ Abbrev [14] 0x343:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc19                   @ DW_AT_location
	.long	100                             @ DW_AT_abstract_origin
	.byte	14                              @ Abbrev [14] 0x34c:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc20                   @ DW_AT_location
	.long	111                             @ DW_AT_abstract_origin
	.byte	15                              @ Abbrev [15] 0x355:0x9 DW_TAG_variable
	.long	.Ldebug_loc17                   @ DW_AT_location
	.long	144                             @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	13                              @ Abbrev [13] 0x35f:0x3a DW_TAG_inlined_subroutine
	.long	70                              @ DW_AT_abstract_origin
	.long	.Ldebug_ranges1                 @ DW_AT_ranges
	.byte	2                               @ DW_AT_call_file
	.byte	42                              @ DW_AT_call_line
	.byte	5                               @ DW_AT_call_column
	.byte	14                              @ Abbrev [14] 0x36b:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc23                   @ DW_AT_location
	.long	78                              @ DW_AT_abstract_origin
	.byte	14                              @ Abbrev [14] 0x374:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc24                   @ DW_AT_location
	.long	89                              @ DW_AT_abstract_origin
	.byte	14                              @ Abbrev [14] 0x37d:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc25                   @ DW_AT_location
	.long	100                             @ DW_AT_abstract_origin
	.byte	14                              @ Abbrev [14] 0x386:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc26                   @ DW_AT_location
	.long	111                             @ DW_AT_abstract_origin
	.byte	15                              @ Abbrev [15] 0x38f:0x9 DW_TAG_variable
	.long	.Ldebug_loc27                   @ DW_AT_location
	.long	144                             @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	16                              @ Abbrev [16] 0x399:0x269 DW_TAG_lexical_block
	.long	.Ldebug_ranges2                 @ DW_AT_ranges
	.byte	12                              @ Abbrev [12] 0x39e:0xf DW_TAG_variable
	.long	.Ldebug_loc39                   @ DW_AT_location
	.long	.Linfo_string132                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	55                              @ DW_AT_decl_line
	.long	63                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x3ad:0xf DW_TAG_variable
	.long	.Ldebug_loc40                   @ DW_AT_location
	.long	.Linfo_string133                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	55                              @ DW_AT_decl_line
	.long	63                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x3bc:0xf DW_TAG_variable
	.long	.Ldebug_loc41                   @ DW_AT_location
	.long	.Linfo_string134                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	54                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x3cb:0xf DW_TAG_variable
	.long	.Ldebug_loc42                   @ DW_AT_location
	.long	.Linfo_string135                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	54                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x3da:0xf DW_TAG_variable
	.long	.Ldebug_loc43                   @ DW_AT_location
	.long	.Linfo_string136                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	54                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x3e9:0xf DW_TAG_variable
	.long	.Ldebug_loc44                   @ DW_AT_location
	.long	.Linfo_string137                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	54                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x3f8:0xf DW_TAG_variable
	.long	.Ldebug_loc45                   @ DW_AT_location
	.long	.Linfo_string138                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	54                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x407:0xf DW_TAG_variable
	.long	.Ldebug_loc46                   @ DW_AT_location
	.long	.Linfo_string139                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	54                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x416:0xf DW_TAG_variable
	.long	.Ldebug_loc47                   @ DW_AT_location
	.long	.Linfo_string140                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	54                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x425:0xf DW_TAG_variable
	.long	.Ldebug_loc48                   @ DW_AT_location
	.long	.Linfo_string141                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	54                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x434:0xf DW_TAG_variable
	.long	.Ldebug_loc49                   @ DW_AT_location
	.long	.Linfo_string142                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	54                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x443:0xf DW_TAG_variable
	.long	.Ldebug_loc50                   @ DW_AT_location
	.long	.Linfo_string143                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	54                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x452:0xf DW_TAG_variable
	.long	.Ldebug_loc51                   @ DW_AT_location
	.long	.Linfo_string144                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	55                              @ DW_AT_decl_line
	.long	63                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x461:0xf DW_TAG_variable
	.long	.Ldebug_loc52                   @ DW_AT_location
	.long	.Linfo_string145                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	55                              @ DW_AT_decl_line
	.long	63                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x470:0xf DW_TAG_variable
	.long	.Ldebug_loc54                   @ DW_AT_location
	.long	.Linfo_string146                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	55                              @ DW_AT_decl_line
	.long	63                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x47f:0xf DW_TAG_variable
	.long	.Ldebug_loc55                   @ DW_AT_location
	.long	.Linfo_string147                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	54                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	13                              @ Abbrev [13] 0x48e:0x55 DW_TAG_inlined_subroutine
	.long	171                             @ DW_AT_abstract_origin
	.long	.Ldebug_ranges3                 @ DW_AT_ranges
	.byte	2                               @ DW_AT_call_file
	.byte	75                              @ DW_AT_call_line
	.byte	14                              @ DW_AT_call_column
	.byte	14                              @ Abbrev [14] 0x49a:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc75                   @ DW_AT_location
	.long	183                             @ DW_AT_abstract_origin
	.byte	14                              @ Abbrev [14] 0x4a3:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc76                   @ DW_AT_location
	.long	194                             @ DW_AT_abstract_origin
	.byte	14                              @ Abbrev [14] 0x4ac:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc77                   @ DW_AT_location
	.long	205                             @ DW_AT_abstract_origin
	.byte	14                              @ Abbrev [14] 0x4b5:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc74                   @ DW_AT_location
	.long	216                             @ DW_AT_abstract_origin
	.byte	15                              @ Abbrev [15] 0x4be:0x9 DW_TAG_variable
	.long	.Ldebug_loc78                   @ DW_AT_location
	.long	227                             @ DW_AT_abstract_origin
	.byte	15                              @ Abbrev [15] 0x4c7:0x9 DW_TAG_variable
	.long	.Ldebug_loc79                   @ DW_AT_location
	.long	238                             @ DW_AT_abstract_origin
	.byte	15                              @ Abbrev [15] 0x4d0:0x9 DW_TAG_variable
	.long	.Ldebug_loc80                   @ DW_AT_location
	.long	249                             @ DW_AT_abstract_origin
	.byte	15                              @ Abbrev [15] 0x4d9:0x9 DW_TAG_variable
	.long	.Ldebug_loc81                   @ DW_AT_location
	.long	260                             @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	16                              @ Abbrev [16] 0x4e3:0x6e DW_TAG_lexical_block
	.long	.Ldebug_ranges4                 @ DW_AT_ranges
	.byte	12                              @ Abbrev [12] 0x4e8:0xf DW_TAG_variable
	.long	.Ldebug_loc56                   @ DW_AT_location
	.long	.Linfo_string148                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	68                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	17                              @ Abbrev [17] 0x4f7:0x59 DW_TAG_inlined_subroutine
	.long	171                             @ DW_AT_abstract_origin
	.long	.Ltmp328                        @ DW_AT_low_pc
	.long	.Ltmp350-.Ltmp328               @ DW_AT_high_pc
	.byte	2                               @ DW_AT_call_file
	.byte	68                              @ DW_AT_call_line
	.byte	24                              @ DW_AT_call_column
	.byte	14                              @ Abbrev [14] 0x507:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc57                   @ DW_AT_location
	.long	183                             @ DW_AT_abstract_origin
	.byte	14                              @ Abbrev [14] 0x510:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc58                   @ DW_AT_location
	.long	194                             @ DW_AT_abstract_origin
	.byte	14                              @ Abbrev [14] 0x519:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc59                   @ DW_AT_location
	.long	205                             @ DW_AT_abstract_origin
	.byte	14                              @ Abbrev [14] 0x522:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc60                   @ DW_AT_location
	.long	216                             @ DW_AT_abstract_origin
	.byte	15                              @ Abbrev [15] 0x52b:0x9 DW_TAG_variable
	.long	.Ldebug_loc61                   @ DW_AT_location
	.long	227                             @ DW_AT_abstract_origin
	.byte	15                              @ Abbrev [15] 0x534:0x9 DW_TAG_variable
	.long	.Ldebug_loc62                   @ DW_AT_location
	.long	238                             @ DW_AT_abstract_origin
	.byte	15                              @ Abbrev [15] 0x53d:0x9 DW_TAG_variable
	.long	.Ldebug_loc63                   @ DW_AT_location
	.long	249                             @ DW_AT_abstract_origin
	.byte	15                              @ Abbrev [15] 0x546:0x9 DW_TAG_variable
	.long	.Ldebug_loc64                   @ DW_AT_location
	.long	260                             @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	17                              @ Abbrev [17] 0x551:0x59 DW_TAG_inlined_subroutine
	.long	171                             @ DW_AT_abstract_origin
	.long	.Ltmp354                        @ DW_AT_low_pc
	.long	.Ltmp385-.Ltmp354               @ DW_AT_high_pc
	.byte	2                               @ DW_AT_call_file
	.byte	73                              @ DW_AT_call_line
	.byte	14                              @ DW_AT_call_column
	.byte	18                              @ Abbrev [18] 0x561:0x9 DW_TAG_formal_parameter
	.byte	3                               @ DW_AT_location
	.byte	125
	.asciz	"\340"
	.long	183                             @ DW_AT_abstract_origin
	.byte	18                              @ Abbrev [18] 0x56a:0x9 DW_TAG_formal_parameter
	.byte	3                               @ DW_AT_location
	.byte	125
	.asciz	"\354"
	.long	194                             @ DW_AT_abstract_origin
	.byte	18                              @ Abbrev [18] 0x573:0x9 DW_TAG_formal_parameter
	.byte	3                               @ DW_AT_location
	.byte	125
	.asciz	"\360"
	.long	205                             @ DW_AT_abstract_origin
	.byte	14                              @ Abbrev [14] 0x57c:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc65                   @ DW_AT_location
	.long	216                             @ DW_AT_abstract_origin
	.byte	15                              @ Abbrev [15] 0x585:0x9 DW_TAG_variable
	.long	.Ldebug_loc66                   @ DW_AT_location
	.long	227                             @ DW_AT_abstract_origin
	.byte	15                              @ Abbrev [15] 0x58e:0x9 DW_TAG_variable
	.long	.Ldebug_loc67                   @ DW_AT_location
	.long	260                             @ DW_AT_abstract_origin
	.byte	15                              @ Abbrev [15] 0x597:0x9 DW_TAG_variable
	.long	.Ldebug_loc68                   @ DW_AT_location
	.long	238                             @ DW_AT_abstract_origin
	.byte	15                              @ Abbrev [15] 0x5a0:0x9 DW_TAG_variable
	.long	.Ldebug_loc69                   @ DW_AT_location
	.long	249                             @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	17                              @ Abbrev [17] 0x5aa:0x57 DW_TAG_inlined_subroutine
	.long	171                             @ DW_AT_abstract_origin
	.long	.Ltmp385                        @ DW_AT_low_pc
	.long	.Ltmp413-.Ltmp385               @ DW_AT_high_pc
	.byte	2                               @ DW_AT_call_file
	.byte	74                              @ DW_AT_call_line
	.byte	14                              @ DW_AT_call_column
	.byte	18                              @ Abbrev [18] 0x5ba:0x9 DW_TAG_formal_parameter
	.byte	3                               @ DW_AT_location
	.byte	125
	.asciz	"\340"
	.long	183                             @ DW_AT_abstract_origin
	.byte	18                              @ Abbrev [18] 0x5c3:0x9 DW_TAG_formal_parameter
	.byte	3                               @ DW_AT_location
	.byte	125
	.asciz	"\354"
	.long	194                             @ DW_AT_abstract_origin
	.byte	18                              @ Abbrev [18] 0x5cc:0x9 DW_TAG_formal_parameter
	.byte	3                               @ DW_AT_location
	.byte	125
	.asciz	"\360"
	.long	205                             @ DW_AT_abstract_origin
	.byte	18                              @ Abbrev [18] 0x5d5:0x7 DW_TAG_formal_parameter
	.byte	1                               @ DW_AT_location
	.byte	83
	.long	216                             @ DW_AT_abstract_origin
	.byte	15                              @ Abbrev [15] 0x5dc:0x9 DW_TAG_variable
	.long	.Ldebug_loc70                   @ DW_AT_location
	.long	227                             @ DW_AT_abstract_origin
	.byte	15                              @ Abbrev [15] 0x5e5:0x9 DW_TAG_variable
	.long	.Ldebug_loc71                   @ DW_AT_location
	.long	238                             @ DW_AT_abstract_origin
	.byte	15                              @ Abbrev [15] 0x5ee:0x9 DW_TAG_variable
	.long	.Ldebug_loc72                   @ DW_AT_location
	.long	249                             @ DW_AT_abstract_origin
	.byte	15                              @ Abbrev [15] 0x5f7:0x9 DW_TAG_variable
	.long	.Ldebug_loc73                   @ DW_AT_location
	.long	260                             @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	16                              @ Abbrev [16] 0x602:0x15 DW_TAG_lexical_block
	.long	.Ldebug_ranges5                 @ DW_AT_ranges
	.byte	12                              @ Abbrev [12] 0x607:0xf DW_TAG_variable
	.long	.Ldebug_loc82                   @ DW_AT_location
	.long	.Linfo_string149                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	86                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	16                              @ Abbrev [16] 0x617:0x15 DW_TAG_lexical_block
	.long	.Ldebug_ranges6                 @ DW_AT_ranges
	.byte	12                              @ Abbrev [12] 0x61c:0xf DW_TAG_variable
	.long	.Ldebug_loc85                   @ DW_AT_location
	.long	.Linfo_string152                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	92                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	16                              @ Abbrev [16] 0x62c:0x33 DW_TAG_lexical_block
	.long	.Ldebug_ranges7                 @ DW_AT_ranges
	.byte	12                              @ Abbrev [12] 0x631:0xf DW_TAG_variable
	.long	.Ldebug_loc88                   @ DW_AT_location
	.long	.Linfo_string155                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	98                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x640:0xf DW_TAG_variable
	.long	.Ldebug_loc89                   @ DW_AT_location
	.long	.Linfo_string156                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	98                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	12                              @ Abbrev [12] 0x64f:0xf DW_TAG_variable
	.long	.Ldebug_loc90                   @ DW_AT_location
	.long	.Linfo_string157                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	98                              @ DW_AT_decl_line
	.long	38                              @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	7                               @ Abbrev [7] 0x660:0x5 DW_TAG_pointer_type
	.long	1637                            @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x665:0x5 DW_TAG_const_type
	.long	1642                            @ DW_AT_type
	.byte	3                               @ Abbrev [3] 0x66a:0xb DW_TAG_typedef
	.long	1653                            @ DW_AT_type
	.long	.Linfo_string108                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	188                             @ DW_AT_decl_line
	.byte	19                              @ Abbrev [19] 0x675:0x25d DW_TAG_structure_type
	.short	512                             @ DW_AT_byte_size
	.byte	3                               @ DW_AT_decl_file
	.byte	157                             @ DW_AT_decl_line
	.byte	20                              @ Abbrev [20] 0x67a:0xc DW_TAG_member
	.long	.Linfo_string25                 @ DW_AT_name
	.long	2258                            @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	158                             @ DW_AT_decl_line
	.byte	0                               @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x686:0xc DW_TAG_member
	.long	.Linfo_string52                 @ DW_AT_name
	.long	63                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	159                             @ DW_AT_decl_line
	.byte	192                             @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x692:0xc DW_TAG_member
	.long	.Linfo_string53                 @ DW_AT_name
	.long	63                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	159                             @ DW_AT_decl_line
	.byte	196                             @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x69e:0xc DW_TAG_member
	.long	.Linfo_string54                 @ DW_AT_name
	.long	63                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	159                             @ DW_AT_decl_line
	.byte	200                             @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x6aa:0xc DW_TAG_member
	.long	.Linfo_string55                 @ DW_AT_name
	.long	63                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	159                             @ DW_AT_decl_line
	.byte	204                             @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x6b6:0xc DW_TAG_member
	.long	.Linfo_string56                 @ DW_AT_name
	.long	63                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	159                             @ DW_AT_decl_line
	.byte	208                             @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x6c2:0xc DW_TAG_member
	.long	.Linfo_string57                 @ DW_AT_name
	.long	63                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	160                             @ DW_AT_decl_line
	.byte	212                             @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x6ce:0xc DW_TAG_member
	.long	.Linfo_string58                 @ DW_AT_name
	.long	63                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	161                             @ DW_AT_decl_line
	.byte	216                             @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x6da:0xc DW_TAG_member
	.long	.Linfo_string59                 @ DW_AT_name
	.long	38                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	163                             @ DW_AT_decl_line
	.byte	224                             @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x6e6:0xc DW_TAG_member
	.long	.Linfo_string60                 @ DW_AT_name
	.long	38                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	163                             @ DW_AT_decl_line
	.byte	232                             @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x6f2:0xc DW_TAG_member
	.long	.Linfo_string61                 @ DW_AT_name
	.long	38                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	163                             @ DW_AT_decl_line
	.byte	240                             @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x6fe:0xc DW_TAG_member
	.long	.Linfo_string62                 @ DW_AT_name
	.long	38                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	163                             @ DW_AT_decl_line
	.byte	248                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x70a:0xd DW_TAG_member
	.long	.Linfo_string63                 @ DW_AT_name
	.long	38                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	163                             @ DW_AT_decl_line
	.short	256                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x717:0xd DW_TAG_member
	.long	.Linfo_string64                 @ DW_AT_name
	.long	63                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	164                             @ DW_AT_decl_line
	.short	264                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x724:0xd DW_TAG_member
	.long	.Linfo_string65                 @ DW_AT_name
	.long	63                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	164                             @ DW_AT_decl_line
	.short	268                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x731:0xd DW_TAG_member
	.long	.Linfo_string66                 @ DW_AT_name
	.long	63                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	165                             @ DW_AT_decl_line
	.short	272                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x73e:0xd DW_TAG_member
	.long	.Linfo_string67                 @ DW_AT_name
	.long	63                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	165                             @ DW_AT_decl_line
	.short	276                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x74b:0xd DW_TAG_member
	.long	.Linfo_string68                 @ DW_AT_name
	.long	2593                            @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	280                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x758:0xd DW_TAG_member
	.long	.Linfo_string71                 @ DW_AT_name
	.long	2593                            @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	284                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x765:0xd DW_TAG_member
	.long	.Linfo_string72                 @ DW_AT_name
	.long	2593                            @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	288                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x772:0xd DW_TAG_member
	.long	.Linfo_string73                 @ DW_AT_name
	.long	2593                            @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	292                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x77f:0xd DW_TAG_member
	.long	.Linfo_string74                 @ DW_AT_name
	.long	2593                            @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	296                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x78c:0xd DW_TAG_member
	.long	.Linfo_string75                 @ DW_AT_name
	.long	2593                            @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	300                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x799:0xd DW_TAG_member
	.long	.Linfo_string76                 @ DW_AT_name
	.long	2593                            @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	304                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x7a6:0xd DW_TAG_member
	.long	.Linfo_string77                 @ DW_AT_name
	.long	2593                            @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	308                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x7b3:0xd DW_TAG_member
	.long	.Linfo_string78                 @ DW_AT_name
	.long	2593                            @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	169                             @ DW_AT_decl_line
	.short	312                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x7c0:0xd DW_TAG_member
	.long	.Linfo_string79                 @ DW_AT_name
	.long	2593                            @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	171                             @ DW_AT_decl_line
	.short	316                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x7cd:0xd DW_TAG_member
	.long	.Linfo_string80                 @ DW_AT_name
	.long	2616                            @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	172                             @ DW_AT_decl_line
	.short	320                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x7da:0xd DW_TAG_member
	.long	.Linfo_string81                 @ DW_AT_name
	.long	2616                            @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	173                             @ DW_AT_decl_line
	.short	324                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x7e7:0xd DW_TAG_member
	.long	.Linfo_string22                 @ DW_AT_name
	.long	2616                            @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	173                             @ DW_AT_decl_line
	.short	328                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x7f4:0xd DW_TAG_member
	.long	.Linfo_string82                 @ DW_AT_name
	.long	2616                            @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	174                             @ DW_AT_decl_line
	.short	332                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x801:0xd DW_TAG_member
	.long	.Linfo_string83                 @ DW_AT_name
	.long	2616                            @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	175                             @ DW_AT_decl_line
	.short	336                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x80e:0xd DW_TAG_member
	.long	.Linfo_string84                 @ DW_AT_name
	.long	2616                            @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	175                             @ DW_AT_decl_line
	.short	340                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x81b:0xd DW_TAG_member
	.long	.Linfo_string85                 @ DW_AT_name
	.long	2616                            @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	176                             @ DW_AT_decl_line
	.short	344                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x828:0xd DW_TAG_member
	.long	.Linfo_string86                 @ DW_AT_name
	.long	2616                            @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	177                             @ DW_AT_decl_line
	.short	348                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x835:0xd DW_TAG_member
	.long	.Linfo_string87                 @ DW_AT_name
	.long	166                             @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	178                             @ DW_AT_decl_line
	.short	352                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x842:0xd DW_TAG_member
	.long	.Linfo_string88                 @ DW_AT_name
	.long	2621                            @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	180                             @ DW_AT_decl_line
	.short	356                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x84f:0xd DW_TAG_member
	.long	.Linfo_string90                 @ DW_AT_name
	.long	2633                            @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	180                             @ DW_AT_decl_line
	.short	360                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x85c:0xd DW_TAG_member
	.long	.Linfo_string91                 @ DW_AT_name
	.long	156                             @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	182                             @ DW_AT_decl_line
	.short	364                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x869:0xd DW_TAG_member
	.long	.Linfo_string92                 @ DW_AT_name
	.long	156                             @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	182                             @ DW_AT_decl_line
	.short	368                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x876:0xd DW_TAG_member
	.long	.Linfo_string93                 @ DW_AT_name
	.long	63                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	183                             @ DW_AT_decl_line
	.short	372                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x883:0xd DW_TAG_member
	.long	.Linfo_string94                 @ DW_AT_name
	.long	63                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	183                             @ DW_AT_decl_line
	.short	376                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x890:0xd DW_TAG_member
	.long	.Linfo_string95                 @ DW_AT_name
	.long	63                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	183                             @ DW_AT_decl_line
	.short	380                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x89d:0xd DW_TAG_member
	.long	.Linfo_string96                 @ DW_AT_name
	.long	156                             @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	184                             @ DW_AT_decl_line
	.short	384                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x8aa:0xd DW_TAG_member
	.long	.Linfo_string97                 @ DW_AT_name
	.long	156                             @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	185                             @ DW_AT_decl_line
	.short	388                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x8b7:0xd DW_TAG_member
	.long	.Linfo_string98                 @ DW_AT_name
	.long	156                             @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	186                             @ DW_AT_decl_line
	.short	392                             @ DW_AT_data_member_location
	.byte	21                              @ Abbrev [21] 0x8c4:0xd DW_TAG_member
	.long	.Linfo_string99                 @ DW_AT_name
	.long	2644                            @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	187                             @ DW_AT_decl_line
	.short	400                             @ DW_AT_data_member_location
	.byte	0                               @ End Of Children Mark
	.byte	3                               @ Abbrev [3] 0x8d2:0xb DW_TAG_typedef
	.long	2269                            @ DW_AT_type
	.long	.Linfo_string51                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	107                             @ DW_AT_decl_line
	.byte	22                              @ Abbrev [22] 0x8dd:0x125 DW_TAG_structure_type
	.byte	192                             @ DW_AT_byte_size
	.byte	3                               @ DW_AT_decl_file
	.byte	77                              @ DW_AT_decl_line
	.byte	20                              @ Abbrev [20] 0x8e1:0xc DW_TAG_member
	.long	.Linfo_string26                 @ DW_AT_name
	.long	38                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	79                              @ DW_AT_decl_line
	.byte	0                               @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x8ed:0xc DW_TAG_member
	.long	.Linfo_string27                 @ DW_AT_name
	.long	38                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	80                              @ DW_AT_decl_line
	.byte	8                               @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x8f9:0xc DW_TAG_member
	.long	.Linfo_string28                 @ DW_AT_name
	.long	38                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	81                              @ DW_AT_decl_line
	.byte	16                              @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x905:0xc DW_TAG_member
	.long	.Linfo_string29                 @ DW_AT_name
	.long	38                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	82                              @ DW_AT_decl_line
	.byte	24                              @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x911:0xc DW_TAG_member
	.long	.Linfo_string30                 @ DW_AT_name
	.long	38                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	83                              @ DW_AT_decl_line
	.byte	32                              @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x91d:0xc DW_TAG_member
	.long	.Linfo_string31                 @ DW_AT_name
	.long	63                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	84                              @ DW_AT_decl_line
	.byte	40                              @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x929:0xc DW_TAG_member
	.long	.Linfo_string32                 @ DW_AT_name
	.long	63                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	86                              @ DW_AT_decl_line
	.byte	44                              @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x935:0xc DW_TAG_member
	.long	.Linfo_string33                 @ DW_AT_name
	.long	63                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	87                              @ DW_AT_decl_line
	.byte	48                              @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x941:0xc DW_TAG_member
	.long	.Linfo_string34                 @ DW_AT_name
	.long	38                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	88                              @ DW_AT_decl_line
	.byte	56                              @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x94d:0xc DW_TAG_member
	.long	.Linfo_string35                 @ DW_AT_name
	.long	38                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	89                              @ DW_AT_decl_line
	.byte	64                              @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x959:0xc DW_TAG_member
	.long	.Linfo_string36                 @ DW_AT_name
	.long	38                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	90                              @ DW_AT_decl_line
	.byte	72                              @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x965:0xc DW_TAG_member
	.long	.Linfo_string37                 @ DW_AT_name
	.long	2562                            @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	91                              @ DW_AT_decl_line
	.byte	80                              @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x971:0xc DW_TAG_member
	.long	.Linfo_string39                 @ DW_AT_name
	.long	2581                            @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	92                              @ DW_AT_decl_line
	.byte	104                             @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x97d:0xc DW_TAG_member
	.long	.Linfo_string40                 @ DW_AT_name
	.long	38                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	93                              @ DW_AT_decl_line
	.byte	120                             @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x989:0xc DW_TAG_member
	.long	.Linfo_string41                 @ DW_AT_name
	.long	63                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	94                              @ DW_AT_decl_line
	.byte	128                             @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x995:0xc DW_TAG_member
	.long	.Linfo_string42                 @ DW_AT_name
	.long	63                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	95                              @ DW_AT_decl_line
	.byte	132                             @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x9a1:0xc DW_TAG_member
	.long	.Linfo_string43                 @ DW_AT_name
	.long	38                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	96                              @ DW_AT_decl_line
	.byte	136                             @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x9ad:0xc DW_TAG_member
	.long	.Linfo_string44                 @ DW_AT_name
	.long	63                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	97                              @ DW_AT_decl_line
	.byte	144                             @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x9b9:0xc DW_TAG_member
	.long	.Linfo_string45                 @ DW_AT_name
	.long	38                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	98                              @ DW_AT_decl_line
	.byte	152                             @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x9c5:0xc DW_TAG_member
	.long	.Linfo_string46                 @ DW_AT_name
	.long	63                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	99                              @ DW_AT_decl_line
	.byte	160                             @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x9d1:0xc DW_TAG_member
	.long	.Linfo_string47                 @ DW_AT_name
	.long	63                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	101                             @ DW_AT_decl_line
	.byte	164                             @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x9dd:0xc DW_TAG_member
	.long	.Linfo_string48                 @ DW_AT_name
	.long	63                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	102                             @ DW_AT_decl_line
	.byte	168                             @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x9e9:0xc DW_TAG_member
	.long	.Linfo_string49                 @ DW_AT_name
	.long	38                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	103                             @ DW_AT_decl_line
	.byte	176                             @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0x9f5:0xc DW_TAG_member
	.long	.Linfo_string50                 @ DW_AT_name
	.long	63                              @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	105                             @ DW_AT_decl_line
	.byte	184                             @ DW_AT_data_member_location
	.byte	0                               @ End Of Children Mark
	.byte	23                              @ Abbrev [23] 0xa02:0xc DW_TAG_array_type
	.long	38                              @ DW_AT_type
	.byte	24                              @ Abbrev [24] 0xa07:0x6 DW_TAG_subrange_type
	.long	2574                            @ DW_AT_type
	.byte	3                               @ DW_AT_count
	.byte	0                               @ End Of Children Mark
	.byte	25                              @ Abbrev [25] 0xa0e:0x7 DW_TAG_base_type
	.long	.Linfo_string38                 @ DW_AT_name
	.byte	8                               @ DW_AT_byte_size
	.byte	7                               @ DW_AT_encoding
	.byte	23                              @ Abbrev [23] 0xa15:0xc DW_TAG_array_type
	.long	38                              @ DW_AT_type
	.byte	24                              @ Abbrev [24] 0xa1a:0x6 DW_TAG_subrange_type
	.long	2574                            @ DW_AT_type
	.byte	2                               @ DW_AT_count
	.byte	0                               @ End Of Children Mark
	.byte	7                               @ Abbrev [7] 0xa21:0x5 DW_TAG_pointer_type
	.long	2598                            @ DW_AT_type
	.byte	3                               @ Abbrev [3] 0xa26:0xb DW_TAG_typedef
	.long	2609                            @ DW_AT_type
	.long	.Linfo_string70                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	45                              @ DW_AT_decl_line
	.byte	2                               @ Abbrev [2] 0xa31:0x7 DW_TAG_base_type
	.long	.Linfo_string69                 @ DW_AT_name
	.byte	4                               @ DW_AT_encoding
	.byte	4                               @ DW_AT_byte_size
	.byte	7                               @ Abbrev [7] 0xa38:0x5 DW_TAG_pointer_type
	.long	38                              @ DW_AT_type
	.byte	7                               @ Abbrev [7] 0xa3d:0x5 DW_TAG_pointer_type
	.long	2626                            @ DW_AT_type
	.byte	2                               @ Abbrev [2] 0xa42:0x7 DW_TAG_base_type
	.long	.Linfo_string89                 @ DW_AT_name
	.byte	8                               @ DW_AT_encoding
	.byte	1                               @ DW_AT_byte_size
	.byte	3                               @ Abbrev [3] 0xa49:0xb DW_TAG_typedef
	.long	56                              @ DW_AT_type
	.long	.Linfo_string5                  @ DW_AT_name
	.byte	4                               @ DW_AT_decl_file
	.byte	18                              @ DW_AT_decl_line
	.byte	3                               @ Abbrev [3] 0xa54:0xb DW_TAG_typedef
	.long	2655                            @ DW_AT_type
	.long	.Linfo_string107                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	128                             @ DW_AT_decl_line
	.byte	22                              @ Abbrev [22] 0xa5f:0x35 DW_TAG_structure_type
	.byte	112                             @ DW_AT_byte_size
	.byte	3                               @ DW_AT_decl_file
	.byte	123                             @ DW_AT_decl_line
	.byte	20                              @ Abbrev [20] 0xa63:0xc DW_TAG_member
	.long	.Linfo_string100                @ DW_AT_name
	.long	2708                            @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	124                             @ DW_AT_decl_line
	.byte	0                               @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0xa6f:0xc DW_TAG_member
	.long	.Linfo_string103                @ DW_AT_name
	.long	2738                            @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	125                             @ DW_AT_decl_line
	.byte	88                              @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0xa7b:0xc DW_TAG_member
	.long	.Linfo_string105                @ DW_AT_name
	.long	2720                            @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	126                             @ DW_AT_decl_line
	.byte	96                              @ DW_AT_data_member_location
	.byte	20                              @ Abbrev [20] 0xa87:0xc DW_TAG_member
	.long	.Linfo_string106                @ DW_AT_name
	.long	2720                            @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	127                             @ DW_AT_decl_line
	.byte	104                             @ DW_AT_data_member_location
	.byte	0                               @ End Of Children Mark
	.byte	23                              @ Abbrev [23] 0xa94:0xc DW_TAG_array_type
	.long	2720                            @ DW_AT_type
	.byte	24                              @ Abbrev [24] 0xa99:0x6 DW_TAG_subrange_type
	.long	2574                            @ DW_AT_type
	.byte	11                              @ DW_AT_count
	.byte	0                               @ End Of Children Mark
	.byte	3                               @ Abbrev [3] 0xaa0:0xb DW_TAG_typedef
	.long	2731                            @ DW_AT_type
	.long	.Linfo_string102                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	129                             @ DW_AT_decl_line
	.byte	2                               @ Abbrev [2] 0xaab:0x7 DW_TAG_base_type
	.long	.Linfo_string101                @ DW_AT_name
	.byte	7                               @ DW_AT_encoding
	.byte	8                               @ DW_AT_byte_size
	.byte	3                               @ Abbrev [3] 0xab2:0xb DW_TAG_typedef
	.long	56                              @ DW_AT_type
	.long	.Linfo_string104                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	124                             @ DW_AT_decl_line
	.byte	8                               @ Abbrev [8] 0xabd:0x5 DW_TAG_const_type
	.long	63                              @ DW_AT_type
	.byte	7                               @ Abbrev [7] 0xac2:0x5 DW_TAG_pointer_type
	.long	2759                            @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0xac7:0x5 DW_TAG_const_type
	.long	2598                            @ DW_AT_type
	.byte	0                               @ End Of Children Mark
.Ldebug_info_end0:
	.section	.debug_ranges,"",%progbits
.Ldebug_ranges0:
	.long	.Ltmp5-.Lfunc_begin0
	.long	.Ltmp7-.Lfunc_begin0
	.long	.Ltmp8-.Lfunc_begin0
	.long	.Ltmp10-.Lfunc_begin0
	.long	.Ltmp11-.Lfunc_begin0
	.long	.Ltmp12-.Lfunc_begin0
	.long	.Ltmp15-.Lfunc_begin0
	.long	.Ltmp67-.Lfunc_begin0
	.long	.Ltmp76-.Lfunc_begin0
	.long	.Ltmp77-.Lfunc_begin0
	.long	.Ltmp128-.Lfunc_begin0
	.long	.Ltmp129-.Lfunc_begin0
	.long	.Ltmp130-.Lfunc_begin0
	.long	.Ltmp131-.Lfunc_begin0
	.long	0
	.long	0
.Ldebug_ranges1:
	.long	.Ltmp67-.Lfunc_begin0
	.long	.Ltmp68-.Lfunc_begin0
	.long	.Ltmp70-.Lfunc_begin0
	.long	.Ltmp75-.Lfunc_begin0
	.long	.Ltmp79-.Lfunc_begin0
	.long	.Ltmp126-.Lfunc_begin0
	.long	.Ltmp131-.Lfunc_begin0
	.long	.Ltmp132-.Lfunc_begin0
	.long	0
	.long	0
.Ldebug_ranges2:
	.long	.Ltmp210-.Lfunc_begin0
	.long	.Ltmp211-.Lfunc_begin0
	.long	.Ltmp212-.Lfunc_begin0
	.long	.Ltmp213-.Lfunc_begin0
	.long	.Ltmp219-.Lfunc_begin0
	.long	.Ltmp234-.Lfunc_begin0
	.long	.Ltmp235-.Lfunc_begin0
	.long	.Ltmp236-.Lfunc_begin0
	.long	.Ltmp237-.Lfunc_begin0
	.long	.Ltmp239-.Lfunc_begin0
	.long	.Ltmp241-.Lfunc_begin0
	.long	.Ltmp443-.Lfunc_begin0
	.long	0
	.long	0
.Ldebug_ranges3:
	.long	.Ltmp210-.Lfunc_begin0
	.long	.Ltmp211-.Lfunc_begin0
	.long	.Ltmp212-.Lfunc_begin0
	.long	.Ltmp213-.Lfunc_begin0
	.long	.Ltmp414-.Lfunc_begin0
	.long	.Ltmp443-.Lfunc_begin0
	.long	0
	.long	0
.Ldebug_ranges4:
	.long	.Ltmp320-.Lfunc_begin0
	.long	.Ltmp322-.Lfunc_begin0
	.long	.Ltmp323-.Lfunc_begin0
	.long	.Ltmp325-.Lfunc_begin0
	.long	.Ltmp328-.Lfunc_begin0
	.long	.Ltmp350-.Lfunc_begin0
	.long	0
	.long	0
.Ldebug_ranges5:
	.long	.Ltmp483-.Lfunc_begin0
	.long	.Ltmp485-.Lfunc_begin0
	.long	.Ltmp486-.Lfunc_begin0
	.long	.Ltmp487-.Lfunc_begin0
	.long	.Ltmp488-.Lfunc_begin0
	.long	.Ltmp500-.Lfunc_begin0
	.long	.Ltmp503-.Lfunc_begin0
	.long	.Ltmp504-.Lfunc_begin0
	.long	.Ltmp505-.Lfunc_begin0
	.long	.Ltmp508-.Lfunc_begin0
	.long	.Ltmp509-.Lfunc_begin0
	.long	.Ltmp510-.Lfunc_begin0
	.long	.Ltmp511-.Lfunc_begin0
	.long	.Ltmp515-.Lfunc_begin0
	.long	.Ltmp516-.Lfunc_begin0
	.long	.Ltmp520-.Lfunc_begin0
	.long	0
	.long	0
.Ldebug_ranges6:
	.long	.Ltmp528-.Lfunc_begin0
	.long	.Ltmp530-.Lfunc_begin0
	.long	.Ltmp531-.Lfunc_begin0
	.long	.Ltmp532-.Lfunc_begin0
	.long	.Ltmp533-.Lfunc_begin0
	.long	.Ltmp534-.Lfunc_begin0
	.long	.Ltmp535-.Lfunc_begin0
	.long	.Ltmp545-.Lfunc_begin0
	.long	.Ltmp548-.Lfunc_begin0
	.long	.Ltmp549-.Lfunc_begin0
	.long	.Ltmp550-.Lfunc_begin0
	.long	.Ltmp552-.Lfunc_begin0
	.long	.Ltmp553-.Lfunc_begin0
	.long	.Ltmp554-.Lfunc_begin0
	.long	.Ltmp555-.Lfunc_begin0
	.long	.Ltmp558-.Lfunc_begin0
	.long	.Ltmp559-.Lfunc_begin0
	.long	.Ltmp563-.Lfunc_begin0
	.long	0
	.long	0
.Ldebug_ranges7:
	.long	.Ltmp565-.Lfunc_begin0
	.long	.Ltmp566-.Lfunc_begin0
	.long	.Ltmp567-.Lfunc_begin0
	.long	.Ltmp568-.Lfunc_begin0
	.long	.Ltmp569-.Lfunc_begin0
	.long	.Ltmp570-.Lfunc_begin0
	.long	.Ltmp571-.Lfunc_begin0
	.long	.Ltmp575-.Lfunc_begin0
	.long	0
	.long	0
	.section	.debug_str,"MS",%progbits,1
.Linfo_string0:
	.asciz	"clang version 22.1.8"          @ string offset=0
.Linfo_string1:
	.asciz	"D:\\1\\work\\dev\\fibroscan\\cwmwfe\\rf_modulus\\c\\core/te_xcorr.c" @ string offset=21
.Linfo_string2:
	.asciz	"D:/1/work/dev/fibroscan/cwmwfe/rf_modulus/c/stm32" @ string offset=81
.Linfo_string3:
	.asciz	"double"                        @ string offset=131
.Linfo_string4:
	.asciz	"unsigned int"                  @ string offset=138
.Linfo_string5:
	.asciz	"size_t"                        @ string offset=151
.Linfo_string6:
	.asciz	"int"                           @ string offset=158
.Linfo_string7:
	.asciz	"range_idx"                     @ string offset=162
.Linfo_string8:
	.asciz	"x"                             @ string offset=172
.Linfo_string9:
	.asciz	"n"                             @ string offset=174
.Linfo_string10:
	.asciz	"lo"                            @ string offset=176
.Linfo_string11:
	.asciz	"hi"                            @ string offset=179
.Linfo_string12:
	.asciz	"i0"                            @ string offset=182
.Linfo_string13:
	.asciz	"i1"                            @ string offset=185
.Linfo_string14:
	.asciz	"i"                             @ string offset=188
.Linfo_string15:
	.asciz	"xc_at"                         @ string offset=190
.Linfo_string16:
	.asciz	"row"                           @ string offset=196
.Linfo_string17:
	.asciz	"ref"                           @ string offset=200
.Linfo_string18:
	.asciz	"L"                             @ string offset=204
.Linfo_string19:
	.asciz	"t0"                            @ string offset=206
.Linfo_string20:
	.asciz	"t1"                            @ string offset=209
.Linfo_string21:
	.asciz	"s"                             @ string offset=212
.Linfo_string22:
	.asciz	"t"                             @ string offset=214
.Linfo_string23:
	.asciz	"te_xcorr"                      @ string offset=216
.Linfo_string24:
	.asciz	"c"                             @ string offset=225
.Linfo_string25:
	.asciz	"cfg"                           @ string offset=227
.Linfo_string26:
	.asciz	"fs_mhz"                        @ string offset=231
.Linfo_string27:
	.asciz	"f0_mhz"                        @ string offset=238
.Linfo_string28:
	.asciz	"c_us"                          @ string offset=245
.Linfo_string29:
	.asciz	"prf_khz"                       @ string offset=250
.Linfo_string30:
	.asciz	"z0_mm"                         @ string offset=258
.Linfo_string31:
	.asciz	"n_pre"                         @ string offset=264
.Linfo_string32:
	.asciz	"dec"                           @ string offset=270
.Linfo_string33:
	.asciz	"lpf_taps"                      @ string offset=274
.Linfo_string34:
	.asciz	"lpf_cut_mhz"                   @ string offset=283
.Linfo_string35:
	.asciz	"loupas_half_mm"                @ string offset=295
.Linfo_string36:
	.asciz	"strain_half_mm"                @ string offset=310
.Linfo_string37:
	.asciz	"z_out"                         @ string offset=325
.Linfo_string38:
	.asciz	"__ARRAY_SIZE_TYPE__"           @ string offset=331
.Linfo_string39:
	.asciz	"roi_z"                         @ string offset=351
.Linfo_string40:
	.asciz	"roi_t_max"                     @ string offset=357
.Linfo_string41:
	.asciz	"bank"                          @ string offset=367
.Linfo_string42:
	.asciz	"disp"                          @ string offset=372
.Linfo_string43:
	.asciz	"lam"                           @ string offset=377
.Linfo_string44:
	.asciz	"q"                             @ string offset=381
.Linfo_string45:
	.asciz	"rho"                           @ string offset=383
.Linfo_string46:
	.asciz	"jk_groups"                     @ string offset=387
.Linfo_string47:
	.asciz	"n_cand"                        @ string offset=397
.Linfo_string48:
	.asciz	"n_fine"                        @ string offset=404
.Linfo_string49:
	.asciz	"margin_mm"                     @ string offset=411
.Linfo_string50:
	.asciz	"want_noise_ci"                 @ string offset=421
.Linfo_string51:
	.asciz	"te_cfg_t"                      @ string offset=435
.Linfo_string52:
	.asciz	"ns"                            @ string offset=444
.Linfo_string53:
	.asciz	"nl"                            @ string offset=447
.Linfo_string54:
	.asciz	"nd"                            @ string offset=450
.Linfo_string55:
	.asciz	"nz"                            @ string offset=453
.Linfo_string56:
	.asciz	"nb"                            @ string offset=456
.Linfo_string57:
	.asciz	"n_in"                          @ string offset=459
.Linfo_string58:
	.asciz	"state"                         @ string offset=464
.Linfo_string59:
	.asciz	"dz_rf"                         @ string offset=470
.Linfo_string60:
	.asciz	"fbar"                          @ string offset=476
.Linfo_string61:
	.asciz	"half_wl"                       @ string offset=481
.Linfo_string62:
	.asciz	"k_ph"                          @ string offset=489
.Linfo_string63:
	.asciz	"fdec"                          @ string offset=494
.Linfo_string64:
	.asciz	"k_lo"                          @ string offset=499
.Linfo_string65:
	.asciz	"k_hi"                          @ string offset=504
.Linfo_string66:
	.asciz	"hw_l"                          @ string offset=509
.Linfo_string67:
	.asciz	"hw_s"                          @ string offset=514
.Linfo_string68:
	.asciz	"rff"                           @ string offset=519
.Linfo_string69:
	.asciz	"float"                         @ string offset=523
.Linfo_string70:
	.asciz	"te_real"                       @ string offset=529
.Linfo_string71:
	.asciz	"mix"                           @ string offset=537
.Linfo_string72:
	.asciz	"hc"                            @ string offset=541
.Linfo_string73:
	.asciz	"Y"                             @ string offset=544
.Linfo_string74:
	.asciz	"A0"                            @ string offset=546
.Linfo_string75:
	.asciz	"Aprev"                         @ string offset=549
.Linfo_string76:
	.asciz	"Cb"                            @ string offset=555
.Linfo_string77:
	.asciz	"Ct"                            @ string offset=558
.Linfo_string78:
	.asciz	"ph"                            @ string offset=561
.Linfo_string79:
	.asciz	"e"                             @ string offset=564
.Linfo_string80:
	.asciz	"P"                             @ string offset=566
.Linfo_string81:
	.asciz	"z"                             @ string offset=568
.Linfo_string82:
	.asciz	"fcacc"                         @ string offset=570
.Linfo_string83:
	.asciz	"unw_prev"                      @ string offset=576
.Linfo_string84:
	.asciz	"unw_cum"                       @ string offset=585
.Linfo_string85:
	.asciz	"fc"                            @ string offset=593
.Linfo_string86:
	.asciz	"scr"                           @ string offset=596
.Linfo_string87:
	.asciz	"ki"                            @ string offset=600
.Linfo_string88:
	.asciz	"est"                           @ string offset=603
.Linfo_string89:
	.asciz	"unsigned char"                 @ string offset=607
.Linfo_string90:
	.asciz	"est_cap"                       @ string offset=621
.Linfo_string91:
	.asciz	"A"                             @ string offset=629
.Linfo_string92:
	.asciz	"B"                             @ string offset=631
.Linfo_string93:
	.asciz	"M"                             @ string offset=633
.Linfo_string94:
	.asciz	"kz"                            @ string offset=635
.Linfo_string95:
	.asciz	"kt"                            @ string offset=638
.Linfo_string96:
	.asciz	"noise_s"                       @ string offset=641
.Linfo_string97:
	.asciz	"noise_rz"                      @ string offset=649
.Linfo_string98:
	.asciz	"noise_rt"                      @ string offset=658
.Linfo_string99:
	.asciz	"prof"                          @ string offset=667
.Linfo_string100:
	.asciz	"ticks"                         @ string offset=672
.Linfo_string101:
	.asciz	"unsigned long long"            @ string offset=678
.Linfo_string102:
	.asciz	"uint64_t"                      @ string offset=697
.Linfo_string103:
	.asciz	"q_evals"                       @ string offset=706
.Linfo_string104:
	.asciz	"uint32_t"                      @ string offset=714
.Linfo_string105:
	.asciz	"q_entries"                     @ string offset=723
.Linfo_string106:
	.asciz	"q_fma"                         @ string offset=733
.Linfo_string107:
	.asciz	"te_prof_t"                     @ string offset=739
.Linfo_string108:
	.asciz	"te_ctx_t"                      @ string offset=749
.Linfo_string109:
	.asciz	"roi_t1"                        @ string offset=758
.Linfo_string110:
	.asciz	"tmp"                           @ string offset=765
.Linfo_string111:
	.asciz	"cc"                            @ string offset=769
.Linfo_string112:
	.asciz	"ok"                            @ string offset=772
.Linfo_string113:
	.asciz	"e0"                            @ string offset=775
.Linfo_string114:
	.asciz	"zm"                            @ string offset=778
.Linfo_string115:
	.asciz	"dm"                            @ string offset=781
.Linfo_string116:
	.asciz	"sxx"                           @ string offset=784
.Linfo_string117:
	.asciz	"sxy"                           @ string offset=788
.Linfo_string118:
	.asciz	"rss"                           @ string offset=792
.Linfo_string119:
	.asciz	"iz0"                           @ string offset=796
.Linfo_string120:
	.asciz	"iz1"                           @ string offset=800
.Linfo_string121:
	.asciz	"U"                             @ string offset=804
.Linfo_string122:
	.asciz	"it0"                           @ string offset=806
.Linfo_string123:
	.asciz	"it1"                           @ string offset=810
.Linfo_string124:
	.asciz	"nzr"                           @ string offset=814
.Linfo_string125:
	.asciz	"ntr"                           @ string offset=818
.Linfo_string126:
	.asciz	"k0"                            @ string offset=822
.Linfo_string127:
	.asciz	"mean"                          @ string offset=825
.Linfo_string128:
	.asciz	"delay"                         @ string offset=830
.Linfo_string129:
	.asciz	"dt"                            @ string offset=836
.Linfo_string130:
	.asciz	"z0"                            @ string offset=839
.Linfo_string131:
	.asciz	"k"                             @ string offset=842
.Linfo_string132:
	.asciz	"Lj"                            @ string offset=844
.Linfo_string133:
	.asciz	"jj"                            @ string offset=847
.Linfo_string134:
	.asciz	"nrm"                           @ string offset=850
.Linfo_string135:
	.asciz	"y0"                            @ string offset=854
.Linfo_string136:
	.asciz	"y1"                            @ string offset=857
.Linfo_string137:
	.asciz	"y2"                            @ string offset=860
.Linfo_string138:
	.asciz	"den"                           @ string offset=863
.Linfo_string139:
	.asciz	"delta"                         @ string offset=867
.Linfo_string140:
	.asciz	"ek"                            @ string offset=873
.Linfo_string141:
	.asciz	"dz"                            @ string offset=876
.Linfo_string142:
	.asciz	"llo"                           @ string offset=879
.Linfo_string143:
	.asciz	"lhi"                           @ string offset=883
.Linfo_string144:
	.asciz	"lmin"                          @ string offset=887
.Linfo_string145:
	.asciz	"lmax"                          @ string offset=892
.Linfo_string146:
	.asciz	"j"                             @ string offset=897
.Linfo_string147:
	.asciz	"best"                          @ string offset=899
.Linfo_string148:
	.asciz	"v"                             @ string offset=904
.Linfo_string149:
	.asciz	"dzk"                           @ string offset=906
.Linfo_string150:
	.asciz	"slope"                         @ string offset=910
.Linfo_string151:
	.asciz	"b0"                            @ string offset=916
.Linfo_string152:
	.asciz	"r"                             @ string offset=919
.Linfo_string153:
	.asciz	"s2"                            @ string offset=921
.Linfo_string154:
	.asciz	"se"                            @ string offset=924
.Linfo_string155:
	.asciz	"cs"                            @ string offset=927
.Linfo_string156:
	.asciz	"hi_s"                          @ string offset=930
.Linfo_string157:
	.asciz	"lo_s"                          @ string offset=935
	.ident	"clang version 22.1.8"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
	.section	.debug_line,"",%progbits
.Lline_table_start0:
