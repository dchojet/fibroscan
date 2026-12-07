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
	.file	"te_map.c"
	.file	1 "D:\\1\\work\\dev\\fibroscan\\cwmwfe\\rf_modulus\\c\\core" "te_core.h"
	.file	2 "D:\\1\\work\\dev\\fibroscan\\cwmwfe\\.venv\\Lib\\site-packages\\ziglang\\lib\\libc\\include\\arm-linux-musl/bits" "alltypes.h"
	.section	.text.te_maps,"ax",%progbits
	.globl	te_maps                         @ -- Begin function te_maps
	.p2align	3
	.type	te_maps,%function
	.code	16
	.thumb_func
te_maps:                                @ @te_maps
.Lfunc_begin0:
	.file	3 "D:\\1\\work\\dev\\fibroscan\\cwmwfe\\rf_modulus\\c\\core" "te_map.c"
	.loc	3 18 0                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:18:0
	.fnstart
	.cfi_sections .debug_frame
	.cfi_startproc
@ %bb.0:
	@DEBUG_VALUE: te_maps:c <- $r0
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
	.vsave	{d8, d9}
	vpush	{d8, d9}
	.cfi_offset d9, -48
	.cfi_offset d8, -56
	.pad	#576
	sub.w	sp, sp, #576
	mov	r5, r0
.Ltmp0:
	@DEBUG_VALUE: te_maps:c <- $r5
	@DEBUG_VALUE: te_maps:g <- $r5
	.loc	3 20 35 prologue_end            @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:20:35
	ldr.w	r4, [r0, #196]
.Ltmp1:
	@DEBUG_VALUE: te_maps:nl <- $r4
	.loc	3 20 23                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:20:23
	ldr.w	r10, [r0, #204]
.Ltmp2:
	@DEBUG_VALUE: te_maps:nz <- $r10
	.loc	3 20 47                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:20:47
	ldr.w	r0, [r0, #276]
.Ltmp3:
	@DEBUG_VALUE: te_maps:hw <- $r0
	.loc	3 22 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:22:5
	str	r0, [sp, #8]                    @ 4-byte Spill
.Ltmp4:
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	bl	te_prof_now
.Ltmp5:
	.loc	3 25 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:25:5
	cmp.w	r10, #1
.Ltmp6:
	.loc	3 22 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:22:5
	str	r0, [sp]                        @ 4-byte Spill
.Ltmp7:
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:i <- 0
	.loc	3 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:5
	str	r5, [sp, #48]                   @ 4-byte Spill
.Ltmp8:
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	.loc	3 25 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:25:5
	blt.w	.LBB0_73
.Ltmp9:
@ %bb.1:
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:i <- 0
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_maps:nz <- $r10
	@DEBUG_VALUE: te_maps:nl <- $r4
	.loc	3 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:5
	ldr	r0, [sp, #48]                   @ 4-byte Reload
	.loc	3 25 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:25:5
	and	r6, r10, #3
	movs	r5, #0
	str	r4, [sp, #32]                   @ 4-byte Spill
	ldr.w	r9, [r0, #332]
	ldr.w	r8, [r0, #344]
	lsrs.w	r0, r10, #2
	str.w	r10, [sp, #4]                   @ 4-byte Spill
	beq.w	.LBB0_6
.Ltmp10:
@ %bb.2:
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:i <- 0
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_maps:nz <- $r10
	@DEBUG_VALUE: te_maps:nl <- $r4
	.loc	3 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:5
	vmov.f64	d8, #2.500000e-01
	.loc	3 25 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:25:5
	bic	r0, r0, #-536870912
	str	r6, [sp, #56]                   @ 4-byte Spill
	add.w	r4, r9, #56
.Ltmp11:
	.loc	3 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:5
	vldr	d9, .LCPI0_3
	.loc	3 25 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:25:5
	sub.w	r6, r8, #32
	sub.w	r10, r5, r0, lsl #2
.Ltmp12:
	.loc	3 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:5
	ldr.w	r11, [sp, #48]                  @ 4-byte Reload
	str.w	r8, [sp, #60]                   @ 4-byte Spill
.Ltmp13:
	.p2align	3
.LBB0_3:                                @ =>This Inner Loop Header: Depth=1
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_maps:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 56, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 64, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_stack_value] $r4, $r9
	.loc	3 26 60 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:60
	vldr	d1, [r4, #-56]
	.loc	3 26 39 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:39
	vldr	d0, [r4, #-48]
	.loc	3 26 33                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:33
	bl	atan2
.Ltmp14:
	.loc	3 26 82                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:82
	vldr	d1, [r11, #256]
	.loc	3 27 18 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:27:18
	add.w	r8, r6, #32
	.loc	3 26 77 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:77
	vmul.f64	d0, d0, d1
	.loc	3 26 24                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:24
	vldr	d1, [r11, #8]
	.loc	3 26 87                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:87
	vdiv.f64	d0, d0, d9
	.loc	3 27 31                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:27:31
	vmul.f64	d2, d1, d8
	.loc	3 26 31 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:31
	vadd.f64	d0, d1, d0
.Ltmp15:
	@DEBUG_VALUE: fc <- $d0
	.loc	3 27 20                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:27:20
	vcmp.f64	d0, d2
	vmrs	APSR_nzcv, fpscr
	vselgt.f64	d0, d0, d1
.Ltmp16:
	.loc	3 27 18 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:27:18
	vstr	d0, [r6, #32]
	.loc	3 26 60 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:60
	vldr	d1, [r4, #-40]
	.loc	3 26 39 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:39
	vldr	d0, [r4, #-32]
	.loc	3 26 33                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:33
	bl	atan2
.Ltmp17:
	.loc	3 26 82                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:82
	vldr	d1, [r11, #256]
.Ltmp18:
	@DEBUG_VALUE: te_maps:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 56, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 64, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 1, DW_OP_plus, DW_OP_stack_value] $r4, $r9
	.loc	3 26 77                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:77
	vmul.f64	d0, d0, d1
	.loc	3 26 24                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:24
	vldr	d1, [r11, #8]
	.loc	3 26 87                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:87
	vdiv.f64	d0, d0, d9
	.loc	3 27 31                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:27:31
	vmul.f64	d2, d1, d8
	.loc	3 26 31 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:31
	vadd.f64	d0, d1, d0
.Ltmp19:
	@DEBUG_VALUE: fc <- $d0
	.loc	3 27 20                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:27:20
	vcmp.f64	d0, d2
	vmrs	APSR_nzcv, fpscr
	vselgt.f64	d0, d0, d1
.Ltmp20:
	.loc	3 27 18 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:27:18
	vstr	d0, [r6, #40]
	.loc	3 26 60 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:60
	vldr	d1, [r4, #-24]
	.loc	3 26 39 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:39
	vldr	d0, [r4, #-16]
	.loc	3 26 33                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:33
	bl	atan2
.Ltmp21:
	.loc	3 26 82                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:82
	vldr	d1, [r11, #256]
.Ltmp22:
	@DEBUG_VALUE: te_maps:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 56, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 64, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 2, DW_OP_plus, DW_OP_stack_value] $r4, $r9
	.loc	3 26 77                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:77
	vmul.f64	d0, d0, d1
	.loc	3 26 24                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:24
	vldr	d1, [r11, #8]
	.loc	3 26 87                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:87
	vdiv.f64	d0, d0, d9
	.loc	3 27 31                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:27:31
	vmul.f64	d2, d1, d8
	.loc	3 26 31 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:31
	vadd.f64	d0, d1, d0
.Ltmp23:
	@DEBUG_VALUE: fc <- $d0
	.loc	3 27 20                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:27:20
	vcmp.f64	d0, d2
	vmrs	APSR_nzcv, fpscr
	vselgt.f64	d0, d0, d1
.Ltmp24:
	.loc	3 27 18 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:27:18
	vstr	d0, [r6, #48]
	.loc	3 26 60 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:60
	vldr	d1, [r4, #-8]
	.loc	3 26 39 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:39
	vldr	d0, [r4]
	.loc	3 26 33                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:33
	bl	atan2
.Ltmp25:
	.loc	3 26 82                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:82
	vldr	d1, [r11, #256]
.Ltmp26:
	@DEBUG_VALUE: te_maps:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 56, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 64, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 3, DW_OP_plus, DW_OP_stack_value] $r4, $r9
	.loc	3 25 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:25:5
	subs	r5, #4
	adds	r4, #64
.Ltmp27:
	.loc	3 26 77 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:77
	vmul.f64	d0, d0, d1
	.loc	3 26 24                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:24
	vldr	d1, [r11, #8]
	.loc	3 26 87                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:87
	vdiv.f64	d0, d0, d9
	.loc	3 27 31                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:27:31
	vmul.f64	d2, d1, d8
	.loc	3 26 31 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:31
	vadd.f64	d0, d1, d0
.Ltmp28:
	@DEBUG_VALUE: fc <- $d0
	.loc	3 27 20 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:27:20
	vcmp.f64	d0, d2
	vmrs	APSR_nzcv, fpscr
	vselgt.f64	d0, d0, d1
.Ltmp29:
	.loc	3 25 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:25:5
	cmp	r10, r5
.Ltmp30:
	.loc	3 27 18                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:27:18
	vstr	d0, [r6, #56]
.Ltmp31:
	@DEBUG_VALUE: te_maps:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 56, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 64, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r4, $r9
	.loc	3 0 18 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:18
	mov	r6, r8
.Ltmp32:
	.loc	3 25 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:25:5
	bne	.LBB0_3
.Ltmp33:
@ %bb.4:
	@DEBUG_VALUE: te_maps:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 56, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 64, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r4, $r9
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:5
	ldr	r6, [sp, #56]                   @ 4-byte Reload
	ldr.w	r10, [sp, #4]                   @ 4-byte Reload
	.loc	3 25 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:25:5
	cmp	r6, #0
	ldr	r4, [sp, #32]                   @ 4-byte Reload
.Ltmp34:
	.loc	3 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:5
	ldr.w	r8, [sp, #60]                   @ 4-byte Reload
	.loc	3 25 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:25:5
	beq	.LBB0_9
.Ltmp35:
@ %bb.5:
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:5
	rsbs	r5, r5, #0
.Ltmp36:
.LBB0_6:
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_maps:i <- $r5
	.loc	3 26 39 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:39
	add.w	r0, r9, r5, lsl #4
	.loc	3 26 60 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:60
	vldr	d1, [r0]
	.loc	3 26 39                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:39
	vldr	d0, [r0, #8]
	.loc	3 26 33                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:33
	bl	atan2
.Ltmp37:
	.loc	3 0 33                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:33
	ldr.w	r11, [sp, #48]                  @ 4-byte Reload
	.loc	3 27 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:27:9
	add.w	r0, r8, r5, lsl #3
	vldr	d8, .LCPI0_3
	vmov.f64	d9, #2.500000e-01
	.loc	3 26 82                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:82
	vldr	d2, [r11, #256]
	.loc	3 26 77                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:77
	vmul.f64	d0, d0, d2
	.loc	3 26 24                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:24
	vldr	d1, [r11, #8]
	.loc	3 26 87                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:87
	vdiv.f64	d0, d0, d8
	.loc	3 27 31                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:27:31
	vmul.f64	d2, d1, d9
	.loc	3 26 31 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:31
	vadd.f64	d0, d1, d0
.Ltmp38:
	@DEBUG_VALUE: fc <- $d0
	.loc	3 27 20 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:27:20
	vcmp.f64	d0, d2
	vmrs	APSR_nzcv, fpscr
	vselgt.f64	d0, d0, d1
.Ltmp39:
	.loc	3 25 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:25:5
	cmp	r6, #1
.Ltmp40:
	.loc	3 27 18                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:27:18
	vstr	d0, [r0]
.Ltmp41:
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r5
	.loc	3 25 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:25:5
	beq	.LBB0_9
.Ltmp42:
@ %bb.7:
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r5
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 25 26                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:25:26
	adds	r4, r5, #1
.Ltmp43:
	@DEBUG_VALUE: te_maps:i <- $r4
	.loc	3 26 39                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:39
	add.w	r0, r9, r4, lsl #4
	.loc	3 26 60 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:60
	vldr	d1, [r0]
	.loc	3 26 39                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:39
	vldr	d0, [r0, #8]
	.loc	3 26 33                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:33
	bl	atan2
.Ltmp44:
	.loc	3 26 82                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:82
	vldr	d1, [r11, #256]
	.loc	3 27 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:27:9
	add.w	r0, r8, r4, lsl #3
	ldr	r4, [sp, #32]                   @ 4-byte Reload
.Ltmp45:
	.loc	3 26 77                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:77
	vmul.f64	d0, d0, d1
	.loc	3 26 24                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:24
	vldr	d1, [r11, #8]
	.loc	3 26 87                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:87
	vdiv.f64	d0, d0, d8
	.loc	3 27 31                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:27:31
	vmul.f64	d2, d1, d9
	.loc	3 26 31 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:31
	vadd.f64	d0, d1, d0
.Ltmp46:
	@DEBUG_VALUE: fc <- $d0
	.loc	3 27 20 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:27:20
	vcmp.f64	d0, d2
	vmrs	APSR_nzcv, fpscr
	vselgt.f64	d0, d0, d1
.Ltmp47:
	.loc	3 25 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:25:5
	cmp	r6, #2
.Ltmp48:
	.loc	3 27 18                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:27:18
	vstr	d0, [r0]
.Ltmp49:
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r5
	.loc	3 25 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:25:5
	beq	.LBB0_9
.Ltmp50:
@ %bb.8:
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r5
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 25 26                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:25:26
	adds	r4, r5, #2
.Ltmp51:
	@DEBUG_VALUE: te_maps:i <- $r4
	.loc	3 26 39                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:39
	add.w	r0, r9, r4, lsl #4
	.loc	3 26 60 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:60
	vldr	d1, [r0]
	.loc	3 26 39                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:39
	vldr	d0, [r0, #8]
	.loc	3 26 33                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:33
	bl	atan2
.Ltmp52:
	.loc	3 26 82                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:82
	vldr	d1, [r11, #256]
	.loc	3 27 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:27:9
	add.w	r0, r8, r4, lsl #3
	ldr	r4, [sp, #32]                   @ 4-byte Reload
.Ltmp53:
	.loc	3 26 77                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:77
	vmul.f64	d0, d0, d1
	.loc	3 26 24                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:24
	vldr	d1, [r11, #8]
	.loc	3 26 87                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:87
	vdiv.f64	d0, d0, d8
	.loc	3 27 31                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:27:31
	vmul.f64	d2, d1, d9
	.loc	3 26 31 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:26:31
	vadd.f64	d0, d1, d0
.Ltmp54:
	@DEBUG_VALUE: fc <- $d0
	.loc	3 27 20                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:27:20
	vcmp.f64	d0, d2
	vmrs	APSR_nzcv, fpscr
	vselgt.f64	d0, d0, d1
.Ltmp55:
	.loc	3 27 18 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:27:18
	vstr	d0, [r0]
.Ltmp56:
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 3, DW_OP_stack_value] undef
.LBB0_9:
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_maps:i <- 0
	.loc	3 30 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:30:5
	subs	r0, r4, #1
	subs	r2, r4, #2
	str	r2, [sp, #52]                   @ 4-byte Spill
	and	r2, r0, #3
	bic	r3, r0, #3
	and	r0, r4, #3
	str	r0, [sp, #56]                   @ 4-byte Spill
	movw	r0, #65532
	movt	r0, #32767
	ldr.w	r1, [r11, #312]
	ands	r0, r4
	ldr.w	r9, [r11, #132]
	vldr	d0, .LCPI0_4
	ldr.w	lr, [r11, #344]
	add.w	r8, r1, #16
	vldr	d1, .LCPI0_5
	sub.w	r12, r1, #16
	rsb.w	r11, r0, #0
	movs	r5, #0
	str	r2, [sp, #60]                   @ 4-byte Spill
	lsls	r2, r4, #2
	str	r2, [sp, #12]                   @ 4-byte Spill
	b	.LBB0_12
.Ltmp57:
.LBB0_10:                               @   in Loop: Header=BB0_12 Depth=1
	@DEBUG_VALUE: te_maps:i <- $r5
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 0 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0
	vcvt.f32.f64	s4, d2
	vstr	s4, [r0, #8]
.Ltmp58:
	@DEBUG_VALUE: te_maps:n <- [DW_OP_plus_uconst 3, DW_OP_stack_value] undef
	.p2align	3
.LBB0_11:                               @   in Loop: Header=BB0_12 Depth=1
	@DEBUG_VALUE: te_maps:i <- $r5
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 30 26 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:30:26
	adds	r5, #1
.Ltmp59:
	@DEBUG_VALUE: te_maps:i <- $r5
	.loc	3 0 26 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:26
	ldr	r0, [sp, #12]                   @ 4-byte Reload
.Ltmp60:
	.loc	3 30 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:30:5
	cmp	r5, r10
	add	r8, r0
	add	r12, r0
	beq.w	.LBB0_35
.Ltmp61:
.LBB0_12:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_29 Depth 2
                                        @     Child Loop BB0_22 Depth 2
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_maps:i <- $r5
	.loc	3 32 36 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:32:36
	add.w	r0, lr, r5, lsl #3
.Ltmp62:
	.loc	3 33 21 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:33:21
	cmp.w	r9, #0
.Ltmp63:
	.loc	3 32 36 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:32:36
	vldr	d2, [r0]
	.loc	3 31 42                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:31:42
	mul	r0, r5, r4
	.loc	3 32 34 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:32:34
	vmul.f64	d2, d2, d0
.Ltmp64:
	@DEBUG_VALUE: den <- $d2
	.loc	3 31 30                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:31:30
	add.w	r0, r1, r0, lsl #2
.Ltmp65:
	@DEBUG_VALUE: row <- $r0
	.loc	3 33 21                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:33:21
	beq	.LBB0_19
.Ltmp66:
@ %bb.13:                               @   in Loop: Header=BB0_12 Depth=1
	@DEBUG_VALUE: row <- $r0
	@DEBUG_VALUE: den <- $d2
	@DEBUG_VALUE: te_maps:i <- $r5
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: cum <- 0.000000e+00
	.loc	3 39 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:39:13
	cmp	r4, #2
.Ltmp67:
	.loc	3 38 20                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:38:20
	mov.w	r2, #0
	str	r2, [r0]
.Ltmp68:
	@DEBUG_VALUE: te_maps:n <- 1
	.loc	3 39 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:39:13
	blt	.LBB0_11
.Ltmp69:
@ %bb.14:                               @   in Loop: Header=BB0_12 Depth=1
	@DEBUG_VALUE: te_maps:n <- 1
	@DEBUG_VALUE: cum <- 0.000000e+00
	@DEBUG_VALUE: row <- $r0
	@DEBUG_VALUE: den <- $d2
	@DEBUG_VALUE: te_maps:i <- $r5
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 13 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:13
	ldr	r2, [sp, #48]                   @ 4-byte Reload
	vldr	d3, [r2, #16]
	.loc	3 39 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:39:13
	ldr	r2, [sp, #52]                   @ 4-byte Reload
	vneg.f64	d3, d3
	cmp	r2, #3
	bhs.w	.LBB0_28
.Ltmp70:
@ %bb.15:                               @   in Loop: Header=BB0_12 Depth=1
	@DEBUG_VALUE: te_maps:n <- 1
	@DEBUG_VALUE: cum <- 0.000000e+00
	@DEBUG_VALUE: row <- $r0
	@DEBUG_VALUE: den <- $d2
	@DEBUG_VALUE: te_maps:i <- $r5
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 13                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:13
	movs	r6, #1
	vmov.f64	d4, d1
	.loc	3 39 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:39:13
	b	.LBB0_32
.Ltmp71:
	.loc	3 0 13                          @ :0:13
.Ltmp72:
	.p2align	3
@ %bb.16:
.LCPI0_3:
	.long	1413754136                      @ double 6.2831853071795862
	.long	1075388923
	.p2align	3
@ %bb.17:
.LCPI0_4:
	.long	1413754136                      @ double 12.566370614359172
	.long	1076437499
	.p2align	3
@ %bb.18:
.LCPI0_5:
	.long	0                               @ double 0
	.long	0
	.p2align	3
.LBB0_19:                               @   in Loop: Header=BB0_12 Depth=1
.Ltmp73:
	@DEBUG_VALUE: row <- $r0
	@DEBUG_VALUE: den <- $d2
	@DEBUG_VALUE: te_maps:i <- $r5
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: u0 <- undef
	@DEBUG_VALUE: te_maps:n <- 0
	.loc	3 35 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:13
	cmp	r4, #1
	blt	.LBB0_11
.Ltmp74:
@ %bb.20:                               @   in Loop: Header=BB0_12 Depth=1
	@DEBUG_VALUE: te_maps:n <- 0
	@DEBUG_VALUE: row <- $r0
	@DEBUG_VALUE: den <- $d2
	@DEBUG_VALUE: te_maps:i <- $r5
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 13 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:13
	vldr	s6, [r0]
	ldr	r2, [sp, #48]                   @ 4-byte Reload
	vcvt.f64.f32	d3, s6
	movs	r6, #0
	vldr	d4, [r2, #16]
	.loc	3 35 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:13
	cmp	r4, #4
	vnmul.f64	d3, d4, d3
	vneg.f64	d4, d4
	vdiv.f64	d3, d3, d2
.Ltmp75:
	@DEBUG_VALUE: u0 <- $d3
	blo	.LBB0_25
.Ltmp76:
@ %bb.21:                               @   in Loop: Header=BB0_12 Depth=1
	@DEBUG_VALUE: u0 <- $d3
	@DEBUG_VALUE: te_maps:n <- 0
	@DEBUG_VALUE: row <- $r0
	@DEBUG_VALUE: den <- $d2
	@DEBUG_VALUE: te_maps:i <- $r5
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 13                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:13
	mov	r4, r12
.Ltmp77:
	.p2align	3
.LBB0_22:                               @   Parent Loop BB0_12 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	@DEBUG_VALUE: u0 <- $d3
	@DEBUG_VALUE: row <- $r0
	@DEBUG_VALUE: den <- $d2
	@DEBUG_VALUE: te_maps:i <- $r5
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_maps:n <- [DW_OP_LLVM_arg 0, DW_OP_consts 18446744073709551600, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 4, DW_OP_LLVM_arg 2, DW_OP_plus_uconst 32, DW_OP_deref, DW_OP_mul, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_stack_value] $r12, $r1, $sp
	.loc	3 35 77 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:77
	vldr	s10, [r4, #16]
	vldr	s12, [r4, #20]
	.loc	3 35 69 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:69
	vcvt.f64.f32	d5, s10
	.loc	3 35 77                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:77
	vldr	s14, [r4, #24]
	.loc	3 35 69                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:69
	vcvt.f64.f32	d6, s12
	.loc	3 35 77                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:77
	add.w	r2, r4, #16
.Ltmp78:
	@DEBUG_VALUE: te_maps:n <- [DW_OP_constu 3, DW_OP_or, DW_OP_stack_value] $r12
	.loc	3 35 69                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:69
	vcvt.f64.f32	d7, s14
.Ltmp79:
	.loc	3 35 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:13
	subs	r6, #4
.Ltmp80:
	.loc	3 35 67                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:67
	vmul.f64	d5, d4, d5
.Ltmp81:
	.loc	3 35 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:13
	cmp	r11, r6
.Ltmp82:
	.loc	3 35 67                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:67
	vmul.f64	d6, d4, d6
	.loc	3 35 85                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:85
	vdiv.f64	d5, d5, d2
	vdiv.f64	d6, d6, d2
	.loc	3 35 91 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:91
	vsub.f64	d5, d5, d3
	.loc	3 35 67 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:67
	vmul.f64	d7, d4, d7
	.loc	3 35 47                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:47
	vcvt.f32.f64	s10, d5
	.loc	3 35 77                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:77
	vldr	s11, [r4, #28]
	.loc	3 35 45                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:45
	vstr	s10, [r4, #16]
	.loc	3 35 69                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:69
	vcvt.f64.f32	d8, s11
	.loc	3 35 91 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:91
	vsub.f64	d6, d6, d3
	.loc	3 35 67 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:67
	vmul.f64	d8, d4, d8
	.loc	3 35 85                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:85
	vdiv.f64	d7, d7, d2
	vdiv.f64	d8, d8, d2
	.loc	3 35 47                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:47
	vcvt.f32.f64	s12, d6
	.loc	3 35 45                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:45
	vstr	s12, [r4, #20]
	.loc	3 35 91                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:91
	vsub.f64	d7, d7, d3
	vsub.f64	d6, d8, d3
	.loc	3 35 47 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:47
	vcvt.f32.f64	s10, d7
	.loc	3 35 45 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:45
	vstr	s10, [r4, #24]
	.loc	3 35 47 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:47
	vcvt.f32.f64	s10, d6
	.loc	3 35 45 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:45
	vstr	s10, [r4, #28]
.Ltmp83:
	@DEBUG_VALUE: te_maps:n <- [DW_OP_LLVM_arg 0, DW_OP_consts 18446744073709551600, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 4, DW_OP_LLVM_arg 2, DW_OP_plus_uconst 32, DW_OP_deref, DW_OP_mul, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r12, $r1, $sp
	.loc	3 0 45                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:45
	mov	r4, r2
.Ltmp84:
	.loc	3 35 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:13
	bne	.LBB0_22
.Ltmp85:
@ %bb.23:                               @   in Loop: Header=BB0_12 Depth=1
	@DEBUG_VALUE: te_maps:n <- [DW_OP_LLVM_arg 0, DW_OP_consts 18446744073709551600, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 4, DW_OP_LLVM_arg 2, DW_OP_plus_uconst 32, DW_OP_deref, DW_OP_mul, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r12, $r1, $sp
	@DEBUG_VALUE: u0 <- $d3
	@DEBUG_VALUE: row <- $r0
	@DEBUG_VALUE: den <- $d2
	@DEBUG_VALUE: te_maps:i <- $r5
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	ldr	r2, [sp, #56]                   @ 4-byte Reload
	cmp	r2, #0
	ldr	r4, [sp, #32]                   @ 4-byte Reload
	beq.w	.LBB0_11
.Ltmp86:
@ %bb.24:                               @   in Loop: Header=BB0_12 Depth=1
	@DEBUG_VALUE: te_maps:n <- [DW_OP_LLVM_arg 0, DW_OP_consts 18446744073709551600, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 4, DW_OP_LLVM_arg 2, DW_OP_plus_uconst 32, DW_OP_deref, DW_OP_mul, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r12, $r1, $sp
	@DEBUG_VALUE: u0 <- $d3
	@DEBUG_VALUE: row <- $r0
	@DEBUG_VALUE: den <- $d2
	@DEBUG_VALUE: te_maps:i <- $r5
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 13 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:13
	rsbs	r6, r6, #0
.Ltmp87:
.LBB0_25:                               @   in Loop: Header=BB0_12 Depth=1
	@DEBUG_VALUE: u0 <- $d3
	@DEBUG_VALUE: row <- $r0
	@DEBUG_VALUE: den <- $d2
	@DEBUG_VALUE: te_maps:i <- $r5
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_maps:n <- $r6
	.loc	3 35 77 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:77
	add.w	r0, r0, r6, lsl #2
.Ltmp88:
	.loc	3 35 13 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:13
	ldr	r2, [sp, #56]                   @ 4-byte Reload
	cmp	r2, #1
.Ltmp89:
	.loc	3 35 77                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:77
	vldr	s10, [r0]
	.loc	3 35 69                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:69
	vcvt.f64.f32	d5, s10
	.loc	3 35 67                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:67
	vmul.f64	d5, d4, d5
	.loc	3 35 85                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:85
	vdiv.f64	d5, d5, d2
	.loc	3 35 91 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:91
	vsub.f64	d5, d5, d3
	.loc	3 35 47 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:47
	vcvt.f32.f64	s10, d5
	.loc	3 35 45                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:45
	vstr	s10, [r0]
.Ltmp90:
	@DEBUG_VALUE: te_maps:n <- [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
	.loc	3 0 45                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:45
	beq.w	.LBB0_11
.Ltmp91:
@ %bb.26:                               @   in Loop: Header=BB0_12 Depth=1
	@DEBUG_VALUE: u0 <- $d3
	@DEBUG_VALUE: den <- $d2
	@DEBUG_VALUE: te_maps:i <- $r5
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_maps:n <- [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
	.loc	3 35 77 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:77
	vldr	s10, [r0, #4]
.Ltmp92:
	.loc	3 35 13 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:13
	ldr	r2, [sp, #56]                   @ 4-byte Reload
.Ltmp93:
	.loc	3 35 69                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:69
	vcvt.f64.f32	d5, s10
.Ltmp94:
	.loc	3 35 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:13
	cmp	r2, #2
.Ltmp95:
	.loc	3 35 67                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:67
	vmul.f64	d5, d4, d5
	.loc	3 35 85                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:85
	vdiv.f64	d5, d5, d2
	.loc	3 35 91 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:91
	vsub.f64	d5, d5, d3
	.loc	3 35 47 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:47
	vcvt.f32.f64	s10, d5
	.loc	3 35 45                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:45
	vstr	s10, [r0, #4]
.Ltmp96:
	@DEBUG_VALUE: te_maps:n <- [DW_OP_plus_uconst 2, DW_OP_stack_value] undef
	.loc	3 0 45                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:45
	beq.w	.LBB0_11
.Ltmp97:
@ %bb.27:                               @   in Loop: Header=BB0_12 Depth=1
	@DEBUG_VALUE: u0 <- $d3
	@DEBUG_VALUE: den <- $d2
	@DEBUG_VALUE: te_maps:i <- $r5
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_maps:n <- [DW_OP_plus_uconst 2, DW_OP_stack_value] undef
	.loc	3 35 77 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:77
	vldr	s10, [r0, #8]
	.loc	3 35 69 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:69
	vcvt.f64.f32	d5, s10
	.loc	3 35 67                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:67
	vmul.f64	d4, d4, d5
	.loc	3 35 85                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:85
	vdiv.f64	d2, d4, d2
.Ltmp98:
	.loc	3 35 91                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:91
	vsub.f64	d2, d2, d3
	.loc	3 35 47                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:35:47
	b	.LBB0_10
.Ltmp99:
.LBB0_28:                               @   in Loop: Header=BB0_12 Depth=1
	@DEBUG_VALUE: te_maps:n <- 1
	@DEBUG_VALUE: cum <- 0.000000e+00
	@DEBUG_VALUE: row <- $r0
	@DEBUG_VALUE: den <- $d2
	@DEBUG_VALUE: te_maps:i <- $r5
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 47                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:47
	vmov.f64	d4, d1
	movs	r6, #0
	mov	r4, r8
.Ltmp100:
	.p2align	3
.LBB0_29:                               @   Parent Loop BB0_12 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	@DEBUG_VALUE: row <- $r0
	@DEBUG_VALUE: den <- $d2
	@DEBUG_VALUE: te_maps:i <- $r5
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_maps:n <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r8
	@DEBUG_VALUE: cum <- $d4
	.loc	3 40 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:44
	vldr	s10, [r4, #-12]
	vldr	s12, [r4, #-8]
	.loc	3 40 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:36
	vcvt.f64.f32	d5, s10
	.loc	3 40 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:44
	vldr	s14, [r4]
	.loc	3 40 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:36
	vcvt.f64.f32	d6, s12
.Ltmp101:
	.loc	3 39 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:39:13
	adds	r6, #4
.Ltmp102:
	.loc	3 40 36 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:36
	vcvt.f64.f32	d7, s14
.Ltmp103:
	.loc	3 39 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:39:13
	cmp	r3, r6
.Ltmp104:
	.loc	3 40 34                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:34
	vmul.f64	d5, d3, d5
	vmul.f64	d6, d3, d6
	.loc	3 40 52 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:52
	vdiv.f64	d5, d5, d2
	.loc	3 40 34                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:34
	vmul.f64	d7, d3, d7
	.loc	3 40 21                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:21
	vadd.f64	d4, d4, d5
.Ltmp105:
	@DEBUG_VALUE: cum <- $d4
	.loc	3 40 52                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:52
	vdiv.f64	d5, d6, d2
	.loc	3 40 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:44
	vldr	s12, [r4, #-4]
	.loc	3 40 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:36
	vcvt.f64.f32	d6, s12
	.loc	3 40 21 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:21
	vadd.f64	d5, d4, d5
.Ltmp106:
	@DEBUG_VALUE: cum <- $d5
	.loc	3 40 34 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:34
	vmul.f64	d6, d3, d6
	.loc	3 40 52                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:52
	vdiv.f64	d7, d7, d2
	vdiv.f64	d6, d6, d2
	.loc	3 41 26 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:41:26
	vcvt.f32.f64	s8, d4
	.loc	3 41 24 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:41:24
	vstr	s8, [r4, #-12]
	.loc	3 40 21 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:21
	vadd.f64	d6, d5, d6
.Ltmp107:
	@DEBUG_VALUE: cum <- $d6
	.loc	3 41 26                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:41:26
	vcvt.f32.f64	s10, d5
	.loc	3 41 24 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:41:24
	vstr	s10, [r4, #-8]
	.loc	3 40 21 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:21
	vadd.f64	d4, d6, d7
.Ltmp108:
	@DEBUG_VALUE: cum <- $d4
	.loc	3 41 26                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:41:26
	vcvt.f32.f64	s10, d6
	.loc	3 41 24 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:41:24
	vstr	s10, [r4, #-4]
	.loc	3 41 26 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:41:26
	vcvt.f32.f64	s10, d4
	.loc	3 41 24 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:41:24
	vstr	s10, [r4]
.Ltmp109:
	@DEBUG_VALUE: te_maps:n <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 4, DW_OP_LLVM_arg 2, DW_OP_plus_uconst 32, DW_OP_deref, DW_OP_mul, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 5, DW_OP_plus, DW_OP_stack_value] $r8, $r1, $sp
	.loc	3 39 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:39:13
	add.w	r4, r4, #16
	bne	.LBB0_29
.Ltmp110:
@ %bb.30:                               @   in Loop: Header=BB0_12 Depth=1
	@DEBUG_VALUE: te_maps:n <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 4, DW_OP_LLVM_arg 2, DW_OP_plus_uconst 32, DW_OP_deref, DW_OP_mul, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 5, DW_OP_plus, DW_OP_stack_value] $r8, $r1, $sp
	@DEBUG_VALUE: cum <- $d4
	@DEBUG_VALUE: row <- $r0
	@DEBUG_VALUE: den <- $d2
	@DEBUG_VALUE: te_maps:i <- $r5
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	ldr	r2, [sp, #60]                   @ 4-byte Reload
	ldr	r4, [sp, #32]                   @ 4-byte Reload
	cmp	r2, #0
	beq.w	.LBB0_11
.Ltmp111:
@ %bb.31:                               @   in Loop: Header=BB0_12 Depth=1
	@DEBUG_VALUE: te_maps:n <- [DW_OP_LLVM_arg 0, DW_OP_consts 16, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 4, DW_OP_LLVM_arg 2, DW_OP_plus_uconst 32, DW_OP_deref, DW_OP_mul, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 5, DW_OP_plus, DW_OP_stack_value] $r8, $r1, $sp
	@DEBUG_VALUE: cum <- $d4
	@DEBUG_VALUE: row <- $r0
	@DEBUG_VALUE: den <- $d2
	@DEBUG_VALUE: te_maps:i <- $r5
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 13 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:13
	adds	r6, #1
.Ltmp112:
.LBB0_32:                               @   in Loop: Header=BB0_12 Depth=1
	@DEBUG_VALUE: row <- $r0
	@DEBUG_VALUE: den <- $d2
	@DEBUG_VALUE: te_maps:i <- $r5
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_maps:n <- $r6
	@DEBUG_VALUE: cum <- $d4
	.loc	3 40 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:44
	add.w	r0, r0, r6, lsl #2
.Ltmp113:
	.loc	3 39 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:39:13
	ldr	r2, [sp, #60]                   @ 4-byte Reload
	cmp	r2, #1
.Ltmp114:
	.loc	3 40 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:44
	vldr	s10, [r0]
	.loc	3 40 36 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:36
	vcvt.f64.f32	d5, s10
	.loc	3 40 34                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:34
	vmul.f64	d5, d3, d5
	.loc	3 40 52                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:52
	vdiv.f64	d5, d5, d2
	.loc	3 40 21                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:21
	vadd.f64	d4, d4, d5
.Ltmp115:
	@DEBUG_VALUE: cum <- $d4
	.loc	3 41 26 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:41:26
	vcvt.f32.f64	s10, d4
	.loc	3 41 24 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:41:24
	vstr	s10, [r0]
.Ltmp116:
	@DEBUG_VALUE: te_maps:n <- [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
	.loc	3 39 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:39:13
	beq.w	.LBB0_11
.Ltmp117:
@ %bb.33:                               @   in Loop: Header=BB0_12 Depth=1
	@DEBUG_VALUE: cum <- $d4
	@DEBUG_VALUE: den <- $d2
	@DEBUG_VALUE: te_maps:i <- $r5
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_maps:n <- [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
	@DEBUG_VALUE: cum <- $d4
	.loc	3 40 44 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:44
	vldr	s10, [r0, #4]
.Ltmp118:
	.loc	3 39 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:39:13
	ldr	r2, [sp, #60]                   @ 4-byte Reload
.Ltmp119:
	.loc	3 40 36 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:36
	vcvt.f64.f32	d5, s10
.Ltmp120:
	.loc	3 39 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:39:13
	cmp	r2, #2
.Ltmp121:
	.loc	3 40 34                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:34
	vmul.f64	d5, d3, d5
	.loc	3 40 52 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:52
	vdiv.f64	d5, d5, d2
	.loc	3 40 21                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:21
	vadd.f64	d4, d4, d5
.Ltmp122:
	@DEBUG_VALUE: cum <- $d4
	.loc	3 41 26 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:41:26
	vcvt.f32.f64	s10, d4
	.loc	3 41 24 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:41:24
	vstr	s10, [r0, #4]
.Ltmp123:
	@DEBUG_VALUE: te_maps:n <- [DW_OP_plus_uconst 2, DW_OP_stack_value] undef
	.loc	3 39 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:39:13
	beq.w	.LBB0_11
.Ltmp124:
@ %bb.34:                               @   in Loop: Header=BB0_12 Depth=1
	@DEBUG_VALUE: cum <- $d4
	@DEBUG_VALUE: den <- $d2
	@DEBUG_VALUE: te_maps:i <- $r5
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_maps:n <- [DW_OP_plus_uconst 2, DW_OP_stack_value] undef
	@DEBUG_VALUE: cum <- $d4
	.loc	3 40 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:44
	vldr	s10, [r0, #8]
	.loc	3 40 36 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:36
	vcvt.f64.f32	d5, s10
	.loc	3 40 34                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:34
	vmul.f64	d3, d3, d5
	.loc	3 40 52                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:52
	vdiv.f64	d2, d3, d2
.Ltmp125:
	.loc	3 40 21                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:40:21
	vadd.f64	d2, d4, d2
.Ltmp126:
	@DEBUG_VALUE: cum <- $d2
	.loc	3 0 21                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:21
	b	.LBB0_10
.Ltmp127:
.LBB0_35:
	@DEBUG_VALUE: te_maps:i <- $r5
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_maps:i <- 0
	.loc	3 46 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:46:5
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	lsls	r5, r4, #4
	vldr	d0, .LCPI0_5
	rsbs	r3, r0, #0
	add	r0, sp, #64
	movs	r2, #0
	subs	r0, #32
	str	r0, [sp, #28]                   @ 4-byte Spill
	str	r5, [sp, #24]                   @ 4-byte Spill
	b	.LBB0_37
.Ltmp128:
	.loc	3 0 5 is_stmt 0                 @ :0:5
.Ltmp129:
	.p2align	3
.LBB0_36:                               @   in Loop: Header=BB0_37 Depth=1
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	ldr	r2, [sp, #20]                   @ 4-byte Reload
	ldr	r3, [sp, #16]                   @ 4-byte Reload
.Ltmp130:
	.loc	3 46 26 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:46:26
	adds	r2, #1
.Ltmp131:
	@DEBUG_VALUE: te_maps:i <- $r2
	.loc	3 0 26 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:26
	ldr.w	r10, [sp, #4]                   @ 4-byte Reload
.Ltmp132:
	.loc	3 46 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:46:5
	cmp	r2, r10
	add.w	r3, r3, #1
	beq.w	.LBB0_73
.Ltmp133:
.LBB0_37:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_41 Depth 2
                                        @     Child Loop BB0_51 Depth 2
                                        @     Child Loop BB0_62 Depth 2
                                        @       Child Loop BB0_66 Depth 3
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:5
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	str	r2, [sp, #20]                   @ 4-byte Spill
.Ltmp134:
	.loc	3 47 19 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:47:19
	subs	r1, r2, r0
	.loc	3 47 48 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:47:48
	add	r2, r0
	.loc	3 47 46                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:47:46
	mov	r11, r10
	cmp	r2, r10
	it	lt
	addlt.w	r11, r2, #1
.Ltmp135:
	@DEBUG_VALUE: b <- $r11
	@DEBUG_VALUE: mean <- 0.000000e+00
	@DEBUG_VALUE: den <- 0.000000e+00
	.loc	3 47 19                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:47:19
	bic.w	r10, r1, r1, asr #31
.Ltmp136:
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: a <- $r10
	.loc	3 0 19                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:19
	str	r3, [sp, #16]                   @ 4-byte Spill
	vmov.f64	d1, d0
	.loc	3 49 19 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:49:19
	sub.w	r1, r11, r10
.Ltmp137:
	@DEBUG_VALUE: te_maps:k <- 0
	@DEBUG_VALUE: m <- $r1
	.loc	3 50 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:50:9
	cmp	r1, #1
.Ltmp138:
	.loc	3 47 19 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:47:19
	bic.w	r9, r3, r3, asr #31
.Ltmp139:
	.loc	3 50 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:50:9
	str	r1, [sp, #60]                   @ 4-byte Spill
.Ltmp140:
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	blt.w	.LBB0_58
.Ltmp141:
@ %bb.38:                               @   in Loop: Header=BB0_37 Depth=1
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: te_maps:k <- 0
	@DEBUG_VALUE: a <- $r10
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: den <- 0.000000e+00
	@DEBUG_VALUE: mean <- 0.000000e+00
	@DEBUG_VALUE: b <- $r11
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 9 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:9
	ldr	r0, [sp, #48]                   @ 4-byte Reload
	.loc	3 50 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:50:9
	sub.w	r2, r10, r11
	lsl.w	r8, r9, #3
	cmn.w	r2, #4
	ldr.w	r12, [r0, #324]
	ldr	r0, [sp, #60]                   @ 4-byte Reload
	and	r3, r0, #3
	bls	.LBB0_40
.Ltmp142:
@ %bb.39:                               @   in Loop: Header=BB0_37 Depth=1
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: te_maps:k <- 0
	@DEBUG_VALUE: a <- $r10
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: den <- 0.000000e+00
	@DEBUG_VALUE: mean <- 0.000000e+00
	@DEBUG_VALUE: b <- $r11
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 9                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:9
	movs	r2, #0
	add	r0, sp, #64
	vmov.f64	d1, d0
	.loc	3 50 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:50:9
	b	.LBB0_44
.Ltmp143:
	.loc	3 0 9                           @ :0:9
.Ltmp144:
	.p2align	3
.LBB0_40:                               @   in Loop: Header=BB0_37 Depth=1
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: te_maps:k <- 0
	@DEBUG_VALUE: a <- $r10
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: den <- 0.000000e+00
	@DEBUG_VALUE: mean <- 0.000000e+00
	@DEBUG_VALUE: b <- $r11
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 50 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:50:9
	movw	r1, #65532
	add.w	r2, r12, r8
	sub.w	r4, r11, r9
	movt	r1, #32767
	vmov.f64	d1, d0
	sub.w	r6, r2, #32
	and.w	r2, r4, r1
	movs	r4, #0
	rsbs	r2, r2, #0
.Ltmp145:
	.loc	3 0 9 is_stmt 0                 @ :0:9
.Ltmp146:
	.p2align	3
.LBB0_41:                               @   Parent Loop BB0_37 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: a <- $r10
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: den <- 0.000000e+00
	@DEBUG_VALUE: b <- $r11
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: mean <- $d1
	@DEBUG_VALUE: te_maps:k <- [DW_OP_LLVM_arg 0, DW_OP_plus_uconst 16, DW_OP_deref, DW_OP_consts 18446744073709551615, DW_OP_LLVM_arg 1, DW_OP_plus_uconst 8, DW_OP_deref, DW_OP_mul, DW_OP_minus, DW_OP_consts 4, DW_OP_mul, DW_OP_stack_value] $sp, $sp
	.loc	3 50 41 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:50:41
	vldr	d2, [r6, #32]
.Ltmp147:
	.loc	3 50 9 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:50:9
	subs	r4, #4
.Ltmp148:
	.loc	3 50 38 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:50:38
	vadd.f64	d1, d1, d2
.Ltmp149:
	@DEBUG_VALUE: mean <- $d1
	.loc	3 50 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:50:9
	cmp	r2, r4
.Ltmp150:
	.loc	3 50 41 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:50:41
	vldr	d2, [r6, #40]
	.loc	3 50 38 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:50:38
	vadd.f64	d1, d1, d2
.Ltmp151:
	@DEBUG_VALUE: mean <- $d1
	.loc	3 50 41 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:50:41
	vldr	d2, [r6, #48]
	.loc	3 50 38 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:50:38
	vadd.f64	d1, d1, d2
.Ltmp152:
	@DEBUG_VALUE: mean <- $d1
	.loc	3 50 41 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:50:41
	vldr	d2, [r6, #56]
	add.w	r6, r6, #32
.Ltmp153:
	@DEBUG_VALUE: te_maps:k <- [DW_OP_plus_uconst 16, DW_OP_deref_size 4, DW_OP_constu 3, DW_OP_or, DW_OP_stack_value] $sp
	.loc	3 50 38 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:50:38
	vadd.f64	d1, d1, d2
.Ltmp154:
	@DEBUG_VALUE: mean <- $d1
	@DEBUG_VALUE: te_maps:k <- [DW_OP_LLVM_arg 0, DW_OP_plus_uconst 16, DW_OP_deref, DW_OP_consts 18446744073709551615, DW_OP_LLVM_arg 1, DW_OP_plus_uconst 8, DW_OP_deref, DW_OP_mul, DW_OP_minus, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $sp, $sp
	.loc	3 50 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:50:9
	bne	.LBB0_41
.Ltmp155:
@ %bb.42:                               @   in Loop: Header=BB0_37 Depth=1
	@DEBUG_VALUE: te_maps:k <- [DW_OP_LLVM_arg 0, DW_OP_plus_uconst 16, DW_OP_deref, DW_OP_consts 18446744073709551615, DW_OP_LLVM_arg 0, DW_OP_plus_uconst 8, DW_OP_deref, DW_OP_mul, DW_OP_minus, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $sp
	@DEBUG_VALUE: mean <- $d1
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: a <- $r10
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: den <- 0.000000e+00
	@DEBUG_VALUE: b <- $r11
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 9 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:9
	add	r0, sp, #64
	.loc	3 50 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:50:9
	cbz	r3, .LBB0_47
.Ltmp156:
@ %bb.43:                               @   in Loop: Header=BB0_37 Depth=1
	@DEBUG_VALUE: te_maps:k <- [DW_OP_LLVM_arg 0, DW_OP_plus_uconst 16, DW_OP_deref, DW_OP_consts 18446744073709551615, DW_OP_LLVM_arg 0, DW_OP_plus_uconst 8, DW_OP_deref, DW_OP_mul, DW_OP_minus, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $sp
	@DEBUG_VALUE: mean <- $d1
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: a <- $r10
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: den <- 0.000000e+00
	@DEBUG_VALUE: b <- $r11
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 9                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:9
	rsbs	r2, r4, #0
	ldr	r4, [sp, #32]                   @ 4-byte Reload
.Ltmp157:
.LBB0_44:                               @   in Loop: Header=BB0_37 Depth=1
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: a <- $r10
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: den <- 0.000000e+00
	@DEBUG_VALUE: b <- $r11
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	add.w	r6, r12, r10, lsl #3
.Ltmp158:
	@DEBUG_VALUE: mean <- $d1
	@DEBUG_VALUE: te_maps:k <- $r2
	.loc	3 50 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:50:9
	cmp	r3, #1
.Ltmp159:
	.loc	3 50 41 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:50:41
	add.w	r2, r6, r2, lsl #3
.Ltmp160:
	vldr	d2, [r2]
	.loc	3 50 38 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:50:38
	vadd.f64	d1, d1, d2
.Ltmp161:
	@DEBUG_VALUE: mean <- $d1
	@DEBUG_VALUE: te_maps:k <- [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
	.loc	3 50 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:50:9
	beq	.LBB0_48
.Ltmp162:
@ %bb.45:                               @   in Loop: Header=BB0_37 Depth=1
	@DEBUG_VALUE: mean <- $d1
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: a <- $r10
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: den <- 0.000000e+00
	@DEBUG_VALUE: b <- $r11
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: mean <- $d1
	@DEBUG_VALUE: te_maps:k <- [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
	.loc	3 50 41                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:50:41
	vldr	d2, [r2, #8]
.Ltmp163:
	.loc	3 50 9 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:50:9
	cmp	r3, #2
.Ltmp164:
	.loc	3 50 38 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:50:38
	vadd.f64	d1, d1, d2
.Ltmp165:
	@DEBUG_VALUE: mean <- $d1
	@DEBUG_VALUE: te_maps:k <- [DW_OP_plus_uconst 2, DW_OP_stack_value] undef
	.loc	3 50 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:50:9
	beq	.LBB0_48
.Ltmp166:
@ %bb.46:                               @   in Loop: Header=BB0_37 Depth=1
	@DEBUG_VALUE: mean <- $d1
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: a <- $r10
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: den <- 0.000000e+00
	@DEBUG_VALUE: b <- $r11
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: mean <- $d1
	@DEBUG_VALUE: te_maps:k <- [DW_OP_plus_uconst 2, DW_OP_stack_value] undef
	.loc	3 50 41                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:50:41
	vldr	d2, [r2, #16]
	.loc	3 50 38 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:50:38
	vadd.f64	d1, d1, d2
.Ltmp167:
	@DEBUG_VALUE: te_maps:k <- [DW_OP_plus_uconst 3, DW_OP_stack_value] undef
	.loc	3 0 38                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:38
	b	.LBB0_48
.Ltmp168:
.LBB0_47:                               @   in Loop: Header=BB0_37 Depth=1
	@DEBUG_VALUE: te_maps:k <- [DW_OP_LLVM_arg 0, DW_OP_plus_uconst 16, DW_OP_deref, DW_OP_consts 18446744073709551615, DW_OP_LLVM_arg 0, DW_OP_plus_uconst 8, DW_OP_deref, DW_OP_mul, DW_OP_minus, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $sp
	@DEBUG_VALUE: mean <- $d1
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: a <- $r10
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: den <- 0.000000e+00
	@DEBUG_VALUE: b <- $r11
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	ldr	r4, [sp, #32]                   @ 4-byte Reload
.Ltmp169:
	.p2align	3
.LBB0_48:                               @   in Loop: Header=BB0_37 Depth=1
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: a <- $r10
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: den <- 0.000000e+00
	@DEBUG_VALUE: b <- $r11
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	ldr	r1, [sp, #60]                   @ 4-byte Reload
.Ltmp170:
	.loc	3 52 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:9
	movs	r2, #1
.Ltmp171:
	.loc	3 51 17                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:51:17
	vmov	s4, r1
.Ltmp172:
	.loc	3 52 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:9
	cmp	r1, #1
	it	gt
	movgt	r2, r1
	cmp	r1, #4
	ldr	r1, [sp, #48]                   @ 4-byte Reload
.Ltmp173:
	.loc	3 51 17                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:51:17
	vcvt.f64.u32	d2, s4
.Ltmp174:
	.loc	3 52 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:9
	and	r12, r2, #3
	ldr.w	lr, [r1, #324]
.Ltmp175:
	.loc	3 51 14 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:51:14
	vdiv.f64	d2, d1, d2
.Ltmp176:
	@DEBUG_VALUE: mean <- $d2
	@DEBUG_VALUE: den <- 0.000000e+00
	@DEBUG_VALUE: te_maps:k <- 0
	.loc	3 52 9 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:9
	bge	.LBB0_50
.Ltmp177:
@ %bb.49:                               @   in Loop: Header=BB0_37 Depth=1
	@DEBUG_VALUE: mean <- $d2
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: te_maps:k <- 0
	@DEBUG_VALUE: a <- $r10
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: den <- 0.000000e+00
	@DEBUG_VALUE: b <- $r11
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 9                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:9
	movs	r2, #0
	vmov.f64	d1, d0
	.loc	3 52 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:9
	b	.LBB0_54
.Ltmp178:
	.loc	3 0 9                           @ :0:9
.Ltmp179:
	.p2align	3
.LBB0_50:                               @   in Loop: Header=BB0_37 Depth=1
	@DEBUG_VALUE: mean <- $d2
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: te_maps:k <- 0
	@DEBUG_VALUE: a <- $r10
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: den <- 0.000000e+00
	@DEBUG_VALUE: b <- $r11
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 52 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:9
	sub.w	r2, r11, r9
	movs	r1, #1
	cmp	r2, #1
	add.w	r4, lr, r8
	it	le
	movle	r2, r1
	movw	r1, #65532
	movs	r6, #0
	movt	r1, #32767
	vmov.f64	d1, d0
	ands	r2, r1
	rsbs	r3, r2, #0
	movs	r2, #0
.Ltmp180:
	.loc	3 0 9 is_stmt 0                 @ :0:9
.Ltmp181:
	.p2align	3
.LBB0_51:                               @   Parent Loop BB0_37 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	@DEBUG_VALUE: mean <- $d2
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: a <- $r10
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: b <- $r11
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: den <- $d1
	@DEBUG_VALUE: te_maps:k <- [DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_stack_value] $r6
	.loc	3 52 43 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:43
	adds	r1, r4, r6
.Ltmp182:
	@DEBUG_VALUE: te_maps:k <- [DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 3, DW_OP_plus, DW_OP_stack_value] $r6
	.loc	3 52 9 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:9
	subs	r2, #4
	cmp	r3, r2
.Ltmp183:
	.loc	3 52 43                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:43
	vldmia	r1, {d3, d4, d5, d6}
	.loc	3 52 55 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:55
	vsub.f64	d3, d3, d2
	.loc	3 52 41 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:41
	add.w	r1, r0, r6
.Ltmp184:
	.loc	3 52 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:9
	add.w	r6, r6, #32
.Ltmp185:
	.loc	3 52 55                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:55
	vsub.f64	d4, d4, d2
	.loc	3 52 55                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:55
	vsub.f64	d5, d5, d2
	.loc	3 52 55                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:55
	vsub.f64	d6, d6, d2
	.loc	3 52 41                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:41
	vstmia	r1, {d3, d4, d5, d6}
	.loc	3 52 67                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:67
	vfma.f64	d1, d3, d3
.Ltmp186:
	@DEBUG_VALUE: den <- $d1
	.loc	3 52 67                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:67
	vfma.f64	d1, d4, d4
.Ltmp187:
	@DEBUG_VALUE: den <- $d1
	.loc	3 52 67                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:67
	vfma.f64	d1, d5, d5
.Ltmp188:
	@DEBUG_VALUE: den <- $d1
	.loc	3 52 67                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:67
	vfma.f64	d1, d6, d6
.Ltmp189:
	@DEBUG_VALUE: den <- $d1
	@DEBUG_VALUE: te_maps:k <- [DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r6
	.loc	3 52 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:9
	bne	.LBB0_51
.Ltmp190:
@ %bb.52:                               @   in Loop: Header=BB0_37 Depth=1
	@DEBUG_VALUE: te_maps:k <- [DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r6
	@DEBUG_VALUE: den <- $d1
	@DEBUG_VALUE: mean <- $d2
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: a <- $r10
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: b <- $r11
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	cmp.w	r12, #0
	beq	.LBB0_57
.Ltmp191:
@ %bb.53:                               @   in Loop: Header=BB0_37 Depth=1
	@DEBUG_VALUE: te_maps:k <- [DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r6
	@DEBUG_VALUE: den <- $d1
	@DEBUG_VALUE: mean <- $d2
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: a <- $r10
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: b <- $r11
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 9 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:9
	rsbs	r2, r2, #0
	ldr	r4, [sp, #32]                   @ 4-byte Reload
.Ltmp192:
.LBB0_54:                               @   in Loop: Header=BB0_37 Depth=1
	@DEBUG_VALUE: mean <- $d2
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: a <- $r10
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: b <- $r11
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	add.w	r3, lr, r10, lsl #3
.Ltmp193:
	@DEBUG_VALUE: den <- $d1
	@DEBUG_VALUE: te_maps:k <- $r2
	.loc	3 52 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:9
	cmp.w	r12, #1
.Ltmp194:
	.loc	3 52 43 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:43
	add.w	r6, r3, r2, lsl #3
	vldr	d3, [r6]
	.loc	3 52 35                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:35
	add.w	r6, r0, r2, lsl #3
	.loc	3 52 55 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:55
	vsub.f64	d3, d3, d2
	.loc	3 52 41 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:41
	vstr	d3, [r6]
	.loc	3 52 67 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:67
	vfma.f64	d1, d3, d3
.Ltmp195:
	@DEBUG_VALUE: den <- $d1
	@DEBUG_VALUE: te_maps:k <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r2
	.loc	3 52 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:9
	beq	.LBB0_58
.Ltmp196:
@ %bb.55:                               @   in Loop: Header=BB0_37 Depth=1
	@DEBUG_VALUE: te_maps:k <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r2
	@DEBUG_VALUE: den <- $d1
	@DEBUG_VALUE: mean <- $d2
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: a <- $r10
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: b <- $r11
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: den <- $d1
	@DEBUG_VALUE: te_maps:k <- undef
	.loc	3 52 43                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:43
	adds	r6, r2, #1
.Ltmp197:
	.loc	3 52 9 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:9
	cmp.w	r12, #2
.Ltmp198:
	.loc	3 52 43                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:43
	add.w	r4, r3, r6, lsl #3
	.loc	3 52 35                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:35
	add.w	r6, r0, r6, lsl #3
	.loc	3 52 43                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:43
	vldr	d3, [r4]
	.loc	3 52 55 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:55
	vsub.f64	d3, d3, d2
	.loc	3 52 41 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:41
	vstr	d3, [r6]
	.loc	3 52 67 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:67
	vfma.f64	d1, d3, d3
.Ltmp199:
	@DEBUG_VALUE: den <- $d1
	@DEBUG_VALUE: te_maps:k <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r2
	.loc	3 52 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:9
	beq	.LBB0_57
.Ltmp200:
@ %bb.56:                               @   in Loop: Header=BB0_37 Depth=1
	@DEBUG_VALUE: te_maps:k <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r2
	@DEBUG_VALUE: den <- $d1
	@DEBUG_VALUE: mean <- $d2
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: a <- $r10
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: b <- $r11
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: den <- $d1
	@DEBUG_VALUE: te_maps:k <- undef
	.loc	3 52 43                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:43
	adds	r2, #2
	add.w	r3, r3, r2, lsl #3
	.loc	3 52 35 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:35
	add.w	r2, r0, r2, lsl #3
	.loc	3 52 43                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:43
	vldr	d3, [r3]
	.loc	3 52 55                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:55
	vsub.f64	d2, d3, d2
.Ltmp201:
	.loc	3 52 41                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:41
	vstr	d2, [r2]
	.loc	3 52 67 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:52:67
	vfma.f64	d1, d2, d2
.Ltmp202:
	@DEBUG_VALUE: den <- $d1
	@DEBUG_VALUE: te_maps:k <- [DW_OP_plus_uconst 3, DW_OP_stack_value] undef
.LBB0_57:                               @   in Loop: Header=BB0_37 Depth=1
	@DEBUG_VALUE: den <- $d1
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: a <- $r10
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: b <- $r11
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 67 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:67
	ldr	r4, [sp, #32]                   @ 4-byte Reload
.Ltmp203:
.LBB0_58:                               @   in Loop: Header=BB0_37 Depth=1
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: a <- $r10
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: b <- $r11
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_maps:n <- 0
	.loc	3 53 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:53:9
	cmp	r4, #1
	str.w	r10, [sp, #40]                  @ 4-byte Spill
.Ltmp204:
	@DEBUG_VALUE: a <- [DW_OP_plus_uconst 40] [$sp+0]
	blt.w	.LBB0_36
.Ltmp205:
@ %bb.59:                               @   in Loop: Header=BB0_37 Depth=1
	@DEBUG_VALUE: a <- [DW_OP_plus_uconst 40] [$sp+0]
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: b <- $r11
	@DEBUG_VALUE: te_maps:n <- 0
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 9 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:9
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	add.w	r2, r9, #3
	ldr	r1, [sp, #12]                   @ 4-byte Reload
	movs	r6, #0
	mul	r3, r0, r4
	ldr	r0, [sp, #48]                   @ 4-byte Reload
	mul	r10, r1, r2
	add.w	r2, r9, #2
	mul	lr, r1, r2
	add.w	r2, r9, #1
	ldr.w	r4, [r0, #316]
	mul	r12, r1, r2
	mul	r2, r1, r9
	.loc	3 53 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:53:9
	movw	r1, #65532
	add.w	r8, r4, r3, lsl #2
	sub.w	r3, r11, r9
	ldr	r0, [sp, #60]                   @ 4-byte Reload
	movt	r1, #32767
	and	r0, r0, #3
	ands	r3, r1
	ldr	r4, [sp, #32]                   @ 4-byte Reload
	mov	r1, r0
	ldr	r0, [sp, #40]                   @ 4-byte Reload
.Ltmp206:
	@DEBUG_VALUE: a <- $r0
	rsb.w	r9, r3, #0
	movs	r3, #0
	sub.w	r0, r0, r11
.Ltmp207:
	str	r0, [sp, #44]                   @ 4-byte Spill
	str.w	r8, [sp, #36]                   @ 4-byte Spill
	str	r1, [sp, #52]                   @ 4-byte Spill
	b	.LBB0_62
.Ltmp208:
	.loc	3 0 9 is_stmt 0                 @ :0:9
.Ltmp209:
	.p2align	3
.LBB0_60:                               @   in Loop: Header=BB0_62 Depth=2
	@DEBUG_VALUE: te_maps:k <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r0
	@DEBUG_VALUE: s <- $d2
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_maps:n <- $r6
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	mov	r4, r11
	ldr.w	r8, [sp, #36]                   @ 4-byte Reload
.Ltmp210:
.LBB0_61:                               @   in Loop: Header=BB0_62 Depth=2
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_maps:n <- $r6
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 56 52                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:56:52
	vdiv.f64	d2, d2, d1
	.loc	3 56 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:56:13
	add.w	r0, r8, r6, lsl #2
.Ltmp211:
	.loc	3 53 30 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:53:30
	adds	r6, #1
.Ltmp212:
	@DEBUG_VALUE: te_maps:n <- $r6
	.loc	3 53 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:53:9
	adds	r3, #4
	cmp	r6, r4
.Ltmp213:
	.loc	3 56 40                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:56:40
	vcvt.f32.f64	s4, d2
	.loc	3 56 38 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:56:38
	vstr	s4, [r0]
.Ltmp214:
	.loc	3 53 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:53:9
	beq.w	.LBB0_36
.Ltmp215:
.LBB0_62:                               @   Parent Loop BB0_37 Depth=1
                                        @ =>  This Loop Header: Depth=2
                                        @       Child Loop BB0_66 Depth 3
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_maps:n <- $r6
	@DEBUG_VALUE: te_maps:k <- 0
	@DEBUG_VALUE: s <- 0.000000e+00
	.loc	3 0 9 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:9
	vmov.f64	d2, d0
.Ltmp216:
	.loc	3 55 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:13
	ldr	r0, [sp, #60]                   @ 4-byte Reload
	cmp	r0, #1
	blt	.LBB0_61
.Ltmp217:
@ %bb.63:                               @   in Loop: Header=BB0_62 Depth=2
	@DEBUG_VALUE: s <- 0.000000e+00
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: te_maps:k <- 0
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_maps:n <- $r6
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	ldr	r0, [sp, #44]                   @ 4-byte Reload
	cmn.w	r0, #4
	ldr	r0, [sp, #48]                   @ 4-byte Reload
	ldr.w	r0, [r0, #312]
	str	r0, [sp, #56]                   @ 4-byte Spill
	bls	.LBB0_65
.Ltmp218:
@ %bb.64:                               @   in Loop: Header=BB0_62 Depth=2
	@DEBUG_VALUE: s <- 0.000000e+00
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: te_maps:k <- 0
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_maps:n <- $r6
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 13 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:13
	movs	r0, #0
	vmov.f64	d2, d0
	.loc	3 55 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:13
	b	.LBB0_69
.Ltmp219:
	.loc	3 0 13                          @ :0:13
.Ltmp220:
	.p2align	3
.LBB0_65:                               @   in Loop: Header=BB0_62 Depth=2
	@DEBUG_VALUE: s <- 0.000000e+00
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: te_maps:k <- 0
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_maps:n <- $r6
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	vmov.f64	d2, d0
	.loc	3 55 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:13
	add	r0, r3
	mov.w	r11, #0
	ldr	r4, [sp, #28]                   @ 4-byte Reload
.Ltmp221:
	.loc	3 0 13                          @ :0:13
.Ltmp222:
	.p2align	3
.LBB0_66:                               @   Parent Loop BB0_37 Depth=1
                                        @     Parent Loop BB0_62 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_maps:n <- $r6
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_maps:k <- [DW_OP_LLVM_arg 0, DW_OP_consts 18446744073709551584, DW_OP_LLVM_arg 1, DW_OP_plus_uconst 64, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_stack_value] $r4, $sp
	@DEBUG_VALUE: s <- $d2
	.loc	3 55 58 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:58
	adds	r1, r0, r2
.Ltmp223:
	.loc	3 55 13 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:13
	sub.w	r11, r11, #4
.Ltmp224:
	.loc	3 55 42                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:42
	vldr	d3, [r4, #32]
	.loc	3 55 58                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:58
	vldr	s8, [r1]
	add.w	r1, r0, r12
	.loc	3 55 50                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:50
	vcvt.f64.f32	d4, s8
.Ltmp225:
	@DEBUG_VALUE: te_maps:k <- [DW_OP_LLVM_arg 0, DW_OP_consts 18446744073709551584, DW_OP_LLVM_arg 1, DW_OP_plus_uconst 64, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 3, DW_OP_plus, DW_OP_stack_value] $r4, $sp
	.loc	3 55 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:13
	cmp	r9, r11
.Ltmp226:
	.loc	3 55 42                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:42
	vldr	d5, [r4, #40]
	.loc	3 55 39 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:39
	vfma.f64	d2, d3, d4
.Ltmp227:
	@DEBUG_VALUE: s <- $d2
	.loc	3 55 58 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:58
	vldr	s6, [r1]
	add.w	r1, r0, lr
	.loc	3 55 50                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:50
	vcvt.f64.f32	d3, s6
	.loc	3 55 42                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:42
	vldr	d6, [r4, #48]
	.loc	3 55 39 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:39
	vfma.f64	d2, d5, d3
.Ltmp228:
	@DEBUG_VALUE: s <- $d2
	.loc	3 55 58 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:58
	vldr	s6, [r1]
	add.w	r1, r0, r10
	.loc	3 55 50                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:50
	vcvt.f64.f32	d3, s6
.Ltmp229:
	.loc	3 55 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:13
	add	r0, r5
.Ltmp230:
	.loc	3 55 58 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:58
	vldr	s10, [r1]
	.loc	3 55 50                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:50
	vcvt.f64.f32	d5, s10
	.loc	3 55 42                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:42
	vldr	d4, [r4, #56]
	add.w	r4, r4, #32
.Ltmp231:
	.loc	3 55 39 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:39
	vfma.f64	d2, d6, d3
.Ltmp232:
	@DEBUG_VALUE: s <- $d2
	.loc	3 55 39                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:39
	vfma.f64	d2, d4, d5
.Ltmp233:
	@DEBUG_VALUE: s <- $d2
	@DEBUG_VALUE: te_maps:k <- [DW_OP_LLVM_arg 0, DW_OP_consts 18446744073709551584, DW_OP_LLVM_arg 1, DW_OP_plus_uconst 64, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r4, $sp
	.loc	3 55 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:13
	bne	.LBB0_66
.Ltmp234:
@ %bb.67:                               @   in Loop: Header=BB0_62 Depth=2
	@DEBUG_VALUE: te_maps:k <- [DW_OP_LLVM_arg 0, DW_OP_consts 18446744073709551584, DW_OP_LLVM_arg 1, DW_OP_plus_uconst 64, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r4, $sp
	@DEBUG_VALUE: s <- $d2
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_maps:n <- $r6
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 13 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:13
	ldr	r1, [sp, #52]                   @ 4-byte Reload
	ldr	r4, [sp, #32]                   @ 4-byte Reload
.Ltmp235:
	.loc	3 55 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:13
	cmp	r1, #0
	beq	.LBB0_61
.Ltmp236:
@ %bb.68:                               @   in Loop: Header=BB0_62 Depth=2
	@DEBUG_VALUE: s <- $d2
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_maps:n <- $r6
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 13                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:13
	rsb.w	r0, r11, #0
.Ltmp237:
.LBB0_69:                               @   in Loop: Header=BB0_62 Depth=2
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_maps:n <- $r6
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	ldr.w	r8, [sp, #40]                   @ 4-byte Reload
	mov	r11, r4
.Ltmp238:
	.loc	3 55 75 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:75
	add.w	r1, r0, r8
	.loc	3 55 80 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:80
	muls	r1, r4, r1
.Ltmp239:
	.loc	3 0 0                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0
	ldr	r4, [sp, #56]                   @ 4-byte Reload
	add.w	r4, r4, r6, lsl #2
.Ltmp240:
	@DEBUG_VALUE: te_maps:k <- $r0
	@DEBUG_VALUE: s <- $d2
	.loc	3 55 58                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:58
	add.w	r1, r4, r1, lsl #2
	vldr	s6, [r1]
	add	r1, sp, #64
	.loc	3 55 42                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:42
	add.w	r1, r1, r0, lsl #3
	.loc	3 55 50                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:50
	vcvt.f64.f32	d3, s6
	.loc	3 55 42                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:42
	vldr	d4, [r1]
	ldr	r1, [sp, #52]                   @ 4-byte Reload
	.loc	3 55 39                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:39
	vfma.f64	d2, d4, d3
.Ltmp241:
	@DEBUG_VALUE: s <- $d2
	@DEBUG_VALUE: te_maps:k <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r0
	.loc	3 55 13 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:13
	cmp	r1, #1
	beq	.LBB0_60
.Ltmp242:
@ %bb.70:                               @   in Loop: Header=BB0_62 Depth=2
	@DEBUG_VALUE: te_maps:k <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r0
	@DEBUG_VALUE: s <- $d2
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_maps:n <- $r6
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_maps:k <- undef
	@DEBUG_VALUE: s <- $d2
	.loc	3 55 75                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:75
	adds	r1, r0, #1
.Ltmp243:
	@DEBUG_VALUE: te_maps:k <- $r1
	.loc	3 55 42 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:42
	adds	r5, r0, #1
.Ltmp244:
	@DEBUG_VALUE: te_maps:k <- $r5
	.loc	3 55 75                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:75
	add	r1, r8
.Ltmp245:
	@DEBUG_VALUE: te_maps:k <- undef
	.loc	3 55 80                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:80
	mul	r1, r1, r11
	.loc	3 55 58                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:58
	add.w	r1, r4, r1, lsl #2
	.loc	3 55 42                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:42
	str	r1, [sp, #56]                   @ 4-byte Spill
	add	r1, sp, #64
	add.w	r5, r1, r5, lsl #3
	.loc	3 55 58                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:58
	ldr	r1, [sp, #56]                   @ 4-byte Reload
	.loc	3 55 42                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:42
	vldr	d4, [r5]
	.loc	3 55 58                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:58
	vldr	s6, [r1]
	ldr	r1, [sp, #52]                   @ 4-byte Reload
	.loc	3 55 50                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:50
	vcvt.f64.f32	d3, s6
.Ltmp246:
	.loc	3 55 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:13
	cmp	r1, #2
.Ltmp247:
	.loc	3 55 39 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:39
	vfma.f64	d2, d4, d3
.Ltmp248:
	@DEBUG_VALUE: s <- $d2
	@DEBUG_VALUE: te_maps:k <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r0
	.loc	3 55 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:13
	beq	.LBB0_72
.Ltmp249:
@ %bb.71:                               @   in Loop: Header=BB0_62 Depth=2
	@DEBUG_VALUE: te_maps:k <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r0
	@DEBUG_VALUE: s <- $d2
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_maps:n <- $r6
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 55 33                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:33
	adds	r0, #2
.Ltmp250:
	@DEBUG_VALUE: te_maps:k <- $r0
	@DEBUG_VALUE: s <- $d2
	.loc	3 55 75 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:75
	add.w	r1, r0, r8
	.loc	3 55 80                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:80
	mul	r1, r1, r11
	.loc	3 55 58                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:58
	add.w	r1, r4, r1, lsl #2
	.loc	3 55 42                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:42
	add	r4, sp, #64
	add.w	r0, r4, r0, lsl #3
.Ltmp251:
	.loc	3 55 58                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:58
	vldr	s6, [r1]
	.loc	3 55 50                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:50
	vcvt.f64.f32	d3, s6
	.loc	3 55 42                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:42
	vldr	d4, [r0]
	.loc	3 55 39 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:55:39
	vfma.f64	d2, d4, d3
.Ltmp252:
	@DEBUG_VALUE: s <- $d2
	@DEBUG_VALUE: te_maps:k <- [DW_OP_plus_uconst 3, DW_OP_stack_value] undef
.LBB0_72:                               @   in Loop: Header=BB0_62 Depth=2
	@DEBUG_VALUE: s <- $d2
	@DEBUG_VALUE: m <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: te_maps:i <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_maps:n <- $r6
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 39 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:39
	mov	r4, r11
	ldr.w	r8, [sp, #36]                   @ 4-byte Reload
	ldr	r5, [sp, #24]                   @ 4-byte Reload
	b	.LBB0_61
.Ltmp253:
.LBB0_73:
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 60 12 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:60:12
	ldr	r0, [sp, #48]                   @ 4-byte Reload
	ldr.w	r0, [r0, #208]
	str	r0, [sp, #60]                   @ 4-byte Spill
	.loc	3 60 15 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:60:15
	cmp	r0, #4
	blt.w	.LBB0_114
.Ltmp254:
@ %bb.74:
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nl <- undef
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	.loc	3 6 23 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:6:23 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	ldr	r0, [sp, #48]                   @ 4-byte Reload
.Ltmp255:
	@DEBUG_VALUE: baseline_subtract:c <- $r0
	ldr.w	r1, [r0, #204]
.Ltmp256:
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:map <- undef
	@DEBUG_VALUE: baseline_subtract:nb <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:i <- 0
	@DEBUG_VALUE: baseline_subtract:nz <- $r1
	.loc	3 8 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:8:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	str	r1, [sp, #52]                   @ 4-byte Spill
.Ltmp257:
	@DEBUG_VALUE: baseline_subtract:nz <- [DW_OP_plus_uconst 52] [$sp+0]
	cmp	r1, #1
	blt.w	.LBB0_114
.Ltmp258:
@ %bb.75:
	@DEBUG_VALUE: baseline_subtract:nz <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:i <- 0
	@DEBUG_VALUE: baseline_subtract:nb <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:5
	ldr	r0, [sp, #48]                   @ 4-byte Reload
	ldr	r1, [sp, #60]                   @ 4-byte Reload
	and	r9, r1, #3
	movs	r6, #0
	ldr.w	r5, [r0, #196]
.Ltmp259:
	@DEBUG_VALUE: baseline_subtract:nl <- $r5
	ldr.w	r2, [r0, #316]
.Ltmp260:
	@DEBUG_VALUE: baseline_subtract:map <- $r2
	movw	r0, #65532
	movt	r0, #32767
	.loc	3 8 5 is_stmt 1                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:8:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	add.w	r8, r2, #12
	ands	r1, r0
	ands	r0, r5
	sub.w	r11, r2, #16
	rsb.w	r10, r0, #0
	str	r1, [sp, #40]                   @ 4-byte Spill
	and	r1, r5, #3
	str	r1, [sp, #56]                   @ 4-byte Spill
	lsls	r1, r5, #2
	str	r1, [sp, #36]                   @ 4-byte Spill
	str	r2, [sp, #44]                   @ 4-byte Spill
.Ltmp261:
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	.loc	3 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:5
	b	.LBB0_77
.Ltmp262:
	.p2align	3
.LBB0_76:                               @   in Loop: Header=BB0_77 Depth=1
	@DEBUG_VALUE: baseline_subtract:i <- $r6
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nl <- $r5
	@DEBUG_VALUE: baseline_subtract:nz <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nb <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 8 26 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:8:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	adds	r6, #1
.Ltmp263:
	@DEBUG_VALUE: baseline_subtract:i <- $r6
	.loc	3 8 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:8:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	ldr	r0, [sp, #52]                   @ 4-byte Reload
	cmp	r6, r0
	ldr	r0, [sp, #36]                   @ 4-byte Reload
	add	r8, r0
	add	r11, r0
	beq.w	.LBB0_92
.Ltmp264:
.LBB0_77:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_78 Depth 2
                                        @     Child Loop BB0_86 Depth 2
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nl <- $r5
	@DEBUG_VALUE: baseline_subtract:nz <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nb <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:i <- $r6
	.loc	3 9 40 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:9:40 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	mul	r1, r6, r5
	.loc	3 12 28                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:12:28 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	ldr	r0, [sp, #48]                   @ 4-byte Reload
	.loc	3 9 28 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:9:28 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	ldr	r2, [sp, #44]                   @ 4-byte Reload
	ldr	r3, [sp, #40]                   @ 4-byte Reload
	.loc	3 12 28 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:12:28 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	ldr.w	r0, [r0, #348]
	.loc	3 9 28 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:9:28 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	add.w	r4, r2, r1, lsl #2
.Ltmp265:
	@DEBUG_VALUE: row <- $r4
	@DEBUG_VALUE: baseline_subtract:n <- 0
	.loc	3 11 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	add.w	r1, r0, #24
	mov	r2, r8
.Ltmp266:
	.loc	3 0 9 is_stmt 0                 @ :0:9
.Ltmp267:
	.p2align	3
.LBB0_78:                               @   Parent Loop BB0_77 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	@DEBUG_VALUE: row <- $r4
	@DEBUG_VALUE: baseline_subtract:i <- $r6
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nl <- $r5
	@DEBUG_VALUE: baseline_subtract:nz <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nb <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:n <- [DW_OP_LLVM_arg 0, DW_OP_consts 12, DW_OP_LLVM_arg 1, DW_OP_plus_uconst 44, DW_OP_deref, DW_OP_plus, DW_OP_minus, DW_OP_consts 4, DW_OP_LLVM_arg 2, DW_OP_mul, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 1, DW_OP_plus, DW_OP_stack_value] $r8, $sp, $r5
	.loc	3 11 54                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:54 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vldr	s0, [r2, #-12]
	vldr	s2, [r2, #-8]
	.loc	3 11 46                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:46 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vcvt.f64.f32	d0, s0
.Ltmp268:
	.loc	3 11 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	subs	r3, #4
.Ltmp269:
	.loc	3 11 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:44 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vstr	d0, [r1, #-24]
	.loc	3 11 54 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:54 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vldr	s0, [r2, #-4]
	.loc	3 11 46 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:46 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vcvt.f64.f32	d1, s2
	.loc	3 11 44 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:44 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vstr	d1, [r1, #-16]
	.loc	3 11 54                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:54 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vldr	s2, [r2]
	.loc	3 11 46 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:46 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vcvt.f64.f32	d0, s0
	.loc	3 11 44 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:44 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vstr	d0, [r1, #-8]
	.loc	3 11 46                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:46 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vcvt.f64.f32	d0, s2
.Ltmp270:
	@DEBUG_VALUE: baseline_subtract:n <- [DW_OP_LLVM_arg 0, DW_OP_consts 12, DW_OP_LLVM_arg 1, DW_OP_plus_uconst 44, DW_OP_deref, DW_OP_plus, DW_OP_minus, DW_OP_consts 4, DW_OP_LLVM_arg 2, DW_OP_mul, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r8, $sp, $r5
	.loc	3 11 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	add.w	r2, r2, #16
.Ltmp271:
	.loc	3 11 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:44 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vstr	d0, [r1]
.Ltmp272:
	.loc	3 11 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	add.w	r1, r1, #32
	bne	.LBB0_78
.Ltmp273:
@ %bb.79:                               @   in Loop: Header=BB0_77 Depth=1
	@DEBUG_VALUE: baseline_subtract:n <- [DW_OP_LLVM_arg 0, DW_OP_consts 12, DW_OP_LLVM_arg 1, DW_OP_plus_uconst 44, DW_OP_deref, DW_OP_plus, DW_OP_minus, DW_OP_consts 4, DW_OP_LLVM_arg 2, DW_OP_mul, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r8, $sp, $r5
	@DEBUG_VALUE: row <- $r4
	@DEBUG_VALUE: baseline_subtract:i <- $r6
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nl <- $r5
	@DEBUG_VALUE: baseline_subtract:nz <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nb <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	cmp.w	r9, #0
	beq	.LBB0_83
.Ltmp274:
@ %bb.80:                               @   in Loop: Header=BB0_77 Depth=1
	@DEBUG_VALUE: baseline_subtract:n <- [DW_OP_LLVM_arg 0, DW_OP_consts 12, DW_OP_LLVM_arg 1, DW_OP_plus_uconst 44, DW_OP_deref, DW_OP_plus, DW_OP_minus, DW_OP_consts 4, DW_OP_LLVM_arg 2, DW_OP_mul, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r8, $sp, $r5
	@DEBUG_VALUE: row <- $r4
	@DEBUG_VALUE: baseline_subtract:i <- $r6
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nl <- $r5
	@DEBUG_VALUE: baseline_subtract:nz <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nb <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:n <- undef
	.loc	3 11 54 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:54 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vldr	s0, [r2, #-12]
.Ltmp275:
	.loc	3 11 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	cmp.w	r9, #1
.Ltmp276:
	.loc	3 11 46                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:46 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vcvt.f64.f32	d0, s0
	.loc	3 11 44 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:44 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vstr	d0, [r1, #-24]
.Ltmp277:
	.loc	3 11 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	beq	.LBB0_83
.Ltmp278:
@ %bb.81:                               @   in Loop: Header=BB0_77 Depth=1
	@DEBUG_VALUE: row <- $r4
	@DEBUG_VALUE: baseline_subtract:i <- $r6
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nl <- $r5
	@DEBUG_VALUE: baseline_subtract:nz <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nb <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:n <- undef
	.loc	3 11 54 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:54 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vldr	s0, [r2, #-8]
.Ltmp279:
	.loc	3 11 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	cmp.w	r9, #2
.Ltmp280:
	.loc	3 11 46                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:46 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vcvt.f64.f32	d0, s0
	.loc	3 11 44 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:44 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vstr	d0, [r1, #-16]
.Ltmp281:
	.loc	3 11 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	beq	.LBB0_83
.Ltmp282:
@ %bb.82:                               @   in Loop: Header=BB0_77 Depth=1
	@DEBUG_VALUE: row <- $r4
	@DEBUG_VALUE: baseline_subtract:i <- $r6
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nl <- $r5
	@DEBUG_VALUE: baseline_subtract:nz <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nb <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:n <- undef
	.loc	3 11 54                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:54 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vldr	s0, [r2, #-4]
	.loc	3 11 46 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:46 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vcvt.f64.f32	d0, s0
	.loc	3 11 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:44 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vstr	d0, [r1, #-8]
.Ltmp283:
	.loc	3 0 44                          @ :0:44
.Ltmp284:
	.p2align	3
.LBB0_83:                               @   in Loop: Header=BB0_77 Depth=1
	@DEBUG_VALUE: row <- $r4
	@DEBUG_VALUE: baseline_subtract:i <- $r6
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nl <- $r5
	@DEBUG_VALUE: baseline_subtract:nz <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nb <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 12 15 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:12:15 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	ldr	r1, [sp, #60]                   @ 4-byte Reload
	bl	te_median
.Ltmp285:
	.loc	3 13 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	cmp	r5, #1
.Ltmp286:
	@DEBUG_VALUE: baseline_subtract:n <- 0
	@DEBUG_VALUE: med <- $d0
	blt	.LBB0_76
.Ltmp287:
@ %bb.84:                               @   in Loop: Header=BB0_77 Depth=1
	@DEBUG_VALUE: med <- $d0
	@DEBUG_VALUE: baseline_subtract:n <- 0
	@DEBUG_VALUE: row <- $r4
	@DEBUG_VALUE: baseline_subtract:i <- $r6
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nl <- $r5
	@DEBUG_VALUE: baseline_subtract:nz <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nb <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 9 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:9
	movs	r0, #0
	.loc	3 13 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	cmp	r5, #4
	blo	.LBB0_89
.Ltmp288:
@ %bb.85:                               @   in Loop: Header=BB0_77 Depth=1
	@DEBUG_VALUE: med <- $d0
	@DEBUG_VALUE: baseline_subtract:n <- 0
	@DEBUG_VALUE: row <- $r4
	@DEBUG_VALUE: baseline_subtract:i <- $r6
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nl <- $r5
	@DEBUG_VALUE: baseline_subtract:nz <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nb <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 9                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:9
	mov	r1, r11
.Ltmp289:
	.p2align	3
.LBB0_86:                               @   Parent Loop BB0_77 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	@DEBUG_VALUE: med <- $d0
	@DEBUG_VALUE: row <- $r4
	@DEBUG_VALUE: baseline_subtract:i <- $r6
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nl <- $r5
	@DEBUG_VALUE: baseline_subtract:nz <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nb <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:n <- [DW_OP_LLVM_arg 0, DW_OP_consts 18446744073709551600, DW_OP_LLVM_arg 1, DW_OP_plus_uconst 44, DW_OP_deref, DW_OP_plus, DW_OP_minus, DW_OP_consts 4, DW_OP_LLVM_arg 2, DW_OP_mul, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_stack_value] $r11, $sp, $r5
	.loc	3 13 61 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:61 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vldr	s2, [r1, #16]
	vldr	s4, [r1, #20]
	.loc	3 13 53 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:53 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vcvt.f64.f32	d1, s2
	.loc	3 13 61                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:61 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vldr	s6, [r1, #24]
	vldr	s8, [r1, #28]
	.loc	3 13 53                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:53 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vcvt.f64.f32	d2, s4
	vcvt.f64.f32	d3, s6
	.loc	3 13 61                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:61 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	add.w	r2, r1, #16
.Ltmp290:
	@DEBUG_VALUE: baseline_subtract:n <- [DW_OP_constu 3, DW_OP_or, DW_OP_stack_value] $r11
	.loc	3 13 53                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:53 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vcvt.f64.f32	d4, s8
.Ltmp291:
	.loc	3 13 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	subs	r0, #4
.Ltmp292:
	.loc	3 13 68                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:68 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vsub.f64	d1, d1, d0
.Ltmp293:
	.loc	3 13 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	cmp	r10, r0
.Ltmp294:
	.loc	3 13 68 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:68 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vsub.f64	d2, d2, d0
	vsub.f64	d3, d3, d0
	vsub.f64	d4, d4, d0
	.loc	3 13 43 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:43 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vcvt.f32.f64	s2, d1
	.loc	3 13 41 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:41 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vstr	s2, [r1, #16]
	.loc	3 13 43 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:43 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vcvt.f32.f64	s4, d2
	.loc	3 13 41 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:41 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vstr	s4, [r1, #20]
	.loc	3 13 43 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:43 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vcvt.f32.f64	s6, d3
	.loc	3 13 41 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:41 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vstr	s6, [r1, #24]
	.loc	3 13 43 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:43 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vcvt.f32.f64	s2, d4
.Ltmp295:
	@DEBUG_VALUE: baseline_subtract:n <- [DW_OP_LLVM_arg 0, DW_OP_consts 18446744073709551600, DW_OP_LLVM_arg 1, DW_OP_plus_uconst 44, DW_OP_deref, DW_OP_plus, DW_OP_minus, DW_OP_consts 4, DW_OP_LLVM_arg 2, DW_OP_mul, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r11, $sp, $r5
	.loc	3 13 41 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:41 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vstr	s2, [r1, #28]
	mov	r1, r2
.Ltmp296:
	.loc	3 13 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	bne	.LBB0_86
.Ltmp297:
@ %bb.87:                               @   in Loop: Header=BB0_77 Depth=1
	@DEBUG_VALUE: baseline_subtract:n <- [DW_OP_LLVM_arg 0, DW_OP_consts 18446744073709551600, DW_OP_LLVM_arg 1, DW_OP_plus_uconst 44, DW_OP_deref, DW_OP_plus, DW_OP_minus, DW_OP_consts 4, DW_OP_LLVM_arg 2, DW_OP_mul, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r11, $sp, $r5
	@DEBUG_VALUE: med <- $d0
	@DEBUG_VALUE: row <- $r4
	@DEBUG_VALUE: baseline_subtract:i <- $r6
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nl <- $r5
	@DEBUG_VALUE: baseline_subtract:nz <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nb <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	ldr	r1, [sp, #56]                   @ 4-byte Reload
	cmp	r1, #0
	beq.w	.LBB0_76
.Ltmp298:
@ %bb.88:                               @   in Loop: Header=BB0_77 Depth=1
	@DEBUG_VALUE: baseline_subtract:n <- [DW_OP_LLVM_arg 0, DW_OP_consts 18446744073709551600, DW_OP_LLVM_arg 1, DW_OP_plus_uconst 44, DW_OP_deref, DW_OP_plus, DW_OP_minus, DW_OP_consts 4, DW_OP_LLVM_arg 2, DW_OP_mul, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r11, $sp, $r5
	@DEBUG_VALUE: med <- $d0
	@DEBUG_VALUE: row <- $r4
	@DEBUG_VALUE: baseline_subtract:i <- $r6
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nl <- $r5
	@DEBUG_VALUE: baseline_subtract:nz <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nb <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 9 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:9
	rsbs	r0, r0, #0
.Ltmp299:
.LBB0_89:                               @   in Loop: Header=BB0_77 Depth=1
	@DEBUG_VALUE: med <- $d0
	@DEBUG_VALUE: row <- $r4
	@DEBUG_VALUE: baseline_subtract:i <- $r6
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nl <- $r5
	@DEBUG_VALUE: baseline_subtract:nz <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nb <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:n <- $r0
	.loc	3 13 61 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:61 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	add.w	r0, r4, r0, lsl #2
.Ltmp300:
	.loc	3 13 9 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	ldr	r1, [sp, #56]                   @ 4-byte Reload
	cmp	r1, #1
.Ltmp301:
	.loc	3 13 61                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:61 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vldr	s2, [r0]
	.loc	3 13 53                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:53 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vcvt.f64.f32	d1, s2
	.loc	3 13 68 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:68 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vsub.f64	d1, d1, d0
	.loc	3 13 43 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:43 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vcvt.f32.f64	s2, d1
	.loc	3 13 41                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:41 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vstr	s2, [r0]
.Ltmp302:
	@DEBUG_VALUE: baseline_subtract:n <- [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
	.loc	3 13 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	beq.w	.LBB0_76
.Ltmp303:
@ %bb.90:                               @   in Loop: Header=BB0_77 Depth=1
	@DEBUG_VALUE: med <- $d0
	@DEBUG_VALUE: row <- $r4
	@DEBUG_VALUE: baseline_subtract:i <- $r6
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nl <- $r5
	@DEBUG_VALUE: baseline_subtract:nz <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nb <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:n <- [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
	.loc	3 13 61                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:61 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vldr	s2, [r0, #4]
.Ltmp304:
	.loc	3 13 9 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	ldr	r1, [sp, #56]                   @ 4-byte Reload
.Ltmp305:
	.loc	3 13 53                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:53 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vcvt.f64.f32	d1, s2
.Ltmp306:
	.loc	3 13 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	cmp	r1, #2
.Ltmp307:
	.loc	3 13 68 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:68 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vsub.f64	d1, d1, d0
	.loc	3 13 43 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:43 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vcvt.f32.f64	s2, d1
	.loc	3 13 41                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:41 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vstr	s2, [r0, #4]
.Ltmp308:
	@DEBUG_VALUE: baseline_subtract:n <- [DW_OP_plus_uconst 2, DW_OP_stack_value] undef
	.loc	3 13 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	beq.w	.LBB0_76
.Ltmp309:
@ %bb.91:                               @   in Loop: Header=BB0_77 Depth=1
	@DEBUG_VALUE: med <- $d0
	@DEBUG_VALUE: row <- $r4
	@DEBUG_VALUE: baseline_subtract:i <- $r6
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nl <- $r5
	@DEBUG_VALUE: baseline_subtract:nz <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nb <- [DW_OP_plus_uconst 60] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:n <- [DW_OP_plus_uconst 2, DW_OP_stack_value] undef
	.loc	3 13 61                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:61 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vldr	s2, [r0, #8]
	.loc	3 13 53 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:53 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vcvt.f64.f32	d1, s2
	.loc	3 13 68                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:68 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vsub.f64	d0, d1, d0
.Ltmp310:
	.loc	3 13 43                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:43 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vcvt.f32.f64	s0, d0
	.loc	3 13 41                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:41 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:61:9 ]
	vstr	s0, [r0, #8]
.Ltmp311:
	@DEBUG_VALUE: baseline_subtract:n <- [DW_OP_plus_uconst 3, DW_OP_stack_value] undef
	.loc	3 0 41                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:41
	b	.LBB0_76
.Ltmp312:
.LBB0_92:
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nz <- undef
	@DEBUG_VALUE: baseline_subtract:nl <- undef
	.loc	3 6 23 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:6:23 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	ldr	r0, [sp, #48]                   @ 4-byte Reload
.Ltmp313:
	@DEBUG_VALUE: baseline_subtract:c <- $r0
	ldr.w	r1, [r0, #204]
.Ltmp314:
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:nb <- undef
	@DEBUG_VALUE: baseline_subtract:map <- undef
	@DEBUG_VALUE: baseline_subtract:i <- 0
	.loc	3 8 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:8:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	str	r1, [sp, #52]                   @ 4-byte Spill
	cmp	r1, #1
	blt.w	.LBB0_114
.Ltmp315:
@ %bb.93:
	@DEBUG_VALUE: baseline_subtract:i <- 0
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:5
	ldr	r0, [sp, #48]                   @ 4-byte Reload
	mov.w	r11, #0
	ldr.w	r3, [r0, #196]
.Ltmp316:
	@DEBUG_VALUE: baseline_subtract:nl <- $r3
	ldr.w	r1, [r0, #208]
.Ltmp317:
	@DEBUG_VALUE: baseline_subtract:nb <- $r1
	and	r2, r1, #3
	str	r2, [sp, #60]                   @ 4-byte Spill
	and	r2, r3, #3
	str	r2, [sp, #56]                   @ 4-byte Spill
	movw	r2, #65532
	ldr.w	r0, [r0, #312]
.Ltmp318:
	@DEBUG_VALUE: baseline_subtract:map <- $r0
	movt	r2, #32767
	str	r0, [sp, #44]                   @ 4-byte Spill
.Ltmp319:
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	.loc	3 8 5 is_stmt 1                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:8:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	sub.w	r9, r0, #16
	lsls	r0, r3, #2
	str	r0, [sp, #40]                   @ 4-byte Spill
	and.w	r0, r1, r2
	rsb.w	r8, r0, #0
	and.w	r0, r3, r2
	rsb.w	r10, r0, #0
	str	r3, [sp, #36]                   @ 4-byte Spill
	b	.LBB0_95
.Ltmp320:
	.loc	3 0 5 is_stmt 0                 @ :0:5
.Ltmp321:
	.p2align	3
.LBB0_94:                               @   in Loop: Header=BB0_95 Depth=1
	@DEBUG_VALUE: baseline_subtract:i <- $r11
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 8 26 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:8:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	add.w	r11, r11, #1
.Ltmp322:
	@DEBUG_VALUE: baseline_subtract:i <- $r11
	.loc	3 8 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:8:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	ldr	r0, [sp, #52]                   @ 4-byte Reload
	cmp	r11, r0
	ldr	r0, [sp, #40]                   @ 4-byte Reload
	add	r9, r0
	mov	r1, r5
	beq.w	.LBB0_114
.Ltmp323:
.LBB0_95:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_99 Depth 2
                                        @     Child Loop BB0_108 Depth 2
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:i <- $r11
	.loc	3 9 40                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:9:40 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	mul	r0, r11, r3
	.loc	3 9 28 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:9:28 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	ldr	r2, [sp, #44]                   @ 4-byte Reload
.Ltmp324:
	.loc	3 11 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	cmp	r1, #1
.Ltmp325:
	.loc	3 9 28                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:9:28 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	add.w	r6, r2, r0, lsl #2
.Ltmp326:
	@DEBUG_VALUE: row <- $r6
	@DEBUG_VALUE: baseline_subtract:n <- 0
	.loc	3 12 28 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:12:28 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	ldr	r0, [sp, #48]                   @ 4-byte Reload
	ldr.w	r0, [r0, #348]
.Ltmp327:
	.loc	3 11 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	blt	.LBB0_105
.Ltmp328:
@ %bb.96:                               @   in Loop: Header=BB0_95 Depth=1
	@DEBUG_VALUE: baseline_subtract:n <- 0
	@DEBUG_VALUE: row <- $r6
	@DEBUG_VALUE: baseline_subtract:i <- $r11
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	cmp	r1, #4
	bhs	.LBB0_98
.Ltmp329:
@ %bb.97:                               @   in Loop: Header=BB0_95 Depth=1
	@DEBUG_VALUE: baseline_subtract:n <- 0
	@DEBUG_VALUE: row <- $r6
	@DEBUG_VALUE: baseline_subtract:i <- $r11
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 9 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:9
	movs	r5, #0
	.loc	3 11 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	b	.LBB0_102
.Ltmp330:
	.loc	3 0 9                           @ :0:9
.Ltmp331:
	.p2align	3
.LBB0_98:                               @   in Loop: Header=BB0_95 Depth=1
	@DEBUG_VALUE: baseline_subtract:n <- 0
	@DEBUG_VALUE: row <- $r6
	@DEBUG_VALUE: baseline_subtract:i <- $r11
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 11 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	sub.w	r2, r0, #32
	movs	r4, #0
	mov	r3, r9
.Ltmp332:
	.loc	3 0 9                           @ :0:9
.Ltmp333:
	.p2align	3
.LBB0_99:                               @   Parent Loop BB0_95 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	@DEBUG_VALUE: row <- $r6
	@DEBUG_VALUE: baseline_subtract:i <- $r11
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:n <- [DW_OP_LLVM_arg 0, DW_OP_consts 18446744073709551600, DW_OP_LLVM_arg 1, DW_OP_plus_uconst 44, DW_OP_deref, DW_OP_plus, DW_OP_minus, DW_OP_consts 4, DW_OP_LLVM_arg 2, DW_OP_plus_uconst 36, DW_OP_deref, DW_OP_mul, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_stack_value] $r9, $sp, $sp
	.loc	3 11 54                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:54 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vldr	s0, [r3, #16]
	vldr	s2, [r3, #20]
	.loc	3 11 46                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:46 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vcvt.f64.f32	d0, s0
	.loc	3 11 54                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:54 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vldr	s4, [r3, #24]
	.loc	3 11 44 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:44 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vstr	d0, [r2, #32]
	.loc	3 11 54 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:54 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vldr	s0, [r3, #28]
	.loc	3 11 46 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:46 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vcvt.f64.f32	d1, s2
	.loc	3 11 44 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:44 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vstr	d1, [r2, #40]
	.loc	3 11 46                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:46 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vcvt.f64.f32	d1, s4
	.loc	3 11 44 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:44 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	add.w	r5, r2, #32
.Ltmp334:
	.loc	3 11 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	subs	r4, #4
.Ltmp335:
	.loc	3 11 46 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:46 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vcvt.f64.f32	d0, s0
.Ltmp336:
	@DEBUG_VALUE: baseline_subtract:n <- [DW_OP_LLVM_arg 0, DW_OP_consts 18446744073709551600, DW_OP_LLVM_arg 1, DW_OP_plus_uconst 44, DW_OP_deref, DW_OP_plus, DW_OP_minus, DW_OP_consts 4, DW_OP_LLVM_arg 2, DW_OP_plus_uconst 36, DW_OP_deref, DW_OP_mul, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r9, $sp, $sp
	.loc	3 11 54                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:54 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	adds	r3, #16
.Ltmp337:
	@DEBUG_VALUE: baseline_subtract:n <- [DW_OP_LLVM_arg 0, DW_OP_consts 18446744073709551600, DW_OP_LLVM_arg 1, DW_OP_plus_uconst 44, DW_OP_deref, DW_OP_plus, DW_OP_minus, DW_OP_consts 4, DW_OP_LLVM_arg 2, DW_OP_plus_uconst 36, DW_OP_deref, DW_OP_mul, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 3, DW_OP_plus, DW_OP_stack_value] $r9, $sp, $sp
	.loc	3 11 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	cmp	r8, r4
.Ltmp338:
	.loc	3 11 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:44 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vstr	d1, [r2, #48]
	.loc	3 11 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:44 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vstr	d0, [r2, #56]
	mov	r2, r5
.Ltmp339:
	.loc	3 11 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	bne	.LBB0_99
.Ltmp340:
@ %bb.100:                              @   in Loop: Header=BB0_95 Depth=1
	@DEBUG_VALUE: baseline_subtract:n <- [DW_OP_LLVM_arg 0, DW_OP_consts 18446744073709551600, DW_OP_LLVM_arg 1, DW_OP_plus_uconst 44, DW_OP_deref, DW_OP_plus, DW_OP_minus, DW_OP_consts 4, DW_OP_LLVM_arg 1, DW_OP_plus_uconst 36, DW_OP_deref, DW_OP_mul, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 3, DW_OP_plus, DW_OP_stack_value] $r9, $sp
	@DEBUG_VALUE: row <- $r6
	@DEBUG_VALUE: baseline_subtract:i <- $r11
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	ldr	r2, [sp, #60]                   @ 4-byte Reload
	cbz	r2, .LBB0_105
.Ltmp341:
@ %bb.101:                              @   in Loop: Header=BB0_95 Depth=1
	@DEBUG_VALUE: baseline_subtract:n <- [DW_OP_LLVM_arg 0, DW_OP_consts 18446744073709551600, DW_OP_LLVM_arg 1, DW_OP_plus_uconst 44, DW_OP_deref, DW_OP_plus, DW_OP_minus, DW_OP_consts 4, DW_OP_LLVM_arg 1, DW_OP_plus_uconst 36, DW_OP_deref, DW_OP_mul, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 3, DW_OP_plus, DW_OP_stack_value] $r9, $sp
	@DEBUG_VALUE: row <- $r6
	@DEBUG_VALUE: baseline_subtract:i <- $r11
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 9 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:9
	rsbs	r5, r4, #0
.Ltmp342:
.LBB0_102:                              @   in Loop: Header=BB0_95 Depth=1
	@DEBUG_VALUE: row <- $r6
	@DEBUG_VALUE: baseline_subtract:i <- $r11
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:n <- $r5
	.loc	3 11 54 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:54 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	add.w	r2, r6, r5, lsl #2
.Ltmp343:
	.loc	3 11 9 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	ldr	r3, [sp, #60]                   @ 4-byte Reload
	cmp	r3, #1
.Ltmp344:
	.loc	3 11 54 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:54 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vldr	s0, [r2]
	.loc	3 11 34 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:34 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	add.w	r2, r0, r5, lsl #3
	.loc	3 11 46                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:46 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vcvt.f64.f32	d0, s0
	.loc	3 11 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:44 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vstr	d0, [r2]
.Ltmp345:
	@DEBUG_VALUE: baseline_subtract:n <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r5
	.loc	3 11 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	beq	.LBB0_105
.Ltmp346:
@ %bb.103:                              @   in Loop: Header=BB0_95 Depth=1
	@DEBUG_VALUE: baseline_subtract:n <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r5
	@DEBUG_VALUE: row <- $r6
	@DEBUG_VALUE: baseline_subtract:i <- $r11
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 11 30                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:30 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	adds	r2, r5, #1
.Ltmp347:
	@DEBUG_VALUE: baseline_subtract:n <- $r2
	.loc	3 11 54 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:54 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	add.w	r3, r6, r2, lsl #2
	.loc	3 11 34                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:34 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	add.w	r2, r0, r2, lsl #3
.Ltmp348:
	.loc	3 11 54                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:54 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vldr	s0, [r3]
.Ltmp349:
	.loc	3 11 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	ldr	r3, [sp, #60]                   @ 4-byte Reload
.Ltmp350:
	.loc	3 11 46 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:46 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vcvt.f64.f32	d0, s0
.Ltmp351:
	.loc	3 11 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	cmp	r3, #2
.Ltmp352:
	.loc	3 11 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:44 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vstr	d0, [r2]
.Ltmp353:
	@DEBUG_VALUE: baseline_subtract:n <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r5
	.loc	3 11 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	beq	.LBB0_105
.Ltmp354:
@ %bb.104:                              @   in Loop: Header=BB0_95 Depth=1
	@DEBUG_VALUE: baseline_subtract:n <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r5
	@DEBUG_VALUE: row <- $r6
	@DEBUG_VALUE: baseline_subtract:i <- $r11
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 11 30                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:30 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	adds	r3, r5, #2
.Ltmp355:
	@DEBUG_VALUE: baseline_subtract:n <- $r3
	.loc	3 11 54 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:54 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	add.w	r2, r6, r3, lsl #2
	.loc	3 11 54 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:54 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vldr	s0, [r2]
	.loc	3 11 34 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:34 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	add.w	r2, r0, r3, lsl #3
	.loc	3 11 46                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:46 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vcvt.f64.f32	d0, s0
	.loc	3 11 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:11:44 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vstr	d0, [r2]
.Ltmp356:
	@DEBUG_VALUE: baseline_subtract:n <- [DW_OP_plus_uconst 3, DW_OP_stack_value] undef
	.loc	3 0 44                          @ :0:44
.Ltmp357:
	.p2align	3
.LBB0_105:                              @   in Loop: Header=BB0_95 Depth=1
	@DEBUG_VALUE: row <- $r6
	@DEBUG_VALUE: baseline_subtract:i <- $r11
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	mov	r5, r1
	.loc	3 12 15 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:12:15 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	bl	te_median
.Ltmp358:
	.loc	3 0 15 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:15
	ldr	r3, [sp, #36]                   @ 4-byte Reload
.Ltmp359:
	.loc	3 13 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	cmp	r3, #1
.Ltmp360:
	@DEBUG_VALUE: baseline_subtract:n <- 0
	@DEBUG_VALUE: med <- $d0
	blt	.LBB0_94
.Ltmp361:
@ %bb.106:                              @   in Loop: Header=BB0_95 Depth=1
	@DEBUG_VALUE: med <- $d0
	@DEBUG_VALUE: baseline_subtract:n <- 0
	@DEBUG_VALUE: row <- $r6
	@DEBUG_VALUE: baseline_subtract:i <- $r11
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 9 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:9
	movs	r0, #0
	.loc	3 13 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	cmp	r3, #4
	blo	.LBB0_111
.Ltmp362:
@ %bb.107:                              @   in Loop: Header=BB0_95 Depth=1
	@DEBUG_VALUE: med <- $d0
	@DEBUG_VALUE: baseline_subtract:n <- 0
	@DEBUG_VALUE: row <- $r6
	@DEBUG_VALUE: baseline_subtract:i <- $r11
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 9                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:9
	mov	r1, r9
.Ltmp363:
	.p2align	3
.LBB0_108:                              @   Parent Loop BB0_95 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	@DEBUG_VALUE: med <- $d0
	@DEBUG_VALUE: row <- $r6
	@DEBUG_VALUE: baseline_subtract:i <- $r11
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:n <- undef
	.loc	3 13 61 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:61 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vldr	s2, [r1, #16]
	vldr	s4, [r1, #20]
	.loc	3 13 53 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:53 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vcvt.f64.f32	d1, s2
	.loc	3 13 61                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:61 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vldr	s6, [r1, #24]
	vldr	s8, [r1, #28]
	.loc	3 13 53                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:53 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vcvt.f64.f32	d2, s4
	vcvt.f64.f32	d3, s6
	.loc	3 13 61                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:61 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	add.w	r2, r1, #16
	.loc	3 13 53                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:53 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vcvt.f64.f32	d4, s8
.Ltmp364:
	.loc	3 13 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	subs	r0, #4
.Ltmp365:
	.loc	3 13 68                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:68 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vsub.f64	d1, d1, d0
.Ltmp366:
	.loc	3 13 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	cmp	r10, r0
.Ltmp367:
	.loc	3 13 68 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:68 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vsub.f64	d2, d2, d0
	vsub.f64	d3, d3, d0
	vsub.f64	d4, d4, d0
	.loc	3 13 43 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:43 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vcvt.f32.f64	s2, d1
	.loc	3 13 41 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:41 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vstr	s2, [r1, #16]
	.loc	3 13 43 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:43 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vcvt.f32.f64	s4, d2
	.loc	3 13 41 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:41 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vstr	s4, [r1, #20]
	.loc	3 13 43 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:43 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vcvt.f32.f64	s6, d3
	.loc	3 13 41 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:41 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vstr	s6, [r1, #24]
	.loc	3 13 43 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:43 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vcvt.f32.f64	s2, d4
	.loc	3 13 41 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:41 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vstr	s2, [r1, #28]
	mov	r1, r2
.Ltmp368:
	.loc	3 13 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	bne	.LBB0_108
.Ltmp369:
@ %bb.109:                              @   in Loop: Header=BB0_95 Depth=1
	@DEBUG_VALUE: med <- $d0
	@DEBUG_VALUE: row <- $r6
	@DEBUG_VALUE: baseline_subtract:i <- $r11
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	ldr	r1, [sp, #56]                   @ 4-byte Reload
	cmp	r1, #0
	beq.w	.LBB0_94
.Ltmp370:
@ %bb.110:                              @   in Loop: Header=BB0_95 Depth=1
	@DEBUG_VALUE: med <- $d0
	@DEBUG_VALUE: row <- $r6
	@DEBUG_VALUE: baseline_subtract:i <- $r11
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 0 9 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:9
	rsbs	r0, r0, #0
.Ltmp371:
.LBB0_111:                              @   in Loop: Header=BB0_95 Depth=1
	@DEBUG_VALUE: med <- $d0
	@DEBUG_VALUE: row <- $r6
	@DEBUG_VALUE: baseline_subtract:i <- $r11
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:n <- $r0
	.loc	3 13 61 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:61 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	add.w	r0, r6, r0, lsl #2
.Ltmp372:
	.loc	3 13 9 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	ldr	r1, [sp, #56]                   @ 4-byte Reload
	cmp	r1, #1
.Ltmp373:
	.loc	3 13 61                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:61 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vldr	s2, [r0]
	.loc	3 13 53                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:53 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vcvt.f64.f32	d1, s2
	.loc	3 13 68 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:68 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vsub.f64	d1, d1, d0
	.loc	3 13 43 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:43 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vcvt.f32.f64	s2, d1
	.loc	3 13 41                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:41 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vstr	s2, [r0]
.Ltmp374:
	@DEBUG_VALUE: baseline_subtract:n <- [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
	.loc	3 13 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	beq.w	.LBB0_94
.Ltmp375:
@ %bb.112:                              @   in Loop: Header=BB0_95 Depth=1
	@DEBUG_VALUE: med <- $d0
	@DEBUG_VALUE: row <- $r6
	@DEBUG_VALUE: baseline_subtract:i <- $r11
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:n <- [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
	.loc	3 13 61                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:61 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vldr	s2, [r0, #4]
.Ltmp376:
	.loc	3 13 9 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	ldr	r1, [sp, #56]                   @ 4-byte Reload
.Ltmp377:
	.loc	3 13 53                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:53 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vcvt.f64.f32	d1, s2
.Ltmp378:
	.loc	3 13 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	cmp	r1, #2
.Ltmp379:
	.loc	3 13 68 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:68 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vsub.f64	d1, d1, d0
	.loc	3 13 43 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:43 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vcvt.f32.f64	s2, d1
	.loc	3 13 41                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:41 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vstr	s2, [r0, #4]
.Ltmp380:
	@DEBUG_VALUE: baseline_subtract:n <- [DW_OP_plus_uconst 2, DW_OP_stack_value] undef
	.loc	3 13 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	beq.w	.LBB0_94
.Ltmp381:
@ %bb.113:                              @   in Loop: Header=BB0_95 Depth=1
	@DEBUG_VALUE: med <- $d0
	@DEBUG_VALUE: row <- $r6
	@DEBUG_VALUE: baseline_subtract:i <- $r11
	@DEBUG_VALUE: baseline_subtract:map <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: baseline_subtract:n <- [DW_OP_plus_uconst 2, DW_OP_stack_value] undef
	.loc	3 13 61                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:61 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vldr	s2, [r0, #8]
	.loc	3 13 53 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:53 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vcvt.f64.f32	d1, s2
	.loc	3 13 68                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:68 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vsub.f64	d0, d1, d0
.Ltmp382:
	.loc	3 13 43                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:43 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vcvt.f32.f64	s0, d0
	.loc	3 13 41                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:13:41 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:62:9 ]
	vstr	s0, [r0, #8]
.Ltmp383:
	@DEBUG_VALUE: baseline_subtract:n <- [DW_OP_plus_uconst 3, DW_OP_stack_value] undef
	.loc	3 0 41                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:41
	b	.LBB0_94
.Ltmp384:
.LBB0_114:
	@DEBUG_VALUE: te_maps:g <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:c <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: te_maps:t0 <- [$sp+0]
	@DEBUG_VALUE: te_maps:hw <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	3 64 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:64:5
	bl	te_prof_now
.Ltmp385:
	.loc	3 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:0:5
	ldr	r3, [sp, #48]                   @ 4-byte Reload
	.loc	3 64 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:64:5
	ldr	r1, [sp]                        @ 4-byte Reload
	subs	r0, r0, r1
	ldrd	r1, r2, [r3, #424]
	adds	r0, r0, r1
	adc	r1, r2, #0
	strd	r0, r1, [r3, #424]
	.loc	3 65 1 epilogue_begin           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_map.c:65:1
	add.w	sp, sp, #576
.Ltmp386:
	vpop	{d8, d9}
	add	sp, #4
	pop.w	{r8, r9, r10, r11}
	pop	{r4, r5, r6, r7, pc}
.Ltmp387:
@ %bb.115:
.Lfunc_end0:
	.size	te_maps, .Lfunc_end0-te_maps
	.cfi_endproc
	.file	4 "D:\\1\\work\\dev\\fibroscan\\cwmwfe\\.venv\\Lib\\site-packages\\ziglang\\lib\\include" "__stddef_size_t.h"
	.fnend
                                        @ -- End function
	.section	.debug_loc,"",%progbits
.Ldebug_loc0:
	.long	.Lfunc_begin0-.Lfunc_begin0
	.long	.Ltmp0-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp0-.Lfunc_begin0
	.long	.Ltmp8-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp8-.Lfunc_begin0
	.long	.Ltmp71-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	48                              @ 48
	.long	.Ltmp73-.Lfunc_begin0
	.long	.Ltmp386-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	48                              @ 48
	.long	0
	.long	0
.Ldebug_loc1:
	.long	.Ltmp0-.Lfunc_begin0
	.long	.Ltmp8-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp8-.Lfunc_begin0
	.long	.Ltmp71-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	48                              @ 48
	.long	.Ltmp73-.Lfunc_begin0
	.long	.Ltmp386-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	48                              @ 48
	.long	0
	.long	0
.Ldebug_loc2:
	.long	.Ltmp1-.Lfunc_begin0
	.long	.Ltmp11-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	0
	.long	0
.Ldebug_loc3:
	.long	.Ltmp2-.Lfunc_begin0
	.long	.Ltmp12-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	90                              @ DW_OP_reg10
	.long	0
	.long	0
.Ldebug_loc4:
	.long	.Ltmp3-.Lfunc_begin0
	.long	.Ltmp4-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp4-.Lfunc_begin0
	.long	.Ltmp71-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	8                               @ 8
	.long	.Ltmp73-.Lfunc_begin0
	.long	.Ltmp386-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	8                               @ 8
	.long	0
	.long	0
.Ldebug_loc5:
	.long	.Ltmp7-.Lfunc_begin0
	.long	.Ltmp71-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	0                               @ 0
	.long	.Ltmp73-.Lfunc_begin0
	.long	.Ltmp386-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	0                               @ 0
	.long	0
	.long	0
.Ldebug_loc6:
	.long	.Ltmp7-.Lfunc_begin0
	.long	.Ltmp13-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp13-.Lfunc_begin0
	.long	.Ltmp18-.Lfunc_begin0
	.short	16                              @ Loc expr size
	.byte	116                             @ DW_OP_breg4
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	56                              @ 56
	.byte	121                             @ DW_OP_breg9
	.byte	0                               @ 0
	.byte	34                              @ DW_OP_plus
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	192                             @ 64
	.byte	0                               @ 
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp18-.Lfunc_begin0
	.long	.Ltmp22-.Lfunc_begin0
	.short	19                              @ Loc expr size
	.byte	116                             @ DW_OP_breg4
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	56                              @ 56
	.byte	121                             @ DW_OP_breg9
	.byte	0                               @ 0
	.byte	34                              @ DW_OP_plus
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	192                             @ 64
	.byte	0                               @ 
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	1                               @ 1
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp22-.Lfunc_begin0
	.long	.Ltmp26-.Lfunc_begin0
	.short	19                              @ Loc expr size
	.byte	116                             @ DW_OP_breg4
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	56                              @ 56
	.byte	121                             @ DW_OP_breg9
	.byte	0                               @ 0
	.byte	34                              @ DW_OP_plus
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	192                             @ 64
	.byte	0                               @ 
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	2                               @ 2
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp26-.Lfunc_begin0
	.long	.Ltmp27-.Lfunc_begin0
	.short	19                              @ Loc expr size
	.byte	116                             @ DW_OP_breg4
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	56                              @ 56
	.byte	121                             @ DW_OP_breg9
	.byte	0                               @ 0
	.byte	34                              @ DW_OP_plus
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	192                             @ 64
	.byte	0                               @ 
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	3                               @ 3
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp31-.Lfunc_begin0
	.long	.Ltmp34-.Lfunc_begin0
	.short	19                              @ Loc expr size
	.byte	116                             @ DW_OP_breg4
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	56                              @ 56
	.byte	121                             @ DW_OP_breg9
	.byte	0                               @ 0
	.byte	34                              @ DW_OP_plus
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	192                             @ 64
	.byte	0                               @ 
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp36-.Lfunc_begin0
	.long	.Ltmp41-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp41-.Lfunc_begin0
	.long	.Ltmp43-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	117                             @ DW_OP_breg5
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp43-.Lfunc_begin0
	.long	.Ltmp45-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	.Ltmp49-.Lfunc_begin0
	.long	.Ltmp51-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	117                             @ DW_OP_breg5
	.byte	2                               @ 2
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp51-.Lfunc_begin0
	.long	.Ltmp53-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	.Ltmp56-.Lfunc_begin0
	.long	.Ltmp57-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp57-.Lfunc_begin0
	.long	.Ltmp71-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp73-.Lfunc_begin0
	.long	.Ltmp127-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp127-.Lfunc_begin0
	.long	.Ltmp128-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp128-.Lfunc_begin0
	.long	.Ltmp131-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	20                              @ 20
	.long	.Ltmp131-.Lfunc_begin0
	.long	.Ltmp133-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp136-.Lfunc_begin0
	.long	.Ltmp253-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	20                              @ 20
	.long	0
	.long	0
.Ldebug_loc7:
	.long	.Ltmp15-.Lfunc_begin0
	.long	.Ltmp16-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp19-.Lfunc_begin0
	.long	.Ltmp20-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp23-.Lfunc_begin0
	.long	.Ltmp24-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp28-.Lfunc_begin0
	.long	.Ltmp29-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp38-.Lfunc_begin0
	.long	.Ltmp39-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp46-.Lfunc_begin0
	.long	.Ltmp47-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp54-.Lfunc_begin0
	.long	.Ltmp55-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc8:
	.long	.Ltmp68-.Lfunc_begin0
	.long	.Ltmp71-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp73-.Lfunc_begin0
	.long	.Ltmp77-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp77-.Lfunc_begin0
	.long	.Ltmp78-.Lfunc_begin0
	.short	19                              @ Loc expr size
	.byte	124                             @ DW_OP_breg12
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	112                             @ -16
	.byte	113                             @ DW_OP_breg1
	.byte	0                               @ 0
	.byte	34                              @ DW_OP_plus
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	125                             @ DW_OP_breg13
	.byte	32                              @ 32
	.byte	6                               @ DW_OP_deref
	.byte	30                              @ DW_OP_mul
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp78-.Lfunc_begin0
	.long	.Ltmp83-.Lfunc_begin0
	.short	5                               @ Loc expr size
	.byte	124                             @ DW_OP_breg12
	.byte	0                               @ 0
	.byte	51                              @ DW_OP_lit3
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp83-.Lfunc_begin0
	.long	.Ltmp87-.Lfunc_begin0
	.short	22                              @ Loc expr size
	.byte	124                             @ DW_OP_breg12
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	112                             @ -16
	.byte	113                             @ DW_OP_breg1
	.byte	0                               @ 0
	.byte	34                              @ DW_OP_plus
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	125                             @ DW_OP_breg13
	.byte	32                              @ 32
	.byte	6                               @ DW_OP_deref
	.byte	30                              @ DW_OP_mul
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp87-.Lfunc_begin0
	.long	.Ltmp90-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	.Ltmp99-.Lfunc_begin0
	.long	.Ltmp100-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp100-.Lfunc_begin0
	.long	.Ltmp109-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	120                             @ DW_OP_breg8
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp109-.Lfunc_begin0
	.long	.Ltmp112-.Lfunc_begin0
	.short	22                              @ Loc expr size
	.byte	120                             @ DW_OP_breg8
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	16                              @ 16
	.byte	113                             @ DW_OP_breg1
	.byte	0                               @ 0
	.byte	34                              @ DW_OP_plus
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	125                             @ DW_OP_breg13
	.byte	32                              @ 32
	.byte	6                               @ DW_OP_deref
	.byte	30                              @ DW_OP_mul
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	5                               @ 5
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp112-.Lfunc_begin0
	.long	.Ltmp116-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	.Ltmp203-.Lfunc_begin0
	.long	.Ltmp208-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp208-.Lfunc_begin0
	.long	.Ltmp253-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	0
	.long	0
.Ldebug_loc9:
	.long	.Ltmp64-.Lfunc_begin0
	.long	.Ltmp71-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	.Ltmp73-.Lfunc_begin0
	.long	.Ltmp98-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	.Ltmp99-.Lfunc_begin0
	.long	.Ltmp125-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc10:
	.long	.Ltmp65-.Lfunc_begin0
	.long	.Ltmp71-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp73-.Lfunc_begin0
	.long	.Ltmp88-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp99-.Lfunc_begin0
	.long	.Ltmp113-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	0
	.long	0
.Ldebug_loc11:
	.long	.Ltmp66-.Lfunc_begin0
	.long	.Ltmp71-.Lfunc_begin0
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
	.long	.Ltmp100-.Lfunc_begin0
	.long	.Ltmp106-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	132                             @ 260
	.byte	2                               @ 
	.long	.Ltmp106-.Lfunc_begin0
	.long	.Ltmp107-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	133                             @ 261
	.byte	2                               @ 
	.long	.Ltmp107-.Lfunc_begin0
	.long	.Ltmp108-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	134                             @ 262
	.byte	2                               @ 
	.long	.Ltmp108-.Lfunc_begin0
	.long	.Ltmp126-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	132                             @ 260
	.byte	2                               @ 
	.long	.Ltmp126-.Lfunc_begin0
	.long	.Ltmp127-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc12:
	.long	.Ltmp75-.Lfunc_begin0
	.long	.Ltmp99-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc13:
	.long	.Ltmp135-.Lfunc_begin0
	.long	.Ltmp208-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	91                              @ DW_OP_reg11
	.long	0
	.long	0
.Ldebug_loc14:
	.long	.Ltmp135-.Lfunc_begin0
	.long	.Ltmp145-.Lfunc_begin0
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
	.long	.Ltmp145-.Lfunc_begin0
	.long	.Ltmp157-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.long	.Ltmp158-.Lfunc_begin0
	.long	.Ltmp167-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.long	.Ltmp168-.Lfunc_begin0
	.long	.Ltmp169-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.long	.Ltmp176-.Lfunc_begin0
	.long	.Ltmp201-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc15:
	.long	.Ltmp135-.Lfunc_begin0
	.long	.Ltmp180-.Lfunc_begin0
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
	.long	.Ltmp180-.Lfunc_begin0
	.long	.Ltmp192-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.long	.Ltmp193-.Lfunc_begin0
	.long	.Ltmp203-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc16:
	.long	.Ltmp136-.Lfunc_begin0
	.long	.Ltmp204-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	90                              @ DW_OP_reg10
	.long	.Ltmp204-.Lfunc_begin0
	.long	.Ltmp206-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	40                              @ 40
	.long	.Ltmp206-.Lfunc_begin0
	.long	.Ltmp207-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	0
	.long	0
.Ldebug_loc17:
	.long	.Ltmp137-.Lfunc_begin0
	.long	.Ltmp145-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp145-.Lfunc_begin0
	.long	.Ltmp153-.Lfunc_begin0
	.short	14                              @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	16                              @ 16
	.byte	6                               @ DW_OP_deref
	.byte	17                              @ DW_OP_consts
	.byte	127                             @ -1
	.byte	125                             @ DW_OP_breg13
	.byte	8                               @ 8
	.byte	6                               @ DW_OP_deref
	.byte	30                              @ DW_OP_mul
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp153-.Lfunc_begin0
	.long	.Ltmp154-.Lfunc_begin0
	.short	7                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	16                              @ 16
	.byte	148                             @ DW_OP_deref_size
	.byte	4                               @ 
	.byte	51                              @ DW_OP_lit3
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp154-.Lfunc_begin0
	.long	.Ltmp155-.Lfunc_begin0
	.short	17                              @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	16                              @ 16
	.byte	6                               @ DW_OP_deref
	.byte	17                              @ DW_OP_consts
	.byte	127                             @ -1
	.byte	125                             @ DW_OP_breg13
	.byte	8                               @ 8
	.byte	6                               @ DW_OP_deref
	.byte	30                              @ DW_OP_mul
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp155-.Lfunc_begin0
	.long	.Ltmp157-.Lfunc_begin0
	.short	17                              @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	16                              @ 16
	.byte	6                               @ DW_OP_deref
	.byte	17                              @ DW_OP_consts
	.byte	127                             @ -1
	.byte	125                             @ DW_OP_breg13
	.byte	8                               @ 8
	.byte	6                               @ DW_OP_deref
	.byte	30                              @ DW_OP_mul
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp158-.Lfunc_begin0
	.long	.Ltmp160-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp168-.Lfunc_begin0
	.long	.Ltmp169-.Lfunc_begin0
	.short	17                              @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	16                              @ 16
	.byte	6                               @ DW_OP_deref
	.byte	17                              @ DW_OP_consts
	.byte	127                             @ -1
	.byte	125                             @ DW_OP_breg13
	.byte	8                               @ 8
	.byte	6                               @ DW_OP_deref
	.byte	30                              @ DW_OP_mul
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp176-.Lfunc_begin0
	.long	.Ltmp180-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp180-.Lfunc_begin0
	.long	.Ltmp182-.Lfunc_begin0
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
	.long	.Ltmp182-.Lfunc_begin0
	.long	.Ltmp185-.Lfunc_begin0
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
	.long	.Ltmp189-.Lfunc_begin0
	.long	.Ltmp192-.Lfunc_begin0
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
	.long	.Ltmp193-.Lfunc_begin0
	.long	.Ltmp195-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp195-.Lfunc_begin0
	.long	.Ltmp196-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	114                             @ DW_OP_breg2
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp199-.Lfunc_begin0
	.long	.Ltmp200-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	114                             @ DW_OP_breg2
	.byte	2                               @ 2
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp208-.Lfunc_begin0
	.long	.Ltmp210-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	112                             @ DW_OP_breg0
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp215-.Lfunc_begin0
	.long	.Ltmp221-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp221-.Lfunc_begin0
	.long	.Ltmp225-.Lfunc_begin0
	.short	16                              @ Loc expr size
	.byte	116                             @ DW_OP_breg4
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	96                              @ -32
	.byte	125                             @ DW_OP_breg13
	.byte	192                             @ 64
	.byte	0                               @ 
	.byte	34                              @ DW_OP_plus
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	32                              @ 32
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp225-.Lfunc_begin0
	.long	.Ltmp231-.Lfunc_begin0
	.short	19                              @ Loc expr size
	.byte	116                             @ DW_OP_breg4
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	96                              @ -32
	.byte	125                             @ DW_OP_breg13
	.byte	192                             @ 64
	.byte	0                               @ 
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
	.long	.Ltmp233-.Lfunc_begin0
	.long	.Ltmp235-.Lfunc_begin0
	.short	19                              @ Loc expr size
	.byte	116                             @ DW_OP_breg4
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	96                              @ -32
	.byte	125                             @ DW_OP_breg13
	.byte	192                             @ 64
	.byte	0                               @ 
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
	.long	.Ltmp240-.Lfunc_begin0
	.long	.Ltmp241-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp241-.Lfunc_begin0
	.long	.Ltmp242-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	112                             @ DW_OP_breg0
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp243-.Lfunc_begin0
	.long	.Ltmp244-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp244-.Lfunc_begin0
	.long	.Ltmp245-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp248-.Lfunc_begin0
	.long	.Ltmp250-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	112                             @ DW_OP_breg0
	.byte	2                               @ 2
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp250-.Lfunc_begin0
	.long	.Ltmp251-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	0
	.long	0
.Ldebug_loc18:
	.long	.Ltmp137-.Lfunc_begin0
	.long	.Ltmp140-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp140-.Lfunc_begin0
	.long	.Ltmp252-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	60                              @ 60
	.long	0
	.long	0
.Ldebug_loc19:
	.long	.Ltmp215-.Lfunc_begin0
	.long	.Ltmp221-.Lfunc_begin0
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
	.long	.Ltmp221-.Lfunc_begin0
	.long	.Ltmp237-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	.Ltmp240-.Lfunc_begin0
	.long	.Ltmp252-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc20:
	.long	.Ltmp259-.Lfunc_begin0
	.long	.Ltmp312-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	0
	.long	0
.Ldebug_loc21:
	.long	.Ltmp254-.Lfunc_begin0
	.long	.Ltmp255-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	48                              @ 48
	.long	.Ltmp255-.Lfunc_begin0
	.long	.Ltmp256-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp256-.Lfunc_begin0
	.long	.Ltmp312-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	48                              @ 48
	.long	0
	.long	0
.Ldebug_loc22:
	.long	.Ltmp260-.Lfunc_begin0
	.long	.Ltmp261-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp261-.Lfunc_begin0
	.long	.Ltmp312-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	44                              @ 44
	.long	0
	.long	0
.Ldebug_loc23:
	.long	.Ltmp256-.Lfunc_begin0
	.long	.Ltmp312-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	60                              @ 60
	.long	0
	.long	0
.Ldebug_loc24:
	.long	.Ltmp256-.Lfunc_begin0
	.long	.Ltmp262-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp262-.Lfunc_begin0
	.long	.Ltmp312-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	0
	.long	0
.Ldebug_loc25:
	.long	.Ltmp256-.Lfunc_begin0
	.long	.Ltmp257-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp257-.Lfunc_begin0
	.long	.Ltmp312-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	52                              @ 52
	.long	0
	.long	0
.Ldebug_loc26:
	.long	.Ltmp265-.Lfunc_begin0
	.long	.Ltmp312-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	0
	.long	0
.Ldebug_loc27:
	.long	.Ltmp265-.Lfunc_begin0
	.long	.Ltmp266-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp266-.Lfunc_begin0
	.long	.Ltmp270-.Lfunc_begin0
	.short	22                              @ Loc expr size
	.byte	120                             @ DW_OP_breg8
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	12                              @ 12
	.byte	125                             @ DW_OP_breg13
	.byte	44                              @ 44
	.byte	6                               @ DW_OP_deref
	.byte	34                              @ DW_OP_plus
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	117                             @ DW_OP_breg5
	.byte	0                               @ 0
	.byte	30                              @ DW_OP_mul
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	1                               @ 1
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp270-.Lfunc_begin0
	.long	.Ltmp274-.Lfunc_begin0
	.short	22                              @ Loc expr size
	.byte	120                             @ DW_OP_breg8
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	12                              @ 12
	.byte	125                             @ DW_OP_breg13
	.byte	44                              @ 44
	.byte	6                               @ DW_OP_deref
	.byte	34                              @ DW_OP_plus
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	117                             @ DW_OP_breg5
	.byte	0                               @ 0
	.byte	30                              @ DW_OP_mul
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
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp289-.Lfunc_begin0
	.long	.Ltmp290-.Lfunc_begin0
	.short	19                              @ Loc expr size
	.byte	123                             @ DW_OP_breg11
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	112                             @ -16
	.byte	125                             @ DW_OP_breg13
	.byte	44                              @ 44
	.byte	6                               @ DW_OP_deref
	.byte	34                              @ DW_OP_plus
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	117                             @ DW_OP_breg5
	.byte	0                               @ 0
	.byte	30                              @ DW_OP_mul
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp290-.Lfunc_begin0
	.long	.Ltmp295-.Lfunc_begin0
	.short	5                               @ Loc expr size
	.byte	123                             @ DW_OP_breg11
	.byte	0                               @ 0
	.byte	51                              @ DW_OP_lit3
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp295-.Lfunc_begin0
	.long	.Ltmp299-.Lfunc_begin0
	.short	22                              @ Loc expr size
	.byte	123                             @ DW_OP_breg11
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	112                             @ -16
	.byte	125                             @ DW_OP_breg13
	.byte	44                              @ 44
	.byte	6                               @ DW_OP_deref
	.byte	34                              @ DW_OP_plus
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	117                             @ DW_OP_breg5
	.byte	0                               @ 0
	.byte	30                              @ DW_OP_mul
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp299-.Lfunc_begin0
	.long	.Ltmp300-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	0
	.long	0
.Ldebug_loc28:
	.long	.Ltmp286-.Lfunc_begin0
	.long	.Ltmp310-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc29:
	.long	.Ltmp312-.Lfunc_begin0
	.long	.Ltmp313-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	48                              @ 48
	.long	.Ltmp313-.Lfunc_begin0
	.long	.Ltmp314-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp314-.Lfunc_begin0
	.long	.Ltmp384-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	48                              @ 48
	.long	0
	.long	0
.Ldebug_loc30:
	.long	.Ltmp316-.Lfunc_begin0
	.long	.Ltmp320-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	0
	.long	0
.Ldebug_loc31:
	.long	.Ltmp317-.Lfunc_begin0
	.long	.Ltmp320-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	0
	.long	0
.Ldebug_loc32:
	.long	.Ltmp318-.Lfunc_begin0
	.long	.Ltmp319-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp319-.Lfunc_begin0
	.long	.Ltmp384-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	44                              @ 44
	.long	0
	.long	0
.Ldebug_loc33:
	.long	.Ltmp314-.Lfunc_begin0
	.long	.Ltmp320-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp320-.Lfunc_begin0
	.long	.Ltmp384-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	91                              @ DW_OP_reg11
	.long	0
	.long	0
.Ldebug_loc34:
	.long	.Ltmp326-.Lfunc_begin0
	.long	.Ltmp384-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	0
	.long	0
.Ldebug_loc35:
	.long	.Ltmp326-.Lfunc_begin0
	.long	.Ltmp332-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp332-.Lfunc_begin0
	.long	.Ltmp336-.Lfunc_begin0
	.short	20                              @ Loc expr size
	.byte	121                             @ DW_OP_breg9
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	112                             @ -16
	.byte	125                             @ DW_OP_breg13
	.byte	44                              @ 44
	.byte	6                               @ DW_OP_deref
	.byte	34                              @ DW_OP_plus
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	125                             @ DW_OP_breg13
	.byte	36                              @ 36
	.byte	6                               @ DW_OP_deref
	.byte	30                              @ DW_OP_mul
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp336-.Lfunc_begin0
	.long	.Ltmp337-.Lfunc_begin0
	.short	23                              @ Loc expr size
	.byte	121                             @ DW_OP_breg9
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	112                             @ -16
	.byte	125                             @ DW_OP_breg13
	.byte	44                              @ 44
	.byte	6                               @ DW_OP_deref
	.byte	34                              @ DW_OP_plus
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	125                             @ DW_OP_breg13
	.byte	36                              @ 36
	.byte	6                               @ DW_OP_deref
	.byte	30                              @ DW_OP_mul
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp337-.Lfunc_begin0
	.long	.Ltmp340-.Lfunc_begin0
	.short	23                              @ Loc expr size
	.byte	121                             @ DW_OP_breg9
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	112                             @ -16
	.byte	125                             @ DW_OP_breg13
	.byte	44                              @ 44
	.byte	6                               @ DW_OP_deref
	.byte	34                              @ DW_OP_plus
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	125                             @ DW_OP_breg13
	.byte	36                              @ 36
	.byte	6                               @ DW_OP_deref
	.byte	30                              @ DW_OP_mul
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	3                               @ 3
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp340-.Lfunc_begin0
	.long	.Ltmp342-.Lfunc_begin0
	.short	23                              @ Loc expr size
	.byte	121                             @ DW_OP_breg9
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	112                             @ -16
	.byte	125                             @ DW_OP_breg13
	.byte	44                              @ 44
	.byte	6                               @ DW_OP_deref
	.byte	34                              @ DW_OP_plus
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	125                             @ DW_OP_breg13
	.byte	36                              @ 36
	.byte	6                               @ DW_OP_deref
	.byte	30                              @ DW_OP_mul
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	3                               @ 3
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp342-.Lfunc_begin0
	.long	.Ltmp345-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp345-.Lfunc_begin0
	.long	.Ltmp347-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	117                             @ DW_OP_breg5
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp347-.Lfunc_begin0
	.long	.Ltmp348-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp353-.Lfunc_begin0
	.long	.Ltmp355-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	117                             @ DW_OP_breg5
	.byte	2                               @ 2
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp355-.Lfunc_begin0
	.long	.Ltmp356-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp360-.Lfunc_begin0
	.long	.Ltmp363-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp371-.Lfunc_begin0
	.long	.Ltmp372-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	0
	.long	0
.Ldebug_loc36:
	.long	.Ltmp360-.Lfunc_begin0
	.long	.Ltmp382-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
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
	.byte	3                               @ Abbreviation Code
	.byte	40                              @ DW_TAG_enumerator
	.byte	0                               @ DW_CHILDREN_no
	.byte	3                               @ DW_AT_name
	.byte	14                              @ DW_FORM_strp
	.byte	28                              @ DW_AT_const_value
	.byte	15                              @ DW_FORM_udata
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	4                               @ Abbreviation Code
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
	.byte	5                               @ Abbreviation Code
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
	.byte	6                               @ Abbreviation Code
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
	.byte	7                               @ Abbreviation Code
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
	.byte	8                               @ Abbreviation Code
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
	.byte	9                               @ Abbreviation Code
	.byte	11                              @ DW_TAG_lexical_block
	.byte	1                               @ DW_CHILDREN_yes
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	10                              @ Abbreviation Code
	.byte	15                              @ DW_TAG_pointer_type
	.byte	0                               @ DW_CHILDREN_no
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	11                              @ Abbreviation Code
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
	.byte	12                              @ Abbreviation Code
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
	.byte	13                              @ Abbreviation Code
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
	.byte	14                              @ Abbreviation Code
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
	.byte	15                              @ Abbreviation Code
	.byte	1                               @ DW_TAG_array_type
	.byte	1                               @ DW_CHILDREN_yes
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	16                              @ Abbreviation Code
	.byte	33                              @ DW_TAG_subrange_type
	.byte	0                               @ DW_CHILDREN_no
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	55                              @ DW_AT_count
	.byte	11                              @ DW_FORM_data1
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	17                              @ Abbreviation Code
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
	.byte	18                              @ Abbreviation Code
	.byte	38                              @ DW_TAG_const_type
	.byte	0                               @ DW_CHILDREN_no
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	19                              @ Abbreviation Code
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
	.byte	20                              @ Abbreviation Code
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
	.byte	21                              @ Abbreviation Code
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
	.byte	22                              @ Abbreviation Code
	.byte	11                              @ DW_TAG_lexical_block
	.byte	1                               @ DW_CHILDREN_yes
	.byte	85                              @ DW_AT_ranges
	.byte	23                              @ DW_FORM_sec_offset
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	23                              @ Abbreviation Code
	.byte	11                              @ DW_TAG_lexical_block
	.byte	1                               @ DW_CHILDREN_yes
	.byte	17                              @ DW_AT_low_pc
	.byte	1                               @ DW_FORM_addr
	.byte	18                              @ DW_AT_high_pc
	.byte	6                               @ DW_FORM_data4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	24                              @ Abbreviation Code
	.byte	52                              @ DW_TAG_variable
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
	.byte	25                              @ Abbreviation Code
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
	.byte	26                              @ Abbreviation Code
	.byte	5                               @ DW_TAG_formal_parameter
	.byte	0                               @ DW_CHILDREN_no
	.byte	2                               @ DW_AT_location
	.byte	23                              @ DW_FORM_sec_offset
	.byte	49                              @ DW_AT_abstract_origin
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	27                              @ Abbreviation Code
	.byte	52                              @ DW_TAG_variable
	.byte	0                               @ DW_CHILDREN_no
	.byte	2                               @ DW_AT_location
	.byte	23                              @ DW_FORM_sec_offset
	.byte	49                              @ DW_AT_abstract_origin
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	28                              @ Abbreviation Code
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
	.byte	0                               @ EOM(3)
	.section	.debug_info,"",%progbits
.Lcu_begin0:
	.long	.Ldebug_info_end0-.Ldebug_info_start0 @ Length of Unit
.Ldebug_info_start0:
	.short	4                               @ DWARF version number
	.long	.debug_abbrev                   @ Offset Into Abbrev. Section
	.byte	4                               @ Address Size (in bytes)
	.byte	1                               @ Abbrev [1] 0xb:0x7e2 DW_TAG_compile_unit
	.long	.Linfo_string0                  @ DW_AT_producer
	.short	12                              @ DW_AT_language
	.long	.Linfo_string1                  @ DW_AT_name
	.long	.Lline_table_start0             @ DW_AT_stmt_list
	.long	.Linfo_string2                  @ DW_AT_comp_dir
	.long	.Lfunc_begin0                   @ DW_AT_low_pc
	.long	.Lfunc_end0-.Lfunc_begin0       @ DW_AT_high_pc
	.byte	2                               @ Abbrev [2] 0x26:0x15 DW_TAG_enumeration_type
	.long	59                              @ DW_AT_type
	.byte	4                               @ DW_AT_byte_size
	.byte	1                               @ DW_AT_decl_file
	.byte	62                              @ DW_AT_decl_line
	.byte	3                               @ Abbrev [3] 0x2e:0x6 DW_TAG_enumerator
	.long	.Linfo_string4                  @ DW_AT_name
	.byte	0                               @ DW_AT_const_value
	.byte	3                               @ Abbrev [3] 0x34:0x6 DW_TAG_enumerator
	.long	.Linfo_string5                  @ DW_AT_name
	.byte	1                               @ DW_AT_const_value
	.byte	0                               @ End Of Children Mark
	.byte	4                               @ Abbrev [4] 0x3b:0x7 DW_TAG_base_type
	.long	.Linfo_string3                  @ DW_AT_name
	.byte	7                               @ DW_AT_encoding
	.byte	4                               @ DW_AT_byte_size
	.byte	2                               @ Abbrev [2] 0x42:0x51 DW_TAG_enumeration_type
	.long	59                              @ DW_AT_type
	.byte	4                               @ DW_AT_byte_size
	.byte	1                               @ DW_AT_decl_file
	.byte	121                             @ DW_AT_decl_line
	.byte	3                               @ Abbrev [3] 0x4a:0x6 DW_TAG_enumerator
	.long	.Linfo_string6                  @ DW_AT_name
	.byte	0                               @ DW_AT_const_value
	.byte	3                               @ Abbrev [3] 0x50:0x6 DW_TAG_enumerator
	.long	.Linfo_string7                  @ DW_AT_name
	.byte	1                               @ DW_AT_const_value
	.byte	3                               @ Abbrev [3] 0x56:0x6 DW_TAG_enumerator
	.long	.Linfo_string8                  @ DW_AT_name
	.byte	2                               @ DW_AT_const_value
	.byte	3                               @ Abbrev [3] 0x5c:0x6 DW_TAG_enumerator
	.long	.Linfo_string9                  @ DW_AT_name
	.byte	3                               @ DW_AT_const_value
	.byte	3                               @ Abbrev [3] 0x62:0x6 DW_TAG_enumerator
	.long	.Linfo_string10                 @ DW_AT_name
	.byte	4                               @ DW_AT_const_value
	.byte	3                               @ Abbrev [3] 0x68:0x6 DW_TAG_enumerator
	.long	.Linfo_string11                 @ DW_AT_name
	.byte	5                               @ DW_AT_const_value
	.byte	3                               @ Abbrev [3] 0x6e:0x6 DW_TAG_enumerator
	.long	.Linfo_string12                 @ DW_AT_name
	.byte	6                               @ DW_AT_const_value
	.byte	3                               @ Abbrev [3] 0x74:0x6 DW_TAG_enumerator
	.long	.Linfo_string13                 @ DW_AT_name
	.byte	7                               @ DW_AT_const_value
	.byte	3                               @ Abbrev [3] 0x7a:0x6 DW_TAG_enumerator
	.long	.Linfo_string14                 @ DW_AT_name
	.byte	8                               @ DW_AT_const_value
	.byte	3                               @ Abbrev [3] 0x80:0x6 DW_TAG_enumerator
	.long	.Linfo_string15                 @ DW_AT_name
	.byte	9                               @ DW_AT_const_value
	.byte	3                               @ Abbrev [3] 0x86:0x6 DW_TAG_enumerator
	.long	.Linfo_string16                 @ DW_AT_name
	.byte	10                              @ DW_AT_const_value
	.byte	3                               @ Abbrev [3] 0x8c:0x6 DW_TAG_enumerator
	.long	.Linfo_string17                 @ DW_AT_name
	.byte	11                              @ DW_AT_const_value
	.byte	0                               @ End Of Children Mark
	.byte	5                               @ Abbrev [5] 0x93:0xb DW_TAG_typedef
	.long	59                              @ DW_AT_type
	.long	.Linfo_string18                 @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	43                              @ DW_AT_decl_line
	.byte	4                               @ Abbrev [4] 0x9e:0x7 DW_TAG_base_type
	.long	.Linfo_string19                 @ DW_AT_name
	.byte	4                               @ DW_AT_encoding
	.byte	8                               @ DW_AT_byte_size
	.byte	5                               @ Abbrev [5] 0xa5:0xb DW_TAG_typedef
	.long	176                             @ DW_AT_type
	.long	.Linfo_string21                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	45                              @ DW_AT_decl_line
	.byte	4                               @ Abbrev [4] 0xb0:0x7 DW_TAG_base_type
	.long	.Linfo_string20                 @ DW_AT_name
	.byte	4                               @ DW_AT_encoding
	.byte	4                               @ DW_AT_byte_size
	.byte	5                               @ Abbrev [5] 0xb7:0xb DW_TAG_typedef
	.long	59                              @ DW_AT_type
	.long	.Linfo_string22                 @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	124                             @ DW_AT_decl_line
	.byte	6                               @ Abbrev [6] 0xc2:0x6e DW_TAG_subprogram
	.long	.Linfo_string23                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	4                               @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.byte	1                               @ DW_AT_inline
	.byte	7                               @ Abbrev [7] 0xca:0xb DW_TAG_formal_parameter
	.long	.Linfo_string24                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	4                               @ DW_AT_decl_line
	.long	304                             @ DW_AT_type
	.byte	7                               @ Abbrev [7] 0xd5:0xb DW_TAG_formal_parameter
	.long	.Linfo_string108                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	4                               @ DW_AT_decl_line
	.long	1267                            @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0xe0:0xb DW_TAG_variable
	.long	.Linfo_string54                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	6                               @ DW_AT_decl_line
	.long	1409                            @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0xeb:0xb DW_TAG_variable
	.long	.Linfo_string57                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	6                               @ DW_AT_decl_line
	.long	1409                            @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0xf6:0xb DW_TAG_variable
	.long	.Linfo_string109                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	7                               @ DW_AT_decl_line
	.long	1229                            @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x101:0xb DW_TAG_variable
	.long	.Linfo_string56                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	6                               @ DW_AT_decl_line
	.long	1409                            @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x10c:0xb DW_TAG_variable
	.long	.Linfo_string110                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	7                               @ DW_AT_decl_line
	.long	1229                            @ DW_AT_type
	.byte	9                               @ Abbrev [9] 0x117:0x18 DW_TAG_lexical_block
	.byte	8                               @ Abbrev [8] 0x118:0xb DW_TAG_variable
	.long	.Linfo_string111                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	9                               @ DW_AT_decl_line
	.long	1267                            @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x123:0xb DW_TAG_variable
	.long	.Linfo_string112                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	10                              @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	10                              @ Abbrev [10] 0x130:0x5 DW_TAG_pointer_type
	.long	309                             @ DW_AT_type
	.byte	5                               @ Abbrev [5] 0x135:0xb DW_TAG_typedef
	.long	320                             @ DW_AT_type
	.long	.Linfo_string107                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	188                             @ DW_AT_decl_line
	.byte	11                              @ Abbrev [11] 0x140:0x25d DW_TAG_structure_type
	.short	512                             @ DW_AT_byte_size
	.byte	1                               @ DW_AT_decl_file
	.byte	157                             @ DW_AT_decl_line
	.byte	12                              @ Abbrev [12] 0x145:0xc DW_TAG_member
	.long	.Linfo_string25                 @ DW_AT_name
	.long	925                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	158                             @ DW_AT_decl_line
	.byte	0                               @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x151:0xc DW_TAG_member
	.long	.Linfo_string53                 @ DW_AT_name
	.long	1229                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	159                             @ DW_AT_decl_line
	.byte	192                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x15d:0xc DW_TAG_member
	.long	.Linfo_string54                 @ DW_AT_name
	.long	1229                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	159                             @ DW_AT_decl_line
	.byte	196                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x169:0xc DW_TAG_member
	.long	.Linfo_string55                 @ DW_AT_name
	.long	1229                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	159                             @ DW_AT_decl_line
	.byte	200                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x175:0xc DW_TAG_member
	.long	.Linfo_string56                 @ DW_AT_name
	.long	1229                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	159                             @ DW_AT_decl_line
	.byte	204                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x181:0xc DW_TAG_member
	.long	.Linfo_string57                 @ DW_AT_name
	.long	1229                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	159                             @ DW_AT_decl_line
	.byte	208                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x18d:0xc DW_TAG_member
	.long	.Linfo_string58                 @ DW_AT_name
	.long	1229                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	160                             @ DW_AT_decl_line
	.byte	212                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x199:0xc DW_TAG_member
	.long	.Linfo_string59                 @ DW_AT_name
	.long	1229                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	161                             @ DW_AT_decl_line
	.byte	216                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x1a5:0xc DW_TAG_member
	.long	.Linfo_string60                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	163                             @ DW_AT_decl_line
	.byte	224                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x1b1:0xc DW_TAG_member
	.long	.Linfo_string61                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	163                             @ DW_AT_decl_line
	.byte	232                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x1bd:0xc DW_TAG_member
	.long	.Linfo_string62                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	163                             @ DW_AT_decl_line
	.byte	240                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x1c9:0xc DW_TAG_member
	.long	.Linfo_string63                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	163                             @ DW_AT_decl_line
	.byte	248                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x1d5:0xd DW_TAG_member
	.long	.Linfo_string64                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	163                             @ DW_AT_decl_line
	.short	256                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x1e2:0xd DW_TAG_member
	.long	.Linfo_string65                 @ DW_AT_name
	.long	1229                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	164                             @ DW_AT_decl_line
	.short	264                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x1ef:0xd DW_TAG_member
	.long	.Linfo_string66                 @ DW_AT_name
	.long	1229                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	164                             @ DW_AT_decl_line
	.short	268                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x1fc:0xd DW_TAG_member
	.long	.Linfo_string67                 @ DW_AT_name
	.long	1229                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	165                             @ DW_AT_decl_line
	.short	272                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x209:0xd DW_TAG_member
	.long	.Linfo_string68                 @ DW_AT_name
	.long	1229                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	165                             @ DW_AT_decl_line
	.short	276                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x216:0xd DW_TAG_member
	.long	.Linfo_string69                 @ DW_AT_name
	.long	1267                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	280                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x223:0xd DW_TAG_member
	.long	.Linfo_string70                 @ DW_AT_name
	.long	1267                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	284                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x230:0xd DW_TAG_member
	.long	.Linfo_string71                 @ DW_AT_name
	.long	1267                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	288                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x23d:0xd DW_TAG_member
	.long	.Linfo_string72                 @ DW_AT_name
	.long	1267                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	292                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x24a:0xd DW_TAG_member
	.long	.Linfo_string73                 @ DW_AT_name
	.long	1267                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	296                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x257:0xd DW_TAG_member
	.long	.Linfo_string74                 @ DW_AT_name
	.long	1267                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	300                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x264:0xd DW_TAG_member
	.long	.Linfo_string75                 @ DW_AT_name
	.long	1267                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	304                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x271:0xd DW_TAG_member
	.long	.Linfo_string76                 @ DW_AT_name
	.long	1267                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	308                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x27e:0xd DW_TAG_member
	.long	.Linfo_string77                 @ DW_AT_name
	.long	1267                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	169                             @ DW_AT_decl_line
	.short	312                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x28b:0xd DW_TAG_member
	.long	.Linfo_string78                 @ DW_AT_name
	.long	1267                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	171                             @ DW_AT_decl_line
	.short	316                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x298:0xd DW_TAG_member
	.long	.Linfo_string79                 @ DW_AT_name
	.long	1272                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	172                             @ DW_AT_decl_line
	.short	320                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x2a5:0xd DW_TAG_member
	.long	.Linfo_string80                 @ DW_AT_name
	.long	1272                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	173                             @ DW_AT_decl_line
	.short	324                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x2b2:0xd DW_TAG_member
	.long	.Linfo_string81                 @ DW_AT_name
	.long	1272                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	173                             @ DW_AT_decl_line
	.short	328                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x2bf:0xd DW_TAG_member
	.long	.Linfo_string82                 @ DW_AT_name
	.long	1272                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	174                             @ DW_AT_decl_line
	.short	332                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x2cc:0xd DW_TAG_member
	.long	.Linfo_string83                 @ DW_AT_name
	.long	1272                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	175                             @ DW_AT_decl_line
	.short	336                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x2d9:0xd DW_TAG_member
	.long	.Linfo_string84                 @ DW_AT_name
	.long	1272                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	175                             @ DW_AT_decl_line
	.short	340                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x2e6:0xd DW_TAG_member
	.long	.Linfo_string85                 @ DW_AT_name
	.long	1272                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	176                             @ DW_AT_decl_line
	.short	344                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x2f3:0xd DW_TAG_member
	.long	.Linfo_string86                 @ DW_AT_name
	.long	1272                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	177                             @ DW_AT_decl_line
	.short	348                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x300:0xd DW_TAG_member
	.long	.Linfo_string87                 @ DW_AT_name
	.long	1277                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	178                             @ DW_AT_decl_line
	.short	352                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x30d:0xd DW_TAG_member
	.long	.Linfo_string88                 @ DW_AT_name
	.long	1282                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	180                             @ DW_AT_decl_line
	.short	356                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x31a:0xd DW_TAG_member
	.long	.Linfo_string90                 @ DW_AT_name
	.long	1294                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	180                             @ DW_AT_decl_line
	.short	360                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x327:0xd DW_TAG_member
	.long	.Linfo_string91                 @ DW_AT_name
	.long	1305                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	182                             @ DW_AT_decl_line
	.short	364                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x334:0xd DW_TAG_member
	.long	.Linfo_string92                 @ DW_AT_name
	.long	1305                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	182                             @ DW_AT_decl_line
	.short	368                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x341:0xd DW_TAG_member
	.long	.Linfo_string93                 @ DW_AT_name
	.long	1229                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	183                             @ DW_AT_decl_line
	.short	372                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x34e:0xd DW_TAG_member
	.long	.Linfo_string94                 @ DW_AT_name
	.long	1229                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	183                             @ DW_AT_decl_line
	.short	376                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x35b:0xd DW_TAG_member
	.long	.Linfo_string95                 @ DW_AT_name
	.long	1229                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	183                             @ DW_AT_decl_line
	.short	380                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x368:0xd DW_TAG_member
	.long	.Linfo_string96                 @ DW_AT_name
	.long	1305                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	184                             @ DW_AT_decl_line
	.short	384                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x375:0xd DW_TAG_member
	.long	.Linfo_string97                 @ DW_AT_name
	.long	1305                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	185                             @ DW_AT_decl_line
	.short	388                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x382:0xd DW_TAG_member
	.long	.Linfo_string98                 @ DW_AT_name
	.long	1305                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	186                             @ DW_AT_decl_line
	.short	392                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x38f:0xd DW_TAG_member
	.long	.Linfo_string99                 @ DW_AT_name
	.long	1315                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	187                             @ DW_AT_decl_line
	.short	400                             @ DW_AT_data_member_location
	.byte	0                               @ End Of Children Mark
	.byte	5                               @ Abbrev [5] 0x39d:0xb DW_TAG_typedef
	.long	936                             @ DW_AT_type
	.long	.Linfo_string52                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	107                             @ DW_AT_decl_line
	.byte	14                              @ Abbrev [14] 0x3a8:0x125 DW_TAG_structure_type
	.byte	192                             @ DW_AT_byte_size
	.byte	1                               @ DW_AT_decl_file
	.byte	77                              @ DW_AT_decl_line
	.byte	12                              @ Abbrev [12] 0x3ac:0xc DW_TAG_member
	.long	.Linfo_string26                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	79                              @ DW_AT_decl_line
	.byte	0                               @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x3b8:0xc DW_TAG_member
	.long	.Linfo_string27                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	80                              @ DW_AT_decl_line
	.byte	8                               @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x3c4:0xc DW_TAG_member
	.long	.Linfo_string28                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	81                              @ DW_AT_decl_line
	.byte	16                              @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x3d0:0xc DW_TAG_member
	.long	.Linfo_string29                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	82                              @ DW_AT_decl_line
	.byte	24                              @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x3dc:0xc DW_TAG_member
	.long	.Linfo_string30                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	83                              @ DW_AT_decl_line
	.byte	32                              @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x3e8:0xc DW_TAG_member
	.long	.Linfo_string31                 @ DW_AT_name
	.long	1229                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	84                              @ DW_AT_decl_line
	.byte	40                              @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x3f4:0xc DW_TAG_member
	.long	.Linfo_string33                 @ DW_AT_name
	.long	1229                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	86                              @ DW_AT_decl_line
	.byte	44                              @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x400:0xc DW_TAG_member
	.long	.Linfo_string34                 @ DW_AT_name
	.long	1229                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	87                              @ DW_AT_decl_line
	.byte	48                              @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x40c:0xc DW_TAG_member
	.long	.Linfo_string35                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	88                              @ DW_AT_decl_line
	.byte	56                              @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x418:0xc DW_TAG_member
	.long	.Linfo_string36                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	89                              @ DW_AT_decl_line
	.byte	64                              @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x424:0xc DW_TAG_member
	.long	.Linfo_string37                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	90                              @ DW_AT_decl_line
	.byte	72                              @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x430:0xc DW_TAG_member
	.long	.Linfo_string38                 @ DW_AT_name
	.long	1236                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	91                              @ DW_AT_decl_line
	.byte	80                              @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x43c:0xc DW_TAG_member
	.long	.Linfo_string40                 @ DW_AT_name
	.long	1255                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	92                              @ DW_AT_decl_line
	.byte	104                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x448:0xc DW_TAG_member
	.long	.Linfo_string41                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	93                              @ DW_AT_decl_line
	.byte	120                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x454:0xc DW_TAG_member
	.long	.Linfo_string42                 @ DW_AT_name
	.long	1229                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	94                              @ DW_AT_decl_line
	.byte	128                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x460:0xc DW_TAG_member
	.long	.Linfo_string43                 @ DW_AT_name
	.long	1229                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	95                              @ DW_AT_decl_line
	.byte	132                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x46c:0xc DW_TAG_member
	.long	.Linfo_string44                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	96                              @ DW_AT_decl_line
	.byte	136                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x478:0xc DW_TAG_member
	.long	.Linfo_string45                 @ DW_AT_name
	.long	1229                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	97                              @ DW_AT_decl_line
	.byte	144                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x484:0xc DW_TAG_member
	.long	.Linfo_string46                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	98                              @ DW_AT_decl_line
	.byte	152                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x490:0xc DW_TAG_member
	.long	.Linfo_string47                 @ DW_AT_name
	.long	1229                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	99                              @ DW_AT_decl_line
	.byte	160                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x49c:0xc DW_TAG_member
	.long	.Linfo_string48                 @ DW_AT_name
	.long	1229                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	101                             @ DW_AT_decl_line
	.byte	164                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x4a8:0xc DW_TAG_member
	.long	.Linfo_string49                 @ DW_AT_name
	.long	1229                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	102                             @ DW_AT_decl_line
	.byte	168                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x4b4:0xc DW_TAG_member
	.long	.Linfo_string50                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	103                             @ DW_AT_decl_line
	.byte	176                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x4c0:0xc DW_TAG_member
	.long	.Linfo_string51                 @ DW_AT_name
	.long	1229                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	105                             @ DW_AT_decl_line
	.byte	184                             @ DW_AT_data_member_location
	.byte	0                               @ End Of Children Mark
	.byte	4                               @ Abbrev [4] 0x4cd:0x7 DW_TAG_base_type
	.long	.Linfo_string32                 @ DW_AT_name
	.byte	5                               @ DW_AT_encoding
	.byte	4                               @ DW_AT_byte_size
	.byte	15                              @ Abbrev [15] 0x4d4:0xc DW_TAG_array_type
	.long	158                             @ DW_AT_type
	.byte	16                              @ Abbrev [16] 0x4d9:0x6 DW_TAG_subrange_type
	.long	1248                            @ DW_AT_type
	.byte	3                               @ DW_AT_count
	.byte	0                               @ End Of Children Mark
	.byte	17                              @ Abbrev [17] 0x4e0:0x7 DW_TAG_base_type
	.long	.Linfo_string39                 @ DW_AT_name
	.byte	8                               @ DW_AT_byte_size
	.byte	7                               @ DW_AT_encoding
	.byte	15                              @ Abbrev [15] 0x4e7:0xc DW_TAG_array_type
	.long	158                             @ DW_AT_type
	.byte	16                              @ Abbrev [16] 0x4ec:0x6 DW_TAG_subrange_type
	.long	1248                            @ DW_AT_type
	.byte	2                               @ DW_AT_count
	.byte	0                               @ End Of Children Mark
	.byte	10                              @ Abbrev [10] 0x4f3:0x5 DW_TAG_pointer_type
	.long	165                             @ DW_AT_type
	.byte	10                              @ Abbrev [10] 0x4f8:0x5 DW_TAG_pointer_type
	.long	158                             @ DW_AT_type
	.byte	10                              @ Abbrev [10] 0x4fd:0x5 DW_TAG_pointer_type
	.long	1229                            @ DW_AT_type
	.byte	10                              @ Abbrev [10] 0x502:0x5 DW_TAG_pointer_type
	.long	1287                            @ DW_AT_type
	.byte	4                               @ Abbrev [4] 0x507:0x7 DW_TAG_base_type
	.long	.Linfo_string89                 @ DW_AT_name
	.byte	8                               @ DW_AT_encoding
	.byte	1                               @ DW_AT_byte_size
	.byte	5                               @ Abbrev [5] 0x50e:0xb DW_TAG_typedef
	.long	59                              @ DW_AT_type
	.long	.Linfo_string18                 @ DW_AT_name
	.byte	4                               @ DW_AT_decl_file
	.byte	18                              @ DW_AT_decl_line
	.byte	10                              @ Abbrev [10] 0x519:0x5 DW_TAG_pointer_type
	.long	1310                            @ DW_AT_type
	.byte	18                              @ Abbrev [18] 0x51e:0x5 DW_TAG_const_type
	.long	158                             @ DW_AT_type
	.byte	5                               @ Abbrev [5] 0x523:0xb DW_TAG_typedef
	.long	1326                            @ DW_AT_type
	.long	.Linfo_string106                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	128                             @ DW_AT_decl_line
	.byte	14                              @ Abbrev [14] 0x52e:0x35 DW_TAG_structure_type
	.byte	112                             @ DW_AT_byte_size
	.byte	1                               @ DW_AT_decl_file
	.byte	123                             @ DW_AT_decl_line
	.byte	12                              @ Abbrev [12] 0x532:0xc DW_TAG_member
	.long	.Linfo_string100                @ DW_AT_name
	.long	1379                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	124                             @ DW_AT_decl_line
	.byte	0                               @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x53e:0xc DW_TAG_member
	.long	.Linfo_string103                @ DW_AT_name
	.long	183                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	125                             @ DW_AT_decl_line
	.byte	88                              @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x54a:0xc DW_TAG_member
	.long	.Linfo_string104                @ DW_AT_name
	.long	1391                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	126                             @ DW_AT_decl_line
	.byte	96                              @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x556:0xc DW_TAG_member
	.long	.Linfo_string105                @ DW_AT_name
	.long	1391                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	127                             @ DW_AT_decl_line
	.byte	104                             @ DW_AT_data_member_location
	.byte	0                               @ End Of Children Mark
	.byte	15                              @ Abbrev [15] 0x563:0xc DW_TAG_array_type
	.long	1391                            @ DW_AT_type
	.byte	16                              @ Abbrev [16] 0x568:0x6 DW_TAG_subrange_type
	.long	1248                            @ DW_AT_type
	.byte	11                              @ DW_AT_count
	.byte	0                               @ End Of Children Mark
	.byte	5                               @ Abbrev [5] 0x56f:0xb DW_TAG_typedef
	.long	1402                            @ DW_AT_type
	.long	.Linfo_string102                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	129                             @ DW_AT_decl_line
	.byte	4                               @ Abbrev [4] 0x57a:0x7 DW_TAG_base_type
	.long	.Linfo_string101                @ DW_AT_name
	.byte	7                               @ DW_AT_encoding
	.byte	8                               @ DW_AT_byte_size
	.byte	18                              @ Abbrev [18] 0x581:0x5 DW_TAG_const_type
	.long	1229                            @ DW_AT_type
	.byte	19                              @ Abbrev [19] 0x586:0x250 DW_TAG_subprogram
	.long	.Lfunc_begin0                   @ DW_AT_low_pc
	.long	.Lfunc_end0-.Lfunc_begin0       @ DW_AT_high_pc
	.byte	1                               @ DW_AT_frame_base
	.byte	87
                                        @ DW_AT_GNU_all_call_sites
	.long	.Linfo_string113                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	17                              @ DW_AT_decl_line
                                        @ DW_AT_prototyped
                                        @ DW_AT_external
	.byte	20                              @ Abbrev [20] 0x597:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc0                    @ DW_AT_location
	.long	.Linfo_string24                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	17                              @ DW_AT_decl_line
	.long	304                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0x5a6:0xf DW_TAG_variable
	.long	.Ldebug_loc1                    @ DW_AT_location
	.long	.Linfo_string115                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	19                              @ DW_AT_decl_line
	.long	2018                            @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0x5b5:0xf DW_TAG_variable
	.long	.Ldebug_loc2                    @ DW_AT_location
	.long	.Linfo_string54                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	20                              @ DW_AT_decl_line
	.long	1409                            @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0x5c4:0xf DW_TAG_variable
	.long	.Ldebug_loc3                    @ DW_AT_location
	.long	.Linfo_string56                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	20                              @ DW_AT_decl_line
	.long	1409                            @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0x5d3:0xf DW_TAG_variable
	.long	.Ldebug_loc4                    @ DW_AT_location
	.long	.Linfo_string116                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	20                              @ DW_AT_decl_line
	.long	1409                            @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0x5e2:0xf DW_TAG_variable
	.long	.Ldebug_loc5                    @ DW_AT_location
	.long	.Linfo_string117                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	22                              @ DW_AT_decl_line
	.long	183                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0x5f1:0xf DW_TAG_variable
	.long	.Ldebug_loc6                    @ DW_AT_location
	.long	.Linfo_string109                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	21                              @ DW_AT_decl_line
	.long	1229                            @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0x600:0xf DW_TAG_variable
	.long	.Ldebug_loc8                    @ DW_AT_location
	.long	.Linfo_string110                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	21                              @ DW_AT_decl_line
	.long	1229                            @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0x60f:0xf DW_TAG_variable
	.long	.Ldebug_loc17                   @ DW_AT_location
	.long	.Linfo_string124                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	21                              @ DW_AT_decl_line
	.long	1229                            @ DW_AT_type
	.byte	22                              @ Abbrev [22] 0x61e:0x15 DW_TAG_lexical_block
	.long	.Ldebug_ranges0                 @ DW_AT_ranges
	.byte	21                              @ Abbrev [21] 0x623:0xf DW_TAG_variable
	.long	.Ldebug_loc7                    @ DW_AT_location
	.long	.Linfo_string85                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	26                              @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	22                              @ Abbrev [22] 0x633:0x52 DW_TAG_lexical_block
	.long	.Ldebug_ranges1                 @ DW_AT_ranges
	.byte	21                              @ Abbrev [21] 0x638:0xf DW_TAG_variable
	.long	.Ldebug_loc9                    @ DW_AT_location
	.long	.Linfo_string118                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	32                              @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0x647:0xf DW_TAG_variable
	.long	.Ldebug_loc10                   @ DW_AT_location
	.long	.Linfo_string111                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	31                              @ DW_AT_decl_line
	.long	1267                            @ DW_AT_type
	.byte	22                              @ Abbrev [22] 0x656:0x15 DW_TAG_lexical_block
	.long	.Ldebug_ranges2                 @ DW_AT_ranges
	.byte	21                              @ Abbrev [21] 0x65b:0xf DW_TAG_variable
	.long	.Ldebug_loc11                   @ DW_AT_location
	.long	.Linfo_string119                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	37                              @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	23                              @ Abbrev [23] 0x66b:0x19 DW_TAG_lexical_block
	.long	.Ltmp73                         @ DW_AT_low_pc
	.long	.Ltmp99-.Ltmp73                 @ DW_AT_high_pc
	.byte	21                              @ Abbrev [21] 0x674:0xf DW_TAG_variable
	.long	.Ldebug_loc12                   @ DW_AT_location
	.long	.Linfo_string120                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	34                              @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	23                              @ Abbrev [23] 0x685:0x79 DW_TAG_lexical_block
	.long	.Ltmp134                        @ DW_AT_low_pc
	.long	.Ltmp252-.Ltmp134               @ DW_AT_high_pc
	.byte	24                              @ Abbrev [24] 0x68e:0xf DW_TAG_variable
	.byte	3                               @ DW_AT_location
	.byte	125
	.asciz	"\300"
	.long	.Linfo_string114                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	48                              @ DW_AT_decl_line
	.long	2006                            @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0x69d:0xf DW_TAG_variable
	.long	.Ldebug_loc13                   @ DW_AT_location
	.long	.Linfo_string121                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	47                              @ DW_AT_decl_line
	.long	1229                            @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0x6ac:0xf DW_TAG_variable
	.long	.Ldebug_loc14                   @ DW_AT_location
	.long	.Linfo_string122                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	48                              @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0x6bb:0xf DW_TAG_variable
	.long	.Ldebug_loc15                   @ DW_AT_location
	.long	.Linfo_string118                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	48                              @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0x6ca:0xf DW_TAG_variable
	.long	.Ldebug_loc16                   @ DW_AT_location
	.long	.Linfo_string123                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	47                              @ DW_AT_decl_line
	.long	1229                            @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0x6d9:0xf DW_TAG_variable
	.long	.Ldebug_loc18                   @ DW_AT_location
	.long	.Linfo_string125                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	49                              @ DW_AT_decl_line
	.long	1229                            @ DW_AT_type
	.byte	22                              @ Abbrev [22] 0x6e8:0x15 DW_TAG_lexical_block
	.long	.Ldebug_ranges3                 @ DW_AT_ranges
	.byte	21                              @ Abbrev [21] 0x6ed:0xf DW_TAG_variable
	.long	.Ldebug_loc19                   @ DW_AT_location
	.long	.Linfo_string126                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	54                              @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	25                              @ Abbrev [25] 0x6fe:0x70 DW_TAG_inlined_subroutine
	.long	194                             @ DW_AT_abstract_origin
	.long	.Ltmp254                        @ DW_AT_low_pc
	.long	.Ltmp312-.Ltmp254               @ DW_AT_high_pc
	.byte	3                               @ DW_AT_call_file
	.byte	61                              @ DW_AT_call_line
	.byte	9                               @ DW_AT_call_column
	.byte	26                              @ Abbrev [26] 0x70e:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc21                   @ DW_AT_location
	.long	202                             @ DW_AT_abstract_origin
	.byte	26                              @ Abbrev [26] 0x717:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc22                   @ DW_AT_location
	.long	213                             @ DW_AT_abstract_origin
	.byte	27                              @ Abbrev [27] 0x720:0x9 DW_TAG_variable
	.long	.Ldebug_loc20                   @ DW_AT_location
	.long	224                             @ DW_AT_abstract_origin
	.byte	27                              @ Abbrev [27] 0x729:0x9 DW_TAG_variable
	.long	.Ldebug_loc23                   @ DW_AT_location
	.long	235                             @ DW_AT_abstract_origin
	.byte	27                              @ Abbrev [27] 0x732:0x9 DW_TAG_variable
	.long	.Ldebug_loc24                   @ DW_AT_location
	.long	246                             @ DW_AT_abstract_origin
	.byte	27                              @ Abbrev [27] 0x73b:0x9 DW_TAG_variable
	.long	.Ldebug_loc25                   @ DW_AT_location
	.long	257                             @ DW_AT_abstract_origin
	.byte	27                              @ Abbrev [27] 0x744:0x9 DW_TAG_variable
	.long	.Ldebug_loc27                   @ DW_AT_location
	.long	268                             @ DW_AT_abstract_origin
	.byte	28                              @ Abbrev [28] 0x74d:0x20 DW_TAG_lexical_block
	.long	.Ltmp264                        @ DW_AT_low_pc
	.long	.Ltmp312-.Ltmp264               @ DW_AT_high_pc
	.long	279                             @ DW_AT_abstract_origin
	.byte	27                              @ Abbrev [27] 0x75a:0x9 DW_TAG_variable
	.long	.Ldebug_loc26                   @ DW_AT_location
	.long	280                             @ DW_AT_abstract_origin
	.byte	27                              @ Abbrev [27] 0x763:0x9 DW_TAG_variable
	.long	.Ldebug_loc28                   @ DW_AT_location
	.long	291                             @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	25                              @ Abbrev [25] 0x76e:0x67 DW_TAG_inlined_subroutine
	.long	194                             @ DW_AT_abstract_origin
	.long	.Ltmp312                        @ DW_AT_low_pc
	.long	.Ltmp384-.Ltmp312               @ DW_AT_high_pc
	.byte	3                               @ DW_AT_call_file
	.byte	62                              @ DW_AT_call_line
	.byte	9                               @ DW_AT_call_column
	.byte	26                              @ Abbrev [26] 0x77e:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc29                   @ DW_AT_location
	.long	202                             @ DW_AT_abstract_origin
	.byte	26                              @ Abbrev [26] 0x787:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc32                   @ DW_AT_location
	.long	213                             @ DW_AT_abstract_origin
	.byte	27                              @ Abbrev [27] 0x790:0x9 DW_TAG_variable
	.long	.Ldebug_loc30                   @ DW_AT_location
	.long	224                             @ DW_AT_abstract_origin
	.byte	27                              @ Abbrev [27] 0x799:0x9 DW_TAG_variable
	.long	.Ldebug_loc31                   @ DW_AT_location
	.long	235                             @ DW_AT_abstract_origin
	.byte	27                              @ Abbrev [27] 0x7a2:0x9 DW_TAG_variable
	.long	.Ldebug_loc33                   @ DW_AT_location
	.long	246                             @ DW_AT_abstract_origin
	.byte	27                              @ Abbrev [27] 0x7ab:0x9 DW_TAG_variable
	.long	.Ldebug_loc35                   @ DW_AT_location
	.long	268                             @ DW_AT_abstract_origin
	.byte	28                              @ Abbrev [28] 0x7b4:0x20 DW_TAG_lexical_block
	.long	.Ltmp323                        @ DW_AT_low_pc
	.long	.Ltmp384-.Ltmp323               @ DW_AT_high_pc
	.long	279                             @ DW_AT_abstract_origin
	.byte	27                              @ Abbrev [27] 0x7c1:0x9 DW_TAG_variable
	.long	.Ldebug_loc34                   @ DW_AT_location
	.long	280                             @ DW_AT_abstract_origin
	.byte	27                              @ Abbrev [27] 0x7ca:0x9 DW_TAG_variable
	.long	.Ldebug_loc36                   @ DW_AT_location
	.long	291                             @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	15                              @ Abbrev [15] 0x7d6:0xc DW_TAG_array_type
	.long	158                             @ DW_AT_type
	.byte	16                              @ Abbrev [16] 0x7db:0x6 DW_TAG_subrange_type
	.long	1248                            @ DW_AT_type
	.byte	64                              @ DW_AT_count
	.byte	0                               @ End Of Children Mark
	.byte	10                              @ Abbrev [10] 0x7e2:0x5 DW_TAG_pointer_type
	.long	2023                            @ DW_AT_type
	.byte	18                              @ Abbrev [18] 0x7e7:0x5 DW_TAG_const_type
	.long	925                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
.Ldebug_info_end0:
	.section	.debug_ranges,"",%progbits
.Ldebug_ranges0:
	.long	.Ltmp13-.Lfunc_begin0
	.long	.Ltmp26-.Lfunc_begin0
	.long	.Ltmp27-.Lfunc_begin0
	.long	.Ltmp29-.Lfunc_begin0
	.long	.Ltmp30-.Lfunc_begin0
	.long	.Ltmp32-.Lfunc_begin0
	.long	.Ltmp36-.Lfunc_begin0
	.long	.Ltmp39-.Lfunc_begin0
	.long	.Ltmp40-.Lfunc_begin0
	.long	.Ltmp41-.Lfunc_begin0
	.long	.Ltmp43-.Lfunc_begin0
	.long	.Ltmp47-.Lfunc_begin0
	.long	.Ltmp48-.Lfunc_begin0
	.long	.Ltmp49-.Lfunc_begin0
	.long	.Ltmp51-.Lfunc_begin0
	.long	.Ltmp56-.Lfunc_begin0
	.long	0
	.long	0
.Ldebug_ranges1:
	.long	.Ltmp57-.Lfunc_begin0
	.long	.Ltmp58-.Lfunc_begin0
	.long	.Ltmp61-.Lfunc_begin0
	.long	.Ltmp127-.Lfunc_begin0
	.long	0
	.long	0
.Ldebug_ranges2:
	.long	.Ltmp66-.Lfunc_begin0
	.long	.Ltmp71-.Lfunc_begin0
	.long	.Ltmp100-.Lfunc_begin0
	.long	.Ltmp127-.Lfunc_begin0
	.long	0
	.long	0
.Ldebug_ranges3:
	.long	.Ltmp210-.Lfunc_begin0
	.long	.Ltmp211-.Lfunc_begin0
	.long	.Ltmp213-.Lfunc_begin0
	.long	.Ltmp214-.Lfunc_begin0
	.long	.Ltmp216-.Lfunc_begin0
	.long	.Ltmp252-.Lfunc_begin0
	.long	0
	.long	0
	.section	.debug_str,"MS",%progbits,1
.Linfo_string0:
	.asciz	"clang version 22.1.8"          @ string offset=0
.Linfo_string1:
	.asciz	"D:\\1\\work\\dev\\fibroscan\\cwmwfe\\rf_modulus\\c\\core/te_map.c" @ string offset=21
.Linfo_string2:
	.asciz	"D:/1/work/dev/fibroscan/cwmwfe/rf_modulus/c/stm32" @ string offset=79
.Linfo_string3:
	.asciz	"unsigned int"                  @ string offset=129
.Linfo_string4:
	.asciz	"TE_DISP_REF"                   @ string offset=142
.Linfo_string5:
	.asciz	"TE_DISP_INCREMENTAL"           @ string offset=154
.Linfo_string6:
	.asciz	"TE_P_IQ"                       @ string offset=174
.Linfo_string7:
	.asciz	"TE_P_ALIGN"                    @ string offset=182
.Linfo_string8:
	.asciz	"TE_P_DISP"                     @ string offset=193
.Linfo_string9:
	.asciz	"TE_P_MAPS"                     @ string offset=203
.Linfo_string10:
	.asciz	"TE_P_BANK"                     @ string offset=213
.Linfo_string11:
	.asciz	"TE_P_NOISE"                    @ string offset=223
.Linfo_string12:
	.asciz	"TE_P_GRAM"                     @ string offset=234
.Linfo_string13:
	.asciz	"TE_P_CUE"                      @ string offset=244
.Linfo_string14:
	.asciz	"TE_P_NCI"                      @ string offset=253
.Linfo_string15:
	.asciz	"TE_P_JK"                       @ string offset=262
.Linfo_string16:
	.asciz	"TE_P_XCORR"                    @ string offset=270
.Linfo_string17:
	.asciz	"TE_P_N"                        @ string offset=281
.Linfo_string18:
	.asciz	"size_t"                        @ string offset=288
.Linfo_string19:
	.asciz	"double"                        @ string offset=295
.Linfo_string20:
	.asciz	"float"                         @ string offset=302
.Linfo_string21:
	.asciz	"te_real"                       @ string offset=308
.Linfo_string22:
	.asciz	"uint32_t"                      @ string offset=316
.Linfo_string23:
	.asciz	"baseline_subtract"             @ string offset=325
.Linfo_string24:
	.asciz	"c"                             @ string offset=343
.Linfo_string25:
	.asciz	"cfg"                           @ string offset=345
.Linfo_string26:
	.asciz	"fs_mhz"                        @ string offset=349
.Linfo_string27:
	.asciz	"f0_mhz"                        @ string offset=356
.Linfo_string28:
	.asciz	"c_us"                          @ string offset=363
.Linfo_string29:
	.asciz	"prf_khz"                       @ string offset=368
.Linfo_string30:
	.asciz	"z0_mm"                         @ string offset=376
.Linfo_string31:
	.asciz	"n_pre"                         @ string offset=382
.Linfo_string32:
	.asciz	"int"                           @ string offset=388
.Linfo_string33:
	.asciz	"dec"                           @ string offset=392
.Linfo_string34:
	.asciz	"lpf_taps"                      @ string offset=396
.Linfo_string35:
	.asciz	"lpf_cut_mhz"                   @ string offset=405
.Linfo_string36:
	.asciz	"loupas_half_mm"                @ string offset=417
.Linfo_string37:
	.asciz	"strain_half_mm"                @ string offset=432
.Linfo_string38:
	.asciz	"z_out"                         @ string offset=447
.Linfo_string39:
	.asciz	"__ARRAY_SIZE_TYPE__"           @ string offset=453
.Linfo_string40:
	.asciz	"roi_z"                         @ string offset=473
.Linfo_string41:
	.asciz	"roi_t_max"                     @ string offset=479
.Linfo_string42:
	.asciz	"bank"                          @ string offset=489
.Linfo_string43:
	.asciz	"disp"                          @ string offset=494
.Linfo_string44:
	.asciz	"lam"                           @ string offset=499
.Linfo_string45:
	.asciz	"q"                             @ string offset=503
.Linfo_string46:
	.asciz	"rho"                           @ string offset=505
.Linfo_string47:
	.asciz	"jk_groups"                     @ string offset=509
.Linfo_string48:
	.asciz	"n_cand"                        @ string offset=519
.Linfo_string49:
	.asciz	"n_fine"                        @ string offset=526
.Linfo_string50:
	.asciz	"margin_mm"                     @ string offset=533
.Linfo_string51:
	.asciz	"want_noise_ci"                 @ string offset=543
.Linfo_string52:
	.asciz	"te_cfg_t"                      @ string offset=557
.Linfo_string53:
	.asciz	"ns"                            @ string offset=566
.Linfo_string54:
	.asciz	"nl"                            @ string offset=569
.Linfo_string55:
	.asciz	"nd"                            @ string offset=572
.Linfo_string56:
	.asciz	"nz"                            @ string offset=575
.Linfo_string57:
	.asciz	"nb"                            @ string offset=578
.Linfo_string58:
	.asciz	"n_in"                          @ string offset=581
.Linfo_string59:
	.asciz	"state"                         @ string offset=586
.Linfo_string60:
	.asciz	"dz_rf"                         @ string offset=592
.Linfo_string61:
	.asciz	"fbar"                          @ string offset=598
.Linfo_string62:
	.asciz	"half_wl"                       @ string offset=603
.Linfo_string63:
	.asciz	"k_ph"                          @ string offset=611
.Linfo_string64:
	.asciz	"fdec"                          @ string offset=616
.Linfo_string65:
	.asciz	"k_lo"                          @ string offset=621
.Linfo_string66:
	.asciz	"k_hi"                          @ string offset=626
.Linfo_string67:
	.asciz	"hw_l"                          @ string offset=631
.Linfo_string68:
	.asciz	"hw_s"                          @ string offset=636
.Linfo_string69:
	.asciz	"rff"                           @ string offset=641
.Linfo_string70:
	.asciz	"mix"                           @ string offset=645
.Linfo_string71:
	.asciz	"hc"                            @ string offset=649
.Linfo_string72:
	.asciz	"Y"                             @ string offset=652
.Linfo_string73:
	.asciz	"A0"                            @ string offset=654
.Linfo_string74:
	.asciz	"Aprev"                         @ string offset=657
.Linfo_string75:
	.asciz	"Cb"                            @ string offset=663
.Linfo_string76:
	.asciz	"Ct"                            @ string offset=666
.Linfo_string77:
	.asciz	"ph"                            @ string offset=669
.Linfo_string78:
	.asciz	"e"                             @ string offset=672
.Linfo_string79:
	.asciz	"P"                             @ string offset=674
.Linfo_string80:
	.asciz	"z"                             @ string offset=676
.Linfo_string81:
	.asciz	"t"                             @ string offset=678
.Linfo_string82:
	.asciz	"fcacc"                         @ string offset=680
.Linfo_string83:
	.asciz	"unw_prev"                      @ string offset=686
.Linfo_string84:
	.asciz	"unw_cum"                       @ string offset=695
.Linfo_string85:
	.asciz	"fc"                            @ string offset=703
.Linfo_string86:
	.asciz	"scr"                           @ string offset=706
.Linfo_string87:
	.asciz	"ki"                            @ string offset=710
.Linfo_string88:
	.asciz	"est"                           @ string offset=713
.Linfo_string89:
	.asciz	"unsigned char"                 @ string offset=717
.Linfo_string90:
	.asciz	"est_cap"                       @ string offset=731
.Linfo_string91:
	.asciz	"A"                             @ string offset=739
.Linfo_string92:
	.asciz	"B"                             @ string offset=741
.Linfo_string93:
	.asciz	"M"                             @ string offset=743
.Linfo_string94:
	.asciz	"kz"                            @ string offset=745
.Linfo_string95:
	.asciz	"kt"                            @ string offset=748
.Linfo_string96:
	.asciz	"noise_s"                       @ string offset=751
.Linfo_string97:
	.asciz	"noise_rz"                      @ string offset=759
.Linfo_string98:
	.asciz	"noise_rt"                      @ string offset=768
.Linfo_string99:
	.asciz	"prof"                          @ string offset=777
.Linfo_string100:
	.asciz	"ticks"                         @ string offset=782
.Linfo_string101:
	.asciz	"unsigned long long"            @ string offset=788
.Linfo_string102:
	.asciz	"uint64_t"                      @ string offset=807
.Linfo_string103:
	.asciz	"q_evals"                       @ string offset=816
.Linfo_string104:
	.asciz	"q_entries"                     @ string offset=824
.Linfo_string105:
	.asciz	"q_fma"                         @ string offset=834
.Linfo_string106:
	.asciz	"te_prof_t"                     @ string offset=840
.Linfo_string107:
	.asciz	"te_ctx_t"                      @ string offset=850
.Linfo_string108:
	.asciz	"map"                           @ string offset=859
.Linfo_string109:
	.asciz	"i"                             @ string offset=863
.Linfo_string110:
	.asciz	"n"                             @ string offset=865
.Linfo_string111:
	.asciz	"row"                           @ string offset=867
.Linfo_string112:
	.asciz	"med"                           @ string offset=871
.Linfo_string113:
	.asciz	"te_maps"                       @ string offset=875
.Linfo_string114:
	.asciz	"zz"                            @ string offset=883
.Linfo_string115:
	.asciz	"g"                             @ string offset=886
.Linfo_string116:
	.asciz	"hw"                            @ string offset=888
.Linfo_string117:
	.asciz	"t0"                            @ string offset=891
.Linfo_string118:
	.asciz	"den"                           @ string offset=894
.Linfo_string119:
	.asciz	"cum"                           @ string offset=898
.Linfo_string120:
	.asciz	"u0"                            @ string offset=902
.Linfo_string121:
	.asciz	"b"                             @ string offset=905
.Linfo_string122:
	.asciz	"mean"                          @ string offset=907
.Linfo_string123:
	.asciz	"a"                             @ string offset=912
.Linfo_string124:
	.asciz	"k"                             @ string offset=914
.Linfo_string125:
	.asciz	"m"                             @ string offset=916
.Linfo_string126:
	.asciz	"s"                             @ string offset=918
	.ident	"clang version 22.1.8"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
	.section	.debug_line,"",%progbits
.Lline_table_start0:
