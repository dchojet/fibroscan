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
	.file	"te_rf.c"
	.file	1 "D:\\1\\work\\dev\\fibroscan\\cwmwfe\\rf_modulus\\c\\core" "te_core.h"
	.file	2 "D:\\1\\work\\dev\\fibroscan\\cwmwfe\\.venv\\Lib\\site-packages\\ziglang\\lib\\libc\\include\\arm-linux-musl/bits" "alltypes.h"
	.section	.text.te_rf_line,"ax",%progbits
	.globl	te_rf_line                      @ -- Begin function te_rf_line
	.p2align	3
	.type	te_rf_line,%function
	.code	16
	.thumb_func
te_rf_line:                             @ @te_rf_line
.Lfunc_begin0:
	.file	3 "D:\\1\\work\\dev\\fibroscan\\cwmwfe\\rf_modulus\\c\\core" "te_rf.c"
	.loc	3 178 0                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:178:0
	.fnstart
	.cfi_sections .debug_frame
	.cfi_startproc
@ %bb.0:
	@DEBUG_VALUE: te_rf_line:c <- $r0
	@DEBUG_VALUE: te_rf_line:line <- $r1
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
	.vsave	{d8, d9, d10, d11, d12, d13, d14}
	vpush	{d8, d9, d10, d11, d12, d13, d14}
	.cfi_offset d14, -48
	.cfi_offset d13, -56
	.cfi_offset d12, -64
	.cfi_offset d11, -72
	.cfi_offset d10, -80
	.cfi_offset d9, -88
	.cfi_offset d8, -96
	.pad	#112
	sub	sp, #112
	mov	r11, r0
.Ltmp0:
	@DEBUG_VALUE: te_rf_line:c <- $r11
	mov	r8, r1
.Ltmp1:
	@DEBUG_VALUE: te_rf_line:line <- $r8
	@DEBUG_VALUE: te_rf_line:line <- $r8
	.loc	3 179 53 prologue_end           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:179:53
	ldr	r0, [r0, #44]
.Ltmp2:
	@DEBUG_VALUE: te_rf_line:dec <- $r0
	.loc	3 179 36                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:179:36
	str	r0, [sp, #12]                   @ 4-byte Spill
.Ltmp3:
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	ldr.w	r0, [r11, #200]
.Ltmp4:
	@DEBUG_VALUE: te_rf_line:nd <- $r0
	.loc	3 179 22                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:179:22
	str	r0, [sp, #8]                    @ 4-byte Spill
.Ltmp5:
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	ldr.w	r0, [r11, #212]
.Ltmp6:
	@DEBUG_VALUE: te_rf_line:n <- $r0
	.loc	3 181 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:181:5
	str	r0, [sp, #20]                   @ 4-byte Spill
.Ltmp7:
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	bl	te_prof_now
.Ltmp8:
	.loc	3 8 23                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:8:23 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	ldr.w	r9, [r11, #192]
.Ltmp9:
	@DEBUG_VALUE: iq_line:ns <- $r9
	@DEBUG_VALUE: iq_line:r <- undef
	@DEBUG_VALUE: iq_line:mx <- undef
	@DEBUG_VALUE: iq_line:half <- undef
	@DEBUG_VALUE: iq_line:Y <- undef
	@DEBUG_VALUE: iq_line:hc <- undef
	@DEBUG_VALUE: iq_line:k <- 0
	.loc	3 181 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:181:5
	str	r0, [sp, #16]                   @ 4-byte Spill
	@DEBUG_VALUE: iq_line:k <- 0
.Ltmp10:
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: iq_line:nt <- undef
	@DEBUG_VALUE: iq_line:c <- $r11
	@DEBUG_VALUE: iq_line:line <- undef
	.loc	3 12 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	cmp.w	r9, #1
	blt.w	.LBB0_20
.Ltmp11:
@ %bb.1:
	@DEBUG_VALUE: iq_line:c <- $r11
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: iq_line:k <- 0
	@DEBUG_VALUE: iq_line:ns <- $r9
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:line <- $r8
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 0 0 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	ldr.w	r0, [r11, #48]
.Ltmp12:
	@DEBUG_VALUE: iq_line:r <- undef
	@DEBUG_VALUE: iq_line:mx <- undef
	@DEBUG_VALUE: iq_line:nt <- $r0
	@DEBUG_VALUE: iq_line:r <- $lr
	.loc	3 12 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	cmp.w	r9, #4
.Ltmp13:
	.loc	3 0 0                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	sub.w	r0, r0, #1
.Ltmp14:
	ldr.w	r1, [r11, #288]
	ldrd	lr, r6, [r11, #280]
.Ltmp15:
	@DEBUG_VALUE: iq_line:mx <- $r6
	str	r1, [sp, #32]                   @ 4-byte Spill
	ldr.w	r1, [r11, #292]
	strd	r1, r0, [sp, #44]               @ 8-byte Folded Spill
	add.w	r0, r0, r0, lsr #31
.Ltmp16:
	.loc	3 12 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	and	r12, r9, #3
.Ltmp17:
	.loc	3 0 0                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	asr.w	r0, r0, #1
.Ltmp18:
	@DEBUG_VALUE: iq_line:half <- $r0
	@DEBUG_VALUE: iq_line:Y <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: iq_line:hc <- [DW_OP_plus_uconst 32] [$sp+0]
	.loc	3 12 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	str	r0, [sp, #52]                   @ 4-byte Spill
.Ltmp19:
	@DEBUG_VALUE: iq_line:half <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: iq_line:half <- [DW_OP_plus_uconst 52] [$sp+0]
	.loc	3 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:5
	str	r6, [sp, #40]                   @ 4-byte Spill
.Ltmp20:
	@DEBUG_VALUE: iq_line:mx <- [DW_OP_plus_uconst 40] [$sp+0]
	.loc	3 12 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	bhs	.LBB0_3
.Ltmp21:
@ %bb.2:
	@DEBUG_VALUE: iq_line:mx <- [DW_OP_plus_uconst 40] [$sp+0]
	@DEBUG_VALUE: iq_line:half <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: iq_line:hc <- [DW_OP_plus_uconst 32] [$sp+0]
	@DEBUG_VALUE: iq_line:Y <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: iq_line:c <- $r11
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: iq_line:k <- 0
	@DEBUG_VALUE: iq_line:ns <- $r9
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:line <- $r8
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:5
	movs	r4, #0
	.loc	3 12 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	b	.LBB0_6
.Ltmp22:
.LBB0_3:
	@DEBUG_VALUE: iq_line:mx <- [DW_OP_plus_uconst 40] [$sp+0]
	@DEBUG_VALUE: iq_line:half <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: iq_line:hc <- [DW_OP_plus_uconst 32] [$sp+0]
	@DEBUG_VALUE: iq_line:Y <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: iq_line:c <- $r11
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: iq_line:k <- 0
	@DEBUG_VALUE: iq_line:ns <- $r9
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:line <- $r8
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:5
	movw	r0, #65532
	.loc	3 12 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	sub.w	r2, r8, #2
	movt	r0, #32767
	sub.w	r3, lr, #16
	and.w	r0, r0, r9
	movs	r4, #0
.Ltmp23:
	.loc	3 0 5                           @ :0:5
.Ltmp24:
	.p2align	3
.LBB0_4:                                @ =>This Inner Loop Header: Depth=1
	@DEBUG_VALUE: iq_line:mx <- [DW_OP_plus_uconst 40] [$sp+0]
	@DEBUG_VALUE: iq_line:half <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: iq_line:hc <- [DW_OP_plus_uconst 32] [$sp+0]
	@DEBUG_VALUE: iq_line:Y <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: iq_line:c <- $r11
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: iq_line:ns <- $r9
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:line <- $r8
	@DEBUG_VALUE: te_rf_line:c <- $r11
	@DEBUG_VALUE: iq_line:k <- [DW_OP_constu 3, DW_OP_or, DW_OP_stack_value] $r4
	.loc	3 12 46                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:46 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	ldrsh	r6, [r2, #8]!
	add.w	r1, r8, r4, lsl #1
	ldrsh	r5, [r2, #-6]
	.loc	3 12 26 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	adds	r4, #4
.Ltmp25:
	@DEBUG_VALUE: iq_line:k <- $r4
	.loc	3 12 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	cmp	r0, r4
.Ltmp26:
	.loc	3 12 37 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:37 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vmov	s0, r5
	.loc	3 12 46                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:46 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	ldrsh.w	r5, [r1, #2]
.Ltmp27:
	@DEBUG_VALUE: iq_line:k <- [DW_OP_constu 2, DW_OP_or, DW_OP_stack_value] $r4
	ldrsh.w	r1, [r1, #4]
	.loc	3 12 37 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:37 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vcvt.f32.s32	s0, s0
	.loc	3 12 35 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vstr	s0, [r3, #16]
.Ltmp28:
	@DEBUG_VALUE: iq_line:k <- [DW_OP_constu 1, DW_OP_or, DW_OP_stack_value] $r4
	.loc	3 12 37 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:37 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vmov	s0, r5
	vcvt.f32.s32	s0, s0
	.loc	3 12 35 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vstr	s0, [r3, #20]
	.loc	3 12 37                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:37 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vmov	s0, r1
	.loc	3 12 35 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	add.w	r1, r3, #16
	.loc	3 12 37                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:37 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vcvt.f32.s32	s0, s0
	.loc	3 12 35 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vstr	s0, [r3, #24]
	.loc	3 12 37 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:37 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vmov	s0, r6
	vcvt.f32.s32	s0, s0
	.loc	3 12 35 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vstr	s0, [r3, #28]
	mov	r3, r1
.Ltmp29:
	.loc	3 12 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	bne	.LBB0_4
.Ltmp30:
@ %bb.5:
	@DEBUG_VALUE: iq_line:k <- [DW_OP_constu 1, DW_OP_or, DW_OP_stack_value] $r4
	@DEBUG_VALUE: iq_line:mx <- [DW_OP_plus_uconst 40] [$sp+0]
	@DEBUG_VALUE: iq_line:half <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: iq_line:hc <- [DW_OP_plus_uconst 32] [$sp+0]
	@DEBUG_VALUE: iq_line:Y <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: iq_line:c <- $r11
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: iq_line:ns <- $r9
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:line <- $r8
	@DEBUG_VALUE: te_rf_line:c <- $r11
	cmp.w	r12, #0
	ldr	r6, [sp, #40]                   @ 4-byte Reload
	beq	.LBB0_9
.Ltmp31:
.LBB0_6:
	@DEBUG_VALUE: iq_line:mx <- [DW_OP_plus_uconst 40] [$sp+0]
	@DEBUG_VALUE: iq_line:half <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: iq_line:hc <- [DW_OP_plus_uconst 32] [$sp+0]
	@DEBUG_VALUE: iq_line:Y <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: iq_line:c <- $r11
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: iq_line:ns <- $r9
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:line <- $r8
	@DEBUG_VALUE: te_rf_line:c <- $r11
	@DEBUG_VALUE: iq_line:k <- $r4
	.loc	3 12 46 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:46 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	ldrsh.w	r0, [r8, r4, lsl #1]
.Ltmp32:
	.loc	3 12 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	cmp.w	r12, #1
.Ltmp33:
	.loc	3 12 37                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:37 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vmov	s0, r0
	.loc	3 12 30 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:30 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	add.w	r0, lr, r4, lsl #2
	.loc	3 12 37                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:37 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vcvt.f32.s32	s0, s0
	.loc	3 12 35                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vstr	s0, [r0]
.Ltmp34:
	@DEBUG_VALUE: iq_line:k <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r4
	.loc	3 12 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	beq	.LBB0_9
.Ltmp35:
@ %bb.7:
	@DEBUG_VALUE: iq_line:k <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r4
	@DEBUG_VALUE: iq_line:mx <- [DW_OP_plus_uconst 40] [$sp+0]
	@DEBUG_VALUE: iq_line:half <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: iq_line:hc <- [DW_OP_plus_uconst 32] [$sp+0]
	@DEBUG_VALUE: iq_line:Y <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: iq_line:c <- $r11
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: iq_line:ns <- $r9
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:line <- $r8
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 12 26                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	adds	r0, r4, #1
.Ltmp36:
	@DEBUG_VALUE: iq_line:k <- $r0
	.loc	3 12 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	cmp.w	r12, #2
.Ltmp37:
	.loc	3 12 46                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:46 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	ldrsh.w	r1, [r8, r0, lsl #1]
	.loc	3 12 30 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:30 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	add.w	r0, lr, r0, lsl #2
.Ltmp38:
	.loc	3 12 37                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:37 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vmov	s0, r1
	vcvt.f32.s32	s0, s0
	.loc	3 12 35                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vstr	s0, [r0]
.Ltmp39:
	@DEBUG_VALUE: iq_line:k <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r4
	.loc	3 12 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	beq	.LBB0_9
.Ltmp40:
@ %bb.8:
	@DEBUG_VALUE: iq_line:k <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r4
	@DEBUG_VALUE: iq_line:mx <- [DW_OP_plus_uconst 40] [$sp+0]
	@DEBUG_VALUE: iq_line:half <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: iq_line:hc <- [DW_OP_plus_uconst 32] [$sp+0]
	@DEBUG_VALUE: iq_line:Y <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: iq_line:c <- $r11
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: iq_line:ns <- $r9
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:line <- $r8
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 12 26                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	adds	r0, r4, #2
.Ltmp41:
	@DEBUG_VALUE: iq_line:k <- $r0
	.loc	3 12 46                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:46 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	ldrsh.w	r1, [r8, r0, lsl #1]
	.loc	3 12 30 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:30 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	add.w	r0, lr, r0, lsl #2
.Ltmp42:
	.loc	3 12 37                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:37 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vmov	s0, r1
	vcvt.f32.s32	s0, s0
	.loc	3 12 35                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:12:35 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vstr	s0, [r0]
.Ltmp43:
	@DEBUG_VALUE: iq_line:k <- [DW_OP_plus_uconst 3, DW_OP_stack_value] undef
.LBB0_9:
	@DEBUG_VALUE: iq_line:mx <- [DW_OP_plus_uconst 40] [$sp+0]
	@DEBUG_VALUE: iq_line:half <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: iq_line:hc <- [DW_OP_plus_uconst 32] [$sp+0]
	@DEBUG_VALUE: iq_line:Y <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: iq_line:c <- $r11
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: iq_line:ns <- $r9
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:line <- $r8
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 0 35                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:35
	ldr	r1, [sp, #52]                   @ 4-byte Reload
	mov.w	r8, #0
.Ltmp44:
	@DEBUG_VALUE: te_rf_line:line <- [DW_OP_LLVM_entry_value 1] $r1
	.loc	3 13 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:13:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	sub.w	r0, r1, r9
	vldr	s0, .LCPI0_4
	adds	r0, #1
	str	r0, [sp, #36]                   @ 4-byte Spill
	add.w	r0, lr, r1, lsl #2
	ldr	r1, [sp, #32]                   @ 4-byte Reload
	sub.w	r10, r0, #8
	str.w	lr, [sp, #28]                   @ 4-byte Spill
	adds	r1, #28
	str	r1, [sp, #24]                   @ 4-byte Spill
	b	.LBB0_11
.Ltmp45:
	.loc	3 0 5                           @ :0:5
.Ltmp46:
	.p2align	3
.LBB0_10:                               @   in Loop: Header=BB0_11 Depth=1
	@DEBUG_VALUE: jlo <- $r5
	@DEBUG_VALUE: jhi <- $r3
	@DEBUG_VALUE: iq_line:k <- $r8
	@DEBUG_VALUE: te_rf_line:line <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: iq_line:mx <- [DW_OP_plus_uconst 40] [$sp+0]
	@DEBUG_VALUE: iq_line:half <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: iq_line:hc <- [DW_OP_plus_uconst 32] [$sp+0]
	@DEBUG_VALUE: iq_line:Y <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: iq_line:c <- $r11
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: iq_line:ns <- $r9
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 23 14                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:23:14 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	lsl.w	r0, r8, #3
.Ltmp47:
	.loc	3 13 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:13:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	add.w	r10, r10, #4
.Ltmp48:
	.loc	3 23 30                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:23:30 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	adds	r0, #4
	.loc	3 23 14 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:23:14 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	add.w	r2, r6, r8, lsl #3
	.loc	3 23 30                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:23:30 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	adds	r1, r6, r0
	.loc	3 23 14                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:23:14 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vldr	s8, [r2]
.Ltmp49:
	@DEBUG_VALUE: mr <- $s8
	.loc	3 0 14                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:14
	ldr	r2, [sp, #44]                   @ 4-byte Reload
	.loc	3 23 30 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:23:30 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vldr	s6, [r1]
.Ltmp50:
	@DEBUG_VALUE: mi <- $s6
	.loc	3 25 9 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:25:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	add	r0, r2
	.loc	3 24 28                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:24:28 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vnmul.f32	s10, s2, s6
	.loc	3 24 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:24:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	add.w	r1, r2, r8, lsl #3
	.loc	3 24 28                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:24:28 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vfma.f32	s10, s8, s4
.Ltmp51:
	.loc	3 13 26 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:13:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	add.w	r8, r8, #1
.Ltmp52:
	@DEBUG_VALUE: iq_line:k <- $r8
	.loc	3 25 37 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:25:37 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vmul.f32	s4, s4, s6
.Ltmp53:
	.loc	3 13 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:13:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	cmp	r8, r9
.Ltmp54:
	.loc	3 25 32 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:25:32 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vfma.f32	s4, s8, s2
	.loc	3 24 18 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:24:18 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vstr	s10, [r1]
	.loc	3 25 22                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:25:22 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vstr	s4, [r0]
.Ltmp55:
	.loc	3 13 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:13:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	beq.w	.LBB0_20
.Ltmp56:
.LBB0_11:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_19 Depth 2
	@DEBUG_VALUE: te_rf_line:line <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: iq_line:mx <- [DW_OP_plus_uconst 40] [$sp+0]
	@DEBUG_VALUE: iq_line:half <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: iq_line:hc <- [DW_OP_plus_uconst 32] [$sp+0]
	@DEBUG_VALUE: iq_line:Y <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: iq_line:c <- $r11
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: iq_line:ns <- $r9
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 14 21                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:14:21 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	ldr	r0, [sp, #52]                   @ 4-byte Reload
	ldr	r3, [sp, #48]                   @ 4-byte Reload
	add	r0, r8
	vmov.f32	s4, s0
	.loc	3 14 28 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:14:28 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	sub.w	r1, r0, r9
	.loc	3 14 21                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:14:21 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	cmp	r0, r3
	.loc	3 14 28                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:14:28 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	add.w	r1, r1, #1
.Ltmp57:
	@DEBUG_VALUE: jlo <- $r1
	@DEBUG_VALUE: sr <- 0.000000e+00
	@DEBUG_VALUE: si <- 0.000000e+00
	@DEBUG_VALUE: jhi <- $r0
	.loc	3 0 28                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:28
	vmov.f32	s2, s0
	.loc	3 14 21                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:14:21 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	it	lt
	movlt	r3, r0
.Ltmp58:
	@DEBUG_VALUE: iq_line:k <- $r8
	@DEBUG_VALUE: jhi <- $r3
	.loc	3 16 17 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:16:17 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	bic.w	r5, r1, r1, asr #31
.Ltmp59:
	@DEBUG_VALUE: jlo <- $r5
	@DEBUG_VALUE: iq_line:j <- $r5
	.loc	3 18 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:18:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	cmp	r5, r3
	bgt	.LBB0_10
.Ltmp60:
@ %bb.12:                               @   in Loop: Header=BB0_11 Depth=1
	@DEBUG_VALUE: iq_line:j <- $r5
	@DEBUG_VALUE: jlo <- $r5
	@DEBUG_VALUE: jhi <- $r3
	@DEBUG_VALUE: iq_line:k <- $r8
	@DEBUG_VALUE: si <- 0.000000e+00
	@DEBUG_VALUE: sr <- 0.000000e+00
	@DEBUG_VALUE: te_rf_line:line <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: iq_line:mx <- [DW_OP_plus_uconst 40] [$sp+0]
	@DEBUG_VALUE: iq_line:half <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: iq_line:hc <- [DW_OP_plus_uconst 32] [$sp+0]
	@DEBUG_VALUE: iq_line:Y <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: iq_line:c <- $r11
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: iq_line:ns <- $r9
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 0 0 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	ldr	r1, [sp, #36]                   @ 4-byte Reload
	add	r1, r8
	bic.w	r1, r1, r1, asr #31
	sub.w	r12, r3, r1
	.loc	3 14 21                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:14:21 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	add.w	r1, r12, #1
.Ltmp61:
	.loc	3 18 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:18:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	ands	r6, r1, #3
	beq	.LBB0_16
.Ltmp62:
@ %bb.13:                               @   in Loop: Header=BB0_11 Depth=1
	@DEBUG_VALUE: iq_line:j <- $r5
	@DEBUG_VALUE: jlo <- $r5
	@DEBUG_VALUE: jhi <- $r3
	@DEBUG_VALUE: iq_line:k <- $r8
	@DEBUG_VALUE: si <- 0.000000e+00
	@DEBUG_VALUE: sr <- 0.000000e+00
	@DEBUG_VALUE: te_rf_line:line <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: iq_line:mx <- [DW_OP_plus_uconst 40] [$sp+0]
	@DEBUG_VALUE: iq_line:half <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: iq_line:hc <- [DW_OP_plus_uconst 32] [$sp+0]
	@DEBUG_VALUE: iq_line:Y <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: iq_line:c <- $r11
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: iq_line:ns <- $r9
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	@DEBUG_VALUE: sr <- 0.000000e+00
	@DEBUG_VALUE: si <- 0.000000e+00
	@DEBUG_VALUE: iq_line:j <- $r5
	.loc	3 19 36                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:19:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	subs	r1, r0, r5
	ldr	r4, [sp, #28]                   @ 4-byte Reload
	ldr.w	lr, [sp, #32]                   @ 4-byte Reload
	.loc	3 20 16 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:20:16 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vmov.f32	s4, s0
	.loc	3 19 25 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:19:25 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	add.w	r1, r4, r1, lsl #2
.Ltmp63:
	.loc	3 18 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:18:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	cmp	r6, #1
.Ltmp64:
	.loc	3 20 19 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:20:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	add.w	r2, lr, r5, lsl #3
	.loc	3 19 25 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:19:25 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vldr	s6, [r1]
.Ltmp65:
	@DEBUG_VALUE: v <- $s6
	.loc	3 20 19 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:20:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vldr	s2, [r2]
	.loc	3 21 19                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:21:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vldr	s8, [r2, #4]
	.loc	3 20 16 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:20:16 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vfma.f32	s4, s2, s6
.Ltmp66:
	@DEBUG_VALUE: sr <- $s4
	.loc	3 21 16                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:21:16 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vmov.f32	s2, s0
	vfma.f32	s2, s8, s6
.Ltmp67:
	@DEBUG_VALUE: si <- $s2
	.loc	3 18 34                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:18:34 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	add.w	r2, r5, #1
.Ltmp68:
	@DEBUG_VALUE: iq_line:j <- $r2
	.loc	3 18 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:18:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	beq	.LBB0_17
.Ltmp69:
@ %bb.14:                               @   in Loop: Header=BB0_11 Depth=1
	@DEBUG_VALUE: iq_line:j <- $r2
	@DEBUG_VALUE: si <- $s2
	@DEBUG_VALUE: sr <- $s4
	@DEBUG_VALUE: v <- $s6
	@DEBUG_VALUE: jlo <- $r5
	@DEBUG_VALUE: jhi <- $r3
	@DEBUG_VALUE: iq_line:k <- $r8
	@DEBUG_VALUE: te_rf_line:line <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: iq_line:mx <- [DW_OP_plus_uconst 40] [$sp+0]
	@DEBUG_VALUE: iq_line:half <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: iq_line:hc <- [DW_OP_plus_uconst 32] [$sp+0]
	@DEBUG_VALUE: iq_line:Y <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: iq_line:c <- $r11
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: iq_line:ns <- $r9
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	@DEBUG_VALUE: sr <- $s4
	@DEBUG_VALUE: si <- $s2
	@DEBUG_VALUE: iq_line:j <- undef
	.loc	3 19 36 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:19:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	subs	r1, r0, r2
	.loc	3 20 19                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:20:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	add.w	r2, lr, r2, lsl #3
.Ltmp70:
	.loc	3 18 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:18:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	cmp	r6, #2
.Ltmp71:
	.loc	3 19 25 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:19:25 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	add.w	r1, r4, r1, lsl #2
	.loc	3 20 19                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:20:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vldr	s8, [r2]
	.loc	3 21 19                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:21:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vldr	s10, [r2, #4]
.Ltmp72:
	.loc	3 18 34 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:18:34 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	add.w	r2, r5, #2
.Ltmp73:
	@DEBUG_VALUE: iq_line:j <- $r2
	.loc	3 19 25                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:19:25 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vldr	s6, [r1]
.Ltmp74:
	@DEBUG_VALUE: v <- $s6
	.loc	3 20 16                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:20:16 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vfma.f32	s4, s8, s6
.Ltmp75:
	@DEBUG_VALUE: sr <- $s4
	.loc	3 21 16                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:21:16 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vfma.f32	s2, s10, s6
.Ltmp76:
	@DEBUG_VALUE: si <- $s2
	.loc	3 18 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:18:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	beq	.LBB0_17
.Ltmp77:
@ %bb.15:                               @   in Loop: Header=BB0_11 Depth=1
	@DEBUG_VALUE: iq_line:j <- $r2
	@DEBUG_VALUE: si <- $s2
	@DEBUG_VALUE: sr <- $s4
	@DEBUG_VALUE: v <- $s6
	@DEBUG_VALUE: jlo <- $r5
	@DEBUG_VALUE: jhi <- $r3
	@DEBUG_VALUE: iq_line:k <- $r8
	@DEBUG_VALUE: te_rf_line:line <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: iq_line:mx <- [DW_OP_plus_uconst 40] [$sp+0]
	@DEBUG_VALUE: iq_line:half <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: iq_line:hc <- [DW_OP_plus_uconst 32] [$sp+0]
	@DEBUG_VALUE: iq_line:Y <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: iq_line:c <- $r11
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: iq_line:ns <- $r9
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	@DEBUG_VALUE: sr <- $s4
	@DEBUG_VALUE: si <- $s2
	@DEBUG_VALUE: iq_line:j <- undef
	.loc	3 19 36 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:19:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	subs	r0, r0, r2
	.loc	3 20 19                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:20:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	add.w	r1, lr, r2, lsl #3
.Ltmp78:
	.loc	3 18 34 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:18:34 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	adds	r2, r5, #3
.Ltmp79:
	@DEBUG_VALUE: iq_line:j <- $r2
	.loc	3 19 25 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:19:25 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	add.w	r0, r4, r0, lsl #2
	.loc	3 20 19                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:20:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vldr	s8, [r1]
	.loc	3 21 19                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:21:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vldr	s10, [r1, #4]
	.loc	3 19 25 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:19:25 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vldr	s6, [r0]
.Ltmp80:
	@DEBUG_VALUE: v <- $s6
	.loc	3 20 16                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:20:16 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vfma.f32	s4, s8, s6
.Ltmp81:
	@DEBUG_VALUE: sr <- $s4
	.loc	3 21 16                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:21:16 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vfma.f32	s2, s10, s6
.Ltmp82:
	@DEBUG_VALUE: si <- $s2
	.loc	3 0 16 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:16
	b	.LBB0_17
.Ltmp83:
.LBB0_16:                               @   in Loop: Header=BB0_11 Depth=1
	@DEBUG_VALUE: iq_line:j <- $r5
	@DEBUG_VALUE: jlo <- $r5
	@DEBUG_VALUE: jhi <- $r3
	@DEBUG_VALUE: iq_line:k <- $r8
	@DEBUG_VALUE: si <- 0.000000e+00
	@DEBUG_VALUE: sr <- 0.000000e+00
	@DEBUG_VALUE: te_rf_line:line <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: iq_line:mx <- [DW_OP_plus_uconst 40] [$sp+0]
	@DEBUG_VALUE: iq_line:half <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: iq_line:hc <- [DW_OP_plus_uconst 32] [$sp+0]
	@DEBUG_VALUE: iq_line:Y <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: iq_line:c <- $r11
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: iq_line:ns <- $r9
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	mov	r2, r5
	vmov.f32	s2, s0
	vmov.f32	s4, s0
.Ltmp84:
.LBB0_17:                               @   in Loop: Header=BB0_11 Depth=1
	@DEBUG_VALUE: jlo <- $r5
	@DEBUG_VALUE: jhi <- $r3
	@DEBUG_VALUE: iq_line:k <- $r8
	@DEBUG_VALUE: te_rf_line:line <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: iq_line:mx <- [DW_OP_plus_uconst 40] [$sp+0]
	@DEBUG_VALUE: iq_line:half <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: iq_line:hc <- [DW_OP_plus_uconst 32] [$sp+0]
	@DEBUG_VALUE: iq_line:Y <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: iq_line:c <- $r11
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: iq_line:ns <- $r9
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	ldr	r6, [sp, #40]                   @ 4-byte Reload
	.loc	3 18 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:18:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	cmp.w	r12, #3
	blo.w	.LBB0_10
.Ltmp85:
@ %bb.18:                               @   in Loop: Header=BB0_11 Depth=1
	@DEBUG_VALUE: jlo <- $r5
	@DEBUG_VALUE: jhi <- $r3
	@DEBUG_VALUE: iq_line:k <- $r8
	@DEBUG_VALUE: te_rf_line:line <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: iq_line:mx <- [DW_OP_plus_uconst 40] [$sp+0]
	@DEBUG_VALUE: iq_line:half <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: iq_line:hc <- [DW_OP_plus_uconst 32] [$sp+0]
	@DEBUG_VALUE: iq_line:Y <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: iq_line:c <- $r11
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: iq_line:ns <- $r9
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	sub.w	r12, r2, #1
	sub.w	lr, r10, r2, lsl #2
	add.w	r4, r0, r2, lsl #3
.Ltmp86:
	.loc	3 0 9                           @ :0:9
.Ltmp87:
	.p2align	3
.LBB0_19:                               @   Parent Loop BB0_11 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	@DEBUG_VALUE: jlo <- $r5
	@DEBUG_VALUE: jhi <- $r3
	@DEBUG_VALUE: iq_line:k <- $r8
	@DEBUG_VALUE: te_rf_line:line <- [DW_OP_LLVM_entry_value 1] $r1
	@DEBUG_VALUE: iq_line:mx <- [DW_OP_plus_uconst 40] [$sp+0]
	@DEBUG_VALUE: iq_line:half <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: iq_line:hc <- [DW_OP_plus_uconst 32] [$sp+0]
	@DEBUG_VALUE: iq_line:Y <- [DW_OP_plus_uconst 44] [$sp+0]
	@DEBUG_VALUE: iq_line:c <- $r11
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: iq_line:ns <- $r9
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	@DEBUG_VALUE: sr <- $s4
	@DEBUG_VALUE: si <- $s2
	@DEBUG_VALUE: iq_line:j <- [DW_OP_plus_uconst 3, DW_OP_stack_value] $r12
	.loc	3 20 19                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:20:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vldr	s6, [r4, #-28]
	.loc	3 19 25 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:19:25 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vldr	s8, [lr, #8]
	.loc	3 21 19 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:21:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vldr	s10, [r4, #-24]
	.loc	3 20 16 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:20:16 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vfma.f32	s4, s6, s8
.Ltmp88:
	@DEBUG_VALUE: sr <- $s4
	.loc	3 21 16                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:21:16 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vfma.f32	s2, s10, s8
.Ltmp89:
	@DEBUG_VALUE: si <- $s2
	.loc	3 20 19 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:20:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vldr	s6, [r4, #-20]
	.loc	3 19 25 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:19:25 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vldr	s8, [lr, #4]
	.loc	3 21 19 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:21:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vldr	s10, [r4, #-16]
	.loc	3 20 16 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:20:16 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vfma.f32	s4, s6, s8
.Ltmp90:
	@DEBUG_VALUE: sr <- $s4
	.loc	3 20 19 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:20:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vldr	s6, [r4, #-12]
	.loc	3 21 16 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:21:16 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vfma.f32	s2, s10, s8
.Ltmp91:
	@DEBUG_VALUE: si <- $s2
	.loc	3 19 25                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:19:25 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vldr	s8, [lr]
	.loc	3 21 19 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:21:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vldr	s10, [r4, #-8]
.Ltmp92:
	.loc	3 18 25 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:18:25 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	add.w	r12, r12, #4
.Ltmp93:
	.loc	3 20 16                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:20:16 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vfma.f32	s4, s6, s8
.Ltmp94:
	@DEBUG_VALUE: sr <- $s4
	.loc	3 20 19 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:20:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vldr	s6, [r4, #-4]
	.loc	3 21 16 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:21:16 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vfma.f32	s2, s10, s8
.Ltmp95:
	@DEBUG_VALUE: si <- $s2
	.loc	3 19 25                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:19:25 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vldr	s8, [lr, #-4]
.Ltmp96:
	@DEBUG_VALUE: v <- $s8
	.loc	3 21 19 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:21:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vldr	s10, [r4]
.Ltmp97:
	@DEBUG_VALUE: iq_line:j <- [DW_OP_plus_uconst 4, DW_OP_stack_value] $r12
	@DEBUG_VALUE: v <- undef
	.loc	3 18 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:18:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	cmp	r12, r3
.Ltmp98:
	.loc	3 20 16                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:20:16 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vfma.f32	s4, s6, s8
.Ltmp99:
	@DEBUG_VALUE: sr <- $s4
	.loc	3 18 25                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:18:25 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	add.w	r4, r4, #32
.Ltmp100:
	.loc	3 21 16                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:21:16 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	vfma.f32	s2, s10, s8
.Ltmp101:
	@DEBUG_VALUE: si <- $s2
	@DEBUG_VALUE: iq_line:j <- [DW_OP_plus_uconst 5, DW_OP_stack_value] $r12
	.loc	3 18 25                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:18:25 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	sub.w	lr, lr, #16
.Ltmp102:
	.loc	3 18 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:18:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:182:5 ]
	blt	.LBB0_19
	b	.LBB0_10
.Ltmp103:
.LBB0_20:
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 183 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:183:5
	bl	te_prof_now
.Ltmp104:
	.loc	3 183 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:183:5
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	subs	r0, r0, r1
	ldrd	r1, r2, [r11, #400]
	adds	r0, r0, r1
	adc	r1, r2, #0
	strd	r0, r1, [r11, #400]
.Ltmp105:
	.loc	3 0 0 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0
	bl	te_prof_now
.Ltmp106:
	ldr	r4, [sp, #20]                   @ 4-byte Reload
	mov	r9, r0
	.loc	3 184 11 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:184:11
	cbz	r4, .LBB0_23
.Ltmp107:
@ %bb.21:
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: sh <- [DW_OP_plus_uconst 56, DW_OP_deref] $sp
	@DEBUG_VALUE: align_line:c <- $r11
	@DEBUG_VALUE: align_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: align_line:g <- $r11
	.loc	3 104 20                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:104:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	ldr.w	r0, [r11, #320]
	.loc	3 104 32 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:104:32 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	cmp	r4, #2
	.loc	3 104 17                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:104:17 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	add.w	r0, r0, r4, lsl #3
	vldr	d0, [r0, #-8]
	.loc	3 104 32                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:104:32 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	blt.w	.LBB0_35
.Ltmp108:
@ %bb.22:
	@DEBUG_VALUE: align_line:g <- $r11
	@DEBUG_VALUE: align_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: align_line:c <- $r11
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 104 55                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:104:55 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vldr	d1, [r0, #-16]
	.loc	3 104 53                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:104:53 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vsub.f64	d1, d0, d1
	b	.LBB0_36
.Ltmp109:
.LBB0_23:
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	@DEBUG_VALUE: qr <- 0.000000e+00
	@DEBUG_VALUE: qi <- 0.000000e+00
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: te_rf_line:k <- 0
	.loc	3 0 53                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:53
	ldr.w	r10, [sp, #8]                   @ 4-byte Reload
.Ltmp110:
	.loc	3 187 9 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:187:9
	cmp.w	r10, #1
	blt	.LBB0_33
.Ltmp111:
@ %bb.24:
	@DEBUG_VALUE: te_rf_line:k <- 0
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: qi <- 0.000000e+00
	@DEBUG_VALUE: qr <- 0.000000e+00
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 0 9 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:9
	ldrd	r8, lr, [r11, #292]
	.loc	3 187 9 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:187:9
	lsrs.w	r1, r10, #2
	and	r12, r10, #3
	mov.w	r2, #0
	beq	.LBB0_29
.Ltmp112:
@ %bb.25:
	@DEBUG_VALUE: te_rf_line:k <- 0
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: qi <- 0.000000e+00
	@DEBUG_VALUE: qr <- 0.000000e+00
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 187 9                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:187:9
	bic	r1, r1, #-536870912
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	str.w	r9, [sp, #48]                   @ 4-byte Spill
.Ltmp113:
	@DEBUG_VALUE: t1 <- [DW_OP_plus_uconst 48] [$sp+0]
	lsls	r5, r0, #5
	sub.w	r9, r2, r1, lsl #2
	add.w	r4, lr, #28
	lsls	r3, r0, #3
	mov	r1, r8
.Ltmp114:
	.loc	3 0 9 is_stmt 0                 @ :0:9
.Ltmp115:
	.p2align	3
.LBB0_26:                               @ =>This Inner Loop Header: Depth=1
	@DEBUG_VALUE: t1 <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: qi <- 0.000000e+00
	@DEBUG_VALUE: qr <- 0.000000e+00
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	@DEBUG_VALUE: te_rf_line:k <- [DW_OP_LLVM_arg 0, DW_OP_consts 28, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_stack_value] $r4, $lr
	.loc	3 188 28 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:188:28
	ldr	r0, [r1]
	.loc	3 188 26 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:188:26
	str	r0, [r4, #-28]
	.loc	3 189 32 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:189:32
	ldr	r0, [r1, #4]
	.loc	3 189 30 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:189:30
	str	r0, [r4, #-24]
.Ltmp116:
	@DEBUG_VALUE: te_rf_line:k <- [DW_OP_constu 1, DW_OP_or, DW_OP_stack_value] $r4
	.loc	3 188 28 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:188:28
	adds	r0, r1, r3
	ldr	r6, [r1, r3]
	.loc	3 188 26 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:188:26
	str	r6, [r4, #-20]
.Ltmp117:
	.loc	3 187 9 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:187:9
	subs	r2, #4
.Ltmp118:
	.loc	3 189 32                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:189:32
	ldr	r6, [r0, #4]
	.loc	3 189 30 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:189:30
	str	r6, [r4, #-16]
.Ltmp119:
	@DEBUG_VALUE: te_rf_line:k <- [DW_OP_constu 2, DW_OP_or, DW_OP_stack_value] $r4
	.loc	3 188 28 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:188:28
	adds	r6, r0, r3
	ldr	r0, [r0, r3]
	.loc	3 188 26 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:188:26
	str	r0, [r4, #-12]
.Ltmp120:
	.loc	3 187 9 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:187:9
	cmp	r9, r2
.Ltmp121:
	.loc	3 189 32                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:189:32
	ldr	r0, [r6, #4]
	.loc	3 189 30 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:189:30
	str	r0, [r4, #-8]
.Ltmp122:
	@DEBUG_VALUE: te_rf_line:k <- [DW_OP_constu 3, DW_OP_or, DW_OP_stack_value] $r4
	.loc	3 188 28 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:188:28
	add.w	r0, r6, r3
	ldr	r6, [r6, r3]
	.loc	3 188 26 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:188:26
	str	r6, [r4, #-4]
.Ltmp123:
	.loc	3 187 9 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:187:9
	add	r1, r5
.Ltmp124:
	.loc	3 189 32                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:189:32
	ldr	r0, [r0, #4]
	.loc	3 189 30 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:189:30
	str	r0, [r4], #32
.Ltmp125:
	@DEBUG_VALUE: te_rf_line:k <- [DW_OP_LLVM_arg 0, DW_OP_consts 28, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r4, $lr
	.loc	3 187 9 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:187:9
	bne	.LBB0_26
.Ltmp126:
@ %bb.27:
	@DEBUG_VALUE: te_rf_line:k <- [DW_OP_LLVM_arg 0, DW_OP_consts 28, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r4, $lr
	@DEBUG_VALUE: t1 <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: qi <- 0.000000e+00
	@DEBUG_VALUE: qr <- 0.000000e+00
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	cmp.w	r12, #0
	ldr.w	r9, [sp, #48]                   @ 4-byte Reload
.Ltmp127:
	@DEBUG_VALUE: t1 <- $r9
	beq	.LBB0_32
.Ltmp128:
@ %bb.28:
	@DEBUG_VALUE: te_rf_line:k <- [DW_OP_LLVM_arg 0, DW_OP_consts 28, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r4, $lr
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: qi <- 0.000000e+00
	@DEBUG_VALUE: qr <- 0.000000e+00
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 0 9 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:9
	rsbs	r2, r2, #0
.Ltmp129:
.LBB0_29:
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: qi <- 0.000000e+00
	@DEBUG_VALUE: qr <- 0.000000e+00
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	@DEBUG_VALUE: te_rf_line:k <- $r2
	.loc	3 188 39                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:188:39
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	.loc	3 188 13                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:188:13
	add.w	r4, lr, r2, lsl #3
.Ltmp130:
	.loc	3 187 9 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:187:9
	cmp.w	r12, #1
.Ltmp131:
	.loc	3 188 39                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:188:39
	mul	r1, r2, r0
	.loc	3 188 28 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:188:28
	add.w	r3, r8, r1, lsl #3
	ldr.w	r1, [r8, r1, lsl #3]
	.loc	3 188 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:188:26
	str.w	r1, [lr, r2, lsl #3]
	.loc	3 189 32 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:189:32
	ldr	r1, [r3, #4]
	.loc	3 189 30 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:189:30
	str	r1, [r4, #4]
.Ltmp132:
	@DEBUG_VALUE: te_rf_line:k <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r2
	.loc	3 187 9 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:187:9
	beq	.LBB0_32
.Ltmp133:
@ %bb.30:
	@DEBUG_VALUE: te_rf_line:k <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r2
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: qi <- 0.000000e+00
	@DEBUG_VALUE: qr <- 0.000000e+00
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	@DEBUG_VALUE: te_rf_line:k <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r2
	.loc	3 0 9 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:9
	movs	r1, #2
.Ltmp134:
	.loc	3 188 39                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:188:39
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	.loc	3 188 35                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:188:35
	add.w	r1, r1, r2, lsl #1
.Ltmp135:
	.loc	3 187 9 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:187:9
	cmp.w	r12, #2
.Ltmp136:
	.loc	3 188 39                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:188:39
	mul	r3, r1, r0
	.loc	3 188 13 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:188:13
	add.w	r5, lr, r1, lsl #2
	.loc	3 188 28                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:188:28
	add.w	r4, r8, r3, lsl #2
	ldr.w	r3, [r8, r3, lsl #2]
	.loc	3 188 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:188:26
	str.w	r3, [lr, r1, lsl #2]
	.loc	3 189 32 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:189:32
	ldr	r1, [r4, #4]
	.loc	3 189 30 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:189:30
	str	r1, [r5, #4]
.Ltmp137:
	@DEBUG_VALUE: te_rf_line:k <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r2
	.loc	3 187 9 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:187:9
	beq	.LBB0_32
.Ltmp138:
@ %bb.31:
	@DEBUG_VALUE: te_rf_line:k <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r2
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: qi <- 0.000000e+00
	@DEBUG_VALUE: qr <- 0.000000e+00
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	@DEBUG_VALUE: te_rf_line:k <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r2
	.loc	3 0 9 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:9
	movs	r1, #4
.Ltmp139:
	.loc	3 188 39 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:188:39
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	.loc	3 188 35 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:188:35
	add.w	r1, r1, r2, lsl #1
	.loc	3 188 39                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:188:39
	mul	r2, r1, r0
.Ltmp140:
	.loc	3 188 13                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:188:13
	add.w	r6, lr, r1, lsl #2
	.loc	3 188 28                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:188:28
	add.w	r3, r8, r2, lsl #2
	ldr.w	r0, [r8, r2, lsl #2]
	.loc	3 188 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:188:26
	str.w	r0, [lr, r1, lsl #2]
	.loc	3 189 32 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:189:32
	ldr	r0, [r3, #4]
	.loc	3 189 30 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:189:30
	str	r0, [r6, #4]
.Ltmp141:
	@DEBUG_VALUE: te_rf_line:k <- [DW_OP_plus_uconst 3, DW_OP_stack_value] undef
.LBB0_32:
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: qi <- 0.000000e+00
	@DEBUG_VALUE: qr <- 0.000000e+00
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	@DEBUG_VALUE: qr <- 0.000000e+00
	@DEBUG_VALUE: qi <- 0.000000e+00
	@DEBUG_VALUE: te_rf_line:k <- 1
	.loc	3 191 9 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:191:9
	cmp.w	r10, #1
	bne.w	.LBB0_61
.Ltmp142:
.LBB0_33:
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: qi <- 0.000000e+00
	@DEBUG_VALUE: qr <- 0.000000e+00
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 0 9 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:9
	vldr	d0, .LCPI0_5
	.loc	3 201 29                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:201:29
	ldr.w	r6, [r11, #296]
	vmov.f64	d1, d0
.Ltmp143:
.LBB0_34:
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 197 35 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:197:35
	bl	atan2
.Ltmp144:
	.loc	3 197 68 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:197:68
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	movs	r1, #0
	vmov	s2, r0
	.loc	3 200 12                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:200:12
	ldr.w	r0, [r11, #320]
	.loc	3 197 59                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:197:59
	vldr	d2, [r11]
	.loc	3 201 54                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:201:54
	lsl.w	r2, r10, #3
	.loc	3 197 68                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:197:68
	vcvt.f64.s32	d1, s2
	vldr	d3, .LCPI0_6
	.loc	3 197 66                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:197:66
	vdiv.f64	d1, d2, d1
	.loc	3 197 49                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:197:49
	vmul.f64	d0, d0, d1
	vldr	d1, .LCPI0_7
	.loc	3 197 81                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:197:81
	vdiv.f64	d0, d0, d1
	.loc	3 197 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:197:26
	vldr	d1, [r11, #8]
	.loc	3 197 33                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:197:33
	vadd.f64	d0, d1, d0
	.loc	3 198 29                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:198:29
	vldr	d1, [r11, #16]
	.loc	3 198 41                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:198:41
	vadd.f64	d2, d0, d0
	.loc	3 199 47                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:199:47
	vmul.f64	d3, d0, d3
	.loc	3 198 34                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:198:34
	vdiv.f64	d2, d1, d2
	.loc	3 199 32                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:199:32
	vdiv.f64	d1, d1, d3
	.loc	3 197 17 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:197:17
	vstr	d0, [r11, #232]
	.loc	3 198 20                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:198:20
	vstr	d2, [r11, #240]
	.loc	3 199 17                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:199:17
	vstr	d1, [r11, #248]
	.loc	3 200 17                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:200:17
	strd	r1, r1, [r0]
	.loc	3 201 19                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:201:19
	ldr.w	r0, [r11, #300]
	.loc	3 201 9 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:201:9
	mov	r1, r6
	bl	memcpy
.Ltmp145:
	.loc	3 202 9 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:202:9
	bl	te_prof_now
.Ltmp146:
	.loc	3 202 9                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:202:9
	sub.w	r0, r0, r9
	ldrd	r1, r2, [r11, #408]
	adds	r0, r0, r1
	adc	r1, r2, #0
	strd	r0, r1, [r11, #408]
.Ltmp147:
	.loc	3 204 13                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:204:13
	bl	te_prof_now
.Ltmp148:
	.loc	3 205 32 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:205:32
	ldr.w	r2, [r11, #296]
	.loc	3 204 13 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:204:13
	mov	r5, r0
.Ltmp149:
	@DEBUG_VALUE: t2 <- $r5
	.loc	3 205 13                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:205:13
	movs	r1, #0
	mov	r0, r11
	mov	r3, r2
	bl	disp_line
.Ltmp150:
	.loc	3 206 13                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:206:13
	bl	te_prof_now
.Ltmp151:
	.loc	3 206 13                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:206:13
	subs	r0, r0, r5
	ldrd	r1, r2, [r11, #416]
	adds	r0, r0, r1
	adc	r1, r2, #0
	strd	r0, r1, [r11, #416]
.Ltmp152:
	.loc	3 208 5 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:208:5
	b	.LBB0_60
.Ltmp153:
.LBB0_35:
	@DEBUG_VALUE: align_line:g <- $r11
	@DEBUG_VALUE: align_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: align_line:c <- $r11
	@DEBUG_VALUE: sh <- [DW_OP_plus_uconst 56, DW_OP_deref] $sp
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:5
	vldr	d1, .LCPI0_5
.Ltmp154:
.LBB0_36:
	@DEBUG_VALUE: align_line:g <- $r11
	@DEBUG_VALUE: align_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: align_line:c <- $r11
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 104 29 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:104:29 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vadd.f64	d10, d0, d1
.Ltmp155:
	@DEBUG_VALUE: align_line:pp <- $d10
	@DEBUG_VALUE: align_line:Pbest <- $d10
	@DEBUG_VALUE: align_line:best <- -1.000000e+00
	@DEBUG_VALUE: align_line:rbr <- 1.000000e+00
	@DEBUG_VALUE: align_line:rbi <- 0.000000e+00
	@DEBUG_VALUE: align_line:have <- 0
	.loc	3 107 18                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:107:18 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	ldr.w	r1, [r11, #164]
.Ltmp156:
	@DEBUG_VALUE: align_line:j <- [DW_OP_LLVM_arg 0, DW_OP_LLVM_arg 1, DW_OP_minus, DW_OP_stack_value] 0, $r1
	.loc	3 107 5 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:107:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	cmp.w	r1, #-1
	ble.w	.LBB0_57
.Ltmp157:
@ %bb.37:
	@DEBUG_VALUE: align_line:j <- [DW_OP_LLVM_arg 0, DW_OP_LLVM_arg 1, DW_OP_minus, DW_OP_stack_value] 0, $r1
	@DEBUG_VALUE: align_line:have <- 0
	@DEBUG_VALUE: align_line:rbi <- 0.000000e+00
	@DEBUG_VALUE: align_line:rbr <- 1.000000e+00
	@DEBUG_VALUE: align_line:best <- -1.000000e+00
	@DEBUG_VALUE: align_line:Pbest <- $d10
	@DEBUG_VALUE: align_line:pp <- $d10
	@DEBUG_VALUE: align_line:g <- $r11
	@DEBUG_VALUE: align_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: align_line:c <- $r11
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:5
	vmov.f64	d9, #1.000000e+00
	str.w	r9, [sp, #48]                   @ 4-byte Spill
.Ltmp158:
	@DEBUG_VALUE: t1 <- [DW_OP_plus_uconst 48] [$sp+0]
	vmov.f64	d12, #-1.000000e+00
	.loc	3 107 14 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:107:14 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	rsb.w	r9, r1, #0
.Ltmp159:
	@DEBUG_VALUE: align_line:j <- $r9
	.loc	3 0 14 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:14
	vmov.f64	d13, d10
	add	r5, sp, #56
	add	r4, sp, #96
	add.w	r8, sp, #104
	vldr	d11, .LCPI0_5
	movs	r0, #0
	str	r0, [sp, #52]                   @ 4-byte Spill
	b	.LBB0_43
.Ltmp160:
	.p2align	2
@ %bb.38:
.LCPI0_4:
	.long	0x00000000                      @ float 0
	.p2align	3
@ %bb.39:
.LCPI0_5:
	.long	0                               @ double 0
	.long	0
	.p2align	3
@ %bb.40:
.LCPI0_6:
	.long	1413754136                      @ double -12.566370614359172
	.long	3223921147
	.p2align	3
@ %bb.41:
.LCPI0_7:
	.long	1413754136                      @ double 6.2831853071795862
	.long	1075388923
	.p2align	3
.LBB0_42:                               @   in Loop: Header=BB0_43 Depth=1
.Ltmp161:
	@DEBUG_VALUE: align_line:rbi <- $d11
	@DEBUG_VALUE: align_line:rbr <- $d9
	@DEBUG_VALUE: align_line:j <- $r9
	@DEBUG_VALUE: t1 <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: align_line:pp <- $d10
	@DEBUG_VALUE: align_line:g <- $r11
	@DEBUG_VALUE: align_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: align_line:c <- $r11
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	@DEBUG_VALUE: align_line:Pbest <- $d13
	@DEBUG_VALUE: align_line:best <- $d12
	@DEBUG_VALUE: align_line:rbr <- $d9
	@DEBUG_VALUE: align_line:rbi <- $d11
	@DEBUG_VALUE: align_line:have <- [DW_OP_plus_uconst 52] [$sp+0]
	.loc	3 107 34 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:107:34 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	ldr.w	r0, [r11, #164]
.Ltmp162:
	.loc	3 107 5 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:107:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	cmp	r9, r0
.Ltmp163:
	.loc	3 107 43 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:107:43 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	add.w	r9, r9, #1
.Ltmp164:
	@DEBUG_VALUE: align_line:j <- $r9
	.loc	3 107 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:107:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	bge	.LBB0_47
.Ltmp165:
.LBB0_43:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_44 Depth 2
	@DEBUG_VALUE: align_line:j <- $r9
	@DEBUG_VALUE: t1 <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: align_line:pp <- $d10
	@DEBUG_VALUE: align_line:g <- $r11
	@DEBUG_VALUE: align_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: align_line:c <- $r11
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	@DEBUG_VALUE: align_line:Pbest <- $d13
	@DEBUG_VALUE: align_line:best <- $d12
	@DEBUG_VALUE: align_line:rbr <- $d9
	@DEBUG_VALUE: align_line:rbi <- $d11
	@DEBUG_VALUE: align_line:have <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: align_line:j <- $r9
	.loc	3 108 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:108:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vmov	s0, r9
	ldr.w	r10, [r11, #168]
	.loc	3 108 41 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:108:41 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vldr	d1, [r11, #240]
	.loc	3 108 24                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:108:24 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vmov.f64	d8, d10
.Ltmp166:
	.loc	3 110 9 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:110:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	cmp.w	r10, #1
.Ltmp167:
	.loc	3 108 26 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:108:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vcvt.f64.s32	d0, s0
	.loc	3 119 31                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:119:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	ldr.w	r6, [r11, #300]
	.loc	3 108 24 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:108:24 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vfma.f64	d8, d0, d1
.Ltmp168:
	@DEBUG_VALUE: Pt <- $d8
	@DEBUG_VALUE: align_line:f <- 0
	.loc	3 110 9                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:110:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	blt	.LBB0_45
.Ltmp169:
	.loc	3 0 9 is_stmt 0                 @ :0:9
.Ltmp170:
	.p2align	3
.LBB0_44:                               @   Parent Loop BB0_43 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	@DEBUG_VALUE: Pt <- $d8
	@DEBUG_VALUE: align_line:have <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: align_line:rbi <- $d11
	@DEBUG_VALUE: align_line:rbr <- $d9
	@DEBUG_VALUE: align_line:best <- $d12
	@DEBUG_VALUE: align_line:Pbest <- $d13
	@DEBUG_VALUE: align_line:j <- $r9
	@DEBUG_VALUE: t1 <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: align_line:pp <- $d10
	@DEBUG_VALUE: align_line:g <- $r11
	@DEBUG_VALUE: align_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: align_line:c <- $r11
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	@DEBUG_VALUE: Pt <- $d8
	@DEBUG_VALUE: align_line:f <- [DW_OP_LLVM_arg 0, DW_OP_LLVM_arg 0, DW_OP_minus, DW_OP_consts 18446744073709551615, DW_OP_div, DW_OP_stack_value] undef
	.loc	3 112 13 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:112:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vmov.f64	d0, d8
	mov	r0, r11
	mov	r1, r5
	bl	shift_prep
.Ltmp171:
	.loc	3 113 13                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:113:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	movs	r3, #0
	mov	r0, r11
	mov	r1, r5
	mov	r2, r6
	strd	r8, r4, [sp]
	bl	shift_eval
.Ltmp172:
	.loc	3 114 21                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:114:21 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	add	r0, sp, #80
	.loc	3 114 26 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:114:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vldr	d0, [sp, #104]
	.loc	3 114 21                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:114:21 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vldmia	r0, {d2, d3, d4}
	.loc	3 114 29                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:114:29 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vnmul.f64	d1, d4, d3
	vfma.f64	d1, d2, d0
.Ltmp173:
	@DEBUG_VALUE: Rr <- $d1
	.loc	3 115 37 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:115:37 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vmul.f64	d0, d0, d3
	.loc	3 115 29 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:115:29 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vfma.f64	d0, d2, d4
.Ltmp174:
	@DEBUG_VALUE: Ri <- $d0
	.loc	3 116 22 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:116:22 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vldr	d14, [r11, #248]
	.loc	3 116 29 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:116:29 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	bl	atan2
.Ltmp175:
	.loc	3 116 16 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:116:16 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vfma.f64	d8, d14, d0
.Ltmp176:
	@DEBUG_VALUE: Pt <- $d8
	@DEBUG_VALUE: align_line:f <- [DW_OP_LLVM_arg 0, DW_OP_LLVM_arg 0, DW_OP_minus, DW_OP_consts 18446744073709551615, DW_OP_div, DW_OP_consts 1, DW_OP_plus, DW_OP_stack_value] undef
	.loc	3 110 23                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:110:23 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	subs.w	r10, r10, #1
.Ltmp177:
	.loc	3 110 9                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:110:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	bne	.LBB0_44
.Ltmp178:
.LBB0_45:                               @   in Loop: Header=BB0_43 Depth=1
	@DEBUG_VALUE: Pt <- $d8
	@DEBUG_VALUE: align_line:have <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: align_line:rbi <- $d11
	@DEBUG_VALUE: align_line:rbr <- $d9
	@DEBUG_VALUE: align_line:best <- $d12
	@DEBUG_VALUE: align_line:Pbest <- $d13
	@DEBUG_VALUE: align_line:j <- $r9
	@DEBUG_VALUE: t1 <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: align_line:pp <- $d10
	@DEBUG_VALUE: align_line:g <- $r11
	@DEBUG_VALUE: align_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: align_line:c <- $r11
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 118 9                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:118:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vmov.f64	d0, d8
	mov	r0, r11
	mov	r1, r5
	bl	shift_prep
.Ltmp179:
	.loc	3 119 41                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:119:41 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	ldr.w	r3, [r11, #308]
	.loc	3 119 9 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:119:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	mov	r0, r11
	mov	r1, r5
	mov	r2, r6
	strd	r8, r4, [sp]
	bl	shift_eval
.Ltmp180:
	.loc	3 120 19 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:120:19 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vldr	d0, [sp, #104]
	.loc	3 120 23 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:120:23 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vldr	d1, [sp, #96]
	.loc	3 120 13                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:120:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	bl	hypot
.Ltmp181:
	@DEBUG_VALUE: v <- $d0
	.loc	3 121 15 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:121:15 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vcmp.f64	d0, d12
	vmrs	APSR_nzcv, fpscr
	ble	.LBB0_42
.Ltmp182:
@ %bb.46:                               @   in Loop: Header=BB0_43 Depth=1
	@DEBUG_VALUE: v <- $d0
	@DEBUG_VALUE: Pt <- $d8
	@DEBUG_VALUE: align_line:have <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: align_line:rbi <- $d11
	@DEBUG_VALUE: align_line:rbr <- $d9
	@DEBUG_VALUE: align_line:best <- $d12
	@DEBUG_VALUE: align_line:Pbest <- $d13
	@DEBUG_VALUE: align_line:j <- $r9
	@DEBUG_VALUE: t1 <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: align_line:pp <- $d10
	@DEBUG_VALUE: align_line:g <- $r11
	@DEBUG_VALUE: align_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: align_line:c <- $r11
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	@DEBUG_VALUE: tmp <- undef
	.loc	3 0 15 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:15
	vmov.f64	d13, d8
.Ltmp183:
	@DEBUG_VALUE: Pt <- $d13
	@DEBUG_VALUE: align_line:Pbest <- $d13
	vmov.f64	d12, d0
.Ltmp184:
	@DEBUG_VALUE: v <- $d12
	@DEBUG_VALUE: align_line:best <- $d12
	.loc	3 122 31 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:122:31 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	ldrd	r0, r1, [r11, #304]
.Ltmp185:
	@DEBUG_VALUE: align_line:Pbest <- $d8
	@DEBUG_VALUE: align_line:best <- $d0
	.loc	3 123 44                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:123:44 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vldr	d9, [sp, #80]
.Ltmp186:
	@DEBUG_VALUE: align_line:rbr <- $d9
	.loc	3 122 41                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:122:41 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	strd	r1, r0, [r11, #304]
	.loc	3 123 57                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:123:57 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vldr	d11, [sp, #88]
.Ltmp187:
	@DEBUG_VALUE: align_line:rbi <- $d11
	.loc	3 0 57 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:57
	movs	r0, #1
.Ltmp188:
	@DEBUG_VALUE: align_line:have <- 1
	str	r0, [sp, #52]                   @ 4-byte Spill
	b	.LBB0_42
.Ltmp189:
.LBB0_47:
	@DEBUG_VALUE: align_line:have <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: align_line:rbi <- $d11
	@DEBUG_VALUE: align_line:rbr <- $d9
	@DEBUG_VALUE: align_line:best <- $d12
	@DEBUG_VALUE: align_line:Pbest <- $d13
	@DEBUG_VALUE: align_line:j <- $r9
	@DEBUG_VALUE: t1 <- [DW_OP_plus_uconst 48] [$sp+0]
	@DEBUG_VALUE: align_line:pp <- $d10
	@DEBUG_VALUE: align_line:g <- $r11
	@DEBUG_VALUE: align_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: align_line:c <- $r11
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 126 8                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:126:8 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	ldr.w	r0, [r11, #320]
	ldr	r4, [sp, #20]                   @ 4-byte Reload
.Ltmp190:
	.loc	3 127 9 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:127:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	ldr	r1, [sp, #52]                   @ 4-byte Reload
	ldr.w	r9, [sp, #48]                   @ 4-byte Reload
.Ltmp191:
	@DEBUG_VALUE: t1 <- $r9
	.loc	3 126 5 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:126:5 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	add.w	r0, r0, r4, lsl #3
.Ltmp192:
	.loc	3 127 9 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:127:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	cmp	r1, #0
.Ltmp193:
	.loc	3 126 13                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:126:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vstr	d13, [r0]
.Ltmp194:
	.loc	3 127 9                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:127:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	beq.w	.LBB0_58
.Ltmp195:
@ %bb.48:
	@DEBUG_VALUE: align_line:have <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: align_line:rbi <- $d11
	@DEBUG_VALUE: align_line:rbr <- $d9
	@DEBUG_VALUE: align_line:best <- $d12
	@DEBUG_VALUE: align_line:Pbest <- $d13
	@DEBUG_VALUE: align_line:pp <- $d10
	@DEBUG_VALUE: align_line:g <- $r11
	@DEBUG_VALUE: align_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: align_line:c <- $r11
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	@DEBUG_VALUE: cr <- undef
	@DEBUG_VALUE: ci <- undef
	@DEBUG_VALUE: align_line:k <- 0
	.loc	3 0 9 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:9
	ldr.w	r0, [r11, #200]
.Ltmp196:
	@DEBUG_VALUE: X <- undef
	.loc	3 131 9 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:131:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	cmp	r0, #1
	blt.w	.LBB0_59
.Ltmp197:
@ %bb.49:
	@DEBUG_VALUE: align_line:k <- 0
	@DEBUG_VALUE: align_line:have <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: align_line:rbi <- $d11
	@DEBUG_VALUE: align_line:rbr <- $d9
	@DEBUG_VALUE: align_line:best <- $d12
	@DEBUG_VALUE: align_line:Pbest <- $d13
	@DEBUG_VALUE: align_line:pp <- $d10
	@DEBUG_VALUE: align_line:g <- $r11
	@DEBUG_VALUE: align_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: align_line:c <- $r11
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 0 9 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:9
	vcvt.f32.f64	s0, d11
.Ltmp198:
	@DEBUG_VALUE: ci <- $s0
	ldr.w	r1, [r11, #304]
.Ltmp199:
	@DEBUG_VALUE: X <- $r1
	.loc	3 131 9 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:131:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	lsrs	r3, r0, #2
	and	r0, r0, #3
	vcvt.f32.f64	s2, d9
.Ltmp200:
	@DEBUG_VALUE: cr <- $s2
	.loc	3 0 9 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:9
	mov.w	r2, #0
	vneg.f32	s4, s0
	.loc	3 131 9                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:131:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	beq	.LBB0_54
.Ltmp201:
@ %bb.50:
	@DEBUG_VALUE: cr <- $s2
	@DEBUG_VALUE: X <- $r1
	@DEBUG_VALUE: ci <- $s0
	@DEBUG_VALUE: align_line:k <- 0
	@DEBUG_VALUE: align_line:have <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: align_line:rbi <- $d11
	@DEBUG_VALUE: align_line:rbr <- $d9
	@DEBUG_VALUE: align_line:best <- $d12
	@DEBUG_VALUE: align_line:Pbest <- $d13
	@DEBUG_VALUE: align_line:pp <- $d10
	@DEBUG_VALUE: align_line:g <- $r11
	@DEBUG_VALUE: align_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: align_line:c <- $r11
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 131 9 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:131:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	bic	r6, r3, #-536870912
	add.w	r3, r1, #28
	sub.w	r6, r2, r6, lsl #2
.Ltmp202:
	.loc	3 0 9 is_stmt 0                 @ :0:9
.Ltmp203:
	.p2align	3
.LBB0_51:                               @ =>This Inner Loop Header: Depth=1
	@DEBUG_VALUE: cr <- $s2
	@DEBUG_VALUE: X <- $r1
	@DEBUG_VALUE: ci <- $s0
	@DEBUG_VALUE: align_line:have <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: align_line:rbi <- $d11
	@DEBUG_VALUE: align_line:rbr <- $d9
	@DEBUG_VALUE: align_line:best <- $d12
	@DEBUG_VALUE: align_line:Pbest <- $d13
	@DEBUG_VALUE: align_line:pp <- $d10
	@DEBUG_VALUE: align_line:g <- $r11
	@DEBUG_VALUE: align_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: align_line:c <- $r11
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	@DEBUG_VALUE: align_line:k <- [DW_OP_LLVM_arg 0, DW_OP_consts 28, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_stack_value] $r3, $r1
	.loc	3 132 41 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:132:41 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vldr	s6, [r3, #-24]
.Ltmp204:
	@DEBUG_VALUE: xi <- $s6
	.loc	3 132 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:132:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vldr	s8, [r3, #-28]
.Ltmp205:
	@DEBUG_VALUE: xr <- $s8
	.loc	3 133 32 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:133:32 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vmul.f32	s10, s6, s4
	.loc	3 132 26 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:132:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vldr	s12, [r3, #-20]
.Ltmp206:
	@DEBUG_VALUE: xr <- $s12
	.loc	3 134 41 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:134:41 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vmul.f32	s6, s6, s2
.Ltmp207:
	.loc	3 132 26 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:132:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vldr	s1, [r3, #-12]
.Ltmp208:
	@DEBUG_VALUE: xr <- $s1
	.loc	3 133 32 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:133:32 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vfma.f32	s10, s8, s2
.Ltmp209:
	.loc	3 131 9 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:131:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	subs	r2, #4
.Ltmp210:
	.loc	3 134 36 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:134:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vfma.f32	s6, s8, s0
	.loc	3 132 41 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:132:41 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vldr	s8, [r3, #-16]
.Ltmp211:
	@DEBUG_VALUE: xi <- $s8
	.loc	3 133 32 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:133:32 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vmul.f32	s14, s8, s4
.Ltmp212:
	.loc	3 131 9 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:131:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	cmp	r6, r2
.Ltmp213:
	.loc	3 134 41 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:134:41 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vmul.f32	s8, s8, s2
.Ltmp214:
	.loc	3 133 22 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:133:22 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vstr	s10, [r3, #-28]
	.loc	3 134 36 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:134:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vfma.f32	s8, s12, s0
	.loc	3 134 26 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:134:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vstr	s6, [r3, #-24]
.Ltmp215:
	@DEBUG_VALUE: align_line:k <- [DW_OP_constu 1, DW_OP_or, DW_OP_stack_value] $r3
	.loc	3 133 32 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:133:32 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vfma.f32	s14, s12, s2
	.loc	3 132 41 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:132:41 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vldr	s12, [r3, #-8]
.Ltmp216:
	@DEBUG_VALUE: align_line:k <- [DW_OP_constu 2, DW_OP_or, DW_OP_stack_value] $r3
	@DEBUG_VALUE: xi <- $s12
	.loc	3 133 32 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:133:32 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vmul.f32	s3, s12, s4
	.loc	3 132 41 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:132:41 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vldr	s10, [r3]
.Ltmp217:
	@DEBUG_VALUE: align_line:k <- [DW_OP_constu 3, DW_OP_or, DW_OP_stack_value] $r3
	@DEBUG_VALUE: xi <- $s10
	.loc	3 134 41 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:134:41 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vmul.f32	s6, s12, s2
	.loc	3 132 26 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:132:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vldr	s12, [r3, #-4]
.Ltmp218:
	@DEBUG_VALUE: xr <- $s12
	.loc	3 133 32 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:133:32 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vfma.f32	s3, s1, s2
	.loc	3 134 26 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:134:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vstr	s8, [r3, #-16]
	.loc	3 134 36 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:134:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vfma.f32	s6, s1, s0
	.loc	3 133 22 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:133:22 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vstr	s14, [r3, #-20]
	.loc	3 133 32 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:133:32 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vmul.f32	s1, s10, s4
	.loc	3 134 41                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:134:41 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vmul.f32	s8, s10, s2
	.loc	3 133 22 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:133:22 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vstr	s3, [r3, #-12]
	.loc	3 133 32 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:133:32 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vfma.f32	s1, s12, s2
	.loc	3 134 26 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:134:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vstr	s6, [r3, #-8]
	.loc	3 134 36 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:134:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vfma.f32	s8, s12, s0
	.loc	3 133 22 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:133:22 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vstr	s1, [r3, #-4]
	.loc	3 134 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:134:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vstr	s8, [r3]
.Ltmp219:
	@DEBUG_VALUE: align_line:k <- [DW_OP_LLVM_arg 0, DW_OP_consts 28, DW_OP_LLVM_arg 1, DW_OP_plus, DW_OP_minus, DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 4, DW_OP_plus, DW_OP_stack_value] $r3, $r1
	.loc	3 131 9                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:131:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	add.w	r3, r3, #32
.Ltmp220:
	bne	.LBB0_51
.Ltmp221:
@ %bb.52:
	@DEBUG_VALUE: cr <- $s2
	@DEBUG_VALUE: X <- $r1
	@DEBUG_VALUE: ci <- $s0
	@DEBUG_VALUE: align_line:have <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: align_line:rbi <- $d11
	@DEBUG_VALUE: align_line:rbr <- $d9
	@DEBUG_VALUE: align_line:best <- $d12
	@DEBUG_VALUE: align_line:Pbest <- $d13
	@DEBUG_VALUE: align_line:pp <- $d10
	@DEBUG_VALUE: align_line:g <- $r11
	@DEBUG_VALUE: align_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: align_line:c <- $r11
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	cmp	r0, #0
	beq	.LBB0_59
.Ltmp222:
@ %bb.53:
	@DEBUG_VALUE: cr <- $s2
	@DEBUG_VALUE: X <- $r1
	@DEBUG_VALUE: ci <- $s0
	@DEBUG_VALUE: align_line:have <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: align_line:rbi <- $d11
	@DEBUG_VALUE: align_line:rbr <- $d9
	@DEBUG_VALUE: align_line:best <- $d12
	@DEBUG_VALUE: align_line:Pbest <- $d13
	@DEBUG_VALUE: align_line:pp <- $d10
	@DEBUG_VALUE: align_line:g <- $r11
	@DEBUG_VALUE: align_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: align_line:c <- $r11
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 0 9 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:9
	rsbs	r2, r2, #0
.Ltmp223:
.LBB0_54:
	@DEBUG_VALUE: cr <- $s2
	@DEBUG_VALUE: X <- $r1
	@DEBUG_VALUE: ci <- $s0
	@DEBUG_VALUE: align_line:have <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: align_line:rbi <- $d11
	@DEBUG_VALUE: align_line:rbr <- $d9
	@DEBUG_VALUE: align_line:best <- $d12
	@DEBUG_VALUE: align_line:Pbest <- $d13
	@DEBUG_VALUE: align_line:pp <- $d10
	@DEBUG_VALUE: align_line:g <- $r11
	@DEBUG_VALUE: align_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: align_line:c <- $r11
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	@DEBUG_VALUE: align_line:k <- $r2
	.loc	3 132 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:132:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	add.w	r1, r1, r2, lsl #3
.Ltmp224:
	@DEBUG_VALUE: xi <- undef
	@DEBUG_VALUE: xr <- undef
	.loc	3 131 9 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:131:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	cmp	r0, #1
.Ltmp225:
	.loc	3 132 41                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:132:41 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vldr	s6, [r1, #4]
.Ltmp226:
	@DEBUG_VALUE: xi <- $s6
	.loc	3 132 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:132:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vldr	s8, [r1]
.Ltmp227:
	@DEBUG_VALUE: xr <- $s8
	.loc	3 133 32 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:133:32 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vmul.f32	s10, s6, s4
	.loc	3 134 41                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:134:41 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vmul.f32	s6, s6, s2
.Ltmp228:
	.loc	3 133 32                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:133:32 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vfma.f32	s10, s8, s2
	.loc	3 134 36                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:134:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vfma.f32	s6, s8, s0
.Ltmp229:
	@DEBUG_VALUE: align_line:k <- [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
	.loc	3 133 22 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:133:22 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vstr	s10, [r1]
	.loc	3 134 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:134:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vstr	s6, [r1, #4]
.Ltmp230:
	.loc	3 131 9                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:131:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	beq	.LBB0_59
.Ltmp231:
@ %bb.55:
	@DEBUG_VALUE: xr <- $s8
	@DEBUG_VALUE: cr <- $s2
	@DEBUG_VALUE: ci <- $s0
	@DEBUG_VALUE: align_line:have <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: align_line:rbi <- $d11
	@DEBUG_VALUE: align_line:rbr <- $d9
	@DEBUG_VALUE: align_line:best <- $d12
	@DEBUG_VALUE: align_line:Pbest <- $d13
	@DEBUG_VALUE: align_line:pp <- $d10
	@DEBUG_VALUE: align_line:g <- $r11
	@DEBUG_VALUE: align_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: align_line:c <- $r11
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	@DEBUG_VALUE: align_line:k <- [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
	@DEBUG_VALUE: xi <- undef
	@DEBUG_VALUE: xr <- undef
	.loc	3 132 41                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:132:41 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vldr	s6, [r1, #12]
.Ltmp232:
	@DEBUG_VALUE: xi <- $s6
	.loc	3 132 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:132:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vldr	s8, [r1, #8]
.Ltmp233:
	@DEBUG_VALUE: xr <- $s8
	.loc	3 133 32 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:133:32 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vmul.f32	s10, s6, s4
.Ltmp234:
	.loc	3 131 9 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:131:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	cmp	r0, #2
.Ltmp235:
	.loc	3 134 41 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:134:41 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vmul.f32	s6, s6, s2
.Ltmp236:
	.loc	3 133 32                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:133:32 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vfma.f32	s10, s8, s2
	.loc	3 134 36                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:134:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vfma.f32	s6, s8, s0
.Ltmp237:
	@DEBUG_VALUE: align_line:k <- [DW_OP_plus_uconst 2, DW_OP_stack_value] undef
	.loc	3 133 22 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:133:22 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vstr	s10, [r1, #8]
	.loc	3 134 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:134:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vstr	s6, [r1, #12]
.Ltmp238:
	.loc	3 131 9                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:131:9 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	beq	.LBB0_59
.Ltmp239:
@ %bb.56:
	@DEBUG_VALUE: xr <- $s8
	@DEBUG_VALUE: cr <- $s2
	@DEBUG_VALUE: ci <- $s0
	@DEBUG_VALUE: align_line:have <- [DW_OP_plus_uconst 52] [$sp+0]
	@DEBUG_VALUE: align_line:rbi <- $d11
	@DEBUG_VALUE: align_line:rbr <- $d9
	@DEBUG_VALUE: align_line:best <- $d12
	@DEBUG_VALUE: align_line:Pbest <- $d13
	@DEBUG_VALUE: align_line:pp <- $d10
	@DEBUG_VALUE: align_line:g <- $r11
	@DEBUG_VALUE: align_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: align_line:c <- $r11
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	@DEBUG_VALUE: align_line:k <- [DW_OP_plus_uconst 2, DW_OP_stack_value] undef
	@DEBUG_VALUE: xi <- undef
	@DEBUG_VALUE: xr <- undef
	.loc	3 132 41                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:132:41 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vldr	s6, [r1, #20]
.Ltmp240:
	@DEBUG_VALUE: xi <- $s6
	.loc	3 132 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:132:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vldr	s8, [r1, #16]
.Ltmp241:
	@DEBUG_VALUE: xr <- $s8
	.loc	3 133 32 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:133:32 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vmul.f32	s4, s6, s4
	vfma.f32	s4, s8, s2
	.loc	3 134 41                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:134:41 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vmul.f32	s2, s6, s2
.Ltmp242:
	.loc	3 134 36                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:134:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vfma.f32	s2, s8, s0
.Ltmp243:
	@DEBUG_VALUE: align_line:k <- [DW_OP_plus_uconst 3, DW_OP_stack_value] undef
	.loc	3 133 22 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:133:22 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vstr	s4, [r1, #16]
	.loc	3 134 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:134:26 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vstr	s2, [r1, #20]
	b	.LBB0_59
.Ltmp244:
.LBB0_57:
	@DEBUG_VALUE: align_line:j <- [DW_OP_LLVM_arg 0, DW_OP_LLVM_arg 1, DW_OP_minus, DW_OP_stack_value] 0, $r1
	@DEBUG_VALUE: align_line:have <- 0
	@DEBUG_VALUE: align_line:rbi <- 0.000000e+00
	@DEBUG_VALUE: align_line:rbr <- 1.000000e+00
	@DEBUG_VALUE: align_line:best <- -1.000000e+00
	@DEBUG_VALUE: align_line:Pbest <- $d10
	@DEBUG_VALUE: align_line:pp <- $d10
	@DEBUG_VALUE: align_line:g <- $r11
	@DEBUG_VALUE: align_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: align_line:c <- $r11
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 126 13                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:126:13 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	vstr	d10, [r0]
.Ltmp245:
.LBB0_58:
	@DEBUG_VALUE: align_line:pp <- $d10
	@DEBUG_VALUE: align_line:g <- $r11
	@DEBUG_VALUE: align_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: align_line:c <- $r11
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 127 69                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:127:69 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	ldr.w	r1, [r11, #200]
	.loc	3 127 28 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:127:28 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	ldr.w	r0, [r11, #304]
	.loc	3 127 56                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:127:56 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	lsls	r2, r1, #3
	.loc	3 127 18                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:127:18 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:211:9 ]
	movs	r1, #0
	bl	memset
.Ltmp246:
.LBB0_59:
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 212 9 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:212:9
	bl	te_prof_now
.Ltmp247:
	.loc	3 212 9                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:212:9
	sub.w	r0, r0, r9
	ldrd	r1, r2, [r11, #408]
	adds	r0, r0, r1
	adc	r1, r2, #0
	strd	r0, r1, [r11, #408]
.Ltmp248:
	.loc	3 214 13                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:214:13
	bl	te_prof_now
.Ltmp249:
	.loc	3 214 13                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:214:13
	mov	r5, r0
.Ltmp250:
	@DEBUG_VALUE: t2 <- $r5
	.loc	3 215 13                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:215:13
	mov	r0, r11
	.loc	3 215 39 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:215:39
	ldrd	r3, r2, [r11, #300]
	.loc	3 215 13                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:215:13
	mov	r1, r4
	bl	disp_line
.Ltmp251:
	.loc	3 216 13 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:216:13
	bl	te_prof_now
.Ltmp252:
	subs	r0, r0, r5
.Ltmp253:
	@DEBUG_VALUE: tmp <- undef
	ldrd	r3, r6, [r11, #416]
	adds	r0, r0, r3
.Ltmp254:
	.loc	3 218 18                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:218:18
	ldrd	r1, r2, [r11, #300]
.Ltmp255:
	.loc	3 216 13                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:216:13
	adc	r3, r6, #0
	strd	r0, r3, [r11, #416]
.Ltmp256:
	.loc	3 218 34                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:218:34
	strd	r2, r1, [r11, #300]
.Ltmp257:
.LBB0_60:
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 220 1 epilogue_begin          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:220:1
	add	sp, #112
.Ltmp258:
	vpop	{d8, d9, d10, d11, d12, d13, d14}
	add	sp, #4
	pop.w	{r8, r9, r10, r11}
.Ltmp259:
	@DEBUG_VALUE: te_rf_line:c <- [DW_OP_LLVM_entry_value 1] $r0
	pop	{r4, r5, r6, r7, pc}
.Ltmp260:
.LBB0_61:
	@DEBUG_VALUE: te_rf_line:k <- 1
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: qi <- 0.000000e+00
	@DEBUG_VALUE: qr <- 0.000000e+00
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 191 9 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:191:9
	sub.w	r0, r10, #2
	sub.w	r1, r10, #1
	vldr	d1, .LCPI0_1
	cmp	r0, #3
	ldr.w	r6, [r11, #296]
	and	r0, r1, #3
	bhs	.LBB0_63
.Ltmp261:
@ %bb.62:
	@DEBUG_VALUE: te_rf_line:k <- 1
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: qi <- 0.000000e+00
	@DEBUG_VALUE: qr <- 0.000000e+00
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 0 9                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:9
	movs	r1, #1
	vmov.f64	d0, d1
	.loc	3 191 9                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:191:9
	b	.LBB0_67
.Ltmp262:
.LBB0_63:
	@DEBUG_VALUE: te_rf_line:k <- 1
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: qi <- 0.000000e+00
	@DEBUG_VALUE: qr <- 0.000000e+00
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 0 9                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:9
	vmov.f64	d0, d1
	.loc	3 191 9 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:191:9
	bic	r1, r1, #3
	movs	r2, #0
	movs	r3, #0
.Ltmp263:
	.loc	3 0 9 is_stmt 0                 @ :0:9
.Ltmp264:
	.p2align	3
.LBB0_64:                               @ =>This Inner Loop Header: Depth=1
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	@DEBUG_VALUE: qr <- $d1
	@DEBUG_VALUE: qi <- $d0
	@DEBUG_VALUE: te_rf_line:k <- [DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 1, DW_OP_plus, DW_OP_stack_value] $r2
	.loc	3 192 33                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:192:33
	adds	r5, r6, r2
.Ltmp265:
	.loc	3 191 9 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:191:9
	adds	r3, #4
	cmp	r1, r3
	add.w	r2, r2, #32
.Ltmp266:
	.loc	3 192 60 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:192:60
	vldr	s4, [r5, #12]
	.loc	3 193 64                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:193:64
	vldr	s6, [r5, #4]
	.loc	3 192 33                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:192:33
	vldr	s8, [r5, #8]
	.loc	3 193 33                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:193:33
	vldr	s10, [r5]
	.loc	3 192 52 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:192:52
	vcvt.f64.f32	d2, s4
.Ltmp267:
	@DEBUG_VALUE: xi <- $d2
	.loc	3 193 56                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:193:56
	vcvt.f64.f32	d3, s6
.Ltmp268:
	@DEBUG_VALUE: yi <- $d3
	.loc	3 192 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:192:25
	vcvt.f64.f32	d4, s8
.Ltmp269:
	@DEBUG_VALUE: xr <- $d4
	.loc	3 193 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:193:25
	vcvt.f64.f32	d5, s10
.Ltmp270:
	@DEBUG_VALUE: yr <- $d5
	.loc	3 194 32 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:194:32
	vmul.f64	d6, d2, d3
	.loc	3 195 27                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:195:27
	vnmul.f64	d3, d3, d4
.Ltmp271:
	vfma.f64	d3, d2, d5
	.loc	3 194 27                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:194:27
	vfma.f64	d6, d4, d5
	.loc	3 192 33                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:192:33
	vldr	s10, [r5, #16]
.Ltmp272:
	.loc	3 195 16 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:195:16
	vadd.f64	d0, d0, d3
.Ltmp273:
	@DEBUG_VALUE: qi <- $d0
	@DEBUG_VALUE: te_rf_line:k <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r2
	.loc	3 192 60 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:192:60
	vldr	s6, [r5, #20]
	.loc	3 192 25 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:192:25
	vcvt.f64.f32	d5, s10
.Ltmp274:
	@DEBUG_VALUE: xr <- $d5
	.loc	3 192 52                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:192:52
	vcvt.f64.f32	d3, s6
.Ltmp275:
	@DEBUG_VALUE: xi <- $d3
	@DEBUG_VALUE: yi <- $d2
	@DEBUG_VALUE: yr <- $d4
	.loc	3 194 16                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:194:16
	vadd.f64	d1, d1, d6
.Ltmp276:
	@DEBUG_VALUE: qr <- $d1
	.loc	3 194 32 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:194:32
	vmul.f64	d6, d3, d2
	.loc	3 195 27                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:195:27
	vnmul.f64	d2, d2, d5
.Ltmp277:
	vfma.f64	d2, d3, d4
	.loc	3 194 27                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:194:27
	vfma.f64	d6, d5, d4
	.loc	3 192 33                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:192:33
	vldr	s8, [r5, #24]
.Ltmp278:
	.loc	3 195 16 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:195:16
	vadd.f64	d0, d0, d2
.Ltmp279:
	@DEBUG_VALUE: qi <- $d0
	@DEBUG_VALUE: te_rf_line:k <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r2
	.loc	3 192 60 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:192:60
	vldr	s4, [r5, #28]
	.loc	3 192 25 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:192:25
	vcvt.f64.f32	d4, s8
.Ltmp280:
	@DEBUG_VALUE: xr <- $d4
	.loc	3 192 52                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:192:52
	vcvt.f64.f32	d2, s4
.Ltmp281:
	@DEBUG_VALUE: xi <- $d2
	@DEBUG_VALUE: yi <- $d3
	@DEBUG_VALUE: yr <- $d5
	.loc	3 194 16                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:194:16
	vadd.f64	d1, d1, d6
.Ltmp282:
	@DEBUG_VALUE: qr <- $d1
	.loc	3 194 32 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:194:32
	vmul.f64	d6, d2, d3
	.loc	3 195 27                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:195:27
	vnmul.f64	d3, d3, d4
.Ltmp283:
	vfma.f64	d3, d2, d5
	.loc	3 194 27                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:194:27
	vfma.f64	d6, d4, d5
	.loc	3 192 33                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:192:33
	vldr	s10, [r5, #32]
.Ltmp284:
	.loc	3 195 16 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:195:16
	vadd.f64	d0, d0, d3
.Ltmp285:
	@DEBUG_VALUE: qi <- $d0
	@DEBUG_VALUE: te_rf_line:k <- [DW_OP_plus_uconst 3, DW_OP_stack_value] $r2
	.loc	3 192 60 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:192:60
	vldr	s6, [r5, #36]
	.loc	3 192 25 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:192:25
	vcvt.f64.f32	d5, s10
.Ltmp286:
	@DEBUG_VALUE: xr <- $d5
	.loc	3 192 52                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:192:52
	vcvt.f64.f32	d3, s6
.Ltmp287:
	@DEBUG_VALUE: xi <- $d3
	@DEBUG_VALUE: yi <- $d2
	@DEBUG_VALUE: yr <- $d4
	.loc	3 194 16                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:194:16
	vadd.f64	d1, d1, d6
.Ltmp288:
	@DEBUG_VALUE: qr <- $d1
	.loc	3 194 32 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:194:32
	vmul.f64	d6, d3, d2
	.loc	3 194 27                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:194:27
	vfma.f64	d6, d5, d4
	.loc	3 195 27                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:195:27
	vnmul.f64	d2, d2, d5
.Ltmp289:
	vfma.f64	d2, d3, d4
	.loc	3 194 16 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:194:16
	vadd.f64	d1, d1, d6
.Ltmp290:
	@DEBUG_VALUE: qr <- $d1
	.loc	3 195 16                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:195:16
	vadd.f64	d0, d0, d2
.Ltmp291:
	@DEBUG_VALUE: qi <- $d0
	@DEBUG_VALUE: te_rf_line:k <- [DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 5, DW_OP_plus, DW_OP_stack_value] $r2
	.loc	3 191 9                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:191:9
	bne	.LBB0_64
.Ltmp292:
@ %bb.65:
	@DEBUG_VALUE: te_rf_line:k <- [DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 5, DW_OP_plus, DW_OP_stack_value] $r2
	@DEBUG_VALUE: qi <- $d0
	@DEBUG_VALUE: qr <- $d1
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	cmp	r0, #0
	beq.w	.LBB0_34
.Ltmp293:
@ %bb.66:
	@DEBUG_VALUE: te_rf_line:k <- [DW_OP_consts 32, DW_OP_div, DW_OP_consts 4, DW_OP_mul, DW_OP_consts 5, DW_OP_plus, DW_OP_stack_value] $r2
	@DEBUG_VALUE: qi <- $d0
	@DEBUG_VALUE: qr <- $d1
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	.loc	3 0 9 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:9
	adds	r1, r3, #1
.Ltmp294:
.LBB0_67:
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	@DEBUG_VALUE: qr <- $d1
	@DEBUG_VALUE: qi <- $d0
	@DEBUG_VALUE: te_rf_line:k <- $r1
	.loc	3 192 33                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:192:33
	add.w	r1, r6, r1, lsl #3
.Ltmp295:
	.loc	3 191 9 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:191:9
	cmp	r0, #1
.Ltmp296:
	.loc	3 192 60 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:192:60
	vldr	s4, [r1, #4]
	.loc	3 192 33                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:192:33
	vldr	s8, [r1]
	.loc	3 193 64                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:193:64
	vldr	s6, [r1, #-4]
	.loc	3 193 33                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:193:33
	vldr	s10, [r1, #-8]
	.loc	3 192 52 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:192:52
	vcvt.f64.f32	d2, s4
.Ltmp297:
	@DEBUG_VALUE: xi <- $d2
	.loc	3 193 56                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:193:56
	vcvt.f64.f32	d3, s6
.Ltmp298:
	@DEBUG_VALUE: yi <- $d3
	.loc	3 192 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:192:25
	vcvt.f64.f32	d4, s8
.Ltmp299:
	@DEBUG_VALUE: xr <- $d4
	.loc	3 193 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:193:25
	vcvt.f64.f32	d5, s10
.Ltmp300:
	@DEBUG_VALUE: yr <- $d5
	.loc	3 194 32 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:194:32
	vmul.f64	d6, d2, d3
	.loc	3 194 27                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:194:27
	vfma.f64	d6, d4, d5
	.loc	3 195 27                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:195:27
	vnmul.f64	d3, d3, d4
.Ltmp301:
	vfma.f64	d3, d2, d5
	.loc	3 194 16 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:194:16
	vadd.f64	d1, d1, d6
.Ltmp302:
	@DEBUG_VALUE: qr <- $d1
	.loc	3 195 16                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:195:16
	vadd.f64	d0, d0, d3
.Ltmp303:
	@DEBUG_VALUE: qi <- $d0
	@DEBUG_VALUE: te_rf_line:k <- [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
	.loc	3 191 9                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:191:9
	beq.w	.LBB0_34
.Ltmp304:
@ %bb.68:
	@DEBUG_VALUE: yr <- $d5
	@DEBUG_VALUE: xr <- $d4
	@DEBUG_VALUE: xi <- $d2
	@DEBUG_VALUE: qi <- $d0
	@DEBUG_VALUE: qr <- $d1
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	@DEBUG_VALUE: qr <- $d1
	@DEBUG_VALUE: qi <- $d0
	@DEBUG_VALUE: te_rf_line:k <- [DW_OP_plus_uconst 1, DW_OP_stack_value] undef
	.loc	3 192 60 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:192:60
	vldr	s4, [r1, #12]
.Ltmp305:
	.loc	3 192 33                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:192:33
	vldr	s8, [r1, #8]
.Ltmp306:
	.loc	3 193 64                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:193:64
	vldr	s6, [r1, #4]
	.loc	3 193 33                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:193:33
	vldr	s10, [r1]
.Ltmp307:
	.loc	3 192 52 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:192:52
	vcvt.f64.f32	d2, s4
.Ltmp308:
	@DEBUG_VALUE: xi <- $d2
	.loc	3 191 9                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:191:9
	cmp	r0, #2
.Ltmp309:
	.loc	3 193 56                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:193:56
	vcvt.f64.f32	d3, s6
.Ltmp310:
	@DEBUG_VALUE: yi <- $d3
	.loc	3 192 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:192:25
	vcvt.f64.f32	d4, s8
.Ltmp311:
	@DEBUG_VALUE: xr <- $d4
	.loc	3 193 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:193:25
	vcvt.f64.f32	d5, s10
.Ltmp312:
	@DEBUG_VALUE: yr <- $d5
	.loc	3 194 32 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:194:32
	vmul.f64	d6, d2, d3
	.loc	3 194 27                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:194:27
	vfma.f64	d6, d4, d5
	.loc	3 195 27                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:195:27
	vnmul.f64	d3, d3, d4
.Ltmp313:
	vfma.f64	d3, d2, d5
	.loc	3 194 16 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:194:16
	vadd.f64	d1, d1, d6
.Ltmp314:
	@DEBUG_VALUE: qr <- $d1
	.loc	3 195 16                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:195:16
	vadd.f64	d0, d0, d3
.Ltmp315:
	@DEBUG_VALUE: qi <- $d0
	@DEBUG_VALUE: te_rf_line:k <- [DW_OP_plus_uconst 2, DW_OP_stack_value] undef
	.loc	3 191 9                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:191:9
	beq.w	.LBB0_34
.Ltmp316:
@ %bb.69:
	@DEBUG_VALUE: yr <- $d5
	@DEBUG_VALUE: xr <- $d4
	@DEBUG_VALUE: xi <- $d2
	@DEBUG_VALUE: qi <- $d0
	@DEBUG_VALUE: qr <- $d1
	@DEBUG_VALUE: t1 <- $r9
	@DEBUG_VALUE: te_rf_line:t0 <- [DW_OP_plus_uconst 16] [$sp+0]
	@DEBUG_VALUE: te_rf_line:n <- [DW_OP_plus_uconst 20] [$sp+0]
	@DEBUG_VALUE: te_rf_line:nd <- [DW_OP_plus_uconst 8] [$sp+0]
	@DEBUG_VALUE: te_rf_line:dec <- [DW_OP_plus_uconst 12] [$sp+0]
	@DEBUG_VALUE: te_rf_line:c <- $r11
	@DEBUG_VALUE: qr <- $d1
	@DEBUG_VALUE: qi <- $d0
	@DEBUG_VALUE: te_rf_line:k <- [DW_OP_plus_uconst 2, DW_OP_stack_value] undef
	.loc	3 192 60 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:192:60
	vldr	s4, [r1, #20]
.Ltmp317:
	.loc	3 192 33                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:192:33
	vldr	s8, [r1, #16]
.Ltmp318:
	.loc	3 193 64                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:193:64
	vldr	s6, [r1, #12]
	.loc	3 193 33                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:193:33
	vldr	s10, [r1, #8]
.Ltmp319:
	.loc	3 192 52 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:192:52
	vcvt.f64.f32	d2, s4
.Ltmp320:
	@DEBUG_VALUE: xi <- $d2
	.loc	3 193 56                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:193:56
	vcvt.f64.f32	d3, s6
.Ltmp321:
	@DEBUG_VALUE: yi <- $d3
	.loc	3 192 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:192:25
	vcvt.f64.f32	d4, s8
.Ltmp322:
	@DEBUG_VALUE: xr <- $d4
	.loc	3 193 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:193:25
	vcvt.f64.f32	d5, s10
.Ltmp323:
	@DEBUG_VALUE: yr <- $d5
	.loc	3 194 32 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:194:32
	vmul.f64	d6, d2, d3
	.loc	3 194 27                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:194:27
	vfma.f64	d6, d4, d5
	.loc	3 195 27                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:195:27
	vnmul.f64	d3, d3, d4
.Ltmp324:
	vfma.f64	d3, d2, d5
	.loc	3 194 16 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:194:16
	vadd.f64	d1, d1, d6
.Ltmp325:
	@DEBUG_VALUE: qr <- $d1
	.loc	3 195 16                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:195:16
	vadd.f64	d0, d0, d3
.Ltmp326:
	@DEBUG_VALUE: te_rf_line:k <- [DW_OP_plus_uconst 3, DW_OP_stack_value] undef
	.loc	3 0 16 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:16
	b	.LBB0_34
.Ltmp327:
	.p2align	3
@ %bb.70:
.LCPI0_1:
	.long	0                               @ double 0
	.long	0
.Lfunc_end0:
	.size	te_rf_line, .Lfunc_end0-te_rf_line
	.cfi_endproc
	.file	4 "D:\\1\\work\\dev\\fibroscan\\cwmwfe\\.venv\\Lib\\site-packages\\ziglang\\lib\\include" "__stddef_size_t.h"
	.fnend
                                        @ -- End function
	.section	.text.disp_line,"ax",%progbits
	.p2align	3                               @ -- Begin function disp_line
	.type	disp_line,%function
	.code	16
	.thumb_func
disp_line:                              @ @disp_line
.Lfunc_begin1:
	.loc	3 141 0 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:141:0
	.fnstart
	.cfi_startproc
@ %bb.0:
	@DEBUG_VALUE: disp_line:c <- $r0
	@DEBUG_VALUE: disp_line:n <- $r1
	@DEBUG_VALUE: disp_line:X <- $r2
	@DEBUG_VALUE: disp_line:Xprev <- $r3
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
	.vsave	{d8, d9, d10}
	vpush	{d8, d9, d10}
	.cfi_offset d10, -48
	.cfi_offset d9, -56
	.cfi_offset d8, -64
	.pad	#8
	sub	sp, #8
	mov	r4, r0
.Ltmp328:
	@DEBUG_VALUE: disp_line:c <- $r4
	.loc	3 143 32 prologue_end           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:143:32
	ldr.w	r0, [r0, #132]
.Ltmp329:
	@DEBUG_VALUE: disp_line:nl <- undef
	.loc	3 143 24 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:143:24
	cmp	r0, #0
	mov	r5, r1
.Ltmp330:
	@DEBUG_VALUE: disp_line:n <- $r5
	@DEBUG_VALUE: disp_line:n <- $r5
	.loc	3 142 23 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:142:23
	ldr.w	r8, [r4, #204]
.Ltmp331:
	@DEBUG_VALUE: disp_line:nz <- $r8
	@DEBUG_VALUE: disp_line:hw <- undef
	.loc	3 143 58 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:143:58
	it	eq
	ldreq.w	r3, [r4, #296]
.Ltmp332:
	@DEBUG_VALUE: disp_line:Xprev <- [DW_OP_LLVM_entry_value 1] $r3
	@DEBUG_VALUE: disp_line:nl <- undef
	@DEBUG_VALUE: disp_line:hw <- undef
	@DEBUG_VALUE: disp_line:R <- $r3
	@DEBUG_VALUE: disp_line:i <- 0
	.loc	3 145 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:145:5
	cmp.w	r8, #1
	blt.w	.LBB1_12
.Ltmp333:
@ %bb.1:
	@DEBUG_VALUE: disp_line:i <- 0
	@DEBUG_VALUE: disp_line:R <- $r3
	@DEBUG_VALUE: disp_line:Xprev <- [DW_OP_LLVM_entry_value 1] $r3
	@DEBUG_VALUE: disp_line:nz <- $r8
	@DEBUG_VALUE: disp_line:n <- $r5
	@DEBUG_VALUE: disp_line:c <- $r4
	@DEBUG_VALUE: disp_line:X <- $r2
	.loc	3 0 0 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0
	ldr.w	r6, [r4, #272]
.Ltmp334:
	@DEBUG_VALUE: disp_line:hw <- $r6
	ldr.w	r9, [r4, #196]
.Ltmp335:
	@DEBUG_VALUE: disp_line:nl <- $r9
	.loc	3 149 9                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:149:9
	mvns	r0, r6
.Ltmp336:
	.loc	3 145 5 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:145:5
	str	r0, [sp, #4]                    @ 4-byte Spill
	sub.w	r0, r2, r6, lsl #3
	vldr	s18, .LCPI1_1
	subs	r0, #8
	str	r0, [sp]                        @ 4-byte Spill
	sub.w	r0, r3, r6, lsl #3
	mov.w	r11, #0
	vldr	d8, .LCPI1_0
	sub.w	r10, r0, #4
	b	.LBB1_4
.Ltmp337:
	.loc	3 0 5 is_stmt 0                 @ :0:5
.Ltmp338:
	.p2align	3
.LBB1_2:                                @   in Loop: Header=BB1_4 Depth=1
	@DEBUG_VALUE: disp_line:i <- $r11
	@DEBUG_VALUE: disp_line:nl <- $r9
	@DEBUG_VALUE: disp_line:hw <- $r6
	@DEBUG_VALUE: disp_line:Xprev <- [DW_OP_LLVM_entry_value 1] $r3
	@DEBUG_VALUE: disp_line:nz <- $r8
	@DEBUG_VALUE: disp_line:n <- $r5
	@DEBUG_VALUE: disp_line:c <- $r4
	@DEBUG_VALUE: ang <- 0.000000e+00
	vmov.f32	s0, s18
.Ltmp339:
	.loc	3 161 20 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:161:20
	ldr.w	r0, [r4, #132]
	.loc	3 161 25 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:161:25
	cmp	r0, #0
	beq.w	.LBB1_11
.Ltmp340:
.LBB1_3:                                @   in Loop: Header=BB1_4 Depth=1
	@DEBUG_VALUE: disp_line:i <- $r11
	@DEBUG_VALUE: disp_line:nl <- $r9
	@DEBUG_VALUE: disp_line:hw <- $r6
	@DEBUG_VALUE: disp_line:Xprev <- [DW_OP_LLVM_entry_value 1] $r3
	@DEBUG_VALUE: disp_line:nz <- $r8
	@DEBUG_VALUE: disp_line:n <- $r5
	@DEBUG_VALUE: disp_line:c <- $r4
	.loc	3 0 0                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0
	mul	r0, r11, r9
	ldr.w	r1, [r4, #312]
.Ltmp341:
	.loc	3 145 26 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:145:26
	add.w	r11, r11, #1
.Ltmp342:
	@DEBUG_VALUE: disp_line:i <- $r11
	.loc	3 145 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:145:5
	cmp	r11, r8
.Ltmp343:
	.loc	3 0 0 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0
	add.w	r0, r1, r0, lsl #2
	add.w	r0, r0, r5, lsl #2
	vstr	s0, [r0]
.Ltmp344:
	.loc	3 145 5                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:145:5
	beq.w	.LBB1_12
.Ltmp345:
.LBB1_4:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB1_6 Depth 2
	@DEBUG_VALUE: disp_line:nl <- $r9
	@DEBUG_VALUE: disp_line:hw <- $r6
	@DEBUG_VALUE: disp_line:Xprev <- [DW_OP_LLVM_entry_value 1] $r3
	@DEBUG_VALUE: disp_line:nz <- $r8
	@DEBUG_VALUE: disp_line:n <- $r5
	@DEBUG_VALUE: disp_line:c <- $r4
	@DEBUG_VALUE: disp_line:i <- $r11
	@DEBUG_VALUE: k <- undef
	@DEBUG_VALUE: disp_line:r <- [DW_OP_LLVM_arg 0, DW_OP_LLVM_arg 0, DW_OP_minus, DW_OP_stack_value] undef
	@DEBUG_VALUE: fr <- 0.000000e+00
	@DEBUG_VALUE: fi <- 0.000000e+00
	@DEBUG_VALUE: rr <- 0.000000e+00
	@DEBUG_VALUE: ri <- 0.000000e+00
	.loc	3 0 5                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:5
	vmov.f32	s0, s18
	vmov.f32	s1, s18
	vmov.f64	d1, d8
.Ltmp346:
	.loc	3 149 9 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:149:9
	cmp	r6, #0
	vmov.f64	d3, d8
	bmi	.LBB1_8
.Ltmp347:
@ %bb.5:                                @   in Loop: Header=BB1_4 Depth=1
	@DEBUG_VALUE: ri <- 0.000000e+00
	@DEBUG_VALUE: rr <- 0.000000e+00
	@DEBUG_VALUE: fi <- 0.000000e+00
	@DEBUG_VALUE: fr <- 0.000000e+00
	@DEBUG_VALUE: disp_line:i <- $r11
	@DEBUG_VALUE: disp_line:nl <- $r9
	@DEBUG_VALUE: disp_line:hw <- $r6
	@DEBUG_VALUE: disp_line:Xprev <- [DW_OP_LLVM_entry_value 1] $r3
	@DEBUG_VALUE: disp_line:nz <- $r8
	@DEBUG_VALUE: disp_line:n <- $r5
	@DEBUG_VALUE: disp_line:c <- $r4
	.loc	3 0 9 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:9
	ldr.w	r0, [r4, #352]
	.loc	3 149 9                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:149:9
	ldr	r1, [sp]                        @ 4-byte Reload
	vmov.f32	s2, s18
	vmov.f32	s4, s18
	ldr.w	r2, [r0, r11, lsl #2]
.Ltmp348:
	@DEBUG_VALUE: disp_line:X <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: k <- $r2
	@DEBUG_VALUE: disp_line:r <- [DW_OP_LLVM_arg 0, DW_OP_LLVM_arg 1, DW_OP_minus, DW_OP_stack_value] $r2, $r6
	.loc	3 0 9                           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:9
	vmov.f32	s1, s18
	vmov.f32	s0, s18
	adds	r0, r2, r6
	.loc	3 149 9                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:149:9
	add.w	r3, r1, r2, lsl #3
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	add	r1, r2
	add.w	r2, r10, r2, lsl #3
.Ltmp349:
	.loc	3 0 9                           @ :0:9
.Ltmp350:
	.p2align	3
.LBB1_6:                                @   Parent Loop BB1_4 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	@DEBUG_VALUE: disp_line:i <- $r11
	@DEBUG_VALUE: disp_line:nl <- $r9
	@DEBUG_VALUE: disp_line:hw <- $r6
	@DEBUG_VALUE: disp_line:Xprev <- [DW_OP_LLVM_entry_value 1] $r3
	@DEBUG_VALUE: disp_line:nz <- $r8
	@DEBUG_VALUE: disp_line:n <- $r5
	@DEBUG_VALUE: disp_line:c <- $r4
	@DEBUG_VALUE: disp_line:r <- [DW_OP_plus_uconst 1, DW_OP_stack_value] $r1
	@DEBUG_VALUE: fr <- $s2
	@DEBUG_VALUE: fi <- $s4
	@DEBUG_VALUE: rr <- $s1
	@DEBUG_VALUE: ri <- $s0
	.loc	3 150 41 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:150:41
	vldr	s8, [r3, #12]
.Ltmp351:
	@DEBUG_VALUE: xi <- $s8
	.loc	3 150 26                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:150:26
	vldr	s6, [r3, #8]
.Ltmp352:
	@DEBUG_VALUE: xr <- $s6
	.loc	3 150 79                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:150:79
	vldr	s10, [r3, #20]
.Ltmp353:
	@DEBUG_VALUE: yi <- $s10
	.loc	3 150 60                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:150:60
	vldr	s12, [r3, #16]
.Ltmp354:
	@DEBUG_VALUE: yr <- $s12
	.loc	3 152 32 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:152:32
	vmul.f32	s14, s8, s10
	.loc	3 151 26 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:151:26
	vldr	s3, [r2, #4]
.Ltmp355:
	@DEBUG_VALUE: ar <- $s3
	.loc	3 152 27 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:152:27
	vfma.f32	s14, s12, s6
.Ltmp356:
	.loc	3 149 28 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:149:28
	adds	r1, #1
.Ltmp357:
	.loc	3 153 27 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:153:27
	vnmul.f32	s12, s8, s12
.Ltmp358:
	.loc	3 150 26 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:150:26
	adds	r3, #8
.Ltmp359:
	@DEBUG_VALUE: xr <- undef
	@DEBUG_VALUE: xi <- undef
	@DEBUG_VALUE: yi <- undef
	@DEBUG_VALUE: yr <- undef
	.loc	3 153 27 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:153:27
	vfma.f32	s12, s10, s6
	.loc	3 151 41 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:151:41
	vldr	s10, [r2, #8]
.Ltmp360:
	@DEBUG_VALUE: ai <- $s10
	.loc	3 154 32 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:154:32
	vmul.f32	s5, s8, s10
	.loc	3 151 41 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:151:41
	adds	r2, #8
.Ltmp361:
	@DEBUG_VALUE: ai <- undef
	@DEBUG_VALUE: ar <- undef
	.loc	3 154 27 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:154:27
	vfma.f32	s5, s6, s3
.Ltmp362:
	.loc	3 149 9 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:149:9
	cmp	r1, r0
.Ltmp363:
	.loc	3 155 27 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:155:27
	vnmul.f32	s6, s10, s6
	vfma.f32	s6, s8, s3
	.loc	3 152 16 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:152:16
	vadd.f32	s2, s2, s14
.Ltmp364:
	@DEBUG_VALUE: fr <- $s2
	.loc	3 153 16                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:153:16
	vadd.f32	s4, s4, s12
.Ltmp365:
	@DEBUG_VALUE: fi <- $s4
	.loc	3 154 16                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:154:16
	vadd.f32	s1, s1, s5
.Ltmp366:
	@DEBUG_VALUE: rr <- $s1
	.loc	3 155 16                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:155:16
	vadd.f32	s0, s0, s6
.Ltmp367:
	@DEBUG_VALUE: ri <- $s0
	@DEBUG_VALUE: disp_line:r <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r1
	.loc	3 149 9                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:149:9
	blt	.LBB1_6
.Ltmp368:
@ %bb.7:                                @   in Loop: Header=BB1_4 Depth=1
	@DEBUG_VALUE: disp_line:r <- [DW_OP_plus_uconst 2, DW_OP_stack_value] $r1
	@DEBUG_VALUE: ri <- $s0
	@DEBUG_VALUE: rr <- $s1
	@DEBUG_VALUE: fi <- $s4
	@DEBUG_VALUE: fr <- $s2
	@DEBUG_VALUE: disp_line:i <- $r11
	@DEBUG_VALUE: disp_line:nl <- $r9
	@DEBUG_VALUE: disp_line:hw <- $r6
	@DEBUG_VALUE: disp_line:Xprev <- [DW_OP_LLVM_entry_value 1] $r3
	@DEBUG_VALUE: disp_line:nz <- $r8
	@DEBUG_VALUE: disp_line:n <- $r5
	@DEBUG_VALUE: disp_line:c <- $r4
	.loc	3 157 28 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:157:28
	vcvt.f64.f32	d3, s2
	.loc	3 158 32                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:158:32
	vcvt.f64.f32	d1, s4
.Ltmp369:
.LBB1_8:                                @   in Loop: Header=BB1_4 Depth=1
	@DEBUG_VALUE: disp_line:i <- $r11
	@DEBUG_VALUE: disp_line:nl <- $r9
	@DEBUG_VALUE: disp_line:hw <- $r6
	@DEBUG_VALUE: disp_line:Xprev <- [DW_OP_LLVM_entry_value 1] $r3
	@DEBUG_VALUE: disp_line:nz <- $r8
	@DEBUG_VALUE: disp_line:n <- $r5
	@DEBUG_VALUE: disp_line:c <- $r4
	.loc	3 157 12                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:157:12
	ldr.w	r0, [r4, #332]
	.loc	3 160 15 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:160:15
	cmp	r5, #0
	.loc	3 157 9 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:157:9
	add.w	r0, r0, r11, lsl #4
	.loc	3 157 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:157:25
	vldr	d2, [r0]
	.loc	3 158 29                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:158:29
	vldr	d4, [r0, #8]
	.loc	3 157 25                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:157:25
	vadd.f64	d2, d2, d3
	.loc	3 158 29                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:158:29
	vadd.f64	d1, d4, d1
	.loc	3 157 25 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:157:25
	vstr	d2, [r0]
	.loc	3 158 29                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:158:29
	vstr	d1, [r0, #8]
	.loc	3 160 15                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:160:15
	beq	.LBB1_2
.Ltmp370:
@ %bb.9:                                @   in Loop: Header=BB1_4 Depth=1
	@DEBUG_VALUE: disp_line:i <- $r11
	@DEBUG_VALUE: disp_line:nl <- $r9
	@DEBUG_VALUE: disp_line:hw <- $r6
	@DEBUG_VALUE: disp_line:Xprev <- [DW_OP_LLVM_entry_value 1] $r3
	@DEBUG_VALUE: disp_line:nz <- $r8
	@DEBUG_VALUE: disp_line:n <- $r5
	@DEBUG_VALUE: disp_line:c <- $r4
	.loc	3 160 40                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:160:40
	bl	atan2f
.Ltmp371:
	.loc	3 161 20                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:161:20
	ldr.w	r0, [r4, #132]
	.loc	3 161 25 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:161:25
	cmp	r0, #0
.Ltmp372:
	@DEBUG_VALUE: ang <- undef
	bne	.LBB1_3
.Ltmp373:
@ %bb.10:                               @   in Loop: Header=BB1_4 Depth=1
	@DEBUG_VALUE: disp_line:i <- $r11
	@DEBUG_VALUE: disp_line:nl <- $r9
	@DEBUG_VALUE: disp_line:hw <- $r6
	@DEBUG_VALUE: disp_line:Xprev <- [DW_OP_LLVM_entry_value 1] $r3
	@DEBUG_VALUE: disp_line:nz <- $r8
	@DEBUG_VALUE: disp_line:n <- $r5
	@DEBUG_VALUE: disp_line:c <- $r4
	.loc	3 166 58                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:166:58
	ldr.w	r0, [r4, #336]
.Ltmp374:
	.loc	3 160 32                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:160:32
	vcvt.f64.f32	d10, s0
.Ltmp375:
	@DEBUG_VALUE: ang <- $d10
	.loc	3 166 55 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:166:55
	add.w	r0, r0, r11, lsl #3
	vldr	d0, [r0]
	.loc	3 166 53 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:166:53
	vsub.f64	d0, d10, d0
	.loc	3 166 34                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:166:34
	bl	te_unwrap_corr
.Ltmp376:
	.loc	3 167 20                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:167:20
	ldrd	r0, r1, [r4, #336]
	.loc	3 166 17                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:166:17
	add.w	r1, r1, r11, lsl #3
	.loc	3 167 17                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:167:17
	add.w	r0, r0, r11, lsl #3
	.loc	3 166 31 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:166:31
	vldr	d1, [r1]
	vadd.f64	d0, d0, d1
	vstr	d0, [r1]
	.loc	3 167 32                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:167:32
	vstr	d10, [r0]
	.loc	3 168 28                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:168:28
	vldr	d0, [r1]
	.loc	3 168 26 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:168:26
	vadd.f64	d0, d0, d10
.Ltmp377:
	@DEBUG_VALUE: up <- $d0
	.loc	3 170 41 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:170:41
	vcvt.f32.f64	s0, d0
.Ltmp378:
	.loc	3 0 41 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:41
	b	.LBB1_3
.Ltmp379:
.LBB1_11:                               @   in Loop: Header=BB1_4 Depth=1
	@DEBUG_VALUE: ang <- 0.000000e+00
	@DEBUG_VALUE: disp_line:i <- $r11
	@DEBUG_VALUE: disp_line:nl <- $r9
	@DEBUG_VALUE: disp_line:hw <- $r6
	@DEBUG_VALUE: disp_line:Xprev <- [DW_OP_LLVM_entry_value 1] $r3
	@DEBUG_VALUE: disp_line:nz <- $r8
	@DEBUG_VALUE: disp_line:n <- $r5
	@DEBUG_VALUE: disp_line:c <- $r4
	.loc	3 164 20 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:164:20
	ldrd	r0, r1, [r4, #336]
	movs	r3, #0
	vmov.f32	s0, s18
	.loc	3 164 17 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:164:17
	add.w	r2, r0, r11, lsl #3
	.loc	3 164 32                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:164:32
	str.w	r3, [r0, r11, lsl #3]
	.loc	3 164 39                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:164:39
	add.w	r0, r1, r11, lsl #3
	.loc	3 164 32                        @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:164:32
	str	r3, [r2, #4]
	.loc	3 164 53 is_stmt 1              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:164:53
	str.w	r3, [r1, r11, lsl #3]
	str	r3, [r0, #4]
.Ltmp380:
	@DEBUG_VALUE: up <- 0.000000e+00
	.loc	3 165 13 is_stmt 0              @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:165:13
	b	.LBB1_3
.Ltmp381:
.LBB1_12:
	@DEBUG_VALUE: disp_line:Xprev <- [DW_OP_LLVM_entry_value 1] $r3
	@DEBUG_VALUE: disp_line:nz <- $r8
	@DEBUG_VALUE: disp_line:n <- $r5
	@DEBUG_VALUE: disp_line:c <- $r4
	.loc	3 175 1 epilogue_begin is_stmt 1 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:175:1
	add	sp, #8
	vpop	{d8, d9, d10}
	add	sp, #4
	pop.w	{r8, r9, r10, r11}
.Ltmp382:
	pop	{r4, r5, r6, r7, pc}
.Ltmp383:
	.loc	3 0 1 is_stmt 0                 @ :0:1
.Ltmp384:
	.p2align	3
@ %bb.13:
.LCPI1_0:
	.long	0                               @ double 0
	.long	0
.LCPI1_1:
	.long	0x00000000                      @ float 0
.Lfunc_end1:
	.size	disp_line, .Lfunc_end1-disp_line
	.cfi_endproc
	.fnend
                                        @ -- End function
	.section	.text.shift_prep,"ax",%progbits
	.p2align	3                               @ -- Begin function shift_prep
	.type	shift_prep,%function
	.code	16
	.thumb_func
shift_prep:                             @ @shift_prep
.Lfunc_begin2:
	.loc	3 51 0 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:51:0
	.fnstart
	.cfi_startproc
@ %bb.0:
	@DEBUG_VALUE: shift_prep:c <- $r0
	@DEBUG_VALUE: shift_prep:P <- $d0
	@DEBUG_VALUE: shift_prep:sh <- $r1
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
	.vsave	{d8, d9, d10, d11}
	vpush	{d8, d9, d10, d11}
	.cfi_offset d11, -24
	.cfi_offset d10, -32
	.cfi_offset d9, -40
	.cfi_offset d8, -48
.Ltmp385:
	.loc	3 52 23 prologue_end            @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:52:23
	vldr	d1, [r0, #224]
	vmov.f64	d4, #1.000000e+00
	@DEBUG_VALUE: keys_w:f <- $d6
.Ltmp386:
	@DEBUG_VALUE: keys_w:a <- -5.000000e-01
	.loc	3 0 23 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:23
	mov	r4, r1
.Ltmp387:
	@DEBUG_VALUE: shift_prep:sh <- $r4
	@DEBUG_VALUE: shift_prep:sh <- $r4
	vmov.f64	d5, #-1.000000e+00
	@DEBUG_VALUE: keys_w:xs <- [DW_OP_LLVM_fragment 64 64] $d6
.Ltmp388:
	@DEBUG_VALUE: keys_w:xs <- [DW_OP_LLVM_fragment 128 64] undef
	@DEBUG_VALUE: keys_w:xs <- [DW_OP_LLVM_fragment 192 64] undef
	@DEBUG_VALUE: keys_w:j <- 0
	vmov.f64	d3, #2.000000e+00
	.loc	3 52 18                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:52:18
	vdiv.f64	d2, d0, d1
.Ltmp389:
	@DEBUG_VALUE: shift_prep:s <- $d2
	.loc	3 52 35 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:52:35
	vrintm.f64	d1, d2
.Ltmp390:
	@DEBUG_VALUE: shift_prep:fl <- $d1
	.loc	3 55 14 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:14
	vsub.f64	d6, d2, d1
.Ltmp391:
	.loc	3 35 15 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:35:15 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vadd.f64	d2, d6, d4
.Ltmp392:
	@DEBUG_VALUE: keys_w:xs <- [DW_OP_LLVM_fragment 0 64] $d2
	.loc	3 37 20                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:37:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vabs.f64	d2, d2
.Ltmp393:
	@DEBUG_VALUE: x <- $d2
	.loc	3 38 15                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:38:15 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vcmp.f64	d2, d4
	vmrs	APSR_nzcv, fpscr
	bls	.LBB2_3
.Ltmp394:
@ %bb.1:
	@DEBUG_VALUE: x <- $d2
	@DEBUG_VALUE: shift_prep:fl <- $d1
	@DEBUG_VALUE: keys_w:j <- 0
	@DEBUG_VALUE: shift_prep:sh <- $r4
	@DEBUG_VALUE: keys_w:a <- -5.000000e-01
	@DEBUG_VALUE: shift_prep:P <- $d0
	@DEBUG_VALUE: shift_prep:c <- $r0
	.loc	3 39 20                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:39:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vcmp.f64	d2, d3
	vmrs	APSR_nzcv, fpscr
	bpl	.LBB2_4
.Ltmp395:
@ %bb.2:
	@DEBUG_VALUE: x <- $d2
	@DEBUG_VALUE: shift_prep:fl <- $d1
	@DEBUG_VALUE: keys_w:j <- 0
	@DEBUG_VALUE: shift_prep:sh <- $r4
	@DEBUG_VALUE: keys_w:a <- -5.000000e-01
	@DEBUG_VALUE: shift_prep:P <- $d0
	@DEBUG_VALUE: shift_prep:c <- $r0
	.loc	3 0 20 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:20
	vmov.f64	d7, #-5.000000e-01
	vmov.f64	d8, #2.500000e+00
	vmov.f64	d9, #-4.000000e+00
	.loc	3 39 36 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:39:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d7, d2, d7
	.loc	3 39 58 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:39:58 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d8, d2, d8
	.loc	3 39 40                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:39:40 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d7, d2, d7
	.loc	3 39 48                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:39:48 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d8, d8, d2
	vfma.f64	d8, d7, d2
	.loc	3 39 66                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:39:66 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vfma.f64	d8, d2, d9
	.loc	3 39 80                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:39:80 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vadd.f64	d2, d8, d3
.Ltmp396:
	.loc	3 0 80                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:80
	b	.LBB2_5
.Ltmp397:
.LBB2_3:
	@DEBUG_VALUE: x <- $d2
	@DEBUG_VALUE: shift_prep:fl <- $d1
	@DEBUG_VALUE: keys_w:j <- 0
	@DEBUG_VALUE: shift_prep:sh <- $r4
	@DEBUG_VALUE: keys_w:a <- -5.000000e-01
	@DEBUG_VALUE: shift_prep:P <- $d0
	@DEBUG_VALUE: shift_prep:c <- $r0
	vmov.f64	d7, #1.500000e+00
	vmov.f64	d8, #-2.500000e+00
	.loc	3 38 40 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:38:40 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d7, d2, d7
	.loc	3 38 64 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:38:64 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d8, d2, d8
	.loc	3 38 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:38:44 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d7, d2, d7
	.loc	3 38 52                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:38:52 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d8, d8, d2
	vfma.f64	d8, d7, d2
	.loc	3 38 72                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:38:72 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vadd.f64	d2, d8, d4
.Ltmp398:
	.loc	3 38 23                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:38:23 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	b	.LBB2_5
.Ltmp399:
.LBB2_4:
	@DEBUG_VALUE: x <- $d2
	@DEBUG_VALUE: shift_prep:fl <- $d1
	@DEBUG_VALUE: keys_w:j <- 0
	@DEBUG_VALUE: shift_prep:sh <- $r4
	@DEBUG_VALUE: keys_w:a <- -5.000000e-01
	@DEBUG_VALUE: shift_prep:P <- $d0
	@DEBUG_VALUE: shift_prep:c <- $r0
	.loc	3 0 23                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:23
	vldr	d2, .LCPI2_0
.Ltmp400:
.LBB2_5:
	@DEBUG_VALUE: shift_prep:fl <- $d1
	@DEBUG_VALUE: keys_w:j <- 0
	@DEBUG_VALUE: shift_prep:sh <- $r4
	@DEBUG_VALUE: keys_w:a <- -5.000000e-01
	@DEBUG_VALUE: shift_prep:P <- $d0
	@DEBUG_VALUE: shift_prep:c <- $r0
	.loc	3 37 20 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:37:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vabs.f64	d9, d6
.Ltmp401:
	@DEBUG_VALUE: x <- $d9
	.loc	3 0 20 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:20
	vmov.f64	d7, #-2.000000e+00
.Ltmp402:
	vadd.f64	d8, d6, d5
.Ltmp403:
	@DEBUG_VALUE: keys_w:xs <- [DW_OP_LLVM_fragment 128 64] $d8
	@DEBUG_VALUE: keys_w:xs <- [DW_OP_LLVM_fragment 192 64] undef
	@DEBUG_VALUE: keys_w:j <- 1
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 0 64] $d2
	.loc	3 38 15 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:38:15 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vcmp.f64	d9, d4
	vmrs	APSR_nzcv, fpscr
	bls	.LBB2_8
.Ltmp404:
@ %bb.6:
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 0 64] $d2
	@DEBUG_VALUE: keys_w:j <- 1
	@DEBUG_VALUE: keys_w:xs <- [DW_OP_LLVM_fragment 128 64] $d8
	@DEBUG_VALUE: x <- $d9
	@DEBUG_VALUE: shift_prep:fl <- $d1
	@DEBUG_VALUE: shift_prep:sh <- $r4
	@DEBUG_VALUE: keys_w:a <- -5.000000e-01
	@DEBUG_VALUE: shift_prep:P <- $d0
	@DEBUG_VALUE: shift_prep:c <- $r0
	.loc	3 39 20                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:39:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vcmp.f64	d9, d3
	vmrs	APSR_nzcv, fpscr
	bpl	.LBB2_9
.Ltmp405:
@ %bb.7:
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 0 64] $d2
	@DEBUG_VALUE: keys_w:j <- 1
	@DEBUG_VALUE: keys_w:xs <- [DW_OP_LLVM_fragment 128 64] $d8
	@DEBUG_VALUE: x <- $d9
	@DEBUG_VALUE: shift_prep:fl <- $d1
	@DEBUG_VALUE: shift_prep:sh <- $r4
	@DEBUG_VALUE: keys_w:a <- -5.000000e-01
	@DEBUG_VALUE: shift_prep:P <- $d0
	@DEBUG_VALUE: shift_prep:c <- $r0
	.loc	3 0 20 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:20
	vmov.f64	d5, #-5.000000e-01
	vmov.f64	d10, #2.500000e+00
	vmov.f64	d11, #-4.000000e+00
	.loc	3 39 36 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:39:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d5, d9, d5
	.loc	3 39 58 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:39:58 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d10, d9, d10
	.loc	3 39 40                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:39:40 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d5, d9, d5
	.loc	3 39 48                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:39:48 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d10, d10, d9
	vfma.f64	d10, d5, d9
	.loc	3 39 66                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:39:66 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vfma.f64	d10, d9, d11
	.loc	3 39 80                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:39:80 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vadd.f64	d5, d10, d3
	b	.LBB2_10
.Ltmp406:
.LBB2_8:
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 0 64] $d2
	@DEBUG_VALUE: keys_w:j <- 1
	@DEBUG_VALUE: keys_w:xs <- [DW_OP_LLVM_fragment 128 64] $d8
	@DEBUG_VALUE: x <- $d9
	@DEBUG_VALUE: shift_prep:fl <- $d1
	@DEBUG_VALUE: shift_prep:sh <- $r4
	@DEBUG_VALUE: keys_w:a <- -5.000000e-01
	@DEBUG_VALUE: shift_prep:P <- $d0
	@DEBUG_VALUE: shift_prep:c <- $r0
	.loc	3 0 80                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:80
	vmov.f64	d5, #1.500000e+00
	vmov.f64	d10, #-2.500000e+00
	.loc	3 38 40 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:38:40 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d5, d9, d5
	.loc	3 38 64 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:38:64 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d10, d9, d10
	.loc	3 38 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:38:44 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d5, d9, d5
	.loc	3 38 52                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:38:52 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d10, d10, d9
	vfma.f64	d10, d5, d9
	.loc	3 38 72                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:38:72 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vadd.f64	d5, d10, d4
	.loc	3 38 23                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:38:23 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	b	.LBB2_10
.Ltmp407:
.LBB2_9:
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 0 64] $d2
	@DEBUG_VALUE: keys_w:j <- 1
	@DEBUG_VALUE: keys_w:xs <- [DW_OP_LLVM_fragment 128 64] $d8
	@DEBUG_VALUE: x <- $d9
	@DEBUG_VALUE: shift_prep:fl <- $d1
	@DEBUG_VALUE: shift_prep:sh <- $r4
	@DEBUG_VALUE: keys_w:a <- -5.000000e-01
	@DEBUG_VALUE: shift_prep:P <- $d0
	@DEBUG_VALUE: shift_prep:c <- $r0
	.loc	3 0 23                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:23
	vldr	d5, .LCPI2_0
.Ltmp408:
.LBB2_10:
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 0 64] $d2
	@DEBUG_VALUE: keys_w:j <- 1
	@DEBUG_VALUE: keys_w:xs <- [DW_OP_LLVM_fragment 128 64] $d8
	@DEBUG_VALUE: x <- $d9
	@DEBUG_VALUE: shift_prep:fl <- $d1
	@DEBUG_VALUE: shift_prep:sh <- $r4
	@DEBUG_VALUE: keys_w:a <- -5.000000e-01
	@DEBUG_VALUE: shift_prep:P <- $d0
	@DEBUG_VALUE: shift_prep:c <- $r0
	.loc	3 37 20 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:37:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vabs.f64	d8, d8
.Ltmp409:
	@DEBUG_VALUE: x <- $d8
	.loc	3 0 0 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0
	vadd.f64	d7, d6, d7
.Ltmp410:
	@DEBUG_VALUE: keys_w:xs <- [DW_OP_LLVM_fragment 192 64] $d7
	@DEBUG_VALUE: keys_w:j <- 2
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 64 64] $d5
	.loc	3 38 15 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:38:15 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vcmp.f64	d8, d4
	vmrs	APSR_nzcv, fpscr
	bls	.LBB2_13
.Ltmp411:
@ %bb.11:
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 64 64] $d5
	@DEBUG_VALUE: keys_w:j <- 2
	@DEBUG_VALUE: keys_w:xs <- [DW_OP_LLVM_fragment 192 64] $d7
	@DEBUG_VALUE: x <- $d8
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 0 64] $d2
	@DEBUG_VALUE: shift_prep:fl <- $d1
	@DEBUG_VALUE: shift_prep:sh <- $r4
	@DEBUG_VALUE: keys_w:a <- -5.000000e-01
	@DEBUG_VALUE: shift_prep:P <- $d0
	@DEBUG_VALUE: shift_prep:c <- $r0
	.loc	3 39 20                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:39:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vcmp.f64	d8, d3
	vmrs	APSR_nzcv, fpscr
	bpl	.LBB2_14
.Ltmp412:
@ %bb.12:
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 64 64] $d5
	@DEBUG_VALUE: keys_w:j <- 2
	@DEBUG_VALUE: keys_w:xs <- [DW_OP_LLVM_fragment 192 64] $d7
	@DEBUG_VALUE: x <- $d8
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 0 64] $d2
	@DEBUG_VALUE: shift_prep:fl <- $d1
	@DEBUG_VALUE: shift_prep:sh <- $r4
	@DEBUG_VALUE: keys_w:a <- -5.000000e-01
	@DEBUG_VALUE: shift_prep:P <- $d0
	@DEBUG_VALUE: shift_prep:c <- $r0
	.loc	3 0 20 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:20
	vmov.f64	d6, #-5.000000e-01
	vmov.f64	d9, #2.500000e+00
	vmov.f64	d10, #-4.000000e+00
	.loc	3 39 36 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:39:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d6, d8, d6
	.loc	3 39 58 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:39:58 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d9, d8, d9
	.loc	3 39 40                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:39:40 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d6, d8, d6
	.loc	3 39 48                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:39:48 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d9, d9, d8
	vfma.f64	d9, d6, d8
	.loc	3 39 66                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:39:66 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vfma.f64	d9, d8, d10
	.loc	3 39 80                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:39:80 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vadd.f64	d6, d9, d3
	b	.LBB2_15
.Ltmp413:
.LBB2_13:
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 64 64] $d5
	@DEBUG_VALUE: keys_w:j <- 2
	@DEBUG_VALUE: keys_w:xs <- [DW_OP_LLVM_fragment 192 64] $d7
	@DEBUG_VALUE: x <- $d8
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 0 64] $d2
	@DEBUG_VALUE: shift_prep:fl <- $d1
	@DEBUG_VALUE: shift_prep:sh <- $r4
	@DEBUG_VALUE: keys_w:a <- -5.000000e-01
	@DEBUG_VALUE: shift_prep:P <- $d0
	@DEBUG_VALUE: shift_prep:c <- $r0
	.loc	3 0 80                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:80
	vmov.f64	d6, #1.500000e+00
	vmov.f64	d9, #-2.500000e+00
	.loc	3 38 40 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:38:40 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d6, d8, d6
	.loc	3 38 64 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:38:64 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d9, d8, d9
	.loc	3 38 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:38:44 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d6, d8, d6
	.loc	3 38 52                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:38:52 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d9, d9, d8
	vfma.f64	d9, d6, d8
	.loc	3 38 72                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:38:72 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vadd.f64	d6, d9, d4
	.loc	3 38 23                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:38:23 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	b	.LBB2_15
.Ltmp414:
.LBB2_14:
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 64 64] $d5
	@DEBUG_VALUE: keys_w:j <- 2
	@DEBUG_VALUE: keys_w:xs <- [DW_OP_LLVM_fragment 192 64] $d7
	@DEBUG_VALUE: x <- $d8
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 0 64] $d2
	@DEBUG_VALUE: shift_prep:fl <- $d1
	@DEBUG_VALUE: shift_prep:sh <- $r4
	@DEBUG_VALUE: keys_w:a <- -5.000000e-01
	@DEBUG_VALUE: shift_prep:P <- $d0
	@DEBUG_VALUE: shift_prep:c <- $r0
	.loc	3 0 23                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:23
	vldr	d6, .LCPI2_0
.Ltmp415:
.LBB2_15:
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 64 64] $d5
	@DEBUG_VALUE: keys_w:j <- 2
	@DEBUG_VALUE: keys_w:xs <- [DW_OP_LLVM_fragment 192 64] $d7
	@DEBUG_VALUE: x <- $d8
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 0 64] $d2
	@DEBUG_VALUE: shift_prep:fl <- $d1
	@DEBUG_VALUE: shift_prep:sh <- $r4
	@DEBUG_VALUE: keys_w:a <- -5.000000e-01
	@DEBUG_VALUE: shift_prep:P <- $d0
	@DEBUG_VALUE: shift_prep:c <- $r0
	@DEBUG_VALUE: keys_w:j <- 3
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 128 64] $d6
	.loc	3 37 20 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:37:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vabs.f64	d7, d7
.Ltmp416:
	@DEBUG_VALUE: x <- $d7
	.loc	3 38 15                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:38:15 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vcmp.f64	d7, d4
	vmrs	APSR_nzcv, fpscr
	bls	.LBB2_18
.Ltmp417:
@ %bb.16:
	@DEBUG_VALUE: x <- $d7
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 128 64] $d6
	@DEBUG_VALUE: keys_w:j <- 3
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 64 64] $d5
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 0 64] $d2
	@DEBUG_VALUE: shift_prep:fl <- $d1
	@DEBUG_VALUE: shift_prep:sh <- $r4
	@DEBUG_VALUE: keys_w:a <- -5.000000e-01
	@DEBUG_VALUE: shift_prep:P <- $d0
	@DEBUG_VALUE: shift_prep:c <- $r0
	.loc	3 39 20                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:39:20 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vcmp.f64	d7, d3
	vmrs	APSR_nzcv, fpscr
	bpl	.LBB2_19
.Ltmp418:
@ %bb.17:
	@DEBUG_VALUE: x <- $d7
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 128 64] $d6
	@DEBUG_VALUE: keys_w:j <- 3
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 64 64] $d5
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 0 64] $d2
	@DEBUG_VALUE: shift_prep:fl <- $d1
	@DEBUG_VALUE: shift_prep:sh <- $r4
	@DEBUG_VALUE: keys_w:a <- -5.000000e-01
	@DEBUG_VALUE: shift_prep:P <- $d0
	@DEBUG_VALUE: shift_prep:c <- $r0
	.loc	3 0 20 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:20
	vmov.f64	d4, #-5.000000e-01
	vmov.f64	d8, #2.500000e+00
	vmov.f64	d9, #-4.000000e+00
	.loc	3 39 36 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:39:36 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d4, d7, d4
	.loc	3 39 58 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:39:58 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d8, d7, d8
	.loc	3 39 40                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:39:40 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d4, d7, d4
	.loc	3 39 48                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:39:48 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d8, d8, d7
	vfma.f64	d8, d4, d7
	.loc	3 39 66                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:39:66 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vfma.f64	d8, d7, d9
	.loc	3 39 80                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:39:80 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vadd.f64	d3, d8, d3
	b	.LBB2_20
.Ltmp419:
.LBB2_18:
	@DEBUG_VALUE: x <- $d7
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 128 64] $d6
	@DEBUG_VALUE: keys_w:j <- 3
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 64 64] $d5
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 0 64] $d2
	@DEBUG_VALUE: shift_prep:fl <- $d1
	@DEBUG_VALUE: shift_prep:sh <- $r4
	@DEBUG_VALUE: keys_w:a <- -5.000000e-01
	@DEBUG_VALUE: shift_prep:P <- $d0
	@DEBUG_VALUE: shift_prep:c <- $r0
	.loc	3 0 80                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:80
	vmov.f64	d3, #1.500000e+00
	vmov.f64	d8, #-2.500000e+00
	.loc	3 38 40 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:38:40 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d3, d7, d3
	.loc	3 38 64 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:38:64 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d8, d7, d8
	.loc	3 38 44                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:38:44 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d3, d7, d3
	.loc	3 38 52                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:38:52 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vmul.f64	d8, d8, d7
	vfma.f64	d8, d3, d7
	.loc	3 38 72                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:38:72 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	vadd.f64	d3, d8, d4
	.loc	3 38 23                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:38:23 @[ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:55:5 ]
	b	.LBB2_20
.Ltmp420:
.LBB2_19:
	@DEBUG_VALUE: x <- $d7
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 128 64] $d6
	@DEBUG_VALUE: keys_w:j <- 3
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 64 64] $d5
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 0 64] $d2
	@DEBUG_VALUE: shift_prep:fl <- $d1
	@DEBUG_VALUE: shift_prep:sh <- $r4
	@DEBUG_VALUE: keys_w:a <- -5.000000e-01
	@DEBUG_VALUE: shift_prep:P <- $d0
	@DEBUG_VALUE: shift_prep:c <- $r0
	.loc	3 0 23                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:23
	vldr	d3, .LCPI2_0
.Ltmp421:
.LBB2_20:
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 128 64] $d6
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 64 64] $d5
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 0 64] $d2
	@DEBUG_VALUE: shift_prep:fl <- $d1
	@DEBUG_VALUE: shift_prep:sh <- $r4
	@DEBUG_VALUE: shift_prep:P <- $d0
	@DEBUG_VALUE: shift_prep:c <- $r0
	@DEBUG_VALUE: keys_w:j <- 4
	@DEBUG_VALUE: shift_prep:w <- [DW_OP_LLVM_fragment 192 64] $d3
	@DEBUG_VALUE: shift_prep:j <- 0
	.loc	3 58 32                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:58:32
	vldr	d4, [r0, #8]
	vldr	d7, .LCPI2_1
	.loc	3 58 23                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:58:23
	vmul.f64	d4, d4, d7
.Ltmp422:
	.loc	3 56 40 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:56:40
	vcvt.f32.f64	s6, d3
.Ltmp423:
	@DEBUG_VALUE: shift_prep:j <- 4
	.loc	3 56 38 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:56:38
	vstr	s6, [r4, #12]
.Ltmp424:
	.loc	3 58 39 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:58:39
	vadd.f64	d4, d4, d4
	.loc	3 58 45 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:58:45
	vmul.f64	d0, d0, d4
.Ltmp425:
	@DEBUG_VALUE: shift_prep:P <- [DW_OP_LLVM_entry_value 1] $d0
	.loc	3 58 58                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:58:58
	vldr	d4, [r0, #16]
	.loc	3 58 49                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:58:49
	vdiv.f64	d8, d0, d4
.Ltmp426:
	@DEBUG_VALUE: shift_prep:ang <- $d8
	.loc	3 56 40 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:56:40
	vcvt.f32.f64	s0, d2
.Ltmp427:
	@DEBUG_VALUE: shift_prep:j <- 1
	.loc	3 56 38 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:56:38
	vstr	s0, [r4]
.Ltmp428:
	.loc	3 57 12 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:57:12
	vcvt.s32.f64	s0, d1
	vstr	s0, [r4, #16]
	.loc	3 59 14 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:59:14
	vmov.f64	d0, d8
.Ltmp429:
	.loc	3 56 40 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:56:40
	vcvt.f32.f64	s4, d5
.Ltmp430:
	@DEBUG_VALUE: shift_prep:j <- 2
	.loc	3 56 38 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:56:38
	vstr	s4, [r4, #4]
	.loc	3 56 40 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:56:40
	vcvt.f32.f64	s8, d6
.Ltmp431:
	@DEBUG_VALUE: shift_prep:j <- 3
	.loc	3 56 38 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:56:38
	vstr	s8, [r4, #8]
.Ltmp432:
	.loc	3 59 14 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:59:14
	bl	cos
.Ltmp433:
	@DEBUG_VALUE: shift_prep:c <- [DW_OP_LLVM_entry_value 1] $r0
	.loc	3 59 12                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:59:12
	vstr	d0, [r4, #24]
	.loc	3 60 14                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:60:14
	vmov.f64	d0, d8
	bl	sin
.Ltmp434:
	.loc	3 60 12                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:60:12
	vstr	d0, [r4, #32]
	.loc	3 61 1 epilogue_begin           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:61:1
	vpop	{d8, d9, d10, d11}
.Ltmp435:
	pop	{r4, r6, r7, pc}
.Ltmp436:
	.loc	3 0 1 is_stmt 0                 @ :0:1
.Ltmp437:
	.p2align	3
@ %bb.21:
.LCPI2_0:
	.long	0                               @ double 0
	.long	0
.LCPI2_1:
	.long	1413754136                      @ double 6.2831853071795862
	.long	1075388923
.Lfunc_end2:
	.size	shift_prep, .Lfunc_end2-shift_prep
	.cfi_endproc
	.fnend
                                        @ -- End function
	.section	.text.shift_eval,"ax",%progbits
	.p2align	3                               @ -- Begin function shift_eval
	.type	shift_eval,%function
	.code	16
	.thumb_func
shift_eval:                             @ @shift_eval
.Lfunc_begin3:
	.loc	3 68 0 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:68:0
	.fnstart
	.cfi_startproc
@ %bb.0:
	@DEBUG_VALUE: shift_eval:c <- $r0
	@DEBUG_VALUE: shift_eval:sh <- $r1
	@DEBUG_VALUE: shift_eval:ref <- $r2
	@DEBUG_VALUE: shift_eval:out <- $r3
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
	.pad	#8
	sub	sp, #8
.Ltmp438:
	@DEBUG_VALUE: shift_eval:Sr <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: shift_eval:Si <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: shift_eval:Y <- undef
	@DEBUG_VALUE: shift_eval:dec <- undef
	@DEBUG_VALUE: shift_eval:ns <- undef
	@DEBUG_VALUE: shift_eval:klo <- undef
	@DEBUG_VALUE: shift_eval:khi <- undef
	@DEBUG_VALUE: shift_eval:w0 <- undef
	@DEBUG_VALUE: shift_eval:w1 <- undef
	@DEBUG_VALUE: shift_eval:w2 <- undef
	@DEBUG_VALUE: shift_eval:w3 <- undef
	.loc	3 70 54 prologue_end            @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:70:54
	ldrd	lr, r11, [r0, #264]
	.loc	3 72 17                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:72:17
	mov	r6, lr
	str	r3, [sp, #4]                    @ 4-byte Spill
.Ltmp439:
	@DEBUG_VALUE: shift_eval:out <- [DW_OP_plus_uconst 4] [$sp+0]
	cmp	r3, #0
	it	ne
	movne	r6, #0
.Ltmp440:
	@DEBUG_VALUE: shift_eval:k0 <- $r6
	.loc	3 0 17 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:17
	str.w	r11, [sp]                       @ 4-byte Spill
	.loc	3 72 46                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:72:46
	it	ne
	ldrne.w	r11, [r0, #200]
	ldrd	r5, r3, [r7, #8]
	@DEBUG_VALUE: shift_eval:Y <- undef
	@DEBUG_VALUE: shift_eval:dec <- undef
	@DEBUG_VALUE: shift_eval:ns <- undef
	@DEBUG_VALUE: shift_eval:w0 <- undef
	@DEBUG_VALUE: shift_eval:w1 <- undef
	@DEBUG_VALUE: shift_eval:w2 <- undef
	@DEBUG_VALUE: shift_eval:w3 <- undef
.Ltmp441:
	@DEBUG_VALUE: shift_eval:k1 <- $r11
	@DEBUG_VALUE: shift_eval:ar0 <- 0.000000e+00
	@DEBUG_VALUE: shift_eval:ai0 <- 0.000000e+00
	@DEBUG_VALUE: shift_eval:ar1 <- 0.000000e+00
	@DEBUG_VALUE: shift_eval:ai1 <- 0.000000e+00
	@DEBUG_VALUE: shift_eval:k <- $r6
	.loc	3 74 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:74:5
	cmp	r6, r11
	bge.w	.LBB3_24
.Ltmp442:
@ %bb.1:
	@DEBUG_VALUE: shift_eval:k <- $r6
	@DEBUG_VALUE: shift_eval:ai1 <- 0.000000e+00
	@DEBUG_VALUE: shift_eval:ar1 <- 0.000000e+00
	@DEBUG_VALUE: shift_eval:ai0 <- 0.000000e+00
	@DEBUG_VALUE: shift_eval:ar0 <- 0.000000e+00
	@DEBUG_VALUE: shift_eval:k1 <- $r11
	@DEBUG_VALUE: shift_eval:k0 <- $r6
	@DEBUG_VALUE: shift_eval:out <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: shift_eval:Si <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: shift_eval:Sr <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: shift_eval:ref <- $r2
	@DEBUG_VALUE: shift_eval:sh <- $r1
	@DEBUG_VALUE: shift_eval:c <- $r0
	.loc	3 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:5
	ldr	r3, [r0, #44]
.Ltmp443:
	@DEBUG_VALUE: shift_eval:dec <- $r3
	ldr	r4, [r1, #16]
	ldr.w	r12, [r0, #292]
.Ltmp444:
	@DEBUG_VALUE: shift_eval:Y <- $r12
	vldr	s8, .LCPI3_1
	.loc	3 74 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:74:5
	mla	r5, r6, r3, r4
	lsl.w	r8, r6, #3
	vmov.f32	s14, s8
	vmov.f32	s10, s8
	vmov.f32	s1, s8
	vmov.f32	s12, s8
	ldr.w	r10, [r0, #192]
.Ltmp445:
	@DEBUG_VALUE: shift_eval:ns <- $r10
	@DEBUG_VALUE: shift_eval:w0 <- undef
	@DEBUG_VALUE: shift_eval:w1 <- undef
	@DEBUG_VALUE: shift_eval:w2 <- undef
	@DEBUG_VALUE: shift_eval:w3 <- undef
	add.w	r8, r8, #4
	ldr	r0, [sp, #4]                    @ 4-byte Reload
.Ltmp446:
	@DEBUG_VALUE: shift_eval:c <- [DW_OP_LLVM_entry_value 1] $r0
	add.w	r12, r12, r5, lsl #3
.Ltmp447:
	.loc	3 0 5 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:5
	vldr	s0, [r1]
.Ltmp448:
	@DEBUG_VALUE: shift_eval:w0 <- $s0
	vldr	s2, [r1, #4]
.Ltmp449:
	@DEBUG_VALUE: shift_eval:w1 <- $s2
	vldr	s4, [r1, #8]
.Ltmp450:
	@DEBUG_VALUE: shift_eval:w2 <- $s4
	vldr	s6, [r1, #12]
.Ltmp451:
	@DEBUG_VALUE: shift_eval:w3 <- $s6
	@DEBUG_VALUE: shift_eval:k <- $r6
	.loc	3 74 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:74:5
	add.w	r4, r0, r8
	add	r2, r8
.Ltmp452:
	@DEBUG_VALUE: shift_eval:ref <- [DW_OP_LLVM_entry_value 1] $r2
	add.w	r12, r12, #8
	lsl.w	r8, r3, #3
	b	.LBB3_4
.Ltmp453:
	.loc	3 0 5                           @ :0:5
.Ltmp454:
	.p2align	3
.LBB3_2:                                @   in Loop: Header=BB3_4 Depth=1
	@DEBUG_VALUE: rr <- $s11
	@DEBUG_VALUE: ri <- $s9
	@DEBUG_VALUE: yi <- $s5
	@DEBUG_VALUE: shift_eval:ai1 <- $s12
	@DEBUG_VALUE: shift_eval:ar1 <- $s1
	@DEBUG_VALUE: shift_eval:ai0 <- $s10
	@DEBUG_VALUE: shift_eval:ar0 <- $s14
	@DEBUG_VALUE: shift_eval:ref <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: shift_eval:w3 <- $s6
	@DEBUG_VALUE: shift_eval:w2 <- $s4
	@DEBUG_VALUE: shift_eval:w1 <- $s2
	@DEBUG_VALUE: shift_eval:w0 <- $s0
	@DEBUG_VALUE: shift_eval:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: shift_eval:ns <- $r10
	@DEBUG_VALUE: shift_eval:dec <- $r3
	@DEBUG_VALUE: shift_eval:k <- $r6
	@DEBUG_VALUE: shift_eval:k1 <- $r11
	@DEBUG_VALUE: shift_eval:out <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: shift_eval:Si <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: shift_eval:Sr <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: shift_eval:sh <- $r1
	.loc	3 93 30 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:93:30
	vadd.f32	s14, s14, s7
.Ltmp455:
	@DEBUG_VALUE: shift_eval:ar0 <- $s14
	.loc	3 93 56                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:93:56
	vadd.f32	s10, s10, s3
.Ltmp456:
	@DEBUG_VALUE: shift_eval:ai0 <- $s10
.LBB3_3:                                @   in Loop: Header=BB3_4 Depth=1
	@DEBUG_VALUE: shift_eval:ai1 <- $s12
	@DEBUG_VALUE: shift_eval:ar1 <- $s1
	@DEBUG_VALUE: shift_eval:ai0 <- $s10
	@DEBUG_VALUE: shift_eval:ar0 <- $s14
	@DEBUG_VALUE: shift_eval:ref <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: shift_eval:w3 <- $s6
	@DEBUG_VALUE: shift_eval:w2 <- $s4
	@DEBUG_VALUE: shift_eval:w1 <- $s2
	@DEBUG_VALUE: shift_eval:w0 <- $s0
	@DEBUG_VALUE: shift_eval:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: shift_eval:ns <- $r10
	@DEBUG_VALUE: shift_eval:dec <- $r3
	@DEBUG_VALUE: shift_eval:k <- $r6
	@DEBUG_VALUE: shift_eval:k1 <- $r11
	@DEBUG_VALUE: shift_eval:out <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: shift_eval:Si <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: shift_eval:Sr <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: shift_eval:sh <- $r1
	@DEBUG_VALUE: shift_eval:ar0 <- $s14
	@DEBUG_VALUE: shift_eval:ai0 <- $s10
	@DEBUG_VALUE: shift_eval:ar1 <- $s1
	@DEBUG_VALUE: shift_eval:ai1 <- $s12
	.loc	3 74 27                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:74:27
	adds	r6, #1
.Ltmp457:
	@DEBUG_VALUE: shift_eval:k <- $r6
	.loc	3 74 20                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:74:20
	adds	r4, #8
	adds	r2, #8
.Ltmp458:
	.loc	3 74 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:74:5
	cmp	r11, r6
.Ltmp459:
	.loc	3 74 20                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:74:20
	add	r5, r3
	add	r12, r8
.Ltmp460:
	.loc	3 74 5                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:74:5
	beq.w	.LBB3_25
.Ltmp461:
.LBB3_4:                                @ =>This Inner Loop Header: Depth=1
	@DEBUG_VALUE: shift_eval:ref <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: shift_eval:w3 <- $s6
	@DEBUG_VALUE: shift_eval:w2 <- $s4
	@DEBUG_VALUE: shift_eval:w1 <- $s2
	@DEBUG_VALUE: shift_eval:w0 <- $s0
	@DEBUG_VALUE: shift_eval:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: shift_eval:ns <- $r10
	@DEBUG_VALUE: shift_eval:dec <- $r3
	@DEBUG_VALUE: shift_eval:k <- $r6
	@DEBUG_VALUE: shift_eval:k1 <- $r11
	@DEBUG_VALUE: shift_eval:out <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: shift_eval:Si <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: shift_eval:Sr <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: shift_eval:sh <- $r1
	@DEBUG_VALUE: shift_eval:ar0 <- $s14
	@DEBUG_VALUE: shift_eval:ai0 <- $s10
	@DEBUG_VALUE: shift_eval:ar1 <- $s1
	@DEBUG_VALUE: shift_eval:ai1 <- $s12
	@DEBUG_VALUE: shift_eval:k <- $r6
	@DEBUG_VALUE: b <- [DW_OP_LLVM_arg 0, DW_OP_LLVM_arg 0, DW_OP_LLVM_arg 0, DW_OP_mul, DW_OP_plus, DW_OP_stack_value] undef
	.loc	3 77 20                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:77:20
	cmp	r5, #1
	add.w	r9, r5, #2
	blt	.LBB3_7
.Ltmp462:
@ %bb.5:                                @   in Loop: Header=BB3_4 Depth=1
	@DEBUG_VALUE: shift_eval:ai1 <- $s12
	@DEBUG_VALUE: shift_eval:ar1 <- $s1
	@DEBUG_VALUE: shift_eval:ai0 <- $s10
	@DEBUG_VALUE: shift_eval:ar0 <- $s14
	@DEBUG_VALUE: shift_eval:ref <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: shift_eval:w3 <- $s6
	@DEBUG_VALUE: shift_eval:w2 <- $s4
	@DEBUG_VALUE: shift_eval:w1 <- $s2
	@DEBUG_VALUE: shift_eval:w0 <- $s0
	@DEBUG_VALUE: shift_eval:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: shift_eval:ns <- $r10
	@DEBUG_VALUE: shift_eval:dec <- $r3
	@DEBUG_VALUE: shift_eval:k <- $r6
	@DEBUG_VALUE: shift_eval:k1 <- $r11
	@DEBUG_VALUE: shift_eval:out <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: shift_eval:Si <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: shift_eval:Sr <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: shift_eval:sh <- $r1
	.loc	3 77 20                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:77:20
	cmp	r9, r10
	bge	.LBB3_7
.Ltmp463:
@ %bb.6:                                @   in Loop: Header=BB3_4 Depth=1
	@DEBUG_VALUE: shift_eval:ai1 <- $s12
	@DEBUG_VALUE: shift_eval:ar1 <- $s1
	@DEBUG_VALUE: shift_eval:ai0 <- $s10
	@DEBUG_VALUE: shift_eval:ar0 <- $s14
	@DEBUG_VALUE: shift_eval:ref <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: shift_eval:w3 <- $s6
	@DEBUG_VALUE: shift_eval:w2 <- $s4
	@DEBUG_VALUE: shift_eval:w1 <- $s2
	@DEBUG_VALUE: shift_eval:w0 <- $s0
	@DEBUG_VALUE: shift_eval:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: shift_eval:ns <- $r10
	@DEBUG_VALUE: shift_eval:dec <- $r3
	@DEBUG_VALUE: shift_eval:k <- $r6
	@DEBUG_VALUE: shift_eval:k1 <- $r11
	@DEBUG_VALUE: shift_eval:out <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: shift_eval:Si <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: shift_eval:Sr <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: shift_eval:sh <- $r1
	@DEBUG_VALUE: p <- [DW_OP_LLVM_arg 0, DW_OP_LLVM_arg 0, DW_OP_LLVM_arg 0, DW_OP_LLVM_arg 0, DW_OP_mul, DW_OP_plus, DW_OP_constu 3, DW_OP_shl, DW_OP_plus, DW_OP_constu 8, DW_OP_minus, DW_OP_stack_value] undef
	.loc	3 79 35 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:79:35
	vldr	s3, [r12, #-8]
	.loc	3 80 23                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:80:23
	vldr	s7, [r12, #-12]
	.loc	3 79 33                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:79:33
	vmul.f32	s3, s2, s3
	.loc	3 79 23                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:79:23
	vldr	s5, [r12, #-16]
	.loc	3 79 28                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:79:28
	vfma.f32	s3, s0, s5
	.loc	3 80 35                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:80:35
	vldr	s5, [r12, #-4]
	.loc	3 80 33                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:80:33
	vmul.f32	s5, s2, s5
	.loc	3 80 28                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:80:28
	vfma.f32	s5, s0, s7
	.loc	3 79 47                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:79:47
	vldr	s7, [r12]
	.loc	3 79 40                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:79:40
	vfma.f32	s3, s4, s7
	.loc	3 80 47                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:80:47
	vldr	s7, [r12, #4]
	.loc	3 80 40                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:80:40
	vfma.f32	s5, s4, s7
	.loc	3 79 59 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:79:59
	vldr	s7, [r12, #8]
	.loc	3 79 52 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:79:52
	vfma.f32	s3, s6, s7
.Ltmp464:
	@DEBUG_VALUE: yr <- $s3
	.loc	3 80 59 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:80:59
	vldr	s7, [r12, #12]
	.loc	3 80 52 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:80:52
	vfma.f32	s5, s6, s7
.Ltmp465:
	@DEBUG_VALUE: yi <- $s5
	.loc	3 81 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:81:9
	b	.LBB3_20
.Ltmp466:
	.loc	3 0 9                           @ :0:9
.Ltmp467:
	.p2align	3
.LBB3_7:                                @   in Loop: Header=BB3_4 Depth=1
	@DEBUG_VALUE: shift_eval:ai1 <- $s12
	@DEBUG_VALUE: shift_eval:ar1 <- $s1
	@DEBUG_VALUE: shift_eval:ai0 <- $s10
	@DEBUG_VALUE: shift_eval:ar0 <- $s14
	@DEBUG_VALUE: shift_eval:ref <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: shift_eval:w3 <- $s6
	@DEBUG_VALUE: shift_eval:w2 <- $s4
	@DEBUG_VALUE: shift_eval:w1 <- $s2
	@DEBUG_VALUE: shift_eval:w0 <- $s0
	@DEBUG_VALUE: shift_eval:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: shift_eval:ns <- $r10
	@DEBUG_VALUE: shift_eval:dec <- $r3
	@DEBUG_VALUE: shift_eval:k <- $r6
	@DEBUG_VALUE: shift_eval:k1 <- $r11
	@DEBUG_VALUE: shift_eval:out <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: shift_eval:Si <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: shift_eval:Sr <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: shift_eval:sh <- $r1
	@DEBUG_VALUE: o <- 0
	@DEBUG_VALUE: yi <- 0.000000e+00
	@DEBUG_VALUE: yr <- 0.000000e+00
	@DEBUG_VALUE: ii <- [DW_OP_LLVM_arg 0, DW_OP_LLVM_arg 0, DW_OP_LLVM_arg 0, DW_OP_mul, DW_OP_plus, DW_OP_constu 1, DW_OP_minus, DW_OP_stack_value] undef
	vmov.f32	s3, s8
	vmov.f32	s5, s8
.Ltmp468:
	.loc	3 86 29 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:86:29
	cmp	r5, #1
	blt	.LBB3_10
.Ltmp469:
@ %bb.8:                                @   in Loop: Header=BB3_4 Depth=1
	@DEBUG_VALUE: yr <- 0.000000e+00
	@DEBUG_VALUE: yi <- 0.000000e+00
	@DEBUG_VALUE: o <- 0
	@DEBUG_VALUE: shift_eval:ai1 <- $s12
	@DEBUG_VALUE: shift_eval:ar1 <- $s1
	@DEBUG_VALUE: shift_eval:ai0 <- $s10
	@DEBUG_VALUE: shift_eval:ar0 <- $s14
	@DEBUG_VALUE: shift_eval:ref <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: shift_eval:w3 <- $s6
	@DEBUG_VALUE: shift_eval:w2 <- $s4
	@DEBUG_VALUE: shift_eval:w1 <- $s2
	@DEBUG_VALUE: shift_eval:w0 <- $s0
	@DEBUG_VALUE: shift_eval:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: shift_eval:ns <- $r10
	@DEBUG_VALUE: shift_eval:dec <- $r3
	@DEBUG_VALUE: shift_eval:k <- $r6
	@DEBUG_VALUE: shift_eval:k1 <- $r11
	@DEBUG_VALUE: shift_eval:out <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: shift_eval:Si <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: shift_eval:Sr <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: shift_eval:sh <- $r1
	.loc	3 0 29 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:29
	vmov.f32	s3, s8
	vmov.f32	s5, s8
	.loc	3 86 29 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:86:29
	cmp	r5, r10
	bgt	.LBB3_10
.Ltmp470:
@ %bb.9:                                @   in Loop: Header=BB3_4 Depth=1
	@DEBUG_VALUE: yr <- 0.000000e+00
	@DEBUG_VALUE: yi <- 0.000000e+00
	@DEBUG_VALUE: o <- 0
	@DEBUG_VALUE: shift_eval:ai1 <- $s12
	@DEBUG_VALUE: shift_eval:ar1 <- $s1
	@DEBUG_VALUE: shift_eval:ai0 <- $s10
	@DEBUG_VALUE: shift_eval:ar0 <- $s14
	@DEBUG_VALUE: shift_eval:ref <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: shift_eval:w3 <- $s6
	@DEBUG_VALUE: shift_eval:w2 <- $s4
	@DEBUG_VALUE: shift_eval:w1 <- $s2
	@DEBUG_VALUE: shift_eval:w0 <- $s0
	@DEBUG_VALUE: shift_eval:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: shift_eval:ns <- $r10
	@DEBUG_VALUE: shift_eval:dec <- $r3
	@DEBUG_VALUE: shift_eval:k <- $r6
	@DEBUG_VALUE: shift_eval:k1 <- $r11
	@DEBUG_VALUE: shift_eval:out <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: shift_eval:Si <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: shift_eval:Sr <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: shift_eval:sh <- $r1
	@DEBUG_VALUE: ii <- [DW_OP_LLVM_arg 0, DW_OP_LLVM_arg 0, DW_OP_LLVM_arg 0, DW_OP_mul, DW_OP_plus, DW_OP_constu 1, DW_OP_minus, DW_OP_stack_value] undef
	.loc	3 86 49                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:86:49
	vldr	s7, [r1]
	.loc	3 86 60 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:86:60
	vldr	s5, [r12, #-16]
	.loc	3 86 46                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:86:46
	vmov.f32	s3, s8
	.loc	3 86 88                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:86:88
	vldr	s9, [r12, #-12]
	.loc	3 86 46                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:86:46
	vfma.f32	s3, s7, s5
.Ltmp471:
	@DEBUG_VALUE: yr <- $s3
	.loc	3 86 74 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:86:74
	vmov.f32	s5, s8
	vfma.f32	s5, s7, s9
.Ltmp472:
	@DEBUG_VALUE: yi <- $s5
.LBB3_10:                               @   in Loop: Header=BB3_4 Depth=1
	@DEBUG_VALUE: o <- 0
	@DEBUG_VALUE: shift_eval:ai1 <- $s12
	@DEBUG_VALUE: shift_eval:ar1 <- $s1
	@DEBUG_VALUE: shift_eval:ai0 <- $s10
	@DEBUG_VALUE: shift_eval:ar0 <- $s14
	@DEBUG_VALUE: shift_eval:ref <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: shift_eval:w3 <- $s6
	@DEBUG_VALUE: shift_eval:w2 <- $s4
	@DEBUG_VALUE: shift_eval:w1 <- $s2
	@DEBUG_VALUE: shift_eval:w0 <- $s0
	@DEBUG_VALUE: shift_eval:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: shift_eval:ns <- $r10
	@DEBUG_VALUE: shift_eval:dec <- $r3
	@DEBUG_VALUE: shift_eval:k <- $r6
	@DEBUG_VALUE: shift_eval:k1 <- $r11
	@DEBUG_VALUE: shift_eval:out <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: shift_eval:Si <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: shift_eval:Sr <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: shift_eval:sh <- $r1
	@DEBUG_VALUE: o <- 1
	@DEBUG_VALUE: yi <- $s5
	@DEBUG_VALUE: yr <- $s3
	@DEBUG_VALUE: ii <- [DW_OP_LLVM_arg 0, DW_OP_LLVM_arg 0, DW_OP_LLVM_arg 0, DW_OP_mul, DW_OP_plus, DW_OP_stack_value] undef
	.loc	3 86 29                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:86:29
	cmp	r5, #0
	bmi	.LBB3_13
.Ltmp473:
@ %bb.11:                               @   in Loop: Header=BB3_4 Depth=1
	@DEBUG_VALUE: o <- 1
	@DEBUG_VALUE: yi <- $s5
	@DEBUG_VALUE: yr <- $s3
	@DEBUG_VALUE: shift_eval:ai1 <- $s12
	@DEBUG_VALUE: shift_eval:ar1 <- $s1
	@DEBUG_VALUE: shift_eval:ai0 <- $s10
	@DEBUG_VALUE: shift_eval:ar0 <- $s14
	@DEBUG_VALUE: shift_eval:ref <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: shift_eval:w3 <- $s6
	@DEBUG_VALUE: shift_eval:w2 <- $s4
	@DEBUG_VALUE: shift_eval:w1 <- $s2
	@DEBUG_VALUE: shift_eval:w0 <- $s0
	@DEBUG_VALUE: shift_eval:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: shift_eval:ns <- $r10
	@DEBUG_VALUE: shift_eval:dec <- $r3
	@DEBUG_VALUE: shift_eval:k <- $r6
	@DEBUG_VALUE: shift_eval:k1 <- $r11
	@DEBUG_VALUE: shift_eval:out <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: shift_eval:Si <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: shift_eval:Sr <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: shift_eval:sh <- $r1
	.loc	3 86 29                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:86:29
	cmp	r5, r10
	bge	.LBB3_13
.Ltmp474:
@ %bb.12:                               @   in Loop: Header=BB3_4 Depth=1
	@DEBUG_VALUE: o <- 1
	@DEBUG_VALUE: yi <- $s5
	@DEBUG_VALUE: yr <- $s3
	@DEBUG_VALUE: shift_eval:ai1 <- $s12
	@DEBUG_VALUE: shift_eval:ar1 <- $s1
	@DEBUG_VALUE: shift_eval:ai0 <- $s10
	@DEBUG_VALUE: shift_eval:ar0 <- $s14
	@DEBUG_VALUE: shift_eval:ref <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: shift_eval:w3 <- $s6
	@DEBUG_VALUE: shift_eval:w2 <- $s4
	@DEBUG_VALUE: shift_eval:w1 <- $s2
	@DEBUG_VALUE: shift_eval:w0 <- $s0
	@DEBUG_VALUE: shift_eval:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: shift_eval:ns <- $r10
	@DEBUG_VALUE: shift_eval:dec <- $r3
	@DEBUG_VALUE: shift_eval:k <- $r6
	@DEBUG_VALUE: shift_eval:k1 <- $r11
	@DEBUG_VALUE: shift_eval:out <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: shift_eval:Si <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: shift_eval:Sr <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: shift_eval:sh <- $r1
	.loc	3 86 49                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:86:49
	vldr	s7, [r1, #4]
	.loc	3 86 60 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:86:60
	vldr	s9, [r12, #-8]
	.loc	3 86 88                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:86:88
	vldr	s11, [r12, #-4]
	.loc	3 86 46                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:86:46
	vfma.f32	s3, s7, s9
.Ltmp475:
	@DEBUG_VALUE: yr <- $s3
	.loc	3 86 74 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:86:74
	vfma.f32	s5, s7, s11
.Ltmp476:
	@DEBUG_VALUE: yi <- $s5
.LBB3_13:                               @   in Loop: Header=BB3_4 Depth=1
	@DEBUG_VALUE: o <- 1
	@DEBUG_VALUE: yi <- $s5
	@DEBUG_VALUE: yr <- $s3
	@DEBUG_VALUE: shift_eval:ai1 <- $s12
	@DEBUG_VALUE: shift_eval:ar1 <- $s1
	@DEBUG_VALUE: shift_eval:ai0 <- $s10
	@DEBUG_VALUE: shift_eval:ar0 <- $s14
	@DEBUG_VALUE: shift_eval:ref <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: shift_eval:w3 <- $s6
	@DEBUG_VALUE: shift_eval:w2 <- $s4
	@DEBUG_VALUE: shift_eval:w1 <- $s2
	@DEBUG_VALUE: shift_eval:w0 <- $s0
	@DEBUG_VALUE: shift_eval:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: shift_eval:ns <- $r10
	@DEBUG_VALUE: shift_eval:dec <- $r3
	@DEBUG_VALUE: shift_eval:k <- $r6
	@DEBUG_VALUE: shift_eval:k1 <- $r11
	@DEBUG_VALUE: shift_eval:out <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: shift_eval:Si <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: shift_eval:Sr <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: shift_eval:sh <- $r1
	@DEBUG_VALUE: o <- 2
	@DEBUG_VALUE: yi <- $s5
	@DEBUG_VALUE: yr <- $s3
	@DEBUG_VALUE: ii <- [DW_OP_LLVM_arg 0, DW_OP_LLVM_arg 0, DW_OP_LLVM_arg 0, DW_OP_mul, DW_OP_plus, DW_OP_plus_uconst 1, DW_OP_stack_value] undef
	.loc	3 86 29                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:86:29
	cmp.w	r5, #-1
	blt	.LBB3_17
.Ltmp477:
@ %bb.14:                               @   in Loop: Header=BB3_4 Depth=1
	@DEBUG_VALUE: o <- 2
	@DEBUG_VALUE: yi <- $s5
	@DEBUG_VALUE: yr <- $s3
	@DEBUG_VALUE: shift_eval:ai1 <- $s12
	@DEBUG_VALUE: shift_eval:ar1 <- $s1
	@DEBUG_VALUE: shift_eval:ai0 <- $s10
	@DEBUG_VALUE: shift_eval:ar0 <- $s14
	@DEBUG_VALUE: shift_eval:ref <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: shift_eval:w3 <- $s6
	@DEBUG_VALUE: shift_eval:w2 <- $s4
	@DEBUG_VALUE: shift_eval:w1 <- $s2
	@DEBUG_VALUE: shift_eval:w0 <- $s0
	@DEBUG_VALUE: shift_eval:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: shift_eval:ns <- $r10
	@DEBUG_VALUE: shift_eval:dec <- $r3
	@DEBUG_VALUE: shift_eval:k <- $r6
	@DEBUG_VALUE: shift_eval:k1 <- $r11
	@DEBUG_VALUE: shift_eval:out <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: shift_eval:Si <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: shift_eval:Sr <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: shift_eval:sh <- $r1
	.loc	3 0 29 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:29
	mov	r0, lr
	.loc	3 86 0 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:86
	add.w	lr, r5, #1
	.loc	3 86 29 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:86:29
	cmp	lr, r10
	bge	.LBB3_16
.Ltmp478:
@ %bb.15:                               @   in Loop: Header=BB3_4 Depth=1
	@DEBUG_VALUE: o <- 2
	@DEBUG_VALUE: yi <- $s5
	@DEBUG_VALUE: yr <- $s3
	@DEBUG_VALUE: shift_eval:ai1 <- $s12
	@DEBUG_VALUE: shift_eval:ar1 <- $s1
	@DEBUG_VALUE: shift_eval:ai0 <- $s10
	@DEBUG_VALUE: shift_eval:ar0 <- $s14
	@DEBUG_VALUE: shift_eval:ref <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: shift_eval:w3 <- $s6
	@DEBUG_VALUE: shift_eval:w2 <- $s4
	@DEBUG_VALUE: shift_eval:w1 <- $s2
	@DEBUG_VALUE: shift_eval:w0 <- $s0
	@DEBUG_VALUE: shift_eval:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: shift_eval:ns <- $r10
	@DEBUG_VALUE: shift_eval:dec <- $r3
	@DEBUG_VALUE: shift_eval:k <- $r6
	@DEBUG_VALUE: shift_eval:k1 <- $r11
	@DEBUG_VALUE: shift_eval:out <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: shift_eval:Si <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: shift_eval:Sr <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: shift_eval:sh <- $r1
	.loc	3 86 49 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:86:49
	vldr	s7, [r1, #8]
	.loc	3 86 60 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:86:60
	vldr	s9, [r12]
	.loc	3 86 88                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:86:88
	vldr	s11, [r12, #4]
	.loc	3 86 46                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:86:46
	vfma.f32	s3, s7, s9
.Ltmp479:
	@DEBUG_VALUE: yr <- $s3
	.loc	3 86 74 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:86:74
	vfma.f32	s5, s7, s11
.Ltmp480:
	@DEBUG_VALUE: yi <- $s5
.LBB3_16:                               @   in Loop: Header=BB3_4 Depth=1
	@DEBUG_VALUE: o <- 2
	@DEBUG_VALUE: yi <- $s5
	@DEBUG_VALUE: yr <- $s3
	@DEBUG_VALUE: shift_eval:ai1 <- $s12
	@DEBUG_VALUE: shift_eval:ar1 <- $s1
	@DEBUG_VALUE: shift_eval:ai0 <- $s10
	@DEBUG_VALUE: shift_eval:ar0 <- $s14
	@DEBUG_VALUE: shift_eval:ref <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: shift_eval:w3 <- $s6
	@DEBUG_VALUE: shift_eval:w2 <- $s4
	@DEBUG_VALUE: shift_eval:w1 <- $s2
	@DEBUG_VALUE: shift_eval:w0 <- $s0
	@DEBUG_VALUE: shift_eval:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: shift_eval:ns <- $r10
	@DEBUG_VALUE: shift_eval:dec <- $r3
	@DEBUG_VALUE: shift_eval:k <- $r6
	@DEBUG_VALUE: shift_eval:k1 <- $r11
	@DEBUG_VALUE: shift_eval:out <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: shift_eval:Si <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: shift_eval:Sr <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: shift_eval:sh <- $r1
	.loc	3 0 74 is_stmt 0                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:74
	mov	lr, r0
.Ltmp481:
.LBB3_17:                               @   in Loop: Header=BB3_4 Depth=1
	@DEBUG_VALUE: o <- 2
	@DEBUG_VALUE: yi <- $s5
	@DEBUG_VALUE: yr <- $s3
	@DEBUG_VALUE: shift_eval:ai1 <- $s12
	@DEBUG_VALUE: shift_eval:ar1 <- $s1
	@DEBUG_VALUE: shift_eval:ai0 <- $s10
	@DEBUG_VALUE: shift_eval:ar0 <- $s14
	@DEBUG_VALUE: shift_eval:ref <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: shift_eval:w3 <- $s6
	@DEBUG_VALUE: shift_eval:w2 <- $s4
	@DEBUG_VALUE: shift_eval:w1 <- $s2
	@DEBUG_VALUE: shift_eval:w0 <- $s0
	@DEBUG_VALUE: shift_eval:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: shift_eval:ns <- $r10
	@DEBUG_VALUE: shift_eval:dec <- $r3
	@DEBUG_VALUE: shift_eval:k <- $r6
	@DEBUG_VALUE: shift_eval:k1 <- $r11
	@DEBUG_VALUE: shift_eval:out <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: shift_eval:Si <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: shift_eval:Sr <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: shift_eval:sh <- $r1
	@DEBUG_VALUE: o <- 3
	@DEBUG_VALUE: yi <- $s5
	@DEBUG_VALUE: yr <- $s3
	@DEBUG_VALUE: ii <- [DW_OP_LLVM_arg 0, DW_OP_LLVM_arg 0, DW_OP_LLVM_arg 0, DW_OP_mul, DW_OP_plus, DW_OP_plus_uconst 2, DW_OP_stack_value] undef
	.loc	3 86 29 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:86:29
	cmn.w	r5, #2
	blt	.LBB3_20
.Ltmp482:
@ %bb.18:                               @   in Loop: Header=BB3_4 Depth=1
	@DEBUG_VALUE: o <- 3
	@DEBUG_VALUE: yi <- $s5
	@DEBUG_VALUE: yr <- $s3
	@DEBUG_VALUE: shift_eval:ai1 <- $s12
	@DEBUG_VALUE: shift_eval:ar1 <- $s1
	@DEBUG_VALUE: shift_eval:ai0 <- $s10
	@DEBUG_VALUE: shift_eval:ar0 <- $s14
	@DEBUG_VALUE: shift_eval:ref <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: shift_eval:w3 <- $s6
	@DEBUG_VALUE: shift_eval:w2 <- $s4
	@DEBUG_VALUE: shift_eval:w1 <- $s2
	@DEBUG_VALUE: shift_eval:w0 <- $s0
	@DEBUG_VALUE: shift_eval:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: shift_eval:ns <- $r10
	@DEBUG_VALUE: shift_eval:dec <- $r3
	@DEBUG_VALUE: shift_eval:k <- $r6
	@DEBUG_VALUE: shift_eval:k1 <- $r11
	@DEBUG_VALUE: shift_eval:out <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: shift_eval:Si <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: shift_eval:Sr <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: shift_eval:sh <- $r1
	.loc	3 86 29                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:86:29
	cmp	r9, r10
	bge	.LBB3_20
.Ltmp483:
@ %bb.19:                               @   in Loop: Header=BB3_4 Depth=1
	@DEBUG_VALUE: o <- 3
	@DEBUG_VALUE: yi <- $s5
	@DEBUG_VALUE: yr <- $s3
	@DEBUG_VALUE: shift_eval:ai1 <- $s12
	@DEBUG_VALUE: shift_eval:ar1 <- $s1
	@DEBUG_VALUE: shift_eval:ai0 <- $s10
	@DEBUG_VALUE: shift_eval:ar0 <- $s14
	@DEBUG_VALUE: shift_eval:ref <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: shift_eval:w3 <- $s6
	@DEBUG_VALUE: shift_eval:w2 <- $s4
	@DEBUG_VALUE: shift_eval:w1 <- $s2
	@DEBUG_VALUE: shift_eval:w0 <- $s0
	@DEBUG_VALUE: shift_eval:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: shift_eval:ns <- $r10
	@DEBUG_VALUE: shift_eval:dec <- $r3
	@DEBUG_VALUE: shift_eval:k <- $r6
	@DEBUG_VALUE: shift_eval:k1 <- $r11
	@DEBUG_VALUE: shift_eval:out <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: shift_eval:Si <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: shift_eval:Sr <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: shift_eval:sh <- $r1
	.loc	3 86 49                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:86:49
	vldr	s7, [r1, #12]
	.loc	3 86 60 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:86:60
	vldr	s9, [r12, #8]
	.loc	3 86 88                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:86:88
	vldr	s11, [r12, #12]
	.loc	3 86 46                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:86:46
	vfma.f32	s3, s7, s9
.Ltmp484:
	@DEBUG_VALUE: yr <- $s3
	.loc	3 86 74 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:86:74
	vfma.f32	s5, s7, s11
.Ltmp485:
	@DEBUG_VALUE: yi <- $s5
.LBB3_20:                               @   in Loop: Header=BB3_4 Depth=1
	@DEBUG_VALUE: yi <- $s5
	@DEBUG_VALUE: yr <- $s3
	@DEBUG_VALUE: shift_eval:ai1 <- $s12
	@DEBUG_VALUE: shift_eval:ar1 <- $s1
	@DEBUG_VALUE: shift_eval:ai0 <- $s10
	@DEBUG_VALUE: shift_eval:ar0 <- $s14
	@DEBUG_VALUE: shift_eval:ref <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: shift_eval:w3 <- $s6
	@DEBUG_VALUE: shift_eval:w2 <- $s4
	@DEBUG_VALUE: shift_eval:w1 <- $s2
	@DEBUG_VALUE: shift_eval:w0 <- $s0
	@DEBUG_VALUE: shift_eval:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: shift_eval:ns <- $r10
	@DEBUG_VALUE: shift_eval:dec <- $r3
	@DEBUG_VALUE: shift_eval:k <- $r6
	@DEBUG_VALUE: shift_eval:k1 <- $r11
	@DEBUG_VALUE: shift_eval:out <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: shift_eval:Si <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: shift_eval:Sr <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: shift_eval:sh <- $r1
	@DEBUG_VALUE: yi <- $s5
	@DEBUG_VALUE: yr <- $s3
	.loc	3 89 13                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:89:13
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	cmp	r0, #0
.Ltmp486:
	.loc	3 89 31                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:89:31
	itt	ne
	vstrne	s3, [r4, #-4]
	.loc	3 89 52                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:89:52
	vstrne	s5, [r4]
.Ltmp487:
	.loc	3 90 22                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:90:22
	cmp	r6, lr
	blt.w	.LBB3_3
.Ltmp488:
@ %bb.21:                               @   in Loop: Header=BB3_4 Depth=1
	@DEBUG_VALUE: yi <- $s5
	@DEBUG_VALUE: yr <- $s3
	@DEBUG_VALUE: shift_eval:ai1 <- $s12
	@DEBUG_VALUE: shift_eval:ar1 <- $s1
	@DEBUG_VALUE: shift_eval:ai0 <- $s10
	@DEBUG_VALUE: shift_eval:ar0 <- $s14
	@DEBUG_VALUE: shift_eval:ref <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: shift_eval:w3 <- $s6
	@DEBUG_VALUE: shift_eval:w2 <- $s4
	@DEBUG_VALUE: shift_eval:w1 <- $s2
	@DEBUG_VALUE: shift_eval:w0 <- $s0
	@DEBUG_VALUE: shift_eval:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: shift_eval:ns <- $r10
	@DEBUG_VALUE: shift_eval:dec <- $r3
	@DEBUG_VALUE: shift_eval:k <- $r6
	@DEBUG_VALUE: shift_eval:k1 <- $r11
	@DEBUG_VALUE: shift_eval:out <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: shift_eval:Si <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: shift_eval:Sr <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: shift_eval:sh <- $r1
	.loc	3 90 22                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:90:22
	ldr	r0, [sp]                        @ 4-byte Reload
	cmp	r6, r0
	bge.w	.LBB3_3
.Ltmp489:
@ %bb.22:                               @   in Loop: Header=BB3_4 Depth=1
	@DEBUG_VALUE: yi <- $s5
	@DEBUG_VALUE: yr <- $s3
	@DEBUG_VALUE: shift_eval:ai1 <- $s12
	@DEBUG_VALUE: shift_eval:ar1 <- $s1
	@DEBUG_VALUE: shift_eval:ai0 <- $s10
	@DEBUG_VALUE: shift_eval:ar0 <- $s14
	@DEBUG_VALUE: shift_eval:ref <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: shift_eval:w3 <- $s6
	@DEBUG_VALUE: shift_eval:w2 <- $s4
	@DEBUG_VALUE: shift_eval:w1 <- $s2
	@DEBUG_VALUE: shift_eval:w0 <- $s0
	@DEBUG_VALUE: shift_eval:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: shift_eval:ns <- $r10
	@DEBUG_VALUE: shift_eval:dec <- $r3
	@DEBUG_VALUE: shift_eval:k <- $r6
	@DEBUG_VALUE: shift_eval:k1 <- $r11
	@DEBUG_VALUE: shift_eval:out <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: shift_eval:Si <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: shift_eval:Sr <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: shift_eval:sh <- $r1
	@DEBUG_VALUE: ri <- undef
	@DEBUG_VALUE: rr <- undef
	.loc	3 91 43                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:91:43
	vldr	s9, [r2]
.Ltmp490:
	@DEBUG_VALUE: ri <- $s9
	.loc	3 91 26                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:91:26
	vldr	s11, [r2, #-4]
.Ltmp491:
	@DEBUG_VALUE: rr <- $s11
	.loc	3 0 0 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0
	vmul.f32	s7, s5, s9
	.loc	3 92 19 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:92:19
	lsls	r0, r6, #31
	.loc	3 0 0 is_stmt 0                 @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0
	vfma.f32	s7, s3, s11
	vnmul.f32	s3, s9, s3
.Ltmp492:
	vfma.f32	s3, s5, s11
	.loc	3 92 19                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:92:19
	beq.w	.LBB3_2
.Ltmp493:
@ %bb.23:                               @   in Loop: Header=BB3_4 Depth=1
	@DEBUG_VALUE: rr <- $s11
	@DEBUG_VALUE: ri <- $s9
	@DEBUG_VALUE: yi <- $s5
	@DEBUG_VALUE: shift_eval:ai1 <- $s12
	@DEBUG_VALUE: shift_eval:ar1 <- $s1
	@DEBUG_VALUE: shift_eval:ai0 <- $s10
	@DEBUG_VALUE: shift_eval:ar0 <- $s14
	@DEBUG_VALUE: shift_eval:ref <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: shift_eval:w3 <- $s6
	@DEBUG_VALUE: shift_eval:w2 <- $s4
	@DEBUG_VALUE: shift_eval:w1 <- $s2
	@DEBUG_VALUE: shift_eval:w0 <- $s0
	@DEBUG_VALUE: shift_eval:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: shift_eval:ns <- $r10
	@DEBUG_VALUE: shift_eval:dec <- $r3
	@DEBUG_VALUE: shift_eval:k <- $r6
	@DEBUG_VALUE: shift_eval:k1 <- $r11
	@DEBUG_VALUE: shift_eval:out <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: shift_eval:Si <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: shift_eval:Sr <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: shift_eval:sh <- $r1
	.loc	3 92 30 is_stmt 1               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:92:30
	vadd.f32	s1, s1, s7
.Ltmp494:
	@DEBUG_VALUE: shift_eval:ar1 <- $s1
	.loc	3 92 56                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:92:56
	vadd.f32	s12, s12, s3
.Ltmp495:
	@DEBUG_VALUE: shift_eval:ai1 <- $s12
	.loc	3 92 78 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:92:78
	b	.LBB3_3
.Ltmp496:
.LBB3_24:
	@DEBUG_VALUE: shift_eval:k <- $r6
	@DEBUG_VALUE: shift_eval:ai1 <- 0.000000e+00
	@DEBUG_VALUE: shift_eval:ar1 <- 0.000000e+00
	@DEBUG_VALUE: shift_eval:ai0 <- 0.000000e+00
	@DEBUG_VALUE: shift_eval:ar0 <- 0.000000e+00
	@DEBUG_VALUE: shift_eval:k1 <- $r11
	@DEBUG_VALUE: shift_eval:k0 <- $r6
	@DEBUG_VALUE: shift_eval:out <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: shift_eval:Si <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: shift_eval:Sr <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: shift_eval:ref <- $r2
	@DEBUG_VALUE: shift_eval:sh <- $r1
	@DEBUG_VALUE: shift_eval:c <- $r0
	.loc	3 0 78                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:0:78
	vldr	d0, .LCPI3_0
	vmov.f64	d1, d0
	.loc	3 74 5 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:74:5
	b	.LBB3_26
.Ltmp497:
.LBB3_25:
	@DEBUG_VALUE: shift_eval:ai1 <- $s12
	@DEBUG_VALUE: shift_eval:ar1 <- $s1
	@DEBUG_VALUE: shift_eval:ai0 <- $s10
	@DEBUG_VALUE: shift_eval:ar0 <- $s14
	@DEBUG_VALUE: shift_eval:ref <- [DW_OP_LLVM_entry_value 1] $r2
	@DEBUG_VALUE: shift_eval:w3 <- $s6
	@DEBUG_VALUE: shift_eval:w2 <- $s4
	@DEBUG_VALUE: shift_eval:w1 <- $s2
	@DEBUG_VALUE: shift_eval:w0 <- $s0
	@DEBUG_VALUE: shift_eval:c <- [DW_OP_LLVM_entry_value 1] $r0
	@DEBUG_VALUE: shift_eval:ns <- $r10
	@DEBUG_VALUE: shift_eval:dec <- $r3
	@DEBUG_VALUE: shift_eval:k <- $r6
	@DEBUG_VALUE: shift_eval:k1 <- $r11
	@DEBUG_VALUE: shift_eval:out <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: shift_eval:Si <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: shift_eval:Sr <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: shift_eval:sh <- $r1
	.loc	3 96 11 is_stmt 0               @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:96:11
	vcvt.f64.f32	d1, s14
.Ltmp498:
	.loc	3 96 25                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:96:25
	vcvt.f64.f32	d0, s1
.Ltmp499:
	.loc	3 97 11                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:97:11
	vcvt.f64.f32	d2, s10
.Ltmp500:
	.loc	3 97 25                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:97:25
	vcvt.f64.f32	d3, s12
.Ltmp501:
	.loc	3 96 11                         @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:96:11
	vadd.f64	d0, d0, d1
	ldrd	r5, r3, [r7, #8]
.Ltmp502:
	vadd.f64	d1, d3, d2
.Ltmp503:
.LBB3_26:
	@DEBUG_VALUE: shift_eval:k <- $r6
	@DEBUG_VALUE: shift_eval:k1 <- $r11
	@DEBUG_VALUE: shift_eval:out <- [DW_OP_plus_uconst 4] [$sp+0]
	@DEBUG_VALUE: shift_eval:Si <- [DW_OP_plus_uconst 12] [$r7+0]
	@DEBUG_VALUE: shift_eval:Sr <- [DW_OP_plus_uconst 8] [$r7+0]
	@DEBUG_VALUE: shift_eval:sh <- $r1
	.loc	3 96 9 is_stmt 1                @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:96:9
	vstr	d0, [r5]
	.loc	3 97 9                          @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:97:9
	vstr	d1, [r3]
	.loc	3 98 1 epilogue_begin           @ D:\1\work\dev\fibroscan\cwmwfe\rf_modulus\c\core\te_rf.c:98:1
	add	sp, #8
.Ltmp504:
	pop.w	{r8, r9, r10, r11}
.Ltmp505:
	pop	{r4, r5, r6, r7, pc}
.Ltmp506:
	.loc	3 0 1 is_stmt 0                 @ :0:1
.Ltmp507:
	.p2align	3
@ %bb.27:
.LCPI3_0:
	.long	0                               @ double 0
	.long	0
.LCPI3_1:
	.long	0x00000000                      @ float 0
.Lfunc_end3:
	.size	shift_eval, .Lfunc_end3-shift_eval
	.cfi_endproc
	.fnend
                                        @ -- End function
	.section	.debug_loc,"",%progbits
.Ldebug_loc0:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Lfunc_begin0-.Lfunc_begin0
	.long	.Ltmp0-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp0-.Lfunc_begin0
	.long	.Ltmp160-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	91                              @ DW_OP_reg11
	.long	.Ltmp161-.Lfunc_begin0
	.long	.Ltmp259-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	91                              @ DW_OP_reg11
	.long	.Ltmp259-.Lfunc_begin0
	.long	.Ltmp260-.Lfunc_begin0
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	80                              @ DW_OP_reg0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp260-.Lfunc_begin0
	.long	.Ltmp327-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	91                              @ DW_OP_reg11
	.long	0
	.long	0
.Ldebug_loc1:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Lfunc_begin0-.Lfunc_begin0
	.long	.Ltmp1-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp1-.Lfunc_begin0
	.long	.Ltmp44-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	88                              @ DW_OP_reg8
	.long	.Ltmp44-.Lfunc_begin0
	.long	.Ltmp103-.Lfunc_begin0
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
	.long	.Ltmp2-.Lfunc_begin0
	.long	.Ltmp3-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp3-.Lfunc_begin0
	.long	.Ltmp160-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	12                              @ 12
	.long	.Ltmp161-.Lfunc_begin0
	.long	.Ltmp258-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	12                              @ 12
	.long	.Ltmp260-.Lfunc_begin0
	.long	.Ltmp327-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	12                              @ 12
	.long	0
	.long	0
.Ldebug_loc3:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp4-.Lfunc_begin0
	.long	.Ltmp5-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp5-.Lfunc_begin0
	.long	.Ltmp160-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	8                               @ 8
	.long	.Ltmp161-.Lfunc_begin0
	.long	.Ltmp258-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	8                               @ 8
	.long	.Ltmp260-.Lfunc_begin0
	.long	.Ltmp327-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	8                               @ 8
	.long	0
	.long	0
.Ldebug_loc4:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp6-.Lfunc_begin0
	.long	.Ltmp7-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp7-.Lfunc_begin0
	.long	.Ltmp160-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	20                              @ 20
	.long	.Ltmp161-.Lfunc_begin0
	.long	.Ltmp258-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	20                              @ 20
	.long	.Ltmp260-.Lfunc_begin0
	.long	.Ltmp327-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	20                              @ 20
	.long	0
	.long	0
.Ldebug_loc5:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp9-.Lfunc_begin0
	.long	.Ltmp103-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	89                              @ DW_OP_reg9
	.long	0
	.long	0
.Ldebug_loc6:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp12-.Lfunc_begin0
	.long	.Ltmp15-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	94                              @ DW_OP_reg14
	.long	0
	.long	0
.Ldebug_loc7:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp15-.Lfunc_begin0
	.long	.Ltmp20-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	.Ltmp20-.Lfunc_begin0
	.long	.Ltmp103-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	40                              @ 40
	.long	0
	.long	0
.Ldebug_loc8:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp18-.Lfunc_begin0
	.long	.Ltmp19-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp19-.Lfunc_begin0
	.long	.Ltmp103-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	52                              @ 52
	.long	0
	.long	0
.Ldebug_loc9:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp18-.Lfunc_begin0
	.long	.Ltmp103-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	44                              @ 44
	.long	0
	.long	0
.Ldebug_loc10:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp18-.Lfunc_begin0
	.long	.Ltmp103-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	32                              @ 32
	.long	0
	.long	0
.Ldebug_loc11:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp9-.Lfunc_begin0
	.long	.Ltmp23-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp23-.Lfunc_begin0
	.long	.Ltmp25-.Lfunc_begin0
	.short	5                               @ Loc expr size
	.byte	116                             @ DW_OP_breg4
	.byte	0                               @ 0
	.byte	51                              @ DW_OP_lit3
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp25-.Lfunc_begin0
	.long	.Ltmp27-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	.Ltmp27-.Lfunc_begin0
	.long	.Ltmp28-.Lfunc_begin0
	.short	5                               @ Loc expr size
	.byte	116                             @ DW_OP_breg4
	.byte	0                               @ 0
	.byte	50                              @ DW_OP_lit2
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp28-.Lfunc_begin0
	.long	.Ltmp31-.Lfunc_begin0
	.short	5                               @ Loc expr size
	.byte	116                             @ DW_OP_breg4
	.byte	0                               @ 0
	.byte	49                              @ DW_OP_lit1
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp31-.Lfunc_begin0
	.long	.Ltmp34-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	.Ltmp34-.Lfunc_begin0
	.long	.Ltmp36-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	116                             @ DW_OP_breg4
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp36-.Lfunc_begin0
	.long	.Ltmp38-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp39-.Lfunc_begin0
	.long	.Ltmp41-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	116                             @ DW_OP_breg4
	.byte	2                               @ 2
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp41-.Lfunc_begin0
	.long	.Ltmp42-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp45-.Lfunc_begin0
	.long	.Ltmp56-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	88                              @ DW_OP_reg8
	.long	.Ltmp58-.Lfunc_begin0
	.long	.Ltmp103-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	88                              @ DW_OP_reg8
	.long	0
	.long	0
.Ldebug_loc12:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp10-.Lfunc_begin0
	.long	.Ltmp160-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	16                              @ 16
	.long	.Ltmp161-.Lfunc_begin0
	.long	.Ltmp258-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	16                              @ 16
	.long	.Ltmp260-.Lfunc_begin0
	.long	.Ltmp327-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	16                              @ 16
	.long	0
	.long	0
.Ldebug_loc13:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp12-.Lfunc_begin0
	.long	.Ltmp14-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	0
	.long	0
.Ldebug_loc14:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp10-.Lfunc_begin0
	.long	.Ltmp103-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	91                              @ DW_OP_reg11
	.long	0
	.long	0
.Ldebug_loc15:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp45-.Lfunc_begin0
	.long	.Ltmp56-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp57-.Lfunc_begin0
	.long	.Ltmp59-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp59-.Lfunc_begin0
	.long	.Ltmp103-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	0
	.long	0
.Ldebug_loc16:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp45-.Lfunc_begin0
	.long	.Ltmp56-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp57-.Lfunc_begin0
	.long	.Ltmp58-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp58-.Lfunc_begin0
	.long	.Ltmp103-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	0
	.long	0
.Ldebug_loc17:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp49-.Lfunc_begin0
	.long	.Ltmp56-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	132                             @ 260
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc18:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp50-.Lfunc_begin0
	.long	.Ltmp56-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc19:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp57-.Lfunc_begin0
	.long	.Ltmp66-.Lfunc_begin0
	.short	6                               @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	4                               @ 4
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp66-.Lfunc_begin0
	.long	.Ltmp83-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	.Ltmp83-.Lfunc_begin0
	.long	.Ltmp84-.Lfunc_begin0
	.short	6                               @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	4                               @ 4
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp86-.Lfunc_begin0
	.long	.Ltmp103-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc20:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp57-.Lfunc_begin0
	.long	.Ltmp67-.Lfunc_begin0
	.short	6                               @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	4                               @ 4
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp67-.Lfunc_begin0
	.long	.Ltmp83-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.long	.Ltmp83-.Lfunc_begin0
	.long	.Ltmp84-.Lfunc_begin0
	.short	6                               @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	4                               @ 4
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp86-.Lfunc_begin0
	.long	.Ltmp103-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc21:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp59-.Lfunc_begin0
	.long	.Ltmp68-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp68-.Lfunc_begin0
	.long	.Ltmp69-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp73-.Lfunc_begin0
	.long	.Ltmp77-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp79-.Lfunc_begin0
	.long	.Ltmp83-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp83-.Lfunc_begin0
	.long	.Ltmp84-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	.Ltmp86-.Lfunc_begin0
	.long	.Ltmp93-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	124                             @ DW_OP_breg12
	.byte	3                               @ 3
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp97-.Lfunc_begin0
	.long	.Ltmp101-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	124                             @ DW_OP_breg12
	.byte	4                               @ 4
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp101-.Lfunc_begin0
	.long	.Ltmp103-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	124                             @ DW_OP_breg12
	.byte	5                               @ 5
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc22:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp65-.Lfunc_begin0
	.long	.Ltmp83-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	.Ltmp96-.Lfunc_begin0
	.long	.Ltmp97-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	132                             @ 260
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc23:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp107-.Lfunc_begin0
	.long	.Ltmp109-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	89                              @ DW_OP_reg9
	.long	.Ltmp154-.Lfunc_begin0
	.long	.Ltmp158-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	89                              @ DW_OP_reg9
	.long	.Ltmp158-.Lfunc_begin0
	.long	.Ltmp160-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	48                              @ 48
	.long	.Ltmp161-.Lfunc_begin0
	.long	.Ltmp191-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	48                              @ 48
	.long	.Ltmp191-.Lfunc_begin0
	.long	.Ltmp257-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	89                              @ DW_OP_reg9
	.long	0
	.long	0
.Ldebug_loc24:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp107-.Lfunc_begin0
	.long	.Ltmp109-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	91                              @ DW_OP_reg11
	.long	.Ltmp154-.Lfunc_begin0
	.long	.Ltmp160-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	91                              @ DW_OP_reg11
	.long	.Ltmp161-.Lfunc_begin0
	.long	.Ltmp246-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	91                              @ DW_OP_reg11
	.long	0
	.long	0
.Ldebug_loc25:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp107-.Lfunc_begin0
	.long	.Ltmp109-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	20                              @ 20
	.long	.Ltmp154-.Lfunc_begin0
	.long	.Ltmp160-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	20                              @ 20
	.long	.Ltmp161-.Lfunc_begin0
	.long	.Ltmp246-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	20                              @ 20
	.long	0
	.long	0
.Ldebug_loc26:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp107-.Lfunc_begin0
	.long	.Ltmp109-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	91                              @ DW_OP_reg11
	.long	.Ltmp154-.Lfunc_begin0
	.long	.Ltmp160-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	91                              @ DW_OP_reg11
	.long	.Ltmp161-.Lfunc_begin0
	.long	.Ltmp246-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	91                              @ DW_OP_reg11
	.long	0
	.long	0
.Ldebug_loc27:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp109-.Lfunc_begin0
	.long	.Ltmp143-.Lfunc_begin0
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
	.long	.Ltmp260-.Lfunc_begin0
	.long	.Ltmp263-.Lfunc_begin0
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
	.long	.Ltmp263-.Lfunc_begin0
	.long	.Ltmp327-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc28:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp109-.Lfunc_begin0
	.long	.Ltmp143-.Lfunc_begin0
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
	.long	.Ltmp260-.Lfunc_begin0
	.long	.Ltmp263-.Lfunc_begin0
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
	.long	.Ltmp263-.Lfunc_begin0
	.long	.Ltmp326-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc29:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp109-.Lfunc_begin0
	.long	.Ltmp113-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	89                              @ DW_OP_reg9
	.long	.Ltmp113-.Lfunc_begin0
	.long	.Ltmp127-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	48                              @ 48
	.long	.Ltmp127-.Lfunc_begin0
	.long	.Ltmp153-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	89                              @ DW_OP_reg9
	.long	.Ltmp260-.Lfunc_begin0
	.long	.Ltmp327-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	89                              @ DW_OP_reg9
	.long	0
	.long	0
.Ldebug_loc30:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp109-.Lfunc_begin0
	.long	.Ltmp114-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp114-.Lfunc_begin0
	.long	.Ltmp116-.Lfunc_begin0
	.short	15                              @ Loc expr size
	.byte	116                             @ DW_OP_breg4
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	28                              @ 28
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
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp116-.Lfunc_begin0
	.long	.Ltmp119-.Lfunc_begin0
	.short	5                               @ Loc expr size
	.byte	116                             @ DW_OP_breg4
	.byte	0                               @ 0
	.byte	49                              @ DW_OP_lit1
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp119-.Lfunc_begin0
	.long	.Ltmp122-.Lfunc_begin0
	.short	5                               @ Loc expr size
	.byte	116                             @ DW_OP_breg4
	.byte	0                               @ 0
	.byte	50                              @ DW_OP_lit2
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp122-.Lfunc_begin0
	.long	.Ltmp125-.Lfunc_begin0
	.short	5                               @ Loc expr size
	.byte	116                             @ DW_OP_breg4
	.byte	0                               @ 0
	.byte	51                              @ DW_OP_lit3
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp125-.Lfunc_begin0
	.long	.Ltmp129-.Lfunc_begin0
	.short	18                              @ Loc expr size
	.byte	116                             @ DW_OP_breg4
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	28                              @ 28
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
	.long	.Ltmp129-.Lfunc_begin0
	.long	.Ltmp132-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp132-.Lfunc_begin0
	.long	.Ltmp137-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	114                             @ DW_OP_breg2
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp137-.Lfunc_begin0
	.long	.Ltmp140-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	114                             @ DW_OP_breg2
	.byte	2                               @ 2
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp141-.Lfunc_begin0
	.long	.Ltmp142-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp260-.Lfunc_begin0
	.long	.Ltmp263-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp263-.Lfunc_begin0
	.long	.Ltmp266-.Lfunc_begin0
	.short	12                              @ Loc expr size
	.byte	114                             @ DW_OP_breg2
	.byte	0                               @ 0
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
	.long	.Ltmp273-.Lfunc_begin0
	.long	.Ltmp279-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	114                             @ DW_OP_breg2
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp279-.Lfunc_begin0
	.long	.Ltmp285-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	114                             @ DW_OP_breg2
	.byte	2                               @ 2
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp285-.Lfunc_begin0
	.long	.Ltmp291-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	114                             @ DW_OP_breg2
	.byte	3                               @ 3
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp291-.Lfunc_begin0
	.long	.Ltmp294-.Lfunc_begin0
	.short	12                              @ Loc expr size
	.byte	114                             @ DW_OP_breg2
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	32                              @ 32
	.byte	27                              @ DW_OP_div
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	30                              @ DW_OP_mul
	.byte	17                              @ DW_OP_consts
	.byte	5                               @ 5
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp294-.Lfunc_begin0
	.long	.Ltmp295-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	0
	.long	0
.Ldebug_loc31:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp149-.Lfunc_begin0
	.long	.Ltmp153-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	0
	.long	0
.Ldebug_loc32:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp155-.Lfunc_begin0
	.long	.Ltmp160-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	138                             @ 266
	.byte	2                               @ 
	.long	.Ltmp161-.Lfunc_begin0
	.long	.Ltmp246-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	138                             @ 266
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc33:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp155-.Lfunc_begin0
	.long	.Ltmp160-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	138                             @ 266
	.byte	2                               @ 
	.long	.Ltmp161-.Lfunc_begin0
	.long	.Ltmp185-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	141                             @ 269
	.byte	2                               @ 
	.long	.Ltmp185-.Lfunc_begin0
	.long	.Ltmp189-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	136                             @ 264
	.byte	2                               @ 
	.long	.Ltmp189-.Lfunc_begin0
	.long	.Ltmp244-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	141                             @ 269
	.byte	2                               @ 
	.long	.Ltmp244-.Lfunc_begin0
	.long	.Ltmp245-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	138                             @ 266
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc34:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp155-.Lfunc_begin0
	.long	.Ltmp160-.Lfunc_begin0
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
	.byte	191 @ ¿
	.long	.Ltmp161-.Lfunc_begin0
	.long	.Ltmp185-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	140                             @ 268
	.byte	2                               @ 
	.long	.Ltmp185-.Lfunc_begin0
	.long	.Ltmp189-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp189-.Lfunc_begin0
	.long	.Ltmp244-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	140                             @ 268
	.byte	2                               @ 
	.long	.Ltmp244-.Lfunc_begin0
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
	.byte	240                             @ ð
	.byte	191 @ ¿
	.long	0
	.long	0
.Ldebug_loc35:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp155-.Lfunc_begin0
	.long	.Ltmp160-.Lfunc_begin0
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
	.long	.Ltmp161-.Lfunc_begin0
	.long	.Ltmp244-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	137                             @ 265
	.byte	2                               @ 
	.long	.Ltmp244-.Lfunc_begin0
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
	.byte	240                             @ ð
	.byte	63 @ ?
	.long	0
	.long	0
.Ldebug_loc36:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp155-.Lfunc_begin0
	.long	.Ltmp160-.Lfunc_begin0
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
	.long	.Ltmp161-.Lfunc_begin0
	.long	.Ltmp244-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	139                             @ 267
	.byte	2                               @ 
	.long	.Ltmp244-.Lfunc_begin0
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
	.long	0
	.long	0
.Ldebug_loc37:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp155-.Lfunc_begin0
	.long	.Ltmp160-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp161-.Lfunc_begin0
	.long	.Ltmp188-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	52                              @ 52
	.long	.Ltmp188-.Lfunc_begin0
	.long	.Ltmp189-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp189-.Lfunc_begin0
	.long	.Ltmp244-.Lfunc_begin0
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	52                              @ 52
	.long	.Ltmp244-.Lfunc_begin0
	.long	.Ltmp245-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc38:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp156-.Lfunc_begin0
	.long	.Ltmp159-.Lfunc_begin0
	.short	6                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	113                             @ DW_OP_breg1
	.byte	0                               @ 0
	.byte	28                              @ DW_OP_minus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp159-.Lfunc_begin0
	.long	.Ltmp160-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	89                              @ DW_OP_reg9
	.long	.Ltmp161-.Lfunc_begin0
	.long	.Ltmp191-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	89                              @ DW_OP_reg9
	.long	.Ltmp244-.Lfunc_begin0
	.long	.Ltmp245-.Lfunc_begin0
	.short	6                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	113                             @ DW_OP_breg1
	.byte	0                               @ 0
	.byte	28                              @ DW_OP_minus
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc39:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp168-.Lfunc_begin0
	.long	.Ltmp183-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	136                             @ 264
	.byte	2                               @ 
	.long	.Ltmp183-.Lfunc_begin0
	.long	.Ltmp189-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	141                             @ 269
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc40:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp168-.Lfunc_begin0
	.long	.Ltmp169-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc41:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp173-.Lfunc_begin0
	.long	.Ltmp175-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc42:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp174-.Lfunc_begin0
	.long	.Ltmp175-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc43:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp181-.Lfunc_begin0
	.long	.Ltmp184-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp184-.Lfunc_begin0
	.long	.Ltmp189-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	140                             @ 268
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc44:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp200-.Lfunc_begin0
	.long	.Ltmp242-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc45:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp198-.Lfunc_begin0
	.long	.Ltmp244-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc46:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp195-.Lfunc_begin0
	.long	.Ltmp202-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp202-.Lfunc_begin0
	.long	.Ltmp215-.Lfunc_begin0
	.short	15                              @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	28                              @ 28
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
	.long	.Ltmp215-.Lfunc_begin0
	.long	.Ltmp216-.Lfunc_begin0
	.short	5                               @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	0                               @ 0
	.byte	49                              @ DW_OP_lit1
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp216-.Lfunc_begin0
	.long	.Ltmp217-.Lfunc_begin0
	.short	5                               @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	0                               @ 0
	.byte	50                              @ DW_OP_lit2
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp217-.Lfunc_begin0
	.long	.Ltmp219-.Lfunc_begin0
	.short	5                               @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	0                               @ 0
	.byte	51                              @ DW_OP_lit3
	.byte	33                              @ DW_OP_or
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp219-.Lfunc_begin0
	.long	.Ltmp220-.Lfunc_begin0
	.short	18                              @ Loc expr size
	.byte	115                             @ DW_OP_breg3
	.byte	0                               @ 0
	.byte	17                              @ DW_OP_consts
	.byte	28                              @ 28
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
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	34                              @ DW_OP_plus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp223-.Lfunc_begin0
	.long	.Ltmp229-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	0
	.long	0
.Ldebug_loc47:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp199-.Lfunc_begin0
	.long	.Ltmp224-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	0
	.long	0
.Ldebug_loc48:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp204-.Lfunc_begin0
	.long	.Ltmp207-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	.Ltmp211-.Lfunc_begin0
	.long	.Ltmp214-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	132                             @ 260
	.byte	2                               @ 
	.long	.Ltmp216-.Lfunc_begin0
	.long	.Ltmp217-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	134                             @ 262
	.byte	2                               @ 
	.long	.Ltmp217-.Lfunc_begin0
	.long	.Ltmp221-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	133                             @ 261
	.byte	2                               @ 
	.long	.Ltmp226-.Lfunc_begin0
	.long	.Ltmp228-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	.Ltmp232-.Lfunc_begin0
	.long	.Ltmp236-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	.Ltmp240-.Lfunc_begin0
	.long	.Ltmp244-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc49:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp205-.Lfunc_begin0
	.long	.Ltmp206-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	132                             @ 260
	.byte	2                               @ 
	.long	.Ltmp206-.Lfunc_begin0
	.long	.Ltmp208-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	134                             @ 262
	.byte	2                               @ 
	.long	.Ltmp208-.Lfunc_begin0
	.long	.Ltmp218-.Lfunc_begin0
	.short	6                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.byte	157                             @ DW_OP_bit_piece
	.byte	32                              @ 32
	.byte	32                              @ 32
	.long	.Ltmp218-.Lfunc_begin0
	.long	.Ltmp221-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	134                             @ 262
	.byte	2                               @ 
	.long	.Ltmp227-.Lfunc_begin0
	.long	.Ltmp231-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	132                             @ 260
	.byte	2                               @ 
	.long	.Ltmp233-.Lfunc_begin0
	.long	.Ltmp239-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	132                             @ 260
	.byte	2                               @ 
	.long	.Ltmp241-.Lfunc_begin0
	.long	.Ltmp244-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	132                             @ 260
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc50:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp250-.Lfunc_begin0
	.long	.Ltmp257-.Lfunc_begin0
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	0
	.long	0
.Ldebug_loc51:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp267-.Lfunc_begin0
	.long	.Ltmp275-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	.Ltmp275-.Lfunc_begin0
	.long	.Ltmp281-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	.Ltmp281-.Lfunc_begin0
	.long	.Ltmp287-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	.Ltmp287-.Lfunc_begin0
	.long	.Ltmp292-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	.Ltmp297-.Lfunc_begin0
	.long	.Ltmp305-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	.Ltmp308-.Lfunc_begin0
	.long	.Ltmp317-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	.Ltmp320-.Lfunc_begin0
	.long	.Ltmp327-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc52:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp268-.Lfunc_begin0
	.long	.Ltmp271-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	.Ltmp275-.Lfunc_begin0
	.long	.Ltmp277-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	.Ltmp281-.Lfunc_begin0
	.long	.Ltmp283-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	.Ltmp287-.Lfunc_begin0
	.long	.Ltmp289-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	.Ltmp298-.Lfunc_begin0
	.long	.Ltmp301-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	.Ltmp310-.Lfunc_begin0
	.long	.Ltmp313-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	.Ltmp321-.Lfunc_begin0
	.long	.Ltmp324-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc53:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp269-.Lfunc_begin0
	.long	.Ltmp274-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	132                             @ 260
	.byte	2                               @ 
	.long	.Ltmp274-.Lfunc_begin0
	.long	.Ltmp280-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	133                             @ 261
	.byte	2                               @ 
	.long	.Ltmp280-.Lfunc_begin0
	.long	.Ltmp286-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	132                             @ 260
	.byte	2                               @ 
	.long	.Ltmp286-.Lfunc_begin0
	.long	.Ltmp292-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	133                             @ 261
	.byte	2                               @ 
	.long	.Ltmp299-.Lfunc_begin0
	.long	.Ltmp306-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	132                             @ 260
	.byte	2                               @ 
	.long	.Ltmp311-.Lfunc_begin0
	.long	.Ltmp318-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	132                             @ 260
	.byte	2                               @ 
	.long	.Ltmp322-.Lfunc_begin0
	.long	.Ltmp327-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	132                             @ 260
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc54:
	.long	-1
	.long	.Lfunc_begin0                   @   base address
	.long	.Ltmp270-.Lfunc_begin0
	.long	.Ltmp272-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	133                             @ 261
	.byte	2                               @ 
	.long	.Ltmp275-.Lfunc_begin0
	.long	.Ltmp278-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	132                             @ 260
	.byte	2                               @ 
	.long	.Ltmp281-.Lfunc_begin0
	.long	.Ltmp284-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	133                             @ 261
	.byte	2                               @ 
	.long	.Ltmp287-.Lfunc_begin0
	.long	.Ltmp292-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	132                             @ 260
	.byte	2                               @ 
	.long	.Ltmp300-.Lfunc_begin0
	.long	.Ltmp307-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	133                             @ 261
	.byte	2                               @ 
	.long	.Ltmp312-.Lfunc_begin0
	.long	.Ltmp319-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	133                             @ 261
	.byte	2                               @ 
	.long	.Ltmp323-.Lfunc_begin0
	.long	.Ltmp327-.Lfunc_begin0
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	133                             @ 261
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc55:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Lfunc_begin1-.Lfunc_begin1
	.long	.Ltmp328-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp328-.Lfunc_begin1
	.long	.Ltmp383-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	0
	.long	0
.Ldebug_loc56:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Lfunc_begin1-.Lfunc_begin1
	.long	.Ltmp330-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp330-.Lfunc_begin1
	.long	.Ltmp383-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	85                              @ DW_OP_reg5
	.long	0
	.long	0
.Ldebug_loc57:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Lfunc_begin1-.Lfunc_begin1
	.long	.Ltmp337-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp348-.Lfunc_begin1
	.long	.Ltmp349-.Lfunc_begin1
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	82                              @ DW_OP_reg2
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc58:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Lfunc_begin1-.Lfunc_begin1
	.long	.Ltmp332-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp332-.Lfunc_begin1
	.long	.Ltmp383-.Lfunc_begin1
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	83                              @ DW_OP_reg3
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc59:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Ltmp335-.Lfunc_begin1
	.long	.Ltmp381-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	89                              @ DW_OP_reg9
	.long	0
	.long	0
.Ldebug_loc60:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Ltmp331-.Lfunc_begin1
	.long	.Ltmp382-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	88                              @ DW_OP_reg8
	.long	0
	.long	0
.Ldebug_loc61:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Ltmp334-.Lfunc_begin1
	.long	.Ltmp381-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	0
	.long	0
.Ldebug_loc62:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Ltmp332-.Lfunc_begin1
	.long	.Ltmp337-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	0
	.long	0
.Ldebug_loc63:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Ltmp332-.Lfunc_begin1
	.long	.Ltmp337-.Lfunc_begin1
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp337-.Lfunc_begin1
	.long	.Ltmp381-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	91                              @ DW_OP_reg11
	.long	0
	.long	0
.Ldebug_loc64:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Ltmp337-.Lfunc_begin1
	.long	.Ltmp340-.Lfunc_begin1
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
	.long	.Ltmp375-.Lfunc_begin1
	.long	.Ltmp379-.Lfunc_begin1
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	138                             @ 266
	.byte	2                               @ 
	.long	.Ltmp379-.Lfunc_begin1
	.long	.Ltmp381-.Lfunc_begin1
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
.Ldebug_loc65:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Ltmp348-.Lfunc_begin1
	.long	.Ltmp349-.Lfunc_begin1
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	0
	.long	0
.Ldebug_loc66:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Ltmp348-.Lfunc_begin1
	.long	.Ltmp349-.Lfunc_begin1
	.short	6                               @ Loc expr size
	.byte	114                             @ DW_OP_breg2
	.byte	0                               @ 0
	.byte	118                             @ DW_OP_breg6
	.byte	0                               @ 0
	.byte	28                              @ DW_OP_minus
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp349-.Lfunc_begin1
	.long	.Ltmp357-.Lfunc_begin1
	.short	3                               @ Loc expr size
	.byte	113                             @ DW_OP_breg1
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp367-.Lfunc_begin1
	.long	.Ltmp369-.Lfunc_begin1
	.short	3                               @ Loc expr size
	.byte	113                             @ DW_OP_breg1
	.byte	2                               @ 2
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc67:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Ltmp345-.Lfunc_begin1
	.long	.Ltmp349-.Lfunc_begin1
	.short	6                               @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	4                               @ 4
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp349-.Lfunc_begin1
	.long	.Ltmp369-.Lfunc_begin1
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc68:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Ltmp345-.Lfunc_begin1
	.long	.Ltmp349-.Lfunc_begin1
	.short	6                               @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	4                               @ 4
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp349-.Lfunc_begin1
	.long	.Ltmp369-.Lfunc_begin1
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc69:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Ltmp345-.Lfunc_begin1
	.long	.Ltmp349-.Lfunc_begin1
	.short	6                               @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	4                               @ 4
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp349-.Lfunc_begin1
	.long	.Ltmp369-.Lfunc_begin1
	.short	6                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.byte	157                             @ DW_OP_bit_piece
	.byte	32                              @ 32
	.byte	32                              @ 32
	.long	0
	.long	0
.Ldebug_loc70:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Ltmp345-.Lfunc_begin1
	.long	.Ltmp349-.Lfunc_begin1
	.short	6                               @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	4                               @ 4
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp349-.Lfunc_begin1
	.long	.Ltmp369-.Lfunc_begin1
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc71:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Ltmp351-.Lfunc_begin1
	.long	.Ltmp359-.Lfunc_begin1
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	132                             @ 260
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc72:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Ltmp352-.Lfunc_begin1
	.long	.Ltmp359-.Lfunc_begin1
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc73:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Ltmp353-.Lfunc_begin1
	.long	.Ltmp359-.Lfunc_begin1
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	133                             @ 261
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc74:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Ltmp354-.Lfunc_begin1
	.long	.Ltmp358-.Lfunc_begin1
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	134                             @ 262
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc75:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Ltmp355-.Lfunc_begin1
	.long	.Ltmp361-.Lfunc_begin1
	.short	6                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.byte	157                             @ DW_OP_bit_piece
	.byte	32                              @ 32
	.byte	32                              @ 32
	.long	0
	.long	0
.Ldebug_loc76:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Ltmp360-.Lfunc_begin1
	.long	.Ltmp361-.Lfunc_begin1
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	133                             @ 261
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc77:
	.long	-1
	.long	.Lfunc_begin1                   @   base address
	.long	.Ltmp377-.Lfunc_begin1
	.long	.Ltmp378-.Lfunc_begin1
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp380-.Lfunc_begin1
	.long	.Ltmp381-.Lfunc_begin1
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
.Ldebug_loc78:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Lfunc_begin2-.Lfunc_begin2
	.long	.Ltmp433-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp433-.Lfunc_begin2
	.long	.Ltmp436-.Lfunc_begin2
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	80                              @ DW_OP_reg0
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc79:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Lfunc_begin2-.Lfunc_begin2
	.long	.Ltmp425-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp425-.Lfunc_begin2
	.long	.Ltmp436-.Lfunc_begin2
	.short	6                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	3                               @ 3
	.byte	144                             @ DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc80:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Lfunc_begin2-.Lfunc_begin2
	.long	.Ltmp387-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	81                              @ DW_OP_reg1
	.long	.Ltmp387-.Lfunc_begin2
	.long	.Ltmp436-.Lfunc_begin2
	.short	1                               @ Loc expr size
	.byte	84                              @ DW_OP_reg4
	.long	0
	.long	0
.Ldebug_loc81:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp392-.Lfunc_begin2
	.long	.Ltmp393-.Lfunc_begin2
	.short	5                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	8                               @ 8
	.long	.Ltmp403-.Lfunc_begin2
	.long	.Ltmp409-.Lfunc_begin2
	.short	7                               @ Loc expr size
	.byte	147                             @ DW_OP_piece
	.byte	16                              @ 16
	.byte	144                             @ DW_OP_regx
	.byte	136                             @ 264
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	8                               @ 8
	.long	.Ltmp410-.Lfunc_begin2
	.long	.Ltmp416-.Lfunc_begin2
	.short	7                               @ Loc expr size
	.byte	147                             @ DW_OP_piece
	.byte	24                              @ 24
	.byte	144                             @ DW_OP_regx
	.byte	135                             @ 263
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	8                               @ 8
	.long	0
	.long	0
.Ldebug_loc82:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp388-.Lfunc_begin2
	.long	.Ltmp403-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp403-.Lfunc_begin2
	.long	.Ltmp410-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp410-.Lfunc_begin2
	.long	.Ltmp415-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	2                               @ 2
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp415-.Lfunc_begin2
	.long	.Ltmp420-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	3                               @ 3
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc83:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp389-.Lfunc_begin2
	.long	.Ltmp392-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc84:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp390-.Lfunc_begin2
	.long	.Ltmp433-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc85:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp393-.Lfunc_begin2
	.long	.Ltmp396-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	.Ltmp397-.Lfunc_begin2
	.long	.Ltmp398-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	.Ltmp399-.Lfunc_begin2
	.long	.Ltmp400-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	.Ltmp401-.Lfunc_begin2
	.long	.Ltmp409-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	137                             @ 265
	.byte	2                               @ 
	.long	.Ltmp409-.Lfunc_begin2
	.long	.Ltmp416-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	136                             @ 264
	.byte	2                               @ 
	.long	.Ltmp416-.Lfunc_begin2
	.long	.Ltmp420-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	135                             @ 263
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc86:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp403-.Lfunc_begin2
	.long	.Ltmp410-.Lfunc_begin2
	.short	5                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	8                               @ 8
	.long	.Ltmp410-.Lfunc_begin2
	.long	.Ltmp415-.Lfunc_begin2
	.short	10                              @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	8                               @ 8
	.byte	144                             @ DW_OP_regx
	.byte	133                             @ 261
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	8                               @ 8
	.long	.Ltmp415-.Lfunc_begin2
	.long	.Ltmp421-.Lfunc_begin2
	.short	15                              @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	8                               @ 8
	.byte	144                             @ DW_OP_regx
	.byte	133                             @ 261
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	8                               @ 8
	.byte	144                             @ DW_OP_regx
	.byte	134                             @ 262
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	8                               @ 8
	.long	.Ltmp421-.Lfunc_begin2
	.long	.Ltmp423-.Lfunc_begin2
	.short	20                              @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	8                               @ 8
	.byte	144                             @ DW_OP_regx
	.byte	133                             @ 261
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	8                               @ 8
	.byte	144                             @ DW_OP_regx
	.byte	134                             @ 262
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	8                               @ 8
	.byte	144                             @ DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	8                               @ 8
	.long	.Ltmp423-.Lfunc_begin2
	.long	.Ltmp430-.Lfunc_begin2
	.short	15                              @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	8                               @ 8
	.byte	144                             @ DW_OP_regx
	.byte	133                             @ 261
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	8                               @ 8
	.byte	144                             @ DW_OP_regx
	.byte	134                             @ 262
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	8                               @ 8
	.long	.Ltmp430-.Lfunc_begin2
	.long	.Ltmp433-.Lfunc_begin2
	.short	12                              @ Loc expr size
	.byte	147                             @ DW_OP_piece
	.byte	8                               @ 8
	.byte	144                             @ DW_OP_regx
	.byte	133                             @ 261
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	8                               @ 8
	.byte	144                             @ DW_OP_regx
	.byte	134                             @ 262
	.byte	2                               @ 
	.byte	147                             @ DW_OP_piece
	.byte	8                               @ 8
	.long	0
	.long	0
.Ldebug_loc87:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp421-.Lfunc_begin2
	.long	.Ltmp423-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp423-.Lfunc_begin2
	.long	.Ltmp427-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	4                               @ 4
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp427-.Lfunc_begin2
	.long	.Ltmp430-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp430-.Lfunc_begin2
	.long	.Ltmp431-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	2                               @ 2
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp431-.Lfunc_begin2
	.long	.Ltmp436-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	3                               @ 3
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc88:
	.long	-1
	.long	.Lfunc_begin2                   @   base address
	.long	.Ltmp426-.Lfunc_begin2
	.long	.Ltmp435-.Lfunc_begin2
	.short	3                               @ Loc expr size
	.byte	144                             @ DW_OP_regx
	.byte	136                             @ 264
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc89:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Lfunc_begin3-.Lfunc_begin3
	.long	.Ltmp446-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp446-.Lfunc_begin3
	.long	.Ltmp496-.Lfunc_begin3
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	80                              @ DW_OP_reg0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp496-.Lfunc_begin3
	.long	.Ltmp497-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	80                              @ DW_OP_reg0
	.long	.Ltmp497-.Lfunc_begin3
	.long	.Ltmp503-.Lfunc_begin3
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	80                              @ DW_OP_reg0
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc90:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Lfunc_begin3-.Lfunc_begin3
	.long	.Ltmp452-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp452-.Lfunc_begin3
	.long	.Ltmp496-.Lfunc_begin3
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	82                              @ DW_OP_reg2
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp496-.Lfunc_begin3
	.long	.Ltmp497-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	82                              @ DW_OP_reg2
	.long	.Ltmp497-.Lfunc_begin3
	.long	.Ltmp503-.Lfunc_begin3
	.short	4                               @ Loc expr size
	.byte	243                             @ DW_OP_GNU_entry_value
	.byte	1                               @ 1
	.byte	82                              @ DW_OP_reg2
	.byte	159                             @ DW_OP_stack_value
	.long	0
	.long	0
.Ldebug_loc91:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Lfunc_begin3-.Lfunc_begin3
	.long	.Ltmp439-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp439-.Lfunc_begin3
	.long	.Ltmp504-.Lfunc_begin3
	.short	2                               @ Loc expr size
	.byte	125                             @ DW_OP_breg13
	.byte	4                               @ 4
	.long	0
	.long	0
.Ldebug_loc92:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp444-.Lfunc_begin3
	.long	.Ltmp447-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	92                              @ DW_OP_reg12
	.long	0
	.long	0
.Ldebug_loc93:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp443-.Lfunc_begin3
	.long	.Ltmp496-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	.Ltmp497-.Lfunc_begin3
	.long	.Ltmp502-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	83                              @ DW_OP_reg3
	.long	0
	.long	0
.Ldebug_loc94:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp445-.Lfunc_begin3
	.long	.Ltmp496-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	90                              @ DW_OP_reg10
	.long	.Ltmp497-.Lfunc_begin3
	.long	.Ltmp503-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	90                              @ DW_OP_reg10
	.long	0
	.long	0
.Ldebug_loc95:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp448-.Lfunc_begin3
	.long	.Ltmp496-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	.Ltmp497-.Lfunc_begin3
	.long	.Ltmp499-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc96:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp449-.Lfunc_begin3
	.long	.Ltmp496-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.long	.Ltmp497-.Lfunc_begin3
	.long	.Ltmp498-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc97:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp450-.Lfunc_begin3
	.long	.Ltmp496-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	.Ltmp497-.Lfunc_begin3
	.long	.Ltmp500-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc98:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp451-.Lfunc_begin3
	.long	.Ltmp496-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	.Ltmp497-.Lfunc_begin3
	.long	.Ltmp501-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	131                             @ 259
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc99:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp440-.Lfunc_begin3
	.long	.Ltmp453-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	.Ltmp496-.Lfunc_begin3
	.long	.Ltmp497-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	0
	.long	0
.Ldebug_loc100:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp441-.Lfunc_begin3
	.long	.Ltmp505-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	91                              @ DW_OP_reg11
	.long	0
	.long	0
.Ldebug_loc101:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp441-.Lfunc_begin3
	.long	.Ltmp453-.Lfunc_begin3
	.short	6                               @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	4                               @ 4
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp453-.Lfunc_begin3
	.long	.Ltmp496-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	135                             @ 263
	.byte	2                               @ 
	.long	.Ltmp496-.Lfunc_begin3
	.long	.Ltmp497-.Lfunc_begin3
	.short	6                               @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	4                               @ 4
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp497-.Lfunc_begin3
	.long	.Ltmp503-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	135                             @ 263
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc102:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp441-.Lfunc_begin3
	.long	.Ltmp453-.Lfunc_begin3
	.short	6                               @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	4                               @ 4
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp453-.Lfunc_begin3
	.long	.Ltmp496-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	133                             @ 261
	.byte	2                               @ 
	.long	.Ltmp496-.Lfunc_begin3
	.long	.Ltmp497-.Lfunc_begin3
	.short	6                               @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	4                               @ 4
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp497-.Lfunc_begin3
	.long	.Ltmp503-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	133                             @ 261
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc103:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp441-.Lfunc_begin3
	.long	.Ltmp453-.Lfunc_begin3
	.short	6                               @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	4                               @ 4
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp453-.Lfunc_begin3
	.long	.Ltmp496-.Lfunc_begin3
	.short	6                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.byte	157                             @ DW_OP_bit_piece
	.byte	32                              @ 32
	.byte	32                              @ 32
	.long	.Ltmp496-.Lfunc_begin3
	.long	.Ltmp497-.Lfunc_begin3
	.short	6                               @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	4                               @ 4
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp497-.Lfunc_begin3
	.long	.Ltmp499-.Lfunc_begin3
	.short	6                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	128                             @ 256
	.byte	2                               @ 
	.byte	157                             @ DW_OP_bit_piece
	.byte	32                              @ 32
	.byte	32                              @ 32
	.long	0
	.long	0
.Ldebug_loc104:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp441-.Lfunc_begin3
	.long	.Ltmp453-.Lfunc_begin3
	.short	6                               @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	4                               @ 4
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp453-.Lfunc_begin3
	.long	.Ltmp496-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	134                             @ 262
	.byte	2                               @ 
	.long	.Ltmp496-.Lfunc_begin3
	.long	.Ltmp497-.Lfunc_begin3
	.short	6                               @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	4                               @ 4
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp497-.Lfunc_begin3
	.long	.Ltmp503-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	134                             @ 262
	.byte	2                               @ 
	.long	0
	.long	0
.Ldebug_loc105:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp441-.Lfunc_begin3
	.long	.Ltmp506-.Lfunc_begin3
	.short	1                               @ Loc expr size
	.byte	86                              @ DW_OP_reg6
	.long	0
	.long	0
.Ldebug_loc106:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp453-.Lfunc_begin3
	.long	.Ltmp456-.Lfunc_begin3
	.short	6                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	133                             @ 261
	.byte	2                               @ 
	.byte	157                             @ DW_OP_bit_piece
	.byte	32                              @ 32
	.byte	32                              @ 32
	.long	.Ltmp491-.Lfunc_begin3
	.long	.Ltmp496-.Lfunc_begin3
	.short	6                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	133                             @ 261
	.byte	2                               @ 
	.byte	157                             @ DW_OP_bit_piece
	.byte	32                              @ 32
	.byte	32                              @ 32
	.long	0
	.long	0
.Ldebug_loc107:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp453-.Lfunc_begin3
	.long	.Ltmp456-.Lfunc_begin3
	.short	6                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	132                             @ 260
	.byte	2                               @ 
	.byte	157                             @ DW_OP_bit_piece
	.byte	32                              @ 32
	.byte	32                              @ 32
	.long	.Ltmp490-.Lfunc_begin3
	.long	.Ltmp496-.Lfunc_begin3
	.short	6                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	132                             @ 260
	.byte	2                               @ 
	.byte	157                             @ DW_OP_bit_piece
	.byte	32                              @ 32
	.byte	32                              @ 32
	.long	0
	.long	0
.Ldebug_loc108:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp453-.Lfunc_begin3
	.long	.Ltmp456-.Lfunc_begin3
	.short	6                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.byte	157                             @ DW_OP_bit_piece
	.byte	32                              @ 32
	.byte	32                              @ 32
	.long	.Ltmp465-.Lfunc_begin3
	.long	.Ltmp466-.Lfunc_begin3
	.short	6                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.byte	157                             @ DW_OP_bit_piece
	.byte	32                              @ 32
	.byte	32                              @ 32
	.long	.Ltmp466-.Lfunc_begin3
	.long	.Ltmp472-.Lfunc_begin3
	.short	6                               @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	4                               @ 4
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp472-.Lfunc_begin3
	.long	.Ltmp496-.Lfunc_begin3
	.short	6                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	130                             @ 258
	.byte	2                               @ 
	.byte	157                             @ DW_OP_bit_piece
	.byte	32                              @ 32
	.byte	32                              @ 32
	.long	0
	.long	0
.Ldebug_loc109:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp464-.Lfunc_begin3
	.long	.Ltmp466-.Lfunc_begin3
	.short	6                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.byte	157                             @ DW_OP_bit_piece
	.byte	32                              @ 32
	.byte	32                              @ 32
	.long	.Ltmp466-.Lfunc_begin3
	.long	.Ltmp471-.Lfunc_begin3
	.short	6                               @ Loc expr size
	.byte	158                             @ DW_OP_implicit_value
	.byte	4                               @ 4
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.byte	0                               @  
	.long	.Ltmp471-.Lfunc_begin3
	.long	.Ltmp492-.Lfunc_begin3
	.short	6                               @ Loc expr size
	.byte	144                             @ super-register DW_OP_regx
	.byte	129                             @ 257
	.byte	2                               @ 
	.byte	157                             @ DW_OP_bit_piece
	.byte	32                              @ 32
	.byte	32                              @ 32
	.long	0
	.long	0
.Ldebug_loc110:
	.long	-1
	.long	.Lfunc_begin3                   @   base address
	.long	.Ltmp466-.Lfunc_begin3
	.long	.Ltmp472-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	0                               @ 0
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp472-.Lfunc_begin3
	.long	.Ltmp476-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	1                               @ 1
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp476-.Lfunc_begin3
	.long	.Ltmp481-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	2                               @ 2
	.byte	159                             @ DW_OP_stack_value
	.long	.Ltmp481-.Lfunc_begin3
	.long	.Ltmp485-.Lfunc_begin3
	.short	3                               @ Loc expr size
	.byte	17                              @ DW_OP_consts
	.byte	3                               @ 3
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
	.byte	23                              @ Abbreviation Code
	.byte	5                               @ DW_TAG_formal_parameter
	.byte	0                               @ DW_CHILDREN_no
	.byte	2                               @ DW_AT_location
	.byte	23                              @ DW_FORM_sec_offset
	.byte	49                              @ DW_AT_abstract_origin
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	24                              @ Abbreviation Code
	.byte	52                              @ DW_TAG_variable
	.byte	0                               @ DW_CHILDREN_no
	.byte	2                               @ DW_AT_location
	.byte	23                              @ DW_FORM_sec_offset
	.byte	49                              @ DW_AT_abstract_origin
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	25                              @ Abbreviation Code
	.byte	11                              @ DW_TAG_lexical_block
	.byte	1                               @ DW_CHILDREN_yes
	.byte	85                              @ DW_AT_ranges
	.byte	23                              @ DW_FORM_sec_offset
	.byte	49                              @ DW_AT_abstract_origin
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	26                              @ Abbreviation Code
	.byte	11                              @ DW_TAG_lexical_block
	.byte	1                               @ DW_CHILDREN_yes
	.byte	85                              @ DW_AT_ranges
	.byte	23                              @ DW_FORM_sec_offset
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	27                              @ Abbreviation Code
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
	.byte	28                              @ Abbreviation Code
	.byte	52                              @ DW_TAG_variable
	.byte	0                               @ DW_CHILDREN_no
	.byte	2                               @ DW_AT_location
	.byte	24                              @ DW_FORM_exprloc
	.byte	49                              @ DW_AT_abstract_origin
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	29                              @ Abbreviation Code
	.byte	11                              @ DW_TAG_lexical_block
	.byte	1                               @ DW_CHILDREN_yes
	.byte	17                              @ DW_AT_low_pc
	.byte	1                               @ DW_FORM_addr
	.byte	18                              @ DW_AT_high_pc
	.byte	6                               @ DW_FORM_data4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	30                              @ Abbreviation Code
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
	.byte	31                              @ Abbreviation Code
	.byte	52                              @ DW_TAG_variable
	.byte	0                               @ DW_CHILDREN_no
	.byte	28                              @ DW_AT_const_value
	.byte	15                              @ DW_FORM_udata
	.byte	49                              @ DW_AT_abstract_origin
	.byte	19                              @ DW_FORM_ref4
	.byte	0                               @ EOM(1)
	.byte	0                               @ EOM(2)
	.byte	32                              @ Abbreviation Code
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
	.byte	0                               @ EOM(3)
	.section	.debug_info,"",%progbits
.Lcu_begin0:
	.long	.Ldebug_info_end0-.Ldebug_info_start0 @ Length of Unit
.Ldebug_info_start0:
	.short	4                               @ DWARF version number
	.long	.debug_abbrev                   @ Offset Into Abbrev. Section
	.byte	4                               @ Address Size (in bytes)
	.byte	1                               @ Abbrev [1] 0xb:0xf2b DW_TAG_compile_unit
	.long	.Linfo_string0                  @ DW_AT_producer
	.short	12                              @ DW_AT_language
	.long	.Linfo_string1                  @ DW_AT_name
	.long	.Lline_table_start0             @ DW_AT_stmt_list
	.long	.Linfo_string2                  @ DW_AT_comp_dir
	.long	0                               @ DW_AT_low_pc
	.long	.Ldebug_ranges16                @ DW_AT_ranges
	.byte	2                               @ Abbrev [2] 0x26:0x51 DW_TAG_enumeration_type
	.long	119                             @ DW_AT_type
	.byte	4                               @ DW_AT_byte_size
	.byte	1                               @ DW_AT_decl_file
	.byte	121                             @ DW_AT_decl_line
	.byte	3                               @ Abbrev [3] 0x2e:0x6 DW_TAG_enumerator
	.long	.Linfo_string4                  @ DW_AT_name
	.byte	0                               @ DW_AT_const_value
	.byte	3                               @ Abbrev [3] 0x34:0x6 DW_TAG_enumerator
	.long	.Linfo_string5                  @ DW_AT_name
	.byte	1                               @ DW_AT_const_value
	.byte	3                               @ Abbrev [3] 0x3a:0x6 DW_TAG_enumerator
	.long	.Linfo_string6                  @ DW_AT_name
	.byte	2                               @ DW_AT_const_value
	.byte	3                               @ Abbrev [3] 0x40:0x6 DW_TAG_enumerator
	.long	.Linfo_string7                  @ DW_AT_name
	.byte	3                               @ DW_AT_const_value
	.byte	3                               @ Abbrev [3] 0x46:0x6 DW_TAG_enumerator
	.long	.Linfo_string8                  @ DW_AT_name
	.byte	4                               @ DW_AT_const_value
	.byte	3                               @ Abbrev [3] 0x4c:0x6 DW_TAG_enumerator
	.long	.Linfo_string9                  @ DW_AT_name
	.byte	5                               @ DW_AT_const_value
	.byte	3                               @ Abbrev [3] 0x52:0x6 DW_TAG_enumerator
	.long	.Linfo_string10                 @ DW_AT_name
	.byte	6                               @ DW_AT_const_value
	.byte	3                               @ Abbrev [3] 0x58:0x6 DW_TAG_enumerator
	.long	.Linfo_string11                 @ DW_AT_name
	.byte	7                               @ DW_AT_const_value
	.byte	3                               @ Abbrev [3] 0x5e:0x6 DW_TAG_enumerator
	.long	.Linfo_string12                 @ DW_AT_name
	.byte	8                               @ DW_AT_const_value
	.byte	3                               @ Abbrev [3] 0x64:0x6 DW_TAG_enumerator
	.long	.Linfo_string13                 @ DW_AT_name
	.byte	9                               @ DW_AT_const_value
	.byte	3                               @ Abbrev [3] 0x6a:0x6 DW_TAG_enumerator
	.long	.Linfo_string14                 @ DW_AT_name
	.byte	10                              @ DW_AT_const_value
	.byte	3                               @ Abbrev [3] 0x70:0x6 DW_TAG_enumerator
	.long	.Linfo_string15                 @ DW_AT_name
	.byte	11                              @ DW_AT_const_value
	.byte	0                               @ End Of Children Mark
	.byte	4                               @ Abbrev [4] 0x77:0x7 DW_TAG_base_type
	.long	.Linfo_string3                  @ DW_AT_name
	.byte	7                               @ DW_AT_encoding
	.byte	4                               @ DW_AT_byte_size
	.byte	2                               @ Abbrev [2] 0x7e:0x15 DW_TAG_enumeration_type
	.long	119                             @ DW_AT_type
	.byte	4                               @ DW_AT_byte_size
	.byte	1                               @ DW_AT_decl_file
	.byte	62                              @ DW_AT_decl_line
	.byte	3                               @ Abbrev [3] 0x86:0x6 DW_TAG_enumerator
	.long	.Linfo_string16                 @ DW_AT_name
	.byte	0                               @ DW_AT_const_value
	.byte	3                               @ Abbrev [3] 0x8c:0x6 DW_TAG_enumerator
	.long	.Linfo_string17                 @ DW_AT_name
	.byte	1                               @ DW_AT_const_value
	.byte	0                               @ End Of Children Mark
	.byte	5                               @ Abbrev [5] 0x93:0xb DW_TAG_typedef
	.long	119                             @ DW_AT_type
	.long	.Linfo_string18                 @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	124                             @ DW_AT_decl_line
	.byte	4                               @ Abbrev [4] 0x9e:0x7 DW_TAG_base_type
	.long	.Linfo_string19                 @ DW_AT_name
	.byte	4                               @ DW_AT_encoding
	.byte	8                               @ DW_AT_byte_size
	.byte	5                               @ Abbrev [5] 0xa5:0xb DW_TAG_typedef
	.long	119                             @ DW_AT_type
	.long	.Linfo_string20                 @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	43                              @ DW_AT_decl_line
	.byte	5                               @ Abbrev [5] 0xb0:0xb DW_TAG_typedef
	.long	187                             @ DW_AT_type
	.long	.Linfo_string22                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	45                              @ DW_AT_decl_line
	.byte	4                               @ Abbrev [4] 0xbb:0x7 DW_TAG_base_type
	.long	.Linfo_string21                 @ DW_AT_name
	.byte	4                               @ DW_AT_encoding
	.byte	4                               @ DW_AT_byte_size
	.byte	4                               @ Abbrev [4] 0xc2:0x7 DW_TAG_base_type
	.long	.Linfo_string23                 @ DW_AT_name
	.byte	5                               @ DW_AT_encoding
	.byte	4                               @ DW_AT_byte_size
	.byte	6                               @ Abbrev [6] 0xc9:0xd3 DW_TAG_subprogram
	.long	.Linfo_string24                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	6                               @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.byte	1                               @ DW_AT_inline
	.byte	7                               @ Abbrev [7] 0xd1:0xb DW_TAG_formal_parameter
	.long	.Linfo_string25                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	6                               @ DW_AT_decl_line
	.long	412                             @ DW_AT_type
	.byte	7                               @ Abbrev [7] 0xdc:0xb DW_TAG_formal_parameter
	.long	.Linfo_string108                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	6                               @ DW_AT_decl_line
	.long	1510                            @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0xe7:0xb DW_TAG_variable
	.long	.Linfo_string53                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	8                               @ DW_AT_decl_line
	.long	1538                            @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0xf2:0xb DW_TAG_variable
	.long	.Linfo_string111                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	9                               @ DW_AT_decl_line
	.long	1368                            @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0xfd:0xb DW_TAG_variable
	.long	.Linfo_string112                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	10                              @ DW_AT_decl_line
	.long	1543                            @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x108:0xb DW_TAG_variable
	.long	.Linfo_string113                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	8                               @ DW_AT_decl_line
	.long	1538                            @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x113:0xb DW_TAG_variable
	.long	.Linfo_string72                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	9                               @ DW_AT_decl_line
	.long	1368                            @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x11e:0xb DW_TAG_variable
	.long	.Linfo_string71                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	10                              @ DW_AT_decl_line
	.long	1543                            @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x129:0xb DW_TAG_variable
	.long	.Linfo_string114                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	11                              @ DW_AT_decl_line
	.long	194                             @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x134:0xb DW_TAG_variable
	.long	.Linfo_string115                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	8                               @ DW_AT_decl_line
	.long	1538                            @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x13f:0xb DW_TAG_variable
	.long	.Linfo_string116                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	11                              @ DW_AT_decl_line
	.long	194                             @ DW_AT_type
	.byte	9                               @ Abbrev [9] 0x14a:0x51 DW_TAG_lexical_block
	.byte	8                               @ Abbrev [8] 0x14b:0xb DW_TAG_variable
	.long	.Linfo_string117                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	14                              @ DW_AT_decl_line
	.long	194                             @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x156:0xb DW_TAG_variable
	.long	.Linfo_string118                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	14                              @ DW_AT_decl_line
	.long	194                             @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x161:0xb DW_TAG_variable
	.long	.Linfo_string119                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	15                              @ DW_AT_decl_line
	.long	176                             @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x16c:0xb DW_TAG_variable
	.long	.Linfo_string120                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	15                              @ DW_AT_decl_line
	.long	176                             @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x177:0xb DW_TAG_variable
	.long	.Linfo_string121                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	15                              @ DW_AT_decl_line
	.long	176                             @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x182:0xb DW_TAG_variable
	.long	.Linfo_string122                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	15                              @ DW_AT_decl_line
	.long	176                             @ DW_AT_type
	.byte	9                               @ Abbrev [9] 0x18d:0xd DW_TAG_lexical_block
	.byte	8                               @ Abbrev [8] 0x18e:0xb DW_TAG_variable
	.long	.Linfo_string123                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	19                              @ DW_AT_decl_line
	.long	176                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	10                              @ Abbrev [10] 0x19c:0x5 DW_TAG_pointer_type
	.long	417                             @ DW_AT_type
	.byte	5                               @ Abbrev [5] 0x1a1:0xb DW_TAG_typedef
	.long	428                             @ DW_AT_type
	.long	.Linfo_string107                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	188                             @ DW_AT_decl_line
	.byte	11                              @ Abbrev [11] 0x1ac:0x25d DW_TAG_structure_type
	.short	512                             @ DW_AT_byte_size
	.byte	1                               @ DW_AT_decl_file
	.byte	157                             @ DW_AT_decl_line
	.byte	12                              @ Abbrev [12] 0x1b1:0xc DW_TAG_member
	.long	.Linfo_string26                 @ DW_AT_name
	.long	1033                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	158                             @ DW_AT_decl_line
	.byte	0                               @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x1bd:0xc DW_TAG_member
	.long	.Linfo_string53                 @ DW_AT_name
	.long	194                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	159                             @ DW_AT_decl_line
	.byte	192                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x1c9:0xc DW_TAG_member
	.long	.Linfo_string54                 @ DW_AT_name
	.long	194                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	159                             @ DW_AT_decl_line
	.byte	196                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x1d5:0xc DW_TAG_member
	.long	.Linfo_string55                 @ DW_AT_name
	.long	194                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	159                             @ DW_AT_decl_line
	.byte	200                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x1e1:0xc DW_TAG_member
	.long	.Linfo_string56                 @ DW_AT_name
	.long	194                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	159                             @ DW_AT_decl_line
	.byte	204                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x1ed:0xc DW_TAG_member
	.long	.Linfo_string57                 @ DW_AT_name
	.long	194                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	159                             @ DW_AT_decl_line
	.byte	208                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x1f9:0xc DW_TAG_member
	.long	.Linfo_string58                 @ DW_AT_name
	.long	194                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	160                             @ DW_AT_decl_line
	.byte	212                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x205:0xc DW_TAG_member
	.long	.Linfo_string59                 @ DW_AT_name
	.long	194                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	161                             @ DW_AT_decl_line
	.byte	216                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x211:0xc DW_TAG_member
	.long	.Linfo_string60                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	163                             @ DW_AT_decl_line
	.byte	224                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x21d:0xc DW_TAG_member
	.long	.Linfo_string61                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	163                             @ DW_AT_decl_line
	.byte	232                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x229:0xc DW_TAG_member
	.long	.Linfo_string62                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	163                             @ DW_AT_decl_line
	.byte	240                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x235:0xc DW_TAG_member
	.long	.Linfo_string63                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	163                             @ DW_AT_decl_line
	.byte	248                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x241:0xd DW_TAG_member
	.long	.Linfo_string64                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	163                             @ DW_AT_decl_line
	.short	256                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x24e:0xd DW_TAG_member
	.long	.Linfo_string65                 @ DW_AT_name
	.long	194                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	164                             @ DW_AT_decl_line
	.short	264                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x25b:0xd DW_TAG_member
	.long	.Linfo_string66                 @ DW_AT_name
	.long	194                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	164                             @ DW_AT_decl_line
	.short	268                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x268:0xd DW_TAG_member
	.long	.Linfo_string67                 @ DW_AT_name
	.long	194                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	165                             @ DW_AT_decl_line
	.short	272                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x275:0xd DW_TAG_member
	.long	.Linfo_string68                 @ DW_AT_name
	.long	194                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	165                             @ DW_AT_decl_line
	.short	276                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x282:0xd DW_TAG_member
	.long	.Linfo_string69                 @ DW_AT_name
	.long	1368                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	280                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x28f:0xd DW_TAG_member
	.long	.Linfo_string70                 @ DW_AT_name
	.long	1368                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	284                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x29c:0xd DW_TAG_member
	.long	.Linfo_string71                 @ DW_AT_name
	.long	1368                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	288                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x2a9:0xd DW_TAG_member
	.long	.Linfo_string72                 @ DW_AT_name
	.long	1368                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	292                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x2b6:0xd DW_TAG_member
	.long	.Linfo_string73                 @ DW_AT_name
	.long	1368                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	296                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x2c3:0xd DW_TAG_member
	.long	.Linfo_string74                 @ DW_AT_name
	.long	1368                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	300                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x2d0:0xd DW_TAG_member
	.long	.Linfo_string75                 @ DW_AT_name
	.long	1368                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	304                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x2dd:0xd DW_TAG_member
	.long	.Linfo_string76                 @ DW_AT_name
	.long	1368                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	167                             @ DW_AT_decl_line
	.short	308                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x2ea:0xd DW_TAG_member
	.long	.Linfo_string77                 @ DW_AT_name
	.long	1368                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	169                             @ DW_AT_decl_line
	.short	312                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x2f7:0xd DW_TAG_member
	.long	.Linfo_string78                 @ DW_AT_name
	.long	1368                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	171                             @ DW_AT_decl_line
	.short	316                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x304:0xd DW_TAG_member
	.long	.Linfo_string79                 @ DW_AT_name
	.long	1373                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	172                             @ DW_AT_decl_line
	.short	320                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x311:0xd DW_TAG_member
	.long	.Linfo_string80                 @ DW_AT_name
	.long	1373                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	173                             @ DW_AT_decl_line
	.short	324                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x31e:0xd DW_TAG_member
	.long	.Linfo_string81                 @ DW_AT_name
	.long	1373                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	173                             @ DW_AT_decl_line
	.short	328                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x32b:0xd DW_TAG_member
	.long	.Linfo_string82                 @ DW_AT_name
	.long	1373                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	174                             @ DW_AT_decl_line
	.short	332                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x338:0xd DW_TAG_member
	.long	.Linfo_string83                 @ DW_AT_name
	.long	1373                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	175                             @ DW_AT_decl_line
	.short	336                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x345:0xd DW_TAG_member
	.long	.Linfo_string84                 @ DW_AT_name
	.long	1373                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	175                             @ DW_AT_decl_line
	.short	340                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x352:0xd DW_TAG_member
	.long	.Linfo_string85                 @ DW_AT_name
	.long	1373                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	176                             @ DW_AT_decl_line
	.short	344                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x35f:0xd DW_TAG_member
	.long	.Linfo_string86                 @ DW_AT_name
	.long	1373                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	177                             @ DW_AT_decl_line
	.short	348                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x36c:0xd DW_TAG_member
	.long	.Linfo_string87                 @ DW_AT_name
	.long	1378                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	178                             @ DW_AT_decl_line
	.short	352                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x379:0xd DW_TAG_member
	.long	.Linfo_string88                 @ DW_AT_name
	.long	1383                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	180                             @ DW_AT_decl_line
	.short	356                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x386:0xd DW_TAG_member
	.long	.Linfo_string90                 @ DW_AT_name
	.long	1395                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	180                             @ DW_AT_decl_line
	.short	360                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x393:0xd DW_TAG_member
	.long	.Linfo_string91                 @ DW_AT_name
	.long	1406                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	182                             @ DW_AT_decl_line
	.short	364                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x3a0:0xd DW_TAG_member
	.long	.Linfo_string92                 @ DW_AT_name
	.long	1406                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	182                             @ DW_AT_decl_line
	.short	368                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x3ad:0xd DW_TAG_member
	.long	.Linfo_string93                 @ DW_AT_name
	.long	194                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	183                             @ DW_AT_decl_line
	.short	372                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x3ba:0xd DW_TAG_member
	.long	.Linfo_string94                 @ DW_AT_name
	.long	194                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	183                             @ DW_AT_decl_line
	.short	376                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x3c7:0xd DW_TAG_member
	.long	.Linfo_string95                 @ DW_AT_name
	.long	194                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	183                             @ DW_AT_decl_line
	.short	380                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x3d4:0xd DW_TAG_member
	.long	.Linfo_string96                 @ DW_AT_name
	.long	1406                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	184                             @ DW_AT_decl_line
	.short	384                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x3e1:0xd DW_TAG_member
	.long	.Linfo_string97                 @ DW_AT_name
	.long	1406                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	185                             @ DW_AT_decl_line
	.short	388                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x3ee:0xd DW_TAG_member
	.long	.Linfo_string98                 @ DW_AT_name
	.long	1406                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	186                             @ DW_AT_decl_line
	.short	392                             @ DW_AT_data_member_location
	.byte	13                              @ Abbrev [13] 0x3fb:0xd DW_TAG_member
	.long	.Linfo_string99                 @ DW_AT_name
	.long	1416                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	187                             @ DW_AT_decl_line
	.short	400                             @ DW_AT_data_member_location
	.byte	0                               @ End Of Children Mark
	.byte	5                               @ Abbrev [5] 0x409:0xb DW_TAG_typedef
	.long	1044                            @ DW_AT_type
	.long	.Linfo_string52                 @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	107                             @ DW_AT_decl_line
	.byte	14                              @ Abbrev [14] 0x414:0x125 DW_TAG_structure_type
	.byte	192                             @ DW_AT_byte_size
	.byte	1                               @ DW_AT_decl_file
	.byte	77                              @ DW_AT_decl_line
	.byte	12                              @ Abbrev [12] 0x418:0xc DW_TAG_member
	.long	.Linfo_string27                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	79                              @ DW_AT_decl_line
	.byte	0                               @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x424:0xc DW_TAG_member
	.long	.Linfo_string28                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	80                              @ DW_AT_decl_line
	.byte	8                               @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x430:0xc DW_TAG_member
	.long	.Linfo_string29                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	81                              @ DW_AT_decl_line
	.byte	16                              @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x43c:0xc DW_TAG_member
	.long	.Linfo_string30                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	82                              @ DW_AT_decl_line
	.byte	24                              @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x448:0xc DW_TAG_member
	.long	.Linfo_string31                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	83                              @ DW_AT_decl_line
	.byte	32                              @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x454:0xc DW_TAG_member
	.long	.Linfo_string32                 @ DW_AT_name
	.long	194                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	84                              @ DW_AT_decl_line
	.byte	40                              @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x460:0xc DW_TAG_member
	.long	.Linfo_string33                 @ DW_AT_name
	.long	194                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	86                              @ DW_AT_decl_line
	.byte	44                              @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x46c:0xc DW_TAG_member
	.long	.Linfo_string34                 @ DW_AT_name
	.long	194                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	87                              @ DW_AT_decl_line
	.byte	48                              @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x478:0xc DW_TAG_member
	.long	.Linfo_string35                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	88                              @ DW_AT_decl_line
	.byte	56                              @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x484:0xc DW_TAG_member
	.long	.Linfo_string36                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	89                              @ DW_AT_decl_line
	.byte	64                              @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x490:0xc DW_TAG_member
	.long	.Linfo_string37                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	90                              @ DW_AT_decl_line
	.byte	72                              @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x49c:0xc DW_TAG_member
	.long	.Linfo_string38                 @ DW_AT_name
	.long	1337                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	91                              @ DW_AT_decl_line
	.byte	80                              @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x4a8:0xc DW_TAG_member
	.long	.Linfo_string40                 @ DW_AT_name
	.long	1356                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	92                              @ DW_AT_decl_line
	.byte	104                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x4b4:0xc DW_TAG_member
	.long	.Linfo_string41                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	93                              @ DW_AT_decl_line
	.byte	120                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x4c0:0xc DW_TAG_member
	.long	.Linfo_string42                 @ DW_AT_name
	.long	194                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	94                              @ DW_AT_decl_line
	.byte	128                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x4cc:0xc DW_TAG_member
	.long	.Linfo_string43                 @ DW_AT_name
	.long	194                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	95                              @ DW_AT_decl_line
	.byte	132                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x4d8:0xc DW_TAG_member
	.long	.Linfo_string44                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	96                              @ DW_AT_decl_line
	.byte	136                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x4e4:0xc DW_TAG_member
	.long	.Linfo_string45                 @ DW_AT_name
	.long	194                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	97                              @ DW_AT_decl_line
	.byte	144                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x4f0:0xc DW_TAG_member
	.long	.Linfo_string46                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	98                              @ DW_AT_decl_line
	.byte	152                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x4fc:0xc DW_TAG_member
	.long	.Linfo_string47                 @ DW_AT_name
	.long	194                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	99                              @ DW_AT_decl_line
	.byte	160                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x508:0xc DW_TAG_member
	.long	.Linfo_string48                 @ DW_AT_name
	.long	194                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	101                             @ DW_AT_decl_line
	.byte	164                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x514:0xc DW_TAG_member
	.long	.Linfo_string49                 @ DW_AT_name
	.long	194                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	102                             @ DW_AT_decl_line
	.byte	168                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x520:0xc DW_TAG_member
	.long	.Linfo_string50                 @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	103                             @ DW_AT_decl_line
	.byte	176                             @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x52c:0xc DW_TAG_member
	.long	.Linfo_string51                 @ DW_AT_name
	.long	194                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	105                             @ DW_AT_decl_line
	.byte	184                             @ DW_AT_data_member_location
	.byte	0                               @ End Of Children Mark
	.byte	15                              @ Abbrev [15] 0x539:0xc DW_TAG_array_type
	.long	158                             @ DW_AT_type
	.byte	16                              @ Abbrev [16] 0x53e:0x6 DW_TAG_subrange_type
	.long	1349                            @ DW_AT_type
	.byte	3                               @ DW_AT_count
	.byte	0                               @ End Of Children Mark
	.byte	17                              @ Abbrev [17] 0x545:0x7 DW_TAG_base_type
	.long	.Linfo_string39                 @ DW_AT_name
	.byte	8                               @ DW_AT_byte_size
	.byte	7                               @ DW_AT_encoding
	.byte	15                              @ Abbrev [15] 0x54c:0xc DW_TAG_array_type
	.long	158                             @ DW_AT_type
	.byte	16                              @ Abbrev [16] 0x551:0x6 DW_TAG_subrange_type
	.long	1349                            @ DW_AT_type
	.byte	2                               @ DW_AT_count
	.byte	0                               @ End Of Children Mark
	.byte	10                              @ Abbrev [10] 0x558:0x5 DW_TAG_pointer_type
	.long	176                             @ DW_AT_type
	.byte	10                              @ Abbrev [10] 0x55d:0x5 DW_TAG_pointer_type
	.long	158                             @ DW_AT_type
	.byte	10                              @ Abbrev [10] 0x562:0x5 DW_TAG_pointer_type
	.long	194                             @ DW_AT_type
	.byte	10                              @ Abbrev [10] 0x567:0x5 DW_TAG_pointer_type
	.long	1388                            @ DW_AT_type
	.byte	4                               @ Abbrev [4] 0x56c:0x7 DW_TAG_base_type
	.long	.Linfo_string89                 @ DW_AT_name
	.byte	8                               @ DW_AT_encoding
	.byte	1                               @ DW_AT_byte_size
	.byte	5                               @ Abbrev [5] 0x573:0xb DW_TAG_typedef
	.long	119                             @ DW_AT_type
	.long	.Linfo_string20                 @ DW_AT_name
	.byte	4                               @ DW_AT_decl_file
	.byte	18                              @ DW_AT_decl_line
	.byte	10                              @ Abbrev [10] 0x57e:0x5 DW_TAG_pointer_type
	.long	1411                            @ DW_AT_type
	.byte	18                              @ Abbrev [18] 0x583:0x5 DW_TAG_const_type
	.long	158                             @ DW_AT_type
	.byte	5                               @ Abbrev [5] 0x588:0xb DW_TAG_typedef
	.long	1427                            @ DW_AT_type
	.long	.Linfo_string106                @ DW_AT_name
	.byte	1                               @ DW_AT_decl_file
	.byte	128                             @ DW_AT_decl_line
	.byte	14                              @ Abbrev [14] 0x593:0x35 DW_TAG_structure_type
	.byte	112                             @ DW_AT_byte_size
	.byte	1                               @ DW_AT_decl_file
	.byte	123                             @ DW_AT_decl_line
	.byte	12                              @ Abbrev [12] 0x597:0xc DW_TAG_member
	.long	.Linfo_string100                @ DW_AT_name
	.long	1480                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	124                             @ DW_AT_decl_line
	.byte	0                               @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x5a3:0xc DW_TAG_member
	.long	.Linfo_string103                @ DW_AT_name
	.long	147                             @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	125                             @ DW_AT_decl_line
	.byte	88                              @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x5af:0xc DW_TAG_member
	.long	.Linfo_string104                @ DW_AT_name
	.long	1492                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	126                             @ DW_AT_decl_line
	.byte	96                              @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x5bb:0xc DW_TAG_member
	.long	.Linfo_string105                @ DW_AT_name
	.long	1492                            @ DW_AT_type
	.byte	1                               @ DW_AT_decl_file
	.byte	127                             @ DW_AT_decl_line
	.byte	104                             @ DW_AT_data_member_location
	.byte	0                               @ End Of Children Mark
	.byte	15                              @ Abbrev [15] 0x5c8:0xc DW_TAG_array_type
	.long	1492                            @ DW_AT_type
	.byte	16                              @ Abbrev [16] 0x5cd:0x6 DW_TAG_subrange_type
	.long	1349                            @ DW_AT_type
	.byte	11                              @ DW_AT_count
	.byte	0                               @ End Of Children Mark
	.byte	5                               @ Abbrev [5] 0x5d4:0xb DW_TAG_typedef
	.long	1503                            @ DW_AT_type
	.long	.Linfo_string102                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	129                             @ DW_AT_decl_line
	.byte	4                               @ Abbrev [4] 0x5df:0x7 DW_TAG_base_type
	.long	.Linfo_string101                @ DW_AT_name
	.byte	7                               @ DW_AT_encoding
	.byte	8                               @ DW_AT_byte_size
	.byte	10                              @ Abbrev [10] 0x5e6:0x5 DW_TAG_pointer_type
	.long	1515                            @ DW_AT_type
	.byte	18                              @ Abbrev [18] 0x5eb:0x5 DW_TAG_const_type
	.long	1520                            @ DW_AT_type
	.byte	5                               @ Abbrev [5] 0x5f0:0xb DW_TAG_typedef
	.long	1531                            @ DW_AT_type
	.long	.Linfo_string110                @ DW_AT_name
	.byte	2                               @ DW_AT_decl_file
	.byte	94                              @ DW_AT_decl_line
	.byte	4                               @ Abbrev [4] 0x5fb:0x7 DW_TAG_base_type
	.long	.Linfo_string109                @ DW_AT_name
	.byte	5                               @ DW_AT_encoding
	.byte	2                               @ DW_AT_byte_size
	.byte	18                              @ Abbrev [18] 0x602:0x5 DW_TAG_const_type
	.long	194                             @ DW_AT_type
	.byte	10                              @ Abbrev [10] 0x607:0x5 DW_TAG_pointer_type
	.long	1548                            @ DW_AT_type
	.byte	18                              @ Abbrev [18] 0x60c:0x5 DW_TAG_const_type
	.long	176                             @ DW_AT_type
	.byte	6                               @ Abbrev [6] 0x611:0x126 DW_TAG_subprogram
	.long	.Linfo_string124                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	101                             @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.byte	1                               @ DW_AT_inline
	.byte	7                               @ Abbrev [7] 0x619:0xb DW_TAG_formal_parameter
	.long	.Linfo_string25                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	101                             @ DW_AT_decl_line
	.long	412                             @ DW_AT_type
	.byte	7                               @ Abbrev [7] 0x624:0xb DW_TAG_formal_parameter
	.long	.Linfo_string125                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	101                             @ DW_AT_decl_line
	.long	194                             @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x62f:0xb DW_TAG_variable
	.long	.Linfo_string126                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	103                             @ DW_AT_decl_line
	.long	1847                            @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x63a:0xb DW_TAG_variable
	.long	.Linfo_string127                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	104                             @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x645:0xb DW_TAG_variable
	.long	.Linfo_string128                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	105                             @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x650:0xb DW_TAG_variable
	.long	.Linfo_string129                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	105                             @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x65b:0xb DW_TAG_variable
	.long	.Linfo_string130                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	105                             @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x666:0xb DW_TAG_variable
	.long	.Linfo_string131                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	105                             @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x671:0xb DW_TAG_variable
	.long	.Linfo_string132                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	106                             @ DW_AT_decl_line
	.long	194                             @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x67c:0xb DW_TAG_variable
	.long	.Linfo_string116                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	106                             @ DW_AT_decl_line
	.long	194                             @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x687:0xb DW_TAG_variable
	.long	.Linfo_string133                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	106                             @ DW_AT_decl_line
	.long	194                             @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x692:0xb DW_TAG_variable
	.long	.Linfo_string114                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	106                             @ DW_AT_decl_line
	.long	194                             @ DW_AT_type
	.byte	9                               @ Abbrev [9] 0x69d:0x5e DW_TAG_lexical_block
	.byte	8                               @ Abbrev [8] 0x69e:0xb DW_TAG_variable
	.long	.Linfo_string134                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	108                             @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x6a9:0xb DW_TAG_variable
	.long	.Linfo_string135                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	108                             @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x6b4:0xb DW_TAG_variable
	.long	.Linfo_string136                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	108                             @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x6bf:0xb DW_TAG_variable
	.long	.Linfo_string123                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	108                             @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x6ca:0xb DW_TAG_variable
	.long	.Linfo_string137                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	109                             @ DW_AT_decl_line
	.long	1857                            @ DW_AT_type
	.byte	9                               @ Abbrev [9] 0x6d5:0x18 DW_TAG_lexical_block
	.byte	8                               @ Abbrev [8] 0x6d6:0xb DW_TAG_variable
	.long	.Linfo_string143                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	111                             @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x6e1:0xb DW_TAG_variable
	.long	.Linfo_string144                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	111                             @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	9                               @ Abbrev [9] 0x6ed:0xd DW_TAG_lexical_block
	.byte	8                               @ Abbrev [8] 0x6ee:0xb DW_TAG_variable
	.long	.Linfo_string145                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	122                             @ DW_AT_decl_line
	.long	1368                            @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	9                               @ Abbrev [9] 0x6fb:0x3b DW_TAG_lexical_block
	.byte	8                               @ Abbrev [8] 0x6fc:0xb DW_TAG_variable
	.long	.Linfo_string146                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	129                             @ DW_AT_decl_line
	.long	1548                            @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x707:0xb DW_TAG_variable
	.long	.Linfo_string147                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	129                             @ DW_AT_decl_line
	.long	1548                            @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x712:0xb DW_TAG_variable
	.long	.Linfo_string148                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	130                             @ DW_AT_decl_line
	.long	1368                            @ DW_AT_type
	.byte	9                               @ Abbrev [9] 0x71d:0x18 DW_TAG_lexical_block
	.byte	8                               @ Abbrev [8] 0x71e:0xb DW_TAG_variable
	.long	.Linfo_string149                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	132                             @ DW_AT_decl_line
	.long	176                             @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x729:0xb DW_TAG_variable
	.long	.Linfo_string150                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	132                             @ DW_AT_decl_line
	.long	176                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	10                              @ Abbrev [10] 0x737:0x5 DW_TAG_pointer_type
	.long	1852                            @ DW_AT_type
	.byte	18                              @ Abbrev [18] 0x73c:0x5 DW_TAG_const_type
	.long	1033                            @ DW_AT_type
	.byte	5                               @ Abbrev [5] 0x741:0xb DW_TAG_typedef
	.long	1868                            @ DW_AT_type
	.long	.Linfo_string142                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	48                              @ DW_AT_decl_line
	.byte	14                              @ Abbrev [14] 0x74c:0x35 DW_TAG_structure_type
	.byte	40                              @ DW_AT_byte_size
	.byte	3                               @ DW_AT_decl_file
	.byte	44                              @ DW_AT_decl_line
	.byte	12                              @ Abbrev [12] 0x750:0xc DW_TAG_member
	.long	.Linfo_string138                @ DW_AT_name
	.long	1921                            @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	45                              @ DW_AT_decl_line
	.byte	0                               @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x75c:0xc DW_TAG_member
	.long	.Linfo_string139                @ DW_AT_name
	.long	194                             @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	46                              @ DW_AT_decl_line
	.byte	16                              @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x768:0xc DW_TAG_member
	.long	.Linfo_string140                @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	47                              @ DW_AT_decl_line
	.byte	24                              @ DW_AT_data_member_location
	.byte	12                              @ Abbrev [12] 0x774:0xc DW_TAG_member
	.long	.Linfo_string141                @ DW_AT_name
	.long	158                             @ DW_AT_type
	.byte	3                               @ DW_AT_decl_file
	.byte	47                              @ DW_AT_decl_line
	.byte	32                              @ DW_AT_data_member_location
	.byte	0                               @ End Of Children Mark
	.byte	15                              @ Abbrev [15] 0x781:0xc DW_TAG_array_type
	.long	176                             @ DW_AT_type
	.byte	16                              @ Abbrev [16] 0x786:0x6 DW_TAG_subrange_type
	.long	1349                            @ DW_AT_type
	.byte	4                               @ DW_AT_count
	.byte	0                               @ End Of Children Mark
	.byte	19                              @ Abbrev [19] 0x78d:0x308 DW_TAG_subprogram
	.long	.Lfunc_begin0                   @ DW_AT_low_pc
	.long	.Lfunc_end0-.Lfunc_begin0       @ DW_AT_high_pc
	.byte	1                               @ DW_AT_frame_base
	.byte	87
                                        @ DW_AT_GNU_all_call_sites
	.long	.Linfo_string155                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	177                             @ DW_AT_decl_line
                                        @ DW_AT_prototyped
                                        @ DW_AT_external
	.byte	20                              @ Abbrev [20] 0x79e:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc0                    @ DW_AT_location
	.long	.Linfo_string25                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	177                             @ DW_AT_decl_line
	.long	412                             @ DW_AT_type
	.byte	20                              @ Abbrev [20] 0x7ad:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc1                    @ DW_AT_location
	.long	.Linfo_string108                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	177                             @ DW_AT_decl_line
	.long	1510                            @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0x7bc:0xf DW_TAG_variable
	.long	.Ldebug_loc2                    @ DW_AT_location
	.long	.Linfo_string33                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	179                             @ DW_AT_decl_line
	.long	1538                            @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0x7cb:0xf DW_TAG_variable
	.long	.Ldebug_loc3                    @ DW_AT_location
	.long	.Linfo_string55                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	179                             @ DW_AT_decl_line
	.long	1538                            @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0x7da:0xf DW_TAG_variable
	.long	.Ldebug_loc4                    @ DW_AT_location
	.long	.Linfo_string125                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	179                             @ DW_AT_decl_line
	.long	1538                            @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0x7e9:0xf DW_TAG_variable
	.long	.Ldebug_loc12                   @ DW_AT_location
	.long	.Linfo_string159                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	181                             @ DW_AT_decl_line
	.long	147                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0x7f8:0xf DW_TAG_variable
	.long	.Ldebug_loc30                   @ DW_AT_location
	.long	.Linfo_string114                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	180                             @ DW_AT_decl_line
	.long	194                             @ DW_AT_type
	.byte	22                              @ Abbrev [22] 0x807:0xba DW_TAG_inlined_subroutine
	.long	201                             @ DW_AT_abstract_origin
	.long	.Ldebug_ranges0                 @ DW_AT_ranges
	.byte	3                               @ DW_AT_call_file
	.byte	182                             @ DW_AT_call_line
	.byte	5                               @ DW_AT_call_column
	.byte	23                              @ Abbrev [23] 0x813:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc14                   @ DW_AT_location
	.long	209                             @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x81c:0x9 DW_TAG_variable
	.long	.Ldebug_loc5                    @ DW_AT_location
	.long	231                             @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x825:0x9 DW_TAG_variable
	.long	.Ldebug_loc6                    @ DW_AT_location
	.long	242                             @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x82e:0x9 DW_TAG_variable
	.long	.Ldebug_loc7                    @ DW_AT_location
	.long	253                             @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x837:0x9 DW_TAG_variable
	.long	.Ldebug_loc8                    @ DW_AT_location
	.long	264                             @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x840:0x9 DW_TAG_variable
	.long	.Ldebug_loc9                    @ DW_AT_location
	.long	275                             @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x849:0x9 DW_TAG_variable
	.long	.Ldebug_loc10                   @ DW_AT_location
	.long	286                             @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x852:0x9 DW_TAG_variable
	.long	.Ldebug_loc11                   @ DW_AT_location
	.long	297                             @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x85b:0x9 DW_TAG_variable
	.long	.Ldebug_loc13                   @ DW_AT_location
	.long	308                             @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x864:0x9 DW_TAG_variable
	.long	.Ldebug_loc21                   @ DW_AT_location
	.long	319                             @ DW_AT_abstract_origin
	.byte	25                              @ Abbrev [25] 0x86d:0x53 DW_TAG_lexical_block
	.long	.Ldebug_ranges1                 @ DW_AT_ranges
	.long	330                             @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x876:0x9 DW_TAG_variable
	.long	.Ldebug_loc15                   @ DW_AT_location
	.long	331                             @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x87f:0x9 DW_TAG_variable
	.long	.Ldebug_loc16                   @ DW_AT_location
	.long	342                             @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x888:0x9 DW_TAG_variable
	.long	.Ldebug_loc17                   @ DW_AT_location
	.long	353                             @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x891:0x9 DW_TAG_variable
	.long	.Ldebug_loc18                   @ DW_AT_location
	.long	364                             @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x89a:0x9 DW_TAG_variable
	.long	.Ldebug_loc19                   @ DW_AT_location
	.long	375                             @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x8a3:0x9 DW_TAG_variable
	.long	.Ldebug_loc20                   @ DW_AT_location
	.long	386                             @ DW_AT_abstract_origin
	.byte	25                              @ Abbrev [25] 0x8ac:0x13 DW_TAG_lexical_block
	.long	.Ldebug_ranges2                 @ DW_AT_ranges
	.long	397                             @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x8b5:0x9 DW_TAG_variable
	.long	.Ldebug_loc22                   @ DW_AT_location
	.long	398                             @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	26                              @ Abbrev [26] 0x8c1:0x145 DW_TAG_lexical_block
	.long	.Ldebug_ranges3                 @ DW_AT_ranges
	.byte	21                              @ Abbrev [21] 0x8c6:0xf DW_TAG_variable
	.long	.Ldebug_loc23                   @ DW_AT_location
	.long	.Linfo_string160                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	210                             @ DW_AT_decl_line
	.long	147                             @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0x8d5:0xb DW_TAG_variable
	.long	.Linfo_string145                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	209                             @ DW_AT_decl_line
	.long	1368                            @ DW_AT_type
	.byte	22                              @ Abbrev [22] 0x8e0:0x110 DW_TAG_inlined_subroutine
	.long	1553                            @ DW_AT_abstract_origin
	.long	.Ldebug_ranges4                 @ DW_AT_ranges
	.byte	3                               @ DW_AT_call_file
	.byte	211                             @ DW_AT_call_line
	.byte	9                               @ DW_AT_call_column
	.byte	23                              @ Abbrev [23] 0x8ec:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc24                   @ DW_AT_location
	.long	1561                            @ DW_AT_abstract_origin
	.byte	23                              @ Abbrev [23] 0x8f5:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc25                   @ DW_AT_location
	.long	1572                            @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x8fe:0x9 DW_TAG_variable
	.long	.Ldebug_loc26                   @ DW_AT_location
	.long	1583                            @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x907:0x9 DW_TAG_variable
	.long	.Ldebug_loc32                   @ DW_AT_location
	.long	1594                            @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x910:0x9 DW_TAG_variable
	.long	.Ldebug_loc33                   @ DW_AT_location
	.long	1605                            @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x919:0x9 DW_TAG_variable
	.long	.Ldebug_loc34                   @ DW_AT_location
	.long	1616                            @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x922:0x9 DW_TAG_variable
	.long	.Ldebug_loc35                   @ DW_AT_location
	.long	1627                            @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x92b:0x9 DW_TAG_variable
	.long	.Ldebug_loc36                   @ DW_AT_location
	.long	1638                            @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x934:0x9 DW_TAG_variable
	.long	.Ldebug_loc37                   @ DW_AT_location
	.long	1649                            @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x93d:0x9 DW_TAG_variable
	.long	.Ldebug_loc38                   @ DW_AT_location
	.long	1660                            @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x946:0x9 DW_TAG_variable
	.long	.Ldebug_loc40                   @ DW_AT_location
	.long	1671                            @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x94f:0x9 DW_TAG_variable
	.long	.Ldebug_loc46                   @ DW_AT_location
	.long	1682                            @ DW_AT_abstract_origin
	.byte	27                              @ Abbrev [27] 0x958:0x52 DW_TAG_lexical_block
	.long	.Ltmp165                        @ DW_AT_low_pc
	.long	.Ltmp189-.Ltmp165               @ DW_AT_high_pc
	.long	1693                            @ DW_AT_abstract_origin
	.byte	28                              @ Abbrev [28] 0x965:0x9 DW_TAG_variable
	.byte	3                               @ DW_AT_location
	.byte	125
	.asciz	"\350"
	.long	1694                            @ DW_AT_abstract_origin
	.byte	28                              @ Abbrev [28] 0x96e:0x9 DW_TAG_variable
	.byte	3                               @ DW_AT_location
	.byte	125
	.asciz	"\340"
	.long	1705                            @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x977:0x9 DW_TAG_variable
	.long	.Ldebug_loc39                   @ DW_AT_location
	.long	1716                            @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x980:0x9 DW_TAG_variable
	.long	.Ldebug_loc43                   @ DW_AT_location
	.long	1727                            @ DW_AT_abstract_origin
	.byte	27                              @ Abbrev [27] 0x989:0x20 DW_TAG_lexical_block
	.long	.Ltmp169                        @ DW_AT_low_pc
	.long	.Ltmp176-.Ltmp169               @ DW_AT_high_pc
	.long	1749                            @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x996:0x9 DW_TAG_variable
	.long	.Ldebug_loc41                   @ DW_AT_location
	.long	1750                            @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x99f:0x9 DW_TAG_variable
	.long	.Ldebug_loc42                   @ DW_AT_location
	.long	1761                            @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	27                              @ Abbrev [27] 0x9aa:0x45 DW_TAG_lexical_block
	.long	.Ltmp196                        @ DW_AT_low_pc
	.long	.Ltmp244-.Ltmp196               @ DW_AT_high_pc
	.long	1787                            @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x9b7:0x9 DW_TAG_variable
	.long	.Ldebug_loc44                   @ DW_AT_location
	.long	1788                            @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x9c0:0x9 DW_TAG_variable
	.long	.Ldebug_loc45                   @ DW_AT_location
	.long	1799                            @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x9c9:0x9 DW_TAG_variable
	.long	.Ldebug_loc47                   @ DW_AT_location
	.long	1810                            @ DW_AT_abstract_origin
	.byte	25                              @ Abbrev [25] 0x9d2:0x1c DW_TAG_lexical_block
	.long	.Ldebug_ranges5                 @ DW_AT_ranges
	.long	1821                            @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x9db:0x9 DW_TAG_variable
	.long	.Ldebug_loc48                   @ DW_AT_location
	.long	1822                            @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0x9e4:0x9 DW_TAG_variable
	.long	.Ldebug_loc49                   @ DW_AT_location
	.long	1833                            @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	26                              @ Abbrev [26] 0x9f0:0x15 DW_TAG_lexical_block
	.long	.Ldebug_ranges6                 @ DW_AT_ranges
	.byte	21                              @ Abbrev [21] 0x9f5:0xf DW_TAG_variable
	.long	.Ldebug_loc50                   @ DW_AT_location
	.long	.Linfo_string163                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	214                             @ DW_AT_decl_line
	.long	147                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	26                              @ Abbrev [26] 0xa06:0x8e DW_TAG_lexical_block
	.long	.Ldebug_ranges7                 @ DW_AT_ranges
	.byte	21                              @ Abbrev [21] 0xa0b:0xf DW_TAG_variable
	.long	.Ldebug_loc27                   @ DW_AT_location
	.long	.Linfo_string161                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	185                             @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xa1a:0xf DW_TAG_variable
	.long	.Ldebug_loc28                   @ DW_AT_location
	.long	.Linfo_string162                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	185                             @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xa29:0xf DW_TAG_variable
	.long	.Ldebug_loc29                   @ DW_AT_location
	.long	.Linfo_string160                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	186                             @ DW_AT_decl_line
	.long	147                             @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0xa38:0x42 DW_TAG_lexical_block
	.long	.Ldebug_ranges8                 @ DW_AT_ranges
	.byte	21                              @ Abbrev [21] 0xa3d:0xf DW_TAG_variable
	.long	.Ldebug_loc51                   @ DW_AT_location
	.long	.Linfo_string149                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	192                             @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xa4c:0xf DW_TAG_variable
	.long	.Ldebug_loc52                   @ DW_AT_location
	.long	.Linfo_string164                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	193                             @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xa5b:0xf DW_TAG_variable
	.long	.Ldebug_loc53                   @ DW_AT_location
	.long	.Linfo_string150                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	192                             @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xa6a:0xf DW_TAG_variable
	.long	.Ldebug_loc54                   @ DW_AT_location
	.long	.Linfo_string165                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	193                             @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	29                              @ Abbrev [29] 0xa7a:0x19 DW_TAG_lexical_block
	.long	.Ltmp147                        @ DW_AT_low_pc
	.long	.Ltmp152-.Ltmp147               @ DW_AT_high_pc
	.byte	21                              @ Abbrev [21] 0xa83:0xf DW_TAG_variable
	.long	.Ldebug_loc31                   @ DW_AT_location
	.long	.Linfo_string163                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	204                             @ DW_AT_decl_line
	.long	147                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	30                              @ Abbrev [30] 0xa95:0x17d DW_TAG_subprogram
	.long	.Lfunc_begin1                   @ DW_AT_low_pc
	.long	.Lfunc_end1-.Lfunc_begin1       @ DW_AT_high_pc
	.byte	1                               @ DW_AT_frame_base
	.byte	87
                                        @ DW_AT_GNU_all_call_sites
	.long	.Linfo_string156                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	140                             @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.byte	20                              @ Abbrev [20] 0xaa6:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc55                   @ DW_AT_location
	.long	.Linfo_string25                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	140                             @ DW_AT_decl_line
	.long	412                             @ DW_AT_type
	.byte	20                              @ Abbrev [20] 0xab5:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc56                   @ DW_AT_location
	.long	.Linfo_string125                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	140                             @ DW_AT_decl_line
	.long	194                             @ DW_AT_type
	.byte	20                              @ Abbrev [20] 0xac4:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc57                   @ DW_AT_location
	.long	.Linfo_string148                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	140                             @ DW_AT_decl_line
	.long	1543                            @ DW_AT_type
	.byte	20                              @ Abbrev [20] 0xad3:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc58                   @ DW_AT_location
	.long	.Linfo_string166                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	140                             @ DW_AT_decl_line
	.long	1543                            @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xae2:0xf DW_TAG_variable
	.long	.Ldebug_loc59                   @ DW_AT_location
	.long	.Linfo_string54                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	142                             @ DW_AT_decl_line
	.long	1538                            @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xaf1:0xf DW_TAG_variable
	.long	.Ldebug_loc60                   @ DW_AT_location
	.long	.Linfo_string56                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	142                             @ DW_AT_decl_line
	.long	1538                            @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xb00:0xf DW_TAG_variable
	.long	.Ldebug_loc61                   @ DW_AT_location
	.long	.Linfo_string167                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	142                             @ DW_AT_decl_line
	.long	1538                            @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xb0f:0xf DW_TAG_variable
	.long	.Ldebug_loc62                   @ DW_AT_location
	.long	.Linfo_string168                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	143                             @ DW_AT_decl_line
	.long	1543                            @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xb1e:0xf DW_TAG_variable
	.long	.Ldebug_loc63                   @ DW_AT_location
	.long	.Linfo_string169                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	144                             @ DW_AT_decl_line
	.long	194                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xb2d:0xf DW_TAG_variable
	.long	.Ldebug_loc66                   @ DW_AT_location
	.long	.Linfo_string111                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	144                             @ DW_AT_decl_line
	.long	194                             @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0xb3c:0xd5 DW_TAG_lexical_block
	.long	.Ldebug_ranges9                 @ DW_AT_ranges
	.byte	21                              @ Abbrev [21] 0xb41:0xf DW_TAG_variable
	.long	.Ldebug_loc64                   @ DW_AT_location
	.long	.Linfo_string170                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	148                             @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xb50:0xf DW_TAG_variable
	.long	.Ldebug_loc65                   @ DW_AT_location
	.long	.Linfo_string114                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	146                             @ DW_AT_decl_line
	.long	194                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xb5f:0xf DW_TAG_variable
	.long	.Ldebug_loc67                   @ DW_AT_location
	.long	.Linfo_string171                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	147                             @ DW_AT_decl_line
	.long	176                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xb6e:0xf DW_TAG_variable
	.long	.Ldebug_loc68                   @ DW_AT_location
	.long	.Linfo_string172                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	147                             @ DW_AT_decl_line
	.long	176                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xb7d:0xf DW_TAG_variable
	.long	.Ldebug_loc69                   @ DW_AT_location
	.long	.Linfo_string140                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	147                             @ DW_AT_decl_line
	.long	176                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xb8c:0xf DW_TAG_variable
	.long	.Ldebug_loc70                   @ DW_AT_location
	.long	.Linfo_string141                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	147                             @ DW_AT_decl_line
	.long	176                             @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0xb9b:0x60 DW_TAG_lexical_block
	.long	.Ldebug_ranges10                @ DW_AT_ranges
	.byte	21                              @ Abbrev [21] 0xba0:0xf DW_TAG_variable
	.long	.Ldebug_loc71                   @ DW_AT_location
	.long	.Linfo_string149                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	150                             @ DW_AT_decl_line
	.long	176                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xbaf:0xf DW_TAG_variable
	.long	.Ldebug_loc72                   @ DW_AT_location
	.long	.Linfo_string150                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	150                             @ DW_AT_decl_line
	.long	176                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xbbe:0xf DW_TAG_variable
	.long	.Ldebug_loc73                   @ DW_AT_location
	.long	.Linfo_string164                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	150                             @ DW_AT_decl_line
	.long	176                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xbcd:0xf DW_TAG_variable
	.long	.Ldebug_loc74                   @ DW_AT_location
	.long	.Linfo_string165                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	150                             @ DW_AT_decl_line
	.long	176                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xbdc:0xf DW_TAG_variable
	.long	.Ldebug_loc75                   @ DW_AT_location
	.long	.Linfo_string173                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	151                             @ DW_AT_decl_line
	.long	176                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xbeb:0xf DW_TAG_variable
	.long	.Ldebug_loc76                   @ DW_AT_location
	.long	.Linfo_string174                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	151                             @ DW_AT_decl_line
	.long	176                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	26                              @ Abbrev [26] 0xbfb:0x15 DW_TAG_lexical_block
	.long	.Ldebug_ranges11                @ DW_AT_ranges
	.byte	21                              @ Abbrev [21] 0xc00:0xf DW_TAG_variable
	.long	.Ldebug_loc77                   @ DW_AT_location
	.long	.Linfo_string175                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	162                             @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	6                               @ Abbrev [6] 0xc12:0x4d DW_TAG_subprogram
	.long	.Linfo_string151                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	30                              @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.byte	1                               @ DW_AT_inline
	.byte	7                               @ Abbrev [7] 0xc1a:0xb DW_TAG_formal_parameter
	.long	.Linfo_string133                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	30                              @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	7                               @ Abbrev [7] 0xc25:0xb DW_TAG_formal_parameter
	.long	.Linfo_string138                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	30                              @ DW_AT_decl_line
	.long	1373                            @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0xc30:0xb DW_TAG_variable
	.long	.Linfo_string152                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	32                              @ DW_AT_decl_line
	.long	1411                            @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0xc3b:0xb DW_TAG_variable
	.long	.Linfo_string153                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	33                              @ DW_AT_decl_line
	.long	3167                            @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0xc46:0xb DW_TAG_variable
	.long	.Linfo_string116                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	34                              @ DW_AT_decl_line
	.long	194                             @ DW_AT_type
	.byte	9                               @ Abbrev [9] 0xc51:0xd DW_TAG_lexical_block
	.byte	8                               @ Abbrev [8] 0xc52:0xb DW_TAG_variable
	.long	.Linfo_string154                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	37                              @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	15                              @ Abbrev [15] 0xc5f:0xc DW_TAG_array_type
	.long	158                             @ DW_AT_type
	.byte	16                              @ Abbrev [16] 0xc64:0x6 DW_TAG_subrange_type
	.long	1349                            @ DW_AT_type
	.byte	4                               @ DW_AT_count
	.byte	0                               @ End Of Children Mark
	.byte	30                              @ Abbrev [30] 0xc6b:0xcb DW_TAG_subprogram
	.long	.Lfunc_begin2                   @ DW_AT_low_pc
	.long	.Lfunc_end2-.Lfunc_begin2       @ DW_AT_high_pc
	.byte	1                               @ DW_AT_frame_base
	.byte	87
                                        @ DW_AT_GNU_all_call_sites
	.long	.Linfo_string157                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	50                              @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.byte	20                              @ Abbrev [20] 0xc7c:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc78                   @ DW_AT_location
	.long	.Linfo_string25                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	50                              @ DW_AT_decl_line
	.long	3868                            @ DW_AT_type
	.byte	20                              @ Abbrev [20] 0xc8b:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc79                   @ DW_AT_location
	.long	.Linfo_string79                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	50                              @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	20                              @ Abbrev [20] 0xc9a:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc80                   @ DW_AT_location
	.long	.Linfo_string137                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	50                              @ DW_AT_decl_line
	.long	3878                            @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xca9:0xf DW_TAG_variable
	.long	.Ldebug_loc83                   @ DW_AT_location
	.long	.Linfo_string176                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	52                              @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xcb8:0xf DW_TAG_variable
	.long	.Ldebug_loc84                   @ DW_AT_location
	.long	.Linfo_string177                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	52                              @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xcc7:0xf DW_TAG_variable
	.long	.Ldebug_loc86                   @ DW_AT_location
	.long	.Linfo_string138                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	52                              @ DW_AT_decl_line
	.long	3167                            @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xcd6:0xf DW_TAG_variable
	.long	.Ldebug_loc87                   @ DW_AT_location
	.long	.Linfo_string116                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	53                              @ DW_AT_decl_line
	.long	194                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xce5:0xf DW_TAG_variable
	.long	.Ldebug_loc88                   @ DW_AT_location
	.long	.Linfo_string170                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	52                              @ DW_AT_decl_line
	.long	158                             @ DW_AT_type
	.byte	22                              @ Abbrev [22] 0xcf4:0x41 DW_TAG_inlined_subroutine
	.long	3090                            @ DW_AT_abstract_origin
	.long	.Ldebug_ranges12                @ DW_AT_ranges
	.byte	3                               @ DW_AT_call_file
	.byte	55                              @ DW_AT_call_line
	.byte	5                               @ DW_AT_call_column
	.byte	31                              @ Abbrev [31] 0xd00:0xf DW_TAG_variable
	.ascii	"\200\200\200\200\200\200\200\360\277\001" @ DW_AT_const_value
	.long	3120                            @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0xd0f:0x9 DW_TAG_variable
	.long	.Ldebug_loc81                   @ DW_AT_location
	.long	3131                            @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0xd18:0x9 DW_TAG_variable
	.long	.Ldebug_loc82                   @ DW_AT_location
	.long	3142                            @ DW_AT_abstract_origin
	.byte	25                              @ Abbrev [25] 0xd21:0x13 DW_TAG_lexical_block
	.long	.Ldebug_ranges13                @ DW_AT_ranges
	.long	3153                            @ DW_AT_abstract_origin
	.byte	24                              @ Abbrev [24] 0xd2a:0x9 DW_TAG_variable
	.long	.Ldebug_loc85                   @ DW_AT_location
	.long	3154                            @ DW_AT_abstract_origin
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	30                              @ Abbrev [30] 0xd36:0x1e6 DW_TAG_subprogram
	.long	.Lfunc_begin3                   @ DW_AT_low_pc
	.long	.Lfunc_end3-.Lfunc_begin3       @ DW_AT_high_pc
	.byte	1                               @ DW_AT_frame_base
	.byte	87
                                        @ DW_AT_GNU_all_call_sites
	.long	.Linfo_string158                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	66                              @ DW_AT_decl_line
                                        @ DW_AT_prototyped
	.byte	20                              @ Abbrev [20] 0xd47:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc89                   @ DW_AT_location
	.long	.Linfo_string25                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	66                              @ DW_AT_decl_line
	.long	3868                            @ DW_AT_type
	.byte	32                              @ Abbrev [32] 0xd56:0xd DW_TAG_formal_parameter
	.byte	1                               @ DW_AT_location
	.byte	81
	.long	.Linfo_string137                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	66                              @ DW_AT_decl_line
	.long	3883                            @ DW_AT_type
	.byte	20                              @ Abbrev [20] 0xd63:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc90                   @ DW_AT_location
	.long	.Linfo_string178                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	66                              @ DW_AT_decl_line
	.long	1543                            @ DW_AT_type
	.byte	20                              @ Abbrev [20] 0xd72:0xf DW_TAG_formal_parameter
	.long	.Ldebug_loc91                   @ DW_AT_location
	.long	.Linfo_string179                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	66                              @ DW_AT_decl_line
	.long	1368                            @ DW_AT_type
	.byte	32                              @ Abbrev [32] 0xd81:0xe DW_TAG_formal_parameter
	.byte	2                               @ DW_AT_location
	.byte	145
	.byte	8
	.long	.Linfo_string134                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	67                              @ DW_AT_decl_line
	.long	1373                            @ DW_AT_type
	.byte	32                              @ Abbrev [32] 0xd8f:0xe DW_TAG_formal_parameter
	.byte	2                               @ DW_AT_location
	.byte	145
	.byte	12
	.long	.Linfo_string135                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	67                              @ DW_AT_decl_line
	.long	1373                            @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xd9d:0xf DW_TAG_variable
	.long	.Ldebug_loc92                   @ DW_AT_location
	.long	.Linfo_string72                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	69                              @ DW_AT_decl_line
	.long	1543                            @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xdac:0xf DW_TAG_variable
	.long	.Ldebug_loc93                   @ DW_AT_location
	.long	.Linfo_string33                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	70                              @ DW_AT_decl_line
	.long	1538                            @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xdbb:0xf DW_TAG_variable
	.long	.Ldebug_loc94                   @ DW_AT_location
	.long	.Linfo_string53                 @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	70                              @ DW_AT_decl_line
	.long	1538                            @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xdca:0xf DW_TAG_variable
	.long	.Ldebug_loc95                   @ DW_AT_location
	.long	.Linfo_string180                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	71                              @ DW_AT_decl_line
	.long	1548                            @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xdd9:0xf DW_TAG_variable
	.long	.Ldebug_loc96                   @ DW_AT_location
	.long	.Linfo_string181                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	71                              @ DW_AT_decl_line
	.long	1548                            @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xde8:0xf DW_TAG_variable
	.long	.Ldebug_loc97                   @ DW_AT_location
	.long	.Linfo_string182                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	71                              @ DW_AT_decl_line
	.long	1548                            @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xdf7:0xf DW_TAG_variable
	.long	.Ldebug_loc98                   @ DW_AT_location
	.long	.Linfo_string183                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	71                              @ DW_AT_decl_line
	.long	1548                            @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xe06:0xf DW_TAG_variable
	.long	.Ldebug_loc99                   @ DW_AT_location
	.long	.Linfo_string184                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	72                              @ DW_AT_decl_line
	.long	194                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xe15:0xf DW_TAG_variable
	.long	.Ldebug_loc100                  @ DW_AT_location
	.long	.Linfo_string185                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	72                              @ DW_AT_decl_line
	.long	194                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xe24:0xf DW_TAG_variable
	.long	.Ldebug_loc101                  @ DW_AT_location
	.long	.Linfo_string186                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	73                              @ DW_AT_decl_line
	.long	176                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xe33:0xf DW_TAG_variable
	.long	.Ldebug_loc102                  @ DW_AT_location
	.long	.Linfo_string187                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	73                              @ DW_AT_decl_line
	.long	176                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xe42:0xf DW_TAG_variable
	.long	.Ldebug_loc103                  @ DW_AT_location
	.long	.Linfo_string188                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	73                              @ DW_AT_decl_line
	.long	176                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xe51:0xf DW_TAG_variable
	.long	.Ldebug_loc104                  @ DW_AT_location
	.long	.Linfo_string189                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	73                              @ DW_AT_decl_line
	.long	176                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xe60:0xf DW_TAG_variable
	.long	.Ldebug_loc105                  @ DW_AT_location
	.long	.Linfo_string114                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	72                              @ DW_AT_decl_line
	.long	194                             @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0xe6f:0xb DW_TAG_variable
	.long	.Linfo_string191                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	70                              @ DW_AT_decl_line
	.long	1538                            @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0xe7a:0xb DW_TAG_variable
	.long	.Linfo_string192                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	70                              @ DW_AT_decl_line
	.long	1538                            @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0xe85:0x96 DW_TAG_lexical_block
	.long	.Ldebug_ranges14                @ DW_AT_ranges
	.byte	21                              @ Abbrev [21] 0xe8a:0xf DW_TAG_variable
	.long	.Ldebug_loc108                  @ DW_AT_location
	.long	.Linfo_string164                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	76                              @ DW_AT_decl_line
	.long	176                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xe99:0xf DW_TAG_variable
	.long	.Ldebug_loc109                  @ DW_AT_location
	.long	.Linfo_string165                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	76                              @ DW_AT_decl_line
	.long	176                             @ DW_AT_type
	.byte	8                               @ Abbrev [8] 0xea8:0xb DW_TAG_variable
	.long	.Linfo_string193                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	75                              @ DW_AT_decl_line
	.long	194                             @ DW_AT_type
	.byte	26                              @ Abbrev [26] 0xeb3:0x24 DW_TAG_lexical_block
	.long	.Ldebug_ranges15                @ DW_AT_ranges
	.byte	21                              @ Abbrev [21] 0xeb8:0xf DW_TAG_variable
	.long	.Ldebug_loc106                  @ DW_AT_location
	.long	.Linfo_string140                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	91                              @ DW_AT_decl_line
	.long	176                             @ DW_AT_type
	.byte	21                              @ Abbrev [21] 0xec7:0xf DW_TAG_variable
	.long	.Ldebug_loc107                  @ DW_AT_location
	.long	.Linfo_string141                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	91                              @ DW_AT_decl_line
	.long	176                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	29                              @ Abbrev [29] 0xed7:0x15 DW_TAG_lexical_block
	.long	.Ltmp463                        @ DW_AT_low_pc
	.long	.Ltmp466-.Ltmp463               @ DW_AT_high_pc
	.byte	8                               @ Abbrev [8] 0xee0:0xb DW_TAG_variable
	.long	.Linfo_string194                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	78                              @ DW_AT_decl_line
	.long	1543                            @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	29                              @ Abbrev [29] 0xeec:0x2e DW_TAG_lexical_block
	.long	.Ltmp468                        @ DW_AT_low_pc
	.long	.Ltmp485-.Ltmp468               @ DW_AT_high_pc
	.byte	21                              @ Abbrev [21] 0xef5:0xf DW_TAG_variable
	.long	.Ldebug_loc110                  @ DW_AT_location
	.long	.Linfo_string190                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	82                              @ DW_AT_decl_line
	.long	194                             @ DW_AT_type
	.byte	29                              @ Abbrev [29] 0xf04:0x15 DW_TAG_lexical_block
	.long	.Ltmp468                        @ DW_AT_low_pc
	.long	.Ltmp485-.Ltmp468               @ DW_AT_high_pc
	.byte	8                               @ Abbrev [8] 0xf0d:0xb DW_TAG_variable
	.long	.Linfo_string195                @ DW_AT_name
	.byte	3                               @ DW_AT_decl_file
	.byte	85                              @ DW_AT_decl_line
	.long	194                             @ DW_AT_type
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	0                               @ End Of Children Mark
	.byte	10                              @ Abbrev [10] 0xf1c:0x5 DW_TAG_pointer_type
	.long	3873                            @ DW_AT_type
	.byte	18                              @ Abbrev [18] 0xf21:0x5 DW_TAG_const_type
	.long	417                             @ DW_AT_type
	.byte	10                              @ Abbrev [10] 0xf26:0x5 DW_TAG_pointer_type
	.long	1857                            @ DW_AT_type
	.byte	10                              @ Abbrev [10] 0xf2b:0x5 DW_TAG_pointer_type
	.long	3888                            @ DW_AT_type
	.byte	18                              @ Abbrev [18] 0xf30:0x5 DW_TAG_const_type
	.long	1857                            @ DW_AT_type
	.byte	0                               @ End Of Children Mark
.Ldebug_info_end0:
	.section	.debug_ranges,"",%progbits
.Ldebug_ranges0:
	.long	.Ltmp8
	.long	.Ltmp9
	.long	.Ltmp10
	.long	.Ltmp103
	.long	0
	.long	0
.Ldebug_ranges1:
	.long	.Ltmp45
	.long	.Ltmp47
	.long	.Ltmp48
	.long	.Ltmp51
	.long	.Ltmp52
	.long	.Ltmp53
	.long	.Ltmp54
	.long	.Ltmp55
	.long	.Ltmp56
	.long	.Ltmp103
	.long	0
	.long	0
.Ldebug_ranges2:
	.long	.Ltmp62
	.long	.Ltmp63
	.long	.Ltmp64
	.long	.Ltmp67
	.long	.Ltmp69
	.long	.Ltmp70
	.long	.Ltmp71
	.long	.Ltmp72
	.long	.Ltmp73
	.long	.Ltmp76
	.long	.Ltmp77
	.long	.Ltmp78
	.long	.Ltmp79
	.long	.Ltmp83
	.long	.Ltmp86
	.long	.Ltmp92
	.long	.Ltmp93
	.long	.Ltmp97
	.long	.Ltmp98
	.long	.Ltmp99
	.long	.Ltmp100
	.long	.Ltmp101
	.long	0
	.long	0
.Ldebug_ranges3:
	.long	.Ltmp107
	.long	.Ltmp109
	.long	.Ltmp154
	.long	.Ltmp257
	.long	0
	.long	0
.Ldebug_ranges4:
	.long	.Ltmp107
	.long	.Ltmp109
	.long	.Ltmp154
	.long	.Ltmp246
	.long	0
	.long	0
.Ldebug_ranges5:
	.long	.Ltmp202
	.long	.Ltmp209
	.long	.Ltmp210
	.long	.Ltmp212
	.long	.Ltmp213
	.long	.Ltmp219
	.long	.Ltmp223
	.long	.Ltmp224
	.long	.Ltmp225
	.long	.Ltmp230
	.long	.Ltmp231
	.long	.Ltmp234
	.long	.Ltmp235
	.long	.Ltmp238
	.long	.Ltmp239
	.long	.Ltmp244
	.long	0
	.long	0
.Ldebug_ranges6:
	.long	.Ltmp248
	.long	.Ltmp254
	.long	.Ltmp255
	.long	.Ltmp256
	.long	0
	.long	0
.Ldebug_ranges7:
	.long	.Ltmp110
	.long	.Ltmp153
	.long	.Ltmp260
	.long	.Ltmp327
	.long	0
	.long	0
.Ldebug_ranges8:
	.long	.Ltmp263
	.long	.Ltmp265
	.long	.Ltmp266
	.long	.Ltmp291
	.long	.Ltmp294
	.long	.Ltmp295
	.long	.Ltmp296
	.long	.Ltmp303
	.long	.Ltmp304
	.long	.Ltmp308
	.long	.Ltmp309
	.long	.Ltmp315
	.long	.Ltmp316
	.long	.Ltmp327
	.long	0
	.long	0
.Ldebug_ranges9:
	.long	.Ltmp335
	.long	.Ltmp336
	.long	.Ltmp339
	.long	.Ltmp341
	.long	.Ltmp343
	.long	.Ltmp344
	.long	.Ltmp346
	.long	.Ltmp381
	.long	0
	.long	0
.Ldebug_ranges10:
	.long	.Ltmp349
	.long	.Ltmp356
	.long	.Ltmp357
	.long	.Ltmp362
	.long	.Ltmp363
	.long	.Ltmp367
	.long	0
	.long	0
.Ldebug_ranges11:
	.long	.Ltmp373
	.long	.Ltmp374
	.long	.Ltmp375
	.long	.Ltmp381
	.long	0
	.long	0
.Ldebug_ranges12:
	.long	.Ltmp391
	.long	.Ltmp402
	.long	.Ltmp403
	.long	.Ltmp409
	.long	.Ltmp410
	.long	.Ltmp420
	.long	0
	.long	0
.Ldebug_ranges13:
	.long	.Ltmp392
	.long	.Ltmp402
	.long	.Ltmp403
	.long	.Ltmp409
	.long	.Ltmp410
	.long	.Ltmp420
	.long	0
	.long	0
.Ldebug_ranges14:
	.long	.Ltmp453
	.long	.Ltmp456
	.long	.Ltmp461
	.long	.Ltmp496
	.long	0
	.long	0
.Ldebug_ranges15:
	.long	.Ltmp453
	.long	.Ltmp456
	.long	.Ltmp489
	.long	.Ltmp496
	.long	0
	.long	0
.Ldebug_ranges16:
	.long	.Lfunc_begin0
	.long	.Lfunc_end0
	.long	.Lfunc_begin1
	.long	.Lfunc_end1
	.long	.Lfunc_begin2
	.long	.Lfunc_end2
	.long	.Lfunc_begin3
	.long	.Lfunc_end3
	.long	0
	.long	0
	.section	.debug_str,"MS",%progbits,1
.Linfo_string0:
	.asciz	"clang version 22.1.8"          @ string offset=0
.Linfo_string1:
	.asciz	"D:\\1\\work\\dev\\fibroscan\\cwmwfe\\rf_modulus\\c\\core/te_rf.c" @ string offset=21
.Linfo_string2:
	.asciz	"D:/1/work/dev/fibroscan/cwmwfe/rf_modulus/c/stm32" @ string offset=78
.Linfo_string3:
	.asciz	"unsigned int"                  @ string offset=128
.Linfo_string4:
	.asciz	"TE_P_IQ"                       @ string offset=141
.Linfo_string5:
	.asciz	"TE_P_ALIGN"                    @ string offset=149
.Linfo_string6:
	.asciz	"TE_P_DISP"                     @ string offset=160
.Linfo_string7:
	.asciz	"TE_P_MAPS"                     @ string offset=170
.Linfo_string8:
	.asciz	"TE_P_BANK"                     @ string offset=180
.Linfo_string9:
	.asciz	"TE_P_NOISE"                    @ string offset=190
.Linfo_string10:
	.asciz	"TE_P_GRAM"                     @ string offset=201
.Linfo_string11:
	.asciz	"TE_P_CUE"                      @ string offset=211
.Linfo_string12:
	.asciz	"TE_P_NCI"                      @ string offset=220
.Linfo_string13:
	.asciz	"TE_P_JK"                       @ string offset=229
.Linfo_string14:
	.asciz	"TE_P_XCORR"                    @ string offset=237
.Linfo_string15:
	.asciz	"TE_P_N"                        @ string offset=248
.Linfo_string16:
	.asciz	"TE_DISP_REF"                   @ string offset=255
.Linfo_string17:
	.asciz	"TE_DISP_INCREMENTAL"           @ string offset=267
.Linfo_string18:
	.asciz	"uint32_t"                      @ string offset=287
.Linfo_string19:
	.asciz	"double"                        @ string offset=296
.Linfo_string20:
	.asciz	"size_t"                        @ string offset=303
.Linfo_string21:
	.asciz	"float"                         @ string offset=310
.Linfo_string22:
	.asciz	"te_real"                       @ string offset=316
.Linfo_string23:
	.asciz	"int"                           @ string offset=324
.Linfo_string24:
	.asciz	"iq_line"                       @ string offset=328
.Linfo_string25:
	.asciz	"c"                             @ string offset=336
.Linfo_string26:
	.asciz	"cfg"                           @ string offset=338
.Linfo_string27:
	.asciz	"fs_mhz"                        @ string offset=342
.Linfo_string28:
	.asciz	"f0_mhz"                        @ string offset=349
.Linfo_string29:
	.asciz	"c_us"                          @ string offset=356
.Linfo_string30:
	.asciz	"prf_khz"                       @ string offset=361
.Linfo_string31:
	.asciz	"z0_mm"                         @ string offset=369
.Linfo_string32:
	.asciz	"n_pre"                         @ string offset=375
.Linfo_string33:
	.asciz	"dec"                           @ string offset=381
.Linfo_string34:
	.asciz	"lpf_taps"                      @ string offset=385
.Linfo_string35:
	.asciz	"lpf_cut_mhz"                   @ string offset=394
.Linfo_string36:
	.asciz	"loupas_half_mm"                @ string offset=406
.Linfo_string37:
	.asciz	"strain_half_mm"                @ string offset=421
.Linfo_string38:
	.asciz	"z_out"                         @ string offset=436
.Linfo_string39:
	.asciz	"__ARRAY_SIZE_TYPE__"           @ string offset=442
.Linfo_string40:
	.asciz	"roi_z"                         @ string offset=462
.Linfo_string41:
	.asciz	"roi_t_max"                     @ string offset=468
.Linfo_string42:
	.asciz	"bank"                          @ string offset=478
.Linfo_string43:
	.asciz	"disp"                          @ string offset=483
.Linfo_string44:
	.asciz	"lam"                           @ string offset=488
.Linfo_string45:
	.asciz	"q"                             @ string offset=492
.Linfo_string46:
	.asciz	"rho"                           @ string offset=494
.Linfo_string47:
	.asciz	"jk_groups"                     @ string offset=498
.Linfo_string48:
	.asciz	"n_cand"                        @ string offset=508
.Linfo_string49:
	.asciz	"n_fine"                        @ string offset=515
.Linfo_string50:
	.asciz	"margin_mm"                     @ string offset=522
.Linfo_string51:
	.asciz	"want_noise_ci"                 @ string offset=532
.Linfo_string52:
	.asciz	"te_cfg_t"                      @ string offset=546
.Linfo_string53:
	.asciz	"ns"                            @ string offset=555
.Linfo_string54:
	.asciz	"nl"                            @ string offset=558
.Linfo_string55:
	.asciz	"nd"                            @ string offset=561
.Linfo_string56:
	.asciz	"nz"                            @ string offset=564
.Linfo_string57:
	.asciz	"nb"                            @ string offset=567
.Linfo_string58:
	.asciz	"n_in"                          @ string offset=570
.Linfo_string59:
	.asciz	"state"                         @ string offset=575
.Linfo_string60:
	.asciz	"dz_rf"                         @ string offset=581
.Linfo_string61:
	.asciz	"fbar"                          @ string offset=587
.Linfo_string62:
	.asciz	"half_wl"                       @ string offset=592
.Linfo_string63:
	.asciz	"k_ph"                          @ string offset=600
.Linfo_string64:
	.asciz	"fdec"                          @ string offset=605
.Linfo_string65:
	.asciz	"k_lo"                          @ string offset=610
.Linfo_string66:
	.asciz	"k_hi"                          @ string offset=615
.Linfo_string67:
	.asciz	"hw_l"                          @ string offset=620
.Linfo_string68:
	.asciz	"hw_s"                          @ string offset=625
.Linfo_string69:
	.asciz	"rff"                           @ string offset=630
.Linfo_string70:
	.asciz	"mix"                           @ string offset=634
.Linfo_string71:
	.asciz	"hc"                            @ string offset=638
.Linfo_string72:
	.asciz	"Y"                             @ string offset=641
.Linfo_string73:
	.asciz	"A0"                            @ string offset=643
.Linfo_string74:
	.asciz	"Aprev"                         @ string offset=646
.Linfo_string75:
	.asciz	"Cb"                            @ string offset=652
.Linfo_string76:
	.asciz	"Ct"                            @ string offset=655
.Linfo_string77:
	.asciz	"ph"                            @ string offset=658
.Linfo_string78:
	.asciz	"e"                             @ string offset=661
.Linfo_string79:
	.asciz	"P"                             @ string offset=663
.Linfo_string80:
	.asciz	"z"                             @ string offset=665
.Linfo_string81:
	.asciz	"t"                             @ string offset=667
.Linfo_string82:
	.asciz	"fcacc"                         @ string offset=669
.Linfo_string83:
	.asciz	"unw_prev"                      @ string offset=675
.Linfo_string84:
	.asciz	"unw_cum"                       @ string offset=684
.Linfo_string85:
	.asciz	"fc"                            @ string offset=692
.Linfo_string86:
	.asciz	"scr"                           @ string offset=695
.Linfo_string87:
	.asciz	"ki"                            @ string offset=699
.Linfo_string88:
	.asciz	"est"                           @ string offset=702
.Linfo_string89:
	.asciz	"unsigned char"                 @ string offset=706
.Linfo_string90:
	.asciz	"est_cap"                       @ string offset=720
.Linfo_string91:
	.asciz	"A"                             @ string offset=728
.Linfo_string92:
	.asciz	"B"                             @ string offset=730
.Linfo_string93:
	.asciz	"M"                             @ string offset=732
.Linfo_string94:
	.asciz	"kz"                            @ string offset=734
.Linfo_string95:
	.asciz	"kt"                            @ string offset=737
.Linfo_string96:
	.asciz	"noise_s"                       @ string offset=740
.Linfo_string97:
	.asciz	"noise_rz"                      @ string offset=748
.Linfo_string98:
	.asciz	"noise_rt"                      @ string offset=757
.Linfo_string99:
	.asciz	"prof"                          @ string offset=766
.Linfo_string100:
	.asciz	"ticks"                         @ string offset=771
.Linfo_string101:
	.asciz	"unsigned long long"            @ string offset=777
.Linfo_string102:
	.asciz	"uint64_t"                      @ string offset=796
.Linfo_string103:
	.asciz	"q_evals"                       @ string offset=805
.Linfo_string104:
	.asciz	"q_entries"                     @ string offset=813
.Linfo_string105:
	.asciz	"q_fma"                         @ string offset=823
.Linfo_string106:
	.asciz	"te_prof_t"                     @ string offset=829
.Linfo_string107:
	.asciz	"te_ctx_t"                      @ string offset=839
.Linfo_string108:
	.asciz	"line"                          @ string offset=848
.Linfo_string109:
	.asciz	"short"                         @ string offset=853
.Linfo_string110:
	.asciz	"int16_t"                       @ string offset=859
.Linfo_string111:
	.asciz	"r"                             @ string offset=867
.Linfo_string112:
	.asciz	"mx"                            @ string offset=869
.Linfo_string113:
	.asciz	"half"                          @ string offset=872
.Linfo_string114:
	.asciz	"k"                             @ string offset=877
.Linfo_string115:
	.asciz	"nt"                            @ string offset=879
.Linfo_string116:
	.asciz	"j"                             @ string offset=882
.Linfo_string117:
	.asciz	"jlo"                           @ string offset=884
.Linfo_string118:
	.asciz	"jhi"                           @ string offset=888
.Linfo_string119:
	.asciz	"mr"                            @ string offset=892
.Linfo_string120:
	.asciz	"mi"                            @ string offset=895
.Linfo_string121:
	.asciz	"sr"                            @ string offset=898
.Linfo_string122:
	.asciz	"si"                            @ string offset=901
.Linfo_string123:
	.asciz	"v"                             @ string offset=904
.Linfo_string124:
	.asciz	"align_line"                    @ string offset=906
.Linfo_string125:
	.asciz	"n"                             @ string offset=917
.Linfo_string126:
	.asciz	"g"                             @ string offset=919
.Linfo_string127:
	.asciz	"pp"                            @ string offset=921
.Linfo_string128:
	.asciz	"Pbest"                         @ string offset=924
.Linfo_string129:
	.asciz	"best"                          @ string offset=930
.Linfo_string130:
	.asciz	"rbr"                           @ string offset=935
.Linfo_string131:
	.asciz	"rbi"                           @ string offset=939
.Linfo_string132:
	.asciz	"have"                          @ string offset=943
.Linfo_string133:
	.asciz	"f"                             @ string offset=948
.Linfo_string134:
	.asciz	"Sr"                            @ string offset=950
.Linfo_string135:
	.asciz	"Si"                            @ string offset=953
.Linfo_string136:
	.asciz	"Pt"                            @ string offset=956
.Linfo_string137:
	.asciz	"sh"                            @ string offset=959
.Linfo_string138:
	.asciz	"w"                             @ string offset=962
.Linfo_string139:
	.asciz	"s0"                            @ string offset=964
.Linfo_string140:
	.asciz	"rr"                            @ string offset=967
.Linfo_string141:
	.asciz	"ri"                            @ string offset=970
.Linfo_string142:
	.asciz	"shift_t"                       @ string offset=973
.Linfo_string143:
	.asciz	"Rr"                            @ string offset=981
.Linfo_string144:
	.asciz	"Ri"                            @ string offset=984
.Linfo_string145:
	.asciz	"tmp"                           @ string offset=987
.Linfo_string146:
	.asciz	"cr"                            @ string offset=991
.Linfo_string147:
	.asciz	"ci"                            @ string offset=994
.Linfo_string148:
	.asciz	"X"                             @ string offset=997
.Linfo_string149:
	.asciz	"xi"                            @ string offset=999
.Linfo_string150:
	.asciz	"xr"                            @ string offset=1002
.Linfo_string151:
	.asciz	"keys_w"                        @ string offset=1005
.Linfo_string152:
	.asciz	"a"                             @ string offset=1012
.Linfo_string153:
	.asciz	"xs"                            @ string offset=1014
.Linfo_string154:
	.asciz	"x"                             @ string offset=1017
.Linfo_string155:
	.asciz	"te_rf_line"                    @ string offset=1019
.Linfo_string156:
	.asciz	"disp_line"                     @ string offset=1030
.Linfo_string157:
	.asciz	"shift_prep"                    @ string offset=1040
.Linfo_string158:
	.asciz	"shift_eval"                    @ string offset=1051
.Linfo_string159:
	.asciz	"t0"                            @ string offset=1062
.Linfo_string160:
	.asciz	"t1"                            @ string offset=1065
.Linfo_string161:
	.asciz	"qr"                            @ string offset=1068
.Linfo_string162:
	.asciz	"qi"                            @ string offset=1071
.Linfo_string163:
	.asciz	"t2"                            @ string offset=1074
.Linfo_string164:
	.asciz	"yi"                            @ string offset=1077
.Linfo_string165:
	.asciz	"yr"                            @ string offset=1080
.Linfo_string166:
	.asciz	"Xprev"                         @ string offset=1083
.Linfo_string167:
	.asciz	"hw"                            @ string offset=1089
.Linfo_string168:
	.asciz	"R"                             @ string offset=1092
.Linfo_string169:
	.asciz	"i"                             @ string offset=1094
.Linfo_string170:
	.asciz	"ang"                           @ string offset=1096
.Linfo_string171:
	.asciz	"fr"                            @ string offset=1100
.Linfo_string172:
	.asciz	"fi"                            @ string offset=1103
.Linfo_string173:
	.asciz	"ar"                            @ string offset=1106
.Linfo_string174:
	.asciz	"ai"                            @ string offset=1109
.Linfo_string175:
	.asciz	"up"                            @ string offset=1112
.Linfo_string176:
	.asciz	"s"                             @ string offset=1115
.Linfo_string177:
	.asciz	"fl"                            @ string offset=1117
.Linfo_string178:
	.asciz	"ref"                           @ string offset=1120
.Linfo_string179:
	.asciz	"out"                           @ string offset=1124
.Linfo_string180:
	.asciz	"w0"                            @ string offset=1128
.Linfo_string181:
	.asciz	"w1"                            @ string offset=1131
.Linfo_string182:
	.asciz	"w2"                            @ string offset=1134
.Linfo_string183:
	.asciz	"w3"                            @ string offset=1137
.Linfo_string184:
	.asciz	"k0"                            @ string offset=1140
.Linfo_string185:
	.asciz	"k1"                            @ string offset=1143
.Linfo_string186:
	.asciz	"ar0"                           @ string offset=1146
.Linfo_string187:
	.asciz	"ai0"                           @ string offset=1150
.Linfo_string188:
	.asciz	"ar1"                           @ string offset=1154
.Linfo_string189:
	.asciz	"ai1"                           @ string offset=1158
.Linfo_string190:
	.asciz	"o"                             @ string offset=1162
.Linfo_string191:
	.asciz	"klo"                           @ string offset=1164
.Linfo_string192:
	.asciz	"khi"                           @ string offset=1168
.Linfo_string193:
	.asciz	"b"                             @ string offset=1172
.Linfo_string194:
	.asciz	"p"                             @ string offset=1174
.Linfo_string195:
	.asciz	"ii"                            @ string offset=1176
	.ident	"clang version 22.1.8"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
	.section	.debug_line,"",%progbits
.Lline_table_start0:
