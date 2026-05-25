	.file	"main.cpp"
	.text
	.section	.text.unlikely,"x"
	.def	_ZL21aligned_malloc_doubley.part.0;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZL21aligned_malloc_doubley.part.0
_ZL21aligned_malloc_doubley.part.0:
.LFB13211:
	subq	$40, %rsp
	.seh_stackalloc	40
	.seh_endprologue
	movl	$8, %ecx
	call	__cxa_allocate_exception
	leaq	_ZNSt9bad_allocD1Ev(%rip), %r8
	leaq	_ZTISt9bad_alloc(%rip), %rdx
	movq	%rax, %rcx
	movq	.refptr._ZTVSt9bad_alloc(%rip), %rax
	addq	$16, %rax
	movq	%rax, (%rcx)
	call	__cxa_throw
	nop
	.seh_endproc
	.text
	.p2align 4
	.def	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExdSt4lessIvEEvT_T0_SA_T1_T2_.isra.0;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExdSt4lessIvEEvT_T0_SA_T1_T2_.isra.0
_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExdSt4lessIvEEvT_T0_SA_T1_T2_.isra.0:
.LFB13220:
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	.seh_endprologue
	leaq	-1(%r8), %rbx
	movq	%rdx, %r9
	movq	%r8, %rsi
	shrq	$63, %rbx
	leaq	-1(%rbx,%r8), %rbx
	sarq	%rbx
	cmpq	%rbx, %rdx
	jge	.L3
	movq	%rdx, %r10
	jmp	.L6
	.p2align 4
	.p2align 3
.L15:
	movq	%rdx, %r10
.L6:
	leaq	1(%r10), %rax
	leaq	(%rax,%rax), %rdx
	salq	$4, %rax
	leaq	-8(%rcx,%rdx,8), %r11
	addq	%rcx, %rax
	leaq	-1(%rdx), %r8
	vmovsd	(%rax), %xmm0
	vmovsd	(%r11), %xmm1
	vcomisd	%xmm0, %xmm1
	vmaxsd	%xmm0, %xmm1, %xmm0
	cmova	%r8, %rdx
	cmova	%r11, %rax
	vmovsd	%xmm0, (%rcx,%r10,8)
	cmpq	%rdx, %rbx
	jg	.L15
	testb	$1, %sil
	je	.L7
.L22:
	leaq	-1(%rdx), %r8
	shrq	$63, %r8
	leaq	-1(%rdx,%r8), %r8
	sarq	%r8
.L8:
	cmpq	%r9, %rdx
	jg	.L12
	jmp	.L10
	.p2align 6
	.p2align 4
	.p2align 3
.L25:
	vmovsd	%xmm0, (%rax)
	leaq	-1(%r8), %rax
	movq	%r8, %rdx
	shrq	$63, %rax
	leaq	-1(%rax,%r8), %rax
	cmpq	%r8, %r9
	jge	.L24
	sarq	%rax
	movq	%rax, %r8
.L12:
	leaq	(%rcx,%r8,8), %r10
	leaq	(%rcx,%rdx,8), %rax
	vmovsd	(%r10), %xmm0
	vcomisd	%xmm0, %xmm3
	ja	.L25
.L10:
	vmovsd	%xmm3, (%rax)
	popq	%rbx
	popq	%rsi
	ret
	.p2align 4
	.p2align 3
.L7:
	subq	$2, %rsi
	sarq	%rsi
	cmpq	%rdx, %rsi
	jne	.L22
.L9:
	leaq	1(%rdx,%rdx), %r10
	leaq	(%rcx,%r10,8), %r8
	vmovsd	(%r8), %xmm0
	vmovsd	%xmm0, (%rax)
	movq	%r8, %rax
	movq	%rdx, %r8
	movq	%r10, %rdx
	jmp	.L8
	.p2align 4
	.p2align 3
.L24:
	movq	%r10, %rax
	vmovsd	%xmm3, (%rax)
	popq	%rbx
	popq	%rsi
	ret
	.p2align 4
	.p2align 3
.L3:
	leaq	(%rcx,%rdx,8), %rax
	testb	$1, %r8b
	jne	.L10
	subq	$2, %rsi
	sarq	%rsi
	cmpq	%rsi, %r9
	jne	.L10
	movq	%r9, %rdx
	jmp	.L9
	.seh_endproc
	.p2align 4
	.def	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEESt4lessIvEEvT_S9_T0_.isra.0;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEESt4lessIvEEvT_S9_T0_.isra.0
_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEESt4lessIvEEvT_S9_T0_.isra.0:
.LFB13221:
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$48, %rsp
	.seh_stackalloc	48
	vmovups	%xmm6, 32(%rsp)
	.seh_savexmm	%xmm6, 32
	.seh_endprologue
	movq	%rcx, %rdi
	movq	%rdx, %r12
	cmpq	%rdx, %rcx
	je	.L45
	leaq	8(%rcx), %rbx
	cmpq	%rbx, %rdx
	je	.L45
	movl	$8, %esi
	movl	$8, %ebp
	jmp	.L36
	.p2align 4
	.p2align 3
.L46:
	movq	%rbp, %rcx
	subq	%rsi, %rcx
	addq	%rbx, %rcx
	cmpq	$8, %rsi
	jle	.L30
	movq	%rsi, %r8
	movq	%rdi, %rdx
	call	memmove
.L31:
	addq	$8, %rbx
	vmovsd	%xmm6, (%rdi)
	addq	$8, %rsi
	cmpq	%rbx, %r12
	je	.L45
.L36:
	vmovsd	(%rbx), %xmm6
	vmovsd	(%rdi), %xmm0
	vcomisd	%xmm6, %xmm0
	ja	.L46
	vmovsd	-8(%rbx), %xmm0
	leaq	-8(%rbx), %rax
	vcomisd	%xmm6, %xmm0
	jbe	.L44
	.p2align 5
	.p2align 4
	.p2align 3
.L35:
	vmovsd	%xmm0, 8(%rax)
	movq	%rax, %rdx
	vmovsd	-8(%rax), %xmm0
	subq	$8, %rax
	vcomisd	%xmm6, %xmm0
	ja	.L35
	vmovsd	%xmm6, (%rdx)
.L47:
	addq	$8, %rbx
	addq	$8, %rsi
	cmpq	%rbx, %r12
	jne	.L36
.L45:
	vmovups	32(%rsp), %xmm6
	addq	$48, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	ret
	.p2align 4
	.p2align 3
.L30:
	jne	.L31
	vmovsd	%xmm0, (%rcx)
	jmp	.L31
	.p2align 4
	.p2align 3
.L44:
	movq	%rbx, %rdx
	vmovsd	%xmm6, (%rdx)
	jmp	.L47
	.seh_endproc
	.p2align 4
	.def	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExSt4lessIvEEvT_S9_T0_T1_.isra.0;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExSt4lessIvEEvT_S9_T0_T1_.isra.0
_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExSt4lessIvEEvT_S9_T0_T1_.isra.0:
.LFB13223:
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$56, %rsp
	.seh_stackalloc	56
	.seh_endprologue
	movq	%rdx, %rax
	movq	%rcx, %rbx
	movq	%r8, %rdi
	movq	%rdx, %rsi
	subq	%rcx, %rax
	cmpq	$128, %rax
	jle	.L98
	movq	%rax, %rbp
	sarq	$3, %rbp
	sarq	$4, %rax
	testq	%rdi, %rdi
	je	.L101
.L50:
	vmovupd	(%rbx), %xmm0
	leaq	(%rbx,%rax,8), %rax
	decq	%rdi
	vmovsd	-8(%rsi), %xmm3
	vmovsd	(%rax), %xmm2
	leaq	8(%rbx), %r9
	vunpckhpd	%xmm0, %xmm0, %xmm1
	vpermilpd	$1, %xmm0, %xmm4
	vcomisd	%xmm1, %xmm2
	jbe	.L91
	vcomisd	%xmm2, %xmm3
	ja	.L95
	vcomisd	%xmm1, %xmm3
	ja	.L100
.L99:
	vmovupd	%xmm4, (%rbx)
.L59:
	vcomisd	%xmm0, %xmm1
	movq	%rsi, %rdx
	leaq	8(%r9), %rax
	jbe	.L96
	.p2align 5
	.p2align 4
	.p2align 3
.L69:
	movq	%rax, %rcx
	vmovsd	(%rax), %xmm0
	addq	$8, %rax
	vcomisd	%xmm0, %xmm1
	ja	.L69
.L67:
	vmovsd	-8(%rdx), %xmm2
	leaq	-16(%rdx), %rax
	vcomisd	%xmm1, %xmm2
	jbe	.L97
	.p2align 5
	.p2align 4
	.p2align 3
.L72:
	movq	%rax, %rdx
	vmovsd	(%rax), %xmm2
	subq	$8, %rax
	vcomisd	%xmm1, %xmm2
	ja	.L72
	cmpq	%rdx, %rcx
	jnb	.L102
.L74:
	vmovsd	%xmm2, (%rcx)
	leaq	8(%rcx), %r9
	vmovsd	%xmm0, (%rdx)
	vmovsd	(%rbx), %xmm1
	vmovsd	8(%rcx), %xmm0
	leaq	8(%r9), %rax
	vcomisd	%xmm0, %xmm1
	ja	.L69
.L96:
	movq	%r9, %rcx
	jmp	.L67
.L91:
	vcomisd	%xmm1, %xmm3
	ja	.L99
	vcomisd	%xmm2, %xmm3
	jbe	.L95
.L100:
	vmovsd	%xmm3, (%rbx)
	vmovsd	%xmm0, -8(%rsi)
	vmovsd	8(%rbx), %xmm0
	vmovsd	(%rbx), %xmm1
	jmp	.L59
	.p2align 4
	.p2align 3
.L97:
	subq	$8, %rdx
	cmpq	%rdx, %rcx
	jb	.L74
	.p2align 4
	.p2align 3
.L102:
	movq	%rdi, %r8
	movq	%rsi, %rdx
	movq	%rcx, 40(%rsp)
	call	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExSt4lessIvEEvT_S9_T0_T1_.isra.0
	movq	40(%rsp), %rax
	subq	%rbx, %rax
	cmpq	$128, %rax
	jle	.L98
	movq	%rax, %rbp
	movq	40(%rsp), %rsi
	sarq	$3, %rbp
	sarq	$4, %rax
	testq	%rdi, %rdi
	jne	.L50
.L101:
	leaq	-1(%rax), %rdi
	jmp	.L52
.L103:
	decq	%rdi
.L52:
	vmovsd	(%rbx,%rdi,8), %xmm3
	movq	%rbp, %r8
	movq	%rdi, %rdx
	movq	%rbx, %rcx
	call	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExdSt4lessIvEEvT_T0_SA_T1_T2_.isra.0
	testq	%rdi, %rdi
	jne	.L103
	movq	%rsi, %rax
	subq	%rbx, %rax
	cmpq	$8, %rax
	jle	.L98
	leaq	-8(%rsi), %rdi
	leaq	-8(%rax), %rsi
.L54:
	vmovsd	(%rbx), %xmm0
	vmovsd	(%rdi), %xmm3
	movq	%rsi, %r8
	movq	%rsi, %rbp
	sarq	$3, %r8
	xorl	%edx, %edx
	movq	%rbx, %rcx
	subq	$8, %rdi
	subq	$8, %rsi
	vmovsd	%xmm0, 8(%rdi)
	call	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExdSt4lessIvEEvT_T0_SA_T1_T2_.isra.0
	cmpq	$8, %rbp
	jg	.L54
.L98:
	addq	$56, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	ret
.L95:
	vmovsd	%xmm2, (%rbx)
	vmovsd	%xmm0, (%rax)
	vmovsd	8(%rbx), %xmm0
	vmovsd	(%rbx), %xmm1
	jmp	.L59
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC0:
	.ascii "cannot create std::vector larger than max_size()\0"
	.text
	.align 2
	.p2align 4
	.def	_ZNSt6vectorIiSaIiEEC1ESt16initializer_listIiERKS0_.isra.0;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZNSt6vectorIiSaIiEEC1ESt16initializer_listIiERKS0_.isra.0
_ZNSt6vectorIiSaIiEEC1ESt16initializer_listIiERKS0_.isra.0:
.LFB13228:
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$48, %rsp
	.seh_stackalloc	48
	.seh_endprologue
	movq	8(%rdx), %r8
	movq	(%rdx), %rdi
	movq	$0, (%rcx)
	movq	%rcx, %rbx
	movq	$0, 8(%rcx)
	movq	$0, 16(%rcx)
	movq	%r8, %rax
	shrq	$61, %rax
	jne	.L117
	testq	%r8, %r8
	je	.L106
	salq	$2, %r8
	movq	%r8, %rcx
	movq	%r8, 40(%rsp)
.LEHB0:
	call	_Znwy
.LEHE0:
	movq	40(%rsp), %r8
	movq	%rdi, %rdx
	vpbroadcastq	%rax, %xmm0
	movq	%rax, %rcx
	vmovdqu	%xmm0, (%rbx)
	leaq	(%rax,%r8), %rsi
	movq	%rsi, 16(%rbx)
	call	memcpy
.L109:
	movq	%rsi, 8(%rbx)
	addq	$48, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	ret
.L106:
	xorl	%eax, %eax
	xorl	%esi, %esi
	movq	%rax, (%rcx)
	movq	%rax, 16(%rcx)
	jmp	.L109
.L117:
	leaq	.LC0(%rip), %rcx
.LEHB1:
	call	_ZSt20__throw_length_errorPKc
.LEHE1:
.L110:
	movq	(%rbx), %rcx
	movq	%rax, %rsi
	testq	%rcx, %rcx
	je	.L115
	movq	16(%rbx), %rdx
	subq	%rcx, %rdx
	vzeroupper
	call	_ZdlPvy
.L108:
	movq	%rsi, %rcx
.LEHB2:
	call	_Unwind_Resume
.LEHE2:
.L115:
	vzeroupper
	jmp	.L108
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA13228:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE13228-.LLSDACSB13228
.LLSDACSB13228:
	.uleb128 .LEHB0-.LFB13228
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB13228
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L110-.LFB13228
	.uleb128 0
	.uleb128 .LEHB2-.LFB13228
	.uleb128 .LEHE2-.LEHB2
	.uleb128 0
	.uleb128 0
.LLSDACSE13228:
	.text
	.seh_endproc
	.section .rdata,"dr"
.LC1:
	.ascii "pthread_create failed\0"
	.text
	.p2align 4
	.def	_ZL13gauss_pthreadR6Matrixib;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZL13gauss_pthreadR6Matrixib
_ZL13gauss_pthreadR6Matrixib:
.LFB11936:
	pushq	%r15
	.seh_pushreg	%r15
	pushq	%r14
	.seh_pushreg	%r14
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$136, %rsp
	.seh_stackalloc	136
	vmovups	%xmm6, 112(%rsp)
	.seh_savexmm	%xmm6, 112
	.seh_endprologue
	movl	$1, %edi
	testl	%edx, %edx
	movq	%rcx, %rbp
	movl	%edx, %ebx
	cmovg	%edx, %edi
	leaq	80(%rsp), %rcx
	xorl	%edx, %edx
	movl	%r8d, %esi
	movl	%edi, 96(%rsp)
	movq	$0, 100(%rsp)
.LEHB3:
	call	pthread_mutex_init
	leaq	88(%rsp), %rcx
	xorl	%edx, %edx
	movl	%edi, %r13d
	call	pthread_cond_init
.LEHE3:
	leaq	80(%rsp), %rax
	movq	%rbp, 48(%rsp)
	movl	%edi, 56(%rsp)
	movq	%rax, 64(%rsp)
	leaq	0(,%r13,8), %rax
	movb	%sil, 60(%rsp)
	movq	%rax, %rcx
	movq	%rax, 32(%rsp)
.LEHB4:
	call	_Znwy
.LEHE4:
	movq	$0, (%rax)
	movq	%rax, %r12
	cmpl	$1, %ebx
	jle	.L119
	leaq	8(%rax), %rcx
	movq	32(%rsp), %rax
	xorl	%edx, %edx
	salq	$4, %r13
	leaq	-8(%rax), %r8
	call	memset
	movq	%r13, %rcx
	movq	%r13, 40(%rsp)
.LEHB5:
	call	_Znwy
.LEHE5:
	vpxor	%xmm0, %xmm0, %xmm0
	movq	%rax, %rbp
	leaq	(%rax,%r13), %rdx
	leaq	16(%rax), %rax
	vmovdqu	%xmm0, -16(%rax)
	.p2align 5
	.p2align 4
	.p2align 3
.L122:
	vmovdqu	0(%rbp), %xmm0
	addq	$16, %rax
	vmovdqu	%xmm0, -16(%rax)
	cmpq	%rax, %rdx
	jne	.L122
.L121:
	movq	%rbp, %rbx
	movq	%r12, %rsi
	movq	%r12, %r15
	xorl	%r13d, %r13d
	leaq	48(%rsp), %r14
	.p2align 4
	.p2align 3
.L124:
	vpxor	%xmm0, %xmm0, %xmm0
	movq	%rbx, %r9
	leaq	_ZL14pthread_workerPv(%rip), %r8
	xorl	%edx, %edx
	vmovdqu	%xmm0, (%rbx)
	movq	%r14, (%rbx)
	movl	%r13d, 8(%rbx)
	movq	%r15, %rcx
.LEHB6:
	call	pthread_create
	testl	%eax, %eax
	jne	.L139
	incl	%r13d
	addq	$16, %rbx
	addq	$8, %r15
	cmpl	%r13d, %edi
	jne	.L124
	movq	32(%rsp), %rax
	leaq	(%r12,%rax), %rbx
	.p2align 4
	.p2align 3
.L125:
	movq	(%rsi), %rcx
	xorl	%edx, %edx
	call	pthread_join
.LEHE6:
	addq	$8, %rsi
	cmpq	%rsi, %rbx
	jne	.L125
	movq	40(%rsp), %rdx
	movq	%rbp, %rcx
	call	_ZdlPvy
	movq	32(%rsp), %rdx
	movq	%r12, %rcx
	call	_ZdlPvy
	leaq	80(%rsp), %rcx
	call	pthread_mutex_destroy
	leaq	88(%rsp), %rcx
	call	pthread_cond_destroy
	nop
	vmovups	112(%rsp), %xmm6
	addq	$136, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.p2align 4
	.p2align 3
.L119:
	movl	$16, %ecx
.LEHB7:
	call	_Znwy
.LEHE7:
	vpxor	%xmm0, %xmm0, %xmm0
	movq	$16, 40(%rsp)
	movq	%rax, %rbp
	vmovdqu	%xmm0, (%rax)
	jmp	.L121
.L130:
	movq	%rax, %rbx
	vzeroupper
.L129:
	leaq	80(%rsp), %rcx
	call	pthread_mutex_destroy
	leaq	88(%rsp), %rcx
	call	pthread_cond_destroy
	movq	%rbx, %rcx
.LEHB8:
	call	_Unwind_Resume
.LEHE8:
.L139:
	movl	$16, %ecx
	call	__cxa_allocate_exception
	leaq	.LC1(%rip), %rdx
	movq	%rax, %rcx
	movq	%rax, %rsi
.LEHB9:
	call	_ZNSt13runtime_errorC1EPKc
.LEHE9:
	leaq	_ZNSt13runtime_errorD1Ev(%rip), %r8
	leaq	_ZTISt13runtime_error(%rip), %rdx
	movq	%rsi, %rcx
.LEHB10:
	call	__cxa_throw
.LEHE10:
.L132:
	movq	%rax, %rbx
	vzeroupper
.L127:
	movq	40(%rsp), %rdx
	movq	%rbp, %rcx
	call	_ZdlPvy
.L128:
	movq	32(%rsp), %rdx
	movq	%r12, %rcx
	call	_ZdlPvy
	jmp	.L129
.L131:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L128
.L133:
	movq	%rsi, %rcx
	movq	%rax, %rbx
	vzeroupper
	call	__cxa_free_exception
	jmp	.L127
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA11936:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE11936-.LLSDACSB11936
.LLSDACSB11936:
	.uleb128 .LEHB3-.LFB11936
	.uleb128 .LEHE3-.LEHB3
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB4-.LFB11936
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L130-.LFB11936
	.uleb128 0
	.uleb128 .LEHB5-.LFB11936
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L131-.LFB11936
	.uleb128 0
	.uleb128 .LEHB6-.LFB11936
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L132-.LFB11936
	.uleb128 0
	.uleb128 .LEHB7-.LFB11936
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L131-.LFB11936
	.uleb128 0
	.uleb128 .LEHB8-.LFB11936
	.uleb128 .LEHE8-.LEHB8
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB9-.LFB11936
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L133-.LFB11936
	.uleb128 0
	.uleb128 .LEHB10-.LFB11936
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L132-.LFB11936
	.uleb128 0
.LLSDACSE11936:
	.text
	.seh_endproc
	.p2align 4
	.def	_ZL19run_pthread_wrapperR6Matrixib;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZL19run_pthread_wrapperR6Matrixib
_ZL19run_pthread_wrapperR6Matrixib:
.LFB11940:
	.seh_endprologue
	movzbl	%r8b, %r8d
	jmp	_ZL13gauss_pthreadR6Matrixib
	.seh_endproc
	.p2align 4
	.def	_ZL12gauss_openmpR6Matrixib._omp_fn.0;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZL12gauss_openmpR6Matrixib._omp_fn.0
_ZL12gauss_openmpR6Matrixib._omp_fn.0:
.LFB13210:
	pushq	%r15
	.seh_pushreg	%r15
	pushq	%r14
	.seh_pushreg	%r14
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$120, %rsp
	.seh_stackalloc	120
	vmovups	%xmm6, 96(%rsp)
	.seh_savexmm	%xmm6, 96
	.seh_endprologue
	movq	(%rcx), %rax
	movq	%rcx, %r14
	movl	(%rax), %eax
	testl	%eax, %eax
	jle	.L211
	movzbl	8(%rcx), %eax
	vmovsd	.LC3(%rip), %xmm6
	movl	$1, %r13d
	xorl	%edi, %edi
	movb	%al, 87(%rsp)
	jmp	.L159
	.p2align 4
	.p2align 3
.L213:
	leaq	1(%rdi), %r12
.L168:
	call	GOMP_barrier
	movq	(%r14), %rsi
	call	omp_get_num_threads
	movl	%eax, %ebp
	call	omp_get_thread_num
	movl	%eax, %ecx
	movl	(%rsi), %r8d
	movl	%r8d, %eax
	subl	%ebx, %eax
	cltd
	idivl	%ebp
	cmpl	%edx, %ecx
	leal	1(%rax), %r9d
	cmovl	%r9d, %eax
	movl	$0, %r9d
	cmovge	%edx, %r9d
	imull	%eax, %ecx
	leal	(%rcx,%r9), %edx
	addl	%edx, %eax
	cmpl	%eax, %edx
	jl	.L212
.L145:
	call	GOMP_barrier
	movq	(%r14), %rdx
	incq	%r13
	movq	%r12, %rdi
	leal	-1(%r13), %eax
	cmpl	%eax, (%rdx)
	jle	.L211
.L159:
	call	GOMP_single_start
	movl	%r13d, %ebx
	movl	%r13d, 64(%rsp)
	testb	%al, %al
	je	.L213
	movq	(%r14), %rcx
	cmpb	$0, 87(%rsp)
	jne	.L162
	movslq	4(%rcx), %r8
	movq	8(%rcx), %r11
	movl	(%rcx), %edx
	leaq	1(%rdi), %r12
	leaq	1(%r8), %rax
	imulq	%rdi, %rax
	leaq	(%r11,%rax,8), %rbp
	cmpl	%r13d, %edx
	jle	.L163
	vmovsd	0(%rbp), %xmm3
	subl	%edi, %edx
	imulq	%rdi, %r8
	leal	-2(%rdx), %eax
	vbroadcastsd	%xmm3, %zmm2
	cmpl	$6, %eax
	jbe	.L176
	leal	-1(%rdx), %r9d
	leaq	(%r8,%r12), %rax
	vmovapd	%zmm2, %zmm1
	movl	%r9d, %r10d
	leaq	(%r11,%rax,8), %rax
	shrl	$3, %r10d
	movl	%r10d, %ecx
	salq	$6, %rcx
	addq	%rax, %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L165:
	vmovupd	(%rax), %zmm0
	addq	$64, %rax
	vdivpd	%zmm1, %zmm0, %zmm0
	vmovupd	%zmm0, -64(%rax)
	cmpq	%rax, %rcx
	jne	.L165
	leal	0(,%r10,8), %eax
	cmpl	%eax, %r9d
	je	.L210
	subl	%eax, %edx
	leal	(%rax,%rbx), %ecx
	leal	-2(%rdx), %r9d
	cmpl	$2, %r9d
	jbe	.L177
.L215:
	movl	%eax, %r9d
	leal	-1(%rdx), %r10d
	addq	%r8, %r9
	addq	%r12, %r9
	vmovupd	(%r11,%r9,8), %ymm0
	vdivpd	%ymm2, %ymm0, %ymm0
	vmovupd	%ymm0, (%r11,%r9,8)
	movl	%r10d, %r9d
	andl	$-4, %r9d
	andl	$3, %r10d
	je	.L210
	addl	%r9d, %ecx
.L166:
	subl	%r9d, %edx
	cmpl	$2, %edx
	je	.L167
	addl	%r9d, %eax
	decl	%edx
	movl	%eax, %eax
	addq	%r8, %rax
	addq	%r12, %rax
	vmovupd	(%r11,%rax,8), %xmm0
	vdivpd	%xmm2, %xmm0, %xmm0
	vmovupd	%xmm0, (%r11,%rax,8)
	movl	%edx, %eax
	andl	$-2, %eax
	andl	$1, %edx
	je	.L210
	addl	%eax, %ecx
.L167:
	movslq	%ecx, %rax
	addq	%r8, %rax
	vmovsd	(%r11,%rax,8), %xmm0
	vdivsd	%xmm3, %xmm0, %xmm0
	vmovsd	%xmm0, (%r11,%rax,8)
	vzeroupper
.L163:
	vmovsd	%xmm6, 0(%rbp)
	jmp	.L168
	.p2align 4
	.p2align 3
.L212:
	addl	%ebx, %eax
	movl	%eax, 44(%rsp)
	leal	(%rdx,%rbx), %eax
	cltq
	cmpb	$0, 87(%rsp)
	je	.L202
	movq	8(%rsi), %r15
	movl	4(%rsi), %edx
	movl	%ebx, 48(%rsp)
	leaq	5(%rdi), %rcx
	movq	%r14, 192(%rsp)
	movq	%r12, 56(%rsp)
	vmovq	%rcx, %xmm4
	.p2align 4
	.p2align 3
.L146:
	movslq	%edx, %r10
	movq	%r10, %rcx
	movq	%r10, %r9
	imulq	%rax, %rcx
	leaq	(%rcx,%rdi), %r11
	leaq	(%r15,%r11,8), %r14
	leal	-3(%r8), %r11d
	vmovsd	(%r14), %xmm3
	vbroadcastsd	%xmm3, %ymm2
	cmpl	%r13d, %r11d
	jle	.L175
	leal	-5(%r8), %r11d
	vmovq	%xmm4, %rbx
	vmovapd	%ymm2, %ymm1
	movq	%r13, %rcx
	subl	%edi, %r11d
	movl	%r11d, %edx
	shrl	$2, %edx
	leal	0(,%rdx,4), %r9d
	addq	%rbx, %r9
	.p2align 6
	.p2align 4
	.p2align 3
.L156:
	movq	%r10, %rdx
	imulq	%rdi, %r10
	imulq	%rax, %rdx
	addq	%rcx, %r10
	addq	%rcx, %rdx
	vmovupd	(%r15,%r10,8), %ymm0
	addq	$4, %rcx
	vfnmadd213pd	(%r15,%rdx,8), %ymm1, %ymm0
	vmovupd	%ymm0, (%r15,%rdx,8)
	movq	8(%rsi), %r15
	movslq	4(%rsi), %r10
	cmpq	%rcx, %r9
	jne	.L156
	movl	64(%rsp), %ebx
	movslq	%r10d, %r9
	movq	%rax, %rcx
	andl	$-4, %r11d
	imulq	%r9, %rcx
	movq	%r9, %rdx
	leal	4(%rbx,%r11), %r10d
	leaq	(%rcx,%rdi), %r11
	leaq	(%r15,%r11,8), %r14
.L155:
	cmpl	%r10d, %r8d
	jle	.L157
	movl	%r8d, %ebp
	imulq	%rdi, %r9
	movl	%r10d, %ebx
	subl	%r10d, %ebp
	leal	-1(%rbp), %r11d
	cmpl	$1, %r11d
	jbe	.L158
	leaq	(%rbx,%rcx), %r11
	leaq	(%r9,%rbx), %r12
	vmovq	%r11, %xmm5
	leaq	-1(%rcx,%rbx), %r11
	subq	%r12, %r11
	salq	$3, %r11
	je	.L158
	vmovq	%xmm5, %rbx
	movl	%ebp, %r8d
	vmovupd	(%r15,%rbx,8), %xmm5
	vfnmadd132pd	(%r15,%r12,8), %xmm5, %xmm2
	andl	$-2, %r8d
	andl	$1, %ebp
	vmovupd	%xmm2, (%r15,%rbx,8)
	je	.L157
	addl	%r10d, %r8d
	movslq	%r8d, %r8
	addq	%r8, %rcx
	addq	%r9, %r8
	vmovsd	(%r15,%rcx,8), %xmm5
	vfnmadd132sd	(%r15,%r8,8), %xmm5, %xmm3
	vmovsd	%xmm3, (%r15,%rcx,8)
.L157:
	movq	$0x000000000, (%r14)
	incq	%rax
	cmpl	%eax, 44(%rsp)
	jle	.L207
.L214:
	movl	(%rsi), %r8d
	jmp	.L146
	.p2align 4
	.p2align 3
.L162:
	movslq	4(%rcx), %rax
	movq	8(%rcx), %r10
	movl	(%rcx), %r8d
	leaq	1(%rax), %rdx
	movq	%rax, %r9
	imulq	%rdi, %rdx
	leaq	(%r10,%rdx,8), %r11
	leal	-3(%r8), %edx
	vmovsd	(%r11), %xmm3
	vbroadcastsd	%xmm3, %ymm2
	cmpl	%r13d, %edx
	jle	.L178
	leal	-5(%r8), %r9d
	vmovapd	%ymm2, %ymm1
	subl	%edi, %r9d
	movl	%r9d, %edx
	shrl	$2, %edx
	leal	0(,%rdx,4), %edx
	leaq	5(%rdi,%rdx), %r11
	movq	%r13, %rdx
	.p2align 6
	.p2align 4
	.p2align 3
.L170:
	imulq	%rdi, %rax
	addq	%rdx, %rax
	addq	$4, %rdx
	vmovupd	(%r10,%rax,8), %ymm0
	vdivpd	%ymm1, %ymm0, %ymm0
	vmovupd	%ymm0, (%r10,%rax,8)
	movq	8(%rcx), %r10
	movslq	4(%rcx), %rax
	cmpq	%r11, %rdx
	jne	.L170
	movl	64(%rsp), %esi
	andl	$-4, %r9d
	leal	4(%rsi,%r9), %edx
	movslq	%eax, %r9
	leaq	1(%r9), %rax
	imulq	%rdi, %rax
	leaq	(%r10,%rax,8), %r11
.L169:
	cmpl	%edx, %r8d
	jle	.L171
	subl	%edx, %r8d
	imulq	%rdi, %r9
	cmpl	$1, %r8d
	je	.L172
	movl	%edx, %eax
	addq	%r9, %rax
	vmovupd	(%r10,%rax,8), %xmm0
	vdivpd	%xmm2, %xmm0, %xmm0
	vmovupd	%xmm0, (%r10,%rax,8)
	movl	%r8d, %eax
	andl	$-2, %eax
	andl	$1, %r8d
	je	.L171
	addl	%eax, %edx
.L172:
	movslq	%edx, %rax
	addq	%r9, %rax
	vmovsd	(%r10,%rax,8), %xmm0
	vdivsd	%xmm3, %xmm0, %xmm0
	vmovsd	%xmm0, (%r10,%rax,8)
.L171:
	vmovsd	%xmm6, (%r11)
	leaq	1(%rdi), %r12
	vzeroupper
	jmp	.L168
	.p2align 4
	.p2align 3
.L158:
	leaq	(%rbx,%rcx), %r11
	addq	%r9, %rbx
	vmovsd	(%r15,%rbx,8), %xmm1
	vfnmadd213sd	(%r15,%r11,8), %xmm3, %xmm1
	vmovsd	%xmm1, (%r15,%r11,8)
	leal	1(%r10), %r11d
	cmpl	%r11d, %r8d
	jle	.L157
	leaq	(%rcx,%r11), %rbx
	addq	%r9, %r11
	addl	$2, %r10d
	vmovsd	(%r15,%r11,8), %xmm1
	vfnmadd213sd	(%r15,%rbx,8), %xmm3, %xmm1
	vmovsd	%xmm1, (%r15,%rbx,8)
	cmpl	%r10d, %r8d
	jle	.L157
	addq	%r10, %rcx
	addq	%r10, %r9
	incq	%rax
	vmovsd	(%r15,%rcx,8), %xmm5
	vfnmadd132sd	(%r15,%r9,8), %xmm5, %xmm3
	vmovsd	%xmm3, (%r15,%rcx,8)
	movq	$0x000000000, (%r14)
	cmpl	%eax, 44(%rsp)
	jg	.L214
	.p2align 4
	.p2align 3
.L207:
	movq	192(%rsp), %r14
	movq	56(%rsp), %r12
	vzeroupper
	jmp	.L145
	.p2align 4
	.p2align 3
.L175:
	movl	48(%rsp), %r10d
	jmp	.L155
	.p2align 4
	.p2align 3
.L202:
	movq	8(%rsi), %rbp
	movslq	4(%rsi), %rsi
	movl	%r8d, 68(%rsp)
	subl	%edi, %r8d
	movl	%r8d, 56(%rsp)
	movq	%r14, 192(%rsp)
	movq	%r12, 88(%rsp)
	movl	%ebx, 80(%rsp)
	movq	%rsi, %rdx
	vmovq	%rsi, %xmm2
	imulq	%rdi, %rdx
	leaq	(%rdx,%rdi), %rsi
	movq	%rdx, 48(%rsp)
	leaq	1(%rdi,%rdx), %rdx
	vmovq	%rsi, %xmm17
	leal	-1(%r8), %esi
	leaq	0(%rbp,%rdx,8), %rbx
	movl	%esi, %ecx
	movl	%esi, 72(%rsp)
	andl	$-8, %esi
	shrl	$3, %ecx
	movl	%ecx, 76(%rsp)
	movq	%rbp, %rcx
	movq	%r13, %rbp
	movq	%rcx, %r13
	.p2align 4
	.p2align 3
.L154:
	vmovq	%xmm2, %rcx
	imulq	%rax, %rcx
	leaq	(%rcx,%rdi), %r15
	leaq	0(,%r15,8), %r8
	leaq	0(%r13,%r8), %r10
	cmpl	%ebp, 68(%rsp)
	jle	.L147
	vmovsd	(%r10), %xmm4
	movq	%rcx, %rdx
	subq	48(%rsp), %rdx
	leaq	-8(,%rdx,8), %rdx
	vbroadcastsd	%xmm4, %zmm5
	cmpq	$48, %rdx
	jbe	.L148
	movl	56(%rsp), %edx
	subl	$2, %edx
	cmpl	$6, %edx
	jbe	.L173
	leaq	8(%r13,%r8), %r9
	movl	76(%rsp), %r8d
	vmovapd	%zmm5, %zmm1
	xorl	%edx, %edx
	salq	$6, %r8
	.p2align 5
	.p2align 4
	.p2align 3
.L150:
	vmovupd	(%rbx,%rdx), %zmm0
	vfnmadd213pd	(%r9,%rdx), %zmm1, %zmm0
	vmovupd	%zmm0, (%r9,%rdx)
	addq	$64, %rdx
	cmpq	%r8, %rdx
	jne	.L150
	movl	%esi, %r11d
	cmpl	72(%rsp), %esi
	je	.L147
	movl	80(%rsp), %edx
	addl	%esi, %edx
	movl	%edx, 64(%rsp)
.L149:
	movl	56(%rsp), %edx
	subl	%r11d, %edx
	leal	-2(%rdx), %r8d
	cmpl	$2, %r8d
	jbe	.L174
	movl	%r11d, %r14d
	vmovq	%xmm17, %r9
	vmovapd	%ymm5, %ymm0
	leal	-1(%rdx), %r12d
	leaq	1(%r14,%r15), %r8
	leaq	1(%r14,%r9), %r14
	vmovupd	0(%r13,%r8,8), %ymm3
	vfnmadd132pd	0(%r13,%r14,8), %ymm3, %ymm0
	vmovupd	%ymm0, 0(%r13,%r8,8)
	movl	%r12d, %r8d
	andl	$-4, %r8d
	andl	$3, %r12d
	je	.L147
	addl	%r8d, 64(%rsp)
.L151:
	subl	%r8d, %edx
	cmpl	$2, %edx
	je	.L152
	addl	%r11d, %r8d
	vmovq	%xmm17, %r14
	decl	%edx
	movl	%r8d, %r8d
	leaq	1(%r15,%r8), %r11
	leaq	1(%r8,%r14), %r8
	vmovupd	0(%r13,%r11,8), %xmm3
	vfnmadd132pd	0(%r13,%r8,8), %xmm3, %xmm5
	movl	%edx, %r8d
	andl	$-2, %r8d
	andl	$1, %edx
	vmovupd	%xmm5, 0(%r13,%r11,8)
	je	.L147
	addl	%r8d, 64(%rsp)
.L152:
	movslq	64(%rsp), %r9
	addq	%r9, %rcx
	addq	48(%rsp), %r9
	leaq	0(%r13,%rcx,8), %rdx
	vmovsd	(%rdx), %xmm3
	vfnmadd132sd	0(%r13,%r9,8), %xmm3, %xmm4
	vmovsd	%xmm4, (%rdx)
.L147:
	movq	$0x000000000, (%r10)
	incq	%rax
	cmpl	%eax, 44(%rsp)
	jg	.L154
	movq	192(%rsp), %r14
	movq	88(%rsp), %r12
	movq	%rbp, %r13
	vzeroupper
	jmp	.L145
	.p2align 4
	.p2align 3
.L148:
	movl	68(%rsp), %r14d
	movq	%r10, %rdx
	leal	-2(%r14), %r8d
	subl	%edi, %r8d
	addq	%rdi, %r8
	addq	%rcx, %r8
	leaq	8(%r13,%r8,8), %r9
	movq	48(%rsp), %r8
	subq	%rcx, %r8
	.p2align 5
	.p2align 4
	.p2align 3
.L153:
	vmovsd	8(%rdx,%r8,8), %xmm0
	vfnmadd213sd	8(%rdx), %xmm4, %xmm0
	addq	$8, %rdx
	vmovsd	%xmm0, (%rdx)
	cmpq	%r9, %rdx
	jne	.L153
	jmp	.L147
	.p2align 4
	.p2align 3
.L211:
	vmovups	96(%rsp), %xmm6
	addq	$120, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.p2align 4
	.p2align 3
.L210:
	vzeroupper
	jmp	.L163
.L173:
	movl	80(%rsp), %edx
	xorl	%r11d, %r11d
	movl	%edx, 64(%rsp)
	jmp	.L149
.L174:
	xorl	%r8d, %r8d
	jmp	.L151
.L178:
	movl	%r13d, %edx
	jmp	.L169
.L176:
	xorl	%eax, %eax
	movl	%r13d, %ecx
	subl	%eax, %edx
	leal	-2(%rdx), %r9d
	cmpl	$2, %r9d
	ja	.L215
.L177:
	xorl	%r9d, %r9d
	jmp	.L166
	.seh_endproc
	.p2align 4
	.def	_ZL14pthread_workerPv;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZL14pthread_workerPv
_ZL14pthread_workerPv:
.LFB11935:
	pushq	%r15
	.seh_pushreg	%r15
	pushq	%r14
	.seh_pushreg	%r14
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$152, %rsp
	.seh_stackalloc	152
	vmovups	%xmm6, 96(%rsp)
	.seh_savexmm	%xmm6, 96
	vmovups	%xmm7, 112(%rsp)
	.seh_savexmm	%xmm7, 112
	vmovups	%xmm8, 128(%rsp)
	.seh_savexmm	%xmm8, 128
	.seh_endprologue
	movq	(%rcx), %rax
	movq	(%rax), %r13
	vmovq	%rax, %xmm7
	movl	0(%r13), %edx
	testl	%edx, %edx
	jle	.L276
	movslq	8(%rax), %rax
	movl	8(%rcx), %esi
	vmovsd	.LC3(%rip), %xmm6
	xorl	%r14d, %r14d
	movq	$1, 40(%rsp)
	movl	%esi, 92(%rsp)
	movl	%eax, 60(%rsp)
	vmovq	%rax, %xmm8
	.p2align 4
	.p2align 3
.L261:
	leaq	1(%r14), %rax
	movq	40(%rsp), %rbx
	movq	%rax, 80(%rsp)
	movl	92(%rsp), %eax
	movl	%ebx, 48(%rsp)
	movl	%ebx, 64(%rsp)
	testl	%eax, %eax
	jne	.L218
	vmovq	%xmm7, %rax
	cmpb	$0, 12(%rax)
	je	.L219
	movslq	4(%r13), %rax
	movq	8(%r13), %r10
	leaq	1(%rax), %rcx
	movq	%rax, %r8
	imulq	%r14, %rcx
	leaq	(%r10,%rcx,8), %r9
	leal	-3(%rdx), %ecx
	vmovsd	(%r9), %xmm3
	vbroadcastsd	%xmm3, %ymm2
	cmpl	%ebx, %ecx
	jle	.L263
	leal	-5(%rdx), %r9d
	vmovapd	%ymm2, %ymm1
	subl	%r14d, %r9d
	movl	%r9d, %ecx
	shrl	$2, %ecx
	leal	0(,%rcx,4), %ecx
	leaq	5(%r14,%rcx), %r8
	movq	%rbx, %rcx
	.p2align 6
	.p2align 4
	.p2align 3
.L221:
	imulq	%r14, %rax
	addq	%rcx, %rax
	addq	$4, %rcx
	vmovupd	(%r10,%rax,8), %ymm0
	vdivpd	%ymm1, %ymm0, %ymm0
	vmovupd	%ymm0, (%r10,%rax,8)
	movq	8(%r13), %r10
	movslq	4(%r13), %rax
	cmpq	%rcx, %r8
	jne	.L221
	movl	48(%rsp), %edi
	movslq	%eax, %r8
	andl	$-4, %r9d
	leaq	1(%r8), %rax
	imulq	%r14, %rax
	leal	4(%rdi,%r9), %ecx
	leaq	(%r10,%rax,8), %r9
.L220:
	cmpl	%ecx, %edx
	jle	.L222
	subl	%ecx, %edx
	imulq	%r14, %r8
	cmpl	$1, %edx
	je	.L223
	movl	%ecx, %eax
	addq	%r8, %rax
	vmovupd	(%r10,%rax,8), %xmm0
	vdivpd	%xmm2, %xmm0, %xmm0
	vmovupd	%xmm0, (%r10,%rax,8)
	movl	%edx, %eax
	andl	$-2, %eax
	andl	$1, %edx
	je	.L222
	addl	%eax, %ecx
.L223:
	movslq	%ecx, %rax
	addq	%r8, %rax
	vmovsd	(%r10,%rax,8), %xmm0
	vdivsd	%xmm3, %xmm0, %xmm0
	vmovsd	%xmm0, (%r10,%rax,8)
.L222:
	leaq	1(%r14), %rax
	vmovsd	%xmm6, (%r9)
	movq	%rax, 80(%rsp)
	vzeroupper
.L218:
	vmovq	%xmm7, %rax
	movq	16(%rax), %rsi
	movq	%rsi, %rcx
	leaq	8(%rsi), %r12
	call	pthread_mutex_lock
	movl	20(%rsi), %eax
	movl	24(%rsi), %ebp
	incl	%eax
	cmpl	16(%rsi), %eax
	je	.L308
	movl	%eax, 20(%rsi)
	.p2align 4
	.p2align 3
.L231:
	movq	%rsi, %rdx
	movq	%r12, %rcx
	call	pthread_cond_wait
	cmpl	24(%rsi), %ebp
	je	.L231
.L230:
	movq	%rsi, %rcx
	call	pthread_mutex_unlock
	movl	48(%rsp), %eax
	movl	92(%rsp), %ebx
	leal	(%rbx,%rax), %edx
	movl	0(%r13), %eax
	movl	%eax, %ebp
	cmpl	%eax, %edx
	jge	.L232
	movl	$-5, %r15d
	movslq	%ebx, %rcx
	leaq	5(%r14), %rsi
	subl	%r14d, %r15d
	leaq	1(%r14,%rcx), %rcx
	vmovq	%rsi, %xmm5
	movl	%r15d, 56(%rsp)
.L262:
	vmovq	%xmm7, %rbx
	cmpb	$0, 12(%rbx)
	jne	.L309
	movslq	4(%r13), %r10
	movq	8(%r13), %r12
	imulq	%r10, %rcx
	movl	%r10d, 56(%rsp)
	leaq	(%rcx,%r14), %rbp
	movq	%rcx, %r8
	leaq	0(,%rbp,8), %r9
	leaq	(%r12,%r9), %rsi
	cmpl	40(%rsp), %eax
	jle	.L239
	vmovsd	(%rsi), %xmm4
	imulq	%r14, %r10
	subq	%r10, %rcx
	leaq	-8(,%rcx,8), %rcx
	vbroadcastsd	%xmm4, %zmm5
	cmpq	$48, %rcx
	jbe	.L240
	leaq	(%r10,%r14), %rdi
	movl	%eax, %r11d
	vmovq	%rdi, %xmm17
	movl	48(%rsp), %edi
	decl	%edi
	subl	%edi, %r11d
	leal	-2(%r11), %ecx
	cmpl	$6, %ecx
	jbe	.L267
	leal	-1(%r11), %ebx
	leaq	8(%r12,%r9), %rdi
	vmovq	%xmm17, %rcx
	vmovapd	%zmm5, %zmm3
	movl	%ebx, 48(%rsp)
	leaq	8(%r12,%rcx,8), %r15
	xorl	%ecx, %ecx
	shrl	$3, %ebx
	movl	%ebx, %r9d
	salq	$6, %r9
	.p2align 5
	.p2align 4
	.p2align 3
.L242:
	vmovupd	(%r15,%rcx), %zmm0
	vfnmadd213pd	(%rdi,%rcx), %zmm3, %zmm0
	vmovupd	%zmm0, (%rdi,%rcx)
	addq	$64, %rcx
	cmpq	%rcx, %r9
	jne	.L242
	leal	0(,%rbx,8), %ecx
	cmpl	%ecx, 48(%rsp)
	je	.L239
	movl	64(%rsp), %edi
	subl	%ecx, %r11d
	leal	(%rcx,%rdi), %ebx
	leal	-2(%r11), %edi
	movl	%ebx, 48(%rsp)
	cmpl	$2, %edi
	jbe	.L268
.L311:
	movl	%ecx, %r15d
	vmovq	%xmm17, %r9
	vmovapd	%ymm5, %ymm0
	leal	-1(%r11), %ebx
	leaq	1(%rbp,%r15), %rdi
	leaq	1(%r9,%r15), %r15
	vmovupd	(%r12,%rdi,8), %ymm3
	vfnmadd132pd	(%r12,%r15,8), %ymm3, %ymm0
	vmovupd	%ymm0, (%r12,%rdi,8)
	movl	%ebx, %edi
	andl	$-4, %edi
	andl	$3, %ebx
	je	.L239
	addl	%edi, 48(%rsp)
.L244:
	subl	%edi, %r11d
	cmpl	$2, %r11d
	je	.L245
	addl	%edi, %ecx
	vmovq	%xmm17, %rbx
	decl	%r11d
	movl	%ecx, %ecx
	leaq	1(%rbp,%rcx), %rdi
	leaq	1(%rbx,%rcx), %rcx
	vmovupd	(%r12,%rdi,8), %xmm3
	vfnmadd132pd	(%r12,%rcx,8), %xmm3, %xmm5
	movl	%r11d, %ecx
	andl	$-2, %ecx
	andl	$1, %r11d
	vmovupd	%xmm5, (%r12,%rdi,8)
	je	.L239
	addl	%ecx, 48(%rsp)
.L245:
	movslq	48(%rsp), %r9
	leaq	(%r8,%r9), %rcx
	addq	%r10, %r9
	vmovsd	(%r12,%rcx,8), %xmm5
	vfnmadd132sd	(%r12,%r9,8), %xmm5, %xmm4
	vmovsd	%xmm4, (%r12,%rcx,8)
.L239:
	addl	60(%rsp), %edx
	movq	$0x000000000, (%rsi)
	cmpl	%edx, %eax
	jle	.L307
	movslq	56(%rsp), %rbx
	vmovq	%r13, %xmm3
	movslq	%edx, %rdx
	movq	%r12, %r13
	vmovq	%rbx, %xmm16
	imulq	%r14, %rbx
	movq	%rbx, 48(%rsp)
	leaq	1(%rbx,%r14), %rbx
	leaq	(%r12,%rbx,8), %r15
	vmovq	%rbx, %xmm17
	movl	%eax, %ebx
	movq	%r14, %r12
	subl	%r14d, %ebx
	leal	-2(%rbx), %edi
	movl	%ebx, 88(%rsp)
	decl	%ebx
	movl	%ebx, %r11d
	movl	%edi, 68(%rsp)
	movl	%ebx, 76(%rsp)
	shrl	$3, %r11d
	movl	%r11d, %ecx
	salq	$6, %rcx
	sall	$3, %r11d
.L257:
	vmovq	%xmm16, %r9
	imulq	%rdx, %r9
	leaq	(%r9,%r12), %rbx
	leaq	0(,%rbx,8), %r10
	leaq	0(%r13,%r10), %rsi
	cmpl	40(%rsp), %eax
	jle	.L248
	vmovsd	(%rsi), %xmm4
	movq	%r9, %r8
	subq	48(%rsp), %r8
	leaq	-8(,%r8,8), %r8
	vbroadcastsd	%xmm4, %zmm5
	cmpq	$48, %r8
	jbe	.L249
	cmpl	$6, 68(%rsp)
	jbe	.L269
	leaq	8(%r13,%r10), %r10
	vmovapd	%zmm5, %zmm2
	xorl	%r8d, %r8d
	.p2align 5
	.p2align 4
	.p2align 3
.L251:
	vmovupd	(%r15,%r8), %zmm0
	vfnmadd213pd	(%r10,%r8), %zmm2, %zmm0
	vmovupd	%zmm0, (%r10,%r8)
	addq	$64, %r8
	cmpq	%r8, %rcx
	jne	.L251
	movl	%r11d, %ebp
	cmpl	%r11d, 76(%rsp)
	je	.L248
	movl	64(%rsp), %edi
	addl	%r11d, %edi
	movl	%edi, 56(%rsp)
.L250:
	movl	88(%rsp), %r8d
	subl	%ebp, %r8d
	leal	-2(%r8), %edi
	cmpl	$2, %edi
	jbe	.L270
	leal	-1(%r8), %r14d
	movl	%ebp, %edi
	vmovq	%xmm17, %r10
	vmovapd	%ymm5, %ymm0
	movl	%r14d, 72(%rsp)
	leaq	1(%rdi,%rbx), %r14
	addq	%r10, %rdi
	vmovupd	0(%r13,%r14,8), %ymm1
	vfnmadd132pd	0(%r13,%rdi,8), %ymm1, %ymm0
	vmovupd	%ymm0, 0(%r13,%r14,8)
	movl	72(%rsp), %r14d
	movl	%r14d, %edi
	andl	$-4, %edi
	andl	$3, %r14d
	je	.L248
	addl	%edi, 56(%rsp)
.L254:
	subl	%edi, %r8d
	cmpl	$2, %r8d
	je	.L255
	addl	%ebp, %edi
	vmovq	%xmm17, %r14
	decl	%r8d
	movl	%edi, %edi
	leaq	1(%rbx,%rdi), %rbx
	addq	%r14, %rdi
	vmovupd	0(%r13,%rbx,8), %xmm1
	vfnmadd132pd	0(%r13,%rdi,8), %xmm1, %xmm5
	vmovupd	%xmm5, 0(%r13,%rbx,8)
	movl	%r8d, %ebx
	andl	$-2, %ebx
	andl	$1, %r8d
	je	.L248
	addl	%ebx, 56(%rsp)
.L255:
	movslq	56(%rsp), %r10
	addq	%r10, %r9
	addq	48(%rsp), %r10
	vmovsd	0(%r13,%r9,8), %xmm5
	vfnmadd132sd	0(%r13,%r10,8), %xmm5, %xmm4
	vmovsd	%xmm4, 0(%r13,%r9,8)
.L248:
	vmovq	%xmm8, %rbx
	movq	$0x000000000, (%rsi)
	addq	%rbx, %rdx
	cmpl	%edx, %eax
	jg	.L257
	vmovq	%xmm3, %r13
.L307:
	vzeroupper
.L232:
	vmovq	%xmm7, %rax
	movq	16(%rax), %rsi
	movq	%rsi, %rcx
	leaq	8(%rsi), %rbp
	call	pthread_mutex_lock
	movl	20(%rsi), %eax
	movl	24(%rsi), %edi
	incl	%eax
	cmpl	16(%rsi), %eax
	je	.L310
	movl	%eax, 20(%rsi)
	.p2align 4
	.p2align 3
.L260:
	movq	%rsi, %rdx
	movq	%rbp, %rcx
	call	pthread_cond_wait
	cmpl	24(%rsi), %edi
	je	.L260
.L259:
	movq	%rsi, %rcx
	call	pthread_mutex_unlock
	incq	40(%rsp)
	movl	0(%r13), %edx
	movq	80(%rsp), %r14
	movq	40(%rsp), %rax
	decl	%eax
	cmpl	%eax, %edx
	jg	.L261
.L276:
	vmovups	96(%rsp), %xmm6
	vmovups	112(%rsp), %xmm7
	vmovups	128(%rsp), %xmm8
	xorl	%eax, %eax
	addq	$152, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.p2align 4
	.p2align 3
.L309:
	movslq	4(%r13), %r8
	movq	8(%r13), %rsi
	movq	%r8, %r10
	movq	%r8, %rdi
	imulq	%rcx, %r10
	leaq	(%r10,%r14), %r9
	leaq	(%rsi,%r9,8), %r11
	leal	-3(%rax), %r9d
	vmovsd	(%r11), %xmm3
	vbroadcastsd	%xmm3, %ymm2
	cmpl	40(%rsp), %r9d
	jle	.L266
	movl	56(%rsp), %edi
	vmovapd	%ymm2, %ymm1
	leal	(%rdi,%rax), %r9d
	movl	%r9d, %eax
	shrl	$2, %eax
	leal	0(,%rax,4), %r10d
	vmovq	%xmm5, %rax
	addq	%rax, %r10
	movq	40(%rsp), %rax
	.p2align 6
	.p2align 4
	.p2align 3
.L235:
	movq	%r8, %r11
	imulq	%rcx, %r11
	imulq	%r14, %r8
	addq	%rax, %r11
	addq	%rax, %r8
	addq	$4, %rax
	vmovupd	(%rsi,%r8,8), %ymm0
	vfnmadd213pd	(%rsi,%r11,8), %ymm1, %ymm0
	vmovupd	%ymm0, (%rsi,%r11,8)
	movq	8(%r13), %rsi
	movslq	4(%r13), %r8
	cmpq	%r10, %rax
	jne	.L235
	movl	48(%rsp), %eax
	movslq	%r8d, %rdi
	andl	$-4, %r9d
	movq	%rdi, %r10
	imulq	%rcx, %r10
	leal	4(%rax,%r9), %r9d
	leaq	(%r10,%r14), %rax
	leaq	(%rsi,%rax,8), %r11
	movl	0(%r13), %eax
.L234:
	cmpl	%r9d, %ebp
	jle	.L236
	imulq	%r14, %rdi
	movl	%ebp, %r15d
	movl	%r9d, %r12d
	subl	%r9d, %r15d
	movq	%rdi, %r8
	leal	-1(%r15), %edi
	cmpl	$1, %edi
	jbe	.L237
	leaq	(%r10,%r12), %rbx
	leaq	-1(%r10,%r12), %rdi
	vmovq	%rbx, %xmm4
	leaq	(%r8,%r12), %rbx
	subq	%rbx, %rdi
	salq	$3, %rdi
	je	.L237
	vmovq	%xmm4, %rdi
	vmovupd	(%rsi,%rdi,8), %xmm4
	vfnmadd132pd	(%rsi,%rbx,8), %xmm4, %xmm2
	vmovupd	%xmm2, (%rsi,%rdi,8)
	movl	%r15d, %edi
	andl	$-2, %edi
	andl	$1, %r15d
	je	.L236
	addl	%edi, %r9d
	movslq	%r9d, %r9
	addq	%r9, %r10
	addq	%r8, %r9
	vmovsd	(%rsi,%r10,8), %xmm4
	vfnmadd132sd	(%rsi,%r9,8), %xmm4, %xmm3
	vmovsd	%xmm3, (%rsi,%r10,8)
.L236:
	addl	60(%rsp), %edx
	movq	$0x000000000, (%r11)
	movl	%eax, %ebp
	cmpl	%eax, %edx
	jge	.L307
	vmovq	%xmm8, %rbx
	addq	%rbx, %rcx
	jmp	.L262
	.p2align 4
	.p2align 3
.L249:
	movl	%eax, %r10d
	movq	%rsi, %r8
	subl	%r12d, %r10d
	subl	$2, %r10d
	addq	%rbx, %r10
	leaq	8(%r13,%r10,8), %rbx
	movq	48(%rsp), %r10
	subq	%r9, %r10
	.p2align 5
	.p2align 4
	.p2align 3
.L256:
	vmovsd	8(%r8,%r10,8), %xmm0
	vfnmadd213sd	8(%r8), %xmm4, %xmm0
	addq	$8, %r8
	vmovsd	%xmm0, (%r8)
	cmpq	%rbx, %r8
	jne	.L256
	jmp	.L248
	.p2align 4
	.p2align 3
.L237:
	leaq	(%r12,%r10), %rdi
	addq	%r8, %r12
	vmovsd	(%rsi,%r12,8), %xmm1
	vfnmadd213sd	(%rsi,%rdi,8), %xmm3, %xmm1
	vmovsd	%xmm1, (%rsi,%rdi,8)
	leal	1(%r9), %edi
	cmpl	%edi, %ebp
	jle	.L236
	leaq	(%rdi,%r10), %r12
	addq	%r8, %rdi
	addl	$2, %r9d
	vmovsd	(%rsi,%rdi,8), %xmm1
	vfnmadd213sd	(%rsi,%r12,8), %xmm3, %xmm1
	vmovsd	%xmm1, (%rsi,%r12,8)
	cmpl	%r9d, %ebp
	jle	.L236
	addq	%r9, %r10
	addq	%r9, %r8
	vmovsd	(%rsi,%r10,8), %xmm4
	vfnmadd132sd	(%rsi,%r8,8), %xmm4, %xmm3
	vmovsd	%xmm3, (%rsi,%r10,8)
	jmp	.L236
	.p2align 4
	.p2align 3
.L266:
	movl	64(%rsp), %r9d
	jmp	.L234
.L240:
	movl	%eax, %r9d
	movq	%rsi, %rcx
	subq	%r8, %r10
	subl	%r14d, %r9d
	subl	$2, %r9d
	addq	%rbp, %r9
	leaq	8(%r12,%r9,8), %r9
	.p2align 5
	.p2align 4
	.p2align 3
.L246:
	vmovsd	8(%rcx,%r10,8), %xmm0
	vfnmadd213sd	8(%rcx), %xmm4, %xmm0
	addq	$8, %rcx
	vmovsd	%xmm0, (%rcx)
	cmpq	%r9, %rcx
	jne	.L246
	jmp	.L239
.L269:
	movl	64(%rsp), %edi
	xorl	%ebp, %ebp
	movl	%edi, 56(%rsp)
	jmp	.L250
.L270:
	xorl	%edi, %edi
	jmp	.L254
.L219:
	movslq	4(%r13), %r9
	movq	8(%r13), %r11
	leaq	1(%r9), %rax
	imulq	%r14, %rax
	leaq	(%r11,%rax,8), %rsi
	cmpl	40(%rsp), %edx
	jle	.L224
	vmovsd	(%rsi), %xmm3
	imulq	%r14, %r9
	subl	%r14d, %edx
	leal	-2(%rdx), %eax
	vbroadcastsd	%xmm3, %zmm2
	cmpl	$6, %eax
	jbe	.L264
	leal	-1(%rdx), %r10d
	leaq	1(%r9,%r14), %rax
	vmovapd	%zmm2, %zmm1
	movl	%r10d, %r8d
	leaq	(%r11,%rax,8), %rax
	shrl	$3, %r8d
	movl	%r8d, %ecx
	salq	$6, %rcx
	addq	%rax, %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L226:
	vmovupd	(%rax), %zmm0
	addq	$64, %rax
	vdivpd	%zmm1, %zmm0, %zmm0
	vmovupd	%zmm0, -64(%rax)
	cmpq	%rax, %rcx
	jne	.L226
	sall	$3, %r8d
	cmpl	%r8d, %r10d
	je	.L306
	movl	64(%rsp), %eax
	subl	%r8d, %edx
	leal	(%r8,%rax), %ecx
	leal	-2(%rdx), %eax
	cmpl	$2, %eax
	jbe	.L265
.L312:
	movl	%r8d, %eax
	leal	-1(%rdx), %r10d
	addq	%r9, %rax
	addq	80(%rsp), %rax
	vmovupd	(%r11,%rax,8), %ymm0
	vdivpd	%ymm2, %ymm0, %ymm0
	vmovupd	%ymm0, (%r11,%rax,8)
	movl	%r10d, %eax
	andl	$-4, %eax
	andl	$3, %r10d
	je	.L306
	addl	%eax, %ecx
.L227:
	subl	%eax, %edx
	cmpl	$2, %edx
	je	.L228
	addl	%r8d, %eax
	decl	%edx
	movl	%eax, %eax
	addq	%r9, %rax
	addq	80(%rsp), %rax
	vmovupd	(%r11,%rax,8), %xmm0
	vdivpd	%xmm2, %xmm0, %xmm0
	vmovupd	%xmm0, (%r11,%rax,8)
	movl	%edx, %eax
	andl	$-2, %eax
	andl	$1, %edx
	je	.L306
	addl	%eax, %ecx
.L228:
	movslq	%ecx, %rax
	addq	%r9, %rax
	vmovsd	(%r11,%rax,8), %xmm0
	vdivsd	%xmm3, %xmm0, %xmm0
	vmovsd	%xmm0, (%r11,%rax,8)
	vzeroupper
.L224:
	vmovsd	%xmm6, (%rsi)
	jmp	.L218
.L310:
	incl	%edi
	movl	$0, 20(%rsi)
	movq	%rbp, %rcx
	movl	%edi, 24(%rsi)
	call	pthread_cond_broadcast
	jmp	.L259
.L308:
	incl	%ebp
	movl	$0, 20(%rsi)
	movq	%r12, %rcx
	movl	%ebp, 24(%rsi)
	call	pthread_cond_broadcast
	jmp	.L230
.L267:
	movl	64(%rsp), %ebx
	xorl	%ecx, %ecx
	subl	%ecx, %r11d
	leal	-2(%r11), %edi
	movl	%ebx, 48(%rsp)
	cmpl	$2, %edi
	ja	.L311
.L268:
	xorl	%edi, %edi
	jmp	.L244
.L306:
	vzeroupper
	jmp	.L224
.L263:
	movl	40(%rsp), %ecx
	jmp	.L220
.L264:
	xorl	%r8d, %r8d
	movl	40(%rsp), %ecx
	subl	%r8d, %edx
	leal	-2(%rdx), %eax
	cmpl	$2, %eax
	ja	.L312
.L265:
	xorl	%eax, %eax
	jmp	.L227
	.seh_endproc
	.section .rdata,"dr"
.LC4:
	.ascii "\12\0"
	.text
	.align 2
	.p2align 4
	.def	_ZZ4mainENKUlRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiRK11BenchResultE_clES6_iS9_;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZZ4mainENKUlRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiRK11BenchResultE_clES6_iS9_
_ZZ4mainENKUlRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiRK11BenchResultE_clES6_iS9_:
.LFB11964:
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$72, %rsp
	.seh_stackalloc	72
	vmovups	%xmm6, 48(%rsp)
	.seh_savexmm	%xmm6, 48
	.seh_endprologue
	movq	(%rcx), %rax
	movq	%rcx, %rdi
	movq	.refptr._ZSt4cout(%rip), %rcx
	movq	%rdx, %rsi
	movl	%r8d, %ebp
	movq	%r9, %rbx
	vmovsd	(%rax), %xmm6
	movq	(%rcx), %rax
	vdivsd	(%r9), %xmm6, %xmm6
	movq	-24(%rax), %rdx
	addq	%rcx, %rdx
	movl	24(%rdx), %eax
	movq	$18, 16(%rdx)
	movq	8(%rsi), %r8
	andb	$79, %al
	orl	$32, %eax
	movl	%eax, 24(%rdx)
	movq	(%rsi), %rdx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	(%rax), %rdx
	movq	%rax, %rcx
	movq	-24(%rdx), %rdx
	movq	$10, 16(%rax,%rdx)
	movl	%ebp, %edx
	call	_ZNSolsEi
	vmovsd	(%rbx), %xmm1
	movq	(%rax), %rdx
	movq	%rax, %rcx
	movq	-24(%rdx), %rdx
	movq	$14, 16(%rax,%rdx)
	call	_ZNSo9_M_insertIdEERSoT_
	movq	(%rax), %rdx
	vmovapd	%xmm6, %xmm1
	movq	%rax, %rcx
	movq	-24(%rdx), %rdx
	movq	$12, 16(%rax,%rdx)
	call	_ZNSo9_M_insertIdEERSoT_
	vmovsd	8(%rbx), %xmm1
	movq	%rax, %rcx
	movq	(%rax), %rax
	movq	-24(%rax), %rdx
	addq	%rcx, %rdx
	movl	24(%rdx), %eax
	andl	$-261, %eax
	orb	$1, %ah
	movl	%eax, 24(%rdx)
	call	_ZNSo9_M_insertIdEERSoT_
	movl	$1, %r8d
	movq	%rax, %rcx
	movq	(%rax), %rax
	movq	-24(%rax), %rdx
	addq	%rcx, %rdx
	movl	24(%rdx), %eax
	andl	$-261, %eax
	orl	$4, %eax
	movl	%eax, 24(%rdx)
	leaq	.LC4(%rip), %rdx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	16(%rdi), %rax
	movq	8(%rdi), %rcx
	movl	(%rax), %edx
	call	_ZNSolsEi
	movb	$44, 47(%rsp)
	movq	%rax, %rdi
	movq	(%rax), %rax
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	je	.L314
	movq	%rdi, %rcx
	leaq	47(%rsp), %rdx
	movl	$1, %r8d
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
.L315:
	movq	%rdi, %rcx
	movl	%ebp, %edx
	call	_ZNSolsEi
	movb	$44, 47(%rsp)
	movq	%rax, %rdi
	movq	(%rax), %rax
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	je	.L316
	movq	%rdi, %rcx
	leaq	47(%rsp), %rdx
	movl	$1, %r8d
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
.L317:
	movq	(%rsi), %rdx
	movq	8(%rsi), %r8
	movq	%rdi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movb	$44, 47(%rsp)
	movq	%rax, %rsi
	movq	(%rax), %rax
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rsi,%rax)
	je	.L318
	movq	%rsi, %rcx
	leaq	47(%rsp), %rdx
	movl	$1, %r8d
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rsi
.L319:
	vmovsd	(%rbx), %xmm1
	movq	%rsi, %rcx
	call	_ZNSo9_M_insertIdEERSoT_
	movb	$44, 47(%rsp)
	movq	%rax, %rsi
	movq	(%rax), %rax
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rsi,%rax)
	je	.L320
	movq	%rsi, %rcx
	leaq	47(%rsp), %rdx
	movl	$1, %r8d
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rsi
.L321:
	movq	%rsi, %rcx
	vmovapd	%xmm6, %xmm1
	call	_ZNSo9_M_insertIdEERSoT_
	movb	$44, 47(%rsp)
	movq	%rax, %rsi
	movq	(%rax), %rax
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rsi,%rax)
	je	.L322
	movq	%rsi, %rcx
	leaq	47(%rsp), %rdx
	movl	$1, %r8d
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rsi
.L323:
	vmovsd	8(%rbx), %xmm1
	movq	%rsi, %rcx
	call	_ZNSo9_M_insertIdEERSoT_
	movb	$10, 47(%rsp)
	movq	(%rax), %rdx
	movq	-24(%rdx), %rdx
	cmpq	$0, 16(%rax,%rdx)
	je	.L324
	leaq	47(%rsp), %rdx
	movl	$1, %r8d
	movq	%rax, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	nop
.L326:
	vmovups	48(%rsp), %xmm6
	addq	$72, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	ret
	.p2align 4
	.p2align 3
.L314:
	movl	$44, %edx
	movq	%rdi, %rcx
	call	_ZNSo3putEc
	jmp	.L315
	.p2align 4
	.p2align 3
.L324:
	movl	$10, %edx
	movq	%rax, %rcx
	call	_ZNSo3putEc
	jmp	.L326
	.p2align 4
	.p2align 3
.L322:
	movl	$44, %edx
	movq	%rsi, %rcx
	call	_ZNSo3putEc
	jmp	.L323
	.p2align 4
	.p2align 3
.L320:
	movl	$44, %edx
	movq	%rsi, %rcx
	call	_ZNSo3putEc
	jmp	.L321
	.p2align 4
	.p2align 3
.L318:
	movl	$44, %edx
	movq	%rsi, %rcx
	call	_ZNSo3putEc
	jmp	.L319
	.p2align 4
	.p2align 3
.L316:
	movl	$44, %edx
	movq	%rdi, %rcx
	call	_ZNSo3putEc
	jmp	.L317
	.seh_endproc
	.p2align 4
	.def	_ZL18run_serial_wrapperR6Matrixib;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZL18run_serial_wrapperR6Matrixib
_ZL18run_serial_wrapperR6Matrixib:
.LFB11939:
	pushq	%r15
	.seh_pushreg	%r15
	pushq	%r14
	.seh_pushreg	%r14
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$72, %rsp
	.seh_stackalloc	72
	.seh_endprologue
	movl	(%rcx), %ebp
	movq	%rcx, %r10
	movl	%ebp, %r14d
	testl	%ebp, %ebp
	jle	.L389
	vmovsd	.LC3(%rip), %xmm16
	movq	$1, 16(%rsp)
	xorl	%r9d, %r9d
	.p2align 4
	.p2align 3
.L356:
	movq	16(%rsp), %rdi
	movq	%r9, %rax
	movq	8(%r10), %r13
	incq	%r9
	movl	%edi, 24(%rsp)
	movl	%edi, 44(%rsp)
	testb	%r8b, %r8b
	je	.L329
	movslq	4(%r10), %rdx
	leaq	1(%rdx), %rcx
	movq	%rdx, %r11
	imulq	%rax, %rcx
	leaq	0(%r13,%rcx,8), %rbx
	leal	-3(%rbp), %ecx
	vmovsd	(%rbx), %xmm3
	vbroadcastsd	%xmm3, %ymm2
	cmpl	%edi, %ecx
	jle	.L357
	subl	$5, %ebp
	vmovapd	%ymm2, %ymm1
	subl	%eax, %ebp
	movl	%ebp, %ecx
	shrl	$2, %ecx
	leal	0(,%rcx,4), %ecx
	leaq	5(%rax,%rcx), %r11
	movq	%rdi, %rcx
	.p2align 6
	.p2align 4
	.p2align 3
.L331:
	imulq	%rax, %rdx
	addq	%rcx, %rdx
	addq	$4, %rcx
	vmovupd	0(%r13,%rdx,8), %ymm0
	vdivpd	%ymm1, %ymm0, %ymm0
	vmovupd	%ymm0, 0(%r13,%rdx,8)
	movq	8(%r10), %r13
	movslq	4(%r10), %rdx
	cmpq	%rcx, %r11
	jne	.L331
	movl	24(%rsp), %esi
	andl	$-4, %ebp
	movslq	%edx, %r11
	leaq	1(%r11), %rdx
	imulq	%rax, %rdx
	leal	4(%rsi,%rbp), %ecx
	movl	(%r10), %ebp
	leaq	0(%r13,%rdx,8), %rbx
.L330:
	cmpl	%ecx, %r14d
	jle	.L332
	subl	%ecx, %r14d
	imulq	%rax, %r11
	cmpl	$1, %r14d
	je	.L333
	movl	%ecx, %edx
	addq	%r11, %rdx
	vmovupd	0(%r13,%rdx,8), %xmm0
	vdivpd	%xmm2, %xmm0, %xmm0
	vmovupd	%xmm0, 0(%r13,%rdx,8)
	movl	%r14d, %edx
	andl	$-2, %edx
	andl	$1, %r14d
	je	.L332
	addl	%edx, %ecx
.L333:
	movslq	%ecx, %rdx
	addq	%r11, %rdx
	vmovsd	0(%r13,%rdx,8), %xmm0
	vdivsd	%xmm3, %xmm0, %xmm0
	vmovsd	%xmm0, 0(%r13,%rdx,8)
.L332:
	vmovsd	%xmm16, (%rbx)
	movl	%ebp, %r14d
.L334:
	movq	16(%rsp), %rcx
	movl	%ecx, 4(%rsp)
	cmpl	%ebp, %ecx
	jge	.L388
	testb	%r8b, %r8b
	je	.L360
	movl	$-5, %esi
	movl	44(%rsp), %edi
	movq	8(%r10), %r13
	movl	4(%r10), %edx
	subl	%eax, %esi
	movq	%r9, 32(%rsp)
	movb	%r8b, 160(%rsp)
	movl	%esi, 40(%rsp)
	.p2align 4
	.p2align 3
.L346:
	movslq	%edx, %r11
	movq	%rcx, %r8
	imulq	%r11, %r8
	movq	%r11, %r9
	leaq	(%rax,%r8), %rbx
	leaq	0(%r13,%rbx,8), %r15
	leal	-3(%rbp), %ebx
	vmovsd	(%r15), %xmm3
	vbroadcastsd	%xmm3, %ymm2
	cmpl	4(%rsp), %ebx
	jle	.L361
	addl	40(%rsp), %ebp
	movq	16(%rsp), %r8
	vmovapd	%ymm2, %ymm1
	movl	%ebp, %edx
	shrl	$2, %edx
	leal	0(,%rdx,4), %edx
	leaq	5(%rax,%rdx), %r9
	.p2align 6
	.p2align 4
	.p2align 3
.L343:
	movq	%rcx, %rdx
	imulq	%r11, %rdx
	imulq	%rax, %r11
	addq	%r8, %rdx
	addq	%r8, %r11
	addq	$4, %r8
	vmovupd	0(%r13,%r11,8), %ymm0
	vfnmadd213pd	0(%r13,%rdx,8), %ymm1, %ymm0
	vmovupd	%ymm0, 0(%r13,%rdx,8)
	movq	8(%r10), %r13
	movslq	4(%r10), %r11
	cmpq	%r8, %r9
	jne	.L343
	movl	24(%rsp), %esi
	movslq	%r11d, %r9
	andl	$-4, %ebp
	movq	%rcx, %r8
	imulq	%r9, %r8
	movq	%r9, %rdx
	leaq	(%rax,%r8), %rbx
	leal	4(%rsi,%rbp), %r11d
	movl	(%r10), %ebp
	leaq	0(%r13,%rbx,8), %r15
.L342:
	cmpl	%r14d, %r11d
	jge	.L344
	imulq	%rax, %r9
	movl	%r14d, %r12d
	movl	%r11d, %esi
	subl	%r11d, %r12d
	leal	-1(%r12), %ebx
	movq	%r9, 8(%rsp)
	cmpl	$1, %ebx
	jbe	.L345
	leaq	(%rsi,%r8), %rbx
	vmovq	%rbx, %xmm5
	movq	8(%rsp), %rbx
	addq	%rsi, %rbx
	vmovq	%rbx, %xmm4
	leaq	-1(%r8,%rsi), %rbx
	vmovq	%xmm4, %r9
	subq	%r9, %rbx
	salq	$3, %rbx
	je	.L345
	vmovq	%xmm5, %rsi
	leaq	0(%r13,%rsi,8), %rbx
	vmovupd	(%rbx), %xmm5
	vfnmadd132pd	0(%r13,%r9,8), %xmm5, %xmm2
	vmovupd	%xmm2, (%rbx)
	movl	%r12d, %ebx
	andl	$-2, %ebx
	andl	$1, %r12d
	je	.L344
	addl	%r11d, %ebx
	movslq	%ebx, %rbx
	addq	%rbx, %r8
	addq	8(%rsp), %rbx
	vmovsd	0(%r13,%r8,8), %xmm2
	vfnmadd132sd	0(%r13,%rbx,8), %xmm2, %xmm3
	vmovsd	%xmm3, 0(%r13,%r8,8)
.L344:
	incl	%edi
	movq	$0x000000000, (%r15)
	movl	%ebp, %r14d
	incq	%rcx
	cmpl	%ebp, %edi
	jl	.L346
	movq	32(%rsp), %r9
	movzbl	160(%rsp), %r8d
.L347:
	incq	16(%rsp)
	cmpl	%r9d, %ebp
	jg	.L356
.L388:
	vzeroupper
.L389:
	addq	$72, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.p2align 4
	.p2align 3
.L345:
	movq	8(%rsp), %r9
	leaq	(%rsi,%r8), %rbx
	addq	%r9, %rsi
	vmovsd	0(%r13,%rsi,8), %xmm2
	vfnmadd213sd	0(%r13,%rbx,8), %xmm3, %xmm2
	vmovsd	%xmm2, 0(%r13,%rbx,8)
	leal	1(%r11), %ebx
	cmpl	%ebx, %r14d
	jle	.L344
	leaq	(%rbx,%r8), %rsi
	addq	%r9, %rbx
	addl	$2, %r11d
	vmovsd	0(%r13,%rbx,8), %xmm2
	vfnmadd213sd	0(%r13,%rsi,8), %xmm3, %xmm2
	vmovsd	%xmm2, 0(%r13,%rsi,8)
	cmpl	%r11d, %r14d
	jle	.L344
	addq	%r11, %r8
	addq	%r9, %r11
	vmovsd	0(%r13,%r8,8), %xmm4
	vfnmadd132sd	0(%r13,%r11,8), %xmm4, %xmm3
	vmovsd	%xmm3, 0(%r13,%r8,8)
	jmp	.L344
	.p2align 4
	.p2align 3
.L329:
	movslq	4(%r10), %r11
	leaq	1(%r11), %rdx
	imulq	%rax, %rdx
	leaq	0(%r13,%rdx,8), %r12
	cmpl	16(%rsp), %ebp
	jle	.L335
	vmovsd	(%r12), %xmm4
	imulq	%rax, %r11
	movl	%ebp, %ecx
	subl	%eax, %ecx
	leal	-2(%rcx), %edx
	vbroadcastsd	%xmm4, %zmm2
	cmpl	$6, %edx
	jbe	.L358
	leal	-1(%rcx), %edi
	leaq	(%r11,%r9), %rdx
	vmovapd	%zmm2, %zmm1
	movl	%edi, %esi
	leaq	0(%r13,%rdx,8), %rdx
	shrl	$3, %esi
	movl	%esi, %ebx
	salq	$6, %rbx
	addq	%rdx, %rbx
	.p2align 5
	.p2align 4
	.p2align 3
.L337:
	vmovupd	(%rdx), %zmm0
	addq	$64, %rdx
	vdivpd	%zmm1, %zmm0, %zmm0
	vmovupd	%zmm0, -64(%rdx)
	cmpq	%rdx, %rbx
	jne	.L337
	leal	0(,%rsi,8), %edx
	cmpl	%edx, %edi
	je	.L338
	movl	44(%rsp), %esi
	subl	%edx, %ecx
	leal	(%rdx,%rsi), %ebx
	leal	-2(%rcx), %esi
	cmpl	$2, %esi
	jbe	.L359
.L391:
	movl	%edx, %esi
	leal	-1(%rcx), %edi
	addq	%r11, %rsi
	addq	%r9, %rsi
	vmovupd	0(%r13,%rsi,8), %ymm0
	vdivpd	%ymm2, %ymm0, %ymm0
	vmovupd	%ymm0, 0(%r13,%rsi,8)
	movl	%edi, %esi
	andl	$-4, %esi
	andl	$3, %edi
	je	.L338
	addl	%esi, %ebx
.L339:
	subl	%esi, %ecx
	cmpl	$2, %ecx
	je	.L340
	addl	%esi, %edx
	decl	%ecx
	movl	%edx, %edx
	addq	%r11, %rdx
	addq	%r9, %rdx
	vmovupd	0(%r13,%rdx,8), %xmm0
	vdivpd	%xmm2, %xmm0, %xmm0
	vmovupd	%xmm0, 0(%r13,%rdx,8)
	movl	%ecx, %edx
	andl	$-2, %edx
	andl	$1, %ecx
	je	.L338
	addl	%edx, %ebx
.L340:
	movslq	%ebx, %rdx
	addq	%r11, %rdx
	vmovsd	0(%r13,%rdx,8), %xmm0
	vdivsd	%xmm4, %xmm0, %xmm0
	vmovsd	%xmm0, 0(%r13,%rdx,8)
.L338:
	movl	%ebp, %r14d
.L335:
	vmovsd	%xmm16, (%r12)
	jmp	.L334
	.p2align 4
	.p2align 3
.L361:
	movl	44(%rsp), %r11d
	jmp	.L342
	.p2align 4
	.p2align 3
.L360:
	movslq	4(%r10), %rdi
	movq	%rcx, %rsi
	movq	8(%r10), %r13
	movl	44(%rsp), %ebx
	movq	%r9, 56(%rsp)
	movq	%r10, 144(%rsp)
	movb	%r8b, 160(%rsp)
	movq	%rax, 32(%rsp)
	movq	%rdi, %rcx
	vmovq	%rdi, %xmm17
	imulq	%rax, %rcx
	leaq	(%rax,%rcx), %rdi
	movq	%rcx, 24(%rsp)
	leaq	1(%rax,%rcx), %rdx
	vmovq	%rdi, %xmm18
	movl	%ebp, %edi
	subl	%eax, %edi
	leaq	0(%r13,%rdx,8), %rax
	leal	-1(%rdi), %r12d
	movl	%edi, 40(%rsp)
	movl	%r12d, %edi
	movl	%r12d, 48(%rsp)
	andl	$-8, %r12d
	shrl	$3, %edi
	movl	%edi, 52(%rsp)
	.p2align 4
	.p2align 3
.L341:
	movq	32(%rsp), %rdi
	vmovq	%xmm17, %r8
	imulq	%rsi, %r8
	leaq	(%rdi,%r8), %r10
	leaq	0(,%r10,8), %rcx
	leaq	0(%r13,%rcx), %r11
	cmpl	%ebp, 4(%rsp)
	jge	.L348
	vmovsd	(%r11), %xmm4
	movq	%r8, %rdx
	subq	24(%rsp), %rdx
	leaq	-8(,%rdx,8), %rdx
	vbroadcastsd	%xmm4, %zmm5
	cmpq	$48, %rdx
	jbe	.L349
	movl	40(%rsp), %edi
	leal	-2(%rdi), %edx
	cmpl	$6, %edx
	jbe	.L362
	leaq	8(%r13,%rcx), %r9
	movl	52(%rsp), %ecx
	vmovapd	%zmm5, %zmm1
	xorl	%edx, %edx
	salq	$6, %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L351:
	vmovupd	(%rax,%rdx), %zmm0
	vfnmadd213pd	(%r9,%rdx), %zmm1, %zmm0
	vmovupd	%zmm0, (%r9,%rdx)
	addq	$64, %rdx
	cmpq	%rcx, %rdx
	jne	.L351
	movl	%r12d, %edi
	cmpl	48(%rsp), %r12d
	je	.L352
	movl	44(%rsp), %ecx
	movl	40(%rsp), %edx
	addl	%r12d, %ecx
	subl	%edi, %edx
	movl	%ecx, 8(%rsp)
	leal	-2(%rdx), %ecx
	cmpl	$2, %ecx
	jbe	.L363
.L390:
	movl	%edi, %r15d
	vmovq	%xmm18, %r9
	vmovapd	%ymm5, %ymm0
	leal	-1(%rdx), %r14d
	leaq	1(%r15,%r10), %rcx
	leaq	1(%r15,%r9), %r15
	vmovupd	0(%r13,%rcx,8), %ymm3
	vfnmadd132pd	0(%r13,%r15,8), %ymm3, %ymm0
	vmovupd	%ymm0, 0(%r13,%rcx,8)
	movl	%r14d, %ecx
	andl	$-4, %ecx
	andl	$3, %r14d
	je	.L352
	addl	%ecx, 8(%rsp)
.L353:
	subl	%ecx, %edx
	cmpl	$2, %edx
	je	.L354
	addl	%edi, %ecx
	vmovq	%xmm18, %rdi
	decl	%edx
	movl	%ecx, %ecx
	leaq	1(%r10,%rcx), %r10
	leaq	1(%rcx,%rdi), %rcx
	vmovupd	0(%r13,%r10,8), %xmm3
	vfnmadd132pd	0(%r13,%rcx,8), %xmm3, %xmm5
	movl	%edx, %ecx
	andl	$-2, %ecx
	andl	$1, %edx
	vmovupd	%xmm5, 0(%r13,%r10,8)
	je	.L352
	addl	%ecx, 8(%rsp)
.L354:
	movslq	8(%rsp), %r9
	addq	%r9, %r8
	addq	24(%rsp), %r9
	vmovsd	0(%r13,%r8,8), %xmm3
	vfnmadd132sd	0(%r13,%r9,8), %xmm3, %xmm4
	vmovsd	%xmm4, 0(%r13,%r8,8)
.L352:
	movl	%ebp, %r14d
.L348:
	incl	%ebx
	movq	$0x000000000, (%r11)
	incq	%rsi
	cmpl	%ebx, %ebp
	jg	.L341
	movq	56(%rsp), %r9
	movq	144(%rsp), %r10
	movzbl	160(%rsp), %r8d
	jmp	.L347
	.p2align 4
	.p2align 3
.L349:
	movl	$-2, %ecx
	subl	32(%rsp), %ecx
	movq	%r11, %rdx
	addl	%ebp, %ecx
	movl	%ecx, %ecx
	addq	%r10, %rcx
	leaq	8(%r13,%rcx,8), %r9
	movq	24(%rsp), %rcx
	subq	%r8, %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L355:
	vmovsd	8(%rdx,%rcx,8), %xmm0
	vfnmadd213sd	8(%rdx), %xmm4, %xmm0
	addq	$8, %rdx
	vmovsd	%xmm0, (%rdx)
	cmpq	%r9, %rdx
	jne	.L355
	jmp	.L352
.L362:
	movl	44(%rsp), %edi
	movl	40(%rsp), %edx
	movl	%edi, 8(%rsp)
	xorl	%edi, %edi
	subl	%edi, %edx
	leal	-2(%rdx), %ecx
	cmpl	$2, %ecx
	ja	.L390
.L363:
	xorl	%ecx, %ecx
	jmp	.L353
.L357:
	movl	16(%rsp), %ecx
	jmp	.L330
.L358:
	xorl	%edx, %edx
	movl	16(%rsp), %ebx
	subl	%edx, %ecx
	leal	-2(%rcx), %esi
	cmpl	$2, %esi
	ja	.L391
.L359:
	xorl	%esi, %esi
	jmp	.L339
	.seh_endproc
	.section	.text$_ZZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PyS9_EN11_Save_errnoD1Ev,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PyS9_EN11_Save_errnoD1Ev
	.def	_ZZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PyS9_EN11_Save_errnoD1Ev;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PyS9_EN11_Save_errnoD1Ev
_ZZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PyS9_EN11_Save_errnoD1Ev:
.LFB12053:
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$48, %rsp
	.seh_stackalloc	48
	.seh_endprologue
	movq	__imp__errno(%rip), %rbx
	movq	%rcx, 64(%rsp)
	call	*%rbx
	movl	(%rax), %eax
	testl	%eax, %eax
	je	.L395
	addq	$48, %rsp
	popq	%rbx
	ret
	.p2align 4
	.p2align 3
.L395:
	movq	64(%rsp), %rax
	movl	(%rax), %edx
	movl	%edx, 44(%rsp)
	call	*%rbx
	movl	44(%rsp), %edx
	movl	%edx, (%rax)
	addq	$48, %rsp
	popq	%rbx
	ret
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA12053:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE12053-.LLSDACSB12053
.LLSDACSB12053:
.LLSDACSE12053:
	.section	.text$_ZZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PyS9_EN11_Save_errnoD1Ev,"x"
	.linkonce discard
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC5:
	.ascii "basic_string: construction from null is not valid\0"
.LC6:
	.ascii "stoi\0"
.LC7:
	.ascii "vector::_M_realloc_append\0"
	.text
	.p2align 4
	.def	_ZL14parse_int_listRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZL14parse_int_listRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
_ZL14parse_int_listRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
.LFB11882:
	pushq	%r15
	.seh_pushreg	%r15
	pushq	%r14
	.seh_pushreg	%r14
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$632, %rsp
	.seh_stackalloc	632
	vmovups	%xmm6, 592(%rsp)
	.seh_savexmm	%xmm6, 592
	vmovups	%xmm7, 608(%rsp)
	.seh_savexmm	%xmm7, 608
	.seh_endprologue
	movq	.refptr._ZTVNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEE(%rip), %rbp
	movq	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	movq	$0, (%rcx)
	movq	%rcx, %rdi
	movq	$0, 8(%rcx)
	movq	$0, 16(%rcx)
	movb	$0, 176(%rsp)
	leaq	320(%rsp), %rcx
	movq	$0, 168(%rsp)
	movq	%rdx, %rsi
	leaq	64(%rbp), %rbx
	addq	$16, %rax
	vmovq	%rbx, %xmm0
	leaq	192(%rsp), %rbx
	vpinsrq	$1, %rax, %xmm0, %xmm0
	leaq	176(%rsp), %rax
	vmovdqa	%xmm0, %xmm0
	movq	%rax, 160(%rsp)
	vmovdqa	%ymm0, %ymm1
	vmovdqu64	%zmm1, 32(%rsp)
	vzeroupper
	call	_ZNSt8ios_baseC2Ev
	movq	.refptr._ZTTNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEE(%rip), %r14
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	movw	$0, 544(%rsp)
	vpxor	%xmm0, %xmm0, %xmm0
	movq	$0, 536(%rsp)
	xorl	%edx, %edx
	vmovdqu	%ymm0, 552(%rsp)
	movq	16(%r14), %r12
	addq	$16, %rax
	movq	24(%r14), %rcx
	movq	%rax, 320(%rsp)
	movq	-24(%r12), %rax
	movq	%r12, 192(%rsp)
	movq	%rcx, 104(%rsp)
	movq	%rcx, 192(%rsp,%rax)
	movq	$0, 200(%rsp)
	movq	-24(%r12), %rcx
	addq	%rbx, %rcx
	vzeroupper
.LEHB11:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E
.LEHE11:
	movq	32(%r14), %r13
	xorl	%edx, %edx
	movq	-24(%r13), %rax
	movq	%r13, 208(%rsp)
	leaq	208(%rsp,%rax), %rcx
	movq	40(%r14), %rax
	movq	%rax, (%rcx)
	movq	%rax, 112(%rsp)
.LEHB12:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E
.LEHE12:
	movq	8(%r14), %r15
	vmovdqu64	32(%rsp), %zmm1
	movq	48(%r14), %rcx
	movq	-24(%r15), %rax
	movq	%rcx, 120(%rsp)
	movq	%rcx, 192(%rsp,%rax)
	leaq	24(%rbp), %rax
	vmovdqu64	%zmm1, 208(%rsp)
	leaq	272(%rsp), %rcx
	movq	%rax, 192(%rsp)
	leaq	104(%rbp), %rax
	movq	%rax, 320(%rsp)
	vzeroupper
	call	_ZNSt6localeC1Ev
	movq	.refptr._ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE(%rip), %rax
	movq	8(%rsi), %r14
	movq	(%rsi), %rsi
	movl	$0, 280(%rsp)
	addq	$16, %rax
	movq	%rax, 216(%rsp)
	leaq	304(%rsp), %rax
	movq	%rax, 288(%rsp)
	testq	%rsi, %rsi
	jne	.L399
	testq	%r14, %r14
	jne	.L454
.L399:
	movq	%r14, 152(%rsp)
	cmpq	$15, %r14
	ja	.L455
	cmpq	$1, %r14
	jne	.L404
	movzbl	(%rsi), %eax
	movb	%al, 304(%rsp)
.L405:
	leaq	304(%rsp), %rax
.L406:
	movb	$0, (%rax,%r14)
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	leaq	216(%rsp), %rcx
	movq	288(%rsp), %rdx
	movq	%r14, 296(%rsp)
	movl	$24, 280(%rsp)
.LEHB13:
	call	_ZNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEE7_M_syncEPcyy
.LEHE13:
	leaq	216(%rsp), %rdx
	leaq	320(%rsp), %rcx
.LEHB14:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E
.LEHE14:
	leaq	160(%rsp), %rsi
	jmp	.L414
	.p2align 4
	.p2align 3
.L426:
	cmpq	$0, 168(%rsp)
	jne	.L456
.L414:
	movl	$44, %r8d
	movq	%rsi, %rdx
	movq	%rbx, %rcx
.LEHB15:
	call	_ZSt7getlineIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EES4_
	movq	(%rax), %rdx
	movq	-24(%rdx), %rdx
	testb	$5, 32(%rax,%rdx)
	je	.L426
	movq	288(%rsp), %rcx
	leaq	24(%rbp), %rax
	movq	%rax, 192(%rsp)
	leaq	104(%rbp), %rax
	addq	$64, %rbp
	movq	%rax, 320(%rsp)
	leaq	304(%rsp), %rax
	movq	%rbp, 208(%rsp)
	cmpq	%rax, %rcx
	je	.L427
	movq	304(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L427:
	movq	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	leaq	272(%rsp), %rcx
	addq	$16, %rax
	movq	%rax, 216(%rsp)
	call	_ZNSt6localeD1Ev
	movq	-24(%r15), %rax
	movq	120(%rsp), %rbx
	movq	104(%rsp), %rsi
	leaq	320(%rsp), %rcx
	movq	%rbx, 192(%rsp,%rax)
	movq	-24(%r13), %rax
	movq	112(%rsp), %rbx
	movq	%r13, 208(%rsp)
	movq	%rbx, 208(%rsp,%rax)
	movq	-24(%r12), %rax
	movq	%r12, 192(%rsp)
	movq	%rsi, 192(%rsp,%rax)
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	movq	$0, 200(%rsp)
	addq	$16, %rax
	movq	%rax, 320(%rsp)
	call	_ZNSt8ios_baseD2Ev
	movq	160(%rsp), %rcx
	leaq	176(%rsp), %rax
	cmpq	%rax, %rcx
	je	.L396
	movq	176(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
	nop
.L396:
	vmovups	592(%rsp), %xmm6
	vmovups	608(%rsp), %xmm7
	movq	%rdi, %rax
	addq	$632, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.p2align 4
	.p2align 3
.L404:
	testq	%r14, %r14
	je	.L405
	leaq	304(%rsp), %rcx
	jmp	.L403
	.p2align 4
	.p2align 3
.L456:
	movq	160(%rsp), %rax
	movq	__imp__errno(%rip), %r14
	movq	%rax, 32(%rsp)
	call	*%r14
	movl	(%rax), %edx
	movl	%edx, 148(%rsp)
	vmovd	%edx, %xmm7
	call	*%r14
.LEHE15:
	movl	$0, (%rax)
	movq	32(%rsp), %rcx
	leaq	152(%rsp), %rdx
	movl	$10, %r8d
	call	strtol
	vmovd	%eax, %xmm6
	movq	32(%rsp), %rax
	cmpq	152(%rsp), %rax
	je	.L457
.LEHB16:
	call	*%r14
.LEHE16:
	cmpl	$34, (%rax)
	je	.L458
	call	*%r14
	movl	(%rax), %eax
	testl	%eax, %eax
	je	.L459
	movq	8(%rdi), %rax
	movq	16(%rdi), %r9
	cmpq	%r9, %rax
	je	.L460
.L418:
	vmovd	%xmm6, (%rax)
	addq	$4, %rax
	movq	%rax, 8(%rdi)
	jmp	.L414
	.p2align 4
	.p2align 3
.L455:
	leaq	152(%rsp), %rdx
	leaq	288(%rsp), %rcx
	xorl	%r8d, %r8d
.LEHB17:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE17:
	movq	%rax, 288(%rsp)
	movq	%rax, %rcx
	movq	152(%rsp), %rax
	movq	%rax, 304(%rsp)
.L403:
	movq	%r14, %r8
	movq	%rsi, %rdx
	call	memcpy
	movq	152(%rsp), %r14
	movq	288(%rsp), %rax
	jmp	.L406
	.p2align 4
	.p2align 3
.L459:
	call	*%r14
	movq	16(%rdi), %r9
	vmovd	%xmm7, (%rax)
	movq	8(%rdi), %rax
	cmpq	%r9, %rax
	jne	.L418
.L460:
	movq	(%rdi), %r11
	subq	%r11, %rax
	movq	%rax, %rdx
	movq	%rax, %r8
	movabsq	$2305843009213693951, %rax
	sarq	$2, %rdx
	cmpq	%rax, %rdx
	je	.L461
	testq	%rdx, %rdx
	movl	$1, %eax
	movq	%r8, 136(%rsp)
	movq	%r11, 128(%rsp)
	cmovne	%rdx, %rax
	movq	%r9, 32(%rsp)
	addq	%rdx, %rax
	movabsq	$2305843009213693951, %rdx
	cmpq	%rdx, %rax
	cmova	%rdx, %rax
	leaq	0(,%rax,4), %rcx
	leaq	0(,%rax,4), %r14
.LEHB18:
	call	_Znwy
	movq	136(%rsp), %r8
	movq	32(%rsp), %r9
	movq	%rax, %r10
	movq	128(%rsp), %r11
	testq	%r8, %r8
	vmovd	%xmm6, (%rax,%r8)
	je	.L424
	movq	%r11, %rdx
	movq	%rax, %rcx
	movq	%r9, 136(%rsp)
	movq	%r8, 128(%rsp)
	movq	%r11, 32(%rsp)
	call	memcpy
	movq	136(%rsp), %r9
	movq	128(%rsp), %r8
	movq	32(%rsp), %r11
	movq	%rax, %r10
.L424:
	leaq	4(%r10,%r8), %rax
	testq	%r11, %r11
	je	.L425
	movq	%r9, %rdx
	movq	%r11, %rcx
	movq	%r10, 128(%rsp)
	movq	%rax, 32(%rsp)
	subq	%r11, %rdx
	call	_ZdlPvy
	movq	128(%rsp), %r10
	movq	32(%rsp), %rax
.L425:
	movq	%r10, (%rdi)
	addq	%r14, %r10
	movq	%rax, 8(%rdi)
	movq	%r10, 16(%rdi)
	jmp	.L414
.L461:
	leaq	.LC7(%rip), %rcx
	call	_ZSt20__throw_length_errorPKc
.LEHE18:
.L435:
	movq	%rax, %rbx
	vzeroupper
.L453:
	movq	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	leaq	272(%rsp), %rcx
	addq	$16, %rax
	movq	%rax, 216(%rsp)
	call	_ZNSt6localeD1Ev
	movq	-24(%r15), %rax
	movq	120(%rsp), %rsi
	xorl	%edx, %edx
	movq	%rsi, 192(%rsp,%rax)
	movq	-24(%r13), %rax
	movq	112(%rsp), %rsi
	movq	%r13, 208(%rsp)
	movq	%rsi, 208(%rsp,%rax)
	movq	-24(%r12), %rax
	movq	104(%rsp), %rsi
	movq	%r12, 192(%rsp)
	movq	%rsi, 192(%rsp,%rax)
	movq	%rdx, 200(%rsp)
	jmp	.L401
.L432:
	movq	%rax, %rbx
	vzeroupper
.L401:
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	leaq	320(%rsp), %rcx
	leaq	160(%rsp), %rsi
	addq	$16, %rax
	movq	%rax, 320(%rsp)
	call	_ZNSt8ios_baseD2Ev
.L413:
	movq	%rsi, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	(%rdi), %rcx
	testq	%rcx, %rcx
	je	.L429
	movq	16(%rdi), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L429:
	movq	%rbx, %rcx
.LEHB19:
	call	_Unwind_Resume
.LEHE19:
.L454:
	leaq	.LC5(%rip), %rcx
.LEHB20:
	call	_ZSt19__throw_logic_errorPKc
.LEHE20:
.L431:
	movq	%rax, %rbp
	vzeroupper
.L421:
	movq	%rbx, %rcx
	movq	%rbp, %rbx
	call	_ZNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEED1Ev
	jmp	.L413
.L458:
	leaq	.LC6(%rip), %rcx
.LEHB21:
	call	_ZSt20__throw_out_of_rangePKc
.L457:
	leaq	.LC6(%rip), %rcx
	call	_ZSt24__throw_invalid_argumentPKc
.LEHE21:
.L437:
	leaq	148(%rsp), %rcx
	movq	%rax, %rbp
	vzeroupper
	call	_ZZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PyS9_EN11_Save_errnoD1Ev
	jmp	.L421
.L436:
	leaq	288(%rsp), %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L453
.L433:
	movq	%rax, %rbx
	movq	.refptr._ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE(%rip), %rax
	leaq	288(%rsp), %rcx
	addq	$16, %rax
	movq	%rax, 216(%rsp)
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L453
.L434:
	movq	-24(%r12), %rdx
	movq	104(%rsp), %rbx
	xorl	%ecx, %ecx
	movq	%r12, 192(%rsp)
	movq	%rbx, 192(%rsp,%rdx)
	movq	%rcx, 200(%rsp)
	movq	%rax, %rbx
	vzeroupper
	jmp	.L401
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA11882:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE11882-.LLSDACSB11882
.LLSDACSB11882:
	.uleb128 .LEHB11-.LFB11882
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L432-.LFB11882
	.uleb128 0
	.uleb128 .LEHB12-.LFB11882
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L434-.LFB11882
	.uleb128 0
	.uleb128 .LEHB13-.LFB11882
	.uleb128 .LEHE13-.LEHB13
	.uleb128 .L436-.LFB11882
	.uleb128 0
	.uleb128 .LEHB14-.LFB11882
	.uleb128 .LEHE14-.LEHB14
	.uleb128 .L433-.LFB11882
	.uleb128 0
	.uleb128 .LEHB15-.LFB11882
	.uleb128 .LEHE15-.LEHB15
	.uleb128 .L431-.LFB11882
	.uleb128 0
	.uleb128 .LEHB16-.LFB11882
	.uleb128 .LEHE16-.LEHB16
	.uleb128 .L437-.LFB11882
	.uleb128 0
	.uleb128 .LEHB17-.LFB11882
	.uleb128 .LEHE17-.LEHB17
	.uleb128 .L435-.LFB11882
	.uleb128 0
	.uleb128 .LEHB18-.LFB11882
	.uleb128 .LEHE18-.LEHB18
	.uleb128 .L431-.LFB11882
	.uleb128 0
	.uleb128 .LEHB19-.LFB11882
	.uleb128 .LEHE19-.LEHB19
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB20-.LFB11882
	.uleb128 .LEHE20-.LEHB20
	.uleb128 .L435-.LFB11882
	.uleb128 0
	.uleb128 .LEHB21-.LFB11882
	.uleb128 .LEHE21-.LEHB21
	.uleb128 .L437-.LFB11882
	.uleb128 0
.LLSDACSE11882:
	.text
	.seh_endproc
	.section	.text$_ZNSt23mersenne_twister_engineIjLy32ELy624ELy397ELy31ELj2567483615ELy11ELj4294967295ELy7ELj2636928640ELy15ELj4022730752ELy18ELj1812433253EE11_M_gen_randEv,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZNSt23mersenne_twister_engineIjLy32ELy624ELy397ELy31ELj2567483615ELy11ELj4294967295ELy7ELj2636928640ELy15ELj4022730752ELy18ELj1812433253EE11_M_gen_randEv
	.def	_ZNSt23mersenne_twister_engineIjLy32ELy624ELy397ELy31ELj2567483615ELy11ELj4294967295ELy7ELj2636928640ELy15ELj4022730752ELy18ELj1812433253EE11_M_gen_randEv;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZNSt23mersenne_twister_engineIjLy32ELy624ELy397ELy31ELj2567483615ELy11ELj4294967295ELy7ELj2636928640ELy15ELj4022730752ELy18ELj1812433253EE11_M_gen_randEv
_ZNSt23mersenne_twister_engineIjLy32ELy624ELy397ELy31ELj2567483615ELy11ELj4294967295ELy7ELj2636928640ELy15ELj4022730752ELy18ELj1812433253EE11_M_gen_randEv:
.LFB12673:
	.seh_endprologue
	vpxor	%xmm2, %xmm2, %xmm2
	vpternlogd	$0xFF, %zmm2, %zmm2, %zmm2
	vpsrld	$1, %zmm2, %zmm4
	vpslld	$31, %zmm2, %zmm5
	vmovdqa32	%zmm5, %zmm0
	vpsrld	$31, %zmm2, %zmm2
	vpandd	4(%rcx), %zmm4, %zmm1
	movl	$-1727483681, %eax
	leaq	2444(%rcx), %rdx
	vpbroadcastd	%eax, %zmm3
	movl	$7, %eax
	kmovw	%eax, %k1
	leaq	908(%rcx), %rax
	vpternlogd	$236, (%rcx), %zmm1, %zmm0
	vpsrld	$1, %zmm0, %zmm1
	vpandd	%zmm2, %zmm0, %zmm0
	vpmulld	%zmm3, %zmm0, %zmm0
	vpternlogd	$150, 1588(%rcx), %zmm0, %zmm1
	vmovdqa32	%zmm5, %zmm0
	vmovdqu32	%zmm1, (%rcx)
	vpandd	68(%rcx), %zmm4, %zmm1
	vpternlogd	$236, 64(%rcx), %zmm1, %zmm0
	vpsrld	$1, %zmm0, %zmm1
	vpandd	%zmm2, %zmm0, %zmm0
	vpmulld	%zmm3, %zmm0, %zmm0
	vpternlogd	$150, 1652(%rcx), %zmm0, %zmm1
	vmovdqa32	%zmm4, %zmm0
	vmovdqu32	%zmm1, 64(%rcx)
	vpandd	128(%rcx), %zmm5, %zmm1
	vpternlogd	$236, 132(%rcx), %zmm1, %zmm0
	vpsrld	$1, %zmm0, %zmm1
	vpandd	%zmm2, %zmm0, %zmm0
	vpmulld	%zmm3, %zmm0, %zmm0
	vpternlogd	$150, 1716(%rcx), %zmm0, %zmm1
	vmovdqa32	%zmm4, %zmm0
	vmovdqu32	%zmm1, 128(%rcx)
	vpandd	192(%rcx), %zmm5, %zmm1
	vpternlogd	$236, 196(%rcx), %zmm1, %zmm0
	vpsrld	$1, %zmm0, %zmm1
	vpandd	%zmm2, %zmm0, %zmm0
	vpmulld	%zmm3, %zmm0, %zmm0
	vpternlogd	$150, 1780(%rcx), %zmm0, %zmm1
	vmovdqa32	%zmm4, %zmm0
	vmovdqu32	%zmm1, 192(%rcx)
	vpandd	256(%rcx), %zmm5, %zmm1
	vpternlogd	$236, 260(%rcx), %zmm1, %zmm0
	vpsrld	$1, %zmm0, %zmm1
	vpandd	%zmm2, %zmm0, %zmm0
	vpmulld	%zmm3, %zmm0, %zmm0
	vpternlogd	$150, 1844(%rcx), %zmm0, %zmm1
	vmovdqa32	%zmm5, %zmm0
	vmovdqu32	%zmm1, 256(%rcx)
	vpandd	324(%rcx), %zmm4, %zmm1
	vpternlogd	$236, 320(%rcx), %zmm1, %zmm0
	vpsrld	$1, %zmm0, %zmm1
	vpandd	%zmm2, %zmm0, %zmm0
	vpmulld	%zmm3, %zmm0, %zmm0
	vpternlogd	$150, 1908(%rcx), %zmm0, %zmm1
	vmovdqa32	%zmm5, %zmm0
	vmovdqu32	%zmm1, 320(%rcx)
	vpandd	388(%rcx), %zmm4, %zmm1
	vpternlogd	$236, 384(%rcx), %zmm1, %zmm0
	vpsrld	$1, %zmm0, %zmm1
	vpandd	%zmm2, %zmm0, %zmm0
	vpmulld	%zmm3, %zmm0, %zmm0
	vpternlogd	$150, 1972(%rcx), %zmm0, %zmm1
	vmovdqa32	%zmm5, %zmm0
	vmovdqu32	%zmm1, 384(%rcx)
	vpandd	452(%rcx), %zmm4, %zmm1
	vpternlogd	$236, 448(%rcx), %zmm1, %zmm0
	vpsrld	$1, %zmm0, %zmm1
	vpandd	%zmm2, %zmm0, %zmm0
	vpmulld	%zmm3, %zmm0, %zmm0
	vpternlogd	$150, 2036(%rcx), %zmm0, %zmm1
	vmovdqa32	%zmm5, %zmm0
	vmovdqu32	%zmm1, 448(%rcx)
	vpandd	516(%rcx), %zmm4, %zmm1
	vpternlogd	$236, 512(%rcx), %zmm1, %zmm0
	vpsrld	$1, %zmm0, %zmm1
	vpandd	%zmm2, %zmm0, %zmm0
	vpmulld	%zmm3, %zmm0, %zmm0
	vpternlogd	$150, 2100(%rcx), %zmm0, %zmm1
	vmovdqa32	%zmm5, %zmm0
	vmovdqu32	%zmm1, 512(%rcx)
	vpandd	580(%rcx), %zmm4, %zmm1
	vpternlogd	$236, 576(%rcx), %zmm1, %zmm0
	vpsrld	$1, %zmm0, %zmm1
	vpandd	%zmm2, %zmm0, %zmm0
	vpmulld	%zmm3, %zmm0, %zmm0
	vpternlogd	$150, 2164(%rcx), %zmm0, %zmm1
	vmovdqa32	%zmm5, %zmm0
	vmovdqu32	%zmm1, 576(%rcx)
	vpandd	644(%rcx), %zmm4, %zmm1
	vpternlogd	$236, 640(%rcx), %zmm1, %zmm0
	vpsrld	$1, %zmm0, %zmm1
	vpandd	%zmm2, %zmm0, %zmm0
	vpmulld	%zmm3, %zmm0, %zmm0
	vpternlogd	$150, 2228(%rcx), %zmm0, %zmm1
	vmovdqa32	%zmm5, %zmm0
	vmovdqu32	%zmm1, 640(%rcx)
	vpandd	708(%rcx), %zmm4, %zmm1
	vpternlogd	$236, 704(%rcx), %zmm1, %zmm0
	vpsrld	$1, %zmm0, %zmm1
	vpandd	%zmm2, %zmm0, %zmm0
	vpmulld	%zmm3, %zmm0, %zmm0
	vpternlogd	$150, 2292(%rcx), %zmm0, %zmm1
	vmovdqa32	%zmm5, %zmm0
	vmovdqu32	%zmm1, 704(%rcx)
	vpandd	772(%rcx), %zmm4, %zmm1
	vpternlogd	$236, 768(%rcx), %zmm1, %zmm0
	vpsrld	$1, %zmm0, %zmm1
	vpandd	%zmm2, %zmm0, %zmm0
	vpmulld	%zmm3, %zmm0, %zmm0
	vpternlogd	$150, 2356(%rcx), %zmm0, %zmm1
	vmovdqa32	%zmm5, %zmm0
	vmovdqu32	%zmm1, 768(%rcx)
	vpandd	836(%rcx), %zmm4, %zmm1
	vpternlogd	$236, 832(%rcx), %zmm1, %zmm0
	vpsrld	$1, %zmm0, %zmm1
	vpandd	%zmm2, %zmm0, %zmm0
	vpmulld	%zmm3, %zmm0, %zmm0
	vpternlogd	$150, 2420(%rcx), %zmm0, %zmm1
	vmovdqu32	900(%rcx), %zmm0{%k1}{z}
	vmovdqu32	%zmm1, 832(%rcx)
	vmovdqu32	896(%rcx), %zmm1{%k1}{z}
	vpandd	%zmm5, %zmm1, %zmm1
	vpternlogd	$234, %zmm1, %zmm4, %zmm0
	vmovdqu32	2484(%rcx), %zmm1{%k1}{z}
	vpsrld	$1, %zmm0, %zmm16
	vpandd	%zmm2, %zmm0, %zmm0
	vpmulld	%zmm3, %zmm0, %zmm0
	vpternlogd	$150, %zmm0, %zmm16, %zmm1
	vmovdqu32	%zmm1, 896(%rcx){%k1}
	.p2align 4
	.p2align 3
.L463:
	vpandd	4(%rax), %zmm4, %zmm1
	vmovdqa32	%zmm5, %zmm0
	addq	$64, %rax
	vpternlogd	$236, -64(%rax), %zmm1, %zmm0
	vpsrld	$1, %zmm0, %zmm1
	vpandd	%zmm2, %zmm0, %zmm0
	vpmulld	%zmm3, %zmm0, %zmm0
	vpternlogd	$150, -972(%rax), %zmm0, %zmm1
	vmovdqu32	%zmm1, -64(%rax)
	cmpq	%rax, %rdx
	jne	.L463
	movl	$4095, %eax
	movl	(%rcx), %edx
	kmovw	%eax, %k1
	vmovdqu32	2444(%rcx), %zmm1{%k1}{z}
	vmovdqu32	2448(%rcx), %zmm0{%k1}{z}
	andl	$2147483647, %edx
	vpandd	%zmm5, %zmm1, %zmm1
	vpternlogd	$234, %zmm1, %zmm4, %zmm0
	vmovdqu32	1536(%rcx), %zmm1{%k1}{z}
	vpsrld	$1, %zmm0, %zmm4
	vpandd	%zmm2, %zmm0, %zmm0
	vpmulld	%zmm3, %zmm0, %zmm0
	vpternlogd	$150, %zmm0, %zmm4, %zmm1
	vmovdqu32	%zmm1, 2444(%rcx){%k1}
	movq	$0, 2496(%rcx)
	movl	2492(%rcx), %eax
	andl	$-2147483648, %eax
	orl	%edx, %eax
	movl	%eax, %edx
	andl	$1, %eax
	shrl	%edx
	xorl	1584(%rcx), %edx
	negl	%eax
	andl	$-1727483681, %eax
	xorl	%edx, %eax
	movl	%eax, 2492(%rcx)
	vzeroupper
	ret
	.seh_endproc
	.section	.text$_ZNSt6vectorIdSaIdEE17_M_realloc_appendIJRKdEEEvDpOT_,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZNSt6vectorIdSaIdEE17_M_realloc_appendIJRKdEEEvDpOT_
	.def	_ZNSt6vectorIdSaIdEE17_M_realloc_appendIJRKdEEEvDpOT_;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZNSt6vectorIdSaIdEE17_M_realloc_appendIJRKdEEEvDpOT_
_ZNSt6vectorIdSaIdEE17_M_realloc_appendIJRKdEEEvDpOT_:
.LFB12729:
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$40, %rsp
	.seh_stackalloc	40
	.seh_endprologue
	movq	(%rcx), %r12
	movq	8(%rcx), %rbp
	movq	%rcx, %rsi
	movabsq	$1152921504606846975, %rax
	movq	%rdx, %r13
	subq	%r12, %rbp
	movq	%rbp, %rcx
	sarq	$3, %rcx
	cmpq	%rax, %rcx
	je	.L475
	testq	%rcx, %rcx
	movl	$1, %eax
	movabsq	$1152921504606846975, %rdx
	cmovne	%rcx, %rax
	addq	%rcx, %rax
	cmpq	%rdx, %rax
	cmova	%rdx, %rax
	leaq	0(,%rax,8), %rbx
	movq	%rbx, %rcx
	call	_Znwy
	vmovsd	0(%r13), %xmm0
	movq	%rax, %rdi
	vmovsd	%xmm0, (%rax,%rbp)
	testq	%rbp, %rbp
	je	.L467
	movq	%rbp, %r8
	movq	%r12, %rdx
	movq	%rax, %rcx
	call	memcpy
.L467:
	leaq	8(%rdi,%rbp), %rbp
	testq	%r12, %r12
	je	.L468
	movq	16(%rsi), %rdx
	movq	%r12, %rcx
	subq	%r12, %rdx
	call	_ZdlPvy
.L468:
	movq	%rdi, (%rsi)
	addq	%rbx, %rdi
	movq	%rbp, 8(%rsi)
	movq	%rdi, 16(%rsi)
	addq	$40, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
.L475:
	leaq	.LC7(%rip), %rcx
	call	_ZSt20__throw_length_errorPKc
	nop
	.seh_endproc
	.text
	.p2align 4
	.def	_ZL9benchmarkRK6MatrixS1_PFvRS_ibEibi.constprop.0;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZL9benchmarkRK6MatrixS1_PFvRS_ibEibi.constprop.0
_ZL9benchmarkRK6MatrixS1_PFvRS_ibEibi.constprop.0:
.LFB13251:
	pushq	%r15
	.seh_pushreg	%r15
	pushq	%r14
	.seh_pushreg	%r14
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$168, %rsp
	.seh_stackalloc	168
	vmovups	%xmm6, 128(%rsp)
	.seh_savexmm	%xmm6, 128
	vmovups	%xmm7, 144(%rsp)
	.seh_savexmm	%xmm7, 144
	.seh_endprologue
	movl	280(%rsp), %ebp
	movq	%rcx, 240(%rsp)
	movq	%r8, 256(%rsp)
	movq	%rdx, %rdi
	movl	%r9d, 264(%rsp)
	testl	%ebp, %ebp
	jle	.L538
	movq	__imp__aligned_free(%rip), %rax
	vmovsd	.LC12(%rip), %xmm6
	movq	$0, 40(%rsp)
	vxorps	%xmm7, %xmm7, %xmm7
	movl	$0, 52(%rsp)
	xorl	%r13d, %r13d
	xorl	%r12d, %r12d
	xorl	%ebx, %ebx
	xorl	%r14d, %r14d
	xorl	%esi, %esi
	movq	%rax, 56(%rsp)
	jmp	.L477
	.p2align 4
	.p2align 3
.L542:
	leal	-1(%rbp), %eax
	vmovsd	%xmm0, (%rbx)
	addq	$8, %rbx
	cmpl	%esi, %eax
	je	.L539
.L485:
	movq	88(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L486
	call	*__imp__aligned_free(%rip)
.L486:
	incl	%esi
	cmpl	%esi, %ebp
	je	.L540
.L477:
	vmovq	(%rdi), %xmm0
	movl	$32, %edx
	vmovd	%xmm0, %ecx
	vpextrd	$1, %xmm0, %eax
	movslq	%ecx, %rcx
	cltq
	vmovq	%xmm0, 80(%rsp)
	imulq	%rax, %rcx
	salq	$3, %rcx
.LEHB22:
	call	*__imp__aligned_malloc(%rip)
.LEHE22:
	testq	%rax, %rax
	je	.L541
	movslq	84(%rsp), %rdx
	movslq	80(%rsp), %rcx
	movq	%rax, 88(%rsp)
	imulq	%rdx, %rcx
	movq	8(%rdi), %rdx
	leaq	0(,%rcx,8), %r8
	movq	%rax, %rcx
	call	memcpy
	call	_ZNSt6chrono3_V212system_clock3nowEv
	movzbl	272(%rsp), %r8d
	movl	264(%rsp), %edx
	leaq	80(%rsp), %rcx
	movq	%rax, %r15
.LEHB23:
	call	_ZL13gauss_pthreadR6Matrixib
.LEHE23:
	call	_ZNSt6chrono3_V212system_clock3nowEv
	subq	%r15, %rax
	vcvtsi2sdq	%rax, %xmm7, %xmm0
	vdivsd	%xmm6, %xmm0, %xmm0
	vmovsd	%xmm0, 72(%rsp)
	cmpq	%rbx, %r12
	jne	.L542
	leaq	72(%rsp), %rdx
	leaq	96(%rsp), %rcx
	movq	%r14, 96(%rsp)
	movq	%r12, 104(%rsp)
	movq	%r12, 112(%rsp)
.LEHB24:
	call	_ZNSt6vectorIdSaIdEE17_M_realloc_appendIJRKdEEEvDpOT_
.LEHE24:
	leal	-1(%rbp), %eax
	movq	96(%rsp), %r14
	movq	104(%rsp), %rbx
	movq	112(%rsp), %r12
	cmpl	%esi, %eax
	jne	.L485
	.p2align 4
	.p2align 3
.L539:
	movq	56(%rsp), %rax
	movq	40(%rsp), %rcx
	incl	%esi
	call	*%rax
	movl	84(%rsp), %eax
	movl	80(%rsp), %r13d
	movl	%eax, 52(%rsp)
	movq	88(%rsp), %rax
	movq	%rax, 40(%rsp)
	cmpl	%esi, %ebp
	jne	.L477
	.p2align 4
	.p2align 3
.L540:
	cmpq	%r14, %rbx
	je	.L543
	movq	%rbx, %rdi
	movl	$63, %eax
	movq	%r14, %rcx
	subq	%r14, %rdi
	movq	%rdi, %rsi
	sarq	$3, %rsi
	lzcntq	%rsi, %rdx
	subl	%edx, %eax
	movq	%rbx, %rdx
	movslq	%eax, %r8
	addq	%r8, %r8
	call	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExSt4lessIvEEvT_S9_T0_T1_.isra.0
	cmpq	$128, %rdi
	jg	.L544
	movq	%rbx, %rdx
	movq	%r14, %rcx
	call	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEESt4lessIvEEvT_S9_T0_.isra.0
.L497:
	subq	%r14, %r12
	shrq	%rsi
	leaq	(%r14,%rsi,8), %rax
.L490:
	vmovsd	(%rax), %xmm0
	movq	240(%rsp), %rax
	vmovsd	%xmm0, (%rax)
	testl	%r13d, %r13d
	jle	.L509
	movq	256(%rsp), %rax
	movslq	52(%rsp), %r11
	movq	40(%rsp), %rdx
	movl	%r13d, %r8d
	xorl	%r10d, %r10d
	vxorpd	%xmm1, %xmm1, %xmm1
	salq	$3, %r8
	xorl	%r9d, %r9d
	movq	8(%rax), %rsi
	movslq	4(%rax), %rbx
	salq	$3, %r11
	.p2align 4
	.p2align 3
.L499:
	leaq	(%rsi,%r10,8), %rcx
	xorl	%eax, %eax
	.p2align 6
	.p2align 4
	.p2align 3
.L500:
	vmovsd	(%rdx,%rax), %xmm0
	vsubsd	(%rcx,%rax), %xmm0, %xmm0
	addq	$8, %rax
	vandpd	.LC13(%rip), %xmm0, %xmm0
	vmaxsd	%xmm1, %xmm0, %xmm1
	cmpq	%r8, %rax
	jne	.L500
	incl	%r9d
	addq	%r11, %rdx
	addq	%rbx, %r10
	cmpl	%r13d, %r9d
	jne	.L499
.L498:
	movq	240(%rsp), %rax
	vmovsd	%xmm1, 8(%rax)
	movq	40(%rsp), %rax
	testq	%rax, %rax
	je	.L501
	movq	%rax, %rcx
	call	*__imp__aligned_free(%rip)
.L501:
	testq	%r14, %r14
	je	.L476
	movq	%r12, %rdx
	movq	%r14, %rcx
	call	_ZdlPvy
	nop
.L476:
	vmovups	128(%rsp), %xmm6
	vmovups	144(%rsp), %xmm7
	movq	240(%rsp), %rax
	addq	$168, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
.L544:
	leaq	128(%r14), %rdi
	movq	%r14, %rcx
	movq	%rdi, %rdx
	call	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEESt4lessIvEEvT_S9_T0_.isra.0
	cmpq	%rbx, %rdi
	je	.L497
	.p2align 4
	.p2align 3
.L496:
	vmovsd	(%rdi), %xmm1
	vmovsd	-8(%rdi), %xmm0
	leaq	-8(%rdi), %rax
	vcomisd	%xmm1, %xmm0
	jbe	.L535
	.p2align 5
	.p2align 4
	.p2align 3
.L495:
	vmovsd	%xmm0, 8(%rax)
	movq	%rax, %rdx
	vmovsd	-8(%rax), %xmm0
	subq	$8, %rax
	vcomisd	%xmm1, %xmm0
	ja	.L495
	addq	$8, %rdi
	vmovsd	%xmm1, (%rdx)
	cmpq	%rbx, %rdi
	jne	.L496
	jmp	.L497
.L543:
	subq	%r14, %r12
	movq	%r14, %rax
	jmp	.L490
.L535:
	movq	%rdi, %rdx
	addq	$8, %rdi
	vmovsd	%xmm1, (%rdx)
	cmpq	%rbx, %rdi
	jne	.L496
	jmp	.L497
.L538:
	vmovsd	0, %xmm0
	movq	$0x000000000, 8(%rcx)
	vmovsd	%xmm0, (%rcx)
	jmp	.L476
.L509:
	vxorpd	%xmm1, %xmm1, %xmm1
	jmp	.L498
.L511:
	movq	96(%rsp), %r14
	movq	112(%rsp), %r12
	movq	%rax, %rbx
.L503:
	movq	88(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L537
	vzeroupper
	call	*__imp__aligned_free(%rip)
	jmp	.L481
.L512:
	movq	%rax, %rbx
	vzeroupper
.L481:
	cmpq	$0, 40(%rsp)
	je	.L505
	movq	40(%rsp), %rcx
	call	*__imp__aligned_free(%rip)
.L505:
	testq	%r14, %r14
	je	.L506
	movq	%r12, %rdx
	movq	%r14, %rcx
	subq	%r14, %rdx
	call	_ZdlPvy
.L506:
	movq	%rbx, %rcx
.LEHB25:
	call	_Unwind_Resume
.LEHE25:
.L510:
	movq	%rax, %rbx
	jmp	.L503
.L541:
.LEHB26:
	call	_ZL21aligned_malloc_doubley.part.0
.LEHE26:
.L537:
	vzeroupper
	jmp	.L481
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA13251:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE13251-.LLSDACSB13251
.LLSDACSB13251:
	.uleb128 .LEHB22-.LFB13251
	.uleb128 .LEHE22-.LEHB22
	.uleb128 .L512-.LFB13251
	.uleb128 0
	.uleb128 .LEHB23-.LFB13251
	.uleb128 .LEHE23-.LEHB23
	.uleb128 .L510-.LFB13251
	.uleb128 0
	.uleb128 .LEHB24-.LFB13251
	.uleb128 .LEHE24-.LEHB24
	.uleb128 .L511-.LFB13251
	.uleb128 0
	.uleb128 .LEHB25-.LFB13251
	.uleb128 .LEHE25-.LEHB25
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB26-.LFB13251
	.uleb128 .LEHE26-.LEHB26
	.uleb128 .L512-.LFB13251
	.uleb128 0
.LLSDACSE13251:
	.text
	.seh_endproc
	.p2align 4
	.def	_ZL9benchmarkRK6MatrixS1_PFvRS_ibEibi.constprop.1;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZL9benchmarkRK6MatrixS1_PFvRS_ibEibi.constprop.1
_ZL9benchmarkRK6MatrixS1_PFvRS_ibEibi.constprop.1:
.LFB13255:
	pushq	%r15
	.seh_pushreg	%r15
	pushq	%r14
	.seh_pushreg	%r14
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$248, %rsp
	.seh_stackalloc	248
	vmovups	%xmm6, 176(%rsp)
	.seh_savexmm	%xmm6, 176
	vmovups	%xmm7, 192(%rsp)
	.seh_savexmm	%xmm7, 192
	vmovups	%xmm8, 208(%rsp)
	.seh_savexmm	%xmm8, 208
	vmovups	%xmm9, 224(%rsp)
	.seh_savexmm	%xmm9, 224
	.seh_endprologue
	movl	352(%rsp), %eax
	movq	%rcx, 320(%rsp)
	movq	%r8, 336(%rsp)
	movq	%rdx, %rdi
	movb	%r9b, 344(%rsp)
	testl	%eax, %eax
	jle	.L680
	vmovsd	.LC3(%rip), %xmm6
	movq	$0, 104(%rsp)
	movl	$0, 120(%rsp)
	vxorps	%xmm7, %xmm7, %xmm7
	movl	$0, 124(%rsp)
	movq	$0, 80(%rsp)
	xorl	%r13d, %r13d
	xorl	%ebp, %ebp
	xorl	%r12d, %r12d
.L546:
	movslq	4(%rdi), %rax
	movslq	(%rdi), %rsi
	movl	$32, %edx
	movq	%rsi, %r14
	imulq	%rax, %rsi
	movl	%eax, 116(%rsp)
	vmovq	%rax, %xmm8
	leaq	0(,%rsi,8), %rcx
.LEHB27:
	call	*__imp__aligned_malloc(%rip)
.LEHE27:
	movq	%rax, %rbx
	testq	%rax, %rax
	je	.L681
	movq	8(%rdi), %rdx
	leaq	0(,%rsi,8), %r8
	movq	%rax, %rcx
	call	memcpy
	call	_ZNSt6chrono3_V212system_clock3nowEv
	vmovq	%rax, %xmm9
	testl	%r14d, %r14d
	jle	.L552
	vmovq	%xmm8, %rax
	movq	%rbx, 40(%rsp)
	movq	$0, 32(%rsp)
	movq	$0, 48(%rsp)
	incq	%rax
	movl	%r12d, 112(%rsp)
	movq	%rbp, 88(%rsp)
	movq	%r13, 96(%rsp)
	vmovq	%rax, %xmm4
	movq	%rdi, 328(%rsp)
	leaq	8(%rbx), %rdx
	xorl	%r15d, %r15d
	xorl	%esi, %esi
	salq	$3, %rax
	vmovq	%rax, %xmm18
	leal	-2(%r14), %eax
	movl	%eax, 56(%rsp)
	leal	-5(%r14), %eax
	movl	%eax, 76(%rsp)
	leal	-3(%r14), %eax
	movl	%eax, 60(%rsp)
	leaq	-8(%rbx), %rax
	vmovq	%rax, %xmm22
	.p2align 4
	.p2align 3
.L590:
	movq	40(%rsp), %rdi
	incl	%esi
	vmovsd	(%rdi), %xmm16
	vbroadcastsd	%xmm16, %zmm5
	cmpb	$0, 344(%rsp)
	je	.L553
	cmpl	%esi, 60(%rsp)
	jle	.L554
	movl	76(%rsp), %eax
	vmovapd	%ymm5, %ymm1
	shrl	$2, %eax
	leal	0(,%rax,4), %eax
	addq	%r15, %rax
	leaq	32(%rbx,%rax,8), %rcx
	movq	%rdi, %rax
	.p2align 5
	.p2align 4
	.p2align 3
.L555:
	vmovupd	8(%rax), %ymm0
	addq	$32, %rax
	vdivpd	%ymm1, %ymm0, %ymm0
	vmovupd	%ymm0, -24(%rax)
	cmpq	%rax, %rcx
	jne	.L555
	movl	76(%rsp), %eax
	andl	$-4, %eax
	leal	4(%rsi,%rax), %eax
	cmpl	%eax, %r14d
	jle	.L660
.L556:
	movl	%r14d, %ecx
	subl	%eax, %ecx
	cmpl	$1, %ecx
	je	.L559
	movl	%eax, %r8d
	addq	48(%rsp), %r8
	vmovupd	(%rbx,%r8,8), %xmm0
	vdivpd	%xmm5, %xmm0, %xmm0
	vmovupd	%xmm0, (%rbx,%r8,8)
	movl	%ecx, %r8d
	andl	$-2, %r8d
	andl	$1, %ecx
	je	.L558
	addl	%r8d, %eax
.L559:
	cltq
	addq	48(%rsp), %rax
	vmovsd	(%rbx,%rax,8), %xmm0
	vdivsd	%xmm16, %xmm0, %xmm0
	vmovsd	%xmm0, (%rbx,%rax,8)
.L558:
	movq	40(%rsp), %rax
	vmovsd	%xmm6, (%rax)
	cmpl	%esi, %r14d
	je	.L663
.L614:
	movq	32(%rsp), %rdi
	vmovq	%xmm8, %rax
	addq	%r15, %rax
	vmovsd	(%rbx,%rax,8), %xmm1
	leaq	(%rdi,%rax), %r8
	movl	%esi, %edi
	cmpb	$0, 344(%rsp)
	jne	.L661
	vmovd	56(%rsp), %xmm5
	vmovq	%xmm5, %rcx
	addl	$2, %ecx
	movl	%ecx, 64(%rsp)
	movl	%r14d, %ecx
	subl	%esi, %ecx
	movl	%ecx, %r12d
	movl	%ecx, 68(%rsp)
	shrl	$3, %r12d
	movl	%r12d, %ecx
	leal	0(,%r12,8), %r11d
	salq	$6, %rcx
	movl	%r11d, 72(%rsp)
	vmovq	%xmm22, %r11
	.p2align 4
	.p2align 3
.L565:
	movq	40(%rsp), %rbp
	leaq	0(,%rax,8), %r9
	subq	%rbp, %r9
	addq	%r11, %r9
	cmpq	$48, %r9
	jbe	.L577
	cmpl	$6, 56(%rsp)
	jbe	.L619
	leaq	8(%rbx,%rax,8), %r10
	vbroadcastsd	%xmm1, %zmm2
	xorl	%r9d, %r9d
	.p2align 5
	.p2align 4
	.p2align 3
.L579:
	vmovupd	(%rdx,%r9), %zmm0
	vfnmadd213pd	(%r10,%r9), %zmm2, %zmm0
	vmovupd	%zmm0, (%r10,%r9)
	addq	$64, %r9
	cmpq	%rcx, %r9
	jne	.L579
	movl	72(%rsp), %r10d
	movl	%r10d, %r12d
	cmpl	68(%rsp), %r10d
	je	.L662
	leal	(%r10,%rsi), %ebp
.L578:
	movl	64(%rsp), %r10d
	subl	%r12d, %r10d
	leal	-2(%r10), %r9d
	cmpl	$2, %r9d
	jbe	.L620
	movl	%r12d, %r13d
	vbroadcastsd	%xmm1, %ymm0
	leaq	1(%r13,%rax), %r9
	leaq	1(%r13,%r15), %r13
	vmovupd	(%rbx,%r9,8), %ymm3
	vfnmadd132pd	(%rbx,%r13,8), %ymm3, %ymm0
	leal	-1(%r10), %r13d
	vmovupd	%ymm0, (%rbx,%r9,8)
	movl	%r13d, %r9d
	andl	$-4, %r9d
	andl	$3, %r13d
	je	.L662
	addl	%r9d, %ebp
.L581:
	subl	%r9d, %r10d
	cmpl	$2, %r10d
	je	.L583
	addl	%r12d, %r9d
	vmovddup	%xmm1, %xmm0
	decl	%r10d
	movl	%r9d, %r9d
	leaq	1(%rax,%r9), %r12
	leaq	1(%r15,%r9), %r9
	vmovupd	(%rbx,%r12,8), %xmm3
	vfnmadd132pd	(%rbx,%r9,8), %xmm3, %xmm0
	movl	%r10d, %r9d
	andl	$-2, %r9d
	andl	$1, %r10d
	vmovupd	%xmm0, (%rbx,%r12,8)
	je	.L584
	addl	%r9d, %ebp
.L583:
	movslq	%ebp, %rbp
	incl	%edi
	addq	%rbp, %r8
	addq	48(%rsp), %rbp
	vmovsd	(%rbx,%r8,8), %xmm3
	vfnmadd132sd	(%rbx,%rbp,8), %xmm3, %xmm1
	vmovsd	%xmm1, (%rbx,%r8,8)
	movq	$0x000000000, (%rbx,%rax,8)
	cmpl	%edi, %r14d
	je	.L573
.L674:
	vmovq	%xmm8, %r8
	addq	%r8, %rax
	movq	32(%rsp), %r8
	vmovsd	(%rbx,%rax,8), %xmm1
	addq	%rax, %r8
	jmp	.L565
	.p2align 4
	.p2align 3
.L577:
	vmovq	%xmm5, %r10
	leaq	(%rbx,%rax,8), %r8
	leaq	(%r10,%rax), %r9
	leaq	8(%rbx,%r9,8), %r10
	movq	%r15, %r9
	subq	%rax, %r9
	.p2align 5
	.p2align 4
	.p2align 3
.L586:
	vmovsd	8(%r8,%r9,8), %xmm0
	vfnmadd213sd	8(%r8), %xmm1, %xmm0
	addq	$8, %r8
	vmovsd	%xmm0, (%r8)
	cmpq	%r10, %r8
	jne	.L586
.L662:
	incl	%edi
	movq	$0x000000000, (%rbx,%rax,8)
	cmpl	%edi, %r14d
	jne	.L674
.L573:
	vmovq	%xmm4, %rax
	vmovq	%xmm18, %rdi
	decl	56(%rsp)
	addq	%rdi, 40(%rsp)
	addq	%rax, %r15
	vmovq	%xmm18, %rax
	vmovq	%xmm8, %rdi
	decq	32(%rsp)
	addq	%rdi, 48(%rsp)
	addq	%rax, %rdx
	decl	76(%rsp)
	jmp	.L590
	.p2align 4
	.p2align 3
.L584:
	incl	%edi
	movq	$0x000000000, (%rbx,%rax,8)
	cmpl	%r14d, %edi
	jne	.L674
	jmp	.L573
	.p2align 4
	.p2align 3
.L553:
	cmpl	%esi, %r14d
	jle	.L558
	cmpl	$6, 56(%rsp)
	jbe	.L616
	movl	%r14d, %r9d
	vmovapd	%zmm5, %zmm1
	movq	%rdx, %rcx
	subl	%esi, %r9d
	movl	%r9d, %eax
	shrl	$3, %eax
	movl	%eax, %r8d
	salq	$6, %r8
	addq	%rdx, %r8
	.p2align 5
	.p2align 4
	.p2align 3
.L561:
	vmovupd	(%rcx), %zmm0
	addq	$64, %rcx
	vdivpd	%zmm1, %zmm0, %zmm0
	vmovupd	%zmm0, -64(%rcx)
	cmpq	%rcx, %r8
	jne	.L561
	sall	$3, %eax
	cmpl	%eax, %r9d
	je	.L660
	leal	(%rax,%rsi), %r8d
.L560:
	movl	56(%rsp), %edi
	leal	2(%rdi), %ecx
	subl	%eax, %ecx
	leal	-2(%rcx), %r9d
	cmpl	$2, %r9d
	jbe	.L617
	movl	%eax, %r9d
	leal	-1(%rcx), %r10d
	leaq	1(%r15,%r9), %r9
	vmovupd	(%rbx,%r9,8), %ymm0
	vdivpd	%ymm5, %ymm0, %ymm0
	vmovupd	%ymm0, (%rbx,%r9,8)
	movl	%r10d, %r9d
	andl	$-4, %r9d
	andl	$3, %r10d
	je	.L660
	addl	%r9d, %r8d
.L563:
	subl	%r9d, %ecx
	cmpl	$2, %ecx
	je	.L564
	addl	%r9d, %eax
	decl	%ecx
	movl	%eax, %eax
	leaq	1(%r15,%rax), %rax
	vmovupd	(%rbx,%rax,8), %xmm0
	vdivpd	%xmm5, %xmm0, %xmm0
	vmovupd	%xmm0, (%rbx,%rax,8)
	movl	%ecx, %eax
	andl	$-2, %eax
	andl	$1, %ecx
	je	.L660
	addl	%eax, %r8d
.L564:
	movslq	%r8d, %rax
	addq	48(%rsp), %rax
	vmovsd	(%rbx,%rax,8), %xmm0
	vdivsd	%xmm16, %xmm0, %xmm0
	vmovsd	%xmm0, (%rbx,%rax,8)
.L660:
	movq	40(%rsp), %rax
	vmovsd	%xmm6, (%rax)
	jmp	.L614
	.p2align 4
	.p2align 3
.L661:
	movl	76(%rsp), %r10d
	movq	48(%rsp), %r9
	movl	%r14d, %ebp
	movl	%esi, %r11d
	movl	%r10d, %ecx
	andl	$-4, %ecx
	cmpl	%esi, 60(%rsp)
	leal	4(%rsi,%rcx), %edi
	cmovle	%esi, %edi
	subl	%edi, %ebp
	movslq	%edi, %r12
	leal	-1(%rbp), %ecx
	movl	%ecx, 64(%rsp)
	leaq	(%r9,%r12), %rcx
	vmovq	%rcx, %xmm21
	leaq	(%rbx,%rcx,8), %rcx
	vmovq	%rcx, %xmm19
	movl	%r10d, %ecx
	shrl	$2, %ecx
	leal	0(,%rcx,4), %r13d
	leal	1(%rdi), %ecx
	movl	%ecx, 72(%rsp)
	movl	%ebp, %ecx
	andl	$-2, %ecx
	movl	%ecx, 68(%rsp)
	addl	%edi, %ecx
	movslq	%ecx, %rcx
	vmovq	%rcx, %xmm17
	addq	%r9, %rcx
	vmovq	%rcx, %xmm20
	.p2align 4
	.p2align 3
.L566:
	cmpl	%esi, 60(%rsp)
	jle	.L567
	leaq	0(%r13,%rax), %r9
	vbroadcastsd	%xmm1, %ymm2
	leaq	(%rbx,%rax,8), %rcx
	leaq	32(%rbx,%r9,8), %r10
	movq	%r15, %r9
	subq	%rax, %r9
	.p2align 5
	.p2align 4
	.p2align 3
.L568:
	vmovupd	8(%rcx,%r9,8), %ymm0
	vfnmadd213pd	8(%rcx), %ymm2, %ymm0
	addq	$32, %rcx
	vmovupd	%ymm0, -24(%rcx)
	cmpq	%rcx, %r10
	jne	.L568
.L567:
	cmpl	%edi, %r14d
	jle	.L571
	cmpl	$1, 64(%rsp)
	jbe	.L570
	movq	%r8, %rcx
	subq	48(%rsp), %rcx
	leaq	-8(,%rcx,8), %rcx
	testq	%rcx, %rcx
	je	.L570
	leaq	(%r8,%r12), %rcx
	vmovq	%xmm19, %r10
	vmovddup	%xmm1, %xmm0
	vmovupd	(%rbx,%rcx,8), %xmm5
	vfnmadd132pd	(%r10), %xmm5, %xmm0
	vmovupd	%xmm0, (%rbx,%rcx,8)
	cmpl	%ebp, 68(%rsp)
	je	.L571
	vmovq	%xmm17, %rcx
	incl	%r11d
	addq	%rcx, %r8
	leaq	(%rbx,%r8,8), %rcx
	vmovq	%xmm20, %r8
	vmovsd	(%rcx), %xmm5
	vfnmadd132sd	(%rbx,%r8,8), %xmm5, %xmm1
	vmovsd	%xmm1, (%rcx)
	movq	$0x000000000, (%rbx,%rax,8)
	cmpl	%r11d, %r14d
	je	.L573
.L576:
	vmovq	%xmm8, %rcx
	addq	%rcx, %rax
	movq	32(%rsp), %rcx
	vmovsd	(%rbx,%rax,8), %xmm1
	leaq	(%rcx,%rax), %r8
	jmp	.L566
	.p2align 4
	.p2align 3
.L571:
	incl	%r11d
	movq	$0x000000000, (%rbx,%rax,8)
	cmpl	%r11d, %r14d
	jne	.L576
	jmp	.L573
	.p2align 4
	.p2align 3
.L570:
	leaq	(%r8,%r12), %rcx
	vmovq	%xmm21, %r10
	vmovsd	(%rbx,%r10,8), %xmm0
	vfnmadd213sd	(%rbx,%rcx,8), %xmm1, %xmm0
	vmovsd	%xmm0, (%rbx,%rcx,8)
	movl	72(%rsp), %ecx
	cmpl	%ecx, %r14d
	jle	.L571
	movq	48(%rsp), %r10
	leaq	(%rcx,%r8), %r9
	addq	%r10, %rcx
	vmovsd	(%rbx,%rcx,8), %xmm0
	vfnmadd213sd	(%rbx,%r9,8), %xmm1, %xmm0
	leal	2(%rdi), %ecx
	vmovsd	%xmm0, (%rbx,%r9,8)
	cmpl	%ecx, %r14d
	jle	.L571
	addq	%rcx, %r8
	addq	%r10, %rcx
	incl	%r11d
	vmovsd	(%rbx,%r8,8), %xmm5
	vfnmadd132sd	(%rbx,%rcx,8), %xmm5, %xmm1
	vmovsd	%xmm1, (%rbx,%r8,8)
	movq	$0x000000000, (%rbx,%rax,8)
	cmpl	%r11d, %r14d
	jne	.L576
	jmp	.L573
.L619:
	movl	%esi, %ebp
	xorl	%r12d, %r12d
	jmp	.L578
.L620:
	xorl	%r9d, %r9d
	jmp	.L581
.L663:
	movl	112(%rsp), %r12d
	movq	88(%rsp), %rbp
	movq	96(%rsp), %r13
	movq	328(%rsp), %rdi
	vzeroupper
.L552:
	call	_ZNSt6chrono3_V212system_clock3nowEv
	vmovq	%xmm9, %rsi
	subq	%rsi, %rax
	vcvtsi2sdq	%rax, %xmm7, %xmm0
	vdivsd	.LC12(%rip), %xmm0, %xmm0
	movq	80(%rsp), %rax
	vmovsd	%xmm0, 136(%rsp)
	cmpq	%rax, %r13
	je	.L591
	vmovsd	%xmm0, (%rax)
	addq	$8, %rax
	movq	%rax, 80(%rsp)
	movl	352(%rsp), %eax
	decl	%eax
	cmpl	%r12d, %eax
	je	.L682
.L593:
	movq	__imp__aligned_free(%rip), %rsi
	movq	%rbx, %rcx
	incl	%r12d
	call	*__imp__aligned_free(%rip)
	cmpl	%r12d, 352(%rsp)
	jne	.L546
	cmpq	80(%rsp), %rbp
	je	.L683
.L596:
	movq	80(%rsp), %r15
	movl	$63, %r8d
	movq	%rbp, %rcx
	movq	%r15, %rdi
	movq	%r15, %rdx
	subq	%rbp, %rdi
	movq	%rdi, %rbx
	sarq	$3, %rbx
	lzcntq	%rbx, %rax
	subl	%eax, %r8d
	movslq	%r8d, %r8
	addq	%r8, %r8
	call	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExSt4lessIvEEvT_S9_T0_T1_.isra.0
	cmpq	$128, %rdi
	jg	.L684
	movq	80(%rsp), %rdx
	movq	%rbp, %rcx
	call	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEESt4lessIvEEvT_S9_T0_.isra.0
.L604:
	movq	%r13, %r14
	shrq	%rbx
	subq	%rbp, %r14
	leaq	0(%rbp,%rbx,8), %rax
.L597:
	vmovsd	(%rax), %xmm0
	movq	320(%rsp), %rax
	vmovsd	%xmm0, (%rax)
	movl	124(%rsp), %eax
	testl	%eax, %eax
	jle	.L622
	movq	336(%rsp), %rdi
	movslq	120(%rsp), %r11
	movq	104(%rsp), %rdx
	movl	%eax, %ecx
	xorl	%r10d, %r10d
	vxorpd	%xmm2, %xmm2, %xmm2
	salq	$3, %rcx
	xorl	%r9d, %r9d
	movl	%eax, %ebx
	movq	8(%rdi), %r12
	movslq	4(%rdi), %rdi
	salq	$3, %r11
.L606:
	leaq	(%r12,%r10,8), %r8
	xorl	%eax, %eax
	.p2align 6
	.p2align 4
	.p2align 3
.L609:
	vmovsd	(%rdx,%rax), %xmm0
	vsubsd	(%r8,%rax), %xmm0, %xmm0
	addq	$8, %rax
	vandpd	.LC13(%rip), %xmm0, %xmm0
	vmaxsd	%xmm2, %xmm0, %xmm1
	vmovapd	%xmm1, %xmm2
	cmpq	%rax, %rcx
	jne	.L609
	incl	%r9d
	addq	%r11, %rdx
	addq	%rdi, %r10
	cmpl	%ebx, %r9d
	jne	.L606
.L605:
	movq	320(%rsp), %rax
	vmovsd	%xmm2, 8(%rax)
	movq	104(%rsp), %rax
	testq	%rax, %rax
	je	.L610
	movq	%rax, %rcx
	call	*%rsi
.L610:
	testq	%rbp, %rbp
	je	.L545
	movq	%r14, %rdx
	movq	%rbp, %rcx
	call	_ZdlPvy
	nop
.L545:
	vmovups	176(%rsp), %xmm6
	vmovups	192(%rsp), %xmm7
	vmovups	208(%rsp), %xmm8
	vmovups	224(%rsp), %xmm9
	movq	320(%rsp), %rax
	addq	$248, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
.L554:
	cmpl	%esi, %r14d
	jle	.L558
	movl	%esi, %eax
	jmp	.L556
.L616:
	movl	%esi, %r8d
	xorl	%eax, %eax
	jmp	.L560
.L617:
	xorl	%r9d, %r9d
	jmp	.L563
.L591:
	leaq	136(%rsp), %rdx
	leaq	144(%rsp), %rcx
	movq	%rbp, 144(%rsp)
	movq	%r13, 152(%rsp)
	movq	%r13, 160(%rsp)
.LEHB28:
	call	_ZNSt6vectorIdSaIdEE17_M_realloc_appendIJRKdEEEvDpOT_
.LEHE28:
	movq	152(%rsp), %rax
	movq	144(%rsp), %rbp
	movq	160(%rsp), %r13
	movq	%rax, 80(%rsp)
	movl	352(%rsp), %eax
	decl	%eax
	cmpl	%r12d, %eax
	jne	.L593
.L682:
	movq	__imp__aligned_free(%rip), %rsi
	xorl	%ecx, %ecx
	call	*%rsi
	movl	116(%rsp), %eax
	movq	%rbx, 104(%rsp)
	movl	%r14d, 124(%rsp)
	movl	%eax, 120(%rsp)
	cmpq	80(%rsp), %rbp
	jne	.L596
.L683:
	movq	%r13, %r14
	movq	%rbp, %rax
	subq	%rbp, %r14
	jmp	.L597
.L684:
	leaq	128(%rbp), %rdi
	movq	%rbp, %rcx
	movq	%rdi, %rdx
	call	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEESt4lessIvEEvT_S9_T0_.isra.0
	cmpq	%r15, %rdi
	je	.L604
	movq	%rdi, %rdx
.L603:
	vmovsd	(%rdx), %xmm1
	vmovsd	-8(%rdx), %xmm0
	movq	%rdx, %rcx
	leaq	-8(%rdx), %rax
	vcomisd	%xmm1, %xmm0
	jbe	.L600
.L602:
	vmovsd	%xmm0, 8(%rax)
	movq	%rax, %rcx
	vmovsd	-8(%rax), %xmm0
	subq	$8, %rax
	vcomisd	%xmm1, %xmm0
	ja	.L602
.L600:
	vmovsd	%xmm1, (%rcx)
	addq	$8, %rdx
	cmpq	80(%rsp), %rdx
	jne	.L603
	jmp	.L604
.L680:
	vmovsd	0, %xmm0
	movq	$0x000000000, 8(%rcx)
	vmovsd	%xmm0, (%rcx)
	jmp	.L545
.L622:
	vxorpd	%xmm2, %xmm2, %xmm2
	jmp	.L605
.L681:
.LEHB29:
	call	_ZL21aligned_malloc_doubley.part.0
.LEHE29:
.L624:
	movq	%rax, %rsi
	vzeroupper
.L550:
	testq	%rbp, %rbp
	je	.L613
	movq	%r13, %rdx
	movq	%rbp, %rcx
	subq	%rbp, %rdx
	call	_ZdlPvy
.L613:
	movq	%rsi, %rcx
.LEHB30:
	call	_Unwind_Resume
.LEHE30:
.L623:
	movq	%rax, %rsi
	movq	%rbx, %rcx
	movq	144(%rsp), %rbp
	movq	160(%rsp), %r13
	vzeroupper
	call	*__imp__aligned_free(%rip)
	jmp	.L550
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA13255:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE13255-.LLSDACSB13255
.LLSDACSB13255:
	.uleb128 .LEHB27-.LFB13255
	.uleb128 .LEHE27-.LEHB27
	.uleb128 .L624-.LFB13255
	.uleb128 0
	.uleb128 .LEHB28-.LFB13255
	.uleb128 .LEHE28-.LEHB28
	.uleb128 .L623-.LFB13255
	.uleb128 0
	.uleb128 .LEHB29-.LFB13255
	.uleb128 .LEHE29-.LEHB29
	.uleb128 .L624-.LFB13255
	.uleb128 0
	.uleb128 .LEHB30-.LFB13255
	.uleb128 .LEHE30-.LEHB30
	.uleb128 0
	.uleb128 0
.LLSDACSE13255:
	.text
	.seh_endproc
	.section .rdata,"dr"
.LC14:
	.ascii "--sizes\0"
.LC15:
	.ascii "--threads\0"
.LC16:
	.ascii "--reps\0"
.LC17:
	.ascii "--csv\0"
.LC18:
	.ascii "--help\0"
	.align 8
.LC19:
	.ascii "Usage: ./gauss_mt --sizes 256,512,1024 --threads 1,2,4,8 --reps 3 --csv results.csv\12\0"
	.align 8
.LC20:
	.ascii "n,threads,version,time_ms,speedup,max_abs_diff\12\0"
.LC21:
	.ascii "Compiler: \0"
.LC22:
	.ascii "16.1.0\0"
.LC23:
	.ascii "OpenMP: enabled\12\0"
.LC24:
	.ascii "AVX: enabled\12\0"
.LC25:
	.ascii "FMA: enabled\12\0"
.LC44:
	.ascii "\12N = \0"
.LC45:
	.ascii ", serial baseline = \0"
.LC46:
	.ascii " ms\12\0"
.LC47:
	.ascii "version\0"
.LC48:
	.ascii "threads\0"
.LC49:
	.ascii "time(ms)\0"
.LC50:
	.ascii "speedup\0"
.LC51:
	.ascii "diff\12\0"
.LC52:
	.ascii "\12CSV saved to: \0"
	.section	.text.startup,"x"
	.p2align 4
	.globl	main
	.def	main;	.scl	2;	.type	32;	.endef
	.seh_proc	main
main:
.LFB11957:
	pushq	%r15
	.seh_pushreg	%r15
	movl	$3928, %eax
	pushq	%r14
	.seh_pushreg	%r14
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	call	___chkstk_ms
	subq	%rax, %rsp
	.seh_stackalloc	3928
	vmovups	%xmm6, 3760(%rsp)
	.seh_savexmm	%xmm6, 3760
	vmovups	%xmm7, 3776(%rsp)
	.seh_savexmm	%xmm7, 3776
	vmovups	%xmm8, 3792(%rsp)
	.seh_savexmm	%xmm8, 3792
	vmovups	%xmm9, 3808(%rsp)
	.seh_savexmm	%xmm9, 3808
	vmovups	%xmm10, 3824(%rsp)
	.seh_savexmm	%xmm10, 3824
	vmovups	%xmm11, 3840(%rsp)
	.seh_savexmm	%xmm11, 3840
	vmovups	%xmm12, 3856(%rsp)
	.seh_savexmm	%xmm12, 3856
	vmovups	%xmm13, 3872(%rsp)
	.seh_savexmm	%xmm13, 3872
	vmovups	%xmm14, 3888(%rsp)
	.seh_savexmm	%xmm14, 3888
	vmovups	%xmm15, 3904(%rsp)
	.seh_savexmm	%xmm15, 3904
	.seh_endprologue
	movl	%ecx, %r12d
	movq	%rdx, %r14
	call	__main
	leaq	C.0.0(%rip), %rax
	leaq	576(%rsp), %rcx
	leaq	448(%rsp), %rdx
	movq	%rax, 448(%rsp)
	movq	$0, 576(%rsp)
	movq	$0, 584(%rsp)
	movq	$0, 592(%rsp)
	movq	$3, 456(%rsp)
.LEHB31:
	call	_ZNSt6vectorIiSaIiEEC1ESt16initializer_listIiERKS0_.isra.0
.LEHE31:
	movq	576(%rsp), %rax
	leaq	608(%rsp), %rcx
	movq	$0, 608(%rsp)
	leaq	448(%rsp), %rdx
	movq	$0, 616(%rsp)
	movq	$0, 624(%rsp)
	movq	$4, 456(%rsp)
	movq	%rax, 336(%rsp)
	movq	584(%rsp), %rax
	movq	%rax, 384(%rsp)
	movq	592(%rsp), %rax
	movq	%rax, 352(%rsp)
	leaq	C.1.1(%rip), %rax
	movq	%rax, 448(%rsp)
.LEHB32:
	call	_ZNSt6vectorIiSaIiEEC1ESt16initializer_listIiERKS0_.isra.0
.LEHE32:
	movq	608(%rsp), %rax
	movb	$0, 731(%rsp)
	movq	$11, 712(%rsp)
	movq	%rax, 344(%rsp)
	movq	616(%rsp), %rax
	movq	%rax, 360(%rsp)
	movq	624(%rsp), %rax
	movq	%rax, 368(%rsp)
	leaq	720(%rsp), %rax
	movq	%rax, 704(%rsp)
	movabsq	$3347146957242197362, %rax
	movq	%rax, 720(%rsp)
	movl	$1987273518, 727(%rsp)
	cmpl	$1, %r12d
	jle	.L985
	leaq	768(%rsp), %rax
	movl	$3, 260(%rsp)
	movl	$1, %ebx
	movq	%rax, 312(%rsp)
	movabsq	$7233174018586848557, %rax
	leaq	784(%rsp), %rbp
	vmovq	%rax, %xmm6
	jmp	.L749
.L688:
	cmpq	$1, %rax
	jne	.L690
.L1169:
	leal	1(%rbx), %esi
.L748:
	movl	%esi, %ebx
	cmpl	%esi, %r12d
	jle	.L686
.L749:
	movslq	%ebx, %rdi
	movq	%rbp, 768(%rsp)
	movq	(%r14,%rdi,8), %r13
	testq	%r13, %r13
	je	.L1174
	movq	%r13, %rcx
	call	strlen
	movq	%rax, 1248(%rsp)
	movq	%rax, %rsi
	cmpq	$15, %rax
	jbe	.L688
	movq	312(%rsp), %rcx
	leaq	1248(%rsp), %rdx
	xorl	%r8d, %r8d
.LEHB33:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE33:
	movq	%rax, 768(%rsp)
	movq	%rax, %rcx
	movq	1248(%rsp), %rax
	movq	%rax, 784(%rsp)
.L689:
	movq	%r13, %rdx
	movq	%rsi, %r8
	call	memcpy
	movq	1248(%rsp), %rax
	movq	768(%rsp), %rdx
	movb	$0, (%rdx,%rax)
	movq	%rax, 776(%rsp)
	movq	768(%rsp), %rcx
	cmpq	$7, %rax
	je	.L1175
	cmpq	$9, %rax
	je	.L1176
	cmpq	$6, %rax
	jne	.L713
	cmpl	$1701981485, (%rcx)
	je	.L1177
.L717:
	cmpl	$1701326125, (%rcx)
	je	.L1178
.L711:
	leal	1(%rbx), %esi
.L1173:
	cmpq	%rbp, %rcx
	je	.L748
.L983:
	movq	784(%rsp), %rax
	movl	%esi, %ebx
	leaq	1(%rax), %rdx
	call	_ZdlPvy
	cmpl	%esi, %r12d
	jg	.L749
.L686:
	leaq	984(%rsp), %rcx
	call	_ZNSt8ios_baseC2Ev
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	movw	$0, 1208(%rsp)
	vpxor	%xmm0, %xmm0, %xmm0
	vmovdqu	%ymm0, 1216(%rsp)
	movq	312(%rsp), %rdi
	movq	$0, 1200(%rsp)
	xorl	%edx, %edx
	addq	$16, %rax
	movq	%rax, 984(%rsp)
	movq	.refptr._ZTTSt14basic_ofstreamIcSt11char_traitsIcEE(%rip), %rax
	movq	8(%rax), %rsi
	movq	16(%rax), %rax
	movq	-24(%rsi), %rcx
	movq	%rsi, 768(%rsp)
	movq	%rsi, 416(%rsp)
	movq	%rax, 424(%rsp)
	addq	%rdi, %rcx
	movq	%rax, (%rcx)
	vzeroupper
.LEHB34:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E
.LEHE34:
	movq	.refptr._ZTVSt14basic_ofstreamIcSt11char_traitsIcEE(%rip), %rax
	leaq	776(%rsp), %rcx
	addq	$24, %rax
	movq	%rax, 768(%rsp)
	movq	.refptr._ZTVSt14basic_ofstreamIcSt11char_traitsIcEE(%rip), %rax
	addq	$64, %rax
	movq	%rax, 984(%rsp)
.LEHB35:
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEEC1Ev
.LEHE35:
	leaq	776(%rsp), %rdx
	leaq	984(%rsp), %rcx
.LEHB36:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E
	movq	704(%rsp), %rdx
	movl	$16, %r8d
	leaq	776(%rsp), %rcx
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmode
	movq	768(%rsp), %rdx
	addq	-24(%rdx), %rdi
	movq	%rdi, %rcx
	testq	%rax, %rax
	je	.L1179
	xorl	%edx, %edx
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.LEHE36:
.L751:
	movq	.refptr._ZTVNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEE(%rip), %r15
	movq	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	movl	$47, %r8d
	leaq	.LC20(%rip), %rdx
	movq	312(%rsp), %rcx
	leaq	64(%r15), %rsi
	addq	$16, %rax
	vmovq	%rsi, %xmm0
	vpinsrq	$1, %rax, %xmm0, %xmm0
	vmovdqa	%xmm0, %xmm0
	vmovdqa	%ymm0, %ymm6
	vmovdqu64	%zmm6, 176(%rsp)
	vzeroupper
.LEHB37:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	.refptr._ZSt4cout(%rip), %rax
	movl	$10, %r8d
	leaq	.LC21(%rip), %rdx
	movq	%rax, %rcx
	movq	%rax, 328(%rsp)
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
.LEHE37:
	leaq	1376(%rsp), %rcx
	leaq	1248(%rsp), %rbx
	call	_ZNSt8ios_baseC2Ev
	movq	.refptr._ZTTNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEE(%rip), %rsi
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	movw	$0, 1600(%rsp)
	vpxor	%xmm0, %xmm0, %xmm0
	movq	$0, 1592(%rsp)
	xorl	%edx, %edx
	vmovdqu	%ymm0, 1608(%rsp)
	movq	16(%rsi), %rdi
	addq	$16, %rax
	movq	24(%rsi), %r14
	movq	%rax, 1376(%rsp)
	movq	-24(%rdi), %rax
	movq	%rdi, 1248(%rsp)
	movq	%r14, 1248(%rsp,%rax)
	movq	$0, 1256(%rsp)
	movq	-24(%rdi), %rcx
	addq	%rbx, %rcx
	vzeroupper
.LEHB38:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E
.LEHE38:
	movq	32(%rsi), %rbp
	xorl	%edx, %edx
	leaq	1264(%rsp), %r13
	movq	-24(%rbp), %rax
	movq	%rbp, 1264(%rsp)
	leaq	1264(%rsp,%rax), %rcx
	movq	40(%rsi), %rax
	movq	%rax, (%rcx)
	movq	%rax, 48(%rsp)
.LEHB39:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E
.LEHE39:
	movq	8(%rsi), %r12
	vmovdqu64	176(%rsp), %zmm6
	leaq	1328(%rsp), %rcx
	movq	48(%rsi), %rsi
	movq	-24(%r12), %rax
	movq	%rsi, 112(%rsp)
	movq	%rsi, 1248(%rsp,%rax)
	leaq	24(%r15), %rax
	vmovdqu64	%zmm6, 1264(%rsp)
	movq	%rax, 1248(%rsp)
	leaq	104(%r15), %rax
	movq	%rax, 1376(%rsp)
	vzeroupper
	call	_ZNSt6localeC1Ev
	movq	.refptr._ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE(%rip), %rsi
	leaq	1272(%rsp), %rdx
	leaq	1376(%rsp), %rcx
	movl	$24, 1336(%rsp)
	movb	$0, 1360(%rsp)
	movq	$0, 1352(%rsp)
	leaq	16(%rsi), %rax
	movq	%rax, 1272(%rsp)
	leaq	1360(%rsp), %rax
	movq	%rax, 1344(%rsp)
	vmovq	%rax, %xmm6
.LEHB40:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E
.LEHE40:
	movl	$6, %r8d
	leaq	.LC22(%rip), %rdx
	movq	%r13, %rcx
.LEHB41:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
.LEHE41:
	movq	1312(%rsp), %rax
	leaq	736(%rsp), %r10
	leaq	752(%rsp), %rsi
	movb	$0, 752(%rsp)
	movq	%r10, 304(%rsp)
	movq	%rsi, 736(%rsp)
	movq	$0, 744(%rsp)
	testq	%rax, %rax
	je	.L762
	movq	1296(%rsp), %rdx
	movq	1304(%rsp), %r9
	movq	%rax, %rcx
	cmpq	%rax, %rdx
	cmovnb	%rdx, %rax
	testq	%rdx, %rdx
	cmove	%rcx, %rax
	xorl	%r8d, %r8d
	xorl	%edx, %edx
	movq	%r10, %rcx
	subq	%r9, %rax
	movq	%rax, 32(%rsp)
.LEHB42:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy
.LEHE42:
.L764:
	movq	1344(%rsp), %rcx
	leaq	24(%r15), %rax
	movq	%rax, 1248(%rsp)
	leaq	104(%r15), %rax
	movq	%rax, 1376(%rsp)
	leaq	64(%r15), %rax
	movq	%rax, 1264(%rsp)
	vmovq	%xmm6, %rax
	cmpq	%rax, %rcx
	je	.L765
	movq	1360(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L765:
	movq	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	leaq	1328(%rsp), %rcx
	addq	$16, %rax
	movq	%rax, 1272(%rsp)
	call	_ZNSt6localeD1Ev
	movq	-24(%r12), %rax
	movq	112(%rsp), %rcx
	movq	%rcx, 1248(%rsp,%rax)
	movq	-24(%rbp), %rax
	movq	48(%rsp), %rcx
	movq	%rbp, 1264(%rsp)
	movq	%rcx, 1264(%rsp,%rax)
	movq	-24(%rdi), %rax
	movq	%rdi, 1248(%rsp)
	leaq	1376(%rsp), %rcx
	movq	%r14, 1248(%rsp,%rax)
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	movq	$0, 1256(%rsp)
	addq	$16, %rax
	movq	%rax, 1376(%rsp)
	call	_ZNSt8ios_baseD2Ev
	movq	744(%rsp), %r8
	movq	736(%rsp), %rdx
	movq	328(%rsp), %rcx
.LEHB43:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movl	$1, %r8d
	leaq	.LC4(%rip), %rdx
	movq	%rax, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
.LEHE43:
	movq	736(%rsp), %rcx
	cmpq	%rsi, %rcx
	je	.L770
	movq	752(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L770:
	movq	328(%rsp), %rsi
	movl	$16, %r8d
	leaq	.LC23(%rip), %rdx
	movq	%rsi, %rcx
.LEHB44:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movl	$13, %r8d
	leaq	.LC24(%rip), %rdx
	movq	%rsi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movl	$13, %r8d
	leaq	.LC25(%rip), %rdx
	movq	%rsi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	(%rsi), %rax
	addq	-24(%rax), %rsi
	movl	24(%rsi), %eax
	movq	$4, 8(%rsi)
	andl	$-261, %eax
	orl	$4, %eax
	movl	%eax, 24(%rsi)
	movq	336(%rsp), %rax
	cmpq	%rax, 384(%rsp)
	je	.L771
	vmovq	.LC30(%rip), %xmm11
	movq	%rax, 376(%rsp)
	vxorps	%xmm6, %xmm6, %xmm6
.L959:
	movq	376(%rsp), %rax
	movslq	(%rax), %r14
	movl	%r14d, %edx
	leal	6(%r14), %eax
	vmovd	%r14d, %xmm7
	movl	%r14d, 500(%rsp)
	addl	$3, %edx
	movq	%r14, %r12
	cmovns	%edx, %eax
	movl	$32, %edx
	andl	$-4, %eax
	vpinsrd	$1, %eax, %xmm7, %xmm7
	cltq
	movq	%rax, 176(%rsp)
	imulq	%r14, %rax
	vmovq	%xmm7, 512(%rsp)
	salq	$3, %rax
	movq	%rax, 264(%rsp)
	movq	%rax, %rcx
	call	*__imp__aligned_malloc(%rip)
.LEHE44:
	movq	%rax, %rsi
	testq	%rax, %rax
	je	.L1180
	movq	%rax, 520(%rsp)
	movq	264(%rsp), %rax
	testq	%rax, %rax
	je	.L773
	movq	%rax, %r8
	xorl	%edx, %edx
	movq	%rsi, %rcx
	call	memset
.L773:
	leal	20260525(%r12), %eax
	leaq	1252(%rsp), %rcx
	movl	$1, %edx
	movl	%eax, 1248(%rsp)
	movl	%eax, %r8d
	.p2align 6
	.p2align 4
	.p2align 3
.L774:
	movl	%r8d, %eax
	addq	$4, %rcx
	shrl	$30, %eax
	xorl	%r8d, %eax
	imull	$1812433253, %eax, %eax
	leal	(%rax,%rdx), %r8d
	incq	%rdx
	movl	%r8d, -4(%rcx)
	cmpq	$624, %rdx
	jne	.L774
	vpxor	%xmm4, %xmm4, %xmm4
	movq	$624, 3744(%rsp)
	movq	$0, 280(%rsp)
	movl	$1, %r15d
	vpternlogd	$0xFF, %zmm4, %zmm4, %zmm4
	vmovdqu32	%zmm4, 112(%rsp)
	vpslld	$31, %zmm4, %zmm5
	testl	%r12d, %r12d
	jle	.L776
	movq	%r13, 296(%rsp)
	movq	%rsi, 288(%rsp)
	movq	%r14, 272(%rsp)
	vmovdqa	%xmm7, %xmm15
	xorl	%r14d, %r14d
.L775:
	cmpl	%r14d, %r12d
	jle	.L788
	movq	280(%rsp), %rsi
	movq	288(%rsp), %rdi
	leal	-1(%r12), %r13d
	vmovsd	.LC26(%rip), %xmm7
	cmpl	%r14d, %r13d
	vmovsd	.LC3(%rip), %xmm14
	vmovsd	.LC27(%rip), %xmm8
	movq	3744(%rsp), %rax
	vmovdqu32	%zmm5, 48(%rsp)
	cmovg	%r14d, %r13d
	leaq	(%rdi,%rsi,8), %rdi
	movq	%r14, %rsi
	jmp	.L779
	.p2align 4
	.p2align 3
.L777:
	leaq	1(%rax), %rdx
	movl	1248(%rsp,%rax,4), %eax
	movq	%rdx, 3744(%rsp)
	movl	%eax, %ecx
	shrl	$11, %ecx
	xorl	%ecx, %eax
	movl	%eax, %ecx
	sall	$7, %ecx
	andl	$-1658038656, %ecx
	xorl	%ecx, %eax
	movl	%eax, %ecx
	sall	$15, %ecx
	andl	$-272236544, %ecx
	xorl	%ecx, %eax
	movl	%eax, %ecx
	movl	%eax, %ebp
	shrl	$18, %ecx
	xorl	%ecx, %ebp
	cmpq	$623, %rdx
	ja	.L1181
.L778:
	leaq	1(%rdx), %rax
	movl	1248(%rsp,%rdx,4), %edx
	movq	%rax, 3744(%rsp)
	movl	%edx, %ecx
	shrl	$11, %ecx
	xorl	%edx, %ecx
	movl	%ecx, %edx
	sall	$7, %edx
	andl	$-1658038656, %edx
	xorl	%ecx, %edx
	movl	%edx, %ecx
	sall	$15, %ecx
	andl	$-272236544, %ecx
	xorl	%edx, %ecx
	movl	%ecx, %edx
	shrl	$18, %edx
	xorl	%ecx, %edx
	salq	$32, %rdx
	orq	%rbp, %rdx
	vcvtusi2sdq	%rdx, %xmm6, %xmm0
	vmulsd	%xmm7, %xmm0, %xmm0
	vcomisd	%xmm0, %xmm14
	ja	.L1182
.L779:
	cmpq	$623, %rax
	jbe	.L777
	movq	%rbx, %rcx
	vzeroupper
	call	_ZNSt23mersenne_twister_engineIjLy32ELy624ELy397ELy31ELj2567483615ELy11ELj4294967295ELy7ELj2636928640ELy15ELj4022730752ELy18ELj1812433253EE11_M_gen_randEv
	movq	3744(%rsp), %rax
	jmp	.L777
.L690:
	testq	%rax, %rax
	je	.L1169
	movq	%rbp, %rcx
	jmp	.L689
	.p2align 4
	.p2align 3
.L1175:
	leal	1(%rbx), %esi
	cmpl	$1769155885, (%rcx)
	jne	.L1173
	cmpl	$1936030313, 3(%rcx)
	jne	.L1173
	cmpl	%esi, %r12d
	jle	.L1173
	movq	8(%r14,%rdi,8), %r15
	leaq	1264(%rsp), %r13
	leaq	1248(%rsp), %rbx
	movq	%r13, 1248(%rsp)
	testq	%r15, %r15
	je	.L1183
	movq	%r15, %rcx
	call	strlen
	movq	%rax, 736(%rsp)
	movq	%rax, %r9
	cmpq	$15, %rax
	ja	.L1184
	cmpq	$1, %rax
	je	.L1185
	leaq	736(%rsp), %rax
	movq	%rax, 304(%rsp)
	testq	%r9, %r9
	jne	.L1186
.L704:
	movq	736(%rsp), %rax
	movq	1248(%rsp), %rdx
	movq	304(%rsp), %rcx
	movb	$0, (%rdx,%rax)
	movq	%rbx, %rdx
	movq	%rax, 1256(%rsp)
.LEHB45:
	call	_ZL14parse_int_listRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.LEHE45:
	movq	744(%rsp), %rax
	movq	336(%rsp), %rcx
	movq	736(%rsp), %rdi
	movq	752(%rsp), %rbx
	movq	%rax, 384(%rsp)
	testq	%rcx, %rcx
	je	.L709
	movq	352(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L709:
	movq	1248(%rsp), %rcx
	cmpq	%r13, %rcx
	je	.L710
	movq	1264(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L710:
	movq	%rbx, 352(%rsp)
	movq	768(%rsp), %rcx
	movl	%esi, %ebx
	movq	%rdi, 336(%rsp)
	jmp	.L711
.L1176:
	vmovq	%xmm6, %rax
	leal	1(%rbx), %esi
	cmpq	%rax, (%rcx)
	jne	.L1173
	cmpb	$115, 8(%rcx)
	jne	.L1173
	cmpl	%esi, %r12d
	jle	.L1173
	movq	8(%r14,%rdi,8), %r15
	leaq	1264(%rsp), %r13
	leaq	1248(%rsp), %rbx
	movq	%r13, 1248(%rsp)
	testq	%r15, %r15
	je	.L1187
	movq	%r15, %rcx
	call	strlen
	movq	%rax, 736(%rsp)
	movq	%rax, %r9
	cmpq	$15, %rax
	ja	.L1188
	cmpq	$1, %rax
	je	.L1189
	leaq	736(%rsp), %rax
	movq	%rax, 304(%rsp)
	testq	%r9, %r9
	jne	.L1190
.L722:
	movq	736(%rsp), %rax
	movq	1248(%rsp), %rdx
	movq	304(%rsp), %rcx
	movb	$0, (%rdx,%rax)
	movq	%rbx, %rdx
	movq	%rax, 1256(%rsp)
.LEHB46:
	call	_ZL14parse_int_listRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.LEHE46:
	movq	744(%rsp), %rax
	movq	344(%rsp), %rcx
	movq	736(%rsp), %rdi
	movq	752(%rsp), %rbx
	movq	%rax, 360(%rsp)
	testq	%rcx, %rcx
	je	.L723
	movq	368(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L723:
	movq	1248(%rsp), %rcx
	cmpq	%r13, %rcx
	je	.L724
	movq	1264(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L724:
	movq	%rbx, 368(%rsp)
	movq	768(%rsp), %rcx
	movl	%esi, %ebx
	movq	%rdi, 344(%rsp)
	jmp	.L711
.L713:
	cmpq	$5, %rax
	jne	.L711
	leal	1(%rbx), %esi
	cmpl	$1935879469, (%rcx)
	jne	.L1173
	cmpb	$118, 4(%rcx)
	jne	.L1173
	cmpl	%r12d, %esi
	jl	.L1191
	cmpq	%rbp, %rcx
	jne	.L983
	jmp	.L686
.L1185:
	movzbl	(%r15), %eax
	movb	%al, 1264(%rsp)
	leaq	736(%rsp), %rax
	movq	%rax, 304(%rsp)
	jmp	.L704
.L1184:
	movq	%rax, 48(%rsp)
	leaq	736(%rsp), %rax
	xorl	%r8d, %r8d
	movq	%rbx, %rcx
	movq	%rax, %rdx
	movq	%rax, 304(%rsp)
	leaq	704(%rsp), %rdi
.LEHB47:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
	movq	%rax, 1248(%rsp)
	movq	%rax, %rcx
	movq	736(%rsp), %rax
	movq	48(%rsp), %r9
	movq	%rax, 1264(%rsp)
.L702:
	movq	%r9, %r8
	movq	%r15, %rdx
	call	memcpy
	jmp	.L704
.L1189:
	movzbl	(%r15), %eax
	movb	%al, 1264(%rsp)
	leaq	736(%rsp), %rax
	movq	%rax, 304(%rsp)
	jmp	.L722
.L1188:
	movq	%rax, 48(%rsp)
	leaq	736(%rsp), %rax
	xorl	%r8d, %r8d
	movq	%rbx, %rcx
	movq	%rax, %rdx
	movq	%rax, 304(%rsp)
	leaq	704(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
	movq	%rax, 1248(%rsp)
	movq	%rax, %rcx
	movq	736(%rsp), %rax
	movq	48(%rsp), %r9
	movq	%rax, 1264(%rsp)
.L720:
	movq	%r9, %r8
	movq	%r15, %rdx
	call	memcpy
	jmp	.L722
.L1178:
	cmpw	$28780, 4(%rcx)
	jne	.L711
	movq	.refptr._ZSt4cout(%rip), %rcx
	movl	$84, %r8d
	leaq	.LC19(%rip), %rdx
	leaq	704(%rsp), %rdi
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
.LEHE47:
	movq	768(%rsp), %rcx
	cmpq	%rbp, %rcx
	je	.L747
	movq	784(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L747:
	movq	704(%rsp), %rcx
	leaq	720(%rsp), %rax
	cmpq	%rax, %rcx
	je	.L962
	movq	720(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L962:
	movq	344(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L963
	movq	368(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L963:
	movq	336(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L1064
	movq	352(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
	nop
.L1064:
	vmovups	3760(%rsp), %xmm6
	vmovups	3776(%rsp), %xmm7
	xorl	%eax, %eax
	vmovups	3792(%rsp), %xmm8
	vmovups	3808(%rsp), %xmm9
	vmovups	3824(%rsp), %xmm10
	vmovups	3840(%rsp), %xmm11
	vmovups	3856(%rsp), %xmm12
	vmovups	3872(%rsp), %xmm13
	vmovups	3888(%rsp), %xmm14
	vmovups	3904(%rsp), %xmm15
	addq	$3928, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
.L1177:
	cmpw	$29552, 4(%rcx)
	jne	.L717
	leal	1(%rbx), %esi
	cmpl	%esi, %r12d
	jle	.L717
	movq	8(%r14,%rdi,8), %r9
	leaq	1264(%rsp), %r13
	leaq	1248(%rsp), %rbx
	movq	%r13, 1248(%rsp)
	testq	%r9, %r9
	je	.L1192
	movq	%r9, %rcx
	movq	%r9, 48(%rsp)
	call	strlen
	movq	48(%rsp), %r9
	cmpq	$15, %rax
	movq	%rax, 736(%rsp)
	movq	%rax, %r15
	ja	.L1193
	cmpq	$1, %rax
	je	.L1194
	testq	%rax, %rax
	jne	.L1195
.L733:
	movq	736(%rsp), %rax
	movq	1248(%rsp), %rdx
	movb	$0, (%rdx,%rax)
	movq	%rax, 1256(%rsp)
	movq	1248(%rsp), %r15
.LEHB48:
	call	*__imp__errno(%rip)
	movl	(%rax), %edi
	movl	%edi, 672(%rsp)
	call	*__imp__errno(%rip)
.LEHE48:
	movl	$0, (%rax)
	movl	$10, %r8d
	leaq	736(%rsp), %rdx
	movq	%r15, %rcx
	call	strtol
	movl	%eax, 260(%rsp)
	cmpq	736(%rsp), %r15
	je	.L1196
.LEHB49:
	call	*__imp__errno(%rip)
.LEHE49:
	cmpl	$34, (%rax)
	je	.L1197
	call	*__imp__errno(%rip)
	movl	(%rax), %r9d
	testl	%r9d, %r9d
	je	.L1198
.L736:
	movq	1248(%rsp), %rcx
	cmpq	%r13, %rcx
	je	.L1168
	movq	1264(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L1168:
	movq	768(%rsp), %rcx
	movl	%esi, %ebx
	jmp	.L711
.L1191:
	movq	8(%r14,%rdi,8), %r9
	leaq	704(%rsp), %rdi
	movq	%r9, %rcx
	movq	%r9, 48(%rsp)
	call	strlen
	movq	48(%rsp), %r9
	movq	712(%rsp), %r8
	xorl	%edx, %edx
	movq	%rax, 32(%rsp)
	movq	%rdi, %rcx
.LEHB50:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy
.LEHE50:
	jmp	.L1168
.L1198:
	call	*__imp__errno(%rip)
	movl	%edi, (%rax)
	jmp	.L736
.L1194:
	movzbl	(%r9), %eax
	movb	%al, 1264(%rsp)
	jmp	.L733
.L1193:
	leaq	736(%rsp), %rdx
	xorl	%r8d, %r8d
	movq	%rbx, %rcx
	leaq	704(%rsp), %rdi
.LEHB51:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE51:
	movq	%rax, 1248(%rsp)
	movq	%rax, %rcx
	movq	736(%rsp), %rax
	movq	48(%rsp), %r9
	movq	%rax, 1264(%rsp)
.L731:
	movq	%r15, %r8
	movq	%r9, %rdx
	call	memcpy
	jmp	.L733
	.p2align 4
	.p2align 3
.L1181:
	movq	%rbx, %rcx
	vzeroupper
	call	_ZNSt23mersenne_twister_engineIjLy32ELy624ELy397ELy31ELj2567483615ELy11ELj4294967295ELy7ELj2636928640ELy15ELj4022730752ELy18ELj1812433253EE11_M_gen_randEv
	movq	3744(%rsp), %rdx
	jmp	.L778
.L1182:
	vfmadd132sd	%xmm8, %xmm14, %xmm0
	vmovsd	%xmm0, (%rdi,%rsi,8)
	incq	%rsi
	cmpl	%esi, %r13d
	jge	.L779
	vmovdqu32	48(%rsp), %zmm5
	cmpl	%r15d, %r12d
	jle	.L788
	vmovsd	.LC28(%rip), %xmm13
	vmovsd	.LC29(%rip), %xmm12
	movq	%r15, %rbp
	vmovq	%xmm15, 248(%rsp)
	vmovq	.LC31(%rip), %xmm10
	.p2align 4
	.p2align 3
.L787:
	vmovq	.LC32(%rip), %xmm9
	vmovq	.LC33(%rip), %xmm8
	jmp	.L785
	.p2align 4
	.p2align 3
.L783:
	movl	1248(%rsp,%rax,4), %ecx
	leaq	1(%rax), %r9
	movl	%ecx, %edx
	shrl	$11, %edx
	xorl	%ecx, %edx
	movl	%edx, %ecx
	sall	$7, %ecx
	andl	$-1658038656, %ecx
	xorl	%edx, %ecx
	movl	%ecx, %edx
	sall	$15, %edx
	andl	$-272236544, %edx
	xorl	%ecx, %edx
	movl	%edx, %r8d
	shrl	$18, %r8d
	xorl	%edx, %r8d
	cmpq	$623, %r9
	ja	.L784
	movl	1248(%rsp,%r9,4), %edx
	addq	$2, %rax
.L790:
	movl	%edx, %ecx
	movq	%rax, 3744(%rsp)
	shrl	$11, %ecx
	xorl	%edx, %ecx
	movl	%ecx, %edx
	sall	$7, %edx
	andl	$-1658038656, %edx
	xorl	%ecx, %edx
	movl	%edx, %ecx
	sall	$15, %ecx
	andl	$-272236544, %ecx
	xorl	%edx, %ecx
	movl	%ecx, %edx
	shrl	$18, %edx
	xorl	%ecx, %edx
	salq	$32, %rdx
	orq	%r8, %rdx
	vcvtusi2sdq	%rdx, %xmm6, %xmm0
	vmulsd	%xmm7, %xmm0, %xmm0
	vcomisd	%xmm0, %xmm14
	ja	.L1199
.L785:
	cmpq	$623, %rax
	jbe	.L783
	vmovdqu32	%zmm5, 48(%rsp)
	movq	%rbx, %rcx
	vzeroupper
	call	_ZNSt23mersenne_twister_engineIjLy32ELy624ELy397ELy31ELj2567483615ELy11ELj4294967295ELy7ELj2636928640ELy15ELj4022730752ELy18ELj1812433253EE11_M_gen_randEv
	vmovdqu32	48(%rsp), %zmm5
	movq	3744(%rsp), %rax
	jmp	.L783
	.p2align 4
	.p2align 3
.L784:
	vmovdqu32	112(%rsp), %zmm3
	vmovdqa32	%zmm5, %zmm0
	movl	$-1727483681, %eax
	vpbroadcastd	%eax, %zmm16
	vmovdqa32	%zmm16, %zmm2
	vpsrld	$1, %zmm3, %zmm4
	vpandd	1252(%rsp), %zmm4, %zmm1
	vpsrld	$31, %zmm3, %zmm3
	vpternlogd	$236, 1248(%rsp), %zmm1, %zmm0
	vpsrld	$1, %zmm0, %zmm1
	vpandd	%zmm3, %zmm0, %zmm0
	vpmulld	%zmm16, %zmm0, %zmm0
	vpternlogd	$150, 2836(%rsp), %zmm0, %zmm1
	vmovdqa32	%zmm5, %zmm0
	vmovdqu32	%zmm1, 1248(%rsp)
	vpandd	1316(%rsp), %zmm4, %zmm1
	vpternlogd	$236, 1312(%rsp), %zmm1, %zmm0
	vpsrld	$1, %zmm0, %zmm1
	vpandd	%zmm3, %zmm0, %zmm0
	vpmulld	%zmm16, %zmm0, %zmm0
	vpternlogd	$150, 2900(%rsp), %zmm0, %zmm1
	vmovdqa32	%zmm4, %zmm0
	vmovdqu32	%zmm1, 1312(%rsp)
	vpandd	1376(%rsp), %zmm5, %zmm1
	vpternlogd	$236, 1380(%rsp), %zmm1, %zmm0
	vpsrld	$1, %zmm0, %zmm1
	vpandd	%zmm3, %zmm0, %zmm0
	vpmulld	%zmm16, %zmm0, %zmm0
	vpternlogd	$150, 2964(%rsp), %zmm0, %zmm1
	vmovdqa32	%zmm5, %zmm0
	vmovdqu32	%zmm1, 1376(%rsp)
	vpandd	1444(%rsp), %zmm4, %zmm1
	vpternlogd	$236, 1440(%rsp), %zmm1, %zmm0
	vpsrld	$1, %zmm0, %zmm1
	vpandd	%zmm3, %zmm0, %zmm0
	vpmulld	%zmm16, %zmm0, %zmm0
	vpternlogd	$150, 3028(%rsp), %zmm0, %zmm1
	vmovdqa32	%zmm5, %zmm0
	vmovdqu32	%zmm1, 1440(%rsp)
	vpandd	1508(%rsp), %zmm4, %zmm1
	vpternlogd	$236, 1504(%rsp), %zmm1, %zmm0
	vpsrld	$1, %zmm0, %zmm1
	vpandd	%zmm3, %zmm0, %zmm0
	vpmulld	%zmm16, %zmm0, %zmm0
	vpternlogd	$150, 3092(%rsp), %zmm0, %zmm1
	vmovdqa32	%zmm5, %zmm0
	vmovdqu32	%zmm1, 1504(%rsp)
	vpandd	1572(%rsp), %zmm4, %zmm1
	vpternlogd	$236, 1568(%rsp), %zmm1, %zmm0
	vpsrld	$1, %zmm0, %zmm1
	vpandd	%zmm3, %zmm0, %zmm0
	vpmulld	%zmm16, %zmm0, %zmm0
	vpternlogd	$150, 3156(%rsp), %zmm0, %zmm1
	vmovdqa32	%zmm4, %zmm0
	vmovdqu32	%zmm1, 1568(%rsp)
	vpandd	1632(%rsp), %zmm5, %zmm1
	vpternlogd	$236, 1636(%rsp), %zmm1, %zmm0
	vpsrld	$1, %zmm0, %zmm1
	vpandd	%zmm3, %zmm0, %zmm0
	vpmulld	%zmm16, %zmm0, %zmm0
	vpternlogd	$150, 3220(%rsp), %zmm0, %zmm1
	vmovdqa32	%zmm5, %zmm0
	vmovdqu32	%zmm1, 1632(%rsp)
	vpandd	1700(%rsp), %zmm4, %zmm1
	vpternlogd	$236, 1696(%rsp), %zmm1, %zmm0
	vpsrld	$1, %zmm0, %zmm1
	vpandd	%zmm3, %zmm0, %zmm0
	vpmulld	%zmm16, %zmm0, %zmm0
	vpternlogd	$150, 3284(%rsp), %zmm0, %zmm1
	vmovdqa32	%zmm5, %zmm0
	vmovdqu32	%zmm1, 1696(%rsp)
	vpandd	1764(%rsp), %zmm4, %zmm1
	movl	2152(%rsp), %eax
	movl	2156(%rsp), %edx
	andl	$-2147483648, %eax
	andl	$2147483647, %edx
	orl	%edx, %eax
	vpternlogd	$236, 1760(%rsp), %zmm1, %zmm0
	movl	%eax, %edx
	andl	$1, %eax
	vpsrld	$1, %zmm0, %zmm1
	vpandd	%zmm3, %zmm0, %zmm0
	negl	%eax
	vpmulld	%zmm16, %zmm0, %zmm0
	andl	$-1727483681, %eax
	shrl	%edx
	vpternlogd	$150, 3348(%rsp), %zmm0, %zmm1
	vmovdqa32	%zmm5, %zmm0
	xorl	3740(%rsp), %edx
	vmovdqu32	%zmm1, 1760(%rsp)
	vpandd	1828(%rsp), %zmm4, %zmm1
	xorl	%edx, %eax
	leaq	2444(%rbx), %rdx
	vpternlogd	$236, 1824(%rsp), %zmm1, %zmm0
	vpsrld	$1, %zmm0, %zmm1
	vpandd	%zmm3, %zmm0, %zmm0
	vpmulld	%zmm16, %zmm0, %zmm0
	vpternlogd	$150, 3412(%rsp), %zmm0, %zmm1
	vmovdqa32	%zmm4, %zmm0
	vmovdqu32	%zmm1, 1824(%rsp)
	vpandd	1888(%rsp), %zmm5, %zmm1
	vpternlogd	$236, 1892(%rsp), %zmm1, %zmm0
	vpsrld	$1, %zmm0, %zmm1
	vpandd	%zmm3, %zmm0, %zmm0
	vpmulld	%zmm16, %zmm0, %zmm0
	vpternlogd	$150, 3476(%rsp), %zmm0, %zmm1
	vmovdqa32	%zmm5, %zmm0
	vmovdqu32	%zmm1, 1888(%rsp)
	vpandd	1956(%rsp), %zmm4, %zmm1
	vpternlogd	$236, 1952(%rsp), %zmm1, %zmm0
	vpsrld	$1, %zmm0, %zmm1
	vpandd	%zmm3, %zmm0, %zmm0
	vpmulld	%zmm16, %zmm0, %zmm0
	vpternlogd	$150, 3540(%rsp), %zmm0, %zmm1
	vmovdqa32	%zmm5, %zmm0
	vmovdqu32	%zmm1, 1952(%rsp)
	vpandd	2020(%rsp), %zmm4, %zmm1
	vpternlogd	$236, 2016(%rsp), %zmm1, %zmm0
	vpsrld	$1, %zmm0, %zmm1
	vpandd	%zmm3, %zmm0, %zmm0
	vpmulld	%zmm16, %zmm0, %zmm0
	vpternlogd	$150, 3604(%rsp), %zmm0, %zmm1
	vmovdqa32	%zmm4, %zmm0
	vmovdqu32	%zmm1, 2016(%rsp)
	vpandd	2080(%rsp), %zmm5, %zmm1
	vpternlogd	$236, 2084(%rsp), %zmm1, %zmm0
	vpsrld	$1, %zmm0, %zmm1
	vpandd	%zmm3, %zmm0, %zmm0
	vpmulld	%zmm16, %zmm0, %zmm0
	vpternlogd	$150, 3668(%rsp), %zmm0, %zmm1
	vmovq	2148(%rsp), %xmm0
	movl	%eax, 2152(%rsp)
	leaq	908(%rbx), %rax
	vmovdqu32	%zmm1, 2080(%rsp)
	vmovq	2144(%rsp), %xmm1
	vpand	%xmm11, %xmm0, %xmm0
	vpand	%xmm10, %xmm1, %xmm1
	vpor	%xmm1, %xmm0, %xmm0
	vmovq	3732(%rsp), %xmm1
	vpsrld	$1, %xmm0, %xmm15
	vpand	%xmm9, %xmm0, %xmm0
	vpmulld	%xmm8, %xmm0, %xmm0
	vpxor	%xmm1, %xmm15, %xmm1
	vpxor	%xmm0, %xmm1, %xmm1
	vmovq	%xmm1, 2144(%rsp)
	.p2align 6
	.p2align 4
	.p2align 3
.L789:
	vpandd	(%rax), %zmm5, %zmm1
	vmovdqa32	%zmm4, %zmm0
	addq	$64, %rax
	vpternlogd	$236, -60(%rax), %zmm1, %zmm0
	vpsrld	$1, %zmm0, %zmm1
	vpandd	%zmm3, %zmm0, %zmm0
	vpmulld	%zmm2, %zmm0, %zmm0
	vpternlogd	$150, -972(%rax), %zmm0, %zmm1
	vmovdqu32	%zmm1, -64(%rax)
	cmpq	%rdx, %rax
	jne	.L789
	vpcmpeqd	%ymm1, %ymm1, %ymm1
	movl	1248(%rsp), %edx
	movl	3740(%rsp), %eax
	vpslld	$31, %ymm1, %ymm2
	vpandd	3692(%rsp), %ymm2, %ymm2
	vpsrld	$1, %ymm1, %ymm0
	vpsrld	$31, %ymm1, %ymm1
	movl	%edx, %ecx
	andl	$-2147483648, %eax
	andl	$2147483647, %ecx
	vpternlogd	$236, 3696(%rsp), %ymm2, %ymm0
	orl	%ecx, %eax
	vpsrld	$1, %ymm0, %ymm2
	vpandd	%ymm1, %ymm0, %ymm0
	vpcmpeqd	%xmm1, %xmm1, %xmm1
	movl	%eax, %ecx
	vpmulld	%ymm16, %ymm0, %ymm0
	andl	$1, %eax
	shrl	%ecx
	vpternlogd	$150, 2784(%rsp), %ymm0, %ymm2
	xorl	2832(%rsp), %ecx
	vpsrld	$1, %xmm1, %xmm0
	negl	%eax
	vmovdqu	%ymm2, 3692(%rsp)
	vpslld	$31, %xmm1, %xmm2
	vpandd	3724(%rsp), %xmm2, %xmm2
	vpsrld	$31, %xmm1, %xmm1
	andl	$-1727483681, %eax
	xorl	%ecx, %eax
	vpternlogd	$236, 3728(%rsp), %xmm2, %xmm0
	movl	%eax, 3740(%rsp)
	movl	$1, %eax
	vpsrld	$1, %xmm0, %xmm2
	vpandd	%xmm1, %xmm0, %xmm0
	vpmulld	%xmm16, %xmm0, %xmm0
	vpternlogd	$150, 2816(%rsp), %xmm0, %xmm2
	vmovdqu	%xmm2, 3724(%rsp)
	jmp	.L790
	.p2align 4
	.p2align 3
.L1199:
	vfmadd132sd	%xmm13, %xmm12, %xmm0
	vmovsd	%xmm0, (%rdi,%rbp,8)
	incq	%rbp
	cmpl	%ebp, %r12d
	jg	.L787
	vmovq	248(%rsp), %xmm15
.L788:
	movq	176(%rsp), %rdi
	incq	%r14
	addq	%rdi, 280(%rsp)
	cmpq	%r15, 272(%rsp)
	je	.L791
	incq	%r15
	jmp	.L775
.L1212:
	movl	48(%rsp), %ebx
	movq	248(%rsp), %rdx
	vfmadd132sd	%xmm10, %xmm9, %xmm0
	movq	%r8, %rax
	imulq	176(%rsp), %rbx
	vbroadcastsd	%xmm0, %zmm3
	subq	%rbx, %rdx
	salq	$3, %rdx
	cmpq	$48, %rdx
	jbe	.L988
	cmpl	$6, 280(%rsp)
	jbe	.L1200
	movl	288(%rsp), %ecx
	vmovapd	%zmm3, %zmm2
	leaq	(%r15,%rbx,8), %r8
	xorl	%edx, %edx
	salq	$6, %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L802:
	vmovupd	(%r8,%rdx), %zmm1
	vfmadd213pd	0(%r13,%rdx), %zmm2, %zmm1
	vmovupd	%zmm1, 0(%r13,%rdx)
	addq	$64, %rdx
	cmpq	%rdx, %rcx
	jne	.L802
	movl	%esi, %edx
	cmpl	%esi, 112(%rsp)
	je	.L803
	movl	296(%rsp), %r10d
	movl	%esi, %ecx
	leal	-1(%r10), %r9d
	movl	%r10d, %r8d
	cmpl	$2, %r9d
	jbe	.L990
.L801:
	movl	%edx, %r9d
	vmovapd	%ymm3, %ymm1
	leaq	(%r9,%r12), %r11
	addq	%rbx, %r9
	vmovupd	(%r15,%r11,8), %ymm4
	vfmadd132pd	(%r15,%r9,8), %ymm4, %ymm1
	movl	%r8d, %r9d
	andl	$-4, %r9d
	addl	%r9d, %ecx
	vmovupd	%ymm1, (%r15,%r11,8)
	testb	$3, %r8b
	je	.L803
.L804:
	subl	%r9d, %r8d
	cmpl	$1, %r8d
	je	.L805
.L800:
	addl	%r9d, %edx
	movl	%edx, %edx
	leaq	(%rdx,%r12), %r9
	addq	%rbx, %rdx
	vmovupd	(%r15,%rdx,8), %xmm1
	vfmadd213pd	(%r15,%r9,8), %xmm3, %xmm1
	movl	%r8d, %edx
	andl	$-2, %edx
	andl	$1, %r8d
	vmovupd	%xmm1, (%r15,%r9,8)
	je	.L803
	addl	%edx, %ecx
.L805:
	movslq	%ecx, %rcx
	leaq	(%rcx,%r12), %rdx
	addq	%rbx, %rcx
	vmovsd	(%r15,%rdx,8), %xmm4
	vfmadd132sd	(%r15,%rcx,8), %xmm4, %xmm0
	vmovsd	%xmm0, (%r15,%rdx,8)
.L803:
	incl	%r14d
	cmpl	%r14d, 272(%rsp)
	jne	.L806
	vmovq	%xmm12, %rdi
	addq	176(%rsp), %r12
	addq	%rdi, 320(%rsp)
	incl	%ebp
	cmpl	%ebp, 112(%rsp)
	jne	.L807
	movl	112(%rsp), %r12d
	movq	400(%rsp), %r13
	vmovq	%xmm15, %rbx
	vmovq	%xmm14, %rsi
.L776:
	movq	264(%rsp), %rcx
	vmovq	%xmm7, 528(%rsp)
	movl	$32, %edx
	vzeroupper
.LEHB52:
	call	*__imp__aligned_malloc(%rip)
.LEHE52:
	movq	%rax, %r14
	testq	%rax, %rax
	je	.L1201
	movq	264(%rsp), %r8
	movq	%rsi, %rdx
	movq	%rax, %rcx
	movq	%rax, 536(%rsp)
	call	memcpy
	call	_ZNSt6chrono3_V212system_clock3nowEv
	testl	%r12d, %r12d
	jle	.L809
	movq	176(%rsp), %rax
	incq	%rax
	vmovq	%rax, %xmm8
	cmpl	$1, %r12d
	je	.L1202
	movq	176(%rsp), %rax
	movq	$1, 272(%rsp)
	vmovsd	.LC3(%rip), %xmm13
	vmovq	%rsi, %xmm12
	movq	$1, 248(%rsp)
	movq	$0, 320(%rsp)
	movq	272(%rsp), %rsi
	vmovd	%r12d, %xmm9
	movq	%r14, %r15
	vmovq	%rbx, %xmm10
	leal	-1(%r12), %r11d
	salq	$3, %rax
	vmovq	%rax, %xmm5
.L811:
	movq	248(%rsp), %rcx
	movl	%r12d, %eax
	movl	$1, %edi
	movl	%esi, 288(%rsp)
	subl	%esi, %eax
	cmpl	%esi, %r12d
	cmovg	%eax, %edi
	movl	%r11d, %eax
	leaq	-1(%rsi), %rbx
	subl	%esi, %eax
	movl	%edi, 112(%rsp)
	cmpl	$6, %eax
	vmovsd	-8(%r14,%rcx,8), %xmm3
	setbe	%dl
	cmpl	%esi, %r12d
	setle	%al
	orb	%al, %dl
	movb	%dl, 296(%rsp)
	vbroadcastsd	%xmm3, %zmm2
	jne	.L991
	shrl	$3, %edi
	vmovapd	%zmm2, %zmm1
	leaq	0(,%rcx,8), %rdx
	movl	%edi, %ecx
	movl	%edi, %r8d
	salq	$6, %rcx
	leaq	(%r14,%rdx), %rax
	addq	%rax, %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L813:
	vmovupd	(%rax), %zmm0
	addq	$64, %rax
	vdivpd	%zmm1, %zmm0, %zmm0
	vmovupd	%zmm0, -64(%rax)
	cmpq	%rcx, %rax
	jne	.L813
	leal	0(,%r8,8), %eax
	cmpl	%eax, 112(%rsp)
	je	.L814
	movl	288(%rsp), %esi
	leal	(%rax,%rsi), %ecx
.L812:
	movl	112(%rsp), %r9d
	subl	%eax, %r9d
	leal	-1(%r9), %r8d
	cmpl	$2, %r8d
	jbe	.L992
	movl	%eax, %r8d
	addq	248(%rsp), %r8
	vmovupd	(%r14,%r8,8), %ymm0
	vdivpd	%ymm2, %ymm0, %ymm0
	vmovupd	%ymm0, (%r14,%r8,8)
	movl	%r9d, %r8d
	andl	$-4, %r8d
	addl	%r8d, %ecx
	testb	$3, %r9b
	je	.L814
.L815:
	subl	%r8d, %r9d
	cmpl	$1, %r9d
	je	.L816
	addl	%r8d, %eax
	movl	%eax, %eax
	addq	248(%rsp), %rax
	vmovupd	(%r14,%rax,8), %xmm0
	vdivpd	%xmm2, %xmm0, %xmm0
	vmovupd	%xmm0, (%r14,%rax,8)
	movl	%r9d, %eax
	andl	$-2, %eax
	andl	$1, %r9d
	je	.L814
	addl	%eax, %ecx
.L816:
	movslq	%ecx, %rax
	addq	320(%rsp), %rax
	vmovsd	(%r14,%rax,8), %xmm0
	vdivsd	%xmm3, %xmm0, %xmm0
	vmovsd	%xmm0, (%r14,%rax,8)
.L814:
	vmovq	%xmm5, %rsi
	movq	248(%rsp), %rax
	movl	112(%rsp), %ebp
	movl	288(%rsp), %edi
	leaq	(%rsi,%r15), %r9
	movq	176(%rsp), %rsi
	movl	%r11d, 400(%rsp)
	movq	%r13, 408(%rsp)
	movq	%r9, 392(%rsp)
	addq	%r14, %rdx
	shrl	$3, %ebp
	vmovsd	%xmm13, -8(%r14,%rax,8)
	leaq	(%rsi,%rax), %r10
	movq	$-8, %rsi
	movl	%ebp, %ecx
	movq	%r9, %rax
	subq	%r15, %rsi
	movq	%rsi, 280(%rsp)
	salq	$6, %rcx
	sall	$3, %ebp
	.p2align 4
	.p2align 3
.L823:
	vmovsd	(%rax,%rbx,8), %xmm2
	movq	280(%rsp), %rsi
	leaq	(%rsi,%rax), %r8
	vbroadcastsd	%xmm2, %zmm3
	cmpq	$48, %r8
	jbe	.L993
	cmpb	$0, 296(%rsp)
	jne	.L994
	leaq	(%r14,%r10,8), %r9
	vmovapd	%zmm3, %zmm1
	xorl	%r8d, %r8d
	.p2align 5
	.p2align 4
	.p2align 3
.L819:
	vmovupd	(%rdx,%r8), %zmm0
	vfnmadd213pd	(%r9,%r8), %zmm1, %zmm0
	vmovupd	%zmm0, (%r9,%r8)
	addq	$64, %r8
	cmpq	%r8, %rcx
	jne	.L819
	movl	%ebp, %r8d
	cmpl	112(%rsp), %ebp
	je	.L820
	movl	288(%rsp), %esi
	addl	%ebp, %esi
	movl	%esi, 48(%rsp)
.L818:
	movl	112(%rsp), %r9d
	subl	%r8d, %r9d
	leal	-1(%r9), %esi
	cmpl	$2, %esi
	jbe	.L995
	movl	%r8d, %esi
	vmovapd	%ymm3, %ymm0
	leaq	(%rsi,%r10), %r13
	addq	248(%rsp), %rsi
	vmovupd	(%r14,%r13,8), %ymm4
	vfnmadd132pd	(%r14,%rsi,8), %ymm4, %ymm0
	movl	%r9d, %esi
	andl	$-4, %esi
	vmovupd	%ymm0, (%r14,%r13,8)
	testb	$3, %r9b
	je	.L820
	addl	%esi, 48(%rsp)
.L821:
	subl	%esi, %r9d
	cmpl	$1, %r9d
	je	.L822
	addl	%esi, %r8d
	movl	%r8d, %r8d
	leaq	(%r8,%r10), %rsi
	addq	248(%rsp), %r8
	vmovupd	(%r14,%r8,8), %xmm0
	vfnmadd213pd	(%r14,%rsi,8), %xmm3, %xmm0
	movl	%r9d, %r8d
	andl	$-2, %r8d
	andl	$1, %r9d
	vmovupd	%xmm0, (%r14,%rsi,8)
	je	.L820
	addl	%r8d, 48(%rsp)
.L822:
	movslq	48(%rsp), %r11
	movq	%r10, %r8
	subq	272(%rsp), %r8
	addq	%r11, %r8
	addq	320(%rsp), %r11
	vmovsd	(%r14,%r8,8), %xmm4
	vfnmadd132sd	(%r14,%r11,8), %xmm4, %xmm2
	vmovsd	%xmm2, (%r14,%r8,8)
.L820:
	vmovq	%xmm5, %rsi
	incl	%edi
	movq	$0x000000000, (%rax,%rbx,8)
	addq	176(%rsp), %r10
	addq	%rsi, %rax
	cmpl	%edi, %r12d
	jg	.L823
	incq	272(%rsp)
	movq	176(%rsp), %rdi
	vmovq	%xmm8, %rsi
	movq	392(%rsp), %r9
	movq	272(%rsp), %rax
	addq	%rdi, 320(%rsp)
	vmovq	%xmm9, %rdi
	movl	400(%rsp), %r11d
	movq	408(%rsp), %r13
	addq	%rsi, 248(%rsp)
	cmpq	%rdi, %rax
	je	.L1163
	movq	%r9, %r15
	movq	%rax, %rsi
	jmp	.L811
.L993:
	movq	272(%rsp), %r8
	.p2align 5
	.p2align 4
	.p2align 3
.L817:
	vmovsd	(%r15,%r8,8), %xmm0
	vfnmadd213sd	(%rax,%r8,8), %xmm2, %xmm0
	vmovsd	%xmm0, (%rax,%r8,8)
	incq	%r8
	cmpl	%r8d, %r12d
	jg	.L817
	jmp	.L820
.L994:
	movl	288(%rsp), %esi
	xorl	%r8d, %r8d
	movl	%esi, 48(%rsp)
	jmp	.L818
.L995:
	xorl	%esi, %esi
	jmp	.L821
.L1163:
	vmovq	%xmm10, %rbx
	vmovq	%xmm12, %rsi
	vzeroupper
.L810:
	vmovq	%xmm8, %rax
	imulq	%rax, %r11
	vmovsd	%xmm13, (%r14,%r11,8)
.L809:
	call	_ZNSt6chrono3_V212system_clock3nowEv
	movl	260(%rsp), %eax
	xorl	%r9d, %r9d
	leaq	528(%rsp), %r8
	leaq	512(%rsp), %rdx
	leaq	544(%rsp), %rcx
	movl	%eax, 32(%rsp)
.LEHB53:
	call	_ZL9benchmarkRK6MatrixS1_PFvRS_ibEibi.constprop.1
	vmovsd	544(%rsp), %xmm0
	movq	328(%rsp), %r15
	movl	$5, %r8d
	leaq	.LC44(%rip), %rdx
	movq	%r15, %rcx
	vmovsd	%xmm0, 504(%rsp)
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movl	500(%rsp), %edx
	movq	%r15, %rcx
	call	_ZNSolsEi
	movl	$20, %r8d
	leaq	.LC45(%rip), %rdx
	movq	%rax, %rcx
	movq	%rax, %rdi
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	vmovsd	504(%rsp), %xmm1
	movq	%rdi, %rcx
	call	_ZNSo9_M_insertIdEERSoT_
	leaq	504(%rsp), %rdi
	movl	$4, %r8d
	leaq	.LC46(%rip), %rdx
	movq	%rax, %rcx
	vmovq	%rdi, %xmm8
	vpinsrq	$1, 312(%rsp), %xmm8, %xmm8
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	(%r15), %rax
	movl	$7, %r8d
	movq	%r15, %rcx
	movq	-24(%rax), %rdx
	addq	%r15, %rdx
	movl	24(%rdx), %eax
	movq	$18, 16(%rdx)
	andb	$79, %al
	orl	$32, %eax
	movl	%eax, 24(%rdx)
	leaq	.LC47(%rip), %rdx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	(%r15), %rax
	movl	$7, %r8d
	leaq	.LC48(%rip), %rdx
	movq	%r15, %rcx
	movq	-24(%rax), %rax
	movq	$10, 16(%r15,%rax)
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	(%r15), %rax
	movl	$8, %r8d
	leaq	.LC49(%rip), %rdx
	movq	%r15, %rcx
	movq	-24(%rax), %rax
	movq	$14, 16(%r15,%rax)
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	(%r15), %rax
	movl	$7, %r8d
	leaq	.LC50(%rip), %rdx
	movq	%r15, %rcx
	movq	-24(%rax), %rax
	movq	$12, 16(%r15,%rax)
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movl	$5, %r8d
	leaq	.LC51(%rip), %rdx
	movq	%r15, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
.LEHE53:
	movq	%r13, 1248(%rsp)
	movl	$1769104755, 0(%r13)
	leaq	500(%rsp), %rax
	leaq	640(%rsp), %rcx
	movw	$27745, 4(%r13)
	leaq	544(%rsp), %r9
	movl	$1, %r8d
	movq	%rax, 656(%rsp)
	movq	%rbx, %rdx
	movb	$0, 1270(%rsp)
	movq	$6, 1256(%rsp)
	vmovdqu	%xmm8, 640(%rsp)
.LEHB54:
	call	_ZZ4mainENKUlRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiRK11BenchResultE_clES6_iS9_
.LEHE54:
	movq	1248(%rsp), %rcx
	cmpq	%r13, %rcx
	je	.L825
	movq	1264(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L825:
	movl	260(%rsp), %eax
	movl	$1, %r9d
	leaq	528(%rsp), %r8
	leaq	512(%rsp), %rdx
	leaq	432(%rsp), %rcx
	movl	%eax, 32(%rsp)
.LEHB55:
	call	_ZL9benchmarkRK6MatrixS1_PFvRS_ibEibi.constprop.1
.LEHE55:
	movq	328(%rsp), %rcx
	movabsq	$7016445910103254387, %rax
	vmovq	432(%rsp), %xmm8
	movl	$10, %r8d
	vmovq	440(%rsp), %xmm10
	movq	%r13, 1248(%rsp)
	movq	%rax, 0(%r13)
	movw	$30838, 8(%r13)
	movb	$0, 1274(%rsp)
	movq	$10, 1256(%rsp)
	vmovsd	504(%rsp), %xmm9
	movq	(%rcx), %rax
	vdivsd	%xmm8, %xmm9, %xmm9
	movq	-24(%rax), %rdx
	addq	%rcx, %rdx
	movl	24(%rdx), %eax
	movq	$18, 16(%rdx)
	andb	$79, %al
	orl	$32, %eax
	movl	%eax, 24(%rdx)
	movq	%r13, %rdx
.LEHB56:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	(%rax), %rdx
	movq	%rax, %rcx
	movq	-24(%rdx), %rdx
	movq	$10, 16(%rax,%rdx)
	movl	$1, %edx
	call	_ZNSolsEi
	movq	(%rax), %rdx
	vmovapd	%xmm8, %xmm1
	movq	%rax, %rcx
	movq	-24(%rdx), %rdx
	movq	$14, 16(%rax,%rdx)
	call	_ZNSo9_M_insertIdEERSoT_
	movq	(%rax), %rdx
	vmovapd	%xmm9, %xmm1
	movq	%rax, %rcx
	movq	-24(%rdx), %rdx
	movq	$12, 16(%rax,%rdx)
	call	_ZNSo9_M_insertIdEERSoT_
	movq	%rax, %rcx
	movq	(%rax), %rax
	vmovapd	%xmm10, %xmm1
	movq	-24(%rax), %rdx
	addq	%rcx, %rdx
	movl	24(%rdx), %eax
	andl	$-261, %eax
	orb	$1, %ah
	movl	%eax, 24(%rdx)
	call	_ZNSo9_M_insertIdEERSoT_
	movq	%rax, %rcx
	movq	(%rax), %rax
	movl	$1, %r8d
	movq	-24(%rax), %rdx
	addq	%rcx, %rdx
	movl	24(%rdx), %eax
	andl	$-261, %eax
	orl	$4, %eax
	movl	%eax, 24(%rdx)
	leaq	.LC4(%rip), %rdx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movl	500(%rsp), %edx
	movq	312(%rsp), %rcx
	call	_ZNSolsEi
	movq	%rax, %rdi
	movq	(%rax), %rax
	movb	$44, 471(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	je	.L826
	leaq	471(%rsp), %rdx
	movl	$1, %r8d
	movq	%rdi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
.L827:
	movl	$1, %edx
	movq	%rdi, %rcx
	call	_ZNSolsEi
	movq	%rax, %rdi
	movq	(%rax), %rax
	movb	$44, 472(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	je	.L828
	leaq	472(%rsp), %rdx
	movl	$1, %r8d
	movq	%rdi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
.L829:
	movq	1256(%rsp), %r8
	movq	1248(%rsp), %rdx
	movq	%rdi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
	movq	(%rax), %rax
	movb	$44, 473(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	je	.L830
	leaq	473(%rsp), %rdx
	movl	$1, %r8d
	movq	%rdi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
.L831:
	vmovapd	%xmm8, %xmm1
	movq	%rdi, %rcx
	call	_ZNSo9_M_insertIdEERSoT_
	movq	%rax, %rdi
	movq	(%rax), %rax
	movb	$44, 474(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	je	.L832
	leaq	474(%rsp), %rdx
	movl	$1, %r8d
	movq	%rdi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
.L833:
	vmovapd	%xmm9, %xmm1
	movq	%rdi, %rcx
	call	_ZNSo9_M_insertIdEERSoT_
	movq	%rax, %rdi
	movq	(%rax), %rax
	movb	$44, 475(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	je	.L834
	leaq	475(%rsp), %rdx
	movl	$1, %r8d
	movq	%rdi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
.L835:
	vmovapd	%xmm10, %xmm1
	movq	%rdi, %rcx
	call	_ZNSo9_M_insertIdEERSoT_
	movq	%rax, %rcx
	movq	(%rax), %rax
	movb	$10, 476(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rcx,%rax)
	je	.L836
	leaq	476(%rsp), %rdx
	movl	$1, %r8d
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
.LEHE56:
.L837:
	movq	1248(%rsp), %rcx
	cmpq	%r13, %rcx
	je	.L838
	movq	1264(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L838:
	movq	344(%rsp), %rax
	cmpq	%rax, 360(%rsp)
	je	.L839
	vmovsd	.LC12(%rip), %xmm10
	movq	%rax, 248(%rsp)
.L958:
	movq	248(%rsp), %rax
	vmovd	(%rax), %xmm8
	vmovd	%xmm8, %eax
	testl	%eax, %eax
	jle	.L840
	movl	260(%rsp), %eax
	movl	$0, 32(%rsp)
	vmovd	%xmm8, %r9d
	leaq	528(%rsp), %r8
	leaq	512(%rsp), %rdx
	leaq	432(%rsp), %rcx
	movl	%eax, 40(%rsp)
.LEHB57:
	call	_ZL9benchmarkRK6MatrixS1_PFvRS_ibEibi.constprop.0
.LEHE57:
	movq	328(%rsp), %rcx
	vmovq	432(%rsp), %xmm9
	movl	$7, %r8d
	vmovq	440(%rsp), %xmm13
	movq	%r13, 1248(%rsp)
	movl	$1919448176, 0(%r13)
	movl	$1684104562, 3(%r13)
	movb	$0, 1271(%rsp)
	movq	$7, 1256(%rsp)
	vmovsd	504(%rsp), %xmm12
	movq	(%rcx), %rax
	vdivsd	%xmm9, %xmm12, %xmm12
	movq	-24(%rax), %rdx
	addq	%rcx, %rdx
	movl	24(%rdx), %eax
	movq	$18, 16(%rdx)
	andb	$79, %al
	orl	$32, %eax
	movl	%eax, 24(%rdx)
	movq	%r13, %rdx
.LEHB58:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	(%rax), %rdx
	movq	%rax, %rcx
	movq	-24(%rdx), %rdx
	movq	$10, 16(%rax,%rdx)
	vmovd	%xmm8, %edx
	call	_ZNSolsEi
	movq	(%rax), %rdx
	vmovapd	%xmm9, %xmm1
	movq	%rax, %rcx
	movq	-24(%rdx), %rdx
	movq	$14, 16(%rax,%rdx)
	call	_ZNSo9_M_insertIdEERSoT_
	movq	(%rax), %rdx
	vmovapd	%xmm12, %xmm1
	movq	%rax, %rcx
	movq	-24(%rdx), %rdx
	movq	$12, 16(%rax,%rdx)
	call	_ZNSo9_M_insertIdEERSoT_
	movq	%rax, %rcx
	movq	(%rax), %rax
	vmovapd	%xmm13, %xmm1
	movq	-24(%rax), %rdx
	addq	%rcx, %rdx
	movl	24(%rdx), %eax
	andl	$-261, %eax
	orb	$1, %ah
	movl	%eax, 24(%rdx)
	call	_ZNSo9_M_insertIdEERSoT_
	movq	%rax, %rcx
	movq	(%rax), %rax
	movl	$1, %r8d
	movq	-24(%rax), %rdx
	addq	%rcx, %rdx
	movl	24(%rdx), %eax
	andl	$-261, %eax
	orl	$4, %eax
	movl	%eax, 24(%rdx)
	leaq	.LC4(%rip), %rdx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movl	500(%rsp), %edx
	movq	312(%rsp), %rcx
	call	_ZNSolsEi
	movq	%rax, %rdi
	movq	(%rax), %rax
	movb	$44, 477(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	je	.L841
	leaq	477(%rsp), %rdx
	movl	$1, %r8d
	movq	%rdi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
.L842:
	vmovd	%xmm8, %edx
	movq	%rdi, %rcx
	call	_ZNSolsEi
	movq	%rax, %rdi
	movq	(%rax), %rax
	movb	$44, 478(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	je	.L843
	leaq	478(%rsp), %rdx
	movl	$1, %r8d
	movq	%rdi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
.L844:
	movq	1256(%rsp), %r8
	movq	1248(%rsp), %rdx
	movq	%rdi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
	movq	(%rax), %rax
	movb	$44, 479(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	je	.L845
	leaq	479(%rsp), %rdx
	movl	$1, %r8d
	movq	%rdi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
.L846:
	vmovapd	%xmm9, %xmm1
	movq	%rdi, %rcx
	call	_ZNSo9_M_insertIdEERSoT_
	movq	%rax, %rdi
	movq	(%rax), %rax
	movb	$44, 480(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	je	.L847
	leaq	480(%rsp), %rdx
	movl	$1, %r8d
	movq	%rdi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
.L848:
	vmovapd	%xmm12, %xmm1
	movq	%rdi, %rcx
	call	_ZNSo9_M_insertIdEERSoT_
	movq	%rax, %rdi
	movq	(%rax), %rax
	movb	$44, 481(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	je	.L849
	leaq	481(%rsp), %rdx
	movl	$1, %r8d
	movq	%rdi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
.L850:
	vmovapd	%xmm13, %xmm1
	movq	%rdi, %rcx
	call	_ZNSo9_M_insertIdEERSoT_
	movq	%rax, %rcx
	movq	(%rax), %rax
	movb	$10, 482(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rcx,%rax)
	je	.L851
	leaq	482(%rsp), %rdx
	movl	$1, %r8d
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
.LEHE58:
.L852:
	movq	1248(%rsp), %rcx
	cmpq	%r13, %rcx
	je	.L853
	movq	1264(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L853:
	movl	260(%rsp), %eax
	movl	$1, 32(%rsp)
	vmovd	%xmm8, %r9d
	leaq	528(%rsp), %r8
	leaq	512(%rsp), %rdx
	leaq	432(%rsp), %rcx
	movl	%eax, 40(%rsp)
.LEHB59:
	call	_ZL9benchmarkRK6MatrixS1_PFvRS_ibEibi.constprop.0
.LEHE59:
	movq	328(%rsp), %rcx
	movabsq	$6873726019613258864, %rax
	vmovq	432(%rsp), %xmm9
	movl	$11, %r8d
	vmovq	440(%rsp), %xmm13
	movq	%r13, 1248(%rsp)
	movq	%rax, 0(%r13)
	movl	$2021024095, 7(%r13)
	movb	$0, 1275(%rsp)
	movq	$11, 1256(%rsp)
	vmovsd	504(%rsp), %xmm12
	movq	(%rcx), %rax
	vdivsd	%xmm9, %xmm12, %xmm12
	movq	-24(%rax), %rdx
	addq	%rcx, %rdx
	movl	24(%rdx), %eax
	movq	$18, 16(%rdx)
	andb	$79, %al
	orl	$32, %eax
	movl	%eax, 24(%rdx)
	movq	%r13, %rdx
.LEHB60:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	(%rax), %rdx
	movq	%rax, %rcx
	movq	-24(%rdx), %rdx
	movq	$10, 16(%rax,%rdx)
	vmovd	%xmm8, %edx
	call	_ZNSolsEi
	movq	(%rax), %rdx
	vmovapd	%xmm9, %xmm1
	movq	%rax, %rcx
	movq	-24(%rdx), %rdx
	movq	$14, 16(%rax,%rdx)
	call	_ZNSo9_M_insertIdEERSoT_
	movq	(%rax), %rdx
	vmovapd	%xmm12, %xmm1
	movq	%rax, %rcx
	movq	-24(%rdx), %rdx
	movq	$12, 16(%rax,%rdx)
	call	_ZNSo9_M_insertIdEERSoT_
	movq	%rax, %rcx
	movq	(%rax), %rax
	vmovapd	%xmm13, %xmm1
	movq	-24(%rax), %rdx
	addq	%rcx, %rdx
	movl	24(%rdx), %eax
	andl	$-261, %eax
	orb	$1, %ah
	movl	%eax, 24(%rdx)
	call	_ZNSo9_M_insertIdEERSoT_
	movq	%rax, %rcx
	movq	(%rax), %rax
	movl	$1, %r8d
	movq	-24(%rax), %rdx
	addq	%rcx, %rdx
	movl	24(%rdx), %eax
	andl	$-261, %eax
	orl	$4, %eax
	movl	%eax, 24(%rdx)
	leaq	.LC4(%rip), %rdx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movl	500(%rsp), %edx
	movq	312(%rsp), %rcx
	call	_ZNSolsEi
	movq	%rax, %rdi
	movq	(%rax), %rax
	movb	$44, 483(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	je	.L854
	leaq	483(%rsp), %rdx
	movl	$1, %r8d
	movq	%rdi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
.L855:
	vmovd	%xmm8, %edx
	movq	%rdi, %rcx
	call	_ZNSolsEi
	movq	%rax, %rdi
	movq	(%rax), %rax
	movb	$44, 484(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	je	.L856
	leaq	484(%rsp), %rdx
	movl	$1, %r8d
	movq	%rdi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
.L857:
	movq	1256(%rsp), %r8
	movq	1248(%rsp), %rdx
	movq	%rdi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
	movq	(%rax), %rax
	movb	$44, 485(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	je	.L858
	leaq	485(%rsp), %rdx
	movl	$1, %r8d
	movq	%rdi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
.L859:
	vmovapd	%xmm9, %xmm1
	movq	%rdi, %rcx
	call	_ZNSo9_M_insertIdEERSoT_
	movq	%rax, %rdi
	movq	(%rax), %rax
	movb	$44, 486(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	je	.L860
	leaq	486(%rsp), %rdx
	movl	$1, %r8d
	movq	%rdi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
.L861:
	vmovapd	%xmm12, %xmm1
	movq	%rdi, %rcx
	call	_ZNSo9_M_insertIdEERSoT_
	movq	%rax, %rdi
	movq	(%rax), %rax
	movb	$44, 487(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	je	.L862
	leaq	487(%rsp), %rdx
	movl	$1, %r8d
	movq	%rdi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
.L863:
	vmovapd	%xmm13, %xmm1
	movq	%rdi, %rcx
	call	_ZNSo9_M_insertIdEERSoT_
	movq	%rax, %rcx
	movq	(%rax), %rax
	movb	$10, 488(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rcx,%rax)
	je	.L864
	leaq	488(%rsp), %rdx
	movl	$1, %r8d
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
.LEHE60:
.L865:
	movq	1248(%rsp), %rcx
	cmpq	%r13, %rcx
	je	.L866
	movq	1264(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L866:
	movl	260(%rsp), %eax
	testl	%eax, %eax
	jle	.L867
	leaq	560(%rsp), %rax
	movq	$0, 112(%rsp)
	movl	$0, 280(%rsp)
	movl	$0, 272(%rsp)
	vmovq	%rax, %xmm9
	movq	__imp__aligned_free(%rip), %rax
	movq	$0, 48(%rsp)
	xorl	%edi, %edi
	xorl	%ebp, %ebp
	xorl	%r12d, %r12d
	movq	%rax, 288(%rsp)
	jmp	.L878
.L1206:
	movl	260(%rsp), %eax
	vmovsd	%xmm0, (%rdi)
	addq	$8, %rdi
	leal	-1(%rax), %r15d
	cmpl	%r15d, %r12d
	je	.L1203
.L874:
	movq	568(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L875
	call	*__imp__aligned_free(%rip)
.L875:
	leal	1(%r12), %eax
	cmpl	%eax, 260(%rsp)
	je	.L1204
.L996:
	movl	%eax, %r12d
.L878:
	movq	264(%rsp), %rcx
	vmovq	%xmm7, 560(%rsp)
	movl	$32, %edx
.LEHB61:
	call	*__imp__aligned_malloc(%rip)
.LEHE61:
	testq	%rax, %rax
	je	.L1205
	movslq	564(%rsp), %rdx
	movslq	560(%rsp), %r8
	movq	%rax, %rcx
	movq	%rax, 568(%rsp)
	imulq	%rdx, %r8
	movq	%rsi, %rdx
	salq	$3, %r8
	call	memcpy
	call	_ZNSt6chrono3_V212system_clock3nowEv
	xorl	%r9d, %r9d
	movq	%rbx, %rdx
	vmovd	%xmm8, %r8d
	leaq	_ZL12gauss_openmpR6Matrixib._omp_fn.0(%rip), %rcx
	movq	%rax, %r15
	vmovq	%xmm9, 1248(%rsp)
	movb	$0, 1256(%rsp)
	call	GOMP_parallel
	call	_ZNSt6chrono3_V212system_clock3nowEv
	subq	%r15, %rax
	vcvtsi2sdq	%rax, %xmm6, %xmm0
	vdivsd	%xmm10, %xmm0, %xmm0
	vmovsd	%xmm0, 1248(%rsp)
	cmpq	%rdi, 48(%rsp)
	jne	.L1206
	movq	48(%rsp), %rax
	movq	%rbx, %rdx
	leaq	672(%rsp), %rcx
	movq	%rbp, 672(%rsp)
	movq	%rax, 680(%rsp)
	movq	%rax, 688(%rsp)
.LEHB62:
	call	_ZNSt6vectorIdSaIdEE17_M_realloc_appendIJRKdEEEvDpOT_
.LEHE62:
	movq	688(%rsp), %rax
	movq	672(%rsp), %rbp
	movq	680(%rsp), %rdi
	movq	%rax, 48(%rsp)
	movl	260(%rsp), %eax
	leal	-1(%rax), %r15d
	cmpl	%r15d, %r12d
	jne	.L874
.L1203:
	movq	288(%rsp), %rax
	movq	112(%rsp), %rcx
	call	*%rax
	movl	560(%rsp), %eax
	movl	%eax, 272(%rsp)
	movl	564(%rsp), %eax
	movl	%eax, 280(%rsp)
	movq	568(%rsp), %rax
	movq	%rax, 112(%rsp)
	leal	1(%r12), %eax
	cmpl	%eax, 260(%rsp)
	jne	.L996
.L1204:
	movq	%rbp, %rax
	cmpq	%rbp, %rdi
	je	.L880
	movq	%rdi, %rax
	movl	$63, %r8d
	subq	%rbp, %rax
	movq	%rax, %rcx
	movq	%rax, 296(%rsp)
	sarq	$3, %rcx
	lzcntq	%rcx, %rdx
	subl	%edx, %r8d
	movq	%rcx, 288(%rsp)
	movq	%rdi, %rdx
	movslq	%r8d, %r8
	movq	%rbp, %rcx
	addq	%r8, %r8
	call	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExSt4lessIvEEvT_S9_T0_T1_.isra.0
	cmpq	$128, 296(%rsp)
	jle	.L881
	leaq	128(%rbp), %rdx
	movq	%rbp, %rcx
	movq	%rdx, 296(%rsp)
	call	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEESt4lessIvEEvT_S9_T0_.isra.0
	movq	296(%rsp), %rdx
	cmpq	%rdx, %rdi
	je	.L887
.L886:
	vmovsd	(%rdx), %xmm1
	vmovsd	-8(%rdx), %xmm0
	leaq	-8(%rdx), %rax
	vcomisd	%xmm1, %xmm0
	jbe	.L1155
	.p2align 5
	.p2align 4
	.p2align 3
.L885:
	vmovsd	%xmm0, 8(%rax)
	movq	%rax, %rcx
	vmovsd	-8(%rax), %xmm0
	subq	$8, %rax
	vcomisd	%xmm1, %xmm0
	ja	.L885
	addq	$8, %rdx
	vmovsd	%xmm1, (%rcx)
	cmpq	%rdx, %rdi
	jne	.L886
.L887:
	movq	288(%rsp), %rax
	shrq	%rax
	leaq	0(%rbp,%rax,8), %rax
.L880:
	vmovsd	(%rax), %xmm13
	movl	272(%rsp), %eax
	testl	%eax, %eax
	jle	.L999
	movslq	280(%rsp), %r10
	movq	112(%rsp), %rdx
	movq	176(%rsp), %rdi
	movl	%eax, %ecx
	movq	%r13, 272(%rsp)
	xorl	%r9d, %r9d
	vxorpd	%xmm14, %xmm14, %xmm14
	movq	%rbp, %r13
	xorl	%r8d, %r8d
	salq	$3, %rcx
	leaq	0(,%r10,8), %rbp
	movl	%eax, %r10d
	.p2align 4
	.p2align 3
.L889:
	leaq	(%r14,%r9,8), %r11
	xorl	%eax, %eax
	.p2align 6
	.p2align 4
	.p2align 3
.L892:
	vmovsd	(%rdx,%rax), %xmm0
	vsubsd	(%r11,%rax), %xmm0, %xmm0
	addq	$8, %rax
	vandpd	.LC13(%rip), %xmm0, %xmm0
	vmaxsd	%xmm14, %xmm0, %xmm1
	vmovapd	%xmm1, %xmm14
	cmpq	%rcx, %rax
	jne	.L892
	incl	%r8d
	addq	%rbp, %rdx
	addq	%rdi, %r9
	cmpl	%r8d, %r10d
	jne	.L889
	movq	%r13, %rbp
	movq	272(%rsp), %r13
.L888:
	movq	112(%rsp), %rax
	testq	%rax, %rax
	je	.L893
	movq	%rax, %rcx
	call	*__imp__aligned_free(%rip)
.L893:
	testq	%rbp, %rbp
	je	.L894
	movq	48(%rsp), %rdx
	movq	%rbp, %rcx
	subq	%rbp, %rdx
	call	_ZdlPvy
.L894:
	movq	328(%rsp), %rcx
	movq	%r13, 1248(%rsp)
	movl	$6, %r8d
	movl	$1852141679, 0(%r13)
	movw	$28781, 4(%r13)
	movb	$0, 1270(%rsp)
	movq	$6, 1256(%rsp)
	vmovsd	504(%rsp), %xmm15
	movq	(%rcx), %rax
	vdivsd	%xmm13, %xmm15, %xmm15
	movq	-24(%rax), %rdx
	addq	%rcx, %rdx
	movl	24(%rdx), %eax
	movq	$18, 16(%rdx)
	andb	$79, %al
	orl	$32, %eax
	movl	%eax, 24(%rdx)
	movq	%r13, %rdx
.LEHB63:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	(%rax), %rdx
	movq	%rax, %rcx
	movq	-24(%rdx), %rdx
	movq	$10, 16(%rax,%rdx)
	vmovd	%xmm8, %edx
	call	_ZNSolsEi
	movq	(%rax), %rdx
	vmovapd	%xmm13, %xmm1
	movq	%rax, %rcx
	movq	-24(%rdx), %rdx
	movq	$14, 16(%rax,%rdx)
	call	_ZNSo9_M_insertIdEERSoT_
	movq	(%rax), %rdx
	vmovapd	%xmm15, %xmm1
	movq	%rax, %rcx
	movq	-24(%rdx), %rdx
	movq	$12, 16(%rax,%rdx)
	call	_ZNSo9_M_insertIdEERSoT_
	movq	%rax, %rcx
	movq	(%rax), %rax
	vmovapd	%xmm14, %xmm1
	movq	-24(%rax), %rdx
	addq	%rcx, %rdx
	movl	24(%rdx), %eax
	andl	$-261, %eax
	orb	$1, %ah
	movl	%eax, 24(%rdx)
	call	_ZNSo9_M_insertIdEERSoT_
	movq	%rax, %rcx
	movq	(%rax), %rax
	movl	$1, %r8d
	movq	-24(%rax), %rdx
	addq	%rcx, %rdx
	movl	24(%rdx), %eax
	andl	$-261, %eax
	orl	$4, %eax
	movl	%eax, 24(%rdx)
	leaq	.LC4(%rip), %rdx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movl	500(%rsp), %edx
	movq	312(%rsp), %rcx
	call	_ZNSolsEi
	movq	%rax, %rdi
	movq	(%rax), %rax
	movb	$44, 489(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	je	.L901
	leaq	489(%rsp), %rdx
	movl	$1, %r8d
	movq	%rdi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
.L902:
	vmovd	%xmm8, %edx
	movq	%rdi, %rcx
	call	_ZNSolsEi
	movq	%rax, %rdi
	movq	(%rax), %rax
	movb	$44, 490(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	je	.L903
	leaq	490(%rsp), %rdx
	movl	$1, %r8d
	movq	%rdi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
.L904:
	movq	1256(%rsp), %r8
	movq	1248(%rsp), %rdx
	movq	%rdi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
	movq	(%rax), %rax
	movb	$44, 491(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	je	.L905
	leaq	491(%rsp), %rdx
	movl	$1, %r8d
	movq	%rdi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
.L906:
	vmovapd	%xmm13, %xmm1
	movq	%rdi, %rcx
	call	_ZNSo9_M_insertIdEERSoT_
	movq	%rax, %rdi
	movq	(%rax), %rax
	movb	$44, 492(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	je	.L907
	leaq	492(%rsp), %rdx
	movl	$1, %r8d
	movq	%rdi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
.L908:
	vmovapd	%xmm15, %xmm1
	movq	%rdi, %rcx
	call	_ZNSo9_M_insertIdEERSoT_
	movq	%rax, %rdi
	movq	(%rax), %rax
	movb	$44, 493(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	je	.L909
	leaq	493(%rsp), %rdx
	movl	$1, %r8d
	movq	%rdi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
.L910:
	vmovapd	%xmm14, %xmm1
	movq	%rdi, %rcx
	call	_ZNSo9_M_insertIdEERSoT_
	movq	%rax, %rcx
	movq	(%rax), %rax
	movb	$10, 494(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rcx,%rax)
	je	.L911
	leaq	494(%rsp), %rdx
	movl	$1, %r8d
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
.LEHE63:
.L912:
	movq	1248(%rsp), %rcx
	cmpq	%r13, %rcx
	je	.L913
	movq	1264(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L913:
	movq	$0, 272(%rsp)
	movl	$0, 280(%rsp)
	xorl	%edi, %edi
	xorl	%ebp, %ebp
	movl	$0, 288(%rsp)
	movq	$0, 48(%rsp)
	movq	$0, 112(%rsp)
	jmp	.L924
.L1210:
	vmovsd	%xmm0, (%rdi)
	addq	$8, %rdi
	cmpl	%r15d, %ebp
	je	.L1207
.L920:
	movq	568(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L921
	call	*__imp__aligned_free(%rip)
.L921:
	cmpl	%ebp, %r12d
	je	.L1208
.L1000:
	incl	%ebp
.L924:
	movq	264(%rsp), %rcx
	vmovq	%xmm7, 560(%rsp)
	movl	$32, %edx
.LEHB64:
	call	*__imp__aligned_malloc(%rip)
.LEHE64:
	testq	%rax, %rax
	je	.L1209
	movslq	564(%rsp), %rdx
	movslq	560(%rsp), %r8
	movq	%rax, %rcx
	movq	%rax, 568(%rsp)
	imulq	%rdx, %r8
	movq	%rsi, %rdx
	salq	$3, %r8
	call	memcpy
	call	_ZNSt6chrono3_V212system_clock3nowEv
	leaq	_ZL12gauss_openmpR6Matrixib._omp_fn.0(%rip), %rcx
	xorl	%r9d, %r9d
	vmovd	%xmm8, %r8d
	movq	%rbx, %rdx
	vmovq	%rax, %xmm13
	movb	$1, 1256(%rsp)
	vmovq	%xmm9, 1248(%rsp)
	call	GOMP_parallel
	call	_ZNSt6chrono3_V212system_clock3nowEv
	vmovq	%xmm13, %rcx
	subq	%rcx, %rax
	vcvtsi2sdq	%rax, %xmm6, %xmm0
	vdivsd	%xmm10, %xmm0, %xmm0
	vmovsd	%xmm0, 1248(%rsp)
	cmpq	48(%rsp), %rdi
	jne	.L1210
	movq	112(%rsp), %rax
	movq	304(%rsp), %rcx
	movq	%rbx, %rdx
	movq	%rdi, 744(%rsp)
	movq	%rdi, 752(%rsp)
	movq	%rax, 736(%rsp)
.LEHB65:
	call	_ZNSt6vectorIdSaIdEE17_M_realloc_appendIJRKdEEEvDpOT_
.LEHE65:
	movq	736(%rsp), %rax
	movq	744(%rsp), %rdi
	movq	%rax, 112(%rsp)
	movq	752(%rsp), %rax
	movq	%rax, 48(%rsp)
	cmpl	%r15d, %ebp
	jne	.L920
.L1207:
	movq	272(%rsp), %rcx
	call	*__imp__aligned_free(%rip)
	movl	560(%rsp), %eax
	movl	%eax, 288(%rsp)
	movl	564(%rsp), %eax
	movl	%eax, 280(%rsp)
	movq	568(%rsp), %rax
	movq	%rax, 272(%rsp)
	cmpl	%ebp, %r12d
	jne	.L1000
.L1208:
	movq	112(%rsp), %r15
	movq	%r15, %rax
	movq	%r15, %rcx
	cmpq	%r15, %rdi
	je	.L925
	movq	%rdi, %r12
	movl	$63, %r8d
	movq	%rdi, %rdx
	subq	%r15, %r12
	movq	%r12, %rbp
	sarq	$3, %rbp
	lzcntq	%rbp, %rax
	subl	%eax, %r8d
	movslq	%r8d, %r8
	addq	%r8, %r8
	call	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExSt4lessIvEEvT_S9_T0_T1_.isra.0
	cmpq	$128, %r12
	jle	.L926
	leaq	128(%r15), %r12
	movq	%r15, %rcx
	movq	%r12, %rdx
	call	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEESt4lessIvEEvT_S9_T0_.isra.0
	cmpq	%r12, %rdi
	je	.L927
	movq	%r12, %rcx
.L931:
	vmovsd	(%rcx), %xmm1
	vmovsd	-8(%rcx), %xmm0
	movq	%rcx, %rdx
	leaq	-8(%rcx), %rax
	vcomisd	%xmm1, %xmm0
	jbe	.L928
	.p2align 5
	.p2align 4
	.p2align 3
.L930:
	vmovsd	%xmm0, 8(%rax)
	movq	%rax, %rdx
	vmovsd	-8(%rax), %xmm0
	subq	$8, %rax
	vcomisd	%xmm1, %xmm0
	ja	.L930
.L928:
	addq	$8, %rcx
	vmovsd	%xmm1, (%rdx)
	cmpq	%rcx, %rdi
	jne	.L931
.L932:
	movq	112(%rsp), %rdi
	movq	%rbp, %rax
	shrq	%rax
	leaq	(%rdi,%rax,8), %rax
.L925:
	movl	288(%rsp), %ebp
	vmovsd	(%rax), %xmm12
	testl	%ebp, %ebp
	jle	.L1002
	movslq	280(%rsp), %r10
	movq	272(%rsp), %rdx
	movq	176(%rsp), %rdi
	movl	%ebp, %ecx
	xorl	%r9d, %r9d
	vxorpd	%xmm13, %xmm13, %xmm13
	salq	$3, %rcx
	xorl	%r8d, %r8d
	salq	$3, %r10
	.p2align 4
	.p2align 3
.L934:
	leaq	(%r14,%r9,8), %r11
	xorl	%eax, %eax
	.p2align 6
	.p2align 4
	.p2align 3
.L937:
	vmovsd	(%rdx,%rax), %xmm0
	vsubsd	(%r11,%rax), %xmm0, %xmm0
	addq	$8, %rax
	vandpd	.LC13(%rip), %xmm0, %xmm0
	vmaxsd	%xmm13, %xmm0, %xmm1
	vmovapd	%xmm1, %xmm13
	cmpq	%rcx, %rax
	jne	.L937
	incl	%r8d
	addq	%r10, %rdx
	addq	%rdi, %r9
	cmpl	%ebp, %r8d
	jne	.L934
.L933:
	movq	272(%rsp), %rax
	testq	%rax, %rax
	je	.L938
	movq	%rax, %rcx
	call	*__imp__aligned_free(%rip)
.L938:
	movq	112(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L939
	movq	48(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L939:
	movq	328(%rsp), %rcx
	movabsq	$7016450359772409967, %rax
	movq	%r13, 1248(%rsp)
	movl	$10, %r8d
	movq	%rax, 0(%r13)
	movw	$30838, 8(%r13)
	movb	$0, 1274(%rsp)
	movq	$10, 1256(%rsp)
	vmovsd	504(%rsp), %xmm14
	movq	(%rcx), %rax
	vdivsd	%xmm12, %xmm14, %xmm14
	movq	-24(%rax), %rdx
	addq	%rcx, %rdx
	movl	24(%rdx), %eax
	movq	$18, 16(%rdx)
	andb	$79, %al
	orl	$32, %eax
	movl	%eax, 24(%rdx)
	movq	%r13, %rdx
.LEHB66:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	(%rax), %rdx
	movq	%rax, %rcx
	movq	-24(%rdx), %rdx
	movq	$10, 16(%rax,%rdx)
	vmovd	%xmm8, %edx
	call	_ZNSolsEi
	movq	(%rax), %rdx
	vmovapd	%xmm12, %xmm1
	movq	%rax, %rcx
	movq	-24(%rdx), %rdx
	movq	$14, 16(%rax,%rdx)
	call	_ZNSo9_M_insertIdEERSoT_
	movq	(%rax), %rdx
	vmovapd	%xmm14, %xmm1
	movq	%rax, %rcx
	movq	-24(%rdx), %rdx
	movq	$12, 16(%rax,%rdx)
	call	_ZNSo9_M_insertIdEERSoT_
	movq	%rax, %rcx
	movq	(%rax), %rax
	vmovapd	%xmm13, %xmm1
	movq	-24(%rax), %rdx
	addq	%rcx, %rdx
	movl	24(%rdx), %eax
	andl	$-261, %eax
	orb	$1, %ah
	movl	%eax, 24(%rdx)
	call	_ZNSo9_M_insertIdEERSoT_
	movq	%rax, %rcx
	movq	(%rax), %rax
	movl	$1, %r8d
	movq	-24(%rax), %rdx
	addq	%rcx, %rdx
	movl	24(%rdx), %eax
	andl	$-261, %eax
	orl	$4, %eax
	movl	%eax, 24(%rdx)
	leaq	.LC4(%rip), %rdx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movl	500(%rsp), %edx
	movq	312(%rsp), %rcx
	call	_ZNSolsEi
	movq	%rax, %rdi
	movq	(%rax), %rax
	movb	$44, 495(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	je	.L945
	leaq	495(%rsp), %rdx
	movl	$1, %r8d
	movq	%rdi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
.L946:
	vmovd	%xmm8, %edx
	movq	%rdi, %rcx
	call	_ZNSolsEi
	movq	%rax, %rdi
	movq	(%rax), %rax
	movb	$44, 496(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	je	.L947
	leaq	496(%rsp), %rdx
	movl	$1, %r8d
	movq	%rdi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
.L948:
	movq	1256(%rsp), %r8
	movq	1248(%rsp), %rdx
	movq	%rdi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
	movq	(%rax), %rax
	movb	$44, 497(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	je	.L949
	leaq	497(%rsp), %rdx
	movl	$1, %r8d
	movq	%rdi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
.L950:
	vmovapd	%xmm12, %xmm1
	movq	%rdi, %rcx
	call	_ZNSo9_M_insertIdEERSoT_
	movq	%rax, %rdi
	movq	(%rax), %rax
	movb	$44, 498(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	je	.L951
	leaq	498(%rsp), %rdx
	movl	$1, %r8d
	movq	%rdi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
.L952:
	vmovapd	%xmm14, %xmm1
	movq	%rdi, %rcx
	call	_ZNSo9_M_insertIdEERSoT_
	movq	%rax, %rdi
	movq	(%rax), %rax
	movb	$44, 499(%rsp)
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rdi,%rax)
	je	.L953
	leaq	499(%rsp), %rdx
	movl	$1, %r8d
	movq	%rdi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rdi
.L954:
	vmovapd	%xmm13, %xmm1
	movq	%rdi, %rcx
	call	_ZNSo9_M_insertIdEERSoT_
	movb	$10, 560(%rsp)
	movq	%rax, %rcx
	movq	(%rax), %rax
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rcx,%rax)
	je	.L955
	movl	$1, %r8d
	vmovq	%xmm9, %rdx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
.LEHE66:
.L956:
	movq	1248(%rsp), %rcx
	cmpq	%r13, %rcx
	je	.L840
	movq	1264(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L840:
	addq	$4, 248(%rsp)
	movq	248(%rsp), %rax
	cmpq	%rax, 360(%rsp)
	jne	.L958
.L839:
	movq	__imp__aligned_free(%rip), %rdi
	movq	%r14, %rcx
	call	*%rdi
	movq	%rsi, %rcx
	call	*%rdi
	addq	$4, 376(%rsp)
	movq	376(%rsp), %rax
	cmpq	%rax, 384(%rsp)
	jne	.L959
.L771:
	movq	328(%rsp), %rsi
	movl	$15, %r8d
	leaq	.LC52(%rip), %rdx
	movq	%rsi, %rcx
.LEHB67:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	712(%rsp), %r8
	movq	704(%rsp), %rdx
	movq	%rsi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	.refptr._ZTVSt14basic_ofstreamIcSt11char_traitsIcEE(%rip), %rsi
	movq	%rax, %rcx
	movq	.refptr._ZTVSt13basic_filebufIcSt11char_traitsIcEE(%rip), %rax
	movl	$1, %r8d
	leaq	.LC4(%rip), %rdx
	addq	$24, %rsi
	addq	$16, %rax
	vmovq	%rsi, %xmm6
	vpinsrq	$1, %rax, %xmm6, %xmm6
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
.LEHE67:
	movq	.refptr._ZTVSt14basic_ofstreamIcSt11char_traitsIcEE(%rip), %rax
	leaq	776(%rsp), %rcx
	vmovdqu	%xmm6, 768(%rsp)
	addq	$64, %rax
	movq	%rax, 984(%rsp)
.LEHB68:
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEE5closeEv
.LEHE68:
.L961:
	leaq	848(%rsp), %rcx
	call	_ZNSt12__basic_fileIcED1Ev
	movq	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	leaq	832(%rsp), %rcx
	addq	$16, %rax
	movq	%rax, 776(%rsp)
	call	_ZNSt6localeD1Ev
	movq	416(%rsp), %rax
	movq	424(%rsp), %rsi
	leaq	984(%rsp), %rcx
	movq	%rax, 768(%rsp)
	movq	-24(%rax), %rax
	movq	%rsi, 768(%rsp,%rax)
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	addq	$16, %rax
	movq	%rax, 984(%rsp)
	call	_ZNSt8ios_baseD2Ev
	jmp	.L747
.L911:
	movl	$10, %edx
.LEHB69:
	call	_ZNSo3putEc
	jmp	.L912
.L909:
	movl	$44, %edx
	movq	%rdi, %rcx
	call	_ZNSo3putEc
	jmp	.L910
.L907:
	movl	$44, %edx
	movq	%rdi, %rcx
	call	_ZNSo3putEc
	jmp	.L908
.L905:
	movl	$44, %edx
	movq	%rdi, %rcx
	call	_ZNSo3putEc
	jmp	.L906
.L903:
	movl	$44, %edx
	movq	%rdi, %rcx
	call	_ZNSo3putEc
	jmp	.L904
.L901:
	movl	$44, %edx
	movq	%rdi, %rcx
	call	_ZNSo3putEc
.LEHE69:
	jmp	.L902
.L955:
	movl	$10, %edx
.LEHB70:
	call	_ZNSo3putEc
	jmp	.L956
.L953:
	movl	$44, %edx
	movq	%rdi, %rcx
	call	_ZNSo3putEc
	jmp	.L954
.L951:
	movl	$44, %edx
	movq	%rdi, %rcx
	call	_ZNSo3putEc
	jmp	.L952
.L949:
	movl	$44, %edx
	movq	%rdi, %rcx
	call	_ZNSo3putEc
	jmp	.L950
.L947:
	movl	$44, %edx
	movq	%rdi, %rcx
	call	_ZNSo3putEc
	jmp	.L948
.L945:
	movl	$44, %edx
	movq	%rdi, %rcx
	call	_ZNSo3putEc
.LEHE70:
	jmp	.L946
.L864:
	movl	$10, %edx
.LEHB71:
	call	_ZNSo3putEc
	jmp	.L865
.L862:
	movl	$44, %edx
	movq	%rdi, %rcx
	call	_ZNSo3putEc
.LEHE71:
	jmp	.L863
.L843:
	movl	$44, %edx
	movq	%rdi, %rcx
.LEHB72:
	call	_ZNSo3putEc
	jmp	.L844
.L841:
	movl	$44, %edx
	movq	%rdi, %rcx
	call	_ZNSo3putEc
.LEHE72:
	jmp	.L842
.L860:
	movl	$44, %edx
	movq	%rdi, %rcx
.LEHB73:
	call	_ZNSo3putEc
	jmp	.L861
.L858:
	movl	$44, %edx
	movq	%rdi, %rcx
	call	_ZNSo3putEc
	jmp	.L859
.L856:
	movl	$44, %edx
	movq	%rdi, %rcx
	call	_ZNSo3putEc
	jmp	.L857
.L854:
	movl	$44, %edx
	movq	%rdi, %rcx
	call	_ZNSo3putEc
.LEHE73:
	jmp	.L855
.L851:
	movl	$10, %edx
.LEHB74:
	call	_ZNSo3putEc
	jmp	.L852
.L849:
	movl	$44, %edx
	movq	%rdi, %rcx
	call	_ZNSo3putEc
	jmp	.L850
.L847:
	movl	$44, %edx
	movq	%rdi, %rcx
	call	_ZNSo3putEc
	jmp	.L848
.L845:
	movl	$44, %edx
	movq	%rdi, %rcx
	call	_ZNSo3putEc
.LEHE74:
	jmp	.L846
.L926:
	movq	112(%rsp), %rcx
	movq	%rdi, %rdx
	call	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEESt4lessIvEEvT_S9_T0_.isra.0
	jmp	.L932
.L1155:
	movq	%rdx, %rcx
	addq	$8, %rdx
	vmovsd	%xmm1, (%rcx)
	cmpq	%rdx, %rdi
	jne	.L886
	jmp	.L887
.L881:
	movq	%rdi, %rdx
	movq	%rbp, %rcx
	call	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEESt4lessIvEEvT_S9_T0_.isra.0
	jmp	.L887
.L992:
	xorl	%r8d, %r8d
	jmp	.L815
.L991:
	movq	%rcx, %rsi
	xorl	%eax, %eax
	movl	272(%rsp), %ecx
	leaq	0(,%rsi,8), %rdx
	jmp	.L812
.L791:
	movq	272(%rsp), %r14
	movq	296(%rsp), %r13
	movq	288(%rsp), %rsi
	vmovdqa	%xmm15, %xmm7
	cmpl	$1, %r12d
	je	.L776
	movq	%rdi, %rbp
	leaq	0(,%rdi,8), %rdi
	leal	-1(%r12), %r11d
	vmovsd	.LC26(%rip), %xmm8
	leaq	(%r14,%rbp), %rdx
	vmovq	%rdi, %xmm12
	vmovsd	.LC3(%rip), %xmm13
	vmovsd	.LC42(%rip), %xmm10
	leaq	(%rsi,%rdx,8), %rdi
	vmovsd	.LC43(%rip), %xmm9
	movq	3744(%rsp), %rax
	movl	%r11d, 280(%rsp)
	movq	%rdi, 320(%rsp)
	movl	%r12d, %edi
	movq	%r13, 400(%rsp)
	movl	%r12d, 112(%rsp)
	vmovq	%rbx, %xmm15
	vmovq	%rsi, %xmm14
	shrl	$3, %edi
	movl	%edi, 288(%rsp)
	movl	%r12d, %edi
	andl	$-8, %edi
	movl	%edi, 392(%rsp)
	movl	%r12d, %edi
	movq	%rbp, %r12
	movl	$1, %ebp
	andl	$7, %edi
	movl	%edi, 296(%rsp)
.L807:
	leaq	-1(%r12), %rcx
	movl	392(%rsp), %esi
	movl	$4, %r15d
	vmovq	%xmm14, %rbx
	movq	%rcx, 248(%rsp)
	cmpl	%r15d, %ebp
	leaq	(%rbx,%r12,8), %r13
	vmovq	%xmm15, %rdi
	cmovle	%ebp, %r15d
	xorl	%r14d, %r14d
	movl	%r15d, 272(%rsp)
	movq	%rbx, %r15
.L806:
	cmpq	$623, %rax
	ja	.L1211
.L793:
	leaq	1(%rax), %rcx
	movl	1248(%rsp,%rax,4), %eax
	movq	%rcx, 3744(%rsp)
	movq	%rcx, %r8
	movl	%eax, %edx
	shrl	$11, %edx
	xorl	%edx, %eax
	movl	%eax, %edx
	sall	$7, %edx
	andl	$-1658038656, %edx
	xorl	%edx, %eax
	movl	%eax, %edx
	sall	$15, %edx
	andl	$-272236544, %edx
	xorl	%eax, %edx
	movl	%edx, %eax
	shrl	$18, %eax
	xorl	%edx, %eax
	xorl	%edx, %edx
	divl	%ebp
	movl	%edx, 48(%rsp)
	jmp	.L796
	.p2align 4
	.p2align 3
.L795:
	leaq	1(%rdx), %r8
	movl	1248(%rsp,%rdx,4), %edx
	movq	%r8, 3744(%rsp)
	movl	%edx, %ecx
	shrl	$11, %ecx
	xorl	%edx, %ecx
	movl	%ecx, %edx
	sall	$7, %edx
	andl	$-1658038656, %edx
	xorl	%ecx, %edx
	movl	%edx, %ecx
	sall	$15, %ecx
	andl	$-272236544, %ecx
	xorl	%edx, %ecx
	movl	%ecx, %edx
	shrl	$18, %edx
	xorl	%ecx, %edx
	salq	$32, %rdx
	orq	%rbx, %rdx
	vcvtusi2sdq	%rdx, %xmm6, %xmm0
	vmulsd	%xmm8, %xmm0, %xmm0
	vcomisd	%xmm0, %xmm13
	ja	.L1212
.L796:
	cmpq	$623, %r8
	ja	.L1213
.L794:
	movl	1248(%rsp,%r8,4), %eax
	leaq	1(%r8), %rdx
	movq	%rdx, 3744(%rsp)
	movl	%eax, %ecx
	shrl	$11, %ecx
	xorl	%ecx, %eax
	movl	%eax, %ecx
	sall	$7, %ecx
	andl	$-1658038656, %ecx
	xorl	%ecx, %eax
	movl	%eax, %ecx
	sall	$15, %ecx
	andl	$-272236544, %ecx
	xorl	%ecx, %eax
	movl	%eax, %ecx
	movl	%eax, %ebx
	shrl	$18, %ecx
	xorl	%ecx, %ebx
	cmpq	$623, %rdx
	jbe	.L795
	movq	%rdi, %rcx
	vzeroupper
	call	_ZNSt23mersenne_twister_engineIjLy32ELy624ELy397ELy31ELj2567483615ELy11ELj4294967295ELy7ELj2636928640ELy15ELj4022730752ELy18ELj1812433253EE11_M_gen_randEv
	movq	3744(%rsp), %rdx
	jmp	.L795
	.p2align 4
	.p2align 3
.L1213:
	movq	%rdi, %rcx
	vzeroupper
	call	_ZNSt23mersenne_twister_engineIjLy32ELy624ELy397ELy31ELj2567483615ELy11ELj4294967295ELy7ELj2636928640ELy15ELj4022730752ELy18ELj1812433253EE11_M_gen_randEv
	movq	3744(%rsp), %r8
	jmp	.L794
.L1211:
	movq	%rdi, %rcx
	vzeroupper
	call	_ZNSt23mersenne_twister_engineIjLy32ELy624ELy397ELy31ELj2567483615ELy11ELj4294967295ELy7ELj2636928640ELy15ELj4022730752ELy18ELj1812433253EE11_M_gen_randEv
	movq	3744(%rsp), %rax
	jmp	.L793
.L988:
	movq	320(%rsp), %rcx
	movq	%r13, %rdx
	subq	%r12, %rbx
	.p2align 5
	.p2align 4
	.p2align 3
.L798:
	vmovsd	(%rdx,%rbx,8), %xmm1
	vfmadd213sd	(%rdx), %xmm0, %xmm1
	addq	$8, %rdx
	vmovsd	%xmm1, -8(%rdx)
	cmpq	%rcx, %rdx
	jne	.L798
	jmp	.L803
.L1200:
	movl	112(%rsp), %r8d
	cmpl	$2, 280(%rsp)
	jbe	.L989
	xorl	%edx, %edx
	xorl	%ecx, %ecx
	jmp	.L801
.L990:
	xorl	%r9d, %r9d
	jmp	.L804
.L989:
	xorl	%r9d, %r9d
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	jmp	.L800
.L828:
	movl	$44, %edx
	movq	%rdi, %rcx
.LEHB75:
	call	_ZNSo3putEc
	jmp	.L829
.L826:
	movl	$44, %edx
	movq	%rdi, %rcx
	call	_ZNSo3putEc
	jmp	.L827
.L1002:
	vxorpd	%xmm13, %xmm13, %xmm13
	jmp	.L933
.L999:
	vxorpd	%xmm14, %xmm14, %xmm14
	jmp	.L888
.L867:
	vmovsd	0, %xmm0
	ud2
.L836:
	movl	$10, %edx
	call	_ZNSo3putEc
	jmp	.L837
.L834:
	movl	$44, %edx
	movq	%rdi, %rcx
	call	_ZNSo3putEc
	jmp	.L835
.L832:
	movl	$44, %edx
	movq	%rdi, %rcx
	call	_ZNSo3putEc
	jmp	.L833
.L830:
	movl	$44, %edx
	movq	%rdi, %rcx
	call	_ZNSo3putEc
.LEHE75:
	jmp	.L831
.L927:
	movq	112(%rsp), %rax
	shrq	%rbp
	leaq	(%rax,%rbp,8), %rax
	jmp	.L925
.L1202:
	vmovsd	.LC3(%rip), %xmm13
	xorl	%r11d, %r11d
	jmp	.L810
.L1179:
	movl	32(%rdi), %edx
	orl	$4, %edx
.LEHB76:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.LEHE76:
	jmp	.L751
.L1186:
	movq	%r13, %rcx
	jmp	.L702
.L985:
	leaq	768(%rsp), %rax
	movl	$3, 260(%rsp)
	movq	%rax, 312(%rsp)
	jmp	.L686
.L1190:
	movq	%r13, %rcx
	jmp	.L720
.L762:
	movq	304(%rsp), %rcx
	leaq	1344(%rsp), %rdx
.LEHB77:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
.LEHE77:
	jmp	.L764
.L1195:
	movq	%r13, %rcx
	jmp	.L731
.L1015:
.L1172:
	movq	%rbx, %rcx
	vzeroupper
	movq	%rax, %rbx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	__imp__aligned_free(%rip), %rdi
.L900:
	movq	%r14, %rcx
	call	*%rdi
.L976:
	movq	%rsi, %rcx
	call	*%rdi
.L761:
	movq	312(%rsp), %rcx
	leaq	704(%rsp), %rdi
	call	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
.L756:
	movq	%rdi, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	cmpq	$0, 344(%rsp)
	je	.L979
	movq	368(%rsp), %rdx
	movq	344(%rsp), %rcx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L979:
	cmpq	$0, 336(%rsp)
	je	.L980
	movq	352(%rsp), %rdx
	movq	336(%rsp), %rcx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L980:
	movq	%rbx, %rcx
.LEHB78:
	call	_Unwind_Resume
.LEHE78:
.L1030:
	movq	__imp__aligned_free(%rip), %rdi
	movq	%rax, %rbx
	vzeroupper
.L870:
	cmpq	$0, 112(%rsp)
	je	.L898
	movq	112(%rsp), %rcx
	call	*%rdi
.L898:
	testq	%rbp, %rbp
	je	.L900
	movq	48(%rsp), %rdx
	movq	%rbp, %rcx
	subq	%rbp, %rdx
	call	_ZdlPvy
	jmp	.L900
.L1016:
	jmp	.L1172
.L1205:
.LEHB79:
	call	_ZL21aligned_malloc_doubley.part.0
.LEHE79:
.L1027:
	movq	%rax, %rbx
	movq	568(%rsp), %rcx
	movq	688(%rsp), %rax
	movq	672(%rsp), %rbp
	movq	__imp__aligned_free(%rip), %rdi
	movq	%rax, 48(%rsp)
	testq	%rcx, %rcx
	je	.L1214
	vzeroupper
	call	*%rdi
	jmp	.L870
.L1214:
	vzeroupper
	jmp	.L870
.L1209:
.LEHB80:
	call	_ZL21aligned_malloc_doubley.part.0
.LEHE80:
.L1028:
	movq	%rax, %rbx
	movq	736(%rsp), %rax
	movq	568(%rsp), %rcx
	movq	__imp__aligned_free(%rip), %rdi
	movq	%rax, 112(%rsp)
	movq	752(%rsp), %rax
	movq	%rax, 48(%rsp)
	testq	%rcx, %rcx
	je	.L1215
	vzeroupper
	call	*%rdi
	jmp	.L916
.L1031:
	movq	__imp__aligned_free(%rip), %rdi
	movq	%rax, %rbx
	vzeroupper
.L916:
	cmpq	$0, 272(%rsp)
	je	.L943
	movq	272(%rsp), %rcx
	call	*%rdi
.L943:
	cmpq	$0, 112(%rsp)
	je	.L900
	movq	48(%rsp), %rdx
	movq	112(%rsp), %rcx
	subq	%rcx, %rdx
	call	_ZdlPvy
	jmp	.L900
.L1215:
	vzeroupper
	jmp	.L916
.L1005:
.L1171:
	movq	%rbx, %rcx
	movq	%rax, %rsi
	vzeroupper
	leaq	704(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L966:
	movq	312(%rsp), %rcx
	movq	%rsi, %rbx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L756
.L1183:
	leaq	.LC5(%rip), %rcx
	leaq	704(%rsp), %rdi
.LEHB81:
	call	_ZSt19__throw_logic_errorPKc
.LEHE81:
.L1032:
	movq	%rax, %rbx
	leaq	704(%rsp), %rdi
	vzeroupper
	jmp	.L756
.L1174:
	leaq	.LC5(%rip), %rcx
.LEHB82:
	call	_ZSt19__throw_logic_errorPKc
.LEHE82:
.L1197:
	leaq	.LC6(%rip), %rcx
.LEHB83:
	call	_ZSt20__throw_out_of_rangePKc
.L1018:
	leaq	672(%rsp), %rcx
	movq	%rax, %rsi
	vzeroupper
	call	_ZZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PyS9_EN11_Save_errnoD1Ev
.L740:
	movq	%rbx, %rcx
	leaq	704(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L966
.L1196:
	leaq	.LC6(%rip), %rcx
	call	_ZSt24__throw_invalid_argumentPKc
.LEHE83:
.L1007:
	movq	%rax, %rsi
	vzeroupper
	jmp	.L740
.L1009:
	movq	304(%rsp), %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L761
.L1180:
.LEHB84:
	call	_ZL21aligned_malloc_doubley.part.0
.LEHE84:
.L1010:
	movq	__imp__aligned_free(%rip), %rdi
	movq	%rax, %rbx
	vzeroupper
	jmp	.L976
.L1201:
.LEHB85:
	call	_ZL21aligned_malloc_doubley.part.0
.LEHE85:
.L1011:
	movq	__imp__aligned_free(%rip), %rdi
	movq	%rax, %rbx
	vzeroupper
	jmp	.L900
.L1012:
	jmp	.L1172
.L1013:
	jmp	.L1172
.L1014:
	jmp	.L1172
.L1024:
	addq	$16, %rsi
	leaq	1344(%rsp), %rcx
	movq	%rax, %rbx
	movq	%rsi, 1272(%rsp)
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	leaq	1328(%rsp), %rcx
	addq	$16, %rax
	movq	%rax, 1272(%rsp)
	call	_ZNSt6localeD1Ev
	movq	-24(%r12), %rax
	movq	112(%rsp), %rsi
	xorl	%ecx, %ecx
	movq	%rsi, 1248(%rsp,%rax)
	movq	-24(%rbp), %rax
	movq	48(%rsp), %rsi
	movq	%rbp, 1264(%rsp)
	movq	%rsi, 1264(%rsp,%rax)
	movq	-24(%rdi), %rax
	movq	%rdi, 1248(%rsp)
	movq	%r14, 1248(%rsp,%rax)
	movq	%rcx, 1256(%rsp)
.L759:
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	leaq	1376(%rsp), %rcx
	addq	$16, %rax
	movq	%rax, 1376(%rsp)
	call	_ZNSt8ios_baseD2Ev
	jmp	.L761
.L1022:
	movq	%rax, %rsi
	vzeroupper
.L768:
	movq	%rbx, %rcx
	movq	%rsi, %rbx
	call	_ZNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEED1Ev
	jmp	.L761
.L1017:
	jmp	.L1172
.L1029:
	movq	%rax, %rcx
	vzeroupper
	call	__cxa_begin_catch
	call	__cxa_end_catch
	jmp	.L961
.L1023:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L759
.L1025:
	movq	%rax, %rbx
	movq	-24(%rdi), %rax
	xorl	%r8d, %r8d
	movq	%rdi, 1248(%rsp)
	movq	%r14, 1248(%rsp,%rax)
	movq	%r8, 1256(%rsp)
	vzeroupper
	jmp	.L759
.L1008:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L761
.L1026:
	movq	304(%rsp), %rcx
	movq	%rax, %rsi
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L768
.L1003:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L979
.L1192:
	leaq	.LC5(%rip), %rcx
	leaq	704(%rsp), %rdi
.LEHB86:
	call	_ZSt19__throw_logic_errorPKc
.L1187:
	leaq	.LC5(%rip), %rcx
	leaq	704(%rsp), %rdi
	call	_ZSt19__throw_logic_errorPKc
.LEHE86:
.L1004:
	movq	%rax, %rsi
	vzeroupper
	jmp	.L966
.L1021:
	leaq	776(%rsp), %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEED1Ev
.L754:
	movq	416(%rsp), %rax
	movq	424(%rsp), %rsi
	movq	%rax, 768(%rsp)
	movq	-24(%rax), %rax
	movq	%rsi, 768(%rsp,%rax)
.L755:
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	leaq	984(%rsp), %rcx
	leaq	704(%rsp), %rdi
	addq	$16, %rax
	movq	%rax, 984(%rsp)
	call	_ZNSt8ios_baseD2Ev
	jmp	.L756
.L1006:
	jmp	.L1171
.L1020:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L754
.L1019:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L755
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
	.align 4
.LLSDA11957:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATT11957-.LLSDATTD11957
.LLSDATTD11957:
	.byte	0x1
	.uleb128 .LLSDACSE11957-.LLSDACSB11957
.LLSDACSB11957:
	.uleb128 .LEHB31-.LFB11957
	.uleb128 .LEHE31-.LEHB31
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB32-.LFB11957
	.uleb128 .LEHE32-.LEHB32
	.uleb128 .L1003-.LFB11957
	.uleb128 0
	.uleb128 .LEHB33-.LFB11957
	.uleb128 .LEHE33-.LEHB33
	.uleb128 .L1032-.LFB11957
	.uleb128 0
	.uleb128 .LEHB34-.LFB11957
	.uleb128 .LEHE34-.LEHB34
	.uleb128 .L1019-.LFB11957
	.uleb128 0
	.uleb128 .LEHB35-.LFB11957
	.uleb128 .LEHE35-.LEHB35
	.uleb128 .L1020-.LFB11957
	.uleb128 0
	.uleb128 .LEHB36-.LFB11957
	.uleb128 .LEHE36-.LEHB36
	.uleb128 .L1021-.LFB11957
	.uleb128 0
	.uleb128 .LEHB37-.LFB11957
	.uleb128 .LEHE37-.LEHB37
	.uleb128 .L1008-.LFB11957
	.uleb128 0
	.uleb128 .LEHB38-.LFB11957
	.uleb128 .LEHE38-.LEHB38
	.uleb128 .L1023-.LFB11957
	.uleb128 0
	.uleb128 .LEHB39-.LFB11957
	.uleb128 .LEHE39-.LEHB39
	.uleb128 .L1025-.LFB11957
	.uleb128 0
	.uleb128 .LEHB40-.LFB11957
	.uleb128 .LEHE40-.LEHB40
	.uleb128 .L1024-.LFB11957
	.uleb128 0
	.uleb128 .LEHB41-.LFB11957
	.uleb128 .LEHE41-.LEHB41
	.uleb128 .L1022-.LFB11957
	.uleb128 0
	.uleb128 .LEHB42-.LFB11957
	.uleb128 .LEHE42-.LEHB42
	.uleb128 .L1026-.LFB11957
	.uleb128 0
	.uleb128 .LEHB43-.LFB11957
	.uleb128 .LEHE43-.LEHB43
	.uleb128 .L1009-.LFB11957
	.uleb128 0
	.uleb128 .LEHB44-.LFB11957
	.uleb128 .LEHE44-.LEHB44
	.uleb128 .L1008-.LFB11957
	.uleb128 0
	.uleb128 .LEHB45-.LFB11957
	.uleb128 .LEHE45-.LEHB45
	.uleb128 .L1005-.LFB11957
	.uleb128 0
	.uleb128 .LEHB46-.LFB11957
	.uleb128 .LEHE46-.LEHB46
	.uleb128 .L1006-.LFB11957
	.uleb128 0
	.uleb128 .LEHB47-.LFB11957
	.uleb128 .LEHE47-.LEHB47
	.uleb128 .L1004-.LFB11957
	.uleb128 0
	.uleb128 .LEHB48-.LFB11957
	.uleb128 .LEHE48-.LEHB48
	.uleb128 .L1007-.LFB11957
	.uleb128 0
	.uleb128 .LEHB49-.LFB11957
	.uleb128 .LEHE49-.LEHB49
	.uleb128 .L1018-.LFB11957
	.uleb128 0
	.uleb128 .LEHB50-.LFB11957
	.uleb128 .LEHE50-.LEHB50
	.uleb128 .L1004-.LFB11957
	.uleb128 0
	.uleb128 .LEHB51-.LFB11957
	.uleb128 .LEHE51-.LEHB51
	.uleb128 .L1004-.LFB11957
	.uleb128 0
	.uleb128 .LEHB52-.LFB11957
	.uleb128 .LEHE52-.LEHB52
	.uleb128 .L1010-.LFB11957
	.uleb128 0
	.uleb128 .LEHB53-.LFB11957
	.uleb128 .LEHE53-.LEHB53
	.uleb128 .L1011-.LFB11957
	.uleb128 0
	.uleb128 .LEHB54-.LFB11957
	.uleb128 .LEHE54-.LEHB54
	.uleb128 .L1012-.LFB11957
	.uleb128 0
	.uleb128 .LEHB55-.LFB11957
	.uleb128 .LEHE55-.LEHB55
	.uleb128 .L1011-.LFB11957
	.uleb128 0
	.uleb128 .LEHB56-.LFB11957
	.uleb128 .LEHE56-.LEHB56
	.uleb128 .L1013-.LFB11957
	.uleb128 0
	.uleb128 .LEHB57-.LFB11957
	.uleb128 .LEHE57-.LEHB57
	.uleb128 .L1011-.LFB11957
	.uleb128 0
	.uleb128 .LEHB58-.LFB11957
	.uleb128 .LEHE58-.LEHB58
	.uleb128 .L1014-.LFB11957
	.uleb128 0
	.uleb128 .LEHB59-.LFB11957
	.uleb128 .LEHE59-.LEHB59
	.uleb128 .L1011-.LFB11957
	.uleb128 0
	.uleb128 .LEHB60-.LFB11957
	.uleb128 .LEHE60-.LEHB60
	.uleb128 .L1015-.LFB11957
	.uleb128 0
	.uleb128 .LEHB61-.LFB11957
	.uleb128 .LEHE61-.LEHB61
	.uleb128 .L1030-.LFB11957
	.uleb128 0
	.uleb128 .LEHB62-.LFB11957
	.uleb128 .LEHE62-.LEHB62
	.uleb128 .L1027-.LFB11957
	.uleb128 0
	.uleb128 .LEHB63-.LFB11957
	.uleb128 .LEHE63-.LEHB63
	.uleb128 .L1016-.LFB11957
	.uleb128 0
	.uleb128 .LEHB64-.LFB11957
	.uleb128 .LEHE64-.LEHB64
	.uleb128 .L1031-.LFB11957
	.uleb128 0
	.uleb128 .LEHB65-.LFB11957
	.uleb128 .LEHE65-.LEHB65
	.uleb128 .L1028-.LFB11957
	.uleb128 0
	.uleb128 .LEHB66-.LFB11957
	.uleb128 .LEHE66-.LEHB66
	.uleb128 .L1017-.LFB11957
	.uleb128 0
	.uleb128 .LEHB67-.LFB11957
	.uleb128 .LEHE67-.LEHB67
	.uleb128 .L1008-.LFB11957
	.uleb128 0
	.uleb128 .LEHB68-.LFB11957
	.uleb128 .LEHE68-.LEHB68
	.uleb128 .L1029-.LFB11957
	.uleb128 0x1
	.uleb128 .LEHB69-.LFB11957
	.uleb128 .LEHE69-.LEHB69
	.uleb128 .L1016-.LFB11957
	.uleb128 0
	.uleb128 .LEHB70-.LFB11957
	.uleb128 .LEHE70-.LEHB70
	.uleb128 .L1017-.LFB11957
	.uleb128 0
	.uleb128 .LEHB71-.LFB11957
	.uleb128 .LEHE71-.LEHB71
	.uleb128 .L1015-.LFB11957
	.uleb128 0
	.uleb128 .LEHB72-.LFB11957
	.uleb128 .LEHE72-.LEHB72
	.uleb128 .L1014-.LFB11957
	.uleb128 0
	.uleb128 .LEHB73-.LFB11957
	.uleb128 .LEHE73-.LEHB73
	.uleb128 .L1015-.LFB11957
	.uleb128 0
	.uleb128 .LEHB74-.LFB11957
	.uleb128 .LEHE74-.LEHB74
	.uleb128 .L1014-.LFB11957
	.uleb128 0
	.uleb128 .LEHB75-.LFB11957
	.uleb128 .LEHE75-.LEHB75
	.uleb128 .L1013-.LFB11957
	.uleb128 0
	.uleb128 .LEHB76-.LFB11957
	.uleb128 .LEHE76-.LEHB76
	.uleb128 .L1021-.LFB11957
	.uleb128 0
	.uleb128 .LEHB77-.LFB11957
	.uleb128 .LEHE77-.LEHB77
	.uleb128 .L1026-.LFB11957
	.uleb128 0
	.uleb128 .LEHB78-.LFB11957
	.uleb128 .LEHE78-.LEHB78
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB79-.LFB11957
	.uleb128 .LEHE79-.LEHB79
	.uleb128 .L1030-.LFB11957
	.uleb128 0
	.uleb128 .LEHB80-.LFB11957
	.uleb128 .LEHE80-.LEHB80
	.uleb128 .L1031-.LFB11957
	.uleb128 0
	.uleb128 .LEHB81-.LFB11957
	.uleb128 .LEHE81-.LEHB81
	.uleb128 .L1004-.LFB11957
	.uleb128 0
	.uleb128 .LEHB82-.LFB11957
	.uleb128 .LEHE82-.LEHB82
	.uleb128 .L1032-.LFB11957
	.uleb128 0
	.uleb128 .LEHB83-.LFB11957
	.uleb128 .LEHE83-.LEHB83
	.uleb128 .L1018-.LFB11957
	.uleb128 0
	.uleb128 .LEHB84-.LFB11957
	.uleb128 .LEHE84-.LEHB84
	.uleb128 .L1008-.LFB11957
	.uleb128 0
	.uleb128 .LEHB85-.LFB11957
	.uleb128 .LEHE85-.LEHB85
	.uleb128 .L1010-.LFB11957
	.uleb128 0
	.uleb128 .LEHB86-.LFB11957
	.uleb128 .LEHE86-.LEHB86
	.uleb128 .L1004-.LFB11957
	.uleb128 0
.LLSDACSE11957:
	.byte	0x1
	.byte	0
	.align 4
	.long	0

.LLSDATT11957:
	.section	.text.startup,"x"
	.seh_endproc
	.section .rdata,"dr"
	.align 16
C.1.1:
	.long	1
	.long	2
	.long	4
	.long	8
	.align 8
C.0.0:
	.long	256
	.long	512
	.long	1024
	.globl	_ZTSSt9exception
	.section	.rdata$_ZTSSt9exception,"dr"
	.linkonce same_size
	.align 8
_ZTSSt9exception:
	.ascii "St9exception\0"
	.globl	_ZTISt9exception
	.section	.rdata$_ZTISt9exception,"dr"
	.linkonce same_size
	.align 8
_ZTISt9exception:
	.quad	_ZTVN10__cxxabiv117__class_type_infoE+16
	.quad	_ZTSSt9exception
	.globl	_ZTSSt9bad_alloc
	.section	.rdata$_ZTSSt9bad_alloc,"dr"
	.linkonce same_size
	.align 8
_ZTSSt9bad_alloc:
	.ascii "St9bad_alloc\0"
	.globl	_ZTISt9bad_alloc
	.section	.rdata$_ZTISt9bad_alloc,"dr"
	.linkonce same_size
	.align 8
_ZTISt9bad_alloc:
	.quad	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	_ZTSSt9bad_alloc
	.quad	_ZTISt9exception
	.globl	_ZTSSt13runtime_error
	.section	.rdata$_ZTSSt13runtime_error,"dr"
	.linkonce same_size
	.align 16
_ZTSSt13runtime_error:
	.ascii "St13runtime_error\0"
	.globl	_ZTISt13runtime_error
	.section	.rdata$_ZTISt13runtime_error,"dr"
	.linkonce same_size
	.align 8
_ZTISt13runtime_error:
	.quad	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	_ZTSSt13runtime_error
	.quad	_ZTISt9exception
	.section .rdata,"dr"
	.align 8
.LC3:
	.long	0
	.long	1072693248
	.align 8
.LC12:
	.long	0
	.long	1093567616
	.align 16
.LC13:
	.long	-1
	.long	2147483647
	.long	0
	.long	0
	.align 8
.LC26:
	.long	0
	.long	1005584384
	.align 8
.LC27:
	.long	0
	.long	1074790400
	.align 8
.LC28:
	.long	0
	.long	1073741824
	.align 8
.LC29:
	.long	0
	.long	-1074790400
	.align 8
.LC30:
	.long	2147483647
	.long	2147483647
	.align 8
.LC31:
	.long	-2147483648
	.long	-2147483648
	.align 8
.LC32:
	.long	1
	.long	1
	.align 8
.LC33:
	.long	-1727483681
	.long	-1727483681
	.align 8
.LC42:
	.long	0
	.long	1071644672
	.align 8
.LC43:
	.long	0
	.long	-1076887552
	.def	__main;	.scl	2;	.type	32;	.endef
	.def	__gxx_personality_seh0;	.scl	2;	.type	32;	.endef
	.ident	"GCC: (Rev5, Built by MSYS2 project) 16.1.0"
	.def	__cxa_allocate_exception;	.scl	2;	.type	32;	.endef
	.def	_ZNSt9bad_allocD1Ev;	.scl	2;	.type	32;	.endef
	.def	__cxa_throw;	.scl	2;	.type	32;	.endef
	.def	memmove;	.scl	2;	.type	32;	.endef
	.def	_Znwy;	.scl	2;	.type	32;	.endef
	.def	memcpy;	.scl	2;	.type	32;	.endef
	.def	_ZSt20__throw_length_errorPKc;	.scl	2;	.type	32;	.endef
	.def	_ZdlPvy;	.scl	2;	.type	32;	.endef
	.def	_Unwind_Resume;	.scl	2;	.type	32;	.endef
	.def	pthread_mutex_init;	.scl	2;	.type	32;	.endef
	.def	pthread_cond_init;	.scl	2;	.type	32;	.endef
	.def	memset;	.scl	2;	.type	32;	.endef
	.def	pthread_create;	.scl	2;	.type	32;	.endef
	.def	pthread_join;	.scl	2;	.type	32;	.endef
	.def	pthread_mutex_destroy;	.scl	2;	.type	32;	.endef
	.def	pthread_cond_destroy;	.scl	2;	.type	32;	.endef
	.def	_ZNSt13runtime_errorC1EPKc;	.scl	2;	.type	32;	.endef
	.def	_ZNSt13runtime_errorD1Ev;	.scl	2;	.type	32;	.endef
	.def	__cxa_free_exception;	.scl	2;	.type	32;	.endef
	.def	GOMP_barrier;	.scl	2;	.type	32;	.endef
	.def	omp_get_num_threads;	.scl	2;	.type	32;	.endef
	.def	omp_get_thread_num;	.scl	2;	.type	32;	.endef
	.def	GOMP_single_start;	.scl	2;	.type	32;	.endef
	.def	pthread_mutex_lock;	.scl	2;	.type	32;	.endef
	.def	pthread_cond_wait;	.scl	2;	.type	32;	.endef
	.def	pthread_mutex_unlock;	.scl	2;	.type	32;	.endef
	.def	pthread_cond_broadcast;	.scl	2;	.type	32;	.endef
	.def	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x;	.scl	2;	.type	32;	.endef
	.def	_ZNSolsEi;	.scl	2;	.type	32;	.endef
	.def	_ZNSo9_M_insertIdEERSoT_;	.scl	2;	.type	32;	.endef
	.def	_ZNSo3putEc;	.scl	2;	.type	32;	.endef
	.def	_ZNSt8ios_baseC2Ev;	.scl	2;	.type	32;	.endef
	.def	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E;	.scl	2;	.type	32;	.endef
	.def	_ZNSt6localeC1Ev;	.scl	2;	.type	32;	.endef
	.def	_ZNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEE7_M_syncEPcyy;	.scl	2;	.type	32;	.endef
	.def	_ZSt7getlineIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EES4_;	.scl	2;	.type	32;	.endef
	.def	_ZNSt6localeD1Ev;	.scl	2;	.type	32;	.endef
	.def	_ZNSt8ios_baseD2Ev;	.scl	2;	.type	32;	.endef
	.def	strtol;	.scl	2;	.type	32;	.endef
	.def	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy;	.scl	2;	.type	32;	.endef
	.def	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv;	.scl	2;	.type	32;	.endef
	.def	_ZSt19__throw_logic_errorPKc;	.scl	2;	.type	32;	.endef
	.def	_ZNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEED1Ev;	.scl	2;	.type	32;	.endef
	.def	_ZSt20__throw_out_of_rangePKc;	.scl	2;	.type	32;	.endef
	.def	_ZSt24__throw_invalid_argumentPKc;	.scl	2;	.type	32;	.endef
	.def	_ZNSt6chrono3_V212system_clock3nowEv;	.scl	2;	.type	32;	.endef
	.def	strlen;	.scl	2;	.type	32;	.endef
	.def	_ZNSt13basic_filebufIcSt11char_traitsIcEEC1Ev;	.scl	2;	.type	32;	.endef
	.def	_ZNSt13basic_filebufIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmode;	.scl	2;	.type	32;	.endef
	.def	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate;	.scl	2;	.type	32;	.endef
	.def	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy;	.scl	2;	.type	32;	.endef
	.def	GOMP_parallel;	.scl	2;	.type	32;	.endef
	.def	_ZNSt13basic_filebufIcSt11char_traitsIcEE5closeEv;	.scl	2;	.type	32;	.endef
	.def	_ZNSt12__basic_fileIcED1Ev;	.scl	2;	.type	32;	.endef
	.def	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_;	.scl	2;	.type	32;	.endef
	.def	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev;	.scl	2;	.type	32;	.endef
	.def	__cxa_begin_catch;	.scl	2;	.type	32;	.endef
	.def	__cxa_end_catch;	.scl	2;	.type	32;	.endef
	.def	_ZNSt13basic_filebufIcSt11char_traitsIcEED1Ev;	.scl	2;	.type	32;	.endef
	.section	.rdata$.refptr._ZTVSt13basic_filebufIcSt11char_traitsIcEE, "dr"
	.p2align	3, 0
	.globl	.refptr._ZTVSt13basic_filebufIcSt11char_traitsIcEE
	.linkonce	discard
.refptr._ZTVSt13basic_filebufIcSt11char_traitsIcEE:
	.quad	_ZTVSt13basic_filebufIcSt11char_traitsIcEE
	.section	.rdata$.refptr._ZTVSt14basic_ofstreamIcSt11char_traitsIcEE, "dr"
	.p2align	3, 0
	.globl	.refptr._ZTVSt14basic_ofstreamIcSt11char_traitsIcEE
	.linkonce	discard
.refptr._ZTVSt14basic_ofstreamIcSt11char_traitsIcEE:
	.quad	_ZTVSt14basic_ofstreamIcSt11char_traitsIcEE
	.section	.rdata$.refptr._ZTTSt14basic_ofstreamIcSt11char_traitsIcEE, "dr"
	.p2align	3, 0
	.globl	.refptr._ZTTSt14basic_ofstreamIcSt11char_traitsIcEE
	.linkonce	discard
.refptr._ZTTSt14basic_ofstreamIcSt11char_traitsIcEE:
	.quad	_ZTTSt14basic_ofstreamIcSt11char_traitsIcEE
	.section	.rdata$.refptr._ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE, "dr"
	.p2align	3, 0
	.globl	.refptr._ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE
	.linkonce	discard
.refptr._ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE:
	.quad	_ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE
	.section	.rdata$.refptr._ZTTNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEE, "dr"
	.p2align	3, 0
	.globl	.refptr._ZTTNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEE
	.linkonce	discard
.refptr._ZTTNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEE:
	.quad	_ZTTNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEE
	.section	.rdata$.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE, "dr"
	.p2align	3, 0
	.globl	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE
	.linkonce	discard
.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE:
	.quad	_ZTVSt9basic_iosIcSt11char_traitsIcEE
	.section	.rdata$.refptr._ZTVNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEE, "dr"
	.p2align	3, 0
	.globl	.refptr._ZTVNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEE
	.linkonce	discard
.refptr._ZTVNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEE:
	.quad	_ZTVNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEE
	.section	.rdata$.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE, "dr"
	.p2align	3, 0
	.globl	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE
	.linkonce	discard
.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE:
	.quad	_ZTVSt15basic_streambufIcSt11char_traitsIcEE
	.section	.rdata$.refptr._ZSt4cout, "dr"
	.p2align	3, 0
	.globl	.refptr._ZSt4cout
	.linkonce	discard
.refptr._ZSt4cout:
	.quad	_ZSt4cout
	.section	.rdata$.refptr._ZNSt13runtime_errorD1Ev, "dr"
	.p2align	3, 0
	.globl	.refptr._ZNSt13runtime_errorD1Ev
	.linkonce	discard
.refptr._ZNSt13runtime_errorD1Ev:
	.quad	_ZNSt13runtime_errorD1Ev
	.section	.rdata$.refptr._ZNSt9bad_allocD1Ev, "dr"
	.p2align	3, 0
	.globl	.refptr._ZNSt9bad_allocD1Ev
	.linkonce	discard
.refptr._ZNSt9bad_allocD1Ev:
	.quad	_ZNSt9bad_allocD1Ev
	.section	.rdata$.refptr._ZTVSt9bad_alloc, "dr"
	.p2align	3, 0
	.globl	.refptr._ZTVSt9bad_alloc
	.linkonce	discard
.refptr._ZTVSt9bad_alloc:
	.quad	_ZTVSt9bad_alloc
