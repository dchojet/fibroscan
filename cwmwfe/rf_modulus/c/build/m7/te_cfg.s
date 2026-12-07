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
	.file	"te_cfg.c"
	.file	1 "D:\\1\\work\\dev\\fibroscan\\cwmwfe\\rf_modulus\\c\\core" "te_cfg.c"
	.file	2 "D:\\1\\work\\dev\\fibroscan\\cwmwfe\\rf_modulus\\c\\core" "te_core.h"
	.file	3 "D:\\1\\work\\dev\\fibroscan\\cwmwfe\\.venv\\Lib\\site-packages\\ziglang\\lib\\libc\\include\\arm-linux-musl/bits" "alltypes.h"
	.section	.text.te_cfg_default,"ax",%progbits
	.globl	te_cfg_default                  @ -- Begin function te_cfg_default
	.p2align	3
	.type	te_cfg_default,%function
	.code	16
	.thumb_func
te_cfg_default:                         @ @te_cfg_default
.Lfunc_begin0:
	.loc	1 5 0                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:5:0
	.fnstart
	.cfi_sections .debug_frame
	.cfi_startproc
@ %bb.0:
	@DEBUG_VALUE: te_cfg_default:c <- $r0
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
	mov	r4, r0
.Ltmp0:
	@DEBUG_VALUE: te_cfg_default:c <- $r4
	.loc	1 6 5 prologue_end              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:6:5
	adds	r0, #48
	movs	r1, #0
	movs	r2, #144
	movs	r5, #0
	bl	memset
.Ltmp1:
	.loc	1 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	movw	r0, #41943
	movw	r1, #28836
	vmov.f64	d0, #2.000000e+01
	movt	r0, #16376
	movt	r1, #2621
	.loc	1 11 14 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:11:14
	str	r5, [r4, #32]
	.loc	1 9 13                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:9:13
	strd	r1, r0, [r4, #16]
	movs	r0, #20
	.loc	1 12 14                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:12:14
	str	r0, [r4, #40]
	movs	r0, #31
	.loc	1 14 17                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:14:17
	str	r0, [r4, #48]
	movw	r0, #32768
	movs	r1, #4
	movt	r0, #16465
	.loc	1 13 12                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:13:12
	str	r1, [r4, #44]
	.loc	1 18 37                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:18:37
	strd	r5, r0, [r4, #88]
	movw	r0, #16384
	movw	r1, #39321
	movt	r0, #16464
	movt	r1, #16313
	.loc	1 19 37                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:19:37
	strd	r5, r0, [r4, #112]
	movw	r0, #32768
	.loc	1 11 14                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:11:14
	str	r5, [r4, #36]
	vmov.f64	d1, #3.500000e+00
	movt	r0, #16470
	.loc	1 7 15                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:7:15
	vstmia	r4, {d0, d1}
	vmov.f64	d1, #2.000000e+00
	.loc	1 22 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:22:13
	str.w	r5, [r4, #132]
	.loc	1 20 18                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:20:18
	strd	r5, r0, [r4, #120]
	.loc	1 18 17                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:18:17
	vstr	d0, [r4, #80]
	vmov.f64	d0, #5.000000e-01
	movw	r0, #39322
	vmov.f64	d2, #1.000000e+00
	movt	r0, #39321
	vmov.f64	d3, #2.500000e+00
	.loc	1 23 12                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:23:12
	strd	r0, r1, [r4, #136]
	.loc	1 10 16                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:10:16
	vstr	d1, [r4, #24]
	movs	r0, #6
	.loc	1 24 10                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:24:10
	str.w	r0, [r4, #144]
	.loc	1 15 20                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:15:20
	vstr	d1, [r4, #56]
	vmov.f64	d1, #2.500000e+01
	movw	r0, #16384
	movt	r0, #16527
	.loc	1 18 57                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:18:57
	vstr	d0, [r4, #96]
	vmov.f64	d0, #1.500000e+00
	.loc	1 25 12                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:25:12
	strd	r5, r0, [r4, #152]
	.loc	1 16 23                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:16:23
	vstr	d2, [r4, #64]
	movs	r0, #5
	.loc	1 26 18                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:26:18
	str.w	r0, [r4, #160]
	.loc	1 17 23                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:17:23
	vstr	d3, [r4, #72]
	movs	r0, #2
	.loc	1 27 15                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:27:15
	str.w	r0, [r4, #164]
	.loc	1 19 17                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:19:17
	vstr	d1, [r4, #104]
	.loc	1 28 15                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:28:15
	str.w	r0, [r4, #168]
	.loc	1 29 18                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:29:18
	vstr	d0, [r4, #176]
	.loc	1 31 1 epilogue_begin           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:31:1
	pop	{r4, r5, r7, pc}
.Ltmp2:
.Lfunc_end0:
	.size	te_cfg_default, .Lfunc_end0-te_cfg_default
	.cfi_endproc
	.fnend
                                        @ -- End function
	.section	.text.te_out_grid,"ax",%progbits
	.globl	te_out_grid                     @ -- Begin function te_out_grid
	.p2align	3
	.type	te_out_grid,%function
	.code	16
	.thumb_func
te_out_grid:                            @ @te_out_grid
.Lfunc_begin1:
	.fnstart
	.cfi_startproc
@ %bb.0:
	@DEBUG_VALUE: te_out_grid:cfg <- $r0
	@DEBUG_VALUE: te_out_grid:z <- $r1
	.loc	1 36 54 prologue_end            @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:36:54
	vldr	d0, [r0, #96]
.Ltmp3:
	@DEBUG_VALUE: te_out_grid:s <- $d0
	@DEBUG_VALUE: te_out_grid:len <- undef
	.loc	1 0 54 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:54
	mov	r2, r0
.Ltmp4:
	@DEBUG_VALUE: te_out_grid:cfg <- $r2
	@DEBUG_VALUE: te_out_grid:a <- undef
	@DEBUG_VALUE: te_out_grid:b <- undef
	movs	r0, #0
.Ltmp5:
	.loc	1 39 20 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:39:20
	vcmp.f64	d0, #0
	vmrs	APSR_nzcv, fpscr
	ble.w	.LBB1_13
.Ltmp6:
@ %bb.1:
	@DEBUG_VALUE: te_out_grid:cfg <- $r2
	@DEBUG_VALUE: te_out_grid:s <- $d0
	@DEBUG_VALUE: te_out_grid:z <- $r1
	@DEBUG_VALUE: te_out_grid:a <- undef
	@DEBUG_VALUE: te_out_grid:b <- undef
	.loc	1 0 20 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:20
	vldr	d1, [r2, #88]
.Ltmp7:
	@DEBUG_VALUE: te_out_grid:b <- $d1
	vmov.f64	d3, #1.000000e+00
	vldr	d2, .LCPI1_0
	vadd.f64	d2, d1, d2
	vldr	d1, [r2, #80]
.Ltmp8:
	@DEBUG_VALUE: te_out_grid:a <- $d1
	vsub.f64	d2, d2, d1
	vdiv.f64	d2, d2, d0
	vrintp.f64	d2, d2
.Ltmp9:
	@DEBUG_VALUE: te_out_grid:len <- $d2
	.loc	1 39 20 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:39:20
	vcmp.f64	d2, d3
	vmrs	APSR_nzcv, fpscr
	blt.w	.LBB1_13
.Ltmp10:
@ %bb.2:
	@DEBUG_VALUE: te_out_grid:len <- $d2
	@DEBUG_VALUE: te_out_grid:a <- $d1
	@DEBUG_VALUE: te_out_grid:cfg <- $r2
	@DEBUG_VALUE: te_out_grid:s <- $d0
	@DEBUG_VALUE: te_out_grid:z <- $r1
	.loc	1 0 20 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:20
	vldr	d3, .LCPI1_1
	.loc	1 39 20 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:39:20
	vcmp.f64	d2, d3
	vmrs	APSR_nzcv, fpscr
	bgt.w	.LBB1_13
.Ltmp11:
@ %bb.3:
	@DEBUG_VALUE: te_out_grid:len <- $d2
	@DEBUG_VALUE: te_out_grid:a <- $d1
	@DEBUG_VALUE: te_out_grid:cfg <- $r2
	@DEBUG_VALUE: te_out_grid:s <- $d0
	@DEBUG_VALUE: te_out_grid:z <- $r1
	.loc	1 40 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:40:9
	vcvt.s32.f64	s4, d2
.Ltmp12:
	.loc	1 41 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:9
	cmp	r1, #0
.Ltmp13:
	.loc	1 40 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:40:9
	vmov	r0, s4
.Ltmp14:
	@DEBUG_VALUE: te_out_grid:n <- $r0
	@DEBUG_VALUE: te_out_grid:i <- 0
	.loc	1 41 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:9
	beq.w	.LBB1_13
.Ltmp15:
@ %bb.4:
	@DEBUG_VALUE: te_out_grid:i <- 0
	@DEBUG_VALUE: te_out_grid:n <- $r0
	@DEBUG_VALUE: te_out_grid:a <- $d1
	@DEBUG_VALUE: te_out_grid:cfg <- $r2
	@DEBUG_VALUE: te_out_grid:s <- $d0
	@DEBUG_VALUE: te_out_grid:z <- $r1
	.loc	1 41 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:9
	cmp	r0, #1
	blt.w	.LBB1_13
.Ltmp16:
@ %bb.5:
	@DEBUG_VALUE: te_out_grid:i <- 0
	@DEBUG_VALUE: te_out_grid:n <- $r0
	@DEBUG_VALUE: te_out_grid:a <- $d1
	@DEBUG_VALUE: te_out_grid:cfg <- $r2
	@DEBUG_VALUE: te_out_grid:s <- $d0
	@DEBUG_VALUE: te_out_grid:z <- $r1
	.loc	1 41 12 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:12
	cmp	r0, #4
	and	r12, r0, #3
	bhs	.LBB1_7
.Ltmp17:
@ %bb.6:
	@DEBUG_VALUE: te_out_grid:i <- 0
	@DEBUG_VALUE: te_out_grid:n <- $r0
	@DEBUG_VALUE: te_out_grid:a <- $d1
	@DEBUG_VALUE: te_out_grid:cfg <- $r2
	@DEBUG_VALUE: te_out_grid:s <- $d0
	@DEBUG_VALUE: te_out_grid:z <- $r1
	.loc	1 0 12                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:12
	movs	r3, #0
	.loc	1 41 12                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:12
	b	.LBB1_10
.Ltmp18:
.LBB1_7:
	@DEBUG_VALUE: te_out_grid:i <- 0
	@DEBUG_VALUE: te_out_grid:n <- $r0
	@DEBUG_VALUE: te_out_grid:a <- $d1
	@DEBUG_VALUE: te_out_grid:cfg <- $r2
	@DEBUG_VALUE: te_out_grid:s <- $d0
	@DEBUG_VALUE: te_out_grid:z <- $r1
	.loc	1 0 12                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:12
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
	movw	r2, #65532
.Ltmp19:
	movs	r3, #0
	vmov.f64	d3, #4.000000e+00
	movt	r2, #32767
	.loc	1 41 12                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:12
	and.w	lr, r0, r2
	sub.w	r2, r1, #32
	vldr	d2, .LCPI1_2
	vldr	d4, .LCPI1_3
.Ltmp20:
	.loc	1 0 12                          @ :0:12
.Ltmp21:
	.p2align	3
.LBB1_8:                                @ =>This Inner Loop Header: Depth=1
	@DEBUG_VALUE: te_out_grid:n <- $r0
	@DEBUG_VALUE: te_out_grid:a <- $d1
	@DEBUG_VALUE: te_out_grid:s <- $d0
	@DEBUG_VALUE: te_out_grid:z <- $r1
	@DEBUG_VALUE: te_out_grid:i <- $r3
	.loc	1 41 53 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:53
	adds	r4, r3, #1
	vmov	s12, r4
	adds	r4, r3, #2
	.loc	1 41 51 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:51
	vmov.f64	d5, d1
	vmov.f64	d7, d1
	.loc	1 41 53                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:53
	vcvt.f64.u32	d6, s12
	.loc	1 41 51                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:51
	vfma.f64	d5, d2, d0
	vfma.f64	d7, d6, d0
	.loc	1 41 68                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:68
	vmul.f64	d5, d5, d4
	vmul.f64	d6, d7, d4
	.loc	1 41 51                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:51
	vmov.f64	d7, d1
	.loc	1 41 43                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:43
	vrintx.f64	d5, d5
	.loc	1 41 32                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:32
	vadd.f64	d2, d2, d3
	.loc	1 41 76 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:76
	vdiv.f64	d5, d5, d4
	.loc	1 41 41 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:41
	vstr	d5, [r2, #32]
.Ltmp22:
	@DEBUG_VALUE: te_out_grid:i <- [DW_OP_constu 1, DW_OP_or, DW_OP_stack_value] $r3
	.loc	1 41 43                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:43
	vrintx.f64	d5, d6
	.loc	1 41 53                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:53
	vmov	s12, r4
	adds	r4, r3, #3
	.loc	1 41 32 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:32
	adds	r3, #4
.Ltmp23:
	@DEBUG_VALUE: te_out_grid:i <- $r3
	.loc	1 41 76 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:76
	vdiv.f64	d5, d5, d4
.Ltmp24:
	.loc	1 41 12 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:12
	cmp	lr, r3
.Ltmp25:
	.loc	1 41 53 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:53
	vcvt.f64.u32	d6, s12
	.loc	1 41 41 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:41
	vstr	d5, [r2, #40]
.Ltmp26:
	@DEBUG_VALUE: te_out_grid:i <- [DW_OP_constu 2, DW_OP_or, DW_OP_stack_value] $r3
	.loc	1 41 51 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:51
	vfma.f64	d7, d6, d0
	.loc	1 41 53                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:53
	vmov	s12, r4
	.loc	1 41 41 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:41
	add.w	r4, r2, #32
	.loc	1 41 68 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:68
	vmul.f64	d5, d7, d4
	.loc	1 41 53                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:53
	vcvt.f64.u32	d6, s12
	.loc	1 41 51                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:51
	vmov.f64	d7, d1
	vfma.f64	d7, d6, d0
	.loc	1 41 43                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:43
	vrintx.f64	d5, d5
	.loc	1 41 68                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:68
	vmul.f64	d6, d7, d4
	.loc	1 41 76 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:76
	vdiv.f64	d5, d5, d4
	.loc	1 41 41 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:41
	vstr	d5, [r2, #48]
.Ltmp27:
	@DEBUG_VALUE: te_out_grid:i <- [DW_OP_constu 3, DW_OP_or, DW_OP_stack_value] $r3
	.loc	1 41 43                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:43
	vrintx.f64	d5, d6
	.loc	1 41 76 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:76
	vdiv.f64	d5, d5, d4
	.loc	1 41 41 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:41
	vstr	d5, [r2, #56]
	mov	r2, r4
.Ltmp28:
	.loc	1 41 12 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:12
	bne	.LBB1_8
.Ltmp29:
@ %bb.9:
	@DEBUG_VALUE: te_out_grid:i <- [DW_OP_constu 3, DW_OP_or, DW_OP_stack_value] $r3
	@DEBUG_VALUE: te_out_grid:n <- $r0
	@DEBUG_VALUE: te_out_grid:a <- $d1
	@DEBUG_VALUE: te_out_grid:s <- $d0
	@DEBUG_VALUE: te_out_grid:z <- $r1
	cmp.w	r12, #0
	.loc	1 41 12 epilogue_begin is_stmt 0 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:12
	pop.w	{r4, r6, r7, lr}
	beq	.LBB1_13
.Ltmp30:
.LBB1_10:
	@DEBUG_VALUE: te_out_grid:n <- $r0
	@DEBUG_VALUE: te_out_grid:a <- $d1
	@DEBUG_VALUE: te_out_grid:s <- $d0
	@DEBUG_VALUE: te_out_grid:z <- $r1
	@DEBUG_VALUE: te_out_grid:i <- $r3
	.loc	1 41 53 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:53
	vmov	s4, r3
	.loc	1 41 36 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:36
	add.w	r2, r1, r3, lsl #3
	.loc	1 41 51                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:51
	vmov.f64	d3, d1
.Ltmp31:
	.loc	1 41 12                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:12
	cmp.w	r12, #1
.Ltmp32:
	.loc	1 41 53                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:53
	vcvt.f64.u32	d2, s4
	.loc	1 41 51                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:51
	vfma.f64	d3, d2, d0
	vldr	d2, .LCPI1_3
	.loc	1 41 68                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:68
	vmul.f64	d3, d3, d2
	.loc	1 41 43                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:43
	vrintx.f64	d3, d3
	.loc	1 41 76 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:76
	vdiv.f64	d3, d3, d2
	.loc	1 41 41 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:41
	vstr	d3, [r2]
.Ltmp33:
	@DEBUG_VALUE: te_out_grid:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r3
	.loc	1 41 12 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:12
	beq	.LBB1_13
.Ltmp34:
@ %bb.11:
	@DEBUG_VALUE: te_out_grid:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r3
	@DEBUG_VALUE: te_out_grid:n <- $r0
	@DEBUG_VALUE: te_out_grid:a <- $d1
	@DEBUG_VALUE: te_out_grid:s <- $d0
	@DEBUG_VALUE: te_out_grid:z <- $r1
	.loc	1 41 32                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:32
	adds	r2, r3, #1
.Ltmp35:
	@DEBUG_VALUE: te_out_grid:i <- $r2
	.loc	1 41 12                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:12
	cmp.w	r12, #2
.Ltmp36:
	.loc	1 41 53 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:53
	vmov	s6, r2
	.loc	1 41 51                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:51
	vmov.f64	d4, d1
	.loc	1 41 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:36
	add.w	r2, r1, r2, lsl #3
.Ltmp37:
	.loc	1 41 53                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:53
	vcvt.f64.u32	d3, s6
	.loc	1 41 51                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:51
	vfma.f64	d4, d3, d0
	.loc	1 41 68                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:68
	vmul.f64	d3, d4, d2
	.loc	1 41 43                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:43
	vrintx.f64	d3, d3
	.loc	1 41 76 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:76
	vdiv.f64	d3, d3, d2
	.loc	1 41 41 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:41
	vstr	d3, [r2]
.Ltmp38:
	@DEBUG_VALUE: te_out_grid:i <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r3
	.loc	1 43 1 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:43:1
	it	eq
	bxeq	lr
.Ltmp39:
.LBB1_12:
	@DEBUG_VALUE: te_out_grid:i <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r3
	@DEBUG_VALUE: te_out_grid:n <- $r0
	@DEBUG_VALUE: te_out_grid:a <- $d1
	@DEBUG_VALUE: te_out_grid:s <- $d0
	@DEBUG_VALUE: te_out_grid:z <- $r1
	.loc	1 41 32                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:32
	adds	r2, r3, #2
.Ltmp40:
	@DEBUG_VALUE: te_out_grid:i <- $r2
	.loc	1 41 53 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:53
	vmov	s6, r2
	.loc	1 41 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:36
	add.w	r1, r1, r2, lsl #3
.Ltmp41:
	@DEBUG_VALUE: te_out_grid:z <- [DW_OP_LLVM_entry_value 1] $r1
	.loc	1 41 53                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:53
	vcvt.f64.u32	d3, s6
	.loc	1 41 51                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:51
	vfma.f64	d1, d3, d0
.Ltmp42:
	.loc	1 41 68                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:68
	vmul.f64	d0, d1, d2
.Ltmp43:
	.loc	1 41 43                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:43
	vrintx.f64	d0, d0
	.loc	1 41 76 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:76
	vdiv.f64	d0, d0, d2
	.loc	1 41 41 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:41:41
	vstr	d0, [r1]
.Ltmp44:
	@DEBUG_VALUE: te_out_grid:i <- [DW_OP_plus_uconst 3, DW_OP_stack_value] undef
.LBB1_13:
	.loc	1 43 1 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:43:1
	bx	lr
.Ltmp45:
	.loc	1 0 1 is_stmt 0                 @ :0:1
.Ltmp46:
	.p2align	3
@ %bb.14:
.LCPI1_0:
	.long	3894859413                      @ double 1.0000000000000001E-9
	.long	1041313291
.LCPI1_1:
	.long	0                               @ double 1.0E+5
	.long	1090021888
.LCPI1_2:
	.long	0                               @ double 0
	.long	0
.LCPI1_3:
	.long	536870912                       @ double 1.0E+10
	.long	1107468383
.Lfunc_end1:
	.size	te_out_grid, .Lfunc_end1-te_out_grid
	.cfi_endproc
	.fnend
                                        @ -- End function
	.section	.text.te_bank_dims,"ax",%progbits
	.globl	te_bank_dims                    @ -- Begin function te_bank_dims
	.p2align	3
	.type	te_bank_dims,%function
	.code	16
	.thumb_func
te_bank_dims:                           @ @te_bank_dims
.Lfunc_begin2:
	.loc	1 64 0 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:64:0
	.fnstart
	.cfi_startproc
@ %bb.0:
	@DEBUG_VALUE: te_bank_dims:cfg <- $r0
	@DEBUG_VALUE: te_bank_dims:bank <- $r1
	@DEBUG_VALUE: te_bank_dims:nl <- $r2
	@DEBUG_VALUE: te_bank_dims:t <- $r3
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
	.save	{r8, r9, r10}
	push.w	{r8, r9, r10}
	.cfi_offset r10, -24
	.cfi_offset r9, -28
	.cfi_offset r8, -32
	.vsave	{d8, d9}
	vpush	{d8, d9}
	.cfi_offset d9, -40
	.cfi_offset d8, -48
.Ltmp47:
	@DEBUG_VALUE: te_bank_dims:bd <- [DW_OP_plus_uconst 8] [$r7+0]
	mov	r6, r1
.Ltmp48:
	@DEBUG_VALUE: te_bank_dims:bank <- $r6
	@DEBUG_VALUE: te_bank_dims:bank <- $r6
	mov	r9, r0
.Ltmp49:
	@DEBUG_VALUE: te_bank_dims:cfg <- $r9
	@DEBUG_VALUE: te_bank_dims:cfg <- $r9
	ldr.w	r10, [r7, #8]
.Ltmp50:
	.loc	1 66 19 prologue_end            @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:66:19
	cbz	r3, .LBB2_2
.Ltmp51:
@ %bb.1:
	@DEBUG_VALUE: te_bank_dims:cfg <- $r9
	@DEBUG_VALUE: te_bank_dims:bank <- $r6
	@DEBUG_VALUE: te_bank_dims:bd <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_bank_dims:t <- $r3
	@DEBUG_VALUE: te_bank_dims:nl <- $r2
	.loc	1 66 23 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:66:23
	add.w	r0, r3, r2, lsl #3
	vldr	d8, [r0, #-8]
	.loc	1 66 19                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:66:19
	b	.LBB2_3
.Ltmp52:
.LBB2_2:
	@DEBUG_VALUE: te_bank_dims:cfg <- $r9
	@DEBUG_VALUE: te_bank_dims:bank <- $r6
	@DEBUG_VALUE: te_bank_dims:bd <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_bank_dims:t <- $r3
	@DEBUG_VALUE: te_bank_dims:nl <- $r2
	.loc	1 66 48                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:66:48
	subs	r0, r2, #1
	.loc	1 66 55                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:66:55
	vldr	s2, [r9, #40]
	.loc	1 66 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:66:36
	vmov	s0, r0
	.loc	1 66 55                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:66:55
	vcvt.f64.s32	d1, s2
	.loc	1 66 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:66:36
	vcvt.f64.s32	d0, s0
	.loc	1 66 53                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:66:53
	vsub.f64	d0, d0, d1
	.loc	1 66 82                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:66:82
	vldr	d1, [r9, #24]
	.loc	1 66 75                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:66:75
	vdiv.f64	d8, d0, d1
.Ltmp53:
.LBB2_3:
	@DEBUG_VALUE: te_bank_dims:cfg <- $r9
	@DEBUG_VALUE: te_bank_dims:bank <- $r6
	@DEBUG_VALUE: te_bank_dims:bd <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_bank_dims:t <- $r3
	@DEBUG_VALUE: te_bank_dims:nl <- $r2
	@DEBUG_VALUE: te_bank_dims:tend <- $d8
	.loc	1 67 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:67:5
	movs	r1, #0
	movs	r2, #96
.Ltmp54:
	@DEBUG_VALUE: te_bank_dims:nl <- [DW_OP_LLVM_entry_value 1] $r2
	mov	r0, r10
	mov.w	r8, #0
	bl	memset
.Ltmp55:
	@DEBUG_VALUE: te_bank_dims:t <- [DW_OP_LLVM_entry_value 1] $r3
	@DEBUG_VALUE: bank_lists:bank <- $r6
	@DEBUG_VALUE: bank_lists:bd <- $r10
	.loc	1 50 14                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:50:14 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:68:5 ]
	cmp	r6, #2
	.loc	1 0 0 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:68:5 ]
	add.w	lr, r10, #16
.Ltmp56:
	@DEBUG_VALUE: bank_lists:i <- 0
	add.w	r12, r10, #24
.Ltmp57:
	@DEBUG_VALUE: bank_lists:i <- undef
	.loc	1 50 14                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:50:14 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:68:5 ]
	beq	.LBB2_6
.Ltmp58:
@ %bb.4:
	@DEBUG_VALUE: bank_lists:bd <- $r10
	@DEBUG_VALUE: bank_lists:bank <- $r6
	@DEBUG_VALUE: te_bank_dims:t <- [DW_OP_LLVM_entry_value 1] $r3
	@DEBUG_VALUE: te_bank_dims:nl <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_bank_dims:tend <- $d8
	@DEBUG_VALUE: te_bank_dims:cfg <- $r9
	@DEBUG_VALUE: te_bank_dims:bank <- $r6
	@DEBUG_VALUE: te_bank_dims:bd <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 50 14 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:50:14 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:68:5 ]
	cmp	r6, #1
	bne	.LBB2_7
.Ltmp59:
@ %bb.5:
	@DEBUG_VALUE: bank_lists:bd <- $r10
	@DEBUG_VALUE: bank_lists:bank <- $r6
	@DEBUG_VALUE: te_bank_dims:t <- [DW_OP_LLVM_entry_value 1] $r3
	@DEBUG_VALUE: te_bank_dims:nl <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_bank_dims:tend <- $d8
	@DEBUG_VALUE: te_bank_dims:cfg <- $r9
	@DEBUG_VALUE: te_bank_dims:bank <- $r6
	@DEBUG_VALUE: te_bank_dims:bd <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 14 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:14
	movs	r3, #0
	movs	r1, #0
	movs	r2, #2
	movt	r3, #16412
.Ltmp60:
	.loc	1 51 17 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:51:17 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:68:5 ]
	strd	r2, r2, [r10, #16]
	movs	r2, #0
.Ltmp61:
	@DEBUG_VALUE: bank_lists:i <- 0
	.loc	1 0 17 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:17
	movt	r1, #16408
.Ltmp62:
	.loc	1 52 45 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:52:45 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:68:5 ]
	strd	r2, r3, [r12]
	movs	r3, #0
	.loc	1 52 64                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:52:64 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:68:5 ]
	strd	r2, r1, [r10, #56]
	movs	r1, #0
	movt	r3, #16424
	.loc	1 52 45                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:52:45 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:68:5 ]
	strd	r2, r3, [r12, #8]
	movt	r1, #16420
	.loc	1 52 64                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:52:64 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:68:5 ]
	strd	r2, r1, [r10, #64]
.Ltmp63:
	.loc	1 61 1                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:61:1 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:68:5 ]
	b	.LBB2_8
.Ltmp64:
.LBB2_6:
	@DEBUG_VALUE: bank_lists:bd <- $r10
	@DEBUG_VALUE: bank_lists:bank <- $r6
	@DEBUG_VALUE: te_bank_dims:t <- [DW_OP_LLVM_entry_value 1] $r3
	@DEBUG_VALUE: te_bank_dims:nl <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_bank_dims:tend <- $d8
	@DEBUG_VALUE: te_bank_dims:cfg <- $r9
	@DEBUG_VALUE: te_bank_dims:bank <- $r6
	@DEBUG_VALUE: te_bank_dims:bd <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 1 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:1
	movs	r2, #3
	movs	r3, #2
.Ltmp65:
	@DEBUG_VALUE: bank_lists:i <- 0
	.loc	1 54 17 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:54:17 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:68:5 ]
	strd	r2, r3, [r10, #16]
.Ltmp66:
	.loc	1 55 43                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:55:43 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:68:5 ]
	movw	r2, :lower16:bank_lists.fz
	movt	r2, :upper16:bank_lists.fz
	ldm.w	r2, {r0, r1, r3, r4, r5, r6}
.Ltmp67:
	@DEBUG_VALUE: te_bank_dims:bank <- [DW_OP_LLVM_entry_value 1] $r1
	stm.w	r12, {r0, r1, r3, r4, r5, r6}
	movs	r0, #0
	movt	r0, #16408
.Ltmp68:
	.loc	1 56 43                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:56:43 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:68:5 ]
	strd	r8, r0, [r10, #56]
	movs	r0, #0
	movt	r0, #16420
	strd	r8, r0, [r10, #64]
.Ltmp69:
	.loc	1 61 1                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:61:1 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:68:5 ]
	b	.LBB2_8
.Ltmp70:
.LBB2_7:
	@DEBUG_VALUE: bank_lists:bd <- $r10
	@DEBUG_VALUE: bank_lists:bank <- $r6
	@DEBUG_VALUE: te_bank_dims:t <- [DW_OP_LLVM_entry_value 1] $r3
	@DEBUG_VALUE: te_bank_dims:nl <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_bank_dims:tend <- $d8
	@DEBUG_VALUE: te_bank_dims:cfg <- $r9
	@DEBUG_VALUE: te_bank_dims:bank <- $r6
	@DEBUG_VALUE: te_bank_dims:bd <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 59 45                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:59:45 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:68:5 ]
	movw	r1, :lower16:bank_lists.fz
	movs	r0, #3
	movt	r1, :upper16:bank_lists.fz
	add.w	r8, r10, #56
.Ltmp71:
	@DEBUG_VALUE: bank_lists:i <- 0
	.loc	1 58 17                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:58:17 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:68:5 ]
	strd	r0, r0, [r10, #16]
.Ltmp72:
	.loc	1 59 45                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:59:45 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:68:5 ]
	ldm.w	r1, {r0, r2, r3, r4, r5, r6}
.Ltmp73:
	@DEBUG_VALUE: te_bank_dims:bank <- [DW_OP_LLVM_entry_value 1] $r1
	stm.w	r12, {r0, r2, r3, r4, r5, r6}
	.loc	1 59 64                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:59:64 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:68:5 ]
	movw	r0, :lower16:bank_lists.ft
	movt	r0, :upper16:bank_lists.ft
	ldm.w	r0, {r1, r2, r3, r4, r5, r6}
	stm.w	r8, {r1, r2, r3, r4, r5, r6}
.Ltmp74:
.LBB2_8:
	@DEBUG_VALUE: te_bank_dims:t <- [DW_OP_LLVM_entry_value 1] $r3
	@DEBUG_VALUE: te_bank_dims:nl <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_bank_dims:tend <- $d8
	@DEBUG_VALUE: te_bank_dims:cfg <- $r9
	@DEBUG_VALUE: te_bank_dims:bd <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 69 23                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:69:23
	vldr	d0, [r9, #120]
	movs	r0, #0
	movs	r1, #0
	.loc	1 69 18 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:69:18
	vcmp.f64	d8, d0
	movs	r6, #0
	vmrs	APSR_nzcv, fpscr
	vldr	d1, .LCPI2_0
	vselgt.f64	d0, d0, d8
	vmov.f64	d8, #1.000000e+00
.Ltmp75:
	.loc	1 69 16                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:69:16
	vstr	d0, [r10, #88]
.Ltmp76:
	@DEBUG_VALUE: te_out_grid:cfg <- $r9
	@DEBUG_VALUE: te_out_grid:z <- 0
	@DEBUG_VALUE: te_out_grid:a <- undef
	@DEBUG_VALUE: te_out_grid:b <- undef
	@DEBUG_VALUE: te_out_grid:s <- undef
	.loc	1 36 35 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:36:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:70:14 ]
	vldr	d0, [r9, #88]
.Ltmp77:
	@DEBUG_VALUE: te_out_grid:b <- $d0
	.loc	1 37 26 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:37:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:70:14 ]
	vadd.f64	d0, d0, d1
.Ltmp78:
	.loc	1 36 16 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:36:16 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:70:14 ]
	vldr	d1, [r9, #80]
.Ltmp79:
	@DEBUG_VALUE: te_out_grid:a <- $d1
	.loc	1 37 33 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:37:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:70:14 ]
	vsub.f64	d0, d0, d1
	.loc	1 36 54 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:36:54 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:70:14 ]
	vldr	d1, [r9, #96]
.Ltmp80:
	@DEBUG_VALUE: te_out_grid:s <- $d1
	.loc	1 37 38                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:37:38 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:70:14 ]
	vdiv.f64	d0, d0, d1
	vldr	d3, .LCPI2_1
	.loc	1 37 18 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:37:18 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:70:14 ]
	vrintp.f64	d2, d0
.Ltmp81:
	@DEBUG_VALUE: te_out_grid:len <- $d2
	.loc	1 0 18                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:18
	vcvtp.s32.f64	s0, d0
	vcmp.f64	d2, d8
	vmrs	APSR_nzcv, fpscr
	it	lt
	movlt	r0, #1
	vcmp.f64	d2, d3
	vmrs	APSR_nzcv, fpscr
	it	gt
	movgt	r1, #1
.Ltmp82:
	.loc	1 39 20 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:39:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:70:14 ]
	vcmp.f64	d1, #0
	orrs	r0, r1
	vmov	r1, s0
	lsls	r0, r0, #31
	it	ne
	movne	r1, #0
	vmrs	APSR_nzcv, fpscr
	it	le
	movle	r1, #0
.Ltmp83:
	.loc	1 70 12                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:70:12
	str.w	r1, [r10]
.Ltmp84:
	@DEBUG_VALUE: te_bank_dims:i <- 0
	.loc	1 0 12 is_stmt 0                @ :0:12
.Ltmp85:
	.p2align	3
.LBB2_9:                                @ =>This Inner Loop Header: Depth=1
	@DEBUG_VALUE: te_bank_dims:t <- [DW_OP_LLVM_entry_value 1] $r3
	@DEBUG_VALUE: te_bank_dims:nl <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_bank_dims:cfg <- $r9
	@DEBUG_VALUE: te_bank_dims:bd <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_bank_dims:i <- $r6
	.loc	1 71 45 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:71:45
	vmov.f64	d3, d8
	movs	r0, #0
	.loc	1 71 94 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:71:94
	add.w	r4, lr, #8
	.loc	1 71 64                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:71:64
	vldr	d0, [r9, #104]
	.loc	1 71 79                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:71:79
	vldr	d1, [r9, #112]
	.loc	1 71 94                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:71:94
	vldr	d2, [lr, #8]
	.loc	1 71 45                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:71:45
	bl	te_support_centers
.Ltmp86:
	.loc	1 71 25 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:71:25
	ldr.w	r1, [r10, #16]
	.loc	1 71 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:71:31
	adds	r6, #1
.Ltmp87:
	@DEBUG_VALUE: te_bank_dims:i <- $r6
	.loc	1 71 42                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:71:42
	ldr.w	r2, [r10, #4]
.Ltmp88:
	.loc	1 71 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:71:5
	cmp	r6, r1
.Ltmp89:
	.loc	1 71 42                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:71:42
	add.w	r1, r2, r0
	mov	lr, r4
	str.w	r1, [r10, #4]
.Ltmp90:
	.loc	1 71 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:71:5
	blt	.LBB2_9
.Ltmp91:
@ %bb.10:
	@DEBUG_VALUE: te_bank_dims:i <- $r6
	@DEBUG_VALUE: te_bank_dims:t <- [DW_OP_LLVM_entry_value 1] $r3
	@DEBUG_VALUE: te_bank_dims:nl <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_bank_dims:cfg <- $r9
	@DEBUG_VALUE: te_bank_dims:bd <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 72 25                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:72:25
	ldr.w	r0, [r10, #20]
.Ltmp92:
	@DEBUG_VALUE: te_bank_dims:i <- 0
	.loc	1 72 5 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:72:5
	cmp	r0, #0
	ble	.LBB2_14
.Ltmp93:
@ %bb.11:
	@DEBUG_VALUE: te_bank_dims:i <- 0
	@DEBUG_VALUE: te_bank_dims:t <- [DW_OP_LLVM_entry_value 1] $r3
	@DEBUG_VALUE: te_bank_dims:nl <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_bank_dims:cfg <- $r9
	@DEBUG_VALUE: te_bank_dims:bd <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	vmov.f64	d8, #1.000000e+00
	.loc	1 72 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:72:5
	add.w	r1, r10, #48
	movs	r5, #0
	vldr	d9, .LCPI2_2
.Ltmp94:
	.loc	1 0 5 is_stmt 0                 @ :0:5
.Ltmp95:
	.p2align	3
.LBB2_12:                               @ =>This Inner Loop Header: Depth=1
	@DEBUG_VALUE: te_bank_dims:t <- [DW_OP_LLVM_entry_value 1] $r3
	@DEBUG_VALUE: te_bank_dims:nl <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_bank_dims:cfg <- $r9
	@DEBUG_VALUE: te_bank_dims:bd <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_bank_dims:i <- $r5
	.loc	1 72 45 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:72:45
	vmov.f64	d0, d9
	movs	r0, #0
	vmov.f64	d3, d8
	.loc	1 72 81 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:72:81
	add.w	r4, r1, #8
	.loc	1 72 73                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:72:73
	vldr	d1, [r10, #88]
	.loc	1 72 81                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:72:81
	vldr	d2, [r1, #8]
	.loc	1 72 45                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:72:45
	bl	te_support_centers
.Ltmp96:
	.loc	1 72 25 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:72:25
	ldr.w	r1, [r10, #20]
	.loc	1 72 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:72:31
	adds	r5, #1
.Ltmp97:
	@DEBUG_VALUE: te_bank_dims:i <- $r5
	.loc	1 72 42                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:72:42
	ldr.w	r2, [r10, #8]
.Ltmp98:
	.loc	1 72 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:72:5
	cmp	r5, r1
.Ltmp99:
	.loc	1 72 42                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:72:42
	add	r0, r2
	mov	r1, r4
	str.w	r0, [r10, #8]
.Ltmp100:
	.loc	1 72 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:72:5
	blt	.LBB2_12
.Ltmp101:
@ %bb.13:
	@DEBUG_VALUE: te_bank_dims:i <- $r5
	@DEBUG_VALUE: te_bank_dims:t <- [DW_OP_LLVM_entry_value 1] $r3
	@DEBUG_VALUE: te_bank_dims:nl <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_bank_dims:cfg <- $r9
	@DEBUG_VALUE: te_bank_dims:bd <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 73 17 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:73:17
	ldr.w	r1, [r10, #4]
	b	.LBB2_15
.Ltmp102:
.LBB2_14:
	@DEBUG_VALUE: te_bank_dims:i <- 0
	@DEBUG_VALUE: te_bank_dims:t <- [DW_OP_LLVM_entry_value 1] $r3
	@DEBUG_VALUE: te_bank_dims:nl <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_bank_dims:cfg <- $r9
	@DEBUG_VALUE: te_bank_dims:bd <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 73 26                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:73:26
	ldr.w	r0, [r10, #8]
.Ltmp103:
.LBB2_15:
	@DEBUG_VALUE: te_bank_dims:t <- [DW_OP_LLVM_entry_value 1] $r3
	@DEBUG_VALUE: te_bank_dims:nl <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_bank_dims:cfg <- $r9
	@DEBUG_VALUE: te_bank_dims:bd <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 73 20 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:73:20
	muls	r0, r1, r0
	.loc	1 73 11 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:73:11
	str.w	r0, [r10, #12]
	.loc	1 74 5 epilogue_begin is_stmt 1 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:74:5
	vpop	{d8, d9}
	pop.w	{r8, r9, r10}
.Ltmp104:
	@DEBUG_VALUE: te_bank_dims:cfg <- [DW_OP_LLVM_entry_value 1] $r0
	pop	{r4, r5, r6, r7, pc}
.Ltmp105:
	.loc	1 0 5 is_stmt 0                 @ :0:5
.Ltmp106:
	.p2align	3
@ %bb.16:
.LCPI2_0:
	.long	3894859413                      @ double 1.0000000000000001E-9
	.long	1041313291
.LCPI2_1:
	.long	0                               @ double 1.0E+5
	.long	1090021888
.LCPI2_2:
	.long	0                               @ double 0
	.long	0
.Lfunc_end2:
	.size	te_bank_dims, .Lfunc_end2-te_bank_dims
	.cfi_endproc
	.file	4 "D:\\1\\work\\dev\\fibroscan\\cwmwfe\\rf_modulus\\c\\core" "te_internal.h"
	.fnend
                                        @ -- End function
	.section	.text.te_mem_required,"ax",%progbits
	.globl	te_mem_required                 @ -- Begin function te_mem_required
	.p2align	3
	.type	te_mem_required,%function
	.code	16
	.thumb_func
te_mem_required:                        @ @te_mem_required
.Lfunc_begin3:
	.loc	1 127 0 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:127:0
	.fnstart
	.cfi_startproc
@ %bb.0:
	@DEBUG_VALUE: te_mem_required:cfg <- $r0
	@DEBUG_VALUE: te_mem_required:ns <- $r1
	@DEBUG_VALUE: te_mem_required:nl <- $r2
	@DEBUG_VALUE: te_mem_required:rq <- $r3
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
	.pad	#652
	sub.w	sp, sp, #652
	mov	r5, r0
.Ltmp107:
	@DEBUG_VALUE: te_mem_required:cfg <- $r5
	@DEBUG_VALUE: te_mem_required:cfg <- $r5
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref] $sp
	mov.w	r0, #-1
.Ltmp108:
	@DEBUG_VALUE: cfg_check:g <- undef
	@DEBUG_VALUE: cfg_check:ns <- undef
	@DEBUG_VALUE: cfg_check:nl <- $r2
	.loc	1 79 12 prologue_end            @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:79:12 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	cmp.w	r2, #65536
	it	lt
	cmplt.w	r1, #65536
	bge	.LBB3_3
.Ltmp109:
@ %bb.1:
	@DEBUG_VALUE: cfg_check:nl <- $r2
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:cfg <- $r5
	@DEBUG_VALUE: te_mem_required:rq <- $r3
	@DEBUG_VALUE: te_mem_required:nl <- $r2
	@DEBUG_VALUE: te_mem_required:ns <- $r1
	.loc	1 79 12                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:79:12 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	cbz	r5, .LBB3_3
.Ltmp110:
@ %bb.2:
	@DEBUG_VALUE: cfg_check:nl <- $r2
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:cfg <- $r5
	@DEBUG_VALUE: te_mem_required:rq <- $r3
	@DEBUG_VALUE: te_mem_required:nl <- $r2
	@DEBUG_VALUE: te_mem_required:ns <- $r1
	.loc	1 79 12                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:79:12 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	cmp	r1, #16
	it	ge
	cmpge	r2, #3
	bge	.LBB3_4
.Ltmp111:
.LBB3_3:
	.loc	1 146 1 epilogue_begin          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:146:1
	add.w	sp, sp, #652
	pop.w	{r8, r9, r10, r11}
	pop	{r4, r5, r6, r7, pc}
.LBB3_4:
.Ltmp112:
	@DEBUG_VALUE: cfg_check:nl <- $r2
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:cfg <- $r5
	@DEBUG_VALUE: te_mem_required:rq <- $r3
	@DEBUG_VALUE: te_mem_required:nl <- $r2
	@DEBUG_VALUE: te_mem_required:ns <- $r1
	.loc	1 80 14                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:80:14 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	vldr	d0, [r5]
	.loc	1 80 26 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:80:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	vcmp.f64	d0, #0
	vmrs	APSR_nzcv, fpscr
	ble	.LBB3_3
.Ltmp113:
@ %bb.5:
	@DEBUG_VALUE: cfg_check:nl <- $r2
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:cfg <- $r5
	@DEBUG_VALUE: te_mem_required:rq <- $r3
	@DEBUG_VALUE: te_mem_required:nl <- $r2
	@DEBUG_VALUE: te_mem_required:ns <- $r1
	.loc	1 80 34 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:80:34 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	vldr	d0, [r5, #8]
	.loc	1 80 46 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:80:46 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	vcmp.f64	d0, #0
	vmrs	APSR_nzcv, fpscr
	ble	.LBB3_3
.Ltmp114:
@ %bb.6:
	@DEBUG_VALUE: cfg_check:nl <- $r2
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:cfg <- $r5
	@DEBUG_VALUE: te_mem_required:rq <- $r3
	@DEBUG_VALUE: te_mem_required:nl <- $r2
	@DEBUG_VALUE: te_mem_required:ns <- $r1
	.loc	1 80 54 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:80:54 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	vldr	d0, [r5, #16]
	.loc	1 80 64 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:80:64 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	vcmp.f64	d0, #0
	vmrs	APSR_nzcv, fpscr
	ble	.LBB3_3
.Ltmp115:
@ %bb.7:
	@DEBUG_VALUE: cfg_check:nl <- $r2
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:cfg <- $r5
	@DEBUG_VALUE: te_mem_required:rq <- $r3
	@DEBUG_VALUE: te_mem_required:nl <- $r2
	@DEBUG_VALUE: te_mem_required:ns <- $r1
	.loc	1 80 72 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:80:72 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	vldr	d0, [r5, #24]
	.loc	1 80 64 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:80:64 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	vcmp.f64	d0, #0
	vmrs	APSR_nzcv, fpscr
	ble	.LBB3_3
.Ltmp116:
@ %bb.8:
	@DEBUG_VALUE: cfg_check:nl <- $r2
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:cfg <- $r5
	@DEBUG_VALUE: te_mem_required:rq <- $r3
	@DEBUG_VALUE: te_mem_required:nl <- $r2
	@DEBUG_VALUE: te_mem_required:ns <- $r1
	.loc	1 81 12 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:81:12 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	ldr	r0, [r5, #44]
	.loc	1 81 20 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:81:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	cmp	r0, #1
	blt.w	.LBB3_38
.Ltmp117:
@ %bb.9:
	@DEBUG_VALUE: cfg_check:nl <- $r2
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:cfg <- $r5
	@DEBUG_VALUE: te_mem_required:rq <- $r3
	@DEBUG_VALUE: te_mem_required:nl <- $r2
	@DEBUG_VALUE: te_mem_required:ns <- $r1
	.loc	1 81 26 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:81:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	ldr	r6, [r5, #48]
	.loc	1 81 39 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:81:39 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	sub.w	r0, r6, #256
	cmn.w	r0, #255
	mov.w	r0, #-1
	blo	.LBB3_3
.Ltmp118:
@ %bb.10:
	@DEBUG_VALUE: cfg_check:nl <- $r2
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:cfg <- $r5
	@DEBUG_VALUE: te_mem_required:rq <- $r3
	@DEBUG_VALUE: te_mem_required:nl <- $r2
	@DEBUG_VALUE: te_mem_required:ns <- $r1
	.loc	1 0 39                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:39
	ands	r6, r6, #1
	.loc	1 81 39 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:81:39 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	beq	.LBB3_3
.Ltmp119:
@ %bb.11:
	@DEBUG_VALUE: cfg_check:nl <- $r2
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:cfg <- $r5
	@DEBUG_VALUE: te_mem_required:rq <- $r3
	@DEBUG_VALUE: te_mem_required:nl <- $r2
	@DEBUG_VALUE: te_mem_required:ns <- $r1
	.loc	1 82 14                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:82:14 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	vldr	d0, [r5, #56]
	.loc	1 82 31 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:82:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	vcmp.f64	d0, #0
	vmrs	APSR_nzcv, fpscr
	ble	.LBB3_3
.Ltmp120:
@ %bb.12:
	@DEBUG_VALUE: cfg_check:nl <- $r2
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:cfg <- $r5
	@DEBUG_VALUE: te_mem_required:rq <- $r3
	@DEBUG_VALUE: te_mem_required:nl <- $r2
	@DEBUG_VALUE: te_mem_required:ns <- $r1
	.loc	1 82 39 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:82:39 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	vldr	d0, [r5, #64]
	.loc	1 82 60 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:82:60 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	vcmp.f64	d0, #0
	vmrs	APSR_nzcv, fpscr
	blt	.LBB3_3
.Ltmp121:
@ %bb.13:
	@DEBUG_VALUE: cfg_check:nl <- $r2
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:cfg <- $r5
	@DEBUG_VALUE: te_mem_required:rq <- $r3
	@DEBUG_VALUE: te_mem_required:nl <- $r2
	@DEBUG_VALUE: te_mem_required:ns <- $r1
	.loc	1 82 68 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:82:68 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	vldr	d0, [r5, #72]
	.loc	1 82 60 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:82:60 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	vcmp.f64	d0, #0
	vmrs	APSR_nzcv, fpscr
	blt	.LBB3_3
.Ltmp122:
@ %bb.14:
	@DEBUG_VALUE: cfg_check:nl <- $r2
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:cfg <- $r5
	@DEBUG_VALUE: te_mem_required:rq <- $r3
	@DEBUG_VALUE: te_mem_required:nl <- $r2
	@DEBUG_VALUE: te_mem_required:ns <- $r1
	.loc	1 83 11 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:83:11 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	vldr	d0, [r5, #96]
	.loc	1 83 28 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:83:28 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	vcmp.f64	d0, #0
	vmrs	APSR_nzcv, fpscr
	ble	.LBB3_3
.Ltmp123:
@ %bb.15:
	@DEBUG_VALUE: cfg_check:nl <- $r2
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:cfg <- $r5
	@DEBUG_VALUE: te_mem_required:rq <- $r3
	@DEBUG_VALUE: te_mem_required:nl <- $r2
	@DEBUG_VALUE: te_mem_required:ns <- $r1
	.loc	1 83 47 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:83:47 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	vldr	d1, [r5, #104]
	.loc	1 83 33 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:83:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	vldr	d2, [r5, #112]
	.loc	1 83 60                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:83:60 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	vcmp.f64	d2, d1
	vmrs	APSR_nzcv, fpscr
	ble	.LBB3_3
.Ltmp124:
@ %bb.16:
	@DEBUG_VALUE: cfg_check:nl <- $r2
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:cfg <- $r5
	@DEBUG_VALUE: te_mem_required:rq <- $r3
	@DEBUG_VALUE: te_mem_required:nl <- $r2
	@DEBUG_VALUE: te_mem_required:ns <- $r1
	.loc	1 83 68 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:83:68 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	vldr	d1, [r5, #120]
	.loc	1 83 60 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:83:60 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	vcmp.f64	d1, #0
	vmrs	APSR_nzcv, fpscr
	ble	.LBB3_3
.Ltmp125:
@ %bb.17:
	@DEBUG_VALUE: cfg_check:nl <- $r2
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:cfg <- $r5
	@DEBUG_VALUE: te_mem_required:rq <- $r3
	@DEBUG_VALUE: te_mem_required:nl <- $r2
	@DEBUG_VALUE: te_mem_required:ns <- $r1
	.loc	1 84 12 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:84:12 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	ldr.w	r0, [r5, #128]
	.loc	1 84 33 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:84:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	cmp	r0, #2
	bhi.w	.LBB3_38
.Ltmp126:
@ %bb.18:
	@DEBUG_VALUE: cfg_check:nl <- $r2
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:cfg <- $r5
	@DEBUG_VALUE: te_mem_required:rq <- $r3
	@DEBUG_VALUE: te_mem_required:nl <- $r2
	@DEBUG_VALUE: te_mem_required:ns <- $r1
	.loc	1 85 12 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:85:12 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	ldr.w	r0, [r5, #132]
	.loc	1 85 32 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:85:32 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	cmp	r0, #1
	bhi.w	.LBB3_38
.Ltmp127:
@ %bb.19:
	@DEBUG_VALUE: cfg_check:nl <- $r2
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:cfg <- $r5
	@DEBUG_VALUE: te_mem_required:rq <- $r3
	@DEBUG_VALUE: te_mem_required:nl <- $r2
	@DEBUG_VALUE: te_mem_required:ns <- $r1
	.loc	1 86 12 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:86:12 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	ldr.w	r0, [r5, #144]
	mov	r4, r5
.Ltmp128:
	@DEBUG_VALUE: te_mem_required:cfg <- $r4
	.loc	1 86 18 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:86:18 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	cmp	r0, #3
	blt.w	.LBB3_38
.Ltmp129:
@ %bb.20:
	@DEBUG_VALUE: te_mem_required:cfg <- $r4
	@DEBUG_VALUE: cfg_check:nl <- $r2
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:rq <- $r3
	@DEBUG_VALUE: te_mem_required:nl <- $r2
	@DEBUG_VALUE: te_mem_required:ns <- $r1
	.loc	1 86 24 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:86:24 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	ldr.w	r0, [r4, #160]
	.loc	1 86 38 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:86:38 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	subs	r0, #11
	cmn.w	r0, #9
	blo.w	.LBB3_38
.Ltmp130:
@ %bb.21:
	@DEBUG_VALUE: te_mem_required:cfg <- $r4
	@DEBUG_VALUE: cfg_check:nl <- $r2
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:rq <- $r3
	@DEBUG_VALUE: te_mem_required:nl <- $r2
	@DEBUG_VALUE: te_mem_required:ns <- $r1
	.loc	1 86 72 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:86:72 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	ldr.w	r0, [r4, #164]
	.loc	1 86 83 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:86:83 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	cmp	r0, #0
	bmi.w	.LBB3_38
.Ltmp131:
@ %bb.22:
	@DEBUG_VALUE: te_mem_required:cfg <- $r4
	@DEBUG_VALUE: cfg_check:nl <- $r2
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:rq <- $r3
	@DEBUG_VALUE: te_mem_required:nl <- $r2
	@DEBUG_VALUE: te_mem_required:ns <- $r1
	.loc	1 86 89 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:86:89 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	ldr.w	r0, [r4, #168]
	.loc	1 86 83 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:86:83 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	cmp	r0, #0
	bmi.w	.LBB3_38
.Ltmp132:
@ %bb.23:
	@DEBUG_VALUE: te_mem_required:cfg <- $r4
	@DEBUG_VALUE: cfg_check:nl <- $r2
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:rq <- $r3
	@DEBUG_VALUE: te_mem_required:nl <- $r2
	@DEBUG_VALUE: te_mem_required:ns <- $r1
	.loc	1 87 14 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:87:14 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	vldr	d2, [r4, #136]
	mov.w	r0, #-1
	.loc	1 87 23 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:87:23 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	vcmp.f64	d2, #0
	vmrs	APSR_nzcv, fpscr
	blt.w	.LBB3_3
.Ltmp133:
@ %bb.24:
	@DEBUG_VALUE: te_mem_required:cfg <- $r4
	@DEBUG_VALUE: cfg_check:nl <- $r2
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:rq <- $r3
	@DEBUG_VALUE: te_mem_required:nl <- $r2
	@DEBUG_VALUE: te_mem_required:ns <- $r1
	.loc	1 0 23                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:23
	vmov.f64	d1, #1.000000e+00
	.loc	1 87 23 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:87:23 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	vcmp.f64	d2, d1
	vmrs	APSR_nzcv, fpscr
	bpl.w	.LBB3_3
.Ltmp134:
@ %bb.25:
	@DEBUG_VALUE: te_mem_required:cfg <- $r4
	@DEBUG_VALUE: cfg_check:nl <- $r2
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:rq <- $r3
	@DEBUG_VALUE: te_mem_required:nl <- $r2
	@DEBUG_VALUE: te_mem_required:ns <- $r1
	.loc	1 87 46                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:87:46 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	vldr	d2, [r4, #152]
	mov	r9, r2
.Ltmp135:
	@DEBUG_VALUE: te_mem_required:nl <- $r9
	.loc	1 87 55 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:87:55 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	vcmp.f64	d2, #0
	vmrs	APSR_nzcv, fpscr
	ble.w	.LBB3_3
.Ltmp136:
@ %bb.26:
	@DEBUG_VALUE: te_mem_required:nl <- $r9
	@DEBUG_VALUE: te_mem_required:cfg <- $r4
	@DEBUG_VALUE: cfg_check:nl <- $r2
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:rq <- $r3
	@DEBUG_VALUE: te_mem_required:ns <- $r1
	.loc	1 87 63 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:87:63 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	vldr	d2, [r4, #176]
	.loc	1 87 55 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:87:55 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	vcmp.f64	d2, #0
	vmrs	APSR_nzcv, fpscr
	blt.w	.LBB3_3
.Ltmp137:
@ %bb.27:
	@DEBUG_VALUE: te_mem_required:nl <- $r9
	@DEBUG_VALUE: te_mem_required:cfg <- $r4
	@DEBUG_VALUE: cfg_check:nl <- $r2
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:rq <- $r3
	@DEBUG_VALUE: te_mem_required:ns <- $r1
	@DEBUG_VALUE: te_out_grid:cfg <- $r4
	@DEBUG_VALUE: te_out_grid:z <- 0
	@DEBUG_VALUE: te_out_grid:a <- undef
	@DEBUG_VALUE: te_out_grid:b <- undef
	.loc	1 36 35 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:36:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:88:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ] ]
	vldr	d3, [r4, #88]
.Ltmp138:
	@DEBUG_VALUE: te_out_grid:b <- $d3
	.loc	1 0 35 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:35
	vldr	d2, .LCPI3_0
.Ltmp139:
	@DEBUG_VALUE: te_out_grid:s <- $d0
	.loc	1 37 26                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:37:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:88:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ] ]
	vadd.f64	d3, d3, d2
.Ltmp140:
	.loc	1 36 16 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:36:16 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:88:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ] ]
	vldr	d4, [r4, #80]
.Ltmp141:
	@DEBUG_VALUE: te_out_grid:a <- $d4
	.loc	1 37 33                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:37:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:88:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ] ]
	vsub.f64	d3, d3, d4
	.loc	1 37 38 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:37:38 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:88:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ] ]
	vdiv.f64	d3, d3, d0
	.loc	1 37 18                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:37:18 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:88:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ] ]
	vrintp.f64	d4, d3
.Ltmp142:
	@DEBUG_VALUE: te_out_grid:len <- $d4
	@DEBUG_VALUE: te_out_grid:n <- undef
	@DEBUG_VALUE: te_out_grid:i <- 0
	.loc	1 132 9 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:132:9
	vcmp.f64	d4, d1
	vmrs	APSR_nzcv, fpscr
.Ltmp143:
	@DEBUG_VALUE: te_mem_required:err <- undef
	blt.w	.LBB3_3
.Ltmp144:
@ %bb.28:
	@DEBUG_VALUE: te_mem_required:nl <- $r9
	@DEBUG_VALUE: te_mem_required:cfg <- $r4
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:rq <- $r3
	@DEBUG_VALUE: te_mem_required:ns <- $r1
	@DEBUG_VALUE: te_out_grid:n <- undef
	.loc	1 0 9 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:9
	vldr	d0, .LCPI3_1
	.loc	1 132 9 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:132:9
	vcmp.f64	d4, d0
	vmrs	APSR_nzcv, fpscr
	bgt.w	.LBB3_3
.Ltmp145:
@ %bb.29:
	@DEBUG_VALUE: te_mem_required:nl <- $r9
	@DEBUG_VALUE: te_mem_required:cfg <- $r4
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:rq <- $r3
	@DEBUG_VALUE: te_mem_required:ns <- $r1
	.loc	1 0 9 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:9
	vcvtp.s32.f64	s6, d3
	vmov	r2, s6
	@DEBUG_VALUE: te_out_grid:n <- $r2
	.loc	1 132 9 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:132:9
	cmp	r2, #2
	blt.w	.LBB3_3
.Ltmp146:
@ %bb.30:
	@DEBUG_VALUE: te_mem_required:nl <- $r9
	@DEBUG_VALUE: te_mem_required:cfg <- $r4
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:rq <- $r3
	@DEBUG_VALUE: te_mem_required:ns <- $r1
	.loc	1 0 9 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:9
	mov	r2, r3
	movs	r6, #0
	mov	r5, r1
	mov	r11, r3
.Ltmp147:
	@DEBUG_VALUE: te_mem_required:rq <- $r11
	.loc	1 133 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:133:5
	strd	r6, r6, [r2]
	strd	r6, r6, [r2, #8]
	strd	r6, r6, [r2, #16]
	strd	r6, r6, [r2, #24]
.Ltmp148:
	.loc	1 36 35                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:36:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:135:10 ]
	vldr	d3, [r4, #88]
.Ltmp149:
	@DEBUG_VALUE: te_out_grid:b <- $d3
	.loc	1 134 21 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:134:21
	ldr	r0, [r4, #44]
.Ltmp150:
	.loc	1 37 26                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:37:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:135:10 ]
	vadd.f64	d2, d3, d2
.Ltmp151:
	.loc	1 134 14                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:134:14
	add	r1, r0
.Ltmp152:
	@DEBUG_VALUE: te_mem_required:ns <- [DW_OP_LLVM_entry_value 1] $r1
	.loc	1 134 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:134:25
	subs	r1, #1
.Ltmp153:
	.loc	1 36 16 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:36:16 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:135:10 ]
	vldr	d3, [r4, #80]
.Ltmp154:
	@DEBUG_VALUE: te_out_grid:a <- $d3
	.loc	1 134 30                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:134:30
	sdiv	r0, r1, r0
.Ltmp155:
	@DEBUG_VALUE: te_out_grid:b <- undef
	@DEBUG_VALUE: te_out_grid:a <- undef
	@DEBUG_VALUE: te_out_grid:s <- undef
	@DEBUG_VALUE: te_mem_required:nd <- $r0
	.loc	1 37 33 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:37:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:135:10 ]
	vsub.f64	d2, d2, d3
	str	r0, [sp, #20]                   @ 4-byte Spill
.Ltmp156:
	@DEBUG_VALUE: te_mem_required:nd <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_mem_required:nd <- [DW_OP_plus_uconst 20] [$sp+0]
	.loc	1 0 33                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:33
	movs	r0, #0
	movs	r1, #0
	.loc	1 36 54 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:36:54 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:135:10 ]
	vldr	d3, [r4, #96]
.Ltmp157:
	@DEBUG_VALUE: te_out_grid:s <- $d3
	.loc	1 37 38                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:37:38 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:135:10 ]
	vdiv.f64	d2, d2, d3
	.loc	1 37 18 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:37:18 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:135:10 ]
	vrintp.f64	d4, d2
.Ltmp158:
	@DEBUG_VALUE: te_out_grid:len <- $d4
	.loc	1 0 18                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:18
	vcmp.f64	d4, d1
	vmrs	APSR_nzcv, fpscr
	vcmp.f64	d4, d0
	it	lt
	movlt	r0, #1
	vcvtp.s32.f64	s0, d2
	vmrs	APSR_nzcv, fpscr
	it	gt
	movgt	r1, #1
.Ltmp159:
	@DEBUG_VALUE: te_out_grid:cfg <- $r4
	@DEBUG_VALUE: te_out_grid:z <- 0
	vmov	r10, s0
.Ltmp160:
	.loc	1 39 20 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:39:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:135:10 ]
	vcmp.f64	d3, #0
	orrs	r0, r1
.Ltmp161:
	.loc	1 94 14 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:94:14 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:137:5 ]
	lsls	r1, r5, #2
.Ltmp162:
	.loc	1 39 20 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:39:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:135:10 ]
	lsls	r0, r0, #31
	it	ne
	movne.w	r10, #0
	vmrs	APSR_nzcv, fpscr
.Ltmp163:
	.loc	1 136 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:136:26
	strd	r6, r6, [sp, #120]
	str	r6, [sp, #128]
.Ltmp164:
	.loc	1 39 20                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:39:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:135:10 ]
	it	le
	movle.w	r10, #0
.Ltmp165:
	@DEBUG_VALUE: te_out_grid:z <- 0
	@DEBUG_VALUE: te_mem_required:nz <- $r10
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_LLVM_fragment 0 32] 0
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_LLVM_fragment 32 32] 0
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_plus_uconst 8, DW_OP_deref, DW_OP_LLVM_fragment 64 64] $sp
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_LLVM_fragment 64 32] 0
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_LLVM_fragment 96 32] 0
	.loc	1 137 40 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:137:40
	ldr	r0, [r4, #48]
.Ltmp166:
	.loc	1 94 14                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:94:14 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:137:5 ]
	str	r0, [sp, #12]                   @ 4-byte Spill
.Ltmp167:
	@DEBUG_VALUE: layout_line:taps <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: layout_line:a <- [DW_OP_plus_uconst 120, DW_OP_stack_value] $sp
	@DEBUG_VALUE: layout_line:c <- [DW_OP_plus_uconst 136, DW_OP_stack_value] $sp
	@DEBUG_VALUE: layout_line:ns <- $r5
	@DEBUG_VALUE: layout_line:nd <- [DW_OP_plus_uconst 20] [$sp+0]
	.loc	1 0 14                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:14
	add	r0, sp, #120
.Ltmp168:
	.loc	1 136 26 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:136:26
	str	r6, [sp, #132]
.Ltmp169:
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref, DW_OP_LLVM_fragment 0 32] $sp
	.loc	1 0 26 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:26
	str	r4, [sp, #16]                   @ 4-byte Spill
	strd	r2, r9, [sp, #4]                @ 8-byte Folded Spill
.Ltmp170:
	.loc	1 94 14 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:94:14 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:137:5 ]
	bl	te_take
.Ltmp171:
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_LLVM_fragment 2240 32] undef
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref, DW_OP_LLVM_fragment 0 2240] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_plus_uconst 284, DW_OP_deref, DW_OP_LLVM_fragment 2272 1824] $sp
	.loc	1 95 14                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:95:14 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:137:5 ]
	lsl.w	r8, r5, #3
	add	r0, sp, #120
	mov	r1, r8
	bl	te_take
.Ltmp172:
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_LLVM_fragment 2272 32] undef
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_plus_uconst 288, DW_OP_deref, DW_OP_LLVM_fragment 2304 1792] $sp
	.loc	1 96 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:96:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:137:5 ]
	ldr	r0, [sp, #12]                   @ 4-byte Reload
.Ltmp173:
	@DEBUG_VALUE: layout_line:taps <- $r0
	.loc	1 0 13 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:13
	add	r5, sp, #120
.Ltmp174:
	.loc	1 96 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:96:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:137:5 ]
	lsls	r1, r0, #3
	mov	r0, r5
.Ltmp175:
	bl	te_take
.Ltmp176:
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_LLVM_fragment 2304 32] undef
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_plus_uconst 292, DW_OP_deref, DW_OP_LLVM_fragment 2336 1760] $sp
	.loc	1 97 12 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:97:12 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:137:5 ]
	mov	r0, r5
	mov	r1, r8
	bl	te_take
.Ltmp177:
	@DEBUG_VALUE: te_mem_required:nd <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_mem_required:nd <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: layout_line:nd <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: layout_line:nd <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_LLVM_fragment 2336 32] undef
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_plus_uconst 296, DW_OP_deref, DW_OP_LLVM_fragment 2368 1728] $sp
	.loc	1 98 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:98:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:137:5 ]
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	lsls	r5, r0, #3
	add	r0, sp, #120
	mov	r1, r5
	mov	r8, r0
	bl	te_take
.Ltmp178:
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_LLVM_fragment 2368 32] undef
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_plus_uconst 300, DW_OP_deref, DW_OP_LLVM_fragment 2400 1696] $sp
	.loc	1 99 16                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:99:16 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:137:5 ]
	mov	r0, r8
	mov	r1, r5
	bl	te_take
.Ltmp179:
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_LLVM_fragment 2400 32] undef
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_plus_uconst 304, DW_OP_deref, DW_OP_LLVM_fragment 2432 1664] $sp
	.loc	1 100 13                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:100:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:137:5 ]
	mov	r0, r8
	mov	r1, r5
	bl	te_take
.Ltmp180:
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_LLVM_fragment 2432 32] undef
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_plus_uconst 308, DW_OP_deref, DW_OP_LLVM_fragment 2464 1632] $sp
	.loc	1 101 13                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:101:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:137:5 ]
	mov	r0, r8
	mov	r1, r5
	bl	te_take
.Ltmp181:
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_LLVM_fragment 2464 32] undef
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_plus_uconst 312, DW_OP_deref, DW_OP_LLVM_fragment 2496 1600] $sp
	.loc	1 0 13 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:13
	ldr	r5, [sp, #4]                    @ 4-byte Reload
.Ltmp182:
	.loc	1 138 24 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:138:24
	ldr	r0, [sp, #128]
	.loc	1 138 28 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:138:28
	adds	r0, #32
	add	r1, sp, #136
	.loc	1 138 20                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:138:20
	str	r0, [r5]
	.loc	1 140 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:140:5
	mov	r0, r8
	ldr.w	r8, [sp, #8]                    @ 4-byte Reload
	mov	r2, r10
	mov	r3, r8
	.loc	1 139 11 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:139:11
	str	r6, [sp, #128]
.Ltmp183:
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_plus_uconst 8, DW_OP_deref, DW_OP_LLVM_fragment 64 32] $sp
	.loc	1 0 11 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:11
	str.w	r10, [sp, #12]                  @ 4-byte Spill
.Ltmp184:
	@DEBUG_VALUE: te_mem_required:nz <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_mem_required:nz <- [DW_OP_plus_uconst 12] [$sp+0]
	.loc	1 140 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:140:5
	bl	layout_map
.Ltmp185:
	.loc	1 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	ldr.w	r10, [sp, #16]                  @ 4-byte Reload
	.loc	1 142 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:142:5
	movs	r3, #0
	.loc	1 141 23                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:141:23
	ldr	r0, [sp, #128]
	.loc	1 142 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:142:5
	mov	r2, r8
	.loc	1 141 27 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:141:27
	adds	r0, #32
	.loc	1 141 19 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:141:19
	str	r0, [r5, #4]
	.loc	1 142 28 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:142:28
	ldr.w	r1, [r10, #128]
	add	r0, sp, #24
	.loc	1 142 5 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:142:5
	str	r0, [sp]
	mov	r0, r10
	bl	te_bank_dims
.Ltmp186:
	.loc	1 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	vldr	s2, [r10, #40]
.Ltmp187:
	.loc	1 122 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	sub.w	r0, r8, #1
	vcvt.f64.s32	d1, s2
.Ltmp188:
	@DEBUG_VALUE: count_base:g <- $r4
	@DEBUG_VALUE: count_base:nl <- $r9
	@DEBUG_VALUE: count_base:nb <- 0
	@DEBUG_VALUE: count_base:n <- 0
	cmp	r0, #3
	vldr	d0, [r10, #24]
	and	r0, r8, #3
	mov.w	r1, #0
	blo	.LBB3_34
.Ltmp189:
@ %bb.31:
	@DEBUG_VALUE: count_base:n <- 0
	@DEBUG_VALUE: count_base:nb <- 0
	@DEBUG_VALUE: count_base:nl <- $r9
	@DEBUG_VALUE: count_base:g <- $r4
	@DEBUG_VALUE: te_mem_required:nz <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_plus_uconst 8, DW_OP_deref, DW_OP_LLVM_fragment 64 32] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_plus_uconst 312, DW_OP_deref, DW_OP_LLVM_fragment 2496 1600] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref, DW_OP_LLVM_fragment 0 2240] $sp
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref, DW_OP_LLVM_fragment 0 32] $sp
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_LLVM_fragment 96 32] 0
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_LLVM_fragment 32 32] 0
	@DEBUG_VALUE: te_mem_required:nd <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_mem_required:ns <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_mem_required:rq <- $r11
	@DEBUG_VALUE: te_mem_required:nl <- $r9
	@DEBUG_VALUE: te_mem_required:cfg <- $r4
	.loc	1 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	movw	r1, #65532
	vmov.f64	d2, #4.000000e+00
	movt	r1, #32767
	.loc	1 122 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	and.w	r2, r9, r1
	movs	r1, #0
	vldr	d3, .LCPI3_2
.Ltmp190:
.LBB3_32:                               @ =>This Inner Loop Header: Depth=1
	@DEBUG_VALUE: count_base:nl <- $r9
	@DEBUG_VALUE: count_base:g <- $r4
	@DEBUG_VALUE: te_mem_required:nz <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_plus_uconst 8, DW_OP_deref, DW_OP_LLVM_fragment 64 32] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_plus_uconst 312, DW_OP_deref, DW_OP_LLVM_fragment 2496 1600] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref, DW_OP_LLVM_fragment 0 2240] $sp
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref, DW_OP_LLVM_fragment 0 32] $sp
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_LLVM_fragment 96 32] 0
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_LLVM_fragment 32 32] 0
	@DEBUG_VALUE: te_mem_required:nd <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_mem_required:ns <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_mem_required:rq <- $r11
	@DEBUG_VALUE: te_mem_required:nl <- $r9
	@DEBUG_VALUE: te_mem_required:cfg <- $r4
	@DEBUG_VALUE: count_base:nb <- $r6
	@DEBUG_VALUE: count_base:n <- $r1
	.loc	1 122 45                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:45 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	vsub.f64	d5, d3, d1
	.loc	1 122 35 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	adds	r3, r1, #1
	vmov	s8, r3
	adds	r3, r1, #2
	vmov	s12, r3
	adds	r3, r1, #3
	.loc	1 122 65                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:65 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	vdiv.f64	d5, d5, d0
.Ltmp191:
	.loc	1 122 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	adds	r1, #4
.Ltmp192:
	@DEBUG_VALUE: count_base:n <- $r1
	.loc	1 122 35                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	vcvt.f64.u32	d4, s8
	vcvt.f64.u32	d6, s12
	.loc	1 122 78 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:78 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	vcmp.f64	d5, #0
	.loc	1 122 35 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	vmov	s10, r3
	.loc	1 122 45                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:45 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	vsub.f64	d4, d4, d1
	.loc	1 122 78                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:78 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	vmrs	APSR_nzcv, fpscr
	.loc	1 122 35                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	vcvt.f64.u32	d5, s10
	.loc	1 122 65                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:65 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	vdiv.f64	d4, d4, d0
	.loc	1 122 78                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:78 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	it	mi
	addmi	r6, #1
.Ltmp193:
	@DEBUG_VALUE: count_base:nb <- $r6
	@DEBUG_VALUE: count_base:n <- [DW_OP_constu 1, DW_OP_or, DW_OP_stack_value] $r1
	.loc	1 122 45                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:45 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	vsub.f64	d6, d6, d1
	.loc	1 122 78 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:78 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	vcmp.f64	d4, #0
	.loc	1 122 45 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:45 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	vsub.f64	d5, d5, d1
	.loc	1 122 78                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:78 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	vmrs	APSR_nzcv, fpscr
	.loc	1 122 65                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:65 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	vdiv.f64	d4, d6, d0
	.loc	1 122 78                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:78 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	it	mi
	addmi	r6, #1
.Ltmp194:
	@DEBUG_VALUE: count_base:nb <- $r6
	@DEBUG_VALUE: count_base:n <- [DW_OP_constu 2, DW_OP_or, DW_OP_stack_value] $r1
	.loc	1 122 65                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:65 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	vdiv.f64	d5, d5, d0
	.loc	1 122 78 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:78 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	vcmp.f64	d4, #0
.Ltmp195:
	.loc	1 122 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	vadd.f64	d3, d3, d2
.Ltmp196:
	.loc	1 122 78                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:78 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	vmrs	APSR_nzcv, fpscr
	it	mi
	addmi	r6, #1
.Ltmp197:
	@DEBUG_VALUE: count_base:nb <- $r6
	@DEBUG_VALUE: count_base:n <- [DW_OP_constu 3, DW_OP_or, DW_OP_stack_value] $r1
	.loc	1 122 78                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:78 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	vcmp.f64	d5, #0
	vmrs	APSR_nzcv, fpscr
	it	mi
	addmi	r6, #1
.Ltmp198:
	@DEBUG_VALUE: count_base:nb <- $r6
	.loc	1 122 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	cmp	r2, r1
	bne	.LBB3_32
.Ltmp199:
@ %bb.33:
	@DEBUG_VALUE: count_base:n <- [DW_OP_constu 3, DW_OP_or, DW_OP_stack_value] $r1
	@DEBUG_VALUE: count_base:nb <- $r6
	@DEBUG_VALUE: count_base:nl <- $r9
	@DEBUG_VALUE: count_base:g <- $r4
	@DEBUG_VALUE: te_mem_required:nz <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_plus_uconst 8, DW_OP_deref, DW_OP_LLVM_fragment 64 32] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_plus_uconst 312, DW_OP_deref, DW_OP_LLVM_fragment 2496 1600] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref, DW_OP_LLVM_fragment 0 2240] $sp
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref, DW_OP_LLVM_fragment 0 32] $sp
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_LLVM_fragment 96 32] 0
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_LLVM_fragment 32 32] 0
	@DEBUG_VALUE: te_mem_required:nd <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_mem_required:ns <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_mem_required:rq <- $r11
	@DEBUG_VALUE: te_mem_required:nl <- $r9
	@DEBUG_VALUE: te_mem_required:cfg <- $r4
	cbz	r0, .LBB3_37
.Ltmp200:
.LBB3_34:
	@DEBUG_VALUE: count_base:nl <- $r9
	@DEBUG_VALUE: count_base:g <- $r4
	@DEBUG_VALUE: te_mem_required:nz <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_plus_uconst 8, DW_OP_deref, DW_OP_LLVM_fragment 64 32] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_plus_uconst 312, DW_OP_deref, DW_OP_LLVM_fragment 2496 1600] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref, DW_OP_LLVM_fragment 0 2240] $sp
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref, DW_OP_LLVM_fragment 0 32] $sp
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_LLVM_fragment 96 32] 0
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_LLVM_fragment 32 32] 0
	@DEBUG_VALUE: te_mem_required:nd <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_mem_required:ns <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_mem_required:rq <- $r11
	@DEBUG_VALUE: te_mem_required:nl <- $r9
	@DEBUG_VALUE: te_mem_required:cfg <- $r4
	@DEBUG_VALUE: count_base:nb <- $r6
	@DEBUG_VALUE: count_base:n <- $r1
	.loc	1 122 35                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	vmov	s4, r1
	vcvt.f64.u32	d2, s4
	.loc	1 122 45 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:45 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	vsub.f64	d2, d2, d1
	.loc	1 122 65                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:65 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	vdiv.f64	d2, d2, d0
	.loc	1 122 78                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:78 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	vcmp.f64	d2, #0
	vmrs	APSR_nzcv, fpscr
	it	mi
	addmi	r6, #1
.Ltmp201:
	@DEBUG_VALUE: count_base:nb <- $r6
	@DEBUG_VALUE: count_base:n <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r1
	.loc	1 122 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	cmp	r0, #1
	beq	.LBB3_37
.Ltmp202:
@ %bb.35:
	@DEBUG_VALUE: count_base:n <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r1
	@DEBUG_VALUE: count_base:nb <- $r6
	@DEBUG_VALUE: count_base:nl <- $r9
	@DEBUG_VALUE: count_base:g <- $r4
	@DEBUG_VALUE: te_mem_required:nz <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_plus_uconst 8, DW_OP_deref, DW_OP_LLVM_fragment 64 32] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_plus_uconst 312, DW_OP_deref, DW_OP_LLVM_fragment 2496 1600] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref, DW_OP_LLVM_fragment 0 2240] $sp
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref, DW_OP_LLVM_fragment 0 32] $sp
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_LLVM_fragment 96 32] 0
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_LLVM_fragment 32 32] 0
	@DEBUG_VALUE: te_mem_required:nd <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_mem_required:ns <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_mem_required:rq <- $r11
	@DEBUG_VALUE: te_mem_required:nl <- $r9
	@DEBUG_VALUE: te_mem_required:cfg <- $r4
	.loc	1 122 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	adds	r2, r1, #1
.Ltmp203:
	@DEBUG_VALUE: count_base:nb <- undef
	@DEBUG_VALUE: count_base:n <- $r2
	.loc	1 122 35 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	vmov	s4, r2
.Ltmp204:
	@DEBUG_VALUE: count_base:n <- $s4
	vcvt.f64.u32	d2, s4
.Ltmp205:
	.loc	1 122 45                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:45 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	vsub.f64	d2, d2, d1
	.loc	1 122 65                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:65 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	vdiv.f64	d2, d2, d0
	.loc	1 122 78 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:78 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	vcmp.f64	d2, #0
	vmrs	APSR_nzcv, fpscr
	it	mi
	addmi	r6, #1
.Ltmp206:
	@DEBUG_VALUE: count_base:nb <- $r6
	@DEBUG_VALUE: count_base:n <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r1
	.loc	1 122 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	cmp	r0, #2
	beq	.LBB3_37
.Ltmp207:
@ %bb.36:
	@DEBUG_VALUE: count_base:n <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r1
	@DEBUG_VALUE: count_base:nb <- $r6
	@DEBUG_VALUE: count_base:nl <- $r9
	@DEBUG_VALUE: count_base:g <- $r4
	@DEBUG_VALUE: te_mem_required:nz <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_plus_uconst 8, DW_OP_deref, DW_OP_LLVM_fragment 64 32] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_plus_uconst 312, DW_OP_deref, DW_OP_LLVM_fragment 2496 1600] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref, DW_OP_LLVM_fragment 0 2240] $sp
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref, DW_OP_LLVM_fragment 0 32] $sp
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_LLVM_fragment 96 32] 0
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_LLVM_fragment 32 32] 0
	@DEBUG_VALUE: te_mem_required:nd <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_mem_required:ns <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_mem_required:rq <- $r11
	@DEBUG_VALUE: te_mem_required:nl <- $r9
	@DEBUG_VALUE: te_mem_required:cfg <- $r4
	.loc	1 122 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	adds	r0, r1, #2
.Ltmp208:
	@DEBUG_VALUE: count_base:nb <- undef
	@DEBUG_VALUE: count_base:n <- $r0
	.loc	1 122 35 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	vmov	s4, r0
.Ltmp209:
	@DEBUG_VALUE: count_base:n <- $s4
	vcvt.f64.u32	d2, s4
.Ltmp210:
	.loc	1 122 45                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:45 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	vsub.f64	d1, d2, d1
	.loc	1 122 65                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:65 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	vdiv.f64	d0, d1, d0
	.loc	1 122 78 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:78 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:47 ]
	vcmp.f64	d0, #0
	vmrs	APSR_nzcv, fpscr
	it	mi
	addmi	r6, #1
.Ltmp211:
	@DEBUG_VALUE: count_base:nb <- $r6
	@DEBUG_VALUE: count_base:n <- [DW_OP_plus_uconst 3, DW_OP_stack_value] undef
.LBB3_37:
	@DEBUG_VALUE: te_mem_required:nz <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_plus_uconst 8, DW_OP_deref, DW_OP_LLVM_fragment 64 32] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_plus_uconst 312, DW_OP_deref, DW_OP_LLVM_fragment 2496 1600] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref, DW_OP_LLVM_fragment 0 2240] $sp
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref, DW_OP_LLVM_fragment 0 32] $sp
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_LLVM_fragment 96 32] 0
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_LLVM_fragment 32 32] 0
	@DEBUG_VALUE: te_mem_required:nd <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_mem_required:ns <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: te_mem_required:rq <- $r11
	@DEBUG_VALUE: te_mem_required:nl <- $r9
	@DEBUG_VALUE: te_mem_required:cfg <- $r4
	.loc	1 143 21                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:21
	add	r0, sp, #24
	str	r0, [sp]
	mov	r0, r4
	ldr	r4, [sp, #12]                   @ 4-byte Reload
.Ltmp212:
	@DEBUG_VALUE: te_mem_required:cfg <- [DW_OP_LLVM_entry_value 1] $r0
	mov	r1, r4
	mov	r2, r9
	mov	r3, r6
	bl	te_est_bytes
.Ltmp213:
	.loc	1 143 73                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:73
	adds	r0, #32
	.loc	1 143 19 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:143:19
	str.w	r0, [r11, #8]
	.loc	1 144 12 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:144:12
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	str.w	r0, [r11, #12]
	.loc	1 144 43 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:144:43
	ldr	r0, [sp, #28]
	.loc	1 144 59                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:144:59
	ldr	r1, [sp, #32]
	.loc	1 144 38 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:144:38
	str.w	r0, [r11, #20]
	.loc	1 144 74                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:144:74
	ldr	r0, [sp, #36]
	.loc	1 144 54                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:144:54
	strd	r1, r0, [r11, #24]
	movs	r0, #0
	.loc	1 144 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:144:25
	str.w	r4, [r11, #16]
	b	.LBB3_3
.Ltmp214:
.LBB3_38:
	@DEBUG_VALUE: cfg_check:nl <- $r2
	@DEBUG_VALUE: te_mem_required:a <- [DW_OP_plus_uconst 120, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:tmp <- [DW_OP_plus_uconst 136, DW_OP_deref] $sp
	@DEBUG_VALUE: te_mem_required:rq <- $r3
	@DEBUG_VALUE: te_mem_required:nl <- $r2
	@DEBUG_VALUE: te_mem_required:ns <- $r1
	.loc	1 0 25 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:25
	mov.w	r0, #-1
.Ltmp215:
	.loc	1 86 83 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:86:83 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:131:15 ]
	b	.LBB3_3
.Ltmp216:
	.loc	1 0 83 is_stmt 0                @ :0:83
.Ltmp217:
	.p2align	3
@ %bb.39:
.LCPI3_0:
	.long	3894859413                      @ double 1.0000000000000001E-9
	.long	1041313291
.LCPI3_1:
	.long	0                               @ double 1.0E+5
	.long	1090021888
.LCPI3_2:
	.long	0                               @ double 0
	.long	0
.Lfunc_end3:
	.size	te_mem_required, .Lfunc_end3-te_mem_required
	.cfi_endproc
	.file	5 "D:\\1\\work\\dev\\fibroscan\\cwmwfe\\.venv\\Lib\\site-packages\\ziglang\\lib\\include" "__stddef_size_t.h"
	.fnend
                                        @ -- End function
	.section	.text.layout_map,"ax",%progbits
	.p2align	3                               @ -- Begin function layout_map
	.type	layout_map,%function
	.code	16
	.thumb_func
layout_map:                             @ @layout_map
.Lfunc_begin4:
	.loc	1 105 0 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:105:0
	.fnstart
	.cfi_startproc
@ %bb.0:
	@DEBUG_VALUE: layout_map:a <- $r0
	@DEBUG_VALUE: layout_map:c <- $r1
	@DEBUG_VALUE: layout_map:nz <- $r2
	@DEBUG_VALUE: layout_map:nl <- $r3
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
	.save	{r8, r9, r10}
	push.w	{r8, r9, r10}
	.cfi_offset r10, -24
	.cfi_offset r9, -28
	.cfi_offset r8, -32
.Ltmp218:
	.loc	1 106 44 prologue_end           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:106:44
	lsl.w	r8, r2, #2
	mov	r4, r1
.Ltmp219:
	@DEBUG_VALUE: layout_map:c <- $r4
	@DEBUG_VALUE: layout_map:c <- $r4
	.loc	1 106 13 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:106:13
	mul	r5, r8, r3
	mov	r10, r2
.Ltmp220:
	@DEBUG_VALUE: layout_map:nz <- $r10
	@DEBUG_VALUE: layout_map:nz <- $r10
	.loc	1 0 13                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:13
	mov	r9, r3
.Ltmp221:
	@DEBUG_VALUE: layout_map:nl <- $r9
	@DEBUG_VALUE: layout_map:nl <- $r9
	mov	r6, r0
.Ltmp222:
	@DEBUG_VALUE: layout_map:a <- $r6
	.loc	1 106 13                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:106:13
	mov	r1, r5
	bl	te_take
.Ltmp223:
	.loc	1 106 11 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:106:11
	str.w	r0, [r4, #312]
	.loc	1 107 12                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:107:12
	mov	r0, r6
	mov	r1, r5
	bl	te_take
.Ltmp224:
	.loc	1 108 12 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:108:12
	lsl.w	r9, r9, #3
.Ltmp225:
	@DEBUG_VALUE: layout_map:nl <- [DW_OP_LLVM_entry_value 1] $r3
	.loc	1 107 10 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:107:10
	str.w	r0, [r4, #316]
	.loc	1 108 12                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:108:12
	mov	r0, r6
	mov	r1, r9
	bl	te_take
.Ltmp226:
	.loc	1 109 12 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:109:12
	lsl.w	r5, r10, #3
	.loc	1 108 10 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:108:10
	str.w	r0, [r4, #320]
	.loc	1 109 12                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:109:12
	mov	r0, r6
	mov	r1, r5
	bl	te_take
.Ltmp227:
	.loc	1 109 10                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:109:10
	str.w	r0, [r4, #324]
	.loc	1 110 12                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:110:12
	mov	r0, r6
	mov	r1, r9
	bl	te_take
.Ltmp228:
	.loc	1 110 10                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:110:10
	str.w	r0, [r4, #328]
	.loc	1 111 16                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:111:16
	lsl.w	r1, r10, #4
	mov	r0, r6
	bl	te_take
.Ltmp229:
	.loc	1 111 14                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:111:14
	str.w	r0, [r4, #332]
	.loc	1 112 19                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:112:19
	mov	r0, r6
	mov	r1, r5
	bl	te_take
.Ltmp230:
	.loc	1 112 17                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:112:17
	str.w	r0, [r4, #336]
	.loc	1 113 18                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:113:18
	mov	r0, r6
	mov	r1, r5
	bl	te_take
.Ltmp231:
	.loc	1 113 16                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:113:16
	str.w	r0, [r4, #340]
	.loc	1 114 13                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:114:13
	mov	r0, r6
	mov	r1, r5
	bl	te_take
.Ltmp232:
	.loc	1 114 11                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:114:11
	str.w	r0, [r4, #344]
	.loc	1 115 14                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:115:14
	mov	r0, r6
	mov	r1, r9
	bl	te_take
.Ltmp233:
	.loc	1 115 12                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:115:12
	str.w	r0, [r4, #348]
	.loc	1 116 13                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:116:13
	mov	r0, r6
	mov	r1, r8
	bl	te_take
.Ltmp234:
	.loc	1 116 11                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:116:11
	str.w	r0, [r4, #352]
	.loc	1 117 1 epilogue_begin          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:117:1
	pop.w	{r8, r9, r10}
.Ltmp235:
	@DEBUG_VALUE: layout_map:nz <- [DW_OP_LLVM_entry_value 1] $r2
	pop	{r4, r5, r6, r7, pc}
.Ltmp236:
.Lfunc_end4:
	.size	layout_map, .Lfunc_end4-layout_map
	.cfi_endproc
	.fnend
                                        @ -- End function
	.section	.text.te_init,"ax",%progbits
	.globl	te_init                         @ -- Begin function te_init
	.p2align	3
	.type	te_init,%function
	.code	16
	.thumb_func
te_init:                                @ @te_init
.Lfunc_begin5:
	.loc	1 173 0                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:173:0
	.fnstart
	.cfi_startproc
@ %bb.0:
	@DEBUG_VALUE: te_init:c <- $r0
	@DEBUG_VALUE: te_init:cfg <- $r1
	@DEBUG_VALUE: te_init:ns <- $r2
	@DEBUG_VALUE: te_init:nl <- $r3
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
	.vsave	{d8, d9, d10, d11, d12}
	vpush	{d8, d9, d10, d11, d12}
	.cfi_offset d12, -48
	.cfi_offset d11, -56
	.cfi_offset d10, -64
	.cfi_offset d9, -72
	.cfi_offset d8, -80
	.pad	#2112
	sub.w	sp, sp, #2112
.Ltmp237:
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	mov	r11, r0
.Ltmp238:
	@DEBUG_VALUE: te_init:c <- $r11
	.loc	1 181 12 prologue_end           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:181:12
	cmp	r0, #0
	@DEBUG_VALUE: te_init:nl <- $r3
	@DEBUG_VALUE: te_init:cfg <- $r1
	mov.w	r0, #-1
	beq	.LBB5_4
.Ltmp239:
@ %bb.1:
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_init:nl <- $r3
	@DEBUG_VALUE: te_init:ns <- $r2
	@DEBUG_VALUE: te_init:cfg <- $r1
	@DEBUG_VALUE: te_init:nl <- $r3
	@DEBUG_VALUE: te_init:cfg <- $r1
	.loc	1 0 12 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:12
	ldr.w	r9, [r7, #8]
	.loc	1 181 12 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:181:12
	cmp.w	r9, #0
	beq	.LBB5_4
.Ltmp240:
@ %bb.2:
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_init:nl <- $r3
	@DEBUG_VALUE: te_init:ns <- $r2
	@DEBUG_VALUE: te_init:cfg <- $r1
	.loc	1 0 12 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:12
	mov	r10, r3
.Ltmp241:
	@DEBUG_VALUE: te_init:nl <- $r10
	@DEBUG_VALUE: te_init:nl <- $r10
	mov	r4, r1
.Ltmp242:
	@DEBUG_VALUE: te_init:cfg <- $r4
	sub.w	r3, r7, #120
	.loc	1 182 11 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:182:11
	mov	r0, r1
	mov	r5, r2
	mov	r1, r2
	mov	r2, r10
.Ltmp243:
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	bl	te_mem_required
.Ltmp244:
	@DEBUG_VALUE: te_init:err <- $r0
	.loc	1 183 9                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:183:9
	cbz	r0, .LBB5_5
.Ltmp245:
.LBB5_3:
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 9 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:9
	mov.w	r0, #-1
.Ltmp246:
.LBB5_4:
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 250 1 epilogue_begin is_stmt 1 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:250:1
	add.w	sp, sp, #2112
	vpop	{d8, d9, d10, d11, d12}
	add	sp, #4
	pop.w	{r8, r9, r10, r11}
.Ltmp247:
	@DEBUG_VALUE: te_init:c <- [DW_OP_LLVM_entry_value 1] $r0
	pop	{r4, r5, r6, r7, pc}
.Ltmp248:
.LBB5_5:
	@DEBUG_VALUE: te_init:err <- $r0
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:cfg <- $r4
	@DEBUG_VALUE: te_init:nl <- $r10
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 184 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:184:5
	movs	r1, #0
	mov.w	r2, #512
	mov	r0, r11
.Ltmp249:
	.loc	1 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	mov	r6, r5
	movs	r5, #0
	.loc	1 184 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:184:5
	bl	memset
.Ltmp250:
	.loc	1 185 14 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:185:14
	movs	r2, #192
	mov	r0, r11
	mov	r1, r4
	bl	memcpy
.Ltmp251:
	.loc	1 122 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	cmp.w	r10, #1
	str	r6, [sp, #12]                   @ 4-byte Spill
.Ltmp252:
	.loc	1 186 11                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:186:11
	str.w	r6, [r11, #192]
	.loc	1 187 21 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:187:21
	ldr	r1, [r7, #-108]
.Ltmp253:
	@DEBUG_VALUE: te_init:nd <- $r1
	.loc	1 186 23 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:186:23
	str.w	r10, [r11, #196]
	.loc	1 188 21 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:188:21
	ldr	r0, [r7, #-104]
.Ltmp254:
	@DEBUG_VALUE: te_init:nz <- $r0
	.loc	1 187 11 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:187:11
	str	r1, [sp, #16]                   @ 4-byte Spill
.Ltmp255:
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	str.w	r1, [r11, #200]
	str	r0, [sp, #4]                    @ 4-byte Spill
.Ltmp256:
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	.loc	1 188 11                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:188:11
	str.w	r0, [r11, #204]
	str	r4, [sp, #20]                   @ 4-byte Spill
.Ltmp257:
	@DEBUG_VALUE: count_base:g <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: count_base:nl <- $r10
	@DEBUG_VALUE: count_base:nb <- 0
	@DEBUG_VALUE: count_base:n <- 0
	.loc	1 122 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	blt.w	.LBB5_14
.Ltmp258:
@ %bb.6:
	@DEBUG_VALUE: count_base:n <- 0
	@DEBUG_VALUE: count_base:nb <- 0
	@DEBUG_VALUE: count_base:nl <- $r10
	@DEBUG_VALUE: count_base:g <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:cfg <- $r4
	@DEBUG_VALUE: te_init:nl <- $r10
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	vldr	s0, [r4, #40]
	.loc	1 122 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	cmp.w	r10, #4
	vcvt.f64.s32	d0, s0
	and	r0, r10, #3
	vldr	d1, [r4, #24]
	bhs	.LBB5_8
.Ltmp259:
@ %bb.7:
	@DEBUG_VALUE: count_base:n <- 0
	@DEBUG_VALUE: count_base:nb <- 0
	@DEBUG_VALUE: count_base:nl <- $r10
	@DEBUG_VALUE: count_base:g <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:cfg <- $r4
	@DEBUG_VALUE: te_init:nl <- $r10
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	movs	r1, #0
	.loc	1 122 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	b	.LBB5_11
.Ltmp260:
.LBB5_8:
	@DEBUG_VALUE: count_base:n <- 0
	@DEBUG_VALUE: count_base:nb <- 0
	@DEBUG_VALUE: count_base:nl <- $r10
	@DEBUG_VALUE: count_base:g <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:cfg <- $r4
	@DEBUG_VALUE: te_init:nl <- $r10
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	movw	r1, #65532
	vmov.f64	d2, #4.000000e+00
	movt	r1, #32767
	.loc	1 122 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	and.w	r2, r10, r1
	movs	r1, #0
	vldr	d3, .LCPI5_2
.Ltmp261:
	.loc	1 0 5 is_stmt 0                 @ :0:5
.Ltmp262:
	.p2align	3
.LBB5_9:                                @ =>This Inner Loop Header: Depth=1
	@DEBUG_VALUE: count_base:nl <- $r10
	@DEBUG_VALUE: count_base:g <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:cfg <- $r4
	@DEBUG_VALUE: te_init:nl <- $r10
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: count_base:nb <- $r5
	@DEBUG_VALUE: count_base:n <- $r1
	.loc	1 122 45 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:45 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	vsub.f64	d5, d3, d0
	.loc	1 122 35 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	adds	r3, r1, #1
	vmov	s8, r3
	adds	r3, r1, #2
	vmov	s12, r3
	adds	r3, r1, #3
	.loc	1 122 65                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:65 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	vdiv.f64	d5, d5, d1
.Ltmp263:
	.loc	1 122 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	adds	r1, #4
.Ltmp264:
	@DEBUG_VALUE: count_base:n <- $r1
	.loc	1 122 35                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	vcvt.f64.u32	d4, s8
	vcvt.f64.u32	d6, s12
	.loc	1 122 78 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:78 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	vcmp.f64	d5, #0
	.loc	1 122 35 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	vmov	s10, r3
	.loc	1 122 45                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:45 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	vsub.f64	d4, d4, d0
	.loc	1 122 78                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:78 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	vmrs	APSR_nzcv, fpscr
	.loc	1 122 35                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	vcvt.f64.u32	d5, s10
	.loc	1 122 65                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:65 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	vdiv.f64	d4, d4, d1
	.loc	1 122 78                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:78 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	it	mi
	addmi	r5, #1
.Ltmp265:
	@DEBUG_VALUE: count_base:nb <- $r5
	@DEBUG_VALUE: count_base:n <- [DW_OP_constu 1, DW_OP_or, DW_OP_stack_value] $r1
	.loc	1 122 45                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:45 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	vsub.f64	d6, d6, d0
	.loc	1 122 78 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:78 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	vcmp.f64	d4, #0
	.loc	1 122 45 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:45 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	vsub.f64	d5, d5, d0
	.loc	1 122 78                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:78 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	vmrs	APSR_nzcv, fpscr
	.loc	1 122 65                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:65 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	vdiv.f64	d4, d6, d1
	.loc	1 122 78                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:78 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	it	mi
	addmi	r5, #1
.Ltmp266:
	@DEBUG_VALUE: count_base:nb <- $r5
	@DEBUG_VALUE: count_base:n <- [DW_OP_constu 2, DW_OP_or, DW_OP_stack_value] $r1
	.loc	1 122 65                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:65 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	vdiv.f64	d5, d5, d1
	.loc	1 122 78 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:78 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	vcmp.f64	d4, #0
.Ltmp267:
	.loc	1 122 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	vadd.f64	d3, d3, d2
.Ltmp268:
	.loc	1 122 78                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:78 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	vmrs	APSR_nzcv, fpscr
	it	mi
	addmi	r5, #1
.Ltmp269:
	@DEBUG_VALUE: count_base:nb <- $r5
	@DEBUG_VALUE: count_base:n <- [DW_OP_constu 3, DW_OP_or, DW_OP_stack_value] $r1
	.loc	1 122 78                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:78 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	vcmp.f64	d5, #0
	vmrs	APSR_nzcv, fpscr
	it	mi
	addmi	r5, #1
.Ltmp270:
	@DEBUG_VALUE: count_base:nb <- $r5
	.loc	1 122 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	cmp	r2, r1
	bne	.LBB5_9
.Ltmp271:
@ %bb.10:
	@DEBUG_VALUE: count_base:n <- [DW_OP_constu 3, DW_OP_or, DW_OP_stack_value] $r1
	@DEBUG_VALUE: count_base:nb <- $r5
	@DEBUG_VALUE: count_base:nl <- $r10
	@DEBUG_VALUE: count_base:g <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:cfg <- $r4
	@DEBUG_VALUE: te_init:nl <- $r10
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	cbz	r0, .LBB5_14
.Ltmp272:
.LBB5_11:
	@DEBUG_VALUE: count_base:nl <- $r10
	@DEBUG_VALUE: count_base:g <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:cfg <- $r4
	@DEBUG_VALUE: te_init:nl <- $r10
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: count_base:nb <- $r5
	@DEBUG_VALUE: count_base:n <- $r1
	.loc	1 122 35                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	vmov	s4, r1
	vcvt.f64.u32	d2, s4
	.loc	1 122 45 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:45 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	vsub.f64	d2, d2, d0
	.loc	1 122 65                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:65 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	vdiv.f64	d2, d2, d1
	.loc	1 122 78                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:78 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	vcmp.f64	d2, #0
	vmrs	APSR_nzcv, fpscr
	it	mi
	addmi	r5, #1
.Ltmp273:
	@DEBUG_VALUE: count_base:nb <- $r5
	@DEBUG_VALUE: count_base:n <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r1
	.loc	1 122 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	cmp	r0, #1
	beq	.LBB5_14
.Ltmp274:
@ %bb.12:
	@DEBUG_VALUE: count_base:n <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r1
	@DEBUG_VALUE: count_base:nb <- $r5
	@DEBUG_VALUE: count_base:nl <- $r10
	@DEBUG_VALUE: count_base:g <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:cfg <- $r4
	@DEBUG_VALUE: te_init:nl <- $r10
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 122 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	adds	r2, r1, #1
.Ltmp275:
	@DEBUG_VALUE: count_base:nb <- undef
	@DEBUG_VALUE: count_base:n <- $r2
	.loc	1 122 35 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	vmov	s4, r2
.Ltmp276:
	@DEBUG_VALUE: count_base:n <- $s4
	vcvt.f64.u32	d2, s4
.Ltmp277:
	.loc	1 122 45                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:45 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	vsub.f64	d2, d2, d0
	.loc	1 122 65                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:65 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	vdiv.f64	d2, d2, d1
	.loc	1 122 78 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:78 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	vcmp.f64	d2, #0
	vmrs	APSR_nzcv, fpscr
	it	mi
	addmi	r5, #1
.Ltmp278:
	@DEBUG_VALUE: count_base:nb <- $r5
	@DEBUG_VALUE: count_base:n <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r1
	.loc	1 122 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	cmp	r0, #2
	beq	.LBB5_14
.Ltmp279:
@ %bb.13:
	@DEBUG_VALUE: count_base:n <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r1
	@DEBUG_VALUE: count_base:nb <- $r5
	@DEBUG_VALUE: count_base:nl <- $r10
	@DEBUG_VALUE: count_base:g <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:cfg <- $r4
	@DEBUG_VALUE: te_init:nl <- $r10
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 122 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	adds	r0, r1, #2
.Ltmp280:
	@DEBUG_VALUE: count_base:nb <- undef
	@DEBUG_VALUE: count_base:n <- $r0
	.loc	1 122 35 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	vmov	s4, r0
.Ltmp281:
	@DEBUG_VALUE: count_base:n <- $s4
	vcvt.f64.u32	d2, s4
.Ltmp282:
	.loc	1 122 45                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:45 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	vsub.f64	d0, d2, d0
	.loc	1 122 65                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:65 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	vdiv.f64	d0, d0, d1
	.loc	1 122 78 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:122:78 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:13 ]
	vcmp.f64	d0, #0
	vmrs	APSR_nzcv, fpscr
	it	mi
	addmi	r5, #1
.Ltmp283:
	@DEBUG_VALUE: count_base:nb <- $r5
	@DEBUG_VALUE: count_base:n <- [DW_OP_plus_uconst 3, DW_OP_stack_value] undef
.LBB5_14:
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:cfg <- $r4
	@DEBUG_VALUE: te_init:nl <- $r10
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 192 53 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:192:53
	ldr.w	r8, [r9]
.Ltmp284:
	@DEBUG_VALUE: align_region:p <- $r8
	@DEBUG_VALUE: te_init:cap <- undef
	@DEBUG_VALUE: align_region:cap <- undef
	@DEBUG_VALUE: align_region:u <- $r8
	@DEBUG_VALUE: align_region:v <- undef
	.loc	1 0 53                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:53
	movs	r0, #0
.Ltmp285:
	.loc	1 151 12 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:151:12 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:192:35 ]
	cmp.w	r8, #0
.Ltmp286:
	.loc	1 189 11                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:189:11
	str.w	r5, [r11, #208]
	str.w	r10, [sp, #8]                   @ 4-byte Spill
.Ltmp287:
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	.loc	1 151 12                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:151:12 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:192:35 ]
	beq	.LBB5_17
.Ltmp288:
@ %bb.15:
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: align_region:u <- $r8
	@DEBUG_VALUE: align_region:p <- $r8
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:cfg <- $r4
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 0 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:192:35 ]
	add.w	r1, r8, #31
	ldr	r4, [sp, #12]                   @ 4-byte Reload
.Ltmp289:
	bic	r2, r1, #31
.Ltmp290:
	@DEBUG_VALUE: align_region:v <- $r2
	.loc	1 192 0 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:192
	ldr.w	r1, [r9, #4]
.Ltmp291:
	@DEBUG_VALUE: te_init:cap <- $r1
	.loc	1 151 33                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:151:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:192:35 ]
	sub.w	r3, r2, r8
	.loc	1 151 12 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:151:12 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:192:35 ]
	cmp	r1, r3
	bhs	.LBB5_18
.Ltmp292:
@ %bb.16:
	@DEBUG_VALUE: te_init:cap <- $r1
	@DEBUG_VALUE: align_region:v <- $r2
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: align_region:u <- $r8
	@DEBUG_VALUE: align_region:p <- $r8
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 12                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:12
	movs	r1, #0
.Ltmp293:
	.loc	1 151 12 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:151:12 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:192:35 ]
	b	.LBB5_19
.Ltmp294:
.LBB5_17:
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: align_region:u <- $r8
	@DEBUG_VALUE: align_region:p <- $r8
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:cfg <- $r4
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 12 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:12
	movs	r1, #0
	mov.w	r8, #0
.Ltmp295:
	ldr	r4, [sp, #12]                   @ 4-byte Reload
.Ltmp296:
	.loc	1 151 12 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:151:12 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:192:35 ]
	b	.LBB5_19
.Ltmp297:
.LBB5_18:
	@DEBUG_VALUE: te_init:cap <- $r1
	@DEBUG_VALUE: align_region:v <- $r2
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: align_region:u <- $r8
	@DEBUG_VALUE: align_region:p <- $r8
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 152 10                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:152:10 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:192:35 ]
	subs	r1, r1, r3
.Ltmp298:
	@DEBUG_VALUE: te_init:cap <- $r1
	.loc	1 0 10 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:10
	mov	r8, r2
.Ltmp299:
	@DEBUG_VALUE: align_region:v <- $r8
.LBB5_19:
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_init:cap <- $r1
	@DEBUG_VALUE: te_init:base <- $r8
	.loc	1 193 39 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:193:39
	strd	r0, r0, [r7, #-80]
	.loc	1 194 37 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:194:37
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	sub.w	r6, r7, #88
	.loc	1 193 12 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:193:12
	strd	r8, r1, [r7, #-88]
	.loc	1 194 37 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:194:37
	ldr.w	r10, [r0, #48]
.Ltmp300:
	@DEBUG_VALUE: layout_line:taps <- $r10
	@DEBUG_VALUE: layout_line:a <- [DW_OP_constu 88, DW_OP_minus, DW_OP_stack_value] $r7
	@DEBUG_VALUE: layout_line:c <- $r11
	@DEBUG_VALUE: layout_line:ns <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: layout_line:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	.loc	1 94 14 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:94:14 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:194:5 ]
	lsls	r1, r4, #2
.Ltmp301:
	mov	r0, r6
	bl	te_take
.Ltmp302:
	.loc	1 95 14 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:95:14 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:194:5 ]
	lsls	r5, r4, #3
	.loc	1 94 12 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:94:12 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:194:5 ]
	str.w	r0, [r11, #280]
	.loc	1 95 14                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:95:14 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:194:5 ]
	mov	r0, r6
	mov	r1, r5
	bl	te_take
.Ltmp303:
	.loc	1 95 12                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:95:12 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:194:5 ]
	str.w	r0, [r11, #284]
	.loc	1 96 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:96:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:194:5 ]
	lsl.w	r1, r10, #3
	mov	r0, r6
	bl	te_take
.Ltmp304:
	.loc	1 96 11                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:96:11 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:194:5 ]
	str.w	r0, [r11, #288]
	.loc	1 97 12                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:97:12 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:194:5 ]
	mov	r0, r6
	mov	r1, r5
	bl	te_take
.Ltmp305:
	.loc	1 97 10                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:97:10 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:194:5 ]
	str.w	r0, [r11, #292]
	.loc	1 98 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:98:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:194:5 ]
	ldr	r0, [sp, #16]                   @ 4-byte Reload
.Ltmp306:
	@DEBUG_VALUE: layout_line:nd <- $r0
	lsls	r5, r0, #3
.Ltmp307:
	@DEBUG_VALUE: layout_line:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	mov	r0, r6
	mov	r1, r5
	bl	te_take
.Ltmp308:
	.loc	1 98 11                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:98:11 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:194:5 ]
	str.w	r0, [r11, #296]
	.loc	1 99 16                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:99:16 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:194:5 ]
	mov	r0, r6
	mov	r1, r5
	bl	te_take
.Ltmp309:
	.loc	1 99 14                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:99:14 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:194:5 ]
	str.w	r0, [r11, #300]
	.loc	1 100 13                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:100:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:194:5 ]
	mov	r0, r6
	mov	r1, r5
	bl	te_take
.Ltmp310:
	.loc	1 100 11                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:100:11 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:194:5 ]
	str.w	r0, [r11, #304]
	.loc	1 101 13                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:101:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:194:5 ]
	mov	r0, r6
	mov	r1, r5
	bl	te_take
.Ltmp311:
	.loc	1 195 15                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:195:15
	cmp.w	r8, #0
.Ltmp312:
	.loc	1 101 11                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:101:11 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:194:5 ]
	str.w	r0, [r11, #308]
	@DEBUG_VALUE: layout_line:a <- [DW_OP_constu 88, DW_OP_minus, DW_OP_stack_value] $r7
	@DEBUG_VALUE: layout_line:ns <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: layout_line:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	mvn	r0, #1
.Ltmp313:
	.loc	1 195 15                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:195:15
	beq.w	.LBB5_4
.Ltmp314:
@ %bb.20:
	@DEBUG_VALUE: te_init:base <- $r8
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 15 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:15
	ldr	r1, [r7, #-76]
	ldr.w	r8, [sp, #20]                   @ 4-byte Reload
.Ltmp315:
	.loc	1 195 15 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:195:15
	cmp	r1, #0
	ldrd	r4, r10, [sp, #4]               @ 8-byte Folded Reload
	bne.w	.LBB5_4
.Ltmp316:
@ %bb.21:
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 196 52 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:196:52
	ldr.w	r5, [r9, #8]
.Ltmp317:
	@DEBUG_VALUE: te_init:cap <- undef
	@DEBUG_VALUE: align_region:p <- $r5
	@DEBUG_VALUE: align_region:cap <- undef
	@DEBUG_VALUE: align_region:u <- $r5
	@DEBUG_VALUE: align_region:v <- undef
	.loc	1 0 52                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:52
	movs	r0, #0
.Ltmp318:
	.loc	1 151 12 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:151:12 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:196:34 ]
	cbz	r5, .LBB5_24
.Ltmp319:
@ %bb.22:
	@DEBUG_VALUE: align_region:u <- $r5
	@DEBUG_VALUE: align_region:p <- $r5
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 0 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:196:34 ]
	add.w	r1, r5, #31
	bic	r2, r1, #31
.Ltmp320:
	@DEBUG_VALUE: align_region:v <- $r2
	.loc	1 196 0 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:196
	ldr.w	r1, [r9, #12]
.Ltmp321:
	@DEBUG_VALUE: te_init:cap <- $r1
	.loc	1 151 33                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:151:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:196:34 ]
	subs	r3, r2, r5
	.loc	1 151 12 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:151:12 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:196:34 ]
	cmp	r1, r3
	bhs	.LBB5_25
.Ltmp322:
@ %bb.23:
	@DEBUG_VALUE: align_region:v <- $r2
	@DEBUG_VALUE: align_region:u <- $r5
	@DEBUG_VALUE: align_region:p <- $r5
	@DEBUG_VALUE: te_init:cap <- $r1
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 12                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:12
	movs	r1, #0
.Ltmp323:
	.loc	1 151 12 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:151:12 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:196:34 ]
	b	.LBB5_26
.Ltmp324:
.LBB5_24:
	@DEBUG_VALUE: align_region:u <- $r5
	@DEBUG_VALUE: align_region:p <- $r5
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 12 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:12
	movs	r1, #0
	movs	r5, #0
.Ltmp325:
	.loc	1 151 12 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:151:12 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:196:34 ]
	b	.LBB5_26
.Ltmp326:
.LBB5_25:
	@DEBUG_VALUE: align_region:v <- $r2
	@DEBUG_VALUE: align_region:u <- $r5
	@DEBUG_VALUE: align_region:p <- $r5
	@DEBUG_VALUE: te_init:cap <- $r1
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 152 10                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:152:10 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:196:34 ]
	subs	r1, r1, r3
.Ltmp327:
	@DEBUG_VALUE: te_init:cap <- $r1
	.loc	1 0 10 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:10
	mov	r5, r2
.Ltmp328:
	@DEBUG_VALUE: align_region:v <- $r5
.LBB5_26:
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_init:cap <- $r1
	@DEBUG_VALUE: te_init:base <- $r5
	.loc	1 197 12 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:197:12
	strd	r5, r1, [r7, #-88]
	.loc	1 197 39                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:197:39
	strd	r0, r0, [r7, #-80]
	sub.w	r0, r7, #88
	.loc	1 198 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:198:5
	mov	r1, r11
.Ltmp329:
	mov	r2, r4
	mov	r3, r10
	bl	layout_map
.Ltmp330:
	.loc	1 199 15                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:199:15
	cmp	r5, #0
	mvn	r0, #1
	beq.w	.LBB5_4
.Ltmp331:
@ %bb.27:
	@DEBUG_VALUE: te_init:base <- $r5
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 15 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:15
	ldr	r1, [r7, #-76]
	.loc	1 199 15 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:199:15
	cmp	r1, #0
	bne.w	.LBB5_4
.Ltmp332:
@ %bb.28:
	@DEBUG_VALUE: te_init:base <- $r5
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 200 52 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:200:52
	ldr.w	r0, [r9, #16]
.Ltmp333:
	@DEBUG_VALUE: te_init:cap <- undef
	@DEBUG_VALUE: align_region:p <- $r0
	@DEBUG_VALUE: align_region:cap <- undef
	@DEBUG_VALUE: align_region:u <- $r0
	@DEBUG_VALUE: align_region:v <- undef
	.loc	1 151 12 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:151:12 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:200:34 ]
	cbz	r0, .LBB5_34
.Ltmp334:
@ %bb.29:
	@DEBUG_VALUE: align_region:u <- $r0
	@DEBUG_VALUE: align_region:p <- $r0
	@DEBUG_VALUE: te_init:base <- $r5
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 0 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:200:34 ]
	add.w	r1, r0, #31
	bic	r2, r1, #31
.Ltmp335:
	@DEBUG_VALUE: align_region:v <- $r2
	.loc	1 200 0 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:200
	ldr.w	r1, [r9, #20]
.Ltmp336:
	@DEBUG_VALUE: te_init:cap <- $r1
	.loc	1 151 33                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:151:33 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:200:34 ]
	subs	r3, r2, r0
	.loc	1 151 12 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:151:12 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:200:34 ]
	cmp	r1, r3
	bhs	.LBB5_31
.Ltmp337:
@ %bb.30:
	@DEBUG_VALUE: align_region:v <- $r2
	@DEBUG_VALUE: align_region:u <- $r0
	@DEBUG_VALUE: align_region:p <- $r0
	@DEBUG_VALUE: te_init:base <- $r5
	@DEBUG_VALUE: te_init:cap <- $r1
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 12                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:12
	movs	r1, #0
.Ltmp338:
	.loc	1 151 12 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:151:12 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:200:34 ]
	b	.LBB5_33
.Ltmp339:
.LBB5_31:
	@DEBUG_VALUE: te_init:base <- $r5
	@DEBUG_VALUE: te_init:cap <- $r1
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_init:cap <- undef
	@DEBUG_VALUE: te_init:base <- $r2
	.loc	1 201 15                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:201:15
	cbz	r2, .LBB5_34
.Ltmp340:
@ %bb.32:
	@DEBUG_VALUE: te_init:base <- $r2
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_init:base <- undef
	.loc	1 0 0 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0
	subs	r1, r1, r3
.Ltmp341:
	@DEBUG_VALUE: te_init:cap <- $r1
	mov	r0, r2
.Ltmp342:
.LBB5_33:
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 201 22 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:201:22
	add.w	r2, r1, #32
	.loc	1 201 38 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:201:38
	ldr	r3, [r7, #-112]
	.loc	1 201 15                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:201:15
	cmp	r2, r3
	bhs	.LBB5_36
.Ltmp343:
.LBB5_34:
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 15                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:15
	mvn	r0, #1
	.loc	1 201 15 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:201:15
	b	.LBB5_4
.Ltmp344:
	.loc	1 0 15 is_stmt 0                @ :0:15
.Ltmp345:
	.p2align	3
@ %bb.35:
.LCPI5_2:
	.long	0                               @ double 0
	.long	0
	.p2align	1
.LBB5_36:
.Ltmp346:
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 205 40                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:205:40
	vldr	d0, [r8]
	.loc	1 206 14                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:206:14
	vldr	s2, [r8, #44]
	.loc	1 205 33                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:205:33
	vadd.f64	d2, d0, d0
	.loc	1 206 14                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:206:14
	vcvt.f64.s32	d1, s2
	.loc	1 205 21                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:205:21
	vldr	d3, [r8, #16]
	.loc	1 202 12 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:202:12
	strd	r0, r1, [r11, #356]
	.loc	1 205 26 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:205:26
	vdiv.f64	d4, d3, d2
	.loc	1 208 31                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:208:31
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	.loc	1 207 24                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:207:24
	vldr	d6, [r8, #176]
	.loc	1 206 31 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:206:31
	vmul.f64	d5, d4, d1
.Ltmp347:
	@DEBUG_VALUE: te_init:dzd_al <- $d5
	.loc	1 205 14                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:205:14
	vstr	d4, [r11, #224]
	.loc	1 207 34                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:207:34
	vdiv.f64	d5, d6, d5
.Ltmp348:
	.loc	1 207 9 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:207:9
	vcvtp.s32.f64	s12, d5
	.loc	1 207 14                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:207:14
	vrintp.f64	d5, d5
	.loc	1 207 9                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:207:9
	vmov	r0, s12
.Ltmp349:
	@DEBUG_VALUE: te_init:k <- $r0
	.loc	1 208 13 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:208:13
	vcvt.s32.f64	s8, d5
	.loc	1 208 31 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:208:31
	subs	r1, r1, r0
	.loc	1 208 13 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:208:13
	vstr	s8, [r11, #264]
.Ltmp350:
	.loc	1 209 17                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:209:17
	cmp	r1, r0
.Ltmp351:
	.loc	1 208 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:208:26
	str.w	r1, [r11, #268]
.Ltmp352:
	.loc	1 209 17                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:209:17
	ble.w	.LBB5_3
.Ltmp353:
@ %bb.37:
	@DEBUG_VALUE: te_init:k <- $r0
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 211 41 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:211:41
	vmul.f64	d3, d3, d1
	.loc	1 215 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:215:25
	ldr.w	r1, [r11, #324]
	.loc	1 215 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:215:5
	mov	r0, r8
.Ltmp354:
	.loc	1 210 16                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:210:16
	vldr	d4, [r8, #32]
	.loc	1 211 53                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:211:53
	vdiv.f64	d2, d3, d2
	vldr	d9, .LCPI5_2
	.loc	1 210 22 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:210:22
	vadd.f64	d8, d4, d9
.Ltmp355:
	@DEBUG_VALUE: te_init:zd0 <- $d8
	.loc	1 211 22                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:211:22
	vadd.f64	d2, d2, d4
.Ltmp356:
	@DEBUG_VALUE: te_init:zd1 <- $d2
	.loc	1 214 27 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:214:27
	vdiv.f64	d0, d0, d1
	.loc	1 212 15 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:212:15
	vsub.f64	d10, d2, d8
.Ltmp357:
	@DEBUG_VALUE: te_init:dzd <- $d10
	.loc	1 213 30 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:213:30
	vldr	d2, [r8, #64]
.Ltmp358:
	.loc	1 213 45                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:213:45
	vdiv.f64	d2, d2, d10
	.loc	1 214 13 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:214:13
	vstr	d0, [r11, #256]
	.loc	1 213 20                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:213:20
	vrintx.f64	d2, d2
	.loc	1 213 13 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:213:13
	vcvt.s32.f64	s2, d2
	vstr	s2, [r11, #272]
	.loc	1 215 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:215:5
	bl	te_out_grid
.Ltmp359:
	.loc	1 216 51                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:216:51
	ldr.w	r9, [r11, #324]
	.loc	1 216 58 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:216:58
	vldmia	r9, {d0, d1}
	.loc	1 216 56                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:216:56
	vsub.f64	d0, d1, d0
	.loc	1 216 30                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:216:30
	vldr	d1, [r8, #72]
	.loc	1 216 45                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:216:45
	vdiv.f64	d0, d1, d0
	.loc	1 216 20                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:216:20
	vrintx.f64	d0, d0
	.loc	1 216 15                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:216:15
	vcvt.s32.f64	s0, d0
	.loc	1 216 13                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:216:13
	vstr	s0, [r11, #276]
	.loc	1 216 15                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:216:15
	vmov	r0, s0
.Ltmp360:
	.loc	1 217 21 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:217:21
	cmp	r0, #31
	bhi.w	.LBB5_3
.Ltmp361:
@ %bb.38:
	@DEBUG_VALUE: te_init:dzd <- $d10
	@DEBUG_VALUE: te_init:zd0 <- $d8
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_init:kmax <- -1073741824
	@DEBUG_VALUE: te_init:kmin <- 1073741824
	@DEBUG_VALUE: te_init:i <- 0
	.loc	1 219 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:219:5
	cmp	r4, #1
	blt	.LBB5_44
.Ltmp362:
@ %bb.39:
	@DEBUG_VALUE: te_init:i <- 0
	@DEBUG_VALUE: te_init:kmin <- 1073741824
	@DEBUG_VALUE: te_init:kmax <- -1073741824
	@DEBUG_VALUE: te_init:dzd <- $d10
	@DEBUG_VALUE: te_init:zd0 <- $d8
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	ldr.w	r12, [r11, #352]
	.loc	1 219 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:219:5
	lsrs	r0, r4, #2
	and	lr, r4, #3
	mov.w	r3, #0
	beq	.LBB5_45
.Ltmp363:
@ %bb.40:
	@DEBUG_VALUE: te_init:i <- 0
	@DEBUG_VALUE: te_init:kmin <- 1073741824
	@DEBUG_VALUE: te_init:kmax <- -1073741824
	@DEBUG_VALUE: te_init:dzd <- $d10
	@DEBUG_VALUE: te_init:zd0 <- $d8
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 219 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:219:5
	bic	r0, r0, #-536870912
	sub.w	r1, r9, #32
	sub.w	r2, r12, #16
	mov.w	r6, #-1073741824
	sub.w	r8, r3, r0, lsl #2
	mov.w	r0, #1073741824
.Ltmp364:
.LBB5_41:                               @ =>This Inner Loop Header: Depth=1
	@DEBUG_VALUE: te_init:dzd <- $d10
	@DEBUG_VALUE: te_init:zd0 <- $d8
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_init:kmax <- $r6
	@DEBUG_VALUE: te_init:kmin <- $r0
	@DEBUG_VALUE: te_init:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 18446744073709551584, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_stack_value] $r1, $r9
	.loc	1 220 31 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:31
	add.w	r4, r1, #32
.Ltmp365:
	.loc	1 219 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:219:5
	subs	r3, #4
.Ltmp366:
	.loc	1 220 31 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:31
	vldr	d0, [r1, #56]
	vldmia	r4, {d1, d2, d3}
	.loc	1 220 39                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:39
	vsub.f64	d1, d1, d8
	.loc	1 220 31                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:31
	adds	r1, #32
.Ltmp367:
	@DEBUG_VALUE: te_init:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 18446744073709551584, DW_OP_LLVM_arg 0, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 3, DW_OP_plus, DW_OP_stack_value] undef
	.loc	1 220 39                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:39
	vsub.f64	d2, d2, d8
	.loc	1 220 46                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:46
	vdiv.f64	d1, d1, d10
	vdiv.f64	d2, d2, d10
	.loc	1 220 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:25
	vrintx.f64	d1, d1
	.loc	1 220 39                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:39
	vsub.f64	d3, d3, d8
	.loc	1 220 20                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:20
	vcvt.s32.f64	s2, d1
	.loc	1 220 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:25
	vrintx.f64	d2, d2
	.loc	1 220 39                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:39
	vsub.f64	d0, d0, d8
	.loc	1 220 20                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:20
	vmov	r5, s2
	vcvt.s32.f64	s4, d2
	.loc	1 220 46                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:46
	vdiv.f64	d1, d3, d10
	.loc	1 220 18 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:18
	str	r5, [r2, #16]!
	.loc	1 220 46 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:46
	vdiv.f64	d0, d0, d10
.Ltmp368:
	.loc	1 221 22 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:221:22
	cmp	r0, r5
	it	ge
	movge	r0, r5
.Ltmp369:
	@DEBUG_VALUE: te_init:kmin <- $r0
	.loc	1 220 25 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:25
	vrintx.f64	d1, d1
.Ltmp370:
	.loc	1 222 22 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:222:22
	cmp	r6, r5
	it	gt
	movgt	r5, r6
.Ltmp371:
	@DEBUG_VALUE: te_init:kmax <- $r5
	@DEBUG_VALUE: te_init:kmax <- $r5
	@DEBUG_VALUE: te_init:kmax <- $r5
	.loc	1 220 20                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:20
	vmov	r6, s4
	.loc	1 220 18 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:18
	vstr	s4, [r2, #4]
	.loc	1 220 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:25
	vrintx.f64	d0, d0
	.loc	1 220 20                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:20
	vcvt.s32.f64	s2, d1
.Ltmp372:
	.loc	1 221 22 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:221:22
	cmp	r0, r6
	it	ge
	movge	r0, r6
.Ltmp373:
	@DEBUG_VALUE: te_init:kmin <- $r0
	.loc	1 222 22                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:222:22
	cmp	r5, r6
.Ltmp374:
	.loc	1 220 20 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:20
	vcvt.s32.f64	s0, d0
.Ltmp375:
	.loc	1 222 22 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:222:22
	it	le
	movle	r5, r6
.Ltmp376:
	@DEBUG_VALUE: te_init:kmax <- $r5
	.loc	1 220 20                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:20
	vmov	r6, s2
	.loc	1 220 18 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:18
	vstr	s2, [r2, #8]
.Ltmp377:
	.loc	1 221 22 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:221:22
	cmp	r0, r6
	it	ge
	movge	r0, r6
.Ltmp378:
	@DEBUG_VALUE: te_init:kmin <- $r0
	.loc	1 222 22                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:222:22
	cmp	r5, r6
	it	le
	movle	r5, r6
.Ltmp379:
	@DEBUG_VALUE: te_init:kmax <- $r5
	.loc	1 220 20 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:20
	vmov	r6, s0
.Ltmp380:
	.loc	1 221 22 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:221:22
	cmp	r0, r6
	it	ge
	movge	r0, r6
.Ltmp381:
	@DEBUG_VALUE: te_init:kmin <- $r0
	.loc	1 222 22                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:222:22
	cmp	r5, r6
	it	le
	movle	r5, r6
.Ltmp382:
	@DEBUG_VALUE: te_init:kmax <- $r5
	.loc	1 219 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:219:5
	cmp	r8, r3
.Ltmp383:
	.loc	1 220 18                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:18
	vstr	s0, [r2, #12]
.Ltmp384:
	.loc	1 222 22                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:222:22
	mov	r6, r5
.Ltmp385:
	@DEBUG_VALUE: te_init:kmax <- $r6
	@DEBUG_VALUE: te_init:kmax <- $r6
	@DEBUG_VALUE: te_init:kmax <- $r6
	@DEBUG_VALUE: te_init:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 18446744073709551584, DW_OP_LLVM_arg 0, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] undef
	.loc	1 219 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:219:5
	bne	.LBB5_41
.Ltmp386:
@ %bb.42:
	@DEBUG_VALUE: te_init:kmin <- $r0
	@DEBUG_VALUE: te_init:kmax <- $r6
	@DEBUG_VALUE: te_init:dzd <- $d10
	@DEBUG_VALUE: te_init:zd0 <- $d8
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	cmp.w	lr, #0
	beq	.LBB5_49
.Ltmp387:
@ %bb.43:
	@DEBUG_VALUE: te_init:kmin <- $r0
	@DEBUG_VALUE: te_init:kmax <- $r6
	@DEBUG_VALUE: te_init:dzd <- $d10
	@DEBUG_VALUE: te_init:zd0 <- $d8
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	rsbs	r3, r3, #0
	ldr.w	r8, [sp, #20]                   @ 4-byte Reload
	b	.LBB5_46
.Ltmp388:
.LBB5_44:
	@DEBUG_VALUE: te_init:i <- 0
	@DEBUG_VALUE: te_init:kmin <- 1073741824
	@DEBUG_VALUE: te_init:kmax <- -1073741824
	@DEBUG_VALUE: te_init:dzd <- $d10
	@DEBUG_VALUE: te_init:zd0 <- $d8
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	movs	r1, #1
	mov.w	r0, #1073741824
	movt	r1, #49152
	.loc	1 219 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:219:5
	b	.LBB5_51
.Ltmp389:
.LBB5_45:
	@DEBUG_VALUE: te_init:i <- 0
	@DEBUG_VALUE: te_init:kmin <- 1073741824
	@DEBUG_VALUE: te_init:kmax <- -1073741824
	@DEBUG_VALUE: te_init:dzd <- $d10
	@DEBUG_VALUE: te_init:zd0 <- $d8
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	mov.w	r0, #1073741824
	mov.w	r6, #-1073741824
.Ltmp390:
.LBB5_46:
	@DEBUG_VALUE: te_init:dzd <- $d10
	@DEBUG_VALUE: te_init:zd0 <- $d8
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_init:kmax <- $r6
	@DEBUG_VALUE: te_init:kmin <- $r0
	@DEBUG_VALUE: te_init:i <- $r3
	.loc	1 220 31                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:31
	add.w	r1, r9, r3, lsl #3
	vldr	d0, [r1]
	.loc	1 220 39                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:39
	vsub.f64	d0, d0, d8
	.loc	1 220 46                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:46
	vdiv.f64	d0, d0, d10
	.loc	1 220 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:25
	vrintx.f64	d0, d0
	.loc	1 220 20                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:20
	vcvt.s32.f64	s0, d0
	vmov	r1, s0
.Ltmp391:
	.loc	1 221 22 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:221:22
	cmp	r0, r1
	it	ge
	movge	r0, r1
.Ltmp392:
	@DEBUG_VALUE: te_init:kmin <- $r0
	.loc	1 222 22                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:222:22
	cmp	r6, r1
	it	le
	movle	r6, r1
.Ltmp393:
	@DEBUG_VALUE: te_init:kmax <- $r6
	@DEBUG_VALUE: te_init:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r3
	.loc	1 219 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:219:5
	cmp.w	lr, #1
.Ltmp394:
	.loc	1 220 18                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:18
	str.w	r1, [r12, r3, lsl #2]
.Ltmp395:
	.loc	1 219 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:219:5
	beq	.LBB5_50
.Ltmp396:
@ %bb.47:
	@DEBUG_VALUE: te_init:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r3
	@DEBUG_VALUE: te_init:kmin <- $r0
	@DEBUG_VALUE: te_init:kmax <- $r6
	@DEBUG_VALUE: te_init:dzd <- $d10
	@DEBUG_VALUE: te_init:zd0 <- $d8
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 219 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:219:26
	adds	r1, r3, #1
	@DEBUG_VALUE: te_init:kmax <- $r6
	@DEBUG_VALUE: te_init:kmin <- $r0
.Ltmp397:
	@DEBUG_VALUE: te_init:i <- $r1
	.loc	1 220 31 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:31
	add.w	r2, r9, r1, lsl #3
	vldr	d0, [r2]
	.loc	1 220 39                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:39
	vsub.f64	d0, d0, d8
	.loc	1 220 46                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:46
	vdiv.f64	d0, d0, d10
	.loc	1 220 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:25
	vrintx.f64	d0, d0
	.loc	1 220 20                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:20
	vcvt.s32.f64	s0, d0
	vmov	r2, s0
.Ltmp398:
	.loc	1 221 22 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:221:22
	cmp	r0, r2
	it	ge
	movge	r0, r2
.Ltmp399:
	@DEBUG_VALUE: te_init:kmin <- $r0
	.loc	1 222 22                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:222:22
	cmp	r6, r2
	it	le
	movle	r6, r2
.Ltmp400:
	@DEBUG_VALUE: te_init:kmax <- $r6
	@DEBUG_VALUE: te_init:i <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r3
	.loc	1 219 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:219:5
	cmp.w	lr, #2
.Ltmp401:
	.loc	1 220 18                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:18
	str.w	r2, [r12, r1, lsl #2]
.Ltmp402:
	.loc	1 219 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:219:5
	beq	.LBB5_50
.Ltmp403:
@ %bb.48:
	@DEBUG_VALUE: te_init:i <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r3
	@DEBUG_VALUE: te_init:kmin <- $r0
	@DEBUG_VALUE: te_init:kmax <- $r6
	@DEBUG_VALUE: te_init:dzd <- $d10
	@DEBUG_VALUE: te_init:zd0 <- $d8
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 219 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:219:26
	adds	r1, r3, #2
	@DEBUG_VALUE: te_init:kmax <- $r6
	@DEBUG_VALUE: te_init:kmin <- $r0
.Ltmp404:
	@DEBUG_VALUE: te_init:i <- $r1
	.loc	1 220 31 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:31
	add.w	r2, r9, r1, lsl #3
	vldr	d0, [r2]
	.loc	1 220 39                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:39
	vsub.f64	d0, d0, d8
	.loc	1 220 46                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:46
	vdiv.f64	d0, d0, d10
	.loc	1 220 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:25
	vrintx.f64	d0, d0
	.loc	1 220 20                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:20
	vcvt.s32.f64	s0, d0
	vmov	r2, s0
.Ltmp405:
	.loc	1 221 22 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:221:22
	cmp	r0, r2
	it	ge
	movge	r0, r2
.Ltmp406:
	@DEBUG_VALUE: te_init:kmin <- $r0
	.loc	1 222 22                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:222:22
	cmp	r6, r2
.Ltmp407:
	.loc	1 220 18                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:220:18
	str.w	r2, [r12, r1, lsl #2]
.Ltmp408:
	.loc	1 222 22                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:222:22
	it	le
	movle	r6, r2
.Ltmp409:
	@DEBUG_VALUE: te_init:i <- [DW_OP_plus_uconst 3, DW_OP_stack_value] undef
	.loc	1 0 22 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:22
	b	.LBB5_50
.Ltmp410:
.LBB5_49:
	@DEBUG_VALUE: te_init:kmin <- $r0
	@DEBUG_VALUE: te_init:kmax <- $r6
	@DEBUG_VALUE: te_init:dzd <- $d10
	@DEBUG_VALUE: te_init:zd0 <- $d8
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	ldr.w	r8, [sp, #20]                   @ 4-byte Reload
.Ltmp411:
.LBB5_50:
	@DEBUG_VALUE: te_init:kmin <- $r0
	@DEBUG_VALUE: te_init:dzd <- $d10
	@DEBUG_VALUE: te_init:zd0 <- $d8
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 224 36                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:224:36
	adds	r1, r6, #1
.Ltmp412:
.LBB5_51:
	@DEBUG_VALUE: te_init:dzd <- $d10
	@DEBUG_VALUE: te_init:zd0 <- $d8
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 224 19 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:224:19
	ldr.w	r2, [r11, #272]
	.loc	1 224 28 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:224:28
	cmp	r0, r2
	mvn	r0, #2
	blt.w	.LBB5_4
.Ltmp413:
@ %bb.52:
	@DEBUG_VALUE: te_init:dzd <- $d10
	@DEBUG_VALUE: te_init:zd0 <- $d8
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 28                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:28
	add	r1, r2
	.loc	1 224 28 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:224:28
	ldr	r2, [sp, #16]                   @ 4-byte Reload
	cmp	r1, r2
	bge.w	.LBB5_4
.Ltmp414:
@ %bb.53:
	@DEBUG_VALUE: te_init:dzd <- $d10
	@DEBUG_VALUE: te_init:zd0 <- $d8
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_init:i <- 0
	.loc	1 225 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:5
	cmp.w	r10, #1
	blt.w	.LBB5_62
.Ltmp415:
@ %bb.54:
	@DEBUG_VALUE: te_init:i <- 0
	@DEBUG_VALUE: te_init:dzd <- $d10
	@DEBUG_VALUE: te_init:zd0 <- $d8
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	vldr	s0, [r8, #40]
	.loc	1 225 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:5
	cmp.w	r10, #4
	vcvt.f64.s32	d0, s0
	ldr.w	r0, [r11, #328]
	and	r1, r10, #3
	bhs	.LBB5_56
.Ltmp416:
@ %bb.55:
	@DEBUG_VALUE: te_init:i <- 0
	@DEBUG_VALUE: te_init:dzd <- $d10
	@DEBUG_VALUE: te_init:zd0 <- $d8
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	movs	r2, #0
	.loc	1 225 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:5
	b	.LBB5_59
.Ltmp417:
.LBB5_56:
	@DEBUG_VALUE: te_init:i <- 0
	@DEBUG_VALUE: te_init:dzd <- $d10
	@DEBUG_VALUE: te_init:zd0 <- $d8
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	movw	r2, #65532
	.loc	1 225 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:5
	sub.w	r6, r0, #32
	vmov.f64	d1, #4.000000e+00
	movt	r2, #32767
	and.w	r3, r10, r2
	movs	r2, #0
	vldr	d2, .LCPI5_0
.Ltmp418:
.LBB5_57:                               @ =>This Inner Loop Header: Depth=1
	@DEBUG_VALUE: te_init:dzd <- $d10
	@DEBUG_VALUE: te_init:zd0 <- $d8
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_init:i <- $r2
	.loc	1 225 51                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:51
	vsub.f64	d3, d2, d0
	.loc	1 225 41 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:41
	adds	r5, r2, #1
	.loc	1 225 80                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:80
	vldr	d4, [r8, #24]
	.loc	1 225 73                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:73
	vdiv.f64	d3, d3, d4
	.loc	1 225 41                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:41
	vmov	s8, r5
	adds	r5, r2, #2
	.loc	1 225 38                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:38
	vstr	d3, [r6, #32]
.Ltmp419:
	@DEBUG_VALUE: te_init:i <- [DW_OP_constu 1, DW_OP_or, DW_OP_stack_value] $r2
	.loc	1 225 41                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:41
	vcvt.f64.u32	d4, s8
	.loc	1 225 26 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:26
	vadd.f64	d2, d2, d1
	.loc	1 225 51 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:51
	vsub.f64	d3, d4, d0
	.loc	1 225 80                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:80
	vldr	d4, [r8, #24]
	.loc	1 225 73 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:73
	vdiv.f64	d3, d3, d4
	.loc	1 225 41 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:41
	vmov	s8, r5
	adds	r5, r2, #3
	.loc	1 225 38                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:38
	vstr	d3, [r6, #40]
.Ltmp420:
	@DEBUG_VALUE: te_init:i <- [DW_OP_constu 2, DW_OP_or, DW_OP_stack_value] $r2
	.loc	1 225 26 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:26
	adds	r2, #4
.Ltmp421:
	@DEBUG_VALUE: te_init:i <- $r2
	.loc	1 225 41 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:41
	vcvt.f64.u32	d4, s8
.Ltmp422:
	.loc	1 225 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:5
	cmp	r3, r2
.Ltmp423:
	.loc	1 225 51 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:51
	vsub.f64	d3, d4, d0
	.loc	1 225 80                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:80
	vldr	d4, [r8, #24]
	.loc	1 225 73                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:73
	vdiv.f64	d3, d3, d4
	.loc	1 225 41                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:41
	vmov	s8, r5
	.loc	1 225 38 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:38
	add.w	r5, r6, #32
	.loc	1 225 38                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:38
	vstr	d3, [r6, #48]
.Ltmp424:
	@DEBUG_VALUE: te_init:i <- [DW_OP_constu 3, DW_OP_or, DW_OP_stack_value] $r2
	.loc	1 225 41 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:41
	vcvt.f64.u32	d4, s8
	.loc	1 225 51                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:51
	vsub.f64	d3, d4, d0
	.loc	1 225 80                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:80
	vldr	d4, [r8, #24]
	.loc	1 225 73 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:73
	vdiv.f64	d3, d3, d4
	.loc	1 225 38 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:38
	vstr	d3, [r6, #56]
	mov	r6, r5
.Ltmp425:
	.loc	1 225 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:5
	bne	.LBB5_57
.Ltmp426:
@ %bb.58:
	@DEBUG_VALUE: te_init:i <- [DW_OP_constu 3, DW_OP_or, DW_OP_stack_value] $r2
	@DEBUG_VALUE: te_init:dzd <- $d10
	@DEBUG_VALUE: te_init:zd0 <- $d8
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	cbz	r1, .LBB5_62
.Ltmp427:
.LBB5_59:
	@DEBUG_VALUE: te_init:dzd <- $d10
	@DEBUG_VALUE: te_init:zd0 <- $d8
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_init:i <- $r2
	.loc	1 225 41                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:41
	vmov	s2, r2
	.loc	1 225 30 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:30
	add.w	r3, r0, r2, lsl #3
	.loc	1 225 80                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:80
	vldr	d2, [r8, #24]
.Ltmp428:
	.loc	1 225 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:5
	cmp	r1, #1
.Ltmp429:
	.loc	1 225 41                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:41
	vcvt.f64.u32	d1, s2
	.loc	1 225 51                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:51
	vsub.f64	d1, d1, d0
	.loc	1 225 73 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:73
	vdiv.f64	d1, d1, d2
	.loc	1 225 38 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:38
	vstr	d1, [r3]
.Ltmp430:
	@DEBUG_VALUE: te_init:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r2
	.loc	1 225 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:5
	beq	.LBB5_62
.Ltmp431:
@ %bb.60:
	@DEBUG_VALUE: te_init:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r2
	@DEBUG_VALUE: te_init:dzd <- $d10
	@DEBUG_VALUE: te_init:zd0 <- $d8
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 225 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:26
	adds	r3, r2, #1
.Ltmp432:
	@DEBUG_VALUE: te_init:i <- $r3
	.loc	1 225 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:5
	cmp	r1, #2
.Ltmp433:
	.loc	1 225 41 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:41
	vmov	s2, r3
	.loc	1 225 80                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:80
	vldr	d2, [r8, #24]
	.loc	1 225 30                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:30
	add.w	r3, r0, r3, lsl #3
.Ltmp434:
	.loc	1 225 41                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:41
	vcvt.f64.u32	d1, s2
	.loc	1 225 51                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:51
	vsub.f64	d1, d1, d0
	.loc	1 225 73 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:73
	vdiv.f64	d1, d1, d2
	.loc	1 225 38 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:38
	vstr	d1, [r3]
.Ltmp435:
	@DEBUG_VALUE: te_init:i <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r2
	.loc	1 225 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:5
	beq	.LBB5_62
.Ltmp436:
@ %bb.61:
	@DEBUG_VALUE: te_init:i <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r2
	@DEBUG_VALUE: te_init:dzd <- $d10
	@DEBUG_VALUE: te_init:zd0 <- $d8
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 225 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:26
	adds	r1, r2, #2
.Ltmp437:
	@DEBUG_VALUE: te_init:i <- $r1
	.loc	1 225 41 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:41
	vmov	s2, r1
	.loc	1 225 30                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:30
	add.w	r0, r0, r1, lsl #3
	.loc	1 225 41                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:41
	vcvt.f64.u32	d1, s2
	.loc	1 225 51                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:51
	vsub.f64	d0, d1, d0
	.loc	1 225 80                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:80
	vldr	d1, [r8, #24]
	.loc	1 225 73 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:73
	vdiv.f64	d0, d0, d1
	.loc	1 225 38 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:225:38
	vstr	d0, [r0]
.Ltmp438:
	@DEBUG_VALUE: te_init:i <- [DW_OP_plus_uconst 3, DW_OP_stack_value] undef
.LBB5_62:
	@DEBUG_VALUE: te_init:dzd <- $d10
	@DEBUG_VALUE: te_init:zd0 <- $d8
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 38                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:38
	mov	r4, r8
	add.w	r8, sp, #24
	.loc	1 229 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:229:5
	mov	r0, r4
	mov	r1, r8
	bl	lpf_kernel
.Ltmp439:
	.loc	1 230 18 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:230:18
	ldr.w	r9, [r4, #48]
.Ltmp440:
	@DEBUG_VALUE: te_init:i <- 0
	@DEBUG_VALUE: te_init:half <- undef
	.loc	1 231 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:231:5
	cmp.w	r9, #1
	blt	.LBB5_65
.Ltmp441:
@ %bb.63:
	@DEBUG_VALUE: te_init:i <- 0
	@DEBUG_VALUE: te_init:dzd <- $d10
	@DEBUG_VALUE: te_init:zd0 <- $d8
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	ldr	r1, [sp, #20]                   @ 4-byte Reload
	sub.w	r0, r9, #1
	vldr	d1, .LCPI5_1
	add.w	r0, r0, r0, lsr #31
	vldr	d0, [r1, #8]
	asrs	r6, r0, #1
.Ltmp442:
	@DEBUG_VALUE: te_init:half <- $r6
	.loc	1 231 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:231:5
	sub.w	r0, r8, #8
	vmul.f64	d10, d0, d1
.Ltmp443:
	.loc	1 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	vldr	d11, [r1]
	ldr.w	r1, [r11, #288]
	.loc	1 231 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:231:5
	sub.w	r5, r1, #8
.Ltmp444:
.LBB5_64:                               @ =>This Inner Loop Header: Depth=1
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_init:i <- [DW_OP_LLVM_arg 0, DW_OP_LLVM_arg 0, DW_OP_minus, DW_OP_consts 18446744073709551615, DW_OP_div, DW_OP_stack_value] undef
	.loc	1 232 42                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:232:42
	vmov	s0, r6
	.loc	1 233 40                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:233:40
	add.w	r8, r0, #8
	.loc	1 232 42 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:232:42
	vcvt.f64.s32	d0, s0
	.loc	1 232 40 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:232:40
	vmul.f64	d0, d10, d0
	.loc	1 232 61                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:232:61
	vdiv.f64	d8, d0, d11
.Ltmp445:
	@DEBUG_VALUE: te_init:w <- $d8
	.loc	1 233 40 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:233:40
	vldr	d0, [r0, #8]
	.loc	1 233 38 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:233:38
	vadd.f64	d12, d0, d0
	.loc	1 233 47                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:233:47
	vmov.f64	d0, d8
	bl	cos
.Ltmp446:
	.loc	1 233 45 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:233:45
	vmul.f64	d0, d12, d0
	.loc	1 233 22 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:233:22
	add.w	r10, r5, #8
	.loc	1 233 24                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:233:24
	vcvt.f32.f64	s0, d0
	.loc	1 233 22                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:233:22
	vstr	s0, [r5, #8]
	.loc	1 234 51 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:234:51
	vmov.f64	d0, d8
	bl	sin
.Ltmp447:
	.loc	1 234 49 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:234:49
	vmul.f64	d0, d12, d0
.Ltmp448:
	.loc	1 231 19 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:231:19
	subs.w	r9, r9, #1
	sub.w	r6, r6, #1
	mov	r0, r8
.Ltmp449:
	.loc	1 234 28                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:234:28
	vcvt.f32.f64	s0, d0
	.loc	1 234 26 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:234:26
	vstr	s0, [r5, #12]
.Ltmp450:
	@DEBUG_VALUE: te_init:i <- [DW_OP_LLVM_arg 0, DW_OP_LLVM_arg 0, DW_OP_minus, DW_OP_consts 18446744073709551615, DW_OP_div, DW_OP_consts 1, DW_OP_plus, DW_OP_stack_value] undef
	.loc	1 0 26                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:26
	mov	r5, r10
.Ltmp451:
	.loc	1 231 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:231:5
	bne	.LBB5_64
.Ltmp452:
.LBB5_65:
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_init:k <- 0
	.loc	1 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	ldr	r4, [sp, #12]                   @ 4-byte Reload
.Ltmp453:
	.loc	1 236 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:236:5
	cmp	r4, #1
	blt	.LBB5_68
.Ltmp454:
@ %bb.66:
	@DEBUG_VALUE: te_init:k <- 0
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	vldr	d1, .LCPI5_1
	vmov.f64	d12, #1.000000e+00
	vldr	d0, [r0, #8]
	vmul.f64	d10, d0, d1
	vldr	d11, [r0]
	ldr.w	r0, [r11, #284]
	.loc	1 236 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:236:5
	sub.w	r5, r0, #8
.Ltmp455:
.LBB5_67:                               @ =>This Inner Loop Header: Depth=1
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_init:k <- [DW_OP_LLVM_arg 0, DW_OP_LLVM_arg 0, DW_OP_minus, DW_OP_consts 18446744073709551615, DW_OP_div, DW_OP_stack_value] undef
	.loc	1 237 40                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:237:40
	vmul.f64	d0, d10, d9
	.loc	1 237 52 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:237:52
	vdiv.f64	d8, d0, d11
.Ltmp456:
	@DEBUG_VALUE: te_init:w <- $d8
	.loc	1 238 34 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:238:34
	vmov.f64	d0, d8
	bl	cos
.Ltmp457:
	.loc	1 238 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:238:25
	vcvt.f32.f64	s0, d0
	.loc	1 238 23 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:238:23
	add.w	r6, r5, #8
	vstr	s0, [r5, #8]
	.loc	1 239 38 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:239:38
	vmov.f64	d0, d8
	bl	sin
.Ltmp458:
	.loc	1 236 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:236:26
	vadd.f64	d9, d9, d12
.Ltmp459:
	@DEBUG_VALUE: te_init:k <- [DW_OP_LLVM_arg 0, DW_OP_LLVM_arg 0, DW_OP_minus, DW_OP_consts 18446744073709551615, DW_OP_div, DW_OP_consts 1, DW_OP_plus, DW_OP_stack_value] undef
	.loc	1 236 19                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:236:19
	subs	r4, #1
.Ltmp460:
	.loc	1 239 29                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:239:29
	vcvt.f32.f64	s0, d0
	.loc	1 239 27 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:239:27
	vstr	s0, [r5, #12]
	mov	r5, r6
.Ltmp461:
	.loc	1 236 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:236:5
	bne	.LBB5_67
.Ltmp462:
.LBB5_68:
	@DEBUG_VALUE: te_init:nl <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_init:i <- 0
	.loc	1 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	ldr.w	r12, [sp, #8]                   @ 4-byte Reload
.Ltmp463:
	@DEBUG_VALUE: te_init:nl <- $r12
	.loc	1 241 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:241:5
	cmp	r0, #1
	blt.w	.LBB5_78
.Ltmp464:
@ %bb.69:
	@DEBUG_VALUE: te_init:nl <- $r12
	@DEBUG_VALUE: te_init:i <- 0
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	mov	r1, r0
	ldr.w	lr, [r11, #332]
	ldrd	r4, r2, [r11, #336]
	ldr.w	r8, [r11, #344]
	.loc	1 241 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:241:5
	lsrs	r0, r0, #2
	and	r9, r1, #3
	mov.w	r5, #0
	beq	.LBB5_74
.Ltmp465:
@ %bb.70:
	@DEBUG_VALUE: te_init:nl <- $r12
	@DEBUG_VALUE: te_init:i <- 0
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 241 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:241:5
	bic	r0, r0, #-536870912
	str.w	r9, [sp, #12]                   @ 4-byte Spill
	sub.w	r3, lr, #64
	movs	r6, #0
	sub.w	r9, r5, r0, lsl #2
	movs	r0, #0
	ldr.w	r10, [sp, #20]                  @ 4-byte Reload
	str.w	lr, [sp, #16]                   @ 4-byte Spill
.Ltmp466:
.LBB5_71:                               @ =>This Inner Loop Header: Depth=1
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_init:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 18446744073709551552, DW_OP_LLVM_arg 1, DW_OP_plus_uconst 16, DW_OP_deref, DW_OP_plus, DW_OP_minus, DW_OP_consts 64, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_stack_value] $r3, $sp
	.loc	1 242 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:242:25
	adds	r1, r2, r0
	.loc	1 243 24                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:243:24
	add.w	r12, r4, r0
	.loc	1 242 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:242:25
	str	r5, [r3, #64]!
.Ltmp467:
	.loc	1 244 18                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:244:18
	add.w	lr, r8, r0
	.loc	1 242 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:242:25
	strd	r5, r5, [r3, #8]
	str	r5, [r3, #4]
.Ltmp468:
	.loc	1 241 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:241:5
	subs	r6, #4
.Ltmp469:
	.loc	1 243 40                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:243:40
	str	r5, [r2, r0]
.Ltmp470:
	.loc	1 241 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:241:5
	cmp	r9, r6
.Ltmp471:
	.loc	1 243 40                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:243:40
	str	r5, [r1, #4]
	.loc	1 243 24                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:243:24
	str	r5, [r4, r0]
.Ltmp472:
	.loc	1 241 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:241:5
	add.w	r0, r0, #32
.Ltmp473:
	.loc	1 243 24                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:243:24
	str.w	r5, [r12, #4]
	.loc	1 244 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:244:25
	vldr	d0, [r10, #8]
	.loc	1 244 18 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:244:18
	vstr	d0, [lr]
.Ltmp474:
	@DEBUG_VALUE: te_init:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 18446744073709551552, DW_OP_LLVM_arg 1, DW_OP_plus_uconst 16, DW_OP_deref, DW_OP_plus, DW_OP_minus, DW_OP_consts 64, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 1, DW_OP_plus, DW_OP_stack_value] $r3, $sp
	.loc	1 242 25 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:242:25
	strd	r5, r5, [r3, #24]
	strd	r5, r5, [r3, #16]
	.loc	1 243 40                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:243:40
	strd	r5, r5, [r1, #8]
	.loc	1 243 24                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:243:24
	strd	r5, r5, [r12, #8]
	.loc	1 244 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:244:25
	vldr	d0, [r10, #8]
	.loc	1 244 18 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:244:18
	vstr	d0, [lr, #8]
.Ltmp475:
	@DEBUG_VALUE: te_init:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 18446744073709551552, DW_OP_LLVM_arg 1, DW_OP_plus_uconst 16, DW_OP_deref, DW_OP_plus, DW_OP_minus, DW_OP_consts 64, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 2, DW_OP_plus, DW_OP_stack_value] $r3, $sp
	.loc	1 242 25 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:242:25
	strd	r5, r5, [r3, #32]
	strd	r5, r5, [r3, #40]
	.loc	1 243 40                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:243:40
	strd	r5, r5, [r1, #16]
	.loc	1 243 24                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:243:24
	strd	r5, r5, [r12, #16]
	.loc	1 244 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:244:25
	vldr	d0, [r10, #8]
	.loc	1 244 18 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:244:18
	vstr	d0, [lr, #16]
.Ltmp476:
	@DEBUG_VALUE: te_init:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 18446744073709551552, DW_OP_LLVM_arg 1, DW_OP_plus_uconst 16, DW_OP_deref, DW_OP_plus, DW_OP_minus, DW_OP_consts 64, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 3, DW_OP_plus, DW_OP_stack_value] $r3, $sp
	.loc	1 242 25 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:242:25
	strd	r5, r5, [r3, #48]
	strd	r5, r5, [r3, #56]
	.loc	1 243 40                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:243:40
	strd	r5, r5, [r1, #24]
	.loc	1 243 24                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:243:24
	strd	r5, r5, [r12, #24]
	.loc	1 244 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:244:25
	vldr	d0, [r10, #8]
	.loc	1 244 18 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:244:18
	vstr	d0, [lr, #24]
.Ltmp477:
	@DEBUG_VALUE: te_init:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 18446744073709551552, DW_OP_LLVM_arg 1, DW_OP_plus_uconst 16, DW_OP_deref, DW_OP_plus, DW_OP_minus, DW_OP_consts 64, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r3, $sp
	.loc	1 241 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:241:5
	bne	.LBB5_71
.Ltmp478:
@ %bb.72:
	@DEBUG_VALUE: te_init:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 18446744073709551552, DW_OP_LLVM_arg 1, DW_OP_plus_uconst 16, DW_OP_deref, DW_OP_plus, DW_OP_minus, DW_OP_consts 64, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r3, $sp
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	ldr.w	r9, [sp, #12]                   @ 4-byte Reload
	ldr.w	r12, [sp, #8]                   @ 4-byte Reload
	.loc	1 241 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:241:5
	cmp.w	r9, #0
	ldr.w	lr, [sp, #16]                   @ 4-byte Reload
	beq	.LBB5_78
.Ltmp479:
@ %bb.73:
	@DEBUG_VALUE: te_init:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 18446744073709551552, DW_OP_LLVM_arg 1, DW_OP_plus_uconst 16, DW_OP_deref, DW_OP_plus, DW_OP_minus, DW_OP_consts 64, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r3, $sp
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	rsbs	r0, r6, #0
	b	.LBB5_75
.Ltmp480:
.LBB5_74:
	@DEBUG_VALUE: te_init:nl <- $r12
	@DEBUG_VALUE: te_init:i <- 0
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	movs	r0, #0
.Ltmp481:
.LBB5_75:
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_init:i <- $r0
	.loc	1 242 27                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:242:27
	lsls	r1, r0, #4
.Ltmp482:
	.loc	1 241 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:241:5
	cmp.w	r9, #1
.Ltmp483:
	.loc	1 242 27                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:242:27
	add.w	r3, lr, r0, lsl #4
	.loc	1 242 25 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:242:25
	str.w	r5, [lr, r1]
	.loc	1 243 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:243:26
	add.w	r1, r2, r0, lsl #3
	.loc	1 242 25 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:242:25
	strd	r5, r5, [r3, #4]
	str	r5, [r3, #12]
	.loc	1 243 40                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:243:40
	str	r5, [r1, #4]
	.loc	1 243 9 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:243:9
	add.w	r1, r4, r0, lsl #3
	.loc	1 243 40                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:243:40
	str.w	r5, [r2, r0, lsl #3]
	.loc	1 243 24 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:243:24
	str	r5, [r1, #4]
	.loc	1 244 25 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:244:25
	ldr	r1, [sp, #20]                   @ 4-byte Reload
	.loc	1 243 24 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:243:24
	str.w	r5, [r4, r0, lsl #3]
	.loc	1 244 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:244:25
	vldr	d0, [r1, #8]
	.loc	1 244 9 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:244:9
	add.w	r1, r8, r0, lsl #3
	.loc	1 244 18                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:244:18
	vstr	d0, [r1]
.Ltmp484:
	@DEBUG_VALUE: te_init:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r0
	.loc	1 241 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:241:5
	beq	.LBB5_78
.Ltmp485:
@ %bb.76:
	@DEBUG_VALUE: te_init:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r0
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 241 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:241:26
	adds	r3, r0, #1
.Ltmp486:
	@DEBUG_VALUE: te_init:i <- $r3
	.loc	1 0 26 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:26
	movs	r1, #0
.Ltmp487:
	.loc	1 242 27                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:242:27
	lsls	r6, r3, #4
.Ltmp488:
	.loc	1 241 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:241:5
	cmp.w	r9, #2
.Ltmp489:
	.loc	1 242 27                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:242:27
	add.w	r5, lr, r3, lsl #4
	.loc	1 242 25 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:242:25
	str.w	r1, [lr, r6]
	.loc	1 243 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:243:26
	add.w	r6, r2, r3, lsl #3
	.loc	1 242 25 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:242:25
	strd	r1, r1, [r5, #4]
	str	r1, [r5, #12]
	.loc	1 243 40                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:243:40
	str	r1, [r6, #4]
	.loc	1 243 9 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:243:9
	add.w	r6, r4, r3, lsl #3
	.loc	1 243 40                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:243:40
	str.w	r1, [r2, r3, lsl #3]
	.loc	1 243 24 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:243:24
	str.w	r1, [r4, r3, lsl #3]
	.loc	1 244 9 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:244:9
	add.w	r3, r8, r3, lsl #3
.Ltmp490:
	.loc	1 243 24 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:243:24
	str	r1, [r6, #4]
	.loc	1 244 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:244:25
	ldr	r6, [sp, #20]                   @ 4-byte Reload
	vldr	d0, [r6, #8]
	.loc	1 244 18 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:244:18
	vstr	d0, [r3]
.Ltmp491:
	@DEBUG_VALUE: te_init:i <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r0
	.loc	1 241 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:241:5
	beq	.LBB5_78
.Ltmp492:
@ %bb.77:
	@DEBUG_VALUE: te_init:i <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r0
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 241 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:241:26
	adds	r0, #2
.Ltmp493:
	@DEBUG_VALUE: te_init:i <- $r0
	.loc	1 242 27                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:242:27
	lsls	r3, r0, #4
	add.w	r6, lr, r0, lsl #4
	.loc	1 242 25 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:242:25
	str.w	r1, [lr, r3]
	.loc	1 243 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:243:26
	add.w	r3, r2, r0, lsl #3
	.loc	1 242 25 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:242:25
	strd	r1, r1, [r6, #4]
	str	r1, [r6, #12]
	.loc	1 243 40                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:243:40
	str.w	r1, [r2, r0, lsl #3]
	.loc	1 243 9 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:243:9
	add.w	r2, r4, r0, lsl #3
	.loc	1 243 40                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:243:40
	str	r1, [r3, #4]
	.loc	1 243 24 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:243:24
	str.w	r1, [r4, r0, lsl #3]
	.loc	1 244 9 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:244:9
	add.w	r0, r8, r0, lsl #3
.Ltmp494:
	.loc	1 243 24 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:243:24
	str	r1, [r2, #4]
	.loc	1 244 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:244:25
	ldr	r1, [sp, #20]                   @ 4-byte Reload
	vldr	d0, [r1, #8]
	.loc	1 244 18 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:244:18
	vstr	d0, [r0]
.Ltmp495:
	@DEBUG_VALUE: te_init:i <- [DW_OP_plus_uconst 3, DW_OP_stack_value] undef
.LBB5_78:
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: te_init:i <- 0
	.loc	1 246 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:246:5
	cmp.w	r12, #1
	blt	.LBB5_80
.Ltmp496:
@ %bb.79:
	@DEBUG_VALUE: te_init:i <- 0
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	ldr.w	r0, [r11, #320]
	.loc	1 246 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:246:5
	lsl.w	r2, r12, #3
.Ltmp497:
	.loc	1 246 38                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:246:38
	movs	r1, #0
	bl	memset
.Ltmp498:
	@DEBUG_VALUE: te_init:i <- undef
.LBB5_80:
	@DEBUG_VALUE: te_init:nz <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: te_init:nd <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_init:ns <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: te_init:c <- $r11
	@DEBUG_VALUE: te_init:mem <- [DW_OP_plus_uconst 8] [$r7+0]
	.loc	1 0 38 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:38
	movs	r0, #0
	movs	r1, #1
	.loc	1 247 13 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:247:13
	strd	r0, r1, [r11, #212]
	b.w	.LBB5_4
.Ltmp499:
	.loc	1 0 13 is_stmt 0                @ :0:13
.Ltmp500:
	.p2align	3
@ %bb.81:
.LCPI5_0:
	.long	0                               @ double 0
	.long	0
.LCPI5_1:
	.long	1413754136                      @ double -6.2831853071795862
	.long	3222872571
.Lfunc_end5:
	.size	te_init, .Lfunc_end5-te_init
	.cfi_endproc
	.fnend
                                        @ -- End function
	.section	.text.lpf_kernel,"ax",%progbits
	.p2align	3                               @ -- Begin function lpf_kernel
	.type	lpf_kernel,%function
	.code	16
	.thumb_func
lpf_kernel:                             @ @lpf_kernel
.Lfunc_begin6:
	.loc	1 158 0 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:158:0
	.fnstart
	.cfi_startproc
@ %bb.0:
	@DEBUG_VALUE: lpf_kernel:g <- $r0
	@DEBUG_VALUE: lpf_kernel:h <- $r1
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
	.save	{r8}
	str	r8, [sp, #-4]!
	.cfi_offset r8, -24
	.vsave	{d8, d9, d10, d11, d12, d13, d14, d15}
	vpush	{d8, d9, d10, d11, d12, d13, d14, d15}
	.cfi_offset d15, -32
	.cfi_offset d14, -40
	.cfi_offset d13, -48
	.cfi_offset d12, -56
	.cfi_offset d11, -64
	.cfi_offset d10, -72
	.cfi_offset d9, -80
	.cfi_offset d8, -88
.Ltmp501:
	.loc	1 159 16 prologue_end           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:159:16
	ldr	r5, [r0, #48]
.Ltmp502:
	@DEBUG_VALUE: lpf_kernel:n <- $r5
	@DEBUG_VALUE: lpf_kernel:sum <- 0.000000e+00
	@DEBUG_VALUE: lpf_kernel:i <- 0
	.loc	1 161 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:161:5
	cmp	r5, #1
	@DEBUG_VALUE: lpf_kernel:h <- $r1
	blt.w	.LBB6_19
.Ltmp503:
@ %bb.1:
	@DEBUG_VALUE: lpf_kernel:i <- 0
	@DEBUG_VALUE: lpf_kernel:sum <- 0.000000e+00
	@DEBUG_VALUE: lpf_kernel:n <- $r5
	@DEBUG_VALUE: lpf_kernel:h <- $r1
	@DEBUG_VALUE: lpf_kernel:g <- $r0
	.loc	1 160 37 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:160:37
	vldr	d0, [r0]
	vmov.f64	d9, #5.000000e-01
	mov	r8, r1
.Ltmp504:
	@DEBUG_VALUE: lpf_kernel:h <- $r8
	.loc	1 0 37                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:37
	vmov.f64	d13, #1.000000e+00
.Ltmp505:
	.loc	1 161 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:161:5
	sub.w	r4, r1, #8
	mov	r6, r5
.Ltmp506:
	.loc	1 160 20                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:160:20
	vldr	d1, [r0, #56]
	subs	r0, r5, #1
.Ltmp507:
	@DEBUG_VALUE: lpf_kernel:g <- [DW_OP_LLVM_entry_value 1] $r0
	.loc	1 0 20 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:20
	vmov	s4, r0
	.loc	1 160 32                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:160:32
	vdiv.f64	d0, d1, d0
.Ltmp508:
	@DEBUG_VALUE: lpf_kernel:fc <- $d0
	.loc	1 0 32                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:32
	vcvt.f64.u32	d2, s4
	vadd.f64	d11, d0, d0
	vmov	s0, r5
.Ltmp509:
	vmul.f64	d10, d2, d9
	vcvt.f64.u32	d14, s0
	vldr	d12, .LCPI6_0
	vldr	d15, .LCPI6_3
.Ltmp510:
	.p2align	3
.LBB6_2:                                @ =>This Inner Loop Header: Depth=1
	@DEBUG_VALUE: lpf_kernel:g <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: lpf_kernel:h <- $r8
	@DEBUG_VALUE: lpf_kernel:sum <- 0.000000e+00
	@DEBUG_VALUE: lpf_kernel:n <- $r5
	@DEBUG_VALUE: lpf_kernel:i <- [DW_OP_LLVM_arg 0, DW_OP_LLVM_arg 1, DW_OP_minus, DW_OP_consts 18446744073709551615, DW_OP_div, DW_OP_stack_value] $r6, $r5
	.loc	1 162 30 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:162:30
	vsub.f64	d0, d12, d10
.Ltmp511:
	@DEBUG_VALUE: k <- $d0
	.loc	1 163 44                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:163:44
	vldr	d1, .LCPI6_1
	.loc	1 163 29                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:163:29
	vmul.f64	d0, d11, d0
.Ltmp512:
	@DEBUG_VALUE: x <- $d0
	.loc	1 163 44                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:163:44
	vmul.f64	d1, d0, d1
	.loc	1 163 47                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:163:47
	vcmp.f64	d0, #0
	vmrs	APSR_nzcv, fpscr
	vldr	d0, .LCPI6_2
.Ltmp513:
	vseleq.f64	d8, d0, d1
.Ltmp514:
	@DEBUG_VALUE: y <- $d8
	.loc	1 164 23                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:164:23
	vmov.f64	d0, d8
	bl	sin
.Ltmp515:
	.loc	1 165 63 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:165:63
	vadd.f64	d1, d12, d9
	.loc	1 164 30 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:164:30
	vdiv.f64	d8, d0, d8
.Ltmp516:
	@DEBUG_VALUE: sinc <- $d8
	.loc	1 165 50                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:165:50
	vmul.f64	d1, d1, d15
	.loc	1 165 70 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:165:70
	vdiv.f64	d0, d1, d14
	.loc	1 165 34                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:165:34
	bl	cos
.Ltmp517:
	.loc	1 165 26 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:165:26
	vmov.f64	d2, #-5.000000e-01
	.loc	1 166 14                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:166:14
	add.w	r0, r4, #8
	.loc	1 165 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:165:26
	vmov.f64	d1, d9
.Ltmp518:
	.loc	1 161 19                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:161:19
	subs	r6, #1
.Ltmp519:
	.loc	1 165 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:165:26
	vfma.f64	d1, d0, d2
.Ltmp520:
	@DEBUG_VALUE: win <- $d1
	.loc	1 166 25 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:166:25
	vmul.f64	d0, d11, d8
.Ltmp521:
	.loc	1 161 25 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:161:25
	vadd.f64	d12, d12, d13
.Ltmp522:
	@DEBUG_VALUE: lpf_kernel:i <- [DW_OP_LLVM_arg 0, DW_OP_LLVM_arg 1, DW_OP_minus, DW_OP_consts 18446744073709551615, DW_OP_div, DW_OP_consts 1, DW_OP_plus, DW_OP_stack_value] $r6, $r5
	.loc	1 166 32                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:166:32
	vmul.f64	d0, d1, d0
	.loc	1 166 14 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:166:14
	vstr	d0, [r4, #8]
	mov	r4, r0
.Ltmp523:
	.loc	1 161 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:161:5
	bne	.LBB6_2
.Ltmp524:
@ %bb.3:
	@DEBUG_VALUE: lpf_kernel:i <- [DW_OP_LLVM_arg 0, DW_OP_LLVM_arg 1, DW_OP_minus, DW_OP_consts 18446744073709551615, DW_OP_div, DW_OP_consts 1, DW_OP_plus, DW_OP_stack_value] $r6, $r5
	@DEBUG_VALUE: lpf_kernel:g <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: lpf_kernel:h <- $r8
	@DEBUG_VALUE: lpf_kernel:sum <- 0.000000e+00
	@DEBUG_VALUE: lpf_kernel:n <- $r5
	.loc	1 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	movw	r1, #65532
.Ltmp525:
	.loc	1 168 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:168:5
	cmp	r5, #4
	movt	r1, #32767
	and	r0, r5, #3
	bhs	.LBB6_5
.Ltmp526:
@ %bb.4:
	@DEBUG_VALUE: lpf_kernel:i <- [DW_OP_LLVM_arg 0, DW_OP_LLVM_arg 1, DW_OP_minus, DW_OP_consts 18446744073709551615, DW_OP_div, DW_OP_consts 1, DW_OP_plus, DW_OP_stack_value] $r6, $r5
	@DEBUG_VALUE: lpf_kernel:g <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: lpf_kernel:h <- $r8
	@DEBUG_VALUE: lpf_kernel:sum <- 0.000000e+00
	@DEBUG_VALUE: lpf_kernel:n <- $r5
	.loc	1 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	vldr	d0, .LCPI6_0
	movs	r2, #0
	.loc	1 168 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:168:5
	b	.LBB6_8
.Ltmp527:
.LBB6_5:
	@DEBUG_VALUE: lpf_kernel:i <- [DW_OP_LLVM_arg 0, DW_OP_LLVM_arg 1, DW_OP_minus, DW_OP_consts 18446744073709551615, DW_OP_div, DW_OP_consts 1, DW_OP_plus, DW_OP_stack_value] $r6, $r5
	@DEBUG_VALUE: lpf_kernel:g <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: lpf_kernel:h <- $r8
	@DEBUG_VALUE: lpf_kernel:sum <- 0.000000e+00
	@DEBUG_VALUE: lpf_kernel:n <- $r5
	.loc	1 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	vldr	d0, .LCPI6_0
	.loc	1 168 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:168:5
	and.w	r3, r5, r1
	sub.w	r6, r8, #32
.Ltmp528:
	.loc	1 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	movs	r2, #0
.Ltmp529:
	.p2align	3
.LBB6_6:                                @ =>This Inner Loop Header: Depth=1
	@DEBUG_VALUE: lpf_kernel:g <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: lpf_kernel:h <- $r8
	@DEBUG_VALUE: lpf_kernel:n <- $r5
	@DEBUG_VALUE: lpf_kernel:sum <- $d0
	@DEBUG_VALUE: lpf_kernel:i <- $r2
	.loc	1 168 36 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:168:36
	vldr	d1, [r6, #32]
	.loc	1 168 25 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:168:25
	adds	r2, #4
.Ltmp530:
	@DEBUG_VALUE: lpf_kernel:i <- $r2
	.loc	1 168 33 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:168:33
	vadd.f64	d0, d0, d1
.Ltmp531:
	@DEBUG_VALUE: lpf_kernel:sum <- $d0
	.loc	1 168 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:168:5
	cmp	r3, r2
.Ltmp532:
	.loc	1 168 36 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:168:36
	vldr	d1, [r6, #40]
	.loc	1 168 33 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:168:33
	vadd.f64	d0, d0, d1
.Ltmp533:
	@DEBUG_VALUE: lpf_kernel:sum <- $d0
	.loc	1 168 36 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:168:36
	vldr	d1, [r6, #48]
	.loc	1 168 33 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:168:33
	vadd.f64	d0, d0, d1
.Ltmp534:
	@DEBUG_VALUE: lpf_kernel:sum <- $d0
	.loc	1 168 36 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:168:36
	vldr	d1, [r6, #56]
	add.w	r6, r6, #32
.Ltmp535:
	@DEBUG_VALUE: lpf_kernel:i <- [DW_OP_constu 3, DW_OP_or, DW_OP_stack_value] $r2
	.loc	1 168 33 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:168:33
	vadd.f64	d0, d0, d1
.Ltmp536:
	@DEBUG_VALUE: lpf_kernel:sum <- $d0
	.loc	1 168 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:168:5
	bne	.LBB6_6
.Ltmp537:
@ %bb.7:
	@DEBUG_VALUE: lpf_kernel:i <- [DW_OP_constu 3, DW_OP_or, DW_OP_stack_value] $r2
	@DEBUG_VALUE: lpf_kernel:sum <- $d0
	@DEBUG_VALUE: lpf_kernel:g <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: lpf_kernel:h <- $r8
	@DEBUG_VALUE: lpf_kernel:n <- $r5
	cbz	r0, .LBB6_11
.Ltmp538:
.LBB6_8:
	@DEBUG_VALUE: lpf_kernel:g <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: lpf_kernel:h <- $r8
	@DEBUG_VALUE: lpf_kernel:n <- $r5
	@DEBUG_VALUE: lpf_kernel:sum <- $d0
	@DEBUG_VALUE: lpf_kernel:i <- $r2
	.loc	1 168 36                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:168:36
	add.w	r2, r8, r2, lsl #3
.Ltmp539:
	.loc	1 168 5 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:168:5
	cmp	r0, #1
.Ltmp540:
	.loc	1 168 36                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:168:36
	vldr	d1, [r2]
	.loc	1 168 33 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:168:33
	vadd.f64	d0, d0, d1
.Ltmp541:
	@DEBUG_VALUE: lpf_kernel:sum <- $d0
	@DEBUG_VALUE: lpf_kernel:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
	.loc	1 168 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:168:5
	beq	.LBB6_11
.Ltmp542:
@ %bb.9:
	@DEBUG_VALUE: lpf_kernel:sum <- $d0
	@DEBUG_VALUE: lpf_kernel:g <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: lpf_kernel:h <- $r8
	@DEBUG_VALUE: lpf_kernel:n <- $r5
	@DEBUG_VALUE: lpf_kernel:sum <- $d0
	@DEBUG_VALUE: lpf_kernel:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
	.loc	1 168 36                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:168:36
	vldr	d1, [r2, #8]
.Ltmp543:
	.loc	1 168 5 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:168:5
	cmp	r0, #2
.Ltmp544:
	.loc	1 168 33 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:168:33
	vadd.f64	d0, d0, d1
.Ltmp545:
	@DEBUG_VALUE: lpf_kernel:sum <- $d0
	@DEBUG_VALUE: lpf_kernel:i <- [DW_OP_plus_uconst 2, DW_OP_stack_value] undef
	.loc	1 168 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:168:5
	beq	.LBB6_11
.Ltmp546:
@ %bb.10:
	@DEBUG_VALUE: lpf_kernel:sum <- $d0
	@DEBUG_VALUE: lpf_kernel:g <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: lpf_kernel:h <- $r8
	@DEBUG_VALUE: lpf_kernel:n <- $r5
	@DEBUG_VALUE: lpf_kernel:sum <- $d0
	@DEBUG_VALUE: lpf_kernel:i <- [DW_OP_plus_uconst 2, DW_OP_stack_value] undef
	.loc	1 168 36                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:168:36
	vldr	d1, [r2, #16]
	.loc	1 168 33 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:168:33
	vadd.f64	d0, d0, d1
.Ltmp547:
	@DEBUG_VALUE: lpf_kernel:i <- [DW_OP_plus_uconst 3, DW_OP_stack_value] undef
.LBB6_11:
	@DEBUG_VALUE: lpf_kernel:g <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: lpf_kernel:h <- $r8
	@DEBUG_VALUE: lpf_kernel:n <- $r5
	.loc	1 169 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:169:5
	cmp	r5, #4
	bhs	.LBB6_13
.Ltmp548:
@ %bb.12:
	@DEBUG_VALUE: lpf_kernel:g <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: lpf_kernel:h <- $r8
	@DEBUG_VALUE: lpf_kernel:n <- $r5
	.loc	1 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	movs	r1, #0
	.loc	1 169 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:169:5
	b	.LBB6_16
.Ltmp549:
.LBB6_13:
	@DEBUG_VALUE: lpf_kernel:g <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: lpf_kernel:h <- $r8
	@DEBUG_VALUE: lpf_kernel:n <- $r5
	and.w	r2, r5, r1
	sub.w	r3, r8, #32
	movs	r1, #0
.Ltmp550:
	.loc	1 0 5                           @ :0:5
.Ltmp551:
	.p2align	3
.LBB6_14:                               @ =>This Inner Loop Header: Depth=1
	@DEBUG_VALUE: lpf_kernel:g <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: lpf_kernel:h <- $r8
	@DEBUG_VALUE: lpf_kernel:n <- $r5
	@DEBUG_VALUE: lpf_kernel:i <- $r1
	.loc	1 169 34 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:169:34
	add.w	r12, r3, #32
	.loc	1 169 25 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:169:25
	adds	r1, #4
.Ltmp552:
	@DEBUG_VALUE: lpf_kernel:i <- $r1
	.loc	1 169 34                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:169:34
	add.w	r6, r3, #32
.Ltmp553:
	@DEBUG_VALUE: lpf_kernel:i <- [DW_OP_constu 3, DW_OP_or, DW_OP_stack_value] $r1
	.loc	1 169 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:169:5
	cmp	r2, r1
.Ltmp554:
	.loc	1 169 34 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:169:34
	vldmia	r12, {d1, d2, d3, d4}
	.loc	1 169 34 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:169:34
	vdiv.f64	d1, d1, d0
	add.w	r12, r3, #32
	.loc	1 169 34                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:169:34
	vdiv.f64	d2, d2, d0
	.loc	1 169 34                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:169:34
	vdiv.f64	d3, d3, d0
	.loc	1 169 34                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:169:34
	vstmia	r12, {d1, d2, d3}
	.loc	1 169 34                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:169:34
	vdiv.f64	d1, d4, d0
	vstr	d1, [r3, #56]
	mov	r3, r6
.Ltmp555:
	.loc	1 169 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:169:5
	bne	.LBB6_14
.Ltmp556:
@ %bb.15:
	@DEBUG_VALUE: lpf_kernel:i <- [DW_OP_constu 3, DW_OP_or, DW_OP_stack_value] $r1
	@DEBUG_VALUE: lpf_kernel:g <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: lpf_kernel:h <- $r8
	@DEBUG_VALUE: lpf_kernel:n <- $r5
	cbz	r0, .LBB6_19
.Ltmp557:
.LBB6_16:
	@DEBUG_VALUE: lpf_kernel:g <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: lpf_kernel:h <- $r8
	@DEBUG_VALUE: lpf_kernel:n <- $r5
	@DEBUG_VALUE: lpf_kernel:i <- $r1
	.loc	1 169 29                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:169:29
	add.w	r1, r8, r1, lsl #3
.Ltmp558:
	.loc	1 169 5 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:169:5
	cmp	r0, #1
.Ltmp559:
	.loc	1 169 34                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:169:34
	vldr	d1, [r1]
	.loc	1 169 34 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:169:34
	vdiv.f64	d1, d1, d0
	vstr	d1, [r1]
.Ltmp560:
	@DEBUG_VALUE: lpf_kernel:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
	.loc	1 169 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:169:5
	beq	.LBB6_19
.Ltmp561:
@ %bb.17:
	@DEBUG_VALUE: lpf_kernel:g <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: lpf_kernel:h <- $r8
	@DEBUG_VALUE: lpf_kernel:n <- $r5
	@DEBUG_VALUE: lpf_kernel:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
	.loc	1 169 34                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:169:34
	vldr	d1, [r1, #8]
.Ltmp562:
	.loc	1 169 5 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:169:5
	cmp	r0, #2
.Ltmp563:
	.loc	1 169 34 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:169:34
	vdiv.f64	d1, d1, d0
	vstr	d1, [r1, #8]
.Ltmp564:
	@DEBUG_VALUE: lpf_kernel:i <- [DW_OP_plus_uconst 2, DW_OP_stack_value] undef
	.loc	1 169 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:169:5
	beq	.LBB6_19
.Ltmp565:
@ %bb.18:
	@DEBUG_VALUE: lpf_kernel:g <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: lpf_kernel:h <- $r8
	@DEBUG_VALUE: lpf_kernel:n <- $r5
	@DEBUG_VALUE: lpf_kernel:i <- [DW_OP_plus_uconst 2, DW_OP_stack_value] undef
	.loc	1 169 34                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:169:34
	vldr	d1, [r1, #16]
	vdiv.f64	d0, d1, d0
	vstr	d0, [r1, #16]
.Ltmp566:
	@DEBUG_VALUE: lpf_kernel:i <- [DW_OP_plus_uconst 3, DW_OP_stack_value] undef
.LBB6_19:
	@DEBUG_VALUE: lpf_kernel:n <- $r5
	.loc	1 170 1 epilogue_begin          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:170:1
	vpop	{d8, d9, d10, d11, d12, d13, d14, d15}
	ldr	r8, [sp], #4
	pop	{r4, r5, r6, r7, pc}
.Ltmp567:
	.loc	1 0 1 is_stmt 0                 @ :0:1
.Ltmp568:
	.p2align	3
@ %bb.20:
.LCPI6_0:
	.long	0                               @ double 0
	.long	0
.LCPI6_1:
	.long	1413754136                      @ double 3.1415926535897931
	.long	1074340347
.LCPI6_2:
	.long	3399739896                      @ double 3.141592653589793E-20
	.long	1004702576
.LCPI6_3:
	.long	1413754136                      @ double 6.2831853071795862
	.long	1075388923
.Lfunc_end6:
	.size	lpf_kernel, .Lfunc_end6-lpf_kernel
	.cfi_endproc
	.fnend
                                        @ -- End function
	.section	.text.te_push_line,"ax",%progbits
	.globl	te_push_line                    @ -- Begin function te_push_line
	.p2align	3
	.type	te_push_line,%function
	.code	16
	.thumb_func
te_push_line:                           @ @te_push_line
.Lfunc_begin7:
	.loc	1 253 0 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:253:0
	.fnstart
	.cfi_startproc
@ %bb.0:
	@DEBUG_VALUE: te_push_line:c <- $r0
	@DEBUG_VALUE: te_push_line:line <- $r1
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
	mov	r4, r0
.Ltmp569:
	@DEBUG_VALUE: te_push_line:c <- $r4
	.loc	1 254 12 prologue_end           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:254:12
	cmp	r0, #0
	mov.w	r0, #-1
	it	ne
	cmpne	r1, #0
	bne	.LBB7_2
.Ltmp570:
@ %bb.1:
	@DEBUG_VALUE: te_push_line:c <- $r4
	@DEBUG_VALUE: te_push_line:line <- $r1
	.loc	1 259 1 epilogue_begin          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:259:1
	pop	{r4, r6, r7, pc}
.Ltmp571:
.LBB7_2:
	@DEBUG_VALUE: te_push_line:c <- $r4
	@DEBUG_VALUE: te_push_line:line <- $r1
	.loc	1 255 12                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:255:12
	ldr.w	r0, [r4, #216]
	.loc	1 255 23 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:255:23
	cmp	r0, #1
	bne	.LBB7_5
.Ltmp572:
@ %bb.3:
	@DEBUG_VALUE: te_push_line:c <- $r4
	@DEBUG_VALUE: te_push_line:line <- $r1
	.loc	1 255 40 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:255:40
	ldr.w	r0, [r4, #196]
	.loc	1 255 29 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:255:29
	ldr.w	r3, [r4, #212]
	.loc	1 255 23                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:255:23
	cmp	r3, r0
	bge	.LBB7_5
.Ltmp573:
@ %bb.4:
	@DEBUG_VALUE: te_push_line:c <- $r4
	@DEBUG_VALUE: te_push_line:line <- $r1
	.loc	1 256 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:256:5
	mov	r0, r4
	bl	te_rf_line
.Ltmp574:
	@DEBUG_VALUE: te_push_line:line <- [DW_OP_LLVM_entry_value 1] $r1
	.loc	1 257 12                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:257:12
	ldr.w	r0, [r4, #212]
	adds	r0, #1
	str.w	r0, [r4, #212]
	movs	r0, #0
	.loc	1 259 1 epilogue_begin          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:259:1
	pop	{r4, r6, r7, pc}
.Ltmp575:
.LBB7_5:
	@DEBUG_VALUE: te_push_line:c <- $r4
	@DEBUG_VALUE: te_push_line:line <- $r1
	.loc	1 0 1 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:1
	mvn	r0, #3
	.loc	1 259 1 epilogue_begin is_stmt 1 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:259:1
	pop	{r4, r6, r7, pc}
.Ltmp576:
.Lfunc_end7:
	.size	te_push_line, .Lfunc_end7-te_push_line
	.cfi_endproc
	.fnend
                                        @ -- End function
	.section	.text.te_finish_maps,"ax",%progbits
	.globl	te_finish_maps                  @ -- Begin function te_finish_maps
	.p2align	3
	.type	te_finish_maps,%function
	.code	16
	.thumb_func
te_finish_maps:                         @ @te_finish_maps
.Lfunc_begin8:
	.fnstart
	.cfi_startproc
@ %bb.0:
	@DEBUG_VALUE: te_finish_maps:c <- $r0
	.loc	1 263 9 prologue_end            @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:263:9
	cbz	r0, .LBB8_5
.Ltmp577:
@ %bb.1:
	@DEBUG_VALUE: te_finish_maps:c <- $r0
	.loc	1 264 12                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:264:12
	ldr.w	r1, [r0, #216]
	.loc	1 264 18 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:264:18
	cmp	r1, #2
	beq	.LBB8_7
.Ltmp578:
@ %bb.2:
	@DEBUG_VALUE: te_finish_maps:c <- $r0
	.loc	1 264 18 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:264:18
	cmp	r1, #1
	bne	.LBB8_6
.Ltmp579:
@ %bb.3:
	@DEBUG_VALUE: te_finish_maps:c <- $r0
	.loc	1 265 40                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:265:40
	ldr.w	r1, [r0, #196]
	.loc	1 265 29 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:265:29
	ldr.w	r2, [r0, #212]
	.loc	1 265 23                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:265:23
	cmp	r2, r1
	bne	.LBB8_6
.Ltmp580:
@ %bb.4:
	@DEBUG_VALUE: te_finish_maps:c <- $r0
	.loc	1 0 23                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:23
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
	mov	r4, r0
	.loc	1 266 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:266:5
	bl	te_maps
.Ltmp581:
	@DEBUG_VALUE: te_finish_maps:c <- [DW_OP_LLVM_entry_value 1] $r0
	.loc	1 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	movs	r0, #2
	.loc	1 267 14 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:267:14
	str.w	r0, [r4, #216]
	movs	r0, #0
	pop	{r4, r6, r7, pc}
.Ltmp582:
.LBB8_5:
	@DEBUG_VALUE: te_finish_maps:c <- $r0
	.loc	1 0 14 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:14
	mov.w	r0, #-1
.Ltmp583:
	@DEBUG_VALUE: te_finish_maps:c <- [DW_OP_LLVM_entry_value 1] $r0
	.loc	1 269 1 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:269:1
	bx	lr
.Ltmp584:
.LBB8_6:
	@DEBUG_VALUE: te_finish_maps:c <- $r0
	.loc	1 0 1 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:1
	mvn	r0, #3
.Ltmp585:
	@DEBUG_VALUE: te_finish_maps:c <- [DW_OP_LLVM_entry_value 1] $r0
	.loc	1 269 1 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:269:1
	bx	lr
.Ltmp586:
.LBB8_7:
	@DEBUG_VALUE: te_finish_maps:c <- $r0
	.loc	1 0 1 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:1
	movs	r0, #0
.Ltmp587:
	@DEBUG_VALUE: te_finish_maps:c <- [DW_OP_LLVM_entry_value 1] $r0
	.loc	1 269 1 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:269:1
	bx	lr
.Ltmp588:
.Lfunc_end8:
	.size	te_finish_maps, .Lfunc_end8-te_finish_maps
	.cfi_endproc
	.fnend
                                        @ -- End function
	.section	.text.te_estimate,"ax",%progbits
	.globl	te_estimate                     @ -- Begin function te_estimate
	.p2align	3
	.type	te_estimate,%function
	.code	16
	.thumb_func
te_estimate:                            @ @te_estimate
.Lfunc_begin9:
	.loc	1 272 0                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:272:0
	.fnstart
	.cfi_startproc
@ %bb.0:
	@DEBUG_VALUE: te_estimate:c <- $r0
	@DEBUG_VALUE: te_estimate:bank <- $r1
	@DEBUG_VALUE: te_estimate:res <- $r2
	.save	{r7, lr}
	push	{r7, lr}
	.cfi_def_cfa_offset 8
	.cfi_offset lr, -4
	.cfi_offset r7, -8
	.setfp	r7, sp
	mov	r7, sp
	.cfi_def_cfa_register r7
	mov.w	r3, #-1
.Ltmp589:
	.loc	1 273 12 prologue_end           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:273:12
	cmp	r0, #0
	it	ne
	cmpne	r2, #0
	bne	.LBB9_2
.Ltmp590:
@ %bb.1:
	@DEBUG_VALUE: te_estimate:res <- $r2
	@DEBUG_VALUE: te_estimate:bank <- $r1
	@DEBUG_VALUE: te_estimate:c <- $r0
	.loc	1 278 1                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:278:1
	mov	r0, r3
.Ltmp591:
	@DEBUG_VALUE: te_estimate:c <- [DW_OP_LLVM_entry_value 1] $r0
	.loc	1 278 1 epilogue_begin is_stmt 0 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:278:1
	pop	{r7, pc}
.Ltmp592:
.LBB9_2:
	@DEBUG_VALUE: te_estimate:res <- $r2
	@DEBUG_VALUE: te_estimate:bank <- $r1
	@DEBUG_VALUE: te_estimate:c <- $r0
	.loc	1 274 12 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:274:12
	ldr.w	r3, [r0, #216]
	.loc	1 274 18 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:274:18
	cmp	r3, #2
	bne	.LBB9_5
.Ltmp593:
@ %bb.3:
	@DEBUG_VALUE: te_estimate:res <- $r2
	@DEBUG_VALUE: te_estimate:bank <- $r1
	@DEBUG_VALUE: te_estimate:c <- $r0
	.loc	1 275 14 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:275:14
	adds	r3, r1, #1
	.loc	1 275 44                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:275:44
	it	eq
	ldreq.w	r1, [r0, #128]
.Ltmp594:
	@DEBUG_VALUE: te_estimate:bank <- $r1
	.loc	1 276 30                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:276:30
	cmp	r1, #2
	bls	.LBB9_6
.Ltmp595:
@ %bb.4:
	@DEBUG_VALUE: te_estimate:res <- $r2
	@DEBUG_VALUE: te_estimate:bank <- $r1
	@DEBUG_VALUE: te_estimate:c <- $r0
	.loc	1 0 30 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:30
	mov.w	r3, #-1
	.loc	1 278 1 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:278:1
	mov	r0, r3
.Ltmp596:
	@DEBUG_VALUE: te_estimate:c <- [DW_OP_LLVM_entry_value 1] $r0
	.loc	1 278 1 epilogue_begin is_stmt 0 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:278:1
	pop	{r7, pc}
.Ltmp597:
.LBB9_5:
	@DEBUG_VALUE: te_estimate:res <- $r2
	@DEBUG_VALUE: te_estimate:bank <- $r1
	@DEBUG_VALUE: te_estimate:c <- $r0
	.loc	1 0 1                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:1
	mvn	r0, #3
.Ltmp598:
	@DEBUG_VALUE: te_estimate:c <- [DW_OP_LLVM_entry_value 1] $r0
	.loc	1 278 1 epilogue_begin is_stmt 1 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:278:1
	pop	{r7, pc}
.Ltmp599:
.LBB9_6:
	@DEBUG_VALUE: te_estimate:res <- $r2
	@DEBUG_VALUE: te_estimate:bank <- $r1
	@DEBUG_VALUE: te_estimate:c <- $r0
	.loc	1 277 12 epilogue_begin         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:277:12
	pop.w	{r7, lr}
.Ltmp600:
	b	te_est_run
.Ltmp601:
.Lfunc_end9:
	.size	te_estimate, .Lfunc_end9-te_estimate
	.cfi_endproc
	.fnend
                                        @ -- End function
	.section	.text.te_finish,"ax",%progbits
	.globl	te_finish                       @ -- Begin function te_finish
	.p2align	3
	.type	te_finish,%function
	.code	16
	.thumb_func
te_finish:                              @ @te_finish
.Lfunc_begin10:
	.fnstart
	.cfi_startproc
@ %bb.0:
	@DEBUG_VALUE: te_finish:c <- $r0
	@DEBUG_VALUE: te_finish:res <- $r1
	@DEBUG_VALUE: te_finish_maps:c <- $r0
	.loc	1 263 9 prologue_end            @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:263:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:282:15 ]
	cbz	r0, .LBB10_7
.Ltmp602:
@ %bb.1:
	@DEBUG_VALUE: te_finish_maps:c <- $r0
	@DEBUG_VALUE: te_finish:res <- $r1
	@DEBUG_VALUE: te_finish:c <- $r0
	.loc	1 264 12                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:264:12 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:282:15 ]
	ldr.w	r2, [r0, #216]
	.loc	1 264 18 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:264:18 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:282:15 ]
	cmp	r2, #2
	beq	.LBB10_5
.Ltmp603:
@ %bb.2:
	@DEBUG_VALUE: te_finish_maps:c <- $r0
	@DEBUG_VALUE: te_finish:res <- $r1
	@DEBUG_VALUE: te_finish:c <- $r0
	.loc	1 264 18 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:264:18 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:282:15 ]
	cmp	r2, #1
	bne	.LBB10_8
.Ltmp604:
@ %bb.3:
	@DEBUG_VALUE: te_finish_maps:c <- $r0
	@DEBUG_VALUE: te_finish:res <- $r1
	@DEBUG_VALUE: te_finish:c <- $r0
	.loc	1 265 40                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:265:40 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:282:15 ]
	ldr.w	r2, [r0, #196]
	.loc	1 265 29 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:265:29 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:282:15 ]
	ldr.w	r3, [r0, #212]
	.loc	1 265 23                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:265:23 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:282:15 ]
	cmp	r3, r2
	bne	.LBB10_8
.Ltmp605:
@ %bb.4:
	@DEBUG_VALUE: te_finish_maps:c <- $r0
	@DEBUG_VALUE: te_finish:res <- $r1
	@DEBUG_VALUE: te_finish:c <- $r0
	.loc	1 0 23                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:23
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
	mov	r4, r0
	mov	r5, r1
.Ltmp606:
	@DEBUG_VALUE: te_finish:res <- $r5
	.loc	1 266 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:266:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:282:15 ]
	bl	te_maps
.Ltmp607:
	@DEBUG_VALUE: te_finish:c <- [DW_OP_LLVM_entry_value 1] $r0
	.loc	1 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	mov	r1, r5
	mov	r0, r4
	movs	r2, #2
	.loc	1 267 14 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:267:14 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:282:15 ]
	str.w	r2, [r4, #216]
	pop.w	{r4, r5, r7, lr}
.Ltmp608:
	@DEBUG_VALUE: te_finish:res <- [DW_OP_LLVM_entry_value 1] $r1
.LBB10_5:
	@DEBUG_VALUE: te_finish:err <- 0
	@DEBUG_VALUE: te_estimate:c <- $r0
	@DEBUG_VALUE: te_estimate:bank <- -1
	@DEBUG_VALUE: te_estimate:res <- $r1
	.loc	1 273 12                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:273:12 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:284:12 ]
	cbz	r1, .LBB10_7
.Ltmp609:
@ %bb.6:
	@DEBUG_VALUE: te_estimate:res <- $r1
	@DEBUG_VALUE: te_estimate:bank <- -1
	@DEBUG_VALUE: te_estimate:c <- $r0
	@DEBUG_VALUE: te_finish:err <- 0
	.loc	1 275 44                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:275:44 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:284:12 ]
	ldr.w	r3, [r0, #128]
.Ltmp610:
	@DEBUG_VALUE: te_estimate:bank <- $r3
	.loc	1 276 30                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:276:30 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:284:12 ]
	cmp	r3, #2
	bls	.LBB10_9
.Ltmp611:
.LBB10_7:
	.loc	1 0 30 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:30
	mov.w	r0, #-1
	.loc	1 285 1 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:285:1
	bx	lr
.LBB10_8:
.Ltmp612:
	@DEBUG_VALUE: te_finish:res <- $r1
	@DEBUG_VALUE: te_finish:c <- $r0
	.loc	1 0 1 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:1
	mvn	r0, #3
.Ltmp613:
	@DEBUG_VALUE: te_finish:c <- [DW_OP_LLVM_entry_value 1] $r0
	.loc	1 285 1 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:285:1
	bx	lr
.Ltmp614:
.LBB10_9:
	@DEBUG_VALUE: te_estimate:bank <- $r3
	@DEBUG_VALUE: te_estimate:res <- $r1
	@DEBUG_VALUE: te_estimate:c <- $r0
	@DEBUG_VALUE: te_finish:err <- 0
	.loc	1 0 1 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:1
	mov	r2, r1
.Ltmp615:
	.loc	1 277 12 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:277:12 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:284:12 ]
	mov	r1, r3
.Ltmp616:
	b	te_est_run
.Ltmp617:
.Lfunc_end10:
	.size	te_finish, .Lfunc_end10-te_finish
	.cfi_endproc
	.fnend
                                        @ -- End function
	.section	.text.te_load_strain,"ax",%progbits
	.globl	te_load_strain                  @ -- Begin function te_load_strain
	.p2align	3
	.type	te_load_strain,%function
	.code	16
	.thumb_func
te_load_strain:                         @ @te_load_strain
.Lfunc_begin11:
	.loc	1 288 0                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:288:0
	.fnstart
	.cfi_startproc
@ %bb.0:
	@DEBUG_VALUE: te_load_strain:c <- $r0
	@DEBUG_VALUE: te_load_strain:e <- $r1
	mov	r2, r0
.Ltmp618:
	@DEBUG_VALUE: te_load_strain:c <- $r2
	.loc	1 290 12 prologue_end           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:290:12
	cmp	r0, #0
	mov.w	r0, #-1
	it	ne
	cmpne	r1, #0
	bne	.LBB11_2
.Ltmp619:
@ %bb.1:
	@DEBUG_VALUE: te_load_strain:c <- $r2
	@DEBUG_VALUE: te_load_strain:e <- $r1
	.loc	1 295 1                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:295:1
	bx	lr
.Ltmp620:
.LBB11_2:
	@DEBUG_VALUE: te_load_strain:c <- $r2
	@DEBUG_VALUE: te_load_strain:e <- $r1
	.loc	1 291 12                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:291:12
	ldr.w	r0, [r2, #216]
	.loc	1 291 18 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:291:18
	cmp	r0, #2
	bne	.LBB11_13
.Ltmp621:
@ %bb.3:
	@DEBUG_VALUE: te_load_strain:c <- $r2
	@DEBUG_VALUE: te_load_strain:e <- $r1
	.loc	1 292 36 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:292:36
	ldr.w	r0, [r2, #196]
	.loc	1 292 20 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:292:20
	ldr.w	r3, [r2, #204]
	.loc	1 292 23                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:292:23
	muls	r3, r0, r3
.Ltmp622:
	@DEBUG_VALUE: te_load_strain:n <- $r3
	@DEBUG_VALUE: te_load_strain:i <- 0
	.loc	1 293 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:5
	cmp	r3, #0
	beq	.LBB11_14
.Ltmp623:
@ %bb.4:
	@DEBUG_VALUE: te_load_strain:i <- 0
	@DEBUG_VALUE: te_load_strain:n <- $r3
	@DEBUG_VALUE: te_load_strain:c <- $r2
	@DEBUG_VALUE: te_load_strain:e <- $r1
	.loc	1 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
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
	ldr.w	r12, [r2, #316]
	.loc	1 293 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:5
	lsrs	r0, r3, #2
	and	lr, r3, #3
	mov.w	r2, #0
.Ltmp624:
	beq	.LBB11_9
.Ltmp625:
@ %bb.5:
	@DEBUG_VALUE: te_load_strain:i <- 0
	@DEBUG_VALUE: te_load_strain:n <- $r3
	@DEBUG_VALUE: te_load_strain:e <- $r1
	.loc	1 293 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:5
	sub.w	r4, r1, #32
	sub.w	r3, r12, #16
.Ltmp626:
	sub.w	r0, r2, r0, lsl #2
.Ltmp627:
	.loc	1 0 5 is_stmt 0                 @ :0:5
.Ltmp628:
	.p2align	3
.LBB11_6:                               @ =>This Inner Loop Header: Depth=1
	@DEBUG_VALUE: te_load_strain:e <- $r1
	@DEBUG_VALUE: te_load_strain:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 18446744073709551584, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_stack_value] $r4, $r1
	.loc	1 293 48                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:48
	add.w	r5, r4, #32
.Ltmp629:
	.loc	1 293 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:5
	subs	r2, #4
.Ltmp630:
	.loc	1 293 48 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:48
	adds	r4, #32
.Ltmp631:
	@DEBUG_VALUE: te_load_strain:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 18446744073709551584, DW_OP_LLVM_arg 0, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 3, DW_OP_plus, DW_OP_stack_value] undef
	.loc	1 293 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:5
	cmp	r0, r2
.Ltmp632:
	.loc	1 293 48                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:48
	vldmia	r5, {d0, d1, d2, d3}
	.loc	1 293 39 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:39
	vcvt.f32.f64	s0, d0
	.loc	1 293 37                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:37
	add.w	r5, r3, #16
	vstr	s0, [r3, #16]
	.loc	1 293 39 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:39
	vcvt.f32.f64	s2, d1
	.loc	1 293 37 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:37
	vstr	s2, [r3, #20]
	.loc	1 293 39 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:39
	vcvt.f32.f64	s4, d2
	.loc	1 293 37 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:37
	vstr	s4, [r3, #24]
	.loc	1 293 39 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:39
	vcvt.f32.f64	s0, d3
.Ltmp633:
	@DEBUG_VALUE: te_load_strain:i <- [DW_OP_LLVM_arg 0, DW_OP_consts 18446744073709551584, DW_OP_LLVM_arg 0, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] undef
	.loc	1 293 37 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:37
	vstr	s0, [r3, #28]
	mov	r3, r5
.Ltmp634:
	.loc	1 293 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:5
	bne	.LBB11_6
.Ltmp635:
@ %bb.7:
	@DEBUG_VALUE: te_load_strain:e <- $r1
	cmp.w	lr, #0
	beq	.LBB11_12
.Ltmp636:
@ %bb.8:
	@DEBUG_VALUE: te_load_strain:e <- $r1
	.loc	1 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:5
	rsbs	r2, r2, #0
.Ltmp637:
.LBB11_9:
	@DEBUG_VALUE: te_load_strain:e <- $r1
	@DEBUG_VALUE: te_load_strain:i <- $r2
	.loc	1 293 48 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:48
	add.w	r0, r1, r2, lsl #3
.Ltmp638:
	.loc	1 293 5 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:5
	cmp.w	lr, #1
.Ltmp639:
	.loc	1 293 48 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:48
	vldr	d0, [r0]
	.loc	1 293 29 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:29
	add.w	r0, r12, r2, lsl #2
	.loc	1 293 39                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:39
	vcvt.f32.f64	s0, d0
	.loc	1 293 37                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:37
	vstr	s0, [r0]
.Ltmp640:
	@DEBUG_VALUE: te_load_strain:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r2
	.loc	1 293 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:5
	beq	.LBB11_12
.Ltmp641:
@ %bb.10:
	@DEBUG_VALUE: te_load_strain:i <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r2
	@DEBUG_VALUE: te_load_strain:e <- $r1
	.loc	1 293 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:25
	adds	r0, r2, #1
.Ltmp642:
	@DEBUG_VALUE: te_load_strain:i <- $r0
	.loc	1 293 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:5
	cmp.w	lr, #2
.Ltmp643:
	.loc	1 293 48 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:48
	add.w	r3, r1, r0, lsl #3
	.loc	1 293 29                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:29
	add.w	r0, r12, r0, lsl #2
.Ltmp644:
	.loc	1 293 48 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:48
	vldr	d0, [r3]
	.loc	1 293 39 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:39
	vcvt.f32.f64	s0, d0
	.loc	1 293 37                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:37
	vstr	s0, [r0]
.Ltmp645:
	@DEBUG_VALUE: te_load_strain:i <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r2
	.loc	1 293 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:5
	beq	.LBB11_12
.Ltmp646:
@ %bb.11:
	@DEBUG_VALUE: te_load_strain:i <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r2
	@DEBUG_VALUE: te_load_strain:e <- $r1
	.loc	1 293 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:25
	adds	r0, r2, #2
.Ltmp647:
	@DEBUG_VALUE: te_load_strain:i <- $r0
	.loc	1 293 48 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:48
	add.w	r1, r1, r0, lsl #3
.Ltmp648:
	@DEBUG_VALUE: te_load_strain:e <- [DW_OP_LLVM_entry_value 1] $r1
	.loc	1 293 29                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:29
	add.w	r0, r12, r0, lsl #2
.Ltmp649:
	.loc	1 293 48 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:48
	vldr	d0, [r1]
	.loc	1 293 39 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:39
	vcvt.f32.f64	s0, d0
	.loc	1 293 37                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:293:37
	vstr	s0, [r0]
.Ltmp650:
.LBB11_12:
	.loc	1 0 37                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:37
	movs	r0, #0
.Ltmp651:
	@DEBUG_VALUE: te_load_strain:i <- [DW_OP_plus_uconst 3, DW_OP_stack_value] undef
	pop	{r4, r5, r7, pc}
.Ltmp652:
.LBB11_13:
	@DEBUG_VALUE: te_load_strain:c <- $r2
	@DEBUG_VALUE: te_load_strain:e <- $r1
	mvn	r0, #3
	.loc	1 295 1 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:295:1
	bx	lr
.Ltmp653:
.LBB11_14:
	@DEBUG_VALUE: te_load_strain:i <- 0
	@DEBUG_VALUE: te_load_strain:n <- $r3
	@DEBUG_VALUE: te_load_strain:c <- $r2
	@DEBUG_VALUE: te_load_strain:e <- $r1
	.loc	1 0 1 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:0:1
	movs	r0, #0
	.loc	1 295 1 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_cfg.c:295:1
	bx	lr
.Ltmp654:
.Lfunc_end11:
	.size	te_load_strain, .Lfunc_end11-te_load_strain
	.cfi_endproc
	.fnend
                                        @ -- End function
	.type	bank_lists.fz,%object           @ @bank_lists.fz
	.section	.rodata.bank_lists.fz,"a",%progbits
	.p2align	3, 0x0
bank_lists.fz:
	.long	0                               @ double 4
	.long	1074790400
	.long	0                               @ double 7
	.long	1075576832
	.long	0                               @ double 12
	.long	1076363264
	.size	bank_lists.fz, 24

	.type	bank_lists.ft,%object           @ @bank_lists.ft
	.section	.rodata.bank_lists.ft,"a",%progbits
	.p2align	3, 0x0
bank_lists.ft:
	.long	0                               @ double 3
	.long	1074266112
	.long	0                               @ double 6
	.long	1075314688
	.long	0                               @ double 10
	.long	1076101120
	.size	bank_lists.ft, 24

	.type	bank_lists.cz,%object           @ @bank_lists.cz
	.section	.rodata.cst16,"aM",%progbits,16
	.p2align	3, 0x0
bank_lists.cz:
	.long	0                               @ double 7
	.long	1075576832
	.long	0                               @ double 12
	.long	1076363264
	.size	bank_lists.cz, 16

	.type	bank_lists.ct,%object           @ @bank_lists.ct
	.p2align	3, 0x0
bank_lists.ct:
	.long	0                               @ double 6
	.long	1075314688
	.long	0                               @ double 10
	.long	1076101120
	.size	bank_lists.ct, 16

	.section	.debug_loc,"",%progbits
.Ldebug_loc0:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Lfunc_begin0-.Lfunc_begin0
	.long	.Ltmp0-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp0-.Lfunc_begin0
	.long	.Ltmp2-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	0
	.long	0
.Ldebug_loc1:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Lfunc_begin1-.Lfunc_begin1
	.long	.Ltmp4-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp4-.Lfunc_begin1
	.long	.Ltmp19-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	0
	.long	0
.Ldebug_loc2:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Lfunc_begin1-.Lfunc_begin1
	.long	.Ltmp41-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp41-.Lfunc_begin1
	.long	.Ltmp44-.Lfunc_begin1
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	81                              @ DW_OP_reg1
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc3:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Ltmp3-.Lfunc_begin1
	.long	.Ltmp43-.Lfunc_begin1
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc4:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Ltmp9-.Lfunc_begin1
	.long	.Ltmp12-.Lfunc_begin1
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc5:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Ltmp8-.Lfunc_begin1
	.long	.Ltmp42-.Lfunc_begin1
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc6:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Ltmp7-.Lfunc_begin1
	.long	.Ltmp8-.Lfunc_begin1
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc7:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Ltmp14-.Lfunc_begin1
	.long	.Ltmp44-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	0
	.long	0
.Ldebug_loc8:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Ltmp14-.Lfunc_begin1
	.long	.Ltmp20-.Lfunc_begin1
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp20-.Lfunc_begin1
	.long	.Ltmp22-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp22-.Lfunc_begin1
	.long	.Ltmp23-.Lfunc_begin1
	.short	5                               @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	0                               @ 0
	.byte	49                              @ DW_OP_lit1
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp23-.Lfunc_begin1
	.long	.Ltmp26-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp26-.Lfunc_begin1
	.long	.Ltmp27-.Lfunc_begin1
	.short	5                               @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	0                               @ 0
	.byte	50                              @ DW_OP_lit2
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp27-.Lfunc_begin1
	.long	.Ltmp30-.Lfunc_begin1
	.short	5                               @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	0                               @ 0
	.byte	51                              @ DW_OP_lit3
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp30-.Lfunc_begin1
	.long	.Ltmp33-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp33-.Lfunc_begin1
	.long	.Ltmp35-.Lfunc_begin1
	.short	3                               @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp35-.Lfunc_begin1
	.long	.Ltmp37-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp38-.Lfunc_begin1
	.long	.Ltmp40-.Lfunc_begin1
	.short	3                               @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	2                               @ 2
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp40-.Lfunc_begin1
	.long	.Ltmp44-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	0
	.long	0
.Ldebug_loc9:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Lfunc_begin2-.Lfunc_begin2
	.long	.Ltmp49-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp49-.Lfunc_begin2
	.long	.Ltmp104-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	89                              @ DW_OP_reg9
	.long	.Ltmp104-.Lfunc_begin2
	.long	.Ltmp105-.Lfunc_begin2
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	80                              @ DW_OP_reg0
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc10:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Lfunc_begin2-.Lfunc_begin2
	.long	.Ltmp48-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp48-.Lfunc_begin2
	.long	.Ltmp67-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	.Ltmp67-.Lfunc_begin2
	.long	.Ltmp70-.Lfunc_begin2
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	81                              @ DW_OP_reg1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp70-.Lfunc_begin2
	.long	.Ltmp73-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	.Ltmp73-.Lfunc_begin2
	.long	.Ltmp74-.Lfunc_begin2
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	81                              @ DW_OP_reg1
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc11:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Lfunc_begin2-.Lfunc_begin2
	.long	.Ltmp54-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp54-.Lfunc_begin2
	.long	.Ltmp105-.Lfunc_begin2
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	82                              @ DW_OP_reg2
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc12:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Lfunc_begin2-.Lfunc_begin2
	.long	.Ltmp55-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp55-.Lfunc_begin2
	.long	.Ltmp105-.Lfunc_begin2
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	83                              @ DW_OP_reg3
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc13:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp53-.Lfunc_begin2
	.long	.Ltmp75-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	136                             @ 264
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc14:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp55-.Lfunc_begin2
	.long	.Ltmp67-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	.Ltmp70-.Lfunc_begin2
	.long	.Ltmp73-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	0
	.long	0
.Ldebug_loc15:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp56-.Lfunc_begin2
	.long	.Ltmp57-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp61-.Lfunc_begin2
	.long	.Ltmp64-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp65-.Lfunc_begin2
	.long	.Ltmp70-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp71-.Lfunc_begin2
	.long	.Ltmp74-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc16:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp79-.Lfunc_begin2
	.long	.Ltmp80-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc17:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp77-.Lfunc_begin2
	.long	.Ltmp78-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc18:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp80-.Lfunc_begin2
	.long	.Ltmp84-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc19:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp81-.Lfunc_begin2
	.long	.Ltmp84-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc20:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp84-.Lfunc_begin2
	.long	.Ltmp92-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	.Ltmp92-.Lfunc_begin2
	.long	.Ltmp94-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp94-.Lfunc_begin2
	.long	.Ltmp102-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp102-.Lfunc_begin2
	.long	.Ltmp103-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc21:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Lfunc_begin3-.Lfunc_begin3
	.long	.Ltmp107-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp107-.Lfunc_begin3
	.long	.Ltmp111-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp112-.Lfunc_begin3
	.long	.Ltmp128-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp128-.Lfunc_begin3
	.long	.Ltmp212-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	.Ltmp212-.Lfunc_begin3
	.long	.Ltmp214-.Lfunc_begin3
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	80                              @ DW_OP_reg0
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc22:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Lfunc_begin3-.Lfunc_begin3
	.long	.Ltmp111-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp112-.Lfunc_begin3
	.long	.Ltmp152-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp152-.Lfunc_begin3
	.long	.Ltmp214-.Lfunc_begin3
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	81                              @ DW_OP_reg1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp214-.Lfunc_begin3
	.long	.Ltmp216-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	0
	.long	0
.Ldebug_loc23:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Lfunc_begin3-.Lfunc_begin3
	.long	.Ltmp111-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp112-.Lfunc_begin3
	.long	.Ltmp135-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp135-.Lfunc_begin3
	.long	.Ltmp214-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	89                              @ DW_OP_reg9
	.long	.Ltmp214-.Lfunc_begin3
	.long	.Ltmp216-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	0
	.long	0
.Ldebug_loc24:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Lfunc_begin3-.Lfunc_begin3
	.long	.Ltmp111-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp112-.Lfunc_begin3
	.long	.Ltmp147-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp147-.Lfunc_begin3
	.long	.Ltmp214-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	91                              @ DW_OP_reg11
	.long	.Ltmp214-.Lfunc_begin3
	.long	.Ltmp216-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	0
	.long	0
.Ldebug_loc25:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp107-.Lfunc_begin3
	.long	.Ltmp111-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	136                             @ 136
	.byte	1                               @ 
	.long	.Ltmp112-.Lfunc_begin3
	.long	.Ltmp171-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	136                             @ 136
	.byte	1                               @ 
	.long	.Ltmp171-.Lfunc_begin3
	.long	.Ltmp172-.Lfunc_begin3
	.short	17                              @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	136                             @ 136
	.byte	1                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	152                             @ 280
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	4                               @ 4
	.byte	125                             @ DW_OP_breg13
	.byte	136                             @ 136
	.byte	1                               @ 
	.byte	35                              @ DW_OP_plus_uconst
	.byte	156                             @ 284
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	228                             @ 228
	.byte	1                               @ 
	.long	.Ltmp172-.Lfunc_begin3
	.long	.Ltmp176-.Lfunc_begin3
	.short	17                              @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	136                             @ 136
	.byte	1                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	152                             @ 280
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	8                               @ 8
	.byte	125                             @ DW_OP_breg13
	.byte	136                             @ 136
	.byte	1                               @ 
	.byte	35                              @ DW_OP_plus_uconst
	.byte	160                             @ 288
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	224                             @ 224
	.byte	1                               @ 
	.long	.Ltmp176-.Lfunc_begin3
	.long	.Ltmp177-.Lfunc_begin3
	.short	17                              @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	136                             @ 136
	.byte	1                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	152                             @ 280
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	12                              @ 12
	.byte	125                             @ DW_OP_breg13
	.byte	136                             @ 136
	.byte	1                               @ 
	.byte	35                              @ DW_OP_plus_uconst
	.byte	164                             @ 292
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	220                             @ 220
	.byte	1                               @ 
	.long	.Ltmp177-.Lfunc_begin3
	.long	.Ltmp178-.Lfunc_begin3
	.short	17                              @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	136                             @ 136
	.byte	1                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	152                             @ 280
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	16                              @ 16
	.byte	125                             @ DW_OP_breg13
	.byte	136                             @ 136
	.byte	1                               @ 
	.byte	35                              @ DW_OP_plus_uconst
	.byte	168                             @ 296
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	216                             @ 216
	.byte	1                               @ 
	.long	.Ltmp178-.Lfunc_begin3
	.long	.Ltmp179-.Lfunc_begin3
	.short	17                              @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	136                             @ 136
	.byte	1                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	152                             @ 280
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	20                              @ 20
	.byte	125                             @ DW_OP_breg13
	.byte	136                             @ 136
	.byte	1                               @ 
	.byte	35                              @ DW_OP_plus_uconst
	.byte	172                             @ 300
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	212                             @ 212
	.byte	1                               @ 
	.long	.Ltmp179-.Lfunc_begin3
	.long	.Ltmp180-.Lfunc_begin3
	.short	17                              @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	136                             @ 136
	.byte	1                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	152                             @ 280
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	24                              @ 24
	.byte	125                             @ DW_OP_breg13
	.byte	136                             @ 136
	.byte	1                               @ 
	.byte	35                              @ DW_OP_plus_uconst
	.byte	176                             @ 304
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	208                             @ 208
	.byte	1                               @ 
	.long	.Ltmp180-.Lfunc_begin3
	.long	.Ltmp181-.Lfunc_begin3
	.short	17                              @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	136                             @ 136
	.byte	1                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	152                             @ 280
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	28                              @ 28
	.byte	125                             @ DW_OP_breg13
	.byte	136                             @ 136
	.byte	1                               @ 
	.byte	35                              @ DW_OP_plus_uconst
	.byte	180                             @ 308
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	204                             @ 204
	.byte	1                               @ 
	.long	.Ltmp181-.Lfunc_begin3
	.long	.Ltmp214-.Lfunc_begin3
	.short	17                              @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	136                             @ 136
	.byte	1                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	152                             @ 280
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	32                              @ 32
	.byte	125                             @ DW_OP_breg13
	.byte	136                             @ 136
	.byte	1                               @ 
	.byte	35                              @ DW_OP_plus_uconst
	.byte	184                             @ 312
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	200                             @ 200
	.byte	1                               @ 
	.long	.Ltmp214-.Lfunc_begin3
	.long	.Ltmp216-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	136                             @ 136
	.byte	1                               @ 
	.long	0
	.long	0
.Ldebug_loc26:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp107-.Lfunc_begin3
	.long	.Ltmp111-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	248                             @ 120
	.byte	0                               @ 
	.long	.Ltmp112-.Lfunc_begin3
	.long	.Ltmp165-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	248                             @ 120
	.byte	0                               @ 
	.long	.Ltmp165-.Lfunc_begin3
	.long	.Ltmp169-.Lfunc_begin3
	.short	16                              @ Loc expr size
	.byte	48                              @ DW_OP_lit0
	.byte	159                             @ DW_OP_stack_value
	.byte	147                             @ DW_OP_piece
	.byte	4                               @ 4
	.byte	48                              @ DW_OP_lit0
	.byte	159                             @ DW_OP_stack_value
	.byte	147                             @ DW_OP_piece
	.byte	4                               @ 4
	.byte	48                              @ DW_OP_lit0
	.byte	159                             @ DW_OP_stack_value
	.byte	147                             @ DW_OP_piece
	.byte	4                               @ 4
	.byte	48                              @ DW_OP_lit0
	.byte	159                             @ DW_OP_stack_value
	.byte	147                             @ DW_OP_piece
	.byte	4                               @ 4
	.long	.Ltmp169-.Lfunc_begin3
	.long	.Ltmp183-.Lfunc_begin3
	.short	17                              @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	248                             @ 120
	.byte	0                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	4                               @ 4
	.byte	48                              @ DW_OP_lit0
	.byte	159                             @ DW_OP_stack_value
	.byte	147                             @ DW_OP_piece
	.byte	4                               @ 4
	.byte	48                              @ DW_OP_lit0
	.byte	159                             @ DW_OP_stack_value
	.byte	147                             @ DW_OP_piece
	.byte	4                               @ 4
	.byte	48                              @ DW_OP_lit0
	.byte	159                             @ DW_OP_stack_value
	.byte	147                             @ DW_OP_piece
	.byte	4                               @ 4
	.long	.Ltmp183-.Lfunc_begin3
	.long	.Ltmp214-.Lfunc_begin3
	.short	20                              @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	248                             @ 120
	.byte	0                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	4                               @ 4
	.byte	48                              @ DW_OP_lit0
	.byte	159                             @ DW_OP_stack_value
	.byte	147                             @ DW_OP_piece
	.byte	4                               @ 4
	.byte	125                             @ DW_OP_breg13
	.byte	248                             @ 120
	.byte	0                               @ 
	.byte	35                              @ DW_OP_plus_uconst
	.byte	8                               @ 8
	.byte	147                             @ DW_OP_piece
	.byte	4                               @ 4
	.byte	48                              @ DW_OP_lit0
	.byte	159                             @ DW_OP_stack_value
	.byte	147                             @ DW_OP_piece
	.byte	4                               @ 4
	.long	.Ltmp214-.Lfunc_begin3
	.long	.Ltmp216-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	248                             @ 120
	.byte	0                               @ 
	.long	0
	.long	0
.Ldebug_loc27:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp108-.Lfunc_begin3
	.long	.Ltmp111-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp112-.Lfunc_begin3
	.long	.Ltmp144-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp214-.Lfunc_begin3
	.long	.Ltmp216-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	0
	.long	0
.Ldebug_loc28:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp141-.Lfunc_begin3
	.long	.Ltmp142-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	132                             @ 260
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc29:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp138-.Lfunc_begin3
	.long	.Ltmp140-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc30:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp139-.Lfunc_begin3
	.long	.Ltmp144-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc31:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp149-.Lfunc_begin3
	.long	.Ltmp154-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc32:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp157-.Lfunc_begin3
	.long	.Ltmp171-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc33:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp155-.Lfunc_begin3
	.long	.Ltmp156-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp156-.Lfunc_begin3
	.long	.Ltmp214-.Lfunc_begin3
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	20                              @ 20
	.long	0
	.long	0
.Ldebug_loc34:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp158-.Lfunc_begin3
	.long	.Ltmp171-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	132                             @ 260
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc35:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp159-.Lfunc_begin3
	.long	.Ltmp189-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	0
	.long	0
.Ldebug_loc36:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp159-.Lfunc_begin3
	.long	.Ltmp189-.Lfunc_begin3
	.short	2                               @ Loc expr size
	.byte	48                              @ DW_OP_lit0
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc37:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp165-.Lfunc_begin3
	.long	.Ltmp184-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	90                              @ DW_OP_reg10
	.long	.Ltmp184-.Lfunc_begin3
	.long	.Ltmp214-.Lfunc_begin3
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	12                              @ 12
	.long	0
	.long	0
.Ldebug_loc38:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp167-.Lfunc_begin3
	.long	.Ltmp173-.Lfunc_begin3
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	12                              @ 12
	.long	.Ltmp173-.Lfunc_begin3
	.long	.Ltmp175-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	0
	.long	0
.Ldebug_loc39:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp167-.Lfunc_begin3
	.long	.Ltmp189-.Lfunc_begin3
	.short	4                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	248                             @ 120
	.byte	0                               @ 
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc40:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp167-.Lfunc_begin3
	.long	.Ltmp189-.Lfunc_begin3
	.short	4                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	136                             @ 136
	.byte	1                               @ 
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc41:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp167-.Lfunc_begin3
	.long	.Ltmp174-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	0
	.long	0
.Ldebug_loc42:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp167-.Lfunc_begin3
	.long	.Ltmp189-.Lfunc_begin3
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	20                              @ 20
	.long	0
	.long	0
.Ldebug_loc43:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp188-.Lfunc_begin3
	.long	.Ltmp211-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	0
	.long	0
.Ldebug_loc44:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp188-.Lfunc_begin3
	.long	.Ltmp211-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	89                              @ DW_OP_reg9
	.long	0
	.long	0
.Ldebug_loc45:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp188-.Lfunc_begin3
	.long	.Ltmp190-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp190-.Lfunc_begin3
	.long	.Ltmp203-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	.Ltmp206-.Lfunc_begin3
	.long	.Ltmp208-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	0
	.long	0
.Ldebug_loc46:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp188-.Lfunc_begin3
	.long	.Ltmp190-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp190-.Lfunc_begin3
	.long	.Ltmp193-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp193-.Lfunc_begin3
	.long	.Ltmp194-.Lfunc_begin3
	.short	5                               @ Loc expr size
	.byte	113                             @ DW_OP_breg1
	.byte	0                               @ 0
	.byte	49                              @ DW_OP_lit1
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp194-.Lfunc_begin3
	.long	.Ltmp197-.Lfunc_begin3
	.short	5                               @ Loc expr size
	.byte	113                             @ DW_OP_breg1
	.byte	0                               @ 0
	.byte	50                              @ DW_OP_lit2
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp197-.Lfunc_begin3
	.long	.Ltmp200-.Lfunc_begin3
	.short	5                               @ Loc expr size
	.byte	113                             @ DW_OP_breg1
	.byte	0                               @ 0
	.byte	51                              @ DW_OP_lit3
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp200-.Lfunc_begin3
	.long	.Ltmp201-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp201-.Lfunc_begin3
	.long	.Ltmp203-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	113                             @ DW_OP_breg1
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp203-.Lfunc_begin3
	.long	.Ltmp204-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp204-.Lfunc_begin3
	.long	.Ltmp205-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	.Ltmp206-.Lfunc_begin3
	.long	.Ltmp208-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	113                             @ DW_OP_breg1
	.byte	2                               @ 2
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp208-.Lfunc_begin3
	.long	.Ltmp209-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp209-.Lfunc_begin3
	.long	.Ltmp210-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc47:
	.long	-1
	.long	.Lfunc_begin4                   @   base address
	.long	.Lfunc_begin4-.Lfunc_begin4
	.long	.Ltmp222-.Lfunc_begin4
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp222-.Lfunc_begin4
	.long	.Ltmp236-.Lfunc_begin4
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	0
	.long	0
.Ldebug_loc48:
	.long	-1
	.long	.Lfunc_begin4                   @   base address
	.long	.Lfunc_begin4-.Lfunc_begin4
	.long	.Ltmp219-.Lfunc_begin4
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp219-.Lfunc_begin4
	.long	.Ltmp236-.Lfunc_begin4
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	0
	.long	0
.Ldebug_loc49:
	.long	-1
	.long	.Lfunc_begin4                   @   base address
	.long	.Lfunc_begin4-.Lfunc_begin4
	.long	.Ltmp220-.Lfunc_begin4
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp220-.Lfunc_begin4
	.long	.Ltmp235-.Lfunc_begin4
	.short	1                               @ Loc expr size
	.byte	90                              @ DW_OP_reg10
	.long	.Ltmp235-.Lfunc_begin4
	.long	.Lfunc_end4-.Lfunc_begin4
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	82                              @ DW_OP_reg2
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc50:
	.long	-1
	.long	.Lfunc_begin4                   @   base address
	.long	.Lfunc_begin4-.Lfunc_begin4
	.long	.Ltmp221-.Lfunc_begin4
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp221-.Lfunc_begin4
	.long	.Ltmp225-.Lfunc_begin4
	.short	1                               @ Loc expr size
	.byte	89                              @ DW_OP_reg9
	.long	.Ltmp225-.Lfunc_begin4
	.long	.Lfunc_end4-.Lfunc_begin4
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	83                              @ DW_OP_reg3
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc51:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Lfunc_begin5-.Lfunc_begin5
	.long	.Ltmp238-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp238-.Lfunc_begin5
	.long	.Ltmp247-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	91                              @ DW_OP_reg11
	.long	.Ltmp247-.Lfunc_begin5
	.long	.Ltmp248-.Lfunc_begin5
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	80                              @ DW_OP_reg0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp248-.Lfunc_begin5
	.long	.Ltmp344-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	91                              @ DW_OP_reg11
	.long	.Ltmp346-.Lfunc_begin5
	.long	.Ltmp499-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	91                              @ DW_OP_reg11
	.long	0
	.long	0
.Ldebug_loc52:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Lfunc_begin5-.Lfunc_begin5
	.long	.Ltmp242-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp242-.Lfunc_begin5
	.long	.Ltmp245-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	.Ltmp248-.Lfunc_begin5
	.long	.Ltmp289-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	.Ltmp294-.Lfunc_begin5
	.long	.Ltmp296-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	0
	.long	0
.Ldebug_loc53:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Lfunc_begin5-.Lfunc_begin5
	.long	.Ltmp243-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp243-.Lfunc_begin5
	.long	.Ltmp246-.Lfunc_begin5
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	82                              @ DW_OP_reg2
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp248-.Lfunc_begin5
	.long	.Ltmp344-.Lfunc_begin5
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	82                              @ DW_OP_reg2
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp346-.Lfunc_begin5
	.long	.Ltmp499-.Lfunc_begin5
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	82                              @ DW_OP_reg2
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc54:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Lfunc_begin5-.Lfunc_begin5
	.long	.Ltmp241-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp241-.Lfunc_begin5
	.long	.Ltmp245-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	90                              @ DW_OP_reg10
	.long	.Ltmp248-.Lfunc_begin5
	.long	.Ltmp287-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	90                              @ DW_OP_reg10
	.long	.Ltmp287-.Lfunc_begin5
	.long	.Ltmp344-.Lfunc_begin5
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	8                               @ 8
	.long	.Ltmp346-.Lfunc_begin5
	.long	.Ltmp463-.Lfunc_begin5
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	8                               @ 8
	.long	.Ltmp463-.Lfunc_begin5
	.long	.Ltmp466-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	92                              @ DW_OP_reg12
	.long	.Ltmp480-.Lfunc_begin5
	.long	.Ltmp481-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	92                              @ DW_OP_reg12
	.long	0
	.long	0
.Ldebug_loc55:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp237-.Lfunc_begin5
	.long	.Ltmp344-.Lfunc_begin5
	.short	2                               @ Loc expr size
	.byte	119                             @ DW_OP_breg7
	.byte	8                               @ 8
	.long	.Ltmp346-.Lfunc_begin5
	.long	.Ltmp499-.Lfunc_begin5
	.short	2                               @ Loc expr size
	.byte	119                             @ DW_OP_breg7
	.byte	8                               @ 8
	.long	0
	.long	0
.Ldebug_loc56:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp244-.Lfunc_begin5
	.long	.Ltmp245-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp248-.Lfunc_begin5
	.long	.Ltmp249-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	0
	.long	0
.Ldebug_loc57:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp253-.Lfunc_begin5
	.long	.Ltmp255-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp255-.Lfunc_begin5
	.long	.Ltmp344-.Lfunc_begin5
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	16                              @ 16
	.long	.Ltmp346-.Lfunc_begin5
	.long	.Ltmp499-.Lfunc_begin5
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	16                              @ 16
	.long	0
	.long	0
.Ldebug_loc58:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp254-.Lfunc_begin5
	.long	.Ltmp256-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp256-.Lfunc_begin5
	.long	.Ltmp344-.Lfunc_begin5
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	4                               @ 4
	.long	.Ltmp346-.Lfunc_begin5
	.long	.Ltmp499-.Lfunc_begin5
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	4                               @ 4
	.long	0
	.long	0
.Ldebug_loc59:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp257-.Lfunc_begin5
	.long	.Ltmp283-.Lfunc_begin5
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	20                              @ 20
	.long	0
	.long	0
.Ldebug_loc60:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp257-.Lfunc_begin5
	.long	.Ltmp283-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	90                              @ DW_OP_reg10
	.long	0
	.long	0
.Ldebug_loc61:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp257-.Lfunc_begin5
	.long	.Ltmp261-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp261-.Lfunc_begin5
	.long	.Ltmp275-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp278-.Lfunc_begin5
	.long	.Ltmp280-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	0
	.long	0
.Ldebug_loc62:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp257-.Lfunc_begin5
	.long	.Ltmp261-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp261-.Lfunc_begin5
	.long	.Ltmp265-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp265-.Lfunc_begin5
	.long	.Ltmp266-.Lfunc_begin5
	.short	5                               @ Loc expr size
	.byte	113                             @ DW_OP_breg1
	.byte	0                               @ 0
	.byte	49                              @ DW_OP_lit1
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp266-.Lfunc_begin5
	.long	.Ltmp269-.Lfunc_begin5
	.short	5                               @ Loc expr size
	.byte	113                             @ DW_OP_breg1
	.byte	0                               @ 0
	.byte	50                              @ DW_OP_lit2
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp269-.Lfunc_begin5
	.long	.Ltmp272-.Lfunc_begin5
	.short	5                               @ Loc expr size
	.byte	113                             @ DW_OP_breg1
	.byte	0                               @ 0
	.byte	51                              @ DW_OP_lit3
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp272-.Lfunc_begin5
	.long	.Ltmp273-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp273-.Lfunc_begin5
	.long	.Ltmp275-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	113                             @ DW_OP_breg1
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp275-.Lfunc_begin5
	.long	.Ltmp276-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp276-.Lfunc_begin5
	.long	.Ltmp277-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	.Ltmp278-.Lfunc_begin5
	.long	.Ltmp280-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	113                             @ DW_OP_breg1
	.byte	2                               @ 2
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp280-.Lfunc_begin5
	.long	.Ltmp281-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp281-.Lfunc_begin5
	.long	.Ltmp282-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc63:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp284-.Lfunc_begin5
	.long	.Ltmp295-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	88                              @ DW_OP_reg8
	.long	.Ltmp297-.Lfunc_begin5
	.long	.Ltmp299-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	88                              @ DW_OP_reg8
	.long	0
	.long	0
.Ldebug_loc64:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp291-.Lfunc_begin5
	.long	.Ltmp293-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp297-.Lfunc_begin5
	.long	.Ltmp301-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp321-.Lfunc_begin5
	.long	.Ltmp323-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp326-.Lfunc_begin5
	.long	.Ltmp329-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp336-.Lfunc_begin5
	.long	.Ltmp338-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp341-.Lfunc_begin5
	.long	.Ltmp342-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	0
	.long	0
.Ldebug_loc65:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp284-.Lfunc_begin5
	.long	.Ltmp295-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	88                              @ DW_OP_reg8
	.long	.Ltmp297-.Lfunc_begin5
	.long	.Ltmp299-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	88                              @ DW_OP_reg8
	.long	0
	.long	0
.Ldebug_loc66:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp290-.Lfunc_begin5
	.long	.Ltmp294-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp297-.Lfunc_begin5
	.long	.Ltmp299-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	0
	.long	0
.Ldebug_loc67:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp299-.Lfunc_begin5
	.long	.Ltmp315-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	88                              @ DW_OP_reg8
	.long	.Ltmp328-.Lfunc_begin5
	.long	.Ltmp339-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp339-.Lfunc_begin5
	.long	.Ltmp340-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	0
	.long	0
.Ldebug_loc68:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp300-.Lfunc_begin5
	.long	.Ltmp306-.Lfunc_begin5
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	16                              @ 16
	.long	.Ltmp306-.Lfunc_begin5
	.long	.Ltmp307-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp307-.Lfunc_begin5
	.long	.Ltmp314-.Lfunc_begin5
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	16                              @ 16
	.long	0
	.long	0
.Ldebug_loc69:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp317-.Lfunc_begin5
	.long	.Ltmp325-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp326-.Lfunc_begin5
	.long	.Ltmp328-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	0
	.long	0
.Ldebug_loc70:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp317-.Lfunc_begin5
	.long	.Ltmp325-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp326-.Lfunc_begin5
	.long	.Ltmp328-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	0
	.long	0
.Ldebug_loc71:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp320-.Lfunc_begin5
	.long	.Ltmp324-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp326-.Lfunc_begin5
	.long	.Ltmp328-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	0
	.long	0
.Ldebug_loc72:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp335-.Lfunc_begin5
	.long	.Ltmp339-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	0
	.long	0
.Ldebug_loc73:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp347-.Lfunc_begin5
	.long	.Ltmp348-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	133                             @ 261
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc74:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp349-.Lfunc_begin5
	.long	.Ltmp354-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp452-.Lfunc_begin5
	.long	.Ltmp455-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc75:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp355-.Lfunc_begin5
	.long	.Ltmp444-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	136                             @ 264
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc76:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp356-.Lfunc_begin5
	.long	.Ltmp358-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc77:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp357-.Lfunc_begin5
	.long	.Ltmp443-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	138                             @ 266
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc78:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp361-.Lfunc_begin5
	.long	.Ltmp364-.Lfunc_begin5
	.short	7                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	128                             @ -1073741824
	.byte	128                             @ 
	.byte	128                             @ 
	.byte	128                             @ 
	.byte	124                             @ 
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp364-.Lfunc_begin5
	.long	.Ltmp371-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	.Ltmp371-.Lfunc_begin5
	.long	.Ltmp385-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp385-.Lfunc_begin5
	.long	.Ltmp388-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	.Ltmp388-.Lfunc_begin5
	.long	.Ltmp390-.Lfunc_begin5
	.short	7                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	128                             @ -1073741824
	.byte	128                             @ 
	.byte	128                             @ 
	.byte	128                             @ 
	.byte	124                             @ 
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp390-.Lfunc_begin5
	.long	.Ltmp409-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	.Ltmp410-.Lfunc_begin5
	.long	.Ltmp411-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	0
	.long	0
.Ldebug_loc79:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp361-.Lfunc_begin5
	.long	.Ltmp364-.Lfunc_begin5
	.short	7                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	128                             @ 1073741824
	.byte	128                             @ 
	.byte	128                             @ 
	.byte	128                             @ 
	.byte	4                               @ 
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp364-.Lfunc_begin5
	.long	.Ltmp388-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp388-.Lfunc_begin5
	.long	.Ltmp390-.Lfunc_begin5
	.short	7                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	128                             @ 1073741824
	.byte	128                             @ 
	.byte	128                             @ 
	.byte	128                             @ 
	.byte	4                               @ 
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp390-.Lfunc_begin5
	.long	.Ltmp412-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	0
	.long	0
.Ldebug_loc80:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp361-.Lfunc_begin5
	.long	.Ltmp364-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp364-.Lfunc_begin5
	.long	.Ltmp367-.Lfunc_begin5
	.short	15                              @ Loc expr size
	.byte	113                             @ DW_OP_breg1
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	96                              @ -32
	.byte	121                             @ DW_OP_breg9
	.byte	0                               @ 0
	.byte	34                              @ DW_OP_plus
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	32                              @ 32
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp388-.Lfunc_begin5
	.long	.Ltmp390-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp390-.Lfunc_begin5
	.long	.Ltmp393-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp393-.Lfunc_begin5
	.long	.Ltmp397-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp397-.Lfunc_begin5
	.long	.Ltmp400-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp400-.Lfunc_begin5
	.long	.Ltmp404-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	2                               @ 2
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp404-.Lfunc_begin5
	.long	.Ltmp409-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp414-.Lfunc_begin5
	.long	.Ltmp418-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp418-.Lfunc_begin5
	.long	.Ltmp419-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp419-.Lfunc_begin5
	.long	.Ltmp420-.Lfunc_begin5
	.short	5                               @ Loc expr size
	.byte	114                             @ DW_OP_breg2
	.byte	0                               @ 0
	.byte	49                              @ DW_OP_lit1
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp420-.Lfunc_begin5
	.long	.Ltmp421-.Lfunc_begin5
	.short	5                               @ Loc expr size
	.byte	114                             @ DW_OP_breg2
	.byte	0                               @ 0
	.byte	50                              @ DW_OP_lit2
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp421-.Lfunc_begin5
	.long	.Ltmp424-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp424-.Lfunc_begin5
	.long	.Ltmp427-.Lfunc_begin5
	.short	5                               @ Loc expr size
	.byte	114                             @ DW_OP_breg2
	.byte	0                               @ 0
	.byte	51                              @ DW_OP_lit3
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp427-.Lfunc_begin5
	.long	.Ltmp430-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp430-.Lfunc_begin5
	.long	.Ltmp432-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	114                             @ DW_OP_breg2
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp432-.Lfunc_begin5
	.long	.Ltmp434-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp435-.Lfunc_begin5
	.long	.Ltmp437-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	114                             @ DW_OP_breg2
	.byte	2                               @ 2
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp437-.Lfunc_begin5
	.long	.Ltmp438-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp440-.Lfunc_begin5
	.long	.Ltmp444-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp462-.Lfunc_begin5
	.long	.Ltmp466-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp466-.Lfunc_begin5
	.long	.Ltmp467-.Lfunc_begin5
	.short	17                              @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	64                              @ -64
	.byte	125                             @ DW_OP_breg13
	.byte	16                              @ 16
	.byte	6                               @ DW_OP_deref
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
	.long	.Ltmp474-.Lfunc_begin5
	.long	.Ltmp475-.Lfunc_begin5
	.short	20                              @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	64                              @ -64
	.byte	125                             @ DW_OP_breg13
	.byte	16                              @ 16
	.byte	6                               @ DW_OP_deref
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
	.long	.Ltmp475-.Lfunc_begin5
	.long	.Ltmp476-.Lfunc_begin5
	.short	20                              @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	64                              @ -64
	.byte	125                             @ DW_OP_breg13
	.byte	16                              @ 16
	.byte	6                               @ DW_OP_deref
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
	.long	.Ltmp476-.Lfunc_begin5
	.long	.Ltmp477-.Lfunc_begin5
	.short	20                              @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	64                              @ -64
	.byte	125                             @ DW_OP_breg13
	.byte	16                              @ 16
	.byte	6                               @ DW_OP_deref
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
	.long	.Ltmp477-.Lfunc_begin5
	.long	.Ltmp480-.Lfunc_begin5
	.short	20                              @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	64                              @ -64
	.byte	125                             @ DW_OP_breg13
	.byte	16                              @ 16
	.byte	6                               @ DW_OP_deref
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
	.long	.Ltmp480-.Lfunc_begin5
	.long	.Ltmp481-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp481-.Lfunc_begin5
	.long	.Ltmp484-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp484-.Lfunc_begin5
	.long	.Ltmp486-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	112                             @ DW_OP_breg0
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp486-.Lfunc_begin5
	.long	.Ltmp490-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp491-.Lfunc_begin5
	.long	.Ltmp493-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	112                             @ DW_OP_breg0
	.byte	2                               @ 2
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp493-.Lfunc_begin5
	.long	.Ltmp494-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp495-.Lfunc_begin5
	.long	.Ltmp498-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc81:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp442-.Lfunc_begin5
	.long	.Ltmp444-.Lfunc_begin5
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	0
	.long	0
.Ldebug_loc82:
	.long	-1
	.long	.Lfunc_begin5                   @   base address
	.long	.Ltmp445-.Lfunc_begin5
	.long	.Ltmp452-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	136                             @ 264
	.byte	2                               @ 
	.long	.Ltmp456-.Lfunc_begin5
	.long	.Ltmp462-.Lfunc_begin5
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	136                             @ 264
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc83:
	.long	-1
	.long	.Lfunc_begin6                   @   base address
	.long	.Lfunc_begin6-.Lfunc_begin6
	.long	.Ltmp507-.Lfunc_begin6
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp507-.Lfunc_begin6
	.long	.Ltmp566-.Lfunc_begin6
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	80                              @ DW_OP_reg0
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc84:
	.long	-1
	.long	.Lfunc_begin6                   @   base address
	.long	.Lfunc_begin6-.Lfunc_begin6
	.long	.Ltmp504-.Lfunc_begin6
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp504-.Lfunc_begin6
	.long	.Ltmp566-.Lfunc_begin6
	.short	1                               @ Loc expr size
	.byte	88                              @ DW_OP_reg8
	.long	0
	.long	0
.Ldebug_loc85:
	.long	-1
	.long	.Lfunc_begin6                   @   base address
	.long	.Ltmp502-.Lfunc_begin6
	.long	.Ltmp567-.Lfunc_begin6
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	0
	.long	0
.Ldebug_loc86:
	.long	-1
	.long	.Lfunc_begin6                   @   base address
	.long	.Ltmp502-.Lfunc_begin6
	.long	.Ltmp529-.Lfunc_begin6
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
	.long	.Ltmp529-.Lfunc_begin6
	.long	.Ltmp547-.Lfunc_begin6
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc87:
	.long	-1
	.long	.Lfunc_begin6                   @   base address
	.long	.Ltmp502-.Lfunc_begin6
	.long	.Ltmp510-.Lfunc_begin6
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp510-.Lfunc_begin6
	.long	.Ltmp519-.Lfunc_begin6
	.short	9                               @ Loc expr size
	.byte	118                             @ DW_OP_breg6
	.byte	0                               @ 0
	.byte	117                             @ DW_OP_breg5
	.byte	0                               @ 0
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	127                             @ -1
	.byte	27                              @ DW_OP_div
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp522-.Lfunc_begin6
	.long	.Ltmp528-.Lfunc_begin6
	.short	12                              @ Loc expr size
	.byte	118                             @ DW_OP_breg6
	.byte	0                               @ 0
	.byte	117                             @ DW_OP_breg5
	.byte	0                               @ 0
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	127                             @ -1
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	1                               @ 1
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp529-.Lfunc_begin6
	.long	.Ltmp535-.Lfunc_begin6
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp535-.Lfunc_begin6
	.long	.Ltmp538-.Lfunc_begin6
	.short	5                               @ Loc expr size
	.byte	114                             @ DW_OP_breg2
	.byte	0                               @ 0
	.byte	51                              @ DW_OP_lit3
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp538-.Lfunc_begin6
	.long	.Ltmp539-.Lfunc_begin6
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp550-.Lfunc_begin6
	.long	.Ltmp553-.Lfunc_begin6
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp553-.Lfunc_begin6
	.long	.Ltmp557-.Lfunc_begin6
	.short	5                               @ Loc expr size
	.byte	113                             @ DW_OP_breg1
	.byte	0                               @ 0
	.byte	51                              @ DW_OP_lit3
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp557-.Lfunc_begin6
	.long	.Ltmp558-.Lfunc_begin6
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	0
	.long	0
.Ldebug_loc88:
	.long	-1
	.long	.Lfunc_begin6                   @   base address
	.long	.Ltmp508-.Lfunc_begin6
	.long	.Ltmp509-.Lfunc_begin6
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc89:
	.long	-1
	.long	.Lfunc_begin6                   @   base address
	.long	.Ltmp511-.Lfunc_begin6
	.long	.Ltmp512-.Lfunc_begin6
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc90:
	.long	-1
	.long	.Lfunc_begin6                   @   base address
	.long	.Ltmp512-.Lfunc_begin6
	.long	.Ltmp513-.Lfunc_begin6
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc91:
	.long	-1
	.long	.Lfunc_begin6                   @   base address
	.long	.Ltmp514-.Lfunc_begin6
	.long	.Ltmp516-.Lfunc_begin6
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	136                             @ 264
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc92:
	.long	-1
	.long	.Lfunc_begin6                   @   base address
	.long	.Ltmp516-.Lfunc_begin6
	.long	.Ltmp524-.Lfunc_begin6
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	136                             @ 264
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc93:
	.long	-1
	.long	.Lfunc_begin6                   @   base address
	.long	.Ltmp520-.Lfunc_begin6
	.long	.Ltmp524-.Lfunc_begin6
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc94:
	.long	-1
	.long	.Lfunc_begin7                   @   base address
	.long	.Lfunc_begin7-.Lfunc_begin7
	.long	.Ltmp569-.Lfunc_begin7
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp569-.Lfunc_begin7
	.long	.Ltmp576-.Lfunc_begin7
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	0
	.long	0
.Ldebug_loc95:
	.long	-1
	.long	.Lfunc_begin7                   @   base address
	.long	.Lfunc_begin7-.Lfunc_begin7
	.long	.Ltmp574-.Lfunc_begin7
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp574-.Lfunc_begin7
	.long	.Ltmp575-.Lfunc_begin7
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	81                              @ DW_OP_reg1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp575-.Lfunc_begin7
	.long	.Lfunc_end7-.Lfunc_begin7
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	0
	.long	0
.Ldebug_loc96:
	.long	-1
	.long	.Lfunc_begin8                   @   base address
	.long	.Lfunc_begin8-.Lfunc_begin8
	.long	.Ltmp581-.Lfunc_begin8
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp581-.Lfunc_begin8
	.long	.Ltmp582-.Lfunc_begin8
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	80                              @ DW_OP_reg0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp582-.Lfunc_begin8
	.long	.Ltmp583-.Lfunc_begin8
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp583-.Lfunc_begin8
	.long	.Ltmp584-.Lfunc_begin8
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	80                              @ DW_OP_reg0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp584-.Lfunc_begin8
	.long	.Ltmp585-.Lfunc_begin8
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp585-.Lfunc_begin8
	.long	.Ltmp586-.Lfunc_begin8
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	80                              @ DW_OP_reg0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp586-.Lfunc_begin8
	.long	.Ltmp587-.Lfunc_begin8
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp587-.Lfunc_begin8
	.long	.Lfunc_end8-.Lfunc_begin8
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	80                              @ DW_OP_reg0
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc97:
	.long	-1
	.long	.Lfunc_begin9                   @   base address
	.long	.Lfunc_begin9-.Lfunc_begin9
	.long	.Ltmp591-.Lfunc_begin9
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp591-.Lfunc_begin9
	.long	.Ltmp592-.Lfunc_begin9
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	80                              @ DW_OP_reg0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp592-.Lfunc_begin9
	.long	.Ltmp596-.Lfunc_begin9
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp596-.Lfunc_begin9
	.long	.Ltmp597-.Lfunc_begin9
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	80                              @ DW_OP_reg0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp597-.Lfunc_begin9
	.long	.Ltmp598-.Lfunc_begin9
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp598-.Lfunc_begin9
	.long	.Ltmp599-.Lfunc_begin9
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	80                              @ DW_OP_reg0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp599-.Lfunc_begin9
	.long	.Ltmp601-.Lfunc_begin9
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	0
	.long	0
.Ldebug_loc98:
	.long	-1
	.long	.Lfunc_begin10                  @   base address
	.long	.Lfunc_begin10-.Lfunc_begin10
	.long	.Ltmp607-.Lfunc_begin10
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp607-.Lfunc_begin10
	.long	.Ltmp608-.Lfunc_begin10
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	80                              @ DW_OP_reg0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp612-.Lfunc_begin10
	.long	.Ltmp613-.Lfunc_begin10
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp613-.Lfunc_begin10
	.long	.Ltmp614-.Lfunc_begin10
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	80                              @ DW_OP_reg0
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc99:
	.long	-1
	.long	.Lfunc_begin10                  @   base address
	.long	.Lfunc_begin10-.Lfunc_begin10
	.long	.Ltmp606-.Lfunc_begin10
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp606-.Lfunc_begin10
	.long	.Ltmp608-.Lfunc_begin10
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp612-.Lfunc_begin10
	.long	.Ltmp614-.Lfunc_begin10
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	0
	.long	0
.Ldebug_loc100:
	.long	-1
	.long	.Lfunc_begin10                  @   base address
	.long	.Lfunc_begin10-.Lfunc_begin10
	.long	.Ltmp607-.Lfunc_begin10
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	0
	.long	0
.Ldebug_loc101:
	.long	-1
	.long	.Lfunc_begin10                  @   base address
	.long	.Ltmp608-.Lfunc_begin10
	.long	.Ltmp611-.Lfunc_begin10
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp614-.Lfunc_begin10
	.long	.Lfunc_end10-.Lfunc_begin10
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc102:
	.long	-1
	.long	.Lfunc_begin10                  @   base address
	.long	.Ltmp608-.Lfunc_begin10
	.long	.Ltmp611-.Lfunc_begin10
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp614-.Lfunc_begin10
	.long	.Ltmp617-.Lfunc_begin10
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	0
	.long	0
.Ldebug_loc103:
	.long	-1
	.long	.Lfunc_begin10                  @   base address
	.long	.Ltmp608-.Lfunc_begin10
	.long	.Ltmp610-.Lfunc_begin10
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	127                             @ -1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp610-.Lfunc_begin10
	.long	.Ltmp611-.Lfunc_begin10
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp614-.Lfunc_begin10
	.long	.Ltmp617-.Lfunc_begin10
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	0
	.long	0
.Ldebug_loc104:
	.long	-1
	.long	.Lfunc_begin10                  @   base address
	.long	.Ltmp608-.Lfunc_begin10
	.long	.Ltmp611-.Lfunc_begin10
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp614-.Lfunc_begin10
	.long	.Ltmp616-.Lfunc_begin10
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	0
	.long	0
.Ldebug_loc105:
	.long	-1
	.long	.Lfunc_begin11                  @   base address
	.long	.Lfunc_begin11-.Lfunc_begin11
	.long	.Ltmp618-.Lfunc_begin11
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp618-.Lfunc_begin11
	.long	.Ltmp624-.Lfunc_begin11
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp652-.Lfunc_begin11
	.long	.Lfunc_end11-.Lfunc_begin11
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	0
	.long	0
.Ldebug_loc106:
	.long	-1
	.long	.Lfunc_begin11                  @   base address
	.long	.Lfunc_begin11-.Lfunc_begin11
	.long	.Ltmp648-.Lfunc_begin11
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp648-.Lfunc_begin11
	.long	.Ltmp650-.Lfunc_begin11
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	81                              @ DW_OP_reg1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp652-.Lfunc_begin11
	.long	.Lfunc_end11-.Lfunc_begin11
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	0
	.long	0
.Ldebug_loc107:
	.long	-1
	.long	.Lfunc_begin11                  @   base address
	.long	.Ltmp622-.Lfunc_begin11
	.long	.Ltmp626-.Lfunc_begin11
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp653-.Lfunc_begin11
	.long	.Lfunc_end11-.Lfunc_begin11
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	0
	.long	0
.Ldebug_loc108:
	.long	-1
	.long	.Lfunc_begin11                  @   base address
	.long	.Ltmp622-.Lfunc_begin11
	.long	.Ltmp627-.Lfunc_begin11
	.short	2                               @ Loc expr size
	.byte	48                              @ DW_OP_lit0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp627-.Lfunc_begin11
	.long	.Ltmp631-.Lfunc_begin11
	.short	15                              @ Loc expr size
	.byte	116                             @ DW_OP_breg4
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	96                              @ -32
	.byte	113                             @ DW_OP_breg1
	.byte	0                               @ 0
	.byte	34                              @ DW_OP_plus
	.byte	28                              @ DW_OP_minus
	.byte	17                              @ DW_OP_consts
	.byte	32                              @ 32
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp637-.Lfunc_begin11
	.long	.Ltmp640-.Lfunc_begin11
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp640-.Lfunc_begin11
	.long	.Ltmp642-.Lfunc_begin11
	.short	3                               @ Loc expr size
	.byte	114                             @ DW_OP_breg2
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp642-.Lfunc_begin11
	.long	.Ltmp644-.Lfunc_begin11
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp645-.Lfunc_begin11
	.long	.Ltmp647-.Lfunc_begin11
	.short	3                               @ Loc expr size
	.byte	114                             @ DW_OP_breg2
	.byte	2                               @ 2
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp647-.Lfunc_begin11
	.long	.Ltmp649-.Lfunc_begin11
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp653-.Lfunc_begin11
	.long	.Lfunc_end11-.Lfunc_begin11
	.short	2                               @ Loc expr size
	.byte	48                              @ DW_OP_lit0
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
	.byte	3                               @ Abbreviation Code
	.byte	52                              @ DW_TAG_variable
	.byte	0                               @ DW_CHILDREN_no
	.byte	3                               @ DW_AT_name
	.byte	14                              @ DW_FORM_strp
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
	.byte	4                               @ Abbreviation Code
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
	.byte	5                               @ Abbreviation Code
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
	.byte	6                               @ Abbreviation Code
	.byte	1                               @ DW_TAG_array_type
	.byte	1                               @ DW_CHILDREN_yes
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	7                               @ Abbreviation Code
	.byte	33                              @ DW_TAG_subrange_type
	.byte	0                               @ DW_CHILDREN_no
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	55                              @ DW_AT_count
	.byte	11                              @ DW_FORM_data1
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
	.byte	10                              @ Abbreviation Code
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
	.byte	11                              @ Abbreviation Code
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
	.byte	12                              @ Abbreviation Code
	.byte	40                              @ DW_TAG_enumerator
	.byte	0                               @ DW_CHILDREN_no
	.byte	3                               @ DW_AT_name
	.byte	14                              @ DW_FORM_strp
	.byte	28                              @ DW_AT_const_value
	.byte	13                              @ DW_FORM_sdata
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	13                              @ Abbreviation Code
	.byte	40                              @ DW_TAG_enumerator
	.byte	0                               @ DW_CHILDREN_no
	.byte	3                               @ DW_AT_name
	.byte	14                              @ DW_FORM_strp
	.byte	28                              @ DW_AT_const_value
	.byte	15                              @ DW_FORM_udata
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	14                              @ Abbreviation Code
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
	.byte	15                              @ Abbreviation Code
	.byte	15                              @ DW_TAG_pointer_type
	.byte	0                               @ DW_CHILDREN_no
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	16                              @ Abbreviation Code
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
	.byte	17                              @ Abbreviation Code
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
	.byte	18                              @ Abbreviation Code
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
	.byte	19                              @ Abbreviation Code
	.byte	5                               @ DW_TAG_formal_parameter
	.byte	0                               @ DW_CHILDREN_no
	.byte	2                               @ DW_AT_location
	.byte	23                              @ DW_FORM_sec_offset
	.byte	49                              @ DW_AT_abstract_origin
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	20                              @ Abbreviation Code
	.byte	52                              @ DW_TAG_variable
	.byte	0                               @ DW_CHILDREN_no
	.byte	2                               @ DW_AT_location
	.byte	23                              @ DW_FORM_sec_offset
	.byte	49                              @ DW_AT_abstract_origin
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	21                              @ Abbreviation Code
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
	.byte	22                              @ Abbreviation Code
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
	.byte	23                              @ Abbreviation Code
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
	.byte	24                              @ Abbreviation Code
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
	.byte	25                              @ Abbreviation Code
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
	.byte	26                              @ Abbreviation Code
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
	.byte	27                              @ Abbreviation Code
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
	.byte	28                              @ Abbreviation Code
	.byte	5                               @ DW_TAG_formal_parameter
	.byte	0                               @ DW_CHILDREN_no
	.byte	2                               @ DW_AT_location
	.byte	24                              @ DW_FORM_exprloc
	.byte	49                              @ DW_AT_abstract_origin
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	29                              @ Abbreviation Code
	.byte	5                               @ DW_TAG_formal_parameter
	.byte	0                               @ DW_CHILDREN_no
	.byte	28                              @ DW_AT_const_value
	.byte	15                              @ DW_FORM_udata
	.byte	49                              @ DW_AT_abstract_origin
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	30                              @ Abbreviation Code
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
	.byte	31                              @ Abbreviation Code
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
	.byte	32                              @ Abbreviation Code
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
	.byte	33                              @ Abbreviation Code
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
	.byte	34                              @ Abbreviation Code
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
	.byte	35                              @ Abbreviation Code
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
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	36                              @ Abbreviation Code
	.byte	15                              @ DW_TAG_pointer_type
	.byte	0                               @ DW_CHILDREN_no
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	37                              @ Abbreviation Code
	.byte	52                              @ DW_TAG_variable
	.byte	0                               @ DW_CHILDREN_no
	.byte	2                               @ DW_AT_location
	.byte	24                              @ DW_FORM_exprloc
	.byte	49                              @ DW_AT_abstract_origin
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	38                              @ Abbreviation Code
	.byte	11                              @ DW_TAG_lexical_block
	.byte	1                               @ DW_CHILDREN_yes
	.byte	85                              @ DW_AT_ranges
	.byte	23                              @ DW_FORM_sec_offset
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	39                              @ Abbreviation Code
	.ascii	"\211\202\001"                  @ DW_TAG_GNU_call_site
	.byte	0                               @ DW_CHILDREN_no
	.byte	49                              @ DW_AT_abstract_origin
	.byte	19                              @ DW_FORM_ref4
	.ascii	"\225B"                         @ DW_AT_GNU_tail_call
	.byte	25                              @ DW_FORM_flag_present
	.byte	17                              @ DW_AT_low_pc
	.byte	1                               @ DW_FORM_addr
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	40                              @ Abbreviation Code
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
	.byte	60                              @ DW_AT_declaration
	.byte	25                              @ DW_FORM_flag_present
	.byte	63                              @ DW_AT_external
	.byte	25                              @ DW_FORM_flag_present
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	41                              @ Abbreviation Code
	.byte	5                               @ DW_TAG_formal_parameter
	.byte	0                               @ DW_CHILDREN_no
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	42                              @ Abbreviation Code
	.byte	46                              @ DW_TAG_subprogram
	.byte	1                               @ DW_CHILDREN_yes
	.byte	3                               @ DW_AT_name
	.byte	14                              @ DW_FORM_strp
	.byte	58                              @ DW_AT_decl_file
	.byte	11                              @ DW_FORM_data1
	.byte	59                              @ DW_AT_decl_line
	.byte	5                               @ DW_FORM_data2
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
	.byte	43                              @ Abbreviation Code
	.byte	5                               @ DW_TAG_formal_parameter
	.byte	0                               @ DW_CHILDREN_no
	.byte	3                               @ DW_AT_name
	.byte	14                              @ DW_FORM_strp
	.byte	58                              @ DW_AT_decl_file
	.byte	11                              @ DW_FORM_data1
	.byte	59                              @ DW_AT_decl_line
	.byte	5                               @ DW_FORM_data2
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	44                              @ Abbreviation Code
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
	.byte	5                               @ DW_FORM_data2
	.byte	39                              @ DW_AT_prototyped
	.byte	25                              @ DW_FORM_flag_present
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	63                              @ DW_AT_external
	.byte	25                              @ DW_FORM_flag_present
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	45                              @ Abbreviation Code
	.byte	5                               @ DW_TAG_formal_parameter
	.byte	0                               @ DW_CHILDREN_no
	.byte	2                               @ DW_AT_location
	.byte	23                              @ DW_FORM_sec_offset
	.byte	3                               @ DW_AT_name
	.byte	14                              @ DW_FORM_strp
	.byte	58                              @ DW_AT_decl_file
	.byte	11                              @ DW_FORM_data1
	.byte	59                              @ DW_AT_decl_line
	.byte	5                               @ DW_FORM_data2
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	46                              @ Abbreviation Code
	.byte	52                              @ DW_TAG_variable
	.byte	0                               @ DW_CHILDREN_no
	.byte	2                               @ DW_AT_location
	.byte	23                              @ DW_FORM_sec_offset
	.byte	3                               @ DW_AT_name
	.byte	14                              @ DW_FORM_strp
	.byte	58                              @ DW_AT_decl_file
	.byte	11                              @ DW_FORM_data1
	.byte	59                              @ DW_AT_decl_line
	.byte	5                               @ DW_FORM_data2
	.byte	73                              @ DW_AT_type
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	47                              @ Abbreviation Code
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
	.byte	5                               @ DW_FORM_data2
	.byte	87                              @ DW_AT_call_column
	.byte	11                              @ DW_FORM_data1
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	48                              @ Abbreviation Code
	.byte	29                              @ DW_TAG_inlined_subroutine
	.byte	1                               @ DW_CHILDREN_yes
	.byte	49                              @ DW_AT_abstract_origin
	.byte	19                              @ DW_FORM_ref4
	.byte	85                              @ DW_AT_ranges
	.byte	23                              @ DW_FORM_sec_offset
	.byte	88                              @ DW_AT_call_file
	.byte	11                              @ DW_FORM_data1
	.byte	89                              @ DW_AT_call_line
	.byte	5                               @ DW_FORM_data2
	.byte	87                              @ DW_AT_call_column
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
	.byte	1                               @ Abbrev [1] 0xb:0x12d1 DW_TAG_compile_unit
	.long	.Linfo_string0                  @ DW_AT_producer
	.short	12                              @ DW_AT_language
	.long	.Linfo_string1                  @ DW_AT_name
	.long	.Lline_table_start0             @ DW_AT_stmt_list
	.long	.Linfo_string2                  @ DW_AT_comp_dir
	.long	0                               @ DW_AT_low_pc
	.long	.Ldebug_ranges10                @ DW_AT_ranges
	.byte	2                               @ Abbrev [2] 0x26:0x6e DW_TAG_subprogram
	.long	.Linfo_string3                  @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	45                              @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.byte	1                               @ DW_AT_inline
	.byte	3                               @ Abbrev [3] 0x2e:0x11 DW_TAG_variable
	.long	.Linfo_string4                  @ DW_AT_name
	.long	148                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	47                              @ DW_AT_decl_line
	.byte	5                               @ DW_AT_location
	.byte	3
	.long	bank_lists.fz
	.byte	3                               @ Abbrev [3] 0x3f:0x11 DW_TAG_variable
	.long	.Linfo_string7                  @ DW_AT_name
	.long	148                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	47                              @ DW_AT_decl_line
	.byte	5                               @ DW_AT_location
	.byte	3
	.long	bank_lists.ft
	.byte	3                               @ Abbrev [3] 0x50:0x11 DW_TAG_variable
	.long	.Linfo_string8                  @ DW_AT_name
	.long	179                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	48                              @ DW_AT_decl_line
	.byte	5                               @ DW_AT_location
	.byte	3
	.long	bank_lists.cz
	.byte	3                               @ Abbrev [3] 0x61:0x11 DW_TAG_variable
	.long	.Linfo_string9                  @ DW_AT_name
	.long	179                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	48                              @ DW_AT_decl_line
	.byte	5                               @ DW_AT_location
	.byte	3
	.long	bank_lists.ct
	.byte	4                               @ Abbrev [4] 0x72:0xb DW_TAG_formal_parameter
	.long	.Linfo_string29                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	45                              @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	4                               @ Abbrev [4] 0x7d:0xb DW_TAG_formal_parameter
	.long	.Linfo_string30                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	45                              @ DW_AT_decl_line
	.long	492                             @ DW_AT_type
	.byte	5                               @ Abbrev [5] 0x88:0xb DW_TAG_variable
	.long	.Linfo_string41                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	49                              @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	6                               @ Abbrev [6] 0x94:0xc DW_TAG_array_type
	.long	160                             @ DW_AT_type
	.byte	7                               @ Abbrev [7] 0x99:0x6 DW_TAG_subrange_type
	.long	172                             @ DW_AT_type
	.byte	3                               @ DW_AT_count
	.byte	0                               @ End Of Children Mark
	.byte	8                               @ Abbrev [8] 0xa0:0x5 DW_TAG_const_type
	.long	165                             @ DW_AT_type
	.byte	9                               @ Abbrev [9] 0xa5:0x7 DW_TAG_base_type
	.long	.Linfo_string5                  @ DW_AT_name
	.byte	4                               @ DW_AT_encoding
	.byte	8                               @ DW_AT_byte_size
	.byte	10                              @ Abbrev [10] 0xac:0x7 DW_TAG_base_type
	.long	.Linfo_string6                  @ DW_AT_name
	.byte	8                               @ DW_AT_byte_size
	.byte	7                               @ DW_AT_encoding
	.byte	6                               @ Abbrev [6] 0xb3:0xc DW_TAG_array_type
	.long	160                             @ DW_AT_type
	.byte	7                               @ Abbrev [7] 0xb8:0x6 DW_TAG_subrange_type
	.long	172                             @ DW_AT_type
	.byte	2                               @ DW_AT_count
	.byte	0                               @ End Of Children Mark
	.byte	11                              @ Abbrev [11] 0xbf:0x21 DW_TAG_enumeration_type
	.long	224                             @ DW_AT_type
	.byte	4                               @ DW_AT_byte_size
	.byte	2                               @ DW_AT_decl_file
	.byte	61                              @ DW_AT_decl_line
	.byte	12                              @ Abbrev [12] 0xc7:0x6 DW_TAG_enumerator
	.long	.Linfo_string11                 @ DW_AT_name
	.byte	127                             @ DW_AT_const_value
	.byte	12                              @ Abbrev [12] 0xcd:0x6 DW_TAG_enumerator
	.long	.Linfo_string12                 @ DW_AT_name
	.byte	0                               @ DW_AT_const_value
	.byte	12                              @ Abbrev [12] 0xd3:0x6 DW_TAG_enumerator
	.long	.Linfo_string13                 @ DW_AT_name
	.byte	1                               @ DW_AT_const_value
	.byte	12                              @ Abbrev [12] 0xd9:0x6 DW_TAG_enumerator
	.long	.Linfo_string14                 @ DW_AT_name
	.byte	2                               @ DW_AT_const_value
	.byte	0                               @ End Of Children Mark
	.byte	9                               @ Abbrev [9] 0xe0:0x7 DW_TAG_base_type
	.long	.Linfo_string10                 @ DW_AT_name
	.byte	5                               @ DW_AT_encoding
	.byte	4                               @ DW_AT_byte_size
	.byte	11                              @ Abbrev [11] 0xe7:0x15 DW_TAG_enumeration_type
	.long	252                             @ DW_AT_type
	.byte	4                               @ DW_AT_byte_size
	.byte	2                               @ DW_AT_decl_file
	.byte	62                              @ DW_AT_decl_line
	.byte	13                              @ Abbrev [13] 0xef:0x6 DW_TAG_enumerator
	.long	.Linfo_string16                 @ DW_AT_name
	.byte	0                               @ DW_AT_const_value
	.byte	13                              @ Abbrev [13] 0xf5:0x6 DW_TAG_enumerator
	.long	.Linfo_string17                 @ DW_AT_name
	.byte	1                               @ DW_AT_const_value
	.byte	0                               @ End Of Children Mark
	.byte	9                               @ Abbrev [9] 0xfc:0x7 DW_TAG_base_type
	.long	.Linfo_string15                 @ DW_AT_name
	.byte	7                               @ DW_AT_encoding
	.byte	4                               @ DW_AT_byte_size
	.byte	11                              @ Abbrev [11] 0x103:0x2d DW_TAG_enumeration_type
	.long	224                             @ DW_AT_type
	.byte	4                               @ DW_AT_byte_size
	.byte	2                               @ DW_AT_decl_file
	.byte	49                              @ DW_AT_decl_line
	.byte	12                              @ Abbrev [12] 0x10b:0x6 DW_TAG_enumerator
	.long	.Linfo_string18                 @ DW_AT_name
	.byte	0                               @ DW_AT_const_value
	.byte	12                              @ Abbrev [12] 0x111:0x6 DW_TAG_enumerator
	.long	.Linfo_string19                 @ DW_AT_name
	.byte	127                             @ DW_AT_const_value
	.byte	12                              @ Abbrev [12] 0x117:0x6 DW_TAG_enumerator
	.long	.Linfo_string20                 @ DW_AT_name
	.byte	126                             @ DW_AT_const_value
	.byte	12                              @ Abbrev [12] 0x11d:0x6 DW_TAG_enumerator
	.long	.Linfo_string21                 @ DW_AT_name
	.byte	125                             @ DW_AT_const_value
	.byte	12                              @ Abbrev [12] 0x123:0x6 DW_TAG_enumerator
	.long	.Linfo_string22                 @ DW_AT_name
	.byte	124                             @ DW_AT_const_value
	.byte	12                              @ Abbrev [12] 0x129:0x6 DW_TAG_enumerator
	.long	.Linfo_string23                 @ DW_AT_name
	.byte	123                             @ DW_AT_const_value
	.byte	0                               @ End Of Children Mark
	.byte	14                              @ Abbrev [14] 0x130:0xb DW_TAG_typedef
	.long	315                             @ DW_AT_type
	.long	.Linfo_string25                 @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	45                              @ DW_AT_decl_line
	.byte	9                               @ Abbrev [9] 0x13b:0x7 DW_TAG_base_type
	.long	.Linfo_string24                 @ DW_AT_name
	.byte	4                               @ DW_AT_encoding
	.byte	4                               @ DW_AT_byte_size
	.byte	14                              @ Abbrev [14] 0x142:0xb DW_TAG_typedef
	.long	252                             @ DW_AT_type
	.long	.Linfo_string26                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	43                              @ DW_AT_decl_line
	.byte	15                              @ Abbrev [15] 0x14d:0x5 DW_TAG_pointer_type
	.long	304                             @ DW_AT_type
	.byte	15                              @ Abbrev [15] 0x152:0x5 DW_TAG_pointer_type
	.long	165                             @ DW_AT_type
	.byte	15                              @ Abbrev [15] 0x157:0x5 DW_TAG_pointer_type
	.long	224                             @ DW_AT_type
	.byte	14                              @ Abbrev [14] 0x15c:0xb DW_TAG_typedef
	.long	252                             @ DW_AT_type
	.long	.Linfo_string27                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	48                              @ DW_AT_decl_line
	.byte	15                              @ Abbrev [15] 0x167:0x5 DW_TAG_pointer_type
	.long	364                             @ DW_AT_type
	.byte	9                               @ Abbrev [9] 0x16c:0x7 DW_TAG_base_type
	.long	.Linfo_string28                 @ DW_AT_name
	.byte	8                               @ DW_AT_encoding
	.byte	1                               @ DW_AT_byte_size
	.byte	16                              @ Abbrev [16] 0x173:0x21 DW_TAG_subprogram
	.long	.Lfunc_begin0                   @ DW_AT_low_pc
	.long	.Lfunc_end0-.Lfunc_begin0       @ DW_AT_high_pc
	.byte	1                               @ DW_AT_frame_base
	.byte	87
                                        @ DW_AT_GNU_all_call_sites
	.long	.Linfo_string178                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	4                               @ DW_AT_decl_line
                                        @ DW_AT_prototyped
                                        @ DW_AT_external
	.byte	17                              @ Abbrev [17] 0x184:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc0                    @ DW_AT_location
	.long	.Linfo_string84                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	4                               @ DW_AT_decl_line
	.long	4567                            @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	18                              @ Abbrev [18] 0x194:0x58 DW_TAG_subprogram
	.long	.Lfunc_begin1                   @ DW_AT_low_pc
	.long	.Lfunc_end1-.Lfunc_begin1       @ DW_AT_high_pc
	.byte	1                               @ DW_AT_frame_base
	.byte	87
                                        @ DW_AT_GNU_all_call_sites
	.long	633                             @ DW_AT_abstract_origin
	.byte	19                              @ Abbrev [19] 0x1a3:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc1                    @ DW_AT_location
	.long	645                             @ DW_AT_abstract_origin
	.byte	19                              @ Abbrev [19] 0x1ac:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc2                    @ DW_AT_location
	.long	656                             @ DW_AT_abstract_origin
	.byte	20                              @ Abbrev [20] 0x1b5:0x9 DW_TAG_variable
	.long	.Ldebug_loc3                    @ DW_AT_location
	.long	689                             @ DW_AT_abstract_origin
	.byte	20                              @ Abbrev [20] 0x1be:0x9 DW_TAG_variable
	.long	.Ldebug_loc4                    @ DW_AT_location
	.long	700                             @ DW_AT_abstract_origin
	.byte	20                              @ Abbrev [20] 0x1c7:0x9 DW_TAG_variable
	.long	.Ldebug_loc5                    @ DW_AT_location
	.long	667                             @ DW_AT_abstract_origin
	.byte	20                              @ Abbrev [20] 0x1d0:0x9 DW_TAG_variable
	.long	.Ldebug_loc6                    @ DW_AT_location
	.long	678                             @ DW_AT_abstract_origin
	.byte	20                              @ Abbrev [20] 0x1d9:0x9 DW_TAG_variable
	.long	.Ldebug_loc7                    @ DW_AT_location
	.long	711                             @ DW_AT_abstract_origin
	.byte	20                              @ Abbrev [20] 0x1e2:0x9 DW_TAG_variable
	.long	.Ldebug_loc8                    @ DW_AT_location
	.long	722                             @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	15                              @ Abbrev [15] 0x1ec:0x5 DW_TAG_pointer_type
	.long	497                             @ DW_AT_type
	.byte	14                              @ Abbrev [14] 0x1f1:0xb DW_TAG_typedef
	.long	508                             @ DW_AT_type
	.long	.Linfo_string40                 @ DW_AT_name
	.byte	4                               @ DW_AT_decl_file
	.byte	51                              @ DW_AT_decl_line
	.byte	21                              @ Abbrev [21] 0x1fc:0x71 DW_TAG_structure_type
	.byte	96                              @ DW_AT_byte_size
	.byte	4                               @ DW_AT_decl_file
	.byte	47                              @ DW_AT_decl_line
	.byte	22                              @ Abbrev [22] 0x200:0xc DW_TAG_member
	.long	.Linfo_string31                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	4                               @ DW_AT_decl_file
	.byte	48                              @ DW_AT_decl_line
	.byte	0                               @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x20c:0xc DW_TAG_member
	.long	.Linfo_string32                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	4                               @ DW_AT_decl_file
	.byte	48                              @ DW_AT_decl_line
	.byte	4                               @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x218:0xc DW_TAG_member
	.long	.Linfo_string33                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	4                               @ DW_AT_decl_file
	.byte	48                              @ DW_AT_decl_line
	.byte	8                               @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x224:0xc DW_TAG_member
	.long	.Linfo_string34                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	4                               @ DW_AT_decl_file
	.byte	48                              @ DW_AT_decl_line
	.byte	12                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x230:0xc DW_TAG_member
	.long	.Linfo_string35                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	4                               @ DW_AT_decl_file
	.byte	48                              @ DW_AT_decl_line
	.byte	16                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x23c:0xc DW_TAG_member
	.long	.Linfo_string36                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	4                               @ DW_AT_decl_file
	.byte	48                              @ DW_AT_decl_line
	.byte	20                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x248:0xc DW_TAG_member
	.long	.Linfo_string37                 @ DW_AT_name
	.long	621                             @ DW_AT_type
	.byte	4                               @ DW_AT_decl_file
	.byte	49                              @ DW_AT_decl_line
	.byte	24                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x254:0xc DW_TAG_member
	.long	.Linfo_string38                 @ DW_AT_name
	.long	621                             @ DW_AT_type
	.byte	4                               @ DW_AT_decl_file
	.byte	49                              @ DW_AT_decl_line
	.byte	56                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x260:0xc DW_TAG_member
	.long	.Linfo_string39                 @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	4                               @ DW_AT_decl_file
	.byte	50                              @ DW_AT_decl_line
	.byte	88                              @ DW_AT_data_member_location
	.byte	0                               @ End Of Children Mark
	.byte	6                               @ Abbrev [6] 0x26d:0xc DW_TAG_array_type
	.long	165                             @ DW_AT_type
	.byte	7                               @ Abbrev [7] 0x272:0x6 DW_TAG_subrange_type
	.long	172                             @ DW_AT_type
	.byte	4                               @ DW_AT_count
	.byte	0                               @ End Of Children Mark
	.byte	23                              @ Abbrev [23] 0x279:0x65 DW_TAG_subprogram
	.long	.Linfo_string42                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	34                              @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.long	224                             @ DW_AT_type
                                        @ DW_AT_external
	.byte	1                               @ DW_AT_inline
	.byte	4                               @ Abbrev [4] 0x285:0xb DW_TAG_formal_parameter
	.long	.Linfo_string43                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	34                              @ DW_AT_decl_line
	.long	734                             @ DW_AT_type
	.byte	4                               @ Abbrev [4] 0x290:0xb DW_TAG_formal_parameter
	.long	.Linfo_string68                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	34                              @ DW_AT_decl_line
	.long	338                             @ DW_AT_type
	.byte	5                               @ Abbrev [5] 0x29b:0xb DW_TAG_variable
	.long	.Linfo_string69                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	36                              @ DW_AT_decl_line
	.long	165                             @ DW_AT_type
	.byte	5                               @ Abbrev [5] 0x2a6:0xb DW_TAG_variable
	.long	.Linfo_string70                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	36                              @ DW_AT_decl_line
	.long	165                             @ DW_AT_type
	.byte	5                               @ Abbrev [5] 0x2b1:0xb DW_TAG_variable
	.long	.Linfo_string71                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	36                              @ DW_AT_decl_line
	.long	165                             @ DW_AT_type
	.byte	5                               @ Abbrev [5] 0x2bc:0xb DW_TAG_variable
	.long	.Linfo_string72                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	37                              @ DW_AT_decl_line
	.long	165                             @ DW_AT_type
	.byte	5                               @ Abbrev [5] 0x2c7:0xb DW_TAG_variable
	.long	.Linfo_string73                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	38                              @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	5                               @ Abbrev [5] 0x2d2:0xb DW_TAG_variable
	.long	.Linfo_string41                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	38                              @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	15                              @ Abbrev [15] 0x2de:0x5 DW_TAG_pointer_type
	.long	739                             @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x2e3:0x5 DW_TAG_const_type
	.long	744                             @ DW_AT_type
	.byte	14                              @ Abbrev [14] 0x2e8:0xb DW_TAG_typedef
	.long	755                             @ DW_AT_type
	.long	.Linfo_string67                 @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	107                             @ DW_AT_decl_line
	.byte	21                              @ Abbrev [21] 0x2f3:0x125 DW_TAG_structure_type
	.byte	192                             @ DW_AT_byte_size
	.byte	2                               @ DW_AT_decl_file
	.byte	77                              @ DW_AT_decl_line
	.byte	22                              @ Abbrev [22] 0x2f7:0xc DW_TAG_member
	.long	.Linfo_string44                 @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	79                              @ DW_AT_decl_line
	.byte	0                               @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x303:0xc DW_TAG_member
	.long	.Linfo_string45                 @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	80                              @ DW_AT_decl_line
	.byte	8                               @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x30f:0xc DW_TAG_member
	.long	.Linfo_string46                 @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	81                              @ DW_AT_decl_line
	.byte	16                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x31b:0xc DW_TAG_member
	.long	.Linfo_string47                 @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	82                              @ DW_AT_decl_line
	.byte	24                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x327:0xc DW_TAG_member
	.long	.Linfo_string48                 @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	83                              @ DW_AT_decl_line
	.byte	32                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x333:0xc DW_TAG_member
	.long	.Linfo_string49                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	84                              @ DW_AT_decl_line
	.byte	40                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x33f:0xc DW_TAG_member
	.long	.Linfo_string50                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	86                              @ DW_AT_decl_line
	.byte	44                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x34b:0xc DW_TAG_member
	.long	.Linfo_string51                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	87                              @ DW_AT_decl_line
	.byte	48                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x357:0xc DW_TAG_member
	.long	.Linfo_string52                 @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	88                              @ DW_AT_decl_line
	.byte	56                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x363:0xc DW_TAG_member
	.long	.Linfo_string53                 @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	89                              @ DW_AT_decl_line
	.byte	64                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x36f:0xc DW_TAG_member
	.long	.Linfo_string54                 @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	90                              @ DW_AT_decl_line
	.byte	72                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x37b:0xc DW_TAG_member
	.long	.Linfo_string55                 @ DW_AT_name
	.long	1048                            @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	91                              @ DW_AT_decl_line
	.byte	80                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x387:0xc DW_TAG_member
	.long	.Linfo_string56                 @ DW_AT_name
	.long	1060                            @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	92                              @ DW_AT_decl_line
	.byte	104                             @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x393:0xc DW_TAG_member
	.long	.Linfo_string57                 @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	93                              @ DW_AT_decl_line
	.byte	120                             @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x39f:0xc DW_TAG_member
	.long	.Linfo_string29                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	94                              @ DW_AT_decl_line
	.byte	128                             @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x3ab:0xc DW_TAG_member
	.long	.Linfo_string58                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	95                              @ DW_AT_decl_line
	.byte	132                             @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x3b7:0xc DW_TAG_member
	.long	.Linfo_string59                 @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	96                              @ DW_AT_decl_line
	.byte	136                             @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x3c3:0xc DW_TAG_member
	.long	.Linfo_string60                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	97                              @ DW_AT_decl_line
	.byte	144                             @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x3cf:0xc DW_TAG_member
	.long	.Linfo_string61                 @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	98                              @ DW_AT_decl_line
	.byte	152                             @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x3db:0xc DW_TAG_member
	.long	.Linfo_string62                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	99                              @ DW_AT_decl_line
	.byte	160                             @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x3e7:0xc DW_TAG_member
	.long	.Linfo_string63                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	101                             @ DW_AT_decl_line
	.byte	164                             @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x3f3:0xc DW_TAG_member
	.long	.Linfo_string64                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	102                             @ DW_AT_decl_line
	.byte	168                             @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x3ff:0xc DW_TAG_member
	.long	.Linfo_string65                 @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	103                             @ DW_AT_decl_line
	.byte	176                             @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x40b:0xc DW_TAG_member
	.long	.Linfo_string66                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	105                             @ DW_AT_decl_line
	.byte	184                             @ DW_AT_data_member_location
	.byte	0                               @ End Of Children Mark
	.byte	6                               @ Abbrev [6] 0x418:0xc DW_TAG_array_type
	.long	165                             @ DW_AT_type
	.byte	7                               @ Abbrev [7] 0x41d:0x6 DW_TAG_subrange_type
	.long	172                             @ DW_AT_type
	.byte	3                               @ DW_AT_count
	.byte	0                               @ End Of Children Mark
	.byte	6                               @ Abbrev [6] 0x424:0xc DW_TAG_array_type
	.long	165                             @ DW_AT_type
	.byte	7                               @ Abbrev [7] 0x429:0x6 DW_TAG_subrange_type
	.long	172                             @ DW_AT_type
	.byte	2                               @ DW_AT_count
	.byte	0                               @ End Of Children Mark
	.byte	24                              @ Abbrev [24] 0x430:0xea DW_TAG_subprogram
	.long	.Lfunc_begin2                   @ DW_AT_low_pc
	.long	.Lfunc_end2-.Lfunc_begin2       @ DW_AT_high_pc
	.byte	1                               @ DW_AT_frame_base
	.byte	87
                                        @ DW_AT_GNU_all_call_sites
	.long	.Linfo_string179                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	63                              @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.long	224                             @ DW_AT_type
                                        @ DW_AT_external
	.byte	17                              @ Abbrev [17] 0x445:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc9                    @ DW_AT_location
	.long	.Linfo_string43                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	63                              @ DW_AT_decl_line
	.long	734                             @ DW_AT_type
	.byte	17                              @ Abbrev [17] 0x454:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc10                   @ DW_AT_location
	.long	.Linfo_string29                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	63                              @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	17                              @ Abbrev [17] 0x463:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc11                   @ DW_AT_location
	.long	.Linfo_string77                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	63                              @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	17                              @ Abbrev [17] 0x472:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc12                   @ DW_AT_location
	.long	.Linfo_string109                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	63                              @ DW_AT_decl_line
	.long	2117                            @ DW_AT_type
	.byte	25                              @ Abbrev [25] 0x481:0xe DW_TAG_formal_parameter
	.byte	2                               @ DW_AT_location
	.byte	145
	.byte	8
	.long	.Linfo_string30                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	63                              @ DW_AT_decl_line
	.long	492                             @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0x48f:0xf DW_TAG_variable
	.long	.Ldebug_loc13                   @ DW_AT_location
	.long	.Linfo_string187                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	66                              @ DW_AT_decl_line
	.long	165                             @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0x49e:0xf DW_TAG_variable
	.long	.Ldebug_loc20                   @ DW_AT_location
	.long	.Linfo_string41                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	65                              @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	27                              @ Abbrev [27] 0x4ad:0x2a DW_TAG_inlined_subroutine
	.long	38                              @ DW_AT_abstract_origin
	.long	.Ltmp55                         @ DW_AT_low_pc
	.long	.Ltmp74-.Ltmp55                 @ DW_AT_high_pc
	.byte	1                               @ DW_AT_call_file
	.byte	68                              @ DW_AT_call_line
	.byte	5                               @ DW_AT_call_column
	.byte	19                              @ Abbrev [19] 0x4bd:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc14                   @ DW_AT_location
	.long	114                             @ DW_AT_abstract_origin
	.byte	28                              @ Abbrev [28] 0x4c6:0x7 DW_TAG_formal_parameter
	.byte	1                               @ DW_AT_location
	.byte	90
	.long	125                             @ DW_AT_abstract_origin
	.byte	20                              @ Abbrev [20] 0x4cd:0x9 DW_TAG_variable
	.long	.Ldebug_loc15                   @ DW_AT_location
	.long	136                             @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	27                              @ Abbrev [27] 0x4d7:0x42 DW_TAG_inlined_subroutine
	.long	633                             @ DW_AT_abstract_origin
	.long	.Ltmp76                         @ DW_AT_low_pc
	.long	.Ltmp83-.Ltmp76                 @ DW_AT_high_pc
	.byte	1                               @ DW_AT_call_file
	.byte	70                              @ DW_AT_call_line
	.byte	14                              @ DW_AT_call_column
	.byte	28                              @ Abbrev [28] 0x4e7:0x7 DW_TAG_formal_parameter
	.byte	1                               @ DW_AT_location
	.byte	89
	.long	645                             @ DW_AT_abstract_origin
	.byte	29                              @ Abbrev [29] 0x4ee:0x6 DW_TAG_formal_parameter
	.byte	0                               @ DW_AT_const_value
	.long	656                             @ DW_AT_abstract_origin
	.byte	20                              @ Abbrev [20] 0x4f4:0x9 DW_TAG_variable
	.long	.Ldebug_loc16                   @ DW_AT_location
	.long	667                             @ DW_AT_abstract_origin
	.byte	20                              @ Abbrev [20] 0x4fd:0x9 DW_TAG_variable
	.long	.Ldebug_loc17                   @ DW_AT_location
	.long	678                             @ DW_AT_abstract_origin
	.byte	20                              @ Abbrev [20] 0x506:0x9 DW_TAG_variable
	.long	.Ldebug_loc18                   @ DW_AT_location
	.long	689                             @ DW_AT_abstract_origin
	.byte	20                              @ Abbrev [20] 0x50f:0x9 DW_TAG_variable
	.long	.Ldebug_loc19                   @ DW_AT_location
	.long	700                             @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	30                              @ Abbrev [30] 0x51a:0x2e DW_TAG_subprogram
	.long	.Linfo_string74                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	77                              @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.long	224                             @ DW_AT_type
	.byte	1                               @ DW_AT_inline
	.byte	4                               @ Abbrev [4] 0x526:0xb DW_TAG_formal_parameter
	.long	.Linfo_string75                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	77                              @ DW_AT_decl_line
	.long	734                             @ DW_AT_type
	.byte	4                               @ Abbrev [4] 0x531:0xb DW_TAG_formal_parameter
	.long	.Linfo_string76                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	77                              @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	4                               @ Abbrev [4] 0x53c:0xb DW_TAG_formal_parameter
	.long	.Linfo_string77                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	77                              @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	2                               @ Abbrev [2] 0x548:0x40 DW_TAG_subprogram
	.long	.Linfo_string78                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	92                              @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.byte	1                               @ DW_AT_inline
	.byte	4                               @ Abbrev [4] 0x550:0xb DW_TAG_formal_parameter
	.long	.Linfo_string69                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	92                              @ DW_AT_decl_line
	.long	1416                            @ DW_AT_type
	.byte	4                               @ Abbrev [4] 0x55b:0xb DW_TAG_formal_parameter
	.long	.Linfo_string84                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	92                              @ DW_AT_decl_line
	.long	1485                            @ DW_AT_type
	.byte	4                               @ Abbrev [4] 0x566:0xb DW_TAG_formal_parameter
	.long	.Linfo_string76                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	92                              @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	4                               @ Abbrev [4] 0x571:0xb DW_TAG_formal_parameter
	.long	.Linfo_string85                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	92                              @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	4                               @ Abbrev [4] 0x57c:0xb DW_TAG_formal_parameter
	.long	.Linfo_string133                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	92                              @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	15                              @ Abbrev [15] 0x588:0x5 DW_TAG_pointer_type
	.long	1421                            @ DW_AT_type
	.byte	14                              @ Abbrev [14] 0x58d:0xb DW_TAG_typedef
	.long	1432                            @ DW_AT_type
	.long	.Linfo_string83                 @ DW_AT_name
	.byte	4                               @ DW_AT_decl_file
	.byte	33                              @ DW_AT_decl_line
	.byte	21                              @ Abbrev [21] 0x598:0x35 DW_TAG_structure_type
	.byte	16                              @ DW_AT_byte_size
	.byte	4                               @ DW_AT_decl_file
	.byte	29                              @ DW_AT_decl_line
	.byte	22                              @ Abbrev [22] 0x59c:0xc DW_TAG_member
	.long	.Linfo_string79                 @ DW_AT_name
	.long	359                             @ DW_AT_type
	.byte	4                               @ DW_AT_decl_file
	.byte	30                              @ DW_AT_decl_line
	.byte	0                               @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x5a8:0xc DW_TAG_member
	.long	.Linfo_string80                 @ DW_AT_name
	.long	322                             @ DW_AT_type
	.byte	4                               @ DW_AT_decl_file
	.byte	31                              @ DW_AT_decl_line
	.byte	4                               @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x5b4:0xc DW_TAG_member
	.long	.Linfo_string81                 @ DW_AT_name
	.long	322                             @ DW_AT_type
	.byte	4                               @ DW_AT_decl_file
	.byte	31                              @ DW_AT_decl_line
	.byte	8                               @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x5c0:0xc DW_TAG_member
	.long	.Linfo_string82                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	4                               @ DW_AT_decl_file
	.byte	32                              @ DW_AT_decl_line
	.byte	12                              @ DW_AT_data_member_location
	.byte	0                               @ End Of Children Mark
	.byte	15                              @ Abbrev [15] 0x5cd:0x5 DW_TAG_pointer_type
	.long	1490                            @ DW_AT_type
	.byte	14                              @ Abbrev [14] 0x5d2:0xb DW_TAG_typedef
	.long	1501                            @ DW_AT_type
	.long	.Linfo_string132                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	188                             @ DW_AT_decl_line
	.byte	31                              @ Abbrev [31] 0x5dd:0x25d DW_TAG_structure_type
	.short	512                             @ DW_AT_byte_size
	.byte	2                               @ DW_AT_decl_file
	.byte	157                             @ DW_AT_decl_line
	.byte	22                              @ Abbrev [22] 0x5e2:0xc DW_TAG_member
	.long	.Linfo_string43                 @ DW_AT_name
	.long	744                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	158                             @ DW_AT_decl_line
	.byte	0                               @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x5ee:0xc DW_TAG_member
	.long	.Linfo_string76                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	159                             @ DW_AT_decl_line
	.byte	192                             @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x5fa:0xc DW_TAG_member
	.long	.Linfo_string77                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	159                             @ DW_AT_decl_line
	.byte	196                             @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x606:0xc DW_TAG_member
	.long	.Linfo_string85                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	159                             @ DW_AT_decl_line
	.byte	200                             @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x612:0xc DW_TAG_member
	.long	.Linfo_string31                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	159                             @ DW_AT_decl_line
	.byte	204                             @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x61e:0xc DW_TAG_member
	.long	.Linfo_string86                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	159                             @ DW_AT_decl_line
	.byte	208                             @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x62a:0xc DW_TAG_member
	.long	.Linfo_string87                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	160                             @ DW_AT_decl_line
	.byte	212                             @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x636:0xc DW_TAG_member
	.long	.Linfo_string88                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	161                             @ DW_AT_decl_line
	.byte	216                             @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x642:0xc DW_TAG_member
	.long	.Linfo_string89                 @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	163                             @ DW_AT_decl_line
	.byte	224                             @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x64e:0xc DW_TAG_member
	.long	.Linfo_string90                 @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	163                             @ DW_AT_decl_line
	.byte	232                             @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x65a:0xc DW_TAG_member
	.long	.Linfo_string91                 @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	163                             @ DW_AT_decl_line
	.byte	240                             @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x666:0xc DW_TAG_member
	.long	.Linfo_string92                 @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	163                             @ DW_AT_decl_line
	.byte	248                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x672:0xd DW_TAG_member
	.long	.Linfo_string93                 @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	163                             @ DW_AT_decl_line
	.short	256                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x67f:0xd DW_TAG_member
	.long	.Linfo_string94                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	164                             @ DW_AT_decl_line
	.short	264                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x68c:0xd DW_TAG_member
	.long	.Linfo_string95                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	164                             @ DW_AT_decl_line
	.short	268                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x699:0xd DW_TAG_member
	.long	.Linfo_string96                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	165                             @ DW_AT_decl_line
	.short	272                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x6a6:0xd DW_TAG_member
	.long	.Linfo_string97                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	165                             @ DW_AT_decl_line
	.short	276                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x6b3:0xd DW_TAG_member
	.long	.Linfo_string98                 @ DW_AT_name
	.long	333                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	280                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x6c0:0xd DW_TAG_member
	.long	.Linfo_string99                 @ DW_AT_name
	.long	333                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	284                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x6cd:0xd DW_TAG_member
	.long	.Linfo_string100                @ DW_AT_name
	.long	333                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	288                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x6da:0xd DW_TAG_member
	.long	.Linfo_string101                @ DW_AT_name
	.long	333                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	292                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x6e7:0xd DW_TAG_member
	.long	.Linfo_string102                @ DW_AT_name
	.long	333                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	296                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x6f4:0xd DW_TAG_member
	.long	.Linfo_string103                @ DW_AT_name
	.long	333                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	300                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x701:0xd DW_TAG_member
	.long	.Linfo_string104                @ DW_AT_name
	.long	333                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	304                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x70e:0xd DW_TAG_member
	.long	.Linfo_string105                @ DW_AT_name
	.long	333                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	308                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x71b:0xd DW_TAG_member
	.long	.Linfo_string106                @ DW_AT_name
	.long	333                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	169                             @ DW_AT_decl_line
	.short	312                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x728:0xd DW_TAG_member
	.long	.Linfo_string107                @ DW_AT_name
	.long	333                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	171                             @ DW_AT_decl_line
	.short	316                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x735:0xd DW_TAG_member
	.long	.Linfo_string108                @ DW_AT_name
	.long	338                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	172                             @ DW_AT_decl_line
	.short	320                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x742:0xd DW_TAG_member
	.long	.Linfo_string68                 @ DW_AT_name
	.long	338                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	173                             @ DW_AT_decl_line
	.short	324                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x74f:0xd DW_TAG_member
	.long	.Linfo_string109                @ DW_AT_name
	.long	338                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	173                             @ DW_AT_decl_line
	.short	328                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x75c:0xd DW_TAG_member
	.long	.Linfo_string110                @ DW_AT_name
	.long	338                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	174                             @ DW_AT_decl_line
	.short	332                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x769:0xd DW_TAG_member
	.long	.Linfo_string111                @ DW_AT_name
	.long	338                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	175                             @ DW_AT_decl_line
	.short	336                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x776:0xd DW_TAG_member
	.long	.Linfo_string112                @ DW_AT_name
	.long	338                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	175                             @ DW_AT_decl_line
	.short	340                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x783:0xd DW_TAG_member
	.long	.Linfo_string113                @ DW_AT_name
	.long	338                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	176                             @ DW_AT_decl_line
	.short	344                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x790:0xd DW_TAG_member
	.long	.Linfo_string114                @ DW_AT_name
	.long	338                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	177                             @ DW_AT_decl_line
	.short	348                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x79d:0xd DW_TAG_member
	.long	.Linfo_string115                @ DW_AT_name
	.long	343                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	178                             @ DW_AT_decl_line
	.short	352                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x7aa:0xd DW_TAG_member
	.long	.Linfo_string116                @ DW_AT_name
	.long	359                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	180                             @ DW_AT_decl_line
	.short	356                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x7b7:0xd DW_TAG_member
	.long	.Linfo_string117                @ DW_AT_name
	.long	2106                            @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	180                             @ DW_AT_decl_line
	.short	360                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x7c4:0xd DW_TAG_member
	.long	.Linfo_string118                @ DW_AT_name
	.long	2117                            @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	182                             @ DW_AT_decl_line
	.short	364                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x7d1:0xd DW_TAG_member
	.long	.Linfo_string119                @ DW_AT_name
	.long	2117                            @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	182                             @ DW_AT_decl_line
	.short	368                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x7de:0xd DW_TAG_member
	.long	.Linfo_string34                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	183                             @ DW_AT_decl_line
	.short	372                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x7eb:0xd DW_TAG_member
	.long	.Linfo_string32                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	183                             @ DW_AT_decl_line
	.short	376                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x7f8:0xd DW_TAG_member
	.long	.Linfo_string33                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	183                             @ DW_AT_decl_line
	.short	380                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x805:0xd DW_TAG_member
	.long	.Linfo_string120                @ DW_AT_name
	.long	2117                            @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	184                             @ DW_AT_decl_line
	.short	384                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x812:0xd DW_TAG_member
	.long	.Linfo_string121                @ DW_AT_name
	.long	2117                            @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	185                             @ DW_AT_decl_line
	.short	388                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x81f:0xd DW_TAG_member
	.long	.Linfo_string122                @ DW_AT_name
	.long	2117                            @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	186                             @ DW_AT_decl_line
	.short	392                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x82c:0xd DW_TAG_member
	.long	.Linfo_string123                @ DW_AT_name
	.long	2122                            @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	187                             @ DW_AT_decl_line
	.short	400                             @ DW_AT_data_member_location
	.byte	0                               @ End Of Children Mark
	.byte	14                              @ Abbrev [14] 0x83a:0xb DW_TAG_typedef
	.long	252                             @ DW_AT_type
	.long	.Linfo_string26                 @ DW_AT_name
	.byte	5                               @ DW_AT_decl_file
	.byte	18                              @ DW_AT_decl_line
	.byte	15                              @ Abbrev [15] 0x845:0x5 DW_TAG_pointer_type
	.long	160                             @ DW_AT_type
	.byte	14                              @ Abbrev [14] 0x84a:0xb DW_TAG_typedef
	.long	2133                            @ DW_AT_type
	.long	.Linfo_string131                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	128                             @ DW_AT_decl_line
	.byte	21                              @ Abbrev [21] 0x855:0x35 DW_TAG_structure_type
	.byte	112                             @ DW_AT_byte_size
	.byte	2                               @ DW_AT_decl_file
	.byte	123                             @ DW_AT_decl_line
	.byte	22                              @ Abbrev [22] 0x859:0xc DW_TAG_member
	.long	.Linfo_string124                @ DW_AT_name
	.long	2186                            @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	124                             @ DW_AT_decl_line
	.byte	0                               @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x865:0xc DW_TAG_member
	.long	.Linfo_string127                @ DW_AT_name
	.long	2216                            @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	125                             @ DW_AT_decl_line
	.byte	88                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x871:0xc DW_TAG_member
	.long	.Linfo_string129                @ DW_AT_name
	.long	2198                            @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	126                             @ DW_AT_decl_line
	.byte	96                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x87d:0xc DW_TAG_member
	.long	.Linfo_string130                @ DW_AT_name
	.long	2198                            @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	127                             @ DW_AT_decl_line
	.byte	104                             @ DW_AT_data_member_location
	.byte	0                               @ End Of Children Mark
	.byte	6                               @ Abbrev [6] 0x88a:0xc DW_TAG_array_type
	.long	2198                            @ DW_AT_type
	.byte	7                               @ Abbrev [7] 0x88f:0x6 DW_TAG_subrange_type
	.long	172                             @ DW_AT_type
	.byte	11                              @ DW_AT_count
	.byte	0                               @ End Of Children Mark
	.byte	14                              @ Abbrev [14] 0x896:0xb DW_TAG_typedef
	.long	2209                            @ DW_AT_type
	.long	.Linfo_string126                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	129                             @ DW_AT_decl_line
	.byte	9                               @ Abbrev [9] 0x8a1:0x7 DW_TAG_base_type
	.long	.Linfo_string125                @ DW_AT_name
	.byte	7                               @ DW_AT_encoding
	.byte	8                               @ DW_AT_byte_size
	.byte	14                              @ Abbrev [14] 0x8a8:0xb DW_TAG_typedef
	.long	252                             @ DW_AT_type
	.long	.Linfo_string128                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	124                             @ DW_AT_decl_line
	.byte	30                              @ Abbrev [30] 0x8b3:0x39 DW_TAG_subprogram
	.long	.Linfo_string134                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	119                             @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.long	224                             @ DW_AT_type
	.byte	1                               @ DW_AT_inline
	.byte	4                               @ Abbrev [4] 0x8bf:0xb DW_TAG_formal_parameter
	.long	.Linfo_string75                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	119                             @ DW_AT_decl_line
	.long	734                             @ DW_AT_type
	.byte	4                               @ Abbrev [4] 0x8ca:0xb DW_TAG_formal_parameter
	.long	.Linfo_string77                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	119                             @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	5                               @ Abbrev [5] 0x8d5:0xb DW_TAG_variable
	.long	.Linfo_string86                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	121                             @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	5                               @ Abbrev [5] 0x8e0:0xb DW_TAG_variable
	.long	.Linfo_string73                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	121                             @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	24                              @ Abbrev [24] 0x8ec:0x19f DW_TAG_subprogram
	.long	.Lfunc_begin3                   @ DW_AT_low_pc
	.long	.Lfunc_end3-.Lfunc_begin3       @ DW_AT_high_pc
	.byte	1                               @ DW_AT_frame_base
	.byte	87
                                        @ DW_AT_GNU_all_call_sites
	.long	.Linfo_string180                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	126                             @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.long	224                             @ DW_AT_type
                                        @ DW_AT_external
	.byte	17                              @ Abbrev [17] 0x901:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc21                   @ DW_AT_location
	.long	.Linfo_string43                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	126                             @ DW_AT_decl_line
	.long	734                             @ DW_AT_type
	.byte	17                              @ Abbrev [17] 0x910:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc22                   @ DW_AT_location
	.long	.Linfo_string76                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	126                             @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	17                              @ Abbrev [17] 0x91f:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc23                   @ DW_AT_location
	.long	.Linfo_string77                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	126                             @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	17                              @ Abbrev [17] 0x92e:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc24                   @ DW_AT_location
	.long	.Linfo_string188                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	126                             @ DW_AT_decl_line
	.long	4572                            @ DW_AT_type
	.byte	33                              @ Abbrev [33] 0x93d:0xe DW_TAG_variable
	.byte	2                               @ DW_AT_location
	.byte	125
	.byte	24
	.long	.Linfo_string30                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	130                             @ DW_AT_decl_line
	.long	497                             @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0x94b:0xf DW_TAG_variable
	.long	.Ldebug_loc25                   @ DW_AT_location
	.long	.Linfo_string193                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	128                             @ DW_AT_decl_line
	.long	1490                            @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0x95a:0xf DW_TAG_variable
	.long	.Ldebug_loc26                   @ DW_AT_location
	.long	.Linfo_string69                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	129                             @ DW_AT_decl_line
	.long	1421                            @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0x969:0xf DW_TAG_variable
	.long	.Ldebug_loc33                   @ DW_AT_location
	.long	.Linfo_string85                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	131                             @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0x978:0xf DW_TAG_variable
	.long	.Ldebug_loc37                   @ DW_AT_location
	.long	.Linfo_string31                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	131                             @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	5                               @ Abbrev [5] 0x987:0xb DW_TAG_variable
	.long	.Linfo_string194                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	131                             @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	34                              @ Abbrev [34] 0x992:0x4f DW_TAG_inlined_subroutine
	.long	1306                            @ DW_AT_abstract_origin
	.long	.Ldebug_ranges0                 @ DW_AT_ranges
	.byte	1                               @ DW_AT_call_file
	.byte	131                             @ DW_AT_call_line
	.byte	15                              @ DW_AT_call_column
	.byte	19                              @ Abbrev [19] 0x99e:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc27                   @ DW_AT_location
	.long	1340                            @ DW_AT_abstract_origin
	.byte	27                              @ Abbrev [27] 0x9a7:0x39 DW_TAG_inlined_subroutine
	.long	633                             @ DW_AT_abstract_origin
	.long	.Ltmp137                        @ DW_AT_low_pc
	.long	.Ltmp142-.Ltmp137               @ DW_AT_high_pc
	.byte	1                               @ DW_AT_call_file
	.byte	88                              @ DW_AT_call_line
	.byte	9                               @ DW_AT_call_column
	.byte	28                              @ Abbrev [28] 0x9b7:0x7 DW_TAG_formal_parameter
	.byte	1                               @ DW_AT_location
	.byte	84
	.long	645                             @ DW_AT_abstract_origin
	.byte	29                              @ Abbrev [29] 0x9be:0x6 DW_TAG_formal_parameter
	.byte	0                               @ DW_AT_const_value
	.long	656                             @ DW_AT_abstract_origin
	.byte	20                              @ Abbrev [20] 0x9c4:0x9 DW_TAG_variable
	.long	.Ldebug_loc28                   @ DW_AT_location
	.long	667                             @ DW_AT_abstract_origin
	.byte	20                              @ Abbrev [20] 0x9cd:0x9 DW_TAG_variable
	.long	.Ldebug_loc29                   @ DW_AT_location
	.long	678                             @ DW_AT_abstract_origin
	.byte	20                              @ Abbrev [20] 0x9d6:0x9 DW_TAG_variable
	.long	.Ldebug_loc30                   @ DW_AT_location
	.long	689                             @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	34                              @ Abbrev [34] 0x9e1:0x3a DW_TAG_inlined_subroutine
	.long	633                             @ DW_AT_abstract_origin
	.long	.Ldebug_ranges1                 @ DW_AT_ranges
	.byte	1                               @ DW_AT_call_file
	.byte	135                             @ DW_AT_call_line
	.byte	10                              @ DW_AT_call_column
	.byte	19                              @ Abbrev [19] 0x9ed:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc35                   @ DW_AT_location
	.long	645                             @ DW_AT_abstract_origin
	.byte	19                              @ Abbrev [19] 0x9f6:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc36                   @ DW_AT_location
	.long	656                             @ DW_AT_abstract_origin
	.byte	20                              @ Abbrev [20] 0x9ff:0x9 DW_TAG_variable
	.long	.Ldebug_loc31                   @ DW_AT_location
	.long	678                             @ DW_AT_abstract_origin
	.byte	20                              @ Abbrev [20] 0xa08:0x9 DW_TAG_variable
	.long	.Ldebug_loc32                   @ DW_AT_location
	.long	689                             @ DW_AT_abstract_origin
	.byte	20                              @ Abbrev [20] 0xa11:0x9 DW_TAG_variable
	.long	.Ldebug_loc34                   @ DW_AT_location
	.long	700                             @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	34                              @ Abbrev [34] 0xa1b:0x3a DW_TAG_inlined_subroutine
	.long	1352                            @ DW_AT_abstract_origin
	.long	.Ldebug_ranges2                 @ DW_AT_ranges
	.byte	1                               @ DW_AT_call_file
	.byte	137                             @ DW_AT_call_line
	.byte	5                               @ DW_AT_call_column
	.byte	19                              @ Abbrev [19] 0xa27:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc39                   @ DW_AT_location
	.long	1360                            @ DW_AT_abstract_origin
	.byte	19                              @ Abbrev [19] 0xa30:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc40                   @ DW_AT_location
	.long	1371                            @ DW_AT_abstract_origin
	.byte	19                              @ Abbrev [19] 0xa39:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc41                   @ DW_AT_location
	.long	1382                            @ DW_AT_abstract_origin
	.byte	19                              @ Abbrev [19] 0xa42:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc42                   @ DW_AT_location
	.long	1393                            @ DW_AT_abstract_origin
	.byte	19                              @ Abbrev [19] 0xa4b:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc38                   @ DW_AT_location
	.long	1404                            @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	27                              @ Abbrev [27] 0xa55:0x35 DW_TAG_inlined_subroutine
	.long	2227                            @ DW_AT_abstract_origin
	.long	.Ltmp187                        @ DW_AT_low_pc
	.long	.Ltmp211-.Ltmp187               @ DW_AT_high_pc
	.byte	1                               @ DW_AT_call_file
	.byte	143                             @ DW_AT_call_line
	.byte	47                              @ DW_AT_call_column
	.byte	19                              @ Abbrev [19] 0xa65:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc43                   @ DW_AT_location
	.long	2239                            @ DW_AT_abstract_origin
	.byte	19                              @ Abbrev [19] 0xa6e:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc44                   @ DW_AT_location
	.long	2250                            @ DW_AT_abstract_origin
	.byte	20                              @ Abbrev [20] 0xa77:0x9 DW_TAG_variable
	.long	.Ldebug_loc45                   @ DW_AT_location
	.long	2261                            @ DW_AT_abstract_origin
	.byte	20                              @ Abbrev [20] 0xa80:0x9 DW_TAG_variable
	.long	.Ldebug_loc46                   @ DW_AT_location
	.long	2272                            @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	35                              @ Abbrev [35] 0xa8b:0x4e DW_TAG_subprogram
	.long	.Lfunc_begin4                   @ DW_AT_low_pc
	.long	.Lfunc_end4-.Lfunc_begin4       @ DW_AT_high_pc
	.byte	1                               @ DW_AT_frame_base
	.byte	87
                                        @ DW_AT_GNU_all_call_sites
	.long	.Linfo_string181                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	104                             @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.byte	17                              @ Abbrev [17] 0xa9c:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc47                   @ DW_AT_location
	.long	.Linfo_string69                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	104                             @ DW_AT_decl_line
	.long	1416                            @ DW_AT_type
	.byte	17                              @ Abbrev [17] 0xaab:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc48                   @ DW_AT_location
	.long	.Linfo_string84                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	104                             @ DW_AT_decl_line
	.long	1485                            @ DW_AT_type
	.byte	17                              @ Abbrev [17] 0xaba:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc49                   @ DW_AT_location
	.long	.Linfo_string31                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	104                             @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	17                              @ Abbrev [17] 0xac9:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc50                   @ DW_AT_location
	.long	.Linfo_string77                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	104                             @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	30                              @ Abbrev [30] 0xad9:0x39 DW_TAG_subprogram
	.long	.Linfo_string135                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	148                             @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.long	359                             @ DW_AT_type
	.byte	1                               @ DW_AT_inline
	.byte	4                               @ Abbrev [4] 0xae5:0xb DW_TAG_formal_parameter
	.long	.Linfo_string136                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	148                             @ DW_AT_decl_line
	.long	2834                            @ DW_AT_type
	.byte	4                               @ Abbrev [4] 0xaf0:0xb DW_TAG_formal_parameter
	.long	.Linfo_string80                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	148                             @ DW_AT_decl_line
	.long	2835                            @ DW_AT_type
	.byte	5                               @ Abbrev [5] 0xafb:0xb DW_TAG_variable
	.long	.Linfo_string137                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	150                             @ DW_AT_decl_line
	.long	348                             @ DW_AT_type
	.byte	5                               @ Abbrev [5] 0xb06:0xb DW_TAG_variable
	.long	.Linfo_string138                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	150                             @ DW_AT_decl_line
	.long	348                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	36                              @ Abbrev [36] 0xb12:0x1 DW_TAG_pointer_type
	.byte	15                              @ Abbrev [15] 0xb13:0x5 DW_TAG_pointer_type
	.long	322                             @ DW_AT_type
	.byte	24                              @ Abbrev [24] 0xb18:0x249 DW_TAG_subprogram
	.long	.Lfunc_begin5                   @ DW_AT_low_pc
	.long	.Lfunc_end5-.Lfunc_begin5       @ DW_AT_high_pc
	.byte	1                               @ DW_AT_frame_base
	.byte	87
                                        @ DW_AT_GNU_all_call_sites
	.long	.Linfo_string182                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	172                             @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.long	224                             @ DW_AT_type
                                        @ DW_AT_external
	.byte	17                              @ Abbrev [17] 0xb2d:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc51                   @ DW_AT_location
	.long	.Linfo_string84                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	172                             @ DW_AT_decl_line
	.long	1485                            @ DW_AT_type
	.byte	17                              @ Abbrev [17] 0xb3c:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc52                   @ DW_AT_location
	.long	.Linfo_string43                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	172                             @ DW_AT_decl_line
	.long	734                             @ DW_AT_type
	.byte	17                              @ Abbrev [17] 0xb4b:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc53                   @ DW_AT_location
	.long	.Linfo_string76                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	172                             @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	17                              @ Abbrev [17] 0xb5a:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc54                   @ DW_AT_location
	.long	.Linfo_string77                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	172                             @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	17                              @ Abbrev [17] 0xb69:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc55                   @ DW_AT_location
	.long	.Linfo_string196                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	172                             @ DW_AT_decl_line
	.long	4701                            @ DW_AT_type
	.byte	33                              @ Abbrev [33] 0xb78:0xf DW_TAG_variable
	.byte	3                               @ DW_AT_location
	.byte	145
	.ascii	"\250\177"
	.long	.Linfo_string69                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	174                             @ DW_AT_decl_line
	.long	1421                            @ DW_AT_type
	.byte	33                              @ Abbrev [33] 0xb87:0xf DW_TAG_variable
	.byte	3                               @ DW_AT_location
	.byte	145
	.ascii	"\210\177"
	.long	.Linfo_string188                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	175                             @ DW_AT_decl_line
	.long	4577                            @ DW_AT_type
	.byte	33                              @ Abbrev [33] 0xb96:0xe DW_TAG_variable
	.byte	2                               @ DW_AT_location
	.byte	125
	.byte	24
	.long	.Linfo_string195                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	176                             @ DW_AT_decl_line
	.long	4689                            @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0xba4:0xf DW_TAG_variable
	.long	.Ldebug_loc56                   @ DW_AT_location
	.long	.Linfo_string194                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	177                             @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0xbb3:0xf DW_TAG_variable
	.long	.Ldebug_loc57                   @ DW_AT_location
	.long	.Linfo_string85                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	177                             @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0xbc2:0xf DW_TAG_variable
	.long	.Ldebug_loc58                   @ DW_AT_location
	.long	.Linfo_string31                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	177                             @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0xbd1:0xf DW_TAG_variable
	.long	.Ldebug_loc64                   @ DW_AT_location
	.long	.Linfo_string80                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	179                             @ DW_AT_decl_line
	.long	322                             @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0xbe0:0xf DW_TAG_variable
	.long	.Ldebug_loc67                   @ DW_AT_location
	.long	.Linfo_string79                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	178                             @ DW_AT_decl_line
	.long	359                             @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0xbef:0xf DW_TAG_variable
	.long	.Ldebug_loc73                   @ DW_AT_location
	.long	.Linfo_string200                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	176                             @ DW_AT_decl_line
	.long	165                             @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0xbfe:0xf DW_TAG_variable
	.long	.Ldebug_loc74                   @ DW_AT_location
	.long	.Linfo_string201                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	177                             @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0xc0d:0xf DW_TAG_variable
	.long	.Ldebug_loc75                   @ DW_AT_location
	.long	.Linfo_string202                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	176                             @ DW_AT_decl_line
	.long	165                             @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0xc1c:0xf DW_TAG_variable
	.long	.Ldebug_loc76                   @ DW_AT_location
	.long	.Linfo_string203                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	176                             @ DW_AT_decl_line
	.long	165                             @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0xc2b:0xf DW_TAG_variable
	.long	.Ldebug_loc77                   @ DW_AT_location
	.long	.Linfo_string204                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	176                             @ DW_AT_decl_line
	.long	165                             @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0xc3a:0xf DW_TAG_variable
	.long	.Ldebug_loc78                   @ DW_AT_location
	.long	.Linfo_string205                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	177                             @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0xc49:0xf DW_TAG_variable
	.long	.Ldebug_loc79                   @ DW_AT_location
	.long	.Linfo_string206                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	177                             @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0xc58:0xf DW_TAG_variable
	.long	.Ldebug_loc80                   @ DW_AT_location
	.long	.Linfo_string41                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	177                             @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0xc67:0xf DW_TAG_variable
	.long	.Ldebug_loc81                   @ DW_AT_location
	.long	.Linfo_string207                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	177                             @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0xc76:0xf DW_TAG_variable
	.long	.Ldebug_loc82                   @ DW_AT_location
	.long	.Linfo_string208                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	176                             @ DW_AT_decl_line
	.long	165                             @ DW_AT_type
	.byte	34                              @ Abbrev [34] 0xc85:0x31 DW_TAG_inlined_subroutine
	.long	2227                            @ DW_AT_abstract_origin
	.long	.Ldebug_ranges3                 @ DW_AT_ranges
	.byte	1                               @ DW_AT_call_file
	.byte	189                             @ DW_AT_call_line
	.byte	13                              @ DW_AT_call_column
	.byte	19                              @ Abbrev [19] 0xc91:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc59                   @ DW_AT_location
	.long	2239                            @ DW_AT_abstract_origin
	.byte	19                              @ Abbrev [19] 0xc9a:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc60                   @ DW_AT_location
	.long	2250                            @ DW_AT_abstract_origin
	.byte	20                              @ Abbrev [20] 0xca3:0x9 DW_TAG_variable
	.long	.Ldebug_loc61                   @ DW_AT_location
	.long	2261                            @ DW_AT_abstract_origin
	.byte	20                              @ Abbrev [20] 0xcac:0x9 DW_TAG_variable
	.long	.Ldebug_loc62                   @ DW_AT_location
	.long	2272                            @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	34                              @ Abbrev [34] 0xcb6:0x28 DW_TAG_inlined_subroutine
	.long	2777                            @ DW_AT_abstract_origin
	.long	.Ldebug_ranges4                 @ DW_AT_ranges
	.byte	1                               @ DW_AT_call_file
	.byte	192                             @ DW_AT_call_line
	.byte	35                              @ DW_AT_call_column
	.byte	19                              @ Abbrev [19] 0xcc2:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc63                   @ DW_AT_location
	.long	2789                            @ DW_AT_abstract_origin
	.byte	20                              @ Abbrev [20] 0xccb:0x9 DW_TAG_variable
	.long	.Ldebug_loc65                   @ DW_AT_location
	.long	2811                            @ DW_AT_abstract_origin
	.byte	20                              @ Abbrev [20] 0xcd4:0x9 DW_TAG_variable
	.long	.Ldebug_loc66                   @ DW_AT_location
	.long	2822                            @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	34                              @ Abbrev [34] 0xcde:0x36 DW_TAG_inlined_subroutine
	.long	1352                            @ DW_AT_abstract_origin
	.long	.Ldebug_ranges5                 @ DW_AT_ranges
	.byte	1                               @ DW_AT_call_file
	.byte	194                             @ DW_AT_call_line
	.byte	5                               @ DW_AT_call_column
	.byte	28                              @ Abbrev [28] 0xcea:0xa DW_TAG_formal_parameter
	.byte	4                               @ DW_AT_location
	.byte	145
	.ascii	"\250\177"
	.byte	159
	.long	1360                            @ DW_AT_abstract_origin
	.byte	28                              @ Abbrev [28] 0xcf4:0x7 DW_TAG_formal_parameter
	.byte	1                               @ DW_AT_location
	.byte	91
	.long	1371                            @ DW_AT_abstract_origin
	.byte	28                              @ Abbrev [28] 0xcfb:0x8 DW_TAG_formal_parameter
	.byte	2                               @ DW_AT_location
	.byte	125
	.byte	12
	.long	1382                            @ DW_AT_abstract_origin
	.byte	19                              @ Abbrev [19] 0xd03:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc68                   @ DW_AT_location
	.long	1393                            @ DW_AT_abstract_origin
	.byte	28                              @ Abbrev [28] 0xd0c:0x7 DW_TAG_formal_parameter
	.byte	1                               @ DW_AT_location
	.byte	90
	.long	1404                            @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	34                              @ Abbrev [34] 0xd14:0x28 DW_TAG_inlined_subroutine
	.long	2777                            @ DW_AT_abstract_origin
	.long	.Ldebug_ranges6                 @ DW_AT_ranges
	.byte	1                               @ DW_AT_call_file
	.byte	196                             @ DW_AT_call_line
	.byte	34                              @ DW_AT_call_column
	.byte	19                              @ Abbrev [19] 0xd20:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc69                   @ DW_AT_location
	.long	2789                            @ DW_AT_abstract_origin
	.byte	20                              @ Abbrev [20] 0xd29:0x9 DW_TAG_variable
	.long	.Ldebug_loc70                   @ DW_AT_location
	.long	2811                            @ DW_AT_abstract_origin
	.byte	20                              @ Abbrev [20] 0xd32:0x9 DW_TAG_variable
	.long	.Ldebug_loc71                   @ DW_AT_location
	.long	2822                            @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	34                              @ Abbrev [34] 0xd3c:0x24 DW_TAG_inlined_subroutine
	.long	2777                            @ DW_AT_abstract_origin
	.long	.Ldebug_ranges7                 @ DW_AT_ranges
	.byte	1                               @ DW_AT_call_file
	.byte	200                             @ DW_AT_call_line
	.byte	34                              @ DW_AT_call_column
	.byte	28                              @ Abbrev [28] 0xd48:0x7 DW_TAG_formal_parameter
	.byte	1                               @ DW_AT_location
	.byte	80
	.long	2789                            @ DW_AT_abstract_origin
	.byte	37                              @ Abbrev [37] 0xd4f:0x7 DW_TAG_variable
	.byte	1                               @ DW_AT_location
	.byte	80
	.long	2811                            @ DW_AT_abstract_origin
	.byte	20                              @ Abbrev [20] 0xd56:0x9 DW_TAG_variable
	.long	.Ldebug_loc72                   @ DW_AT_location
	.long	2822                            @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	35                              @ Abbrev [35] 0xd61:0xbd DW_TAG_subprogram
	.long	.Lfunc_begin6                   @ DW_AT_low_pc
	.long	.Lfunc_end6-.Lfunc_begin6       @ DW_AT_high_pc
	.byte	1                               @ DW_AT_frame_base
	.byte	87
                                        @ DW_AT_GNU_all_call_sites
	.long	.Linfo_string183                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	157                             @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.byte	17                              @ Abbrev [17] 0xd72:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc83                   @ DW_AT_location
	.long	.Linfo_string75                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	157                             @ DW_AT_decl_line
	.long	734                             @ DW_AT_type
	.byte	17                              @ Abbrev [17] 0xd81:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc84                   @ DW_AT_location
	.long	.Linfo_string195                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	157                             @ DW_AT_decl_line
	.long	338                             @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0xd90:0xf DW_TAG_variable
	.long	.Ldebug_loc85                   @ DW_AT_location
	.long	.Linfo_string73                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	159                             @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0xd9f:0xf DW_TAG_variable
	.long	.Ldebug_loc86                   @ DW_AT_location
	.long	.Linfo_string209                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	160                             @ DW_AT_decl_line
	.long	165                             @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0xdae:0xf DW_TAG_variable
	.long	.Ldebug_loc87                   @ DW_AT_location
	.long	.Linfo_string41                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	159                             @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0xdbd:0xf DW_TAG_variable
	.long	.Ldebug_loc88                   @ DW_AT_location
	.long	.Linfo_string113                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	160                             @ DW_AT_decl_line
	.long	165                             @ DW_AT_type
	.byte	38                              @ Abbrev [38] 0xdcc:0x51 DW_TAG_lexical_block
	.long	.Ldebug_ranges8                 @ DW_AT_ranges
	.byte	26                              @ Abbrev [26] 0xdd1:0xf DW_TAG_variable
	.long	.Ldebug_loc89                   @ DW_AT_location
	.long	.Linfo_string201                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	162                             @ DW_AT_decl_line
	.long	165                             @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0xde0:0xf DW_TAG_variable
	.long	.Ldebug_loc90                   @ DW_AT_location
	.long	.Linfo_string210                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	163                             @ DW_AT_decl_line
	.long	165                             @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0xdef:0xf DW_TAG_variable
	.long	.Ldebug_loc91                   @ DW_AT_location
	.long	.Linfo_string211                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	163                             @ DW_AT_decl_line
	.long	165                             @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0xdfe:0xf DW_TAG_variable
	.long	.Ldebug_loc92                   @ DW_AT_location
	.long	.Linfo_string212                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	164                             @ DW_AT_decl_line
	.long	165                             @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0xe0d:0xf DW_TAG_variable
	.long	.Ldebug_loc93                   @ DW_AT_location
	.long	.Linfo_string213                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	165                             @ DW_AT_decl_line
	.long	165                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	24                              @ Abbrev [24] 0xe1e:0x34 DW_TAG_subprogram
	.long	.Lfunc_begin7                   @ DW_AT_low_pc
	.long	.Lfunc_end7-.Lfunc_begin7       @ DW_AT_high_pc
	.byte	1                               @ DW_AT_frame_base
	.byte	87
                                        @ DW_AT_GNU_all_call_sites
	.long	.Linfo_string184                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	252                             @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.long	224                             @ DW_AT_type
                                        @ DW_AT_external
	.byte	17                              @ Abbrev [17] 0xe33:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc94                   @ DW_AT_location
	.long	.Linfo_string84                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	252                             @ DW_AT_decl_line
	.long	1485                            @ DW_AT_type
	.byte	17                              @ Abbrev [17] 0xe42:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc95                   @ DW_AT_location
	.long	.Linfo_string197                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	252                             @ DW_AT_decl_line
	.long	4799                            @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	18                              @ Abbrev [18] 0xe52:0x19 DW_TAG_subprogram
	.long	.Lfunc_begin8                   @ DW_AT_low_pc
	.long	.Lfunc_end8-.Lfunc_begin8       @ DW_AT_high_pc
	.byte	1                               @ DW_AT_frame_base
	.byte	87
                                        @ DW_AT_GNU_all_call_sites
	.long	4256                            @ DW_AT_abstract_origin
	.byte	19                              @ Abbrev [19] 0xe61:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc96                   @ DW_AT_location
	.long	4269                            @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	18                              @ Abbrev [18] 0xe6b:0x30 DW_TAG_subprogram
	.long	.Lfunc_begin9                   @ DW_AT_low_pc
	.long	.Lfunc_end9-.Lfunc_begin9       @ DW_AT_high_pc
	.byte	1                               @ DW_AT_frame_base
	.byte	87
                                        @ DW_AT_GNU_all_call_sites
	.long	4282                            @ DW_AT_abstract_origin
	.byte	19                              @ Abbrev [19] 0xe7a:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc97                   @ DW_AT_location
	.long	4295                            @ DW_AT_abstract_origin
	.byte	28                              @ Abbrev [28] 0xe83:0x7 DW_TAG_formal_parameter
	.byte	1                               @ DW_AT_location
	.byte	81
	.long	4307                            @ DW_AT_abstract_origin
	.byte	28                              @ Abbrev [28] 0xe8a:0x7 DW_TAG_formal_parameter
	.byte	1                               @ DW_AT_location
	.byte	82
	.long	4319                            @ DW_AT_abstract_origin
	.byte	39                              @ Abbrev [39] 0xe91:0x9 DW_TAG_GNU_call_site
	.long	3739                            @ DW_AT_abstract_origin
                                        @ DW_AT_GNU_tail_call
	.long	.Ltmp601                        @ DW_AT_low_pc
	.byte	0                               @ End Of Children Mark
	.byte	40                              @ Abbrev [40] 0xe9b:0x1b DW_TAG_subprogram
	.long	.Linfo_string139                @ DW_AT_name
	.byte	4                               @ DW_AT_decl_file
	.byte	59                              @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.long	224                             @ DW_AT_type
                                        @ DW_AT_declaration
                                        @ DW_AT_external
	.byte	41                              @ Abbrev [41] 0xea6:0x5 DW_TAG_formal_parameter
	.long	1485                            @ DW_AT_type
	.byte	41                              @ Abbrev [41] 0xeab:0x5 DW_TAG_formal_parameter
	.long	224                             @ DW_AT_type
	.byte	41                              @ Abbrev [41] 0xeb0:0x5 DW_TAG_formal_parameter
	.long	3766                            @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	15                              @ Abbrev [15] 0xeb6:0x5 DW_TAG_pointer_type
	.long	3771                            @ DW_AT_type
	.byte	14                              @ Abbrev [14] 0xebb:0xb DW_TAG_typedef
	.long	3782                            @ DW_AT_type
	.long	.Linfo_string174                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	155                             @ DW_AT_decl_line
	.byte	31                              @ Abbrev [31] 0xec6:0x1ce DW_TAG_structure_type
	.short	344                             @ DW_AT_byte_size
	.byte	2                               @ DW_AT_decl_file
	.byte	133                             @ DW_AT_decl_line
	.byte	22                              @ Abbrev [22] 0xecb:0xc DW_TAG_member
	.long	.Linfo_string140                @ DW_AT_name
	.long	252                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	134                             @ DW_AT_decl_line
	.byte	0                               @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0xed7:0xc DW_TAG_member
	.long	.Linfo_string141                @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	135                             @ DW_AT_decl_line
	.byte	4                               @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0xee3:0xc DW_TAG_member
	.long	.Linfo_string142                @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	135                             @ DW_AT_decl_line
	.byte	8                               @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0xeef:0xc DW_TAG_member
	.long	.Linfo_string143                @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	135                             @ DW_AT_decl_line
	.byte	12                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0xefb:0xc DW_TAG_member
	.long	.Linfo_string144                @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	135                             @ DW_AT_decl_line
	.byte	16                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0xf07:0xc DW_TAG_member
	.long	.Linfo_string29                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	135                             @ DW_AT_decl_line
	.byte	20                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0xf13:0xc DW_TAG_member
	.long	.Linfo_string34                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	135                             @ DW_AT_decl_line
	.byte	24                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0xf1f:0xc DW_TAG_member
	.long	.Linfo_string145                @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	136                             @ DW_AT_decl_line
	.byte	32                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0xf2b:0xc DW_TAG_member
	.long	.Linfo_string146                @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	137                             @ DW_AT_decl_line
	.byte	40                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0xf37:0xc DW_TAG_member
	.long	.Linfo_string147                @ DW_AT_name
	.long	1060                            @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	138                             @ DW_AT_decl_line
	.byte	48                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0xf43:0xc DW_TAG_member
	.long	.Linfo_string148                @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	140                             @ DW_AT_decl_line
	.byte	64                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0xf4f:0xc DW_TAG_member
	.long	.Linfo_string84                 @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	141                             @ DW_AT_decl_line
	.byte	72                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0xf5b:0xc DW_TAG_member
	.long	.Linfo_string149                @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	141                             @ DW_AT_decl_line
	.byte	80                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0xf67:0xc DW_TAG_member
	.long	.Linfo_string150                @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	141                             @ DW_AT_decl_line
	.byte	88                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0xf73:0xc DW_TAG_member
	.long	.Linfo_string151                @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	142                             @ DW_AT_decl_line
	.byte	96                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0xf7f:0xc DW_TAG_member
	.long	.Linfo_string152                @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	143                             @ DW_AT_decl_line
	.byte	104                             @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0xf8b:0xc DW_TAG_member
	.long	.Linfo_string153                @ DW_AT_name
	.long	4244                            @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	144                             @ DW_AT_decl_line
	.byte	112                             @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0xf97:0xc DW_TAG_member
	.long	.Linfo_string154                @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	145                             @ DW_AT_decl_line
	.byte	192                             @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0xfa3:0xc DW_TAG_member
	.long	.Linfo_string155                @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	146                             @ DW_AT_decl_line
	.byte	200                             @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0xfaf:0xc DW_TAG_member
	.long	.Linfo_string156                @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	146                             @ DW_AT_decl_line
	.byte	208                             @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0xfbb:0xc DW_TAG_member
	.long	.Linfo_string157                @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	147                             @ DW_AT_decl_line
	.byte	216                             @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0xfc7:0xc DW_TAG_member
	.long	.Linfo_string158                @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	148                             @ DW_AT_decl_line
	.byte	224                             @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0xfd3:0xc DW_TAG_member
	.long	.Linfo_string159                @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	148                             @ DW_AT_decl_line
	.byte	232                             @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0xfdf:0xc DW_TAG_member
	.long	.Linfo_string160                @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	148                             @ DW_AT_decl_line
	.byte	240                             @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0xfeb:0xc DW_TAG_member
	.long	.Linfo_string161                @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	149                             @ DW_AT_decl_line
	.byte	248                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0xff7:0xd DW_TAG_member
	.long	.Linfo_string162                @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	151                             @ DW_AT_decl_line
	.short	256                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x1004:0xd DW_TAG_member
	.long	.Linfo_string163                @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	151                             @ DW_AT_decl_line
	.short	264                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x1011:0xd DW_TAG_member
	.long	.Linfo_string164                @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	151                             @ DW_AT_decl_line
	.short	272                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x101e:0xd DW_TAG_member
	.long	.Linfo_string165                @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	151                             @ DW_AT_decl_line
	.short	280                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x102b:0xd DW_TAG_member
	.long	.Linfo_string166                @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	153                             @ DW_AT_decl_line
	.short	288                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x1038:0xd DW_TAG_member
	.long	.Linfo_string167                @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	153                             @ DW_AT_decl_line
	.short	296                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x1045:0xd DW_TAG_member
	.long	.Linfo_string168                @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	153                             @ DW_AT_decl_line
	.short	304                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x1052:0xd DW_TAG_member
	.long	.Linfo_string169                @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	153                             @ DW_AT_decl_line
	.short	312                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x105f:0xd DW_TAG_member
	.long	.Linfo_string170                @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	153                             @ DW_AT_decl_line
	.short	320                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x106c:0xd DW_TAG_member
	.long	.Linfo_string171                @ DW_AT_name
	.long	165                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	153                             @ DW_AT_decl_line
	.short	328                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x1079:0xd DW_TAG_member
	.long	.Linfo_string172                @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	154                             @ DW_AT_decl_line
	.short	336                             @ DW_AT_data_member_location
	.byte	32                              @ Abbrev [32] 0x1086:0xd DW_TAG_member
	.long	.Linfo_string173                @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	154                             @ DW_AT_decl_line
	.short	340                             @ DW_AT_data_member_location
	.byte	0                               @ End Of Children Mark
	.byte	6                               @ Abbrev [6] 0x1094:0xc DW_TAG_array_type
	.long	165                             @ DW_AT_type
	.byte	7                               @ Abbrev [7] 0x1099:0x6 DW_TAG_subrange_type
	.long	172                             @ DW_AT_type
	.byte	10                              @ DW_AT_count
	.byte	0                               @ End Of Children Mark
	.byte	42                              @ Abbrev [42] 0x10a0:0x1a DW_TAG_subprogram
	.long	.Linfo_string175                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.short	261                             @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.long	224                             @ DW_AT_type
                                        @ DW_AT_external
	.byte	1                               @ DW_AT_inline
	.byte	43                              @ Abbrev [43] 0x10ad:0xc DW_TAG_formal_parameter
	.long	.Linfo_string84                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.short	261                             @ DW_AT_decl_line
	.long	1485                            @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	42                              @ Abbrev [42] 0x10ba:0x32 DW_TAG_subprogram
	.long	.Linfo_string176                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.short	271                             @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.long	224                             @ DW_AT_type
                                        @ DW_AT_external
	.byte	1                               @ DW_AT_inline
	.byte	43                              @ Abbrev [43] 0x10c7:0xc DW_TAG_formal_parameter
	.long	.Linfo_string84                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.short	271                             @ DW_AT_decl_line
	.long	1485                            @ DW_AT_type
	.byte	43                              @ Abbrev [43] 0x10d3:0xc DW_TAG_formal_parameter
	.long	.Linfo_string29                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.short	271                             @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	43                              @ Abbrev [43] 0x10df:0xc DW_TAG_formal_parameter
	.long	.Linfo_string177                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.short	271                             @ DW_AT_decl_line
	.long	3766                            @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	44                              @ Abbrev [44] 0x10ec:0x94 DW_TAG_subprogram
	.long	.Lfunc_begin10                  @ DW_AT_low_pc
	.long	.Lfunc_end10-.Lfunc_begin10     @ DW_AT_high_pc
	.byte	1                               @ DW_AT_frame_base
	.byte	87
                                        @ DW_AT_GNU_all_call_sites
	.long	.Linfo_string185                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.short	280                             @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.long	224                             @ DW_AT_type
                                        @ DW_AT_external
	.byte	45                              @ Abbrev [45] 0x1102:0x10 DW_TAG_formal_parameter
	.long	.Ldebug_loc98                   @ DW_AT_location
	.long	.Linfo_string84                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.short	280                             @ DW_AT_decl_line
	.long	1485                            @ DW_AT_type
	.byte	45                              @ Abbrev [45] 0x1112:0x10 DW_TAG_formal_parameter
	.long	.Ldebug_loc99                   @ DW_AT_location
	.long	.Linfo_string177                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.short	280                             @ DW_AT_decl_line
	.long	3766                            @ DW_AT_type
	.byte	46                              @ Abbrev [46] 0x1122:0x10 DW_TAG_variable
	.long	.Ldebug_loc101                  @ DW_AT_location
	.long	.Linfo_string194                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.short	282                             @ DW_AT_decl_line
	.long	224                             @ DW_AT_type
	.byte	47                              @ Abbrev [47] 0x1132:0x1b DW_TAG_inlined_subroutine
	.long	4256                            @ DW_AT_abstract_origin
	.long	.Lfunc_begin10                  @ DW_AT_low_pc
	.long	.Ltmp608-.Lfunc_begin10         @ DW_AT_high_pc
	.byte	1                               @ DW_AT_call_file
	.short	282                             @ DW_AT_call_line
	.byte	15                              @ DW_AT_call_column
	.byte	19                              @ Abbrev [19] 0x1143:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc100                  @ DW_AT_location
	.long	4269                            @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	48                              @ Abbrev [48] 0x114d:0x29 DW_TAG_inlined_subroutine
	.long	4282                            @ DW_AT_abstract_origin
	.long	.Ldebug_ranges9                 @ DW_AT_ranges
	.byte	1                               @ DW_AT_call_file
	.short	284                             @ DW_AT_call_line
	.byte	12                              @ DW_AT_call_column
	.byte	19                              @ Abbrev [19] 0x115a:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc102                  @ DW_AT_location
	.long	4295                            @ DW_AT_abstract_origin
	.byte	19                              @ Abbrev [19] 0x1163:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc103                  @ DW_AT_location
	.long	4307                            @ DW_AT_abstract_origin
	.byte	19                              @ Abbrev [19] 0x116c:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc104                  @ DW_AT_location
	.long	4319                            @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	39                              @ Abbrev [39] 0x1176:0x9 DW_TAG_GNU_call_site
	.long	3739                            @ DW_AT_abstract_origin
                                        @ DW_AT_GNU_tail_call
	.long	.Ltmp617                        @ DW_AT_low_pc
	.byte	0                               @ End Of Children Mark
	.byte	44                              @ Abbrev [44] 0x1180:0x57 DW_TAG_subprogram
	.long	.Lfunc_begin11                  @ DW_AT_low_pc
	.long	.Lfunc_end11-.Lfunc_begin11     @ DW_AT_high_pc
	.byte	1                               @ DW_AT_frame_base
	.byte	87
                                        @ DW_AT_GNU_all_call_sites
	.long	.Linfo_string186                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.short	287                             @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.long	224                             @ DW_AT_type
                                        @ DW_AT_external
	.byte	45                              @ Abbrev [45] 0x1196:0x10 DW_TAG_formal_parameter
	.long	.Ldebug_loc105                  @ DW_AT_location
	.long	.Linfo_string84                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.short	287                             @ DW_AT_decl_line
	.long	1485                            @ DW_AT_type
	.byte	45                              @ Abbrev [45] 0x11a6:0x10 DW_TAG_formal_parameter
	.long	.Ldebug_loc106                  @ DW_AT_location
	.long	.Linfo_string107                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.short	287                             @ DW_AT_decl_line
	.long	2117                            @ DW_AT_type
	.byte	46                              @ Abbrev [46] 0x11b6:0x10 DW_TAG_variable
	.long	.Ldebug_loc107                  @ DW_AT_location
	.long	.Linfo_string73                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.short	289                             @ DW_AT_decl_line
	.long	322                             @ DW_AT_type
	.byte	46                              @ Abbrev [46] 0x11c6:0x10 DW_TAG_variable
	.long	.Ldebug_loc108                  @ DW_AT_location
	.long	.Linfo_string41                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.short	289                             @ DW_AT_decl_line
	.long	322                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	15                              @ Abbrev [15] 0x11d7:0x5 DW_TAG_pointer_type
	.long	744                             @ DW_AT_type
	.byte	15                              @ Abbrev [15] 0x11dc:0x5 DW_TAG_pointer_type
	.long	4577                            @ DW_AT_type
	.byte	14                              @ Abbrev [14] 0x11e1:0xb DW_TAG_typedef
	.long	4588                            @ DW_AT_type
	.long	.Linfo_string192                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	112                             @ DW_AT_decl_line
	.byte	21                              @ Abbrev [21] 0x11ec:0x65 DW_TAG_structure_type
	.byte	32                              @ DW_AT_byte_size
	.byte	2                               @ DW_AT_decl_file
	.byte	109                             @ DW_AT_decl_line
	.byte	22                              @ Abbrev [22] 0x11f0:0xc DW_TAG_member
	.long	.Linfo_string189                @ DW_AT_name
	.long	2106                            @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	110                             @ DW_AT_decl_line
	.byte	0                               @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x11fc:0xc DW_TAG_member
	.long	.Linfo_string190                @ DW_AT_name
	.long	2106                            @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	110                             @ DW_AT_decl_line
	.byte	4                               @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x1208:0xc DW_TAG_member
	.long	.Linfo_string191                @ DW_AT_name
	.long	2106                            @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	110                             @ DW_AT_decl_line
	.byte	8                               @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x1214:0xc DW_TAG_member
	.long	.Linfo_string85                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	111                             @ DW_AT_decl_line
	.byte	12                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x1220:0xc DW_TAG_member
	.long	.Linfo_string31                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	111                             @ DW_AT_decl_line
	.byte	16                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x122c:0xc DW_TAG_member
	.long	.Linfo_string32                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	111                             @ DW_AT_decl_line
	.byte	20                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x1238:0xc DW_TAG_member
	.long	.Linfo_string33                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	111                             @ DW_AT_decl_line
	.byte	24                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x1244:0xc DW_TAG_member
	.long	.Linfo_string34                 @ DW_AT_name
	.long	224                             @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	111                             @ DW_AT_decl_line
	.byte	28                              @ DW_AT_data_member_location
	.byte	0                               @ End Of Children Mark
	.byte	6                               @ Abbrev [6] 0x1251:0xc DW_TAG_array_type
	.long	165                             @ DW_AT_type
	.byte	7                               @ Abbrev [7] 0x1256:0x6 DW_TAG_subrange_type
	.long	172                             @ DW_AT_type
	.byte	255                             @ DW_AT_count
	.byte	0                               @ End Of Children Mark
	.byte	15                              @ Abbrev [15] 0x125d:0x5 DW_TAG_pointer_type
	.long	4706                            @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x1262:0x5 DW_TAG_const_type
	.long	4711                            @ DW_AT_type
	.byte	14                              @ Abbrev [14] 0x1267:0xb DW_TAG_typedef
	.long	4722                            @ DW_AT_type
	.long	.Linfo_string199                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	118                             @ DW_AT_decl_line
	.byte	21                              @ Abbrev [21] 0x1272:0x4d DW_TAG_structure_type
	.byte	24                              @ DW_AT_byte_size
	.byte	2                               @ DW_AT_decl_file
	.byte	114                             @ DW_AT_decl_line
	.byte	22                              @ Abbrev [22] 0x1276:0xc DW_TAG_member
	.long	.Linfo_string197                @ DW_AT_name
	.long	2834                            @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	115                             @ DW_AT_decl_line
	.byte	0                               @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x1282:0xc DW_TAG_member
	.long	.Linfo_string189                @ DW_AT_name
	.long	2106                            @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	115                             @ DW_AT_decl_line
	.byte	4                               @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x128e:0xc DW_TAG_member
	.long	.Linfo_string198                @ DW_AT_name
	.long	2834                            @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	116                             @ DW_AT_decl_line
	.byte	8                               @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x129a:0xc DW_TAG_member
	.long	.Linfo_string190                @ DW_AT_name
	.long	2106                            @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	116                             @ DW_AT_decl_line
	.byte	12                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x12a6:0xc DW_TAG_member
	.long	.Linfo_string116                @ DW_AT_name
	.long	2834                            @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	117                             @ DW_AT_decl_line
	.byte	16                              @ DW_AT_data_member_location
	.byte	22                              @ Abbrev [22] 0x12b2:0xc DW_TAG_member
	.long	.Linfo_string191                @ DW_AT_name
	.long	2106                            @ DW_AT_type
	.byte	2                               @ DW_AT_decl_file
	.byte	117                             @ DW_AT_decl_line
	.byte	20                              @ DW_AT_data_member_location
	.byte	0                               @ End Of Children Mark
	.byte	15                              @ Abbrev [15] 0x12bf:0x5 DW_TAG_pointer_type
	.long	4804                            @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x12c4:0x5 DW_TAG_const_type
	.long	4809                            @ DW_AT_type
	.byte	14                              @ Abbrev [14] 0x12c9:0xb DW_TAG_typedef
	.long	4820                            @ DW_AT_type
	.long	.Linfo_string215                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	94                              @ DW_AT_decl_line
	.byte	9                               @ Abbrev [9] 0x12d4:0x7 DW_TAG_base_type
	.long	.Linfo_string214                @ DW_AT_name
	.byte	5                               @ DW_AT_encoding
	.byte	2                               @ DW_AT_byte_size
	.byte	0                               @ End Of Children Mark
.Ldebug_info_end0:
	.section	.debug_ranges,"",%progbits
.Ldebug_ranges0:
	.long	.Ltmp108
	.long	.Ltmp111
	.long	.Ltmp112
	.long	.Ltmp142
	.long	.Ltmp215
	.long	.Ltmp216
	.long	0
	.long	0
.Ldebug_ranges1:
	.long	.Ltmp148
	.long	.Ltmp149
	.long	.Ltmp150
	.long	.Ltmp151
	.long	.Ltmp153
	.long	.Ltmp154
	.long	.Ltmp155
	.long	.Ltmp161
	.long	.Ltmp162
	.long	.Ltmp163
	.long	.Ltmp164
	.long	.Ltmp165
	.long	0
	.long	0
.Ldebug_ranges2:
	.long	.Ltmp161
	.long	.Ltmp162
	.long	.Ltmp166
	.long	.Ltmp168
	.long	.Ltmp170
	.long	.Ltmp182
	.long	0
	.long	0
.Ldebug_ranges3:
	.long	.Ltmp251
	.long	.Ltmp252
	.long	.Ltmp257
	.long	.Ltmp283
	.long	0
	.long	0
.Ldebug_ranges4:
	.long	.Ltmp285
	.long	.Ltmp286
	.long	.Ltmp287
	.long	.Ltmp290
	.long	.Ltmp291
	.long	.Ltmp299
	.long	0
	.long	0
.Ldebug_ranges5:
	.long	.Ltmp300
	.long	.Ltmp311
	.long	.Ltmp312
	.long	.Ltmp313
	.long	0
	.long	0
.Ldebug_ranges6:
	.long	.Ltmp318
	.long	.Ltmp320
	.long	.Ltmp321
	.long	.Ltmp328
	.long	0
	.long	0
.Ldebug_ranges7:
	.long	.Ltmp333
	.long	.Ltmp335
	.long	.Ltmp336
	.long	.Ltmp339
	.long	0
	.long	0
.Ldebug_ranges8:
	.long	.Ltmp510
	.long	.Ltmp518
	.long	.Ltmp519
	.long	.Ltmp521
	.long	.Ltmp522
	.long	.Ltmp523
	.long	0
	.long	0
.Ldebug_ranges9:
	.long	.Ltmp608
	.long	.Ltmp611
	.long	.Ltmp615
	.long	.Ltmp617
	.long	0
	.long	0
.Ldebug_ranges10:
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
	.long	.Lfunc_begin9
	.long	.Lfunc_end9
	.long	.Lfunc_begin10
	.long	.Lfunc_end10
	.long	.Lfunc_begin11
	.long	.Lfunc_end11
	.long	0
	.long	0
	.section	.debug_str,"MS",%progbits,1
.Linfo_string0:
	.asciz	"clang version 22.1.8"          @ string offset=0
.Linfo_string1:
	.asciz	"D:\\1\\work\\dev\\fibroscan\\cwmwfe\\rf_modulus\\c\\core/te_cfg.c" @ string offset=21
.Linfo_string2:
	.asciz	"D:/1/work/dev/fibroscan/cwmwfe/rf_modulus/c/stm32" @ string offset=79
.Linfo_string3:
	.asciz	"bank_lists"                    @ string offset=129
.Linfo_string4:
	.asciz	"fz"                            @ string offset=140
.Linfo_string5:
	.asciz	"double"                        @ string offset=143
.Linfo_string6:
	.asciz	"__ARRAY_SIZE_TYPE__"           @ string offset=150
.Linfo_string7:
	.asciz	"ft"                            @ string offset=170
.Linfo_string8:
	.asciz	"cz"                            @ string offset=173
.Linfo_string9:
	.asciz	"ct"                            @ string offset=176
.Linfo_string10:
	.asciz	"int"                           @ string offset=179
.Linfo_string11:
	.asciz	"TE_BANK_CFG"                   @ string offset=183
.Linfo_string12:
	.asciz	"TE_BANK_FULL"                  @ string offset=195
.Linfo_string13:
	.asciz	"TE_BANK_COMPACT"               @ string offset=208
.Linfo_string14:
	.asciz	"TE_BANK_MID"                   @ string offset=224
.Linfo_string15:
	.asciz	"unsigned int"                  @ string offset=236
.Linfo_string16:
	.asciz	"TE_DISP_REF"                   @ string offset=249
.Linfo_string17:
	.asciz	"TE_DISP_INCREMENTAL"           @ string offset=261
.Linfo_string18:
	.asciz	"TE_OK"                         @ string offset=281
.Linfo_string19:
	.asciz	"TE_ERR_ARG"                    @ string offset=287
.Linfo_string20:
	.asciz	"TE_ERR_MEM"                    @ string offset=298
.Linfo_string21:
	.asciz	"TE_ERR_GRID"                   @ string offset=309
.Linfo_string22:
	.asciz	"TE_ERR_STATE"                  @ string offset=321
.Linfo_string23:
	.asciz	"TE_ERR_BANK"                   @ string offset=334
.Linfo_string24:
	.asciz	"float"                         @ string offset=346
.Linfo_string25:
	.asciz	"te_real"                       @ string offset=352
.Linfo_string26:
	.asciz	"size_t"                        @ string offset=360
.Linfo_string27:
	.asciz	"uintptr_t"                     @ string offset=367
.Linfo_string28:
	.asciz	"unsigned char"                 @ string offset=377
.Linfo_string29:
	.asciz	"bank"                          @ string offset=391
.Linfo_string30:
	.asciz	"bd"                            @ string offset=396
.Linfo_string31:
	.asciz	"nz"                            @ string offset=399
.Linfo_string32:
	.asciz	"kz"                            @ string offset=402
.Linfo_string33:
	.asciz	"kt"                            @ string offset=405
.Linfo_string34:
	.asciz	"M"                             @ string offset=408
.Linfo_string35:
	.asciz	"nhz"                           @ string offset=410
.Linfo_string36:
	.asciz	"nht"                           @ string offset=414
.Linfo_string37:
	.asciz	"hz"                            @ string offset=418
.Linfo_string38:
	.asciz	"ht"                            @ string offset=421
.Linfo_string39:
	.asciz	"roi_t1"                        @ string offset=424
.Linfo_string40:
	.asciz	"te_bankdim_t"                  @ string offset=431
.Linfo_string41:
	.asciz	"i"                             @ string offset=444
.Linfo_string42:
	.asciz	"te_out_grid"                   @ string offset=446
.Linfo_string43:
	.asciz	"cfg"                           @ string offset=458
.Linfo_string44:
	.asciz	"fs_mhz"                        @ string offset=462
.Linfo_string45:
	.asciz	"f0_mhz"                        @ string offset=469
.Linfo_string46:
	.asciz	"c_us"                          @ string offset=476
.Linfo_string47:
	.asciz	"prf_khz"                       @ string offset=481
.Linfo_string48:
	.asciz	"z0_mm"                         @ string offset=489
.Linfo_string49:
	.asciz	"n_pre"                         @ string offset=495
.Linfo_string50:
	.asciz	"dec"                           @ string offset=501
.Linfo_string51:
	.asciz	"lpf_taps"                      @ string offset=505
.Linfo_string52:
	.asciz	"lpf_cut_mhz"                   @ string offset=514
.Linfo_string53:
	.asciz	"loupas_half_mm"                @ string offset=526
.Linfo_string54:
	.asciz	"strain_half_mm"                @ string offset=541
.Linfo_string55:
	.asciz	"z_out"                         @ string offset=556
.Linfo_string56:
	.asciz	"roi_z"                         @ string offset=562
.Linfo_string57:
	.asciz	"roi_t_max"                     @ string offset=568
.Linfo_string58:
	.asciz	"disp"                          @ string offset=578
.Linfo_string59:
	.asciz	"lam"                           @ string offset=583
.Linfo_string60:
	.asciz	"q"                             @ string offset=587
.Linfo_string61:
	.asciz	"rho"                           @ string offset=589
.Linfo_string62:
	.asciz	"jk_groups"                     @ string offset=593
.Linfo_string63:
	.asciz	"n_cand"                        @ string offset=603
.Linfo_string64:
	.asciz	"n_fine"                        @ string offset=610
.Linfo_string65:
	.asciz	"margin_mm"                     @ string offset=617
.Linfo_string66:
	.asciz	"want_noise_ci"                 @ string offset=627
.Linfo_string67:
	.asciz	"te_cfg_t"                      @ string offset=641
.Linfo_string68:
	.asciz	"z"                             @ string offset=650
.Linfo_string69:
	.asciz	"a"                             @ string offset=652
.Linfo_string70:
	.asciz	"b"                             @ string offset=654
.Linfo_string71:
	.asciz	"s"                             @ string offset=656
.Linfo_string72:
	.asciz	"len"                           @ string offset=658
.Linfo_string73:
	.asciz	"n"                             @ string offset=662
.Linfo_string74:
	.asciz	"cfg_check"                     @ string offset=664
.Linfo_string75:
	.asciz	"g"                             @ string offset=674
.Linfo_string76:
	.asciz	"ns"                            @ string offset=676
.Linfo_string77:
	.asciz	"nl"                            @ string offset=679
.Linfo_string78:
	.asciz	"layout_line"                   @ string offset=682
.Linfo_string79:
	.asciz	"base"                          @ string offset=694
.Linfo_string80:
	.asciz	"cap"                           @ string offset=699
.Linfo_string81:
	.asciz	"off"                           @ string offset=703
.Linfo_string82:
	.asciz	"fail"                          @ string offset=707
.Linfo_string83:
	.asciz	"te_arena_t"                    @ string offset=712
.Linfo_string84:
	.asciz	"c"                             @ string offset=723
.Linfo_string85:
	.asciz	"nd"                            @ string offset=725
.Linfo_string86:
	.asciz	"nb"                            @ string offset=728
.Linfo_string87:
	.asciz	"n_in"                          @ string offset=731
.Linfo_string88:
	.asciz	"state"                         @ string offset=736
.Linfo_string89:
	.asciz	"dz_rf"                         @ string offset=742
.Linfo_string90:
	.asciz	"fbar"                          @ string offset=748
.Linfo_string91:
	.asciz	"half_wl"                       @ string offset=753
.Linfo_string92:
	.asciz	"k_ph"                          @ string offset=761
.Linfo_string93:
	.asciz	"fdec"                          @ string offset=766
.Linfo_string94:
	.asciz	"k_lo"                          @ string offset=771
.Linfo_string95:
	.asciz	"k_hi"                          @ string offset=776
.Linfo_string96:
	.asciz	"hw_l"                          @ string offset=781
.Linfo_string97:
	.asciz	"hw_s"                          @ string offset=786
.Linfo_string98:
	.asciz	"rff"                           @ string offset=791
.Linfo_string99:
	.asciz	"mix"                           @ string offset=795
.Linfo_string100:
	.asciz	"hc"                            @ string offset=799
.Linfo_string101:
	.asciz	"Y"                             @ string offset=802
.Linfo_string102:
	.asciz	"A0"                            @ string offset=804
.Linfo_string103:
	.asciz	"Aprev"                         @ string offset=807
.Linfo_string104:
	.asciz	"Cb"                            @ string offset=813
.Linfo_string105:
	.asciz	"Ct"                            @ string offset=816
.Linfo_string106:
	.asciz	"ph"                            @ string offset=819
.Linfo_string107:
	.asciz	"e"                             @ string offset=822
.Linfo_string108:
	.asciz	"P"                             @ string offset=824
.Linfo_string109:
	.asciz	"t"                             @ string offset=826
.Linfo_string110:
	.asciz	"fcacc"                         @ string offset=828
.Linfo_string111:
	.asciz	"unw_prev"                      @ string offset=834
.Linfo_string112:
	.asciz	"unw_cum"                       @ string offset=843
.Linfo_string113:
	.asciz	"fc"                            @ string offset=851
.Linfo_string114:
	.asciz	"scr"                           @ string offset=854
.Linfo_string115:
	.asciz	"ki"                            @ string offset=858
.Linfo_string116:
	.asciz	"est"                           @ string offset=861
.Linfo_string117:
	.asciz	"est_cap"                       @ string offset=865
.Linfo_string118:
	.asciz	"A"                             @ string offset=873
.Linfo_string119:
	.asciz	"B"                             @ string offset=875
.Linfo_string120:
	.asciz	"noise_s"                       @ string offset=877
.Linfo_string121:
	.asciz	"noise_rz"                      @ string offset=885
.Linfo_string122:
	.asciz	"noise_rt"                      @ string offset=894
.Linfo_string123:
	.asciz	"prof"                          @ string offset=903
.Linfo_string124:
	.asciz	"ticks"                         @ string offset=908
.Linfo_string125:
	.asciz	"unsigned long long"            @ string offset=914
.Linfo_string126:
	.asciz	"uint64_t"                      @ string offset=933
.Linfo_string127:
	.asciz	"q_evals"                       @ string offset=942
.Linfo_string128:
	.asciz	"uint32_t"                      @ string offset=950
.Linfo_string129:
	.asciz	"q_entries"                     @ string offset=959
.Linfo_string130:
	.asciz	"q_fma"                         @ string offset=969
.Linfo_string131:
	.asciz	"te_prof_t"                     @ string offset=975
.Linfo_string132:
	.asciz	"te_ctx_t"                      @ string offset=985
.Linfo_string133:
	.asciz	"taps"                          @ string offset=994
.Linfo_string134:
	.asciz	"count_base"                    @ string offset=999
.Linfo_string135:
	.asciz	"align_region"                  @ string offset=1010
.Linfo_string136:
	.asciz	"p"                             @ string offset=1023
.Linfo_string137:
	.asciz	"u"                             @ string offset=1025
.Linfo_string138:
	.asciz	"v"                             @ string offset=1027
.Linfo_string139:
	.asciz	"te_est_run"                    @ string offset=1029
.Linfo_string140:
	.asciz	"status"                        @ string offset=1040
.Linfo_string141:
	.asciz	"n_samples"                     @ string offset=1047
.Linfo_string142:
	.asciz	"n_lines"                       @ string offset=1057
.Linfo_string143:
	.asciz	"n_depths"                      @ string offset=1065
.Linfo_string144:
	.asciz	"n_base"                        @ string offset=1074
.Linfo_string145:
	.asciz	"fbar_mhz"                      @ string offset=1081
.Linfo_string146:
	.asciz	"probe_max_mm"                  @ string offset=1090
.Linfo_string147:
	.asciz	"roi_t"                         @ string offset=1103
.Linfo_string148:
	.asciz	"w1_ok"                         @ string offset=1109
.Linfo_string149:
	.asciz	"lo"                            @ string offset=1115
.Linfo_string150:
	.asciz	"hi"                            @ string offset=1118
.Linfo_string151:
	.asciz	"se_jk"                         @ string offset=1121
.Linfo_string152:
	.asciz	"n_jk"                          @ string offset=1127
.Linfo_string153:
	.asciz	"c_jk"                          @ string offset=1132
.Linfo_string154:
	.asciz	"ci_ok"                         @ string offset=1137
.Linfo_string155:
	.asciz	"lo_noise"                      @ string offset=1143
.Linfo_string156:
	.asciz	"hi_noise"                      @ string offset=1152
.Linfo_string157:
	.asciz	"noise_white"                   @ string offset=1161
.Linfo_string158:
	.asciz	"E"                             @ string offset=1173
.Linfo_string159:
	.asciz	"E_lo"                          @ string offset=1175
.Linfo_string160:
	.asciz	"E_hi"                          @ string offset=1180
.Linfo_string161:
	.asciz	"k_grid"                        @ string offset=1185
.Linfo_string162:
	.asciz	"ell_z"                         @ string offset=1192
.Linfo_string163:
	.asciz	"nu_z"                          @ string offset=1198
.Linfo_string164:
	.asciz	"ell_t"                         @ string offset=1203
.Linfo_string165:
	.asciz	"nu_t"                          @ string offset=1209
.Linfo_string166:
	.asciz	"xc_c"                          @ string offset=1214
.Linfo_string167:
	.asciz	"xc_lo"                         @ string offset=1219
.Linfo_string168:
	.asciz	"xc_hi"                         @ string offset=1225
.Linfo_string169:
	.asciz	"xc_E"                          @ string offset=1231
.Linfo_string170:
	.asciz	"xc_E_lo"                       @ string offset=1236
.Linfo_string171:
	.asciz	"xc_E_hi"                       @ string offset=1244
.Linfo_string172:
	.asciz	"xc_ok"                         @ string offset=1252
.Linfo_string173:
	.asciz	"xc_window_ok"                  @ string offset=1258
.Linfo_string174:
	.asciz	"te_result_t"                   @ string offset=1271
.Linfo_string175:
	.asciz	"te_finish_maps"                @ string offset=1283
.Linfo_string176:
	.asciz	"te_estimate"                   @ string offset=1298
.Linfo_string177:
	.asciz	"res"                           @ string offset=1310
.Linfo_string178:
	.asciz	"te_cfg_default"                @ string offset=1314
.Linfo_string179:
	.asciz	"te_bank_dims"                  @ string offset=1329
.Linfo_string180:
	.asciz	"te_mem_required"               @ string offset=1342
.Linfo_string181:
	.asciz	"layout_map"                    @ string offset=1358
.Linfo_string182:
	.asciz	"te_init"                       @ string offset=1369
.Linfo_string183:
	.asciz	"lpf_kernel"                    @ string offset=1377
.Linfo_string184:
	.asciz	"te_push_line"                  @ string offset=1388
.Linfo_string185:
	.asciz	"te_finish"                     @ string offset=1401
.Linfo_string186:
	.asciz	"te_load_strain"                @ string offset=1411
.Linfo_string187:
	.asciz	"tend"                          @ string offset=1426
.Linfo_string188:
	.asciz	"rq"                            @ string offset=1431
.Linfo_string189:
	.asciz	"line_bytes"                    @ string offset=1434
.Linfo_string190:
	.asciz	"map_bytes"                     @ string offset=1445
.Linfo_string191:
	.asciz	"est_bytes"                     @ string offset=1455
.Linfo_string192:
	.asciz	"te_mem_req_t"                  @ string offset=1465
.Linfo_string193:
	.asciz	"tmp"                           @ string offset=1478
.Linfo_string194:
	.asciz	"err"                           @ string offset=1482
.Linfo_string195:
	.asciz	"h"                             @ string offset=1486
.Linfo_string196:
	.asciz	"mem"                           @ string offset=1488
.Linfo_string197:
	.asciz	"line"                          @ string offset=1492
.Linfo_string198:
	.asciz	"map"                           @ string offset=1497
.Linfo_string199:
	.asciz	"te_mem_t"                      @ string offset=1501
.Linfo_string200:
	.asciz	"dzd_al"                        @ string offset=1510
.Linfo_string201:
	.asciz	"k"                             @ string offset=1517
.Linfo_string202:
	.asciz	"zd0"                           @ string offset=1519
.Linfo_string203:
	.asciz	"zd1"                           @ string offset=1523
.Linfo_string204:
	.asciz	"dzd"                           @ string offset=1527
.Linfo_string205:
	.asciz	"kmax"                          @ string offset=1531
.Linfo_string206:
	.asciz	"kmin"                          @ string offset=1536
.Linfo_string207:
	.asciz	"half"                          @ string offset=1541
.Linfo_string208:
	.asciz	"w"                             @ string offset=1546
.Linfo_string209:
	.asciz	"sum"                           @ string offset=1548
.Linfo_string210:
	.asciz	"x"                             @ string offset=1552
.Linfo_string211:
	.asciz	"y"                             @ string offset=1554
.Linfo_string212:
	.asciz	"sinc"                          @ string offset=1556
.Linfo_string213:
	.asciz	"win"                           @ string offset=1561
.Linfo_string214:
	.asciz	"short"                         @ string offset=1565
.Linfo_string215:
	.asciz	"int16_t"                       @ string offset=1571
	.ident	"clang version 22.1.8"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
	.section	.debug_line,"",%progbits
.Lline_table_start0:
