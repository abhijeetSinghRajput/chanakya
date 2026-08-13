	.file	"network.cpp"
	.text
/APP
	.section .rodata
.global gEmbeddedNNUEBigData
.balign 32
gEmbeddedNNUEBigData:
.incbin "nn-1c0000000000.nnue"
.global gEmbeddedNNUEBigEnd
.balign 1
gEmbeddedNNUEBigEnd:
.byte 1
.global gEmbeddedNNUEBigSize
.balign 32
gEmbeddedNNUEBigSize:
.int gEmbeddedNNUEBigEnd - gEmbeddedNNUEBigData
.balign 32
.text

	.section .rodata
.global gEmbeddedNNUESmallData
.balign 32
gEmbeddedNNUESmallData:
.incbin "nn-37f18f62d772.nnue"
.global gEmbeddedNNUESmallEnd
.balign 1
gEmbeddedNNUESmallEnd:
.byte 1
.global gEmbeddedNNUESmallSize
.balign 32
gEmbeddedNNUESmallSize:
.int gEmbeddedNNUESmallEnd - gEmbeddedNNUESmallData
.balign 32
.text

/NO_APP
	.section	.text$_ZNKSt5ctypeIcE8do_widenEc,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZNKSt5ctypeIcE8do_widenEc
	.def	_ZNKSt5ctypeIcE8do_widenEc;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZNKSt5ctypeIcE8do_widenEc
_ZNKSt5ctypeIcE8do_widenEc:
.LFB2945:
	.seh_endprologue
	movl	%edx, %eax
	ret
	.seh_endproc
	.section .rdata,"dr"
.LC0:
	.ascii "bad optional access\0"
	.section	.text$_ZNKSt19bad_optional_access4whatEv,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZNKSt19bad_optional_access4whatEv
	.def	_ZNKSt19bad_optional_access4whatEv;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZNKSt19bad_optional_access4whatEv
_ZNKSt19bad_optional_access4whatEv:
.LFB3197:
	.seh_endprologue
	leaq	.LC0(%rip), %rax
	ret
	.seh_endproc
	.section	.text$_ZNSt19bad_optional_accessD1Ev,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZNSt19bad_optional_accessD1Ev
	.def	_ZNSt19bad_optional_accessD1Ev;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZNSt19bad_optional_accessD1Ev
_ZNSt19bad_optional_accessD1Ev:
.LFB3204:
	.seh_endprologue
	leaq	16+_ZTVSt19bad_optional_access(%rip), %rax
	movq	%rax, (%rcx)
	jmp	_ZNSt9exceptionD2Ev
	.seh_endproc
	.section	.text$_ZNSt19bad_optional_accessD0Ev,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZNSt19bad_optional_accessD0Ev
	.def	_ZNSt19bad_optional_accessD0Ev;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZNSt19bad_optional_accessD0Ev
_ZNSt19bad_optional_accessD0Ev:
.LFB3205:
	subq	$56, %rsp
	.seh_stackalloc	56
	.seh_endprologue
	leaq	16+_ZTVSt19bad_optional_access(%rip), %rax
	movq	%rax, (%rcx)
	movq	%rcx, 40(%rsp)
	call	_ZNSt9exceptionD2Ev
	movq	40(%rsp), %rcx
	movl	$8, %edx
	addq	$56, %rsp
	jmp	_ZdlPvy
	.seh_endproc
	.section	.text$_ZZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEvEN12MemoryBufferD1Ev,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEvEN12MemoryBufferD1Ev
	.def	_ZZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEvEN12MemoryBufferD1Ev;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEvEN12MemoryBufferD1Ev
_ZZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEvEN12MemoryBufferD1Ev:
.LFB5424:
	.seh_endprologue
	movq	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	addq	$16, %rax
	movq	%rax, (%rcx)
	addq	$56, %rcx
	jmp	_ZNSt6localeD1Ev
	.seh_endproc
	.section	.text$_ZZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEvEN12MemoryBufferD0Ev,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEvEN12MemoryBufferD0Ev
	.def	_ZZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEvEN12MemoryBufferD0Ev;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEvEN12MemoryBufferD0Ev
_ZZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEvEN12MemoryBufferD0Ev:
.LFB5425:
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$32, %rsp
	.seh_stackalloc	32
	.seh_endprologue
	movq	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	addq	$16, %rax
	movq	%rax, (%rcx)
	movq	%rcx, %rbx
	leaq	56(%rcx), %rcx
	call	_ZNSt6localeD1Ev
	movl	$64, %edx
	movq	%rbx, %rcx
	addq	$32, %rsp
	popq	%rbx
	jmp	_ZdlPvy
	.seh_endproc
	.section	.text$_ZZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEvEN12MemoryBufferD1Ev,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEvEN12MemoryBufferD1Ev
	.def	_ZZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEvEN12MemoryBufferD1Ev;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEvEN12MemoryBufferD1Ev
_ZZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEvEN12MemoryBufferD1Ev:
.LFB5484:
	.seh_endprologue
	movq	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	addq	$16, %rax
	movq	%rax, (%rcx)
	addq	$56, %rcx
	jmp	_ZNSt6localeD1Ev
	.seh_endproc
	.section	.text$_ZZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEvEN12MemoryBufferD0Ev,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEvEN12MemoryBufferD0Ev
	.def	_ZZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEvEN12MemoryBufferD0Ev;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEvEN12MemoryBufferD0Ev
_ZZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEvEN12MemoryBufferD0Ev:
.LFB5485:
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$32, %rsp
	.seh_stackalloc	32
	.seh_endprologue
	movq	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	addq	$16, %rax
	movq	%rax, (%rcx)
	movq	%rcx, %rbx
	leaq	56(%rcx), %rcx
	call	_ZNSt6localeD1Ev
	movl	$64, %edx
	movq	%rbx, %rcx
	addq	$32, %rsp
	popq	%rbx
	jmp	_ZdlPvy
	.seh_endproc
	.text
	.p2align 4
	.def	_ZN9Stockfish4Eval4NNUE12read_leb_128IsEEvRSiPT_y.constprop.0;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE12read_leb_128IsEEvRSiPT_y.constprop.0
_ZN9Stockfish4Eval4NNUE12read_leb_128IsEEvRSiPT_y.constprop.0:
.LFB6588:
	pushq	%r13
	.seh_pushreg	%r13
	movl	$4168, %eax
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
	.seh_stackalloc	4168
	.seh_endprologue
	movl	$17, %r8d
	movq	%rdx, %rsi
	leaq	32(%rsp), %rdx
	leaq	64(%rsp), %r12
	movq	%rcx, %rdi
	call	_ZNSi4readEPcx
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movq	%r12, %rdx
	movq	%rdi, %rcx
	movl	$4, %r8d
	je	.L11
	call	_ZNSi4readEPcx
	movl	64(%rsp), %ebx
.L12:
	leaq	5767168(%rsi), %rbp
	movl	$4096, %eax
.L24:
	cmpl	$4096, %eax
	je	.L44
.L13:
	movl	%eax, %ecx
	leal	-1(%rbx), %r9d
	leal	1(%rax), %edx
	movzbl	64(%rsp,%rcx), %ecx
	movl	%ecx, %r13d
	andl	$127, %r13d
	testb	%cl, %cl
	jns	.L45
	cmpl	$4096, %edx
	je	.L46
.L16:
	movzbl	64(%rsp,%rdx), %ecx
	leal	-2(%rbx), %r9d
	leal	2(%rax), %r8d
	movl	%ecx, %edx
	andl	$127, %edx
	sall	$7, %edx
	orl	%edx, %r13d
	testb	%cl, %cl
	jns	.L30
	cmpl	$4096, %r8d
	je	.L18
	movzbl	64(%rsp,%r8), %edx
	addl	$3, %eax
	subl	$3, %ebx
	testb	%dl, %dl
	jns	.L19
.L20:
	addq	$2, %rsi
	cmpq	%rbp, %rsi
	jne	.L24
.L43:
	addq	$4168, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.p2align 4,,10
	.p2align 3
.L44:
	movl	$4096, %r8d
	movq	%r12, %rdx
	movq	%rdi, %rcx
	cmpl	%r8d, %ebx
	cmovbe	%ebx, %r8d
	call	_ZNSi4readEPcx
	movzbl	64(%rsp), %eax
	movl	%eax, %r13d
	andl	$127, %r13d
	testb	%al, %al
	jns	.L14
	movl	$2, %edx
	movl	$1, %eax
.L15:
	movl	%eax, %ecx
	movzbl	64(%rsp,%rcx), %r8d
	movl	%r8d, %ecx
	andl	$127, %ecx
	sall	$7, %ecx
	orl	%ecx, %r13d
	testb	%r8b, %r8b
	jns	.L47
	movzbl	64(%rsp,%rdx), %edx
	addl	$2, %eax
	subl	$3, %ebx
	testb	%dl, %dl
	jns	.L28
	addq	$2, %rsi
	cmpq	%rbp, %rsi
	jne	.L13
	jmp	.L43
	.p2align 4,,10
	.p2align 3
.L46:
	movl	$4096, %r8d
	movq	%r12, %rdx
	movq	%rdi, %rcx
	cmpl	%r8d, %r9d
	cmovbe	%r9d, %r8d
	call	_ZNSi4readEPcx
	movl	$1, %edx
	xorl	%eax, %eax
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L18:
	movl	$4096, %r8d
	movq	%r12, %rdx
	movq	%rdi, %rcx
	cmpl	%r8d, %r9d
	cmovbe	%r9d, %r8d
	call	_ZNSi4readEPcx
	movzbl	64(%rsp), %edx
	testb	%dl, %dl
	jns	.L31
	addq	$2, %rsi
	cmpq	%rbp, %rsi
	je	.L43
	movzbl	65(%rsp), %ecx
	movl	$2, %edx
	movl	$1, %eax
	movl	%ecx, %r13d
	andl	$127, %r13d
	testb	%cl, %cl
	jns	.L48
	subl	$3, %ebx
	jmp	.L16
	.p2align 4,,10
	.p2align 3
.L11:
	call	_ZNSi4readEPcx
	movzbl	67(%rsp), %ebx
	movzbl	66(%rsp), %eax
	sall	$8, %ebx
	orl	%eax, %ebx
	movzbl	65(%rsp), %eax
	sall	$8, %ebx
	orl	%eax, %ebx
	movzbl	64(%rsp), %eax
	sall	$8, %ebx
	orl	%eax, %ebx
	jmp	.L12
	.p2align 4,,10
	.p2align 3
.L45:
	movl	$-128, %eax
.L17:
	andl	$64, %ecx
	je	.L36
	.p2align 4
	.p2align 3
.L26:
	orl	%eax, %r13d
	movl	%r9d, %ebx
	movl	%edx, %eax
.L22:
	movw	%r13w, (%rsi)
	jmp	.L20
	.p2align 4,,10
	.p2align 3
.L30:
	andl	$64, %ecx
	movl	%r8d, %edx
	movl	$-16384, %eax
	jne	.L26
.L36:
	movl	%r9d, %ebx
	movl	%edx, %eax
	jmp	.L22
.L31:
	subl	$3, %ebx
	movl	$1, %eax
.L19:
	sall	$14, %edx
	orl	%edx, %r13d
	jmp	.L22
.L47:
	andl	$64, %r8d
	leal	-2(%rbx), %r9d
	je	.L49
	movl	$-16384, %eax
	jmp	.L26
.L28:
	sall	$14, %edx
	addq	$2, %rsi
	orl	%r13d, %edx
	movw	%dx, -2(%rsi)
	cmpq	%rbp, %rsi
	jne	.L13
	jmp	.L43
.L14:
	subl	$1, %ebx
	testb	$64, %al
	jne	.L50
	movw	%r13w, (%rsi)
	addq	$2, %rsi
	cmpq	%rbp, %rsi
	je	.L43
.L34:
	movl	$1, %eax
	jmp	.L13
.L49:
	movw	%r13w, (%rsi)
	addq	$2, %rsi
	cmpq	%rsi, %rbp
	je	.L43
	movl	%edx, %eax
	movl	%r9d, %ebx
	jmp	.L13
.L48:
	leal	-4(%rbx), %r9d
	movl	$-128, %eax
	jmp	.L17
.L50:
	orl	$-128, %r13d
	addq	$2, %rsi
	movw	%r13w, -2(%rsi)
	cmpq	%rsi, %rbp
	jne	.L34
	jmp	.L43
	.seh_endproc
	.p2align 4
	.def	_ZN9Stockfish4Eval4NNUE12read_leb_128IsEEvRSiPT_y.constprop.1;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE12read_leb_128IsEEvRSiPT_y.constprop.1
_ZN9Stockfish4Eval4NNUE12read_leb_128IsEEvRSiPT_y.constprop.1:
.LFB6589:
	pushq	%r13
	.seh_pushreg	%r13
	movl	$4168, %eax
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
	.seh_stackalloc	4168
	.seh_endprologue
	movl	$17, %r8d
	movq	%rdx, %rsi
	leaq	32(%rsp), %rdx
	leaq	64(%rsp), %r12
	movq	%rcx, %rdi
	call	_ZNSi4readEPcx
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movq	%r12, %rdx
	movq	%rdi, %rcx
	movl	$4, %r8d
	je	.L52
	call	_ZNSi4readEPcx
	movl	64(%rsp), %ebx
.L53:
	leaq	256(%rsi), %rbp
	movl	$4096, %eax
.L65:
	cmpl	$4096, %eax
	je	.L85
.L54:
	movl	%eax, %ecx
	leal	-1(%rbx), %r9d
	leal	1(%rax), %edx
	movzbl	64(%rsp,%rcx), %ecx
	movl	%ecx, %r13d
	andl	$127, %r13d
	testb	%cl, %cl
	jns	.L86
	cmpl	$4096, %edx
	je	.L87
.L57:
	movzbl	64(%rsp,%rdx), %ecx
	leal	-2(%rbx), %r9d
	leal	2(%rax), %r8d
	movl	%ecx, %edx
	andl	$127, %edx
	sall	$7, %edx
	orl	%edx, %r13d
	testb	%cl, %cl
	jns	.L71
	cmpl	$4096, %r8d
	je	.L59
	movzbl	64(%rsp,%r8), %edx
	addl	$3, %eax
	subl	$3, %ebx
	testb	%dl, %dl
	jns	.L60
.L61:
	addq	$2, %rsi
	cmpq	%rbp, %rsi
	jne	.L65
.L84:
	addq	$4168, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.p2align 4,,10
	.p2align 3
.L85:
	movl	$4096, %r8d
	movq	%r12, %rdx
	movq	%rdi, %rcx
	cmpl	%r8d, %ebx
	cmovbe	%ebx, %r8d
	call	_ZNSi4readEPcx
	movzbl	64(%rsp), %eax
	movl	%eax, %r13d
	andl	$127, %r13d
	testb	%al, %al
	jns	.L55
	movl	$2, %edx
	movl	$1, %eax
.L56:
	movl	%eax, %ecx
	movzbl	64(%rsp,%rcx), %r8d
	movl	%r8d, %ecx
	andl	$127, %ecx
	sall	$7, %ecx
	orl	%ecx, %r13d
	testb	%r8b, %r8b
	jns	.L88
	movzbl	64(%rsp,%rdx), %edx
	addl	$2, %eax
	subl	$3, %ebx
	testb	%dl, %dl
	jns	.L69
	addq	$2, %rsi
	cmpq	%rbp, %rsi
	jne	.L54
	jmp	.L84
	.p2align 4,,10
	.p2align 3
.L87:
	movl	$4096, %r8d
	movq	%r12, %rdx
	movq	%rdi, %rcx
	cmpl	%r8d, %r9d
	cmovbe	%r9d, %r8d
	call	_ZNSi4readEPcx
	movl	$1, %edx
	xorl	%eax, %eax
	jmp	.L56
	.p2align 4,,10
	.p2align 3
.L59:
	movl	$4096, %r8d
	movq	%r12, %rdx
	movq	%rdi, %rcx
	cmpl	%r8d, %r9d
	cmovbe	%r9d, %r8d
	call	_ZNSi4readEPcx
	movzbl	64(%rsp), %edx
	testb	%dl, %dl
	jns	.L72
	addq	$2, %rsi
	cmpq	%rbp, %rsi
	je	.L84
	movzbl	65(%rsp), %ecx
	movl	$2, %edx
	movl	$1, %eax
	movl	%ecx, %r13d
	andl	$127, %r13d
	testb	%cl, %cl
	jns	.L89
	subl	$3, %ebx
	jmp	.L57
	.p2align 4,,10
	.p2align 3
.L52:
	call	_ZNSi4readEPcx
	movzbl	67(%rsp), %ebx
	movzbl	66(%rsp), %eax
	sall	$8, %ebx
	orl	%eax, %ebx
	movzbl	65(%rsp), %eax
	sall	$8, %ebx
	orl	%eax, %ebx
	movzbl	64(%rsp), %eax
	sall	$8, %ebx
	orl	%eax, %ebx
	jmp	.L53
	.p2align 4,,10
	.p2align 3
.L86:
	movl	$-128, %eax
.L58:
	andl	$64, %ecx
	je	.L77
	.p2align 4
	.p2align 3
.L67:
	orl	%eax, %r13d
	movl	%r9d, %ebx
	movl	%edx, %eax
.L63:
	movw	%r13w, (%rsi)
	jmp	.L61
	.p2align 4,,10
	.p2align 3
.L71:
	andl	$64, %ecx
	movl	%r8d, %edx
	movl	$-16384, %eax
	jne	.L67
.L77:
	movl	%r9d, %ebx
	movl	%edx, %eax
	jmp	.L63
.L72:
	subl	$3, %ebx
	movl	$1, %eax
.L60:
	sall	$14, %edx
	orl	%edx, %r13d
	jmp	.L63
.L88:
	andl	$64, %r8d
	leal	-2(%rbx), %r9d
	je	.L90
	movl	$-16384, %eax
	jmp	.L67
.L69:
	sall	$14, %edx
	addq	$2, %rsi
	orl	%r13d, %edx
	movw	%dx, -2(%rsi)
	cmpq	%rbp, %rsi
	jne	.L54
	jmp	.L84
.L55:
	subl	$1, %ebx
	testb	$64, %al
	jne	.L91
	movw	%r13w, (%rsi)
	addq	$2, %rsi
	cmpq	%rbp, %rsi
	je	.L84
.L75:
	movl	$1, %eax
	jmp	.L54
.L90:
	movw	%r13w, (%rsi)
	addq	$2, %rsi
	cmpq	%rsi, %rbp
	je	.L84
	movl	%edx, %eax
	movl	%r9d, %ebx
	jmp	.L54
.L89:
	leal	-4(%rbx), %r9d
	movl	$-128, %eax
	jmp	.L58
.L91:
	orl	$-128, %r13d
	addq	$2, %rsi
	movw	%r13w, -2(%rsi)
	cmpq	%rsi, %rbp
	jne	.L75
	jmp	.L84
	.seh_endproc
	.p2align 4
	.def	_ZN9Stockfish4Eval4NNUE12read_leb_128IsEEvRSiPT_y.constprop.2;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE12read_leb_128IsEEvRSiPT_y.constprop.2
_ZN9Stockfish4Eval4NNUE12read_leb_128IsEEvRSiPT_y.constprop.2:
.LFB6590:
	pushq	%r13
	.seh_pushreg	%r13
	movl	$4168, %eax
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
	.seh_stackalloc	4168
	.seh_endprologue
	movl	$17, %r8d
	movq	%rdx, %rsi
	leaq	32(%rsp), %rdx
	leaq	64(%rsp), %r12
	movq	%rcx, %rdi
	call	_ZNSi4readEPcx
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movq	%r12, %rdx
	movq	%rdi, %rcx
	movl	$4, %r8d
	je	.L93
	call	_ZNSi4readEPcx
	movl	64(%rsp), %ebx
.L94:
	leaq	138412032(%rsi), %rbp
	movl	$4096, %eax
.L106:
	cmpl	$4096, %eax
	je	.L126
.L95:
	movl	%eax, %ecx
	leal	-1(%rbx), %r9d
	leal	1(%rax), %edx
	movzbl	64(%rsp,%rcx), %ecx
	movl	%ecx, %r13d
	andl	$127, %r13d
	testb	%cl, %cl
	jns	.L127
	cmpl	$4096, %edx
	je	.L128
.L98:
	movzbl	64(%rsp,%rdx), %ecx
	leal	-2(%rbx), %r9d
	leal	2(%rax), %r8d
	movl	%ecx, %edx
	andl	$127, %edx
	sall	$7, %edx
	orl	%edx, %r13d
	testb	%cl, %cl
	jns	.L112
	cmpl	$4096, %r8d
	je	.L100
	movzbl	64(%rsp,%r8), %edx
	addl	$3, %eax
	subl	$3, %ebx
	testb	%dl, %dl
	jns	.L101
.L102:
	addq	$2, %rsi
	cmpq	%rbp, %rsi
	jne	.L106
.L125:
	addq	$4168, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.p2align 4,,10
	.p2align 3
.L126:
	movl	$4096, %r8d
	movq	%r12, %rdx
	movq	%rdi, %rcx
	cmpl	%r8d, %ebx
	cmovbe	%ebx, %r8d
	call	_ZNSi4readEPcx
	movzbl	64(%rsp), %eax
	movl	%eax, %r13d
	andl	$127, %r13d
	testb	%al, %al
	jns	.L96
	movl	$2, %edx
	movl	$1, %eax
.L97:
	movl	%eax, %ecx
	movzbl	64(%rsp,%rcx), %r8d
	movl	%r8d, %ecx
	andl	$127, %ecx
	sall	$7, %ecx
	orl	%ecx, %r13d
	testb	%r8b, %r8b
	jns	.L129
	movzbl	64(%rsp,%rdx), %edx
	addl	$2, %eax
	subl	$3, %ebx
	testb	%dl, %dl
	jns	.L110
	addq	$2, %rsi
	cmpq	%rbp, %rsi
	jne	.L95
	jmp	.L125
	.p2align 4,,10
	.p2align 3
.L128:
	movl	$4096, %r8d
	movq	%r12, %rdx
	movq	%rdi, %rcx
	cmpl	%r8d, %r9d
	cmovbe	%r9d, %r8d
	call	_ZNSi4readEPcx
	movl	$1, %edx
	xorl	%eax, %eax
	jmp	.L97
	.p2align 4,,10
	.p2align 3
.L100:
	movl	$4096, %r8d
	movq	%r12, %rdx
	movq	%rdi, %rcx
	cmpl	%r8d, %r9d
	cmovbe	%r9d, %r8d
	call	_ZNSi4readEPcx
	movzbl	64(%rsp), %edx
	testb	%dl, %dl
	jns	.L113
	addq	$2, %rsi
	cmpq	%rbp, %rsi
	je	.L125
	movzbl	65(%rsp), %ecx
	movl	$2, %edx
	movl	$1, %eax
	movl	%ecx, %r13d
	andl	$127, %r13d
	testb	%cl, %cl
	jns	.L130
	subl	$3, %ebx
	jmp	.L98
	.p2align 4,,10
	.p2align 3
.L93:
	call	_ZNSi4readEPcx
	movzbl	67(%rsp), %ebx
	movzbl	66(%rsp), %eax
	sall	$8, %ebx
	orl	%eax, %ebx
	movzbl	65(%rsp), %eax
	sall	$8, %ebx
	orl	%eax, %ebx
	movzbl	64(%rsp), %eax
	sall	$8, %ebx
	orl	%eax, %ebx
	jmp	.L94
	.p2align 4,,10
	.p2align 3
.L127:
	movl	$-128, %eax
.L99:
	andl	$64, %ecx
	je	.L118
	.p2align 4
	.p2align 3
.L108:
	orl	%eax, %r13d
	movl	%r9d, %ebx
	movl	%edx, %eax
.L104:
	movw	%r13w, (%rsi)
	jmp	.L102
	.p2align 4,,10
	.p2align 3
.L112:
	andl	$64, %ecx
	movl	%r8d, %edx
	movl	$-16384, %eax
	jne	.L108
.L118:
	movl	%r9d, %ebx
	movl	%edx, %eax
	jmp	.L104
.L113:
	subl	$3, %ebx
	movl	$1, %eax
.L101:
	sall	$14, %edx
	orl	%edx, %r13d
	jmp	.L104
.L129:
	andl	$64, %r8d
	leal	-2(%rbx), %r9d
	je	.L131
	movl	$-16384, %eax
	jmp	.L108
.L110:
	sall	$14, %edx
	addq	$2, %rsi
	orl	%r13d, %edx
	movw	%dx, -2(%rsi)
	cmpq	%rbp, %rsi
	jne	.L95
	jmp	.L125
.L96:
	subl	$1, %ebx
	testb	$64, %al
	jne	.L132
	movw	%r13w, (%rsi)
	addq	$2, %rsi
	cmpq	%rbp, %rsi
	je	.L125
.L116:
	movl	$1, %eax
	jmp	.L95
.L131:
	movw	%r13w, (%rsi)
	addq	$2, %rsi
	cmpq	%rsi, %rbp
	je	.L125
	movl	%edx, %eax
	movl	%r9d, %ebx
	jmp	.L95
.L130:
	leal	-4(%rbx), %r9d
	movl	$-128, %eax
	jmp	.L99
.L132:
	orl	$-128, %r13d
	addq	$2, %rsi
	movw	%r13w, -2(%rsi)
	cmpq	%rsi, %rbp
	jne	.L116
	jmp	.L125
	.seh_endproc
	.p2align 4
	.def	_ZN9Stockfish4Eval4NNUE12read_leb_128IsEEvRSiPT_y.constprop.3;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE12read_leb_128IsEEvRSiPT_y.constprop.3
_ZN9Stockfish4Eval4NNUE12read_leb_128IsEEvRSiPT_y.constprop.3:
.LFB6591:
	pushq	%r13
	.seh_pushreg	%r13
	movl	$4168, %eax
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
	.seh_stackalloc	4168
	.seh_endprologue
	movl	$17, %r8d
	movq	%rdx, %rsi
	leaq	32(%rsp), %rdx
	leaq	64(%rsp), %r12
	movq	%rcx, %rdi
	call	_ZNSi4readEPcx
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movq	%r12, %rdx
	movq	%rdi, %rcx
	movl	$4, %r8d
	je	.L134
	call	_ZNSi4readEPcx
	movl	64(%rsp), %ebx
.L135:
	leaq	6144(%rsi), %rbp
	movl	$4096, %eax
.L147:
	cmpl	$4096, %eax
	je	.L167
.L136:
	movl	%eax, %ecx
	leal	-1(%rbx), %r9d
	leal	1(%rax), %edx
	movzbl	64(%rsp,%rcx), %ecx
	movl	%ecx, %r13d
	andl	$127, %r13d
	testb	%cl, %cl
	jns	.L168
	cmpl	$4096, %edx
	je	.L169
.L139:
	movzbl	64(%rsp,%rdx), %ecx
	leal	-2(%rbx), %r9d
	leal	2(%rax), %r8d
	movl	%ecx, %edx
	andl	$127, %edx
	sall	$7, %edx
	orl	%edx, %r13d
	testb	%cl, %cl
	jns	.L153
	cmpl	$4096, %r8d
	je	.L141
	movzbl	64(%rsp,%r8), %edx
	addl	$3, %eax
	subl	$3, %ebx
	testb	%dl, %dl
	jns	.L142
.L143:
	addq	$2, %rsi
	cmpq	%rbp, %rsi
	jne	.L147
.L166:
	addq	$4168, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.p2align 4,,10
	.p2align 3
.L167:
	movl	$4096, %r8d
	movq	%r12, %rdx
	movq	%rdi, %rcx
	cmpl	%r8d, %ebx
	cmovbe	%ebx, %r8d
	call	_ZNSi4readEPcx
	movzbl	64(%rsp), %eax
	movl	%eax, %r13d
	andl	$127, %r13d
	testb	%al, %al
	jns	.L137
	movl	$2, %edx
	movl	$1, %eax
.L138:
	movl	%eax, %ecx
	movzbl	64(%rsp,%rcx), %r8d
	movl	%r8d, %ecx
	andl	$127, %ecx
	sall	$7, %ecx
	orl	%ecx, %r13d
	testb	%r8b, %r8b
	jns	.L170
	movzbl	64(%rsp,%rdx), %edx
	addl	$2, %eax
	subl	$3, %ebx
	testb	%dl, %dl
	jns	.L151
	addq	$2, %rsi
	cmpq	%rbp, %rsi
	jne	.L136
	jmp	.L166
	.p2align 4,,10
	.p2align 3
.L169:
	movl	$4096, %r8d
	movq	%r12, %rdx
	movq	%rdi, %rcx
	cmpl	%r8d, %r9d
	cmovbe	%r9d, %r8d
	call	_ZNSi4readEPcx
	movl	$1, %edx
	xorl	%eax, %eax
	jmp	.L138
	.p2align 4,,10
	.p2align 3
.L141:
	movl	$4096, %r8d
	movq	%r12, %rdx
	movq	%rdi, %rcx
	cmpl	%r8d, %r9d
	cmovbe	%r9d, %r8d
	call	_ZNSi4readEPcx
	movzbl	64(%rsp), %edx
	testb	%dl, %dl
	jns	.L154
	addq	$2, %rsi
	cmpq	%rbp, %rsi
	je	.L166
	movzbl	65(%rsp), %ecx
	movl	$2, %edx
	movl	$1, %eax
	movl	%ecx, %r13d
	andl	$127, %r13d
	testb	%cl, %cl
	jns	.L171
	subl	$3, %ebx
	jmp	.L139
	.p2align 4,,10
	.p2align 3
.L134:
	call	_ZNSi4readEPcx
	movzbl	67(%rsp), %ebx
	movzbl	66(%rsp), %eax
	sall	$8, %ebx
	orl	%eax, %ebx
	movzbl	65(%rsp), %eax
	sall	$8, %ebx
	orl	%eax, %ebx
	movzbl	64(%rsp), %eax
	sall	$8, %ebx
	orl	%eax, %ebx
	jmp	.L135
	.p2align 4,,10
	.p2align 3
.L168:
	movl	$-128, %eax
.L140:
	andl	$64, %ecx
	je	.L159
	.p2align 4
	.p2align 3
.L149:
	orl	%eax, %r13d
	movl	%r9d, %ebx
	movl	%edx, %eax
.L145:
	movw	%r13w, (%rsi)
	jmp	.L143
	.p2align 4,,10
	.p2align 3
.L153:
	andl	$64, %ecx
	movl	%r8d, %edx
	movl	$-16384, %eax
	jne	.L149
.L159:
	movl	%r9d, %ebx
	movl	%edx, %eax
	jmp	.L145
.L154:
	subl	$3, %ebx
	movl	$1, %eax
.L142:
	sall	$14, %edx
	orl	%edx, %r13d
	jmp	.L145
.L170:
	andl	$64, %r8d
	leal	-2(%rbx), %r9d
	je	.L172
	movl	$-16384, %eax
	jmp	.L149
.L151:
	sall	$14, %edx
	addq	$2, %rsi
	orl	%r13d, %edx
	movw	%dx, -2(%rsi)
	cmpq	%rbp, %rsi
	jne	.L136
	jmp	.L166
.L137:
	subl	$1, %ebx
	testb	$64, %al
	jne	.L173
	movw	%r13w, (%rsi)
	addq	$2, %rsi
	cmpq	%rbp, %rsi
	je	.L166
.L157:
	movl	$1, %eax
	jmp	.L136
.L172:
	movw	%r13w, (%rsi)
	addq	$2, %rsi
	cmpq	%rsi, %rbp
	je	.L166
	movl	%edx, %eax
	movl	%r9d, %ebx
	jmp	.L136
.L171:
	leal	-4(%rbx), %r9d
	movl	$-128, %eax
	jmp	.L140
.L173:
	orl	$-128, %r13d
	addq	$2, %rsi
	movw	%r13w, -2(%rsi)
	cmpq	%rsi, %rbp
	jne	.L157
	jmp	.L166
	.seh_endproc
	.p2align 4
	.def	_ZN9Stockfish4Eval4NNUE12read_leb_128IiEEvRSiPT_y.constprop.0;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE12read_leb_128IiEEvRSiPT_y.constprop.0
_ZN9Stockfish4Eval4NNUE12read_leb_128IiEEvRSiPT_y.constprop.0:
.LFB6592:
	pushq	%r13
	.seh_pushreg	%r13
	movl	$4168, %eax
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
	.seh_stackalloc	4168
	.seh_endprologue
	movl	$17, %r8d
	movq	%rdx, %r13
	leaq	32(%rsp), %rdx
	leaq	64(%rsp), %rbp
	movq	%rcx, %rdi
	call	_ZNSi4readEPcx
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movq	%rbp, %rdx
	movq	%rdi, %rcx
	movl	$4, %r8d
	je	.L175
	call	_ZNSi4readEPcx
	movl	64(%rsp), %esi
.L176:
	leaq	720896(%r13), %r12
	movl	$4096, %edx
	.p2align 4
	.p2align 3
.L196:
	cmpl	$4096, %edx
	je	.L212
.L177:
	movl	%edx, %eax
	leal	-1(%rsi), %r8d
	leal	1(%rdx), %r9d
	movzbl	64(%rsp,%rax), %eax
	movl	%eax, %ebx
	andl	$127, %ebx
	testb	%al, %al
	jns	.L199
	cmpl	$4096, %r9d
	je	.L213
.L181:
	movzbl	64(%rsp,%r9), %eax
	leal	-2(%rsi), %r8d
	leal	2(%rdx), %ecx
	movl	%eax, %r9d
	andl	$127, %r9d
	sall	$7, %r9d
	orl	%r9d, %ebx
	testb	%al, %al
	jns	.L200
	cmpl	$4096, %ecx
	je	.L214
	movl	%ecx, %eax
	addl	$3, %edx
	leal	-3(%rsi), %r8d
	movzbl	64(%rsp,%rax), %eax
	movl	%eax, %r9d
	andl	$127, %r9d
	sall	$14, %r9d
	orl	%r9d, %ebx
	testb	%al, %al
	jns	.L201
	cmpl	$4096, %edx
	jne	.L198
	movl	$4096, %eax
	movq	%rbp, %rdx
	movq	%rdi, %rcx
	cmpl	%eax, %r8d
	cmova	%eax, %r8d
	call	_ZNSi4readEPcx
	movzbl	64(%rsp), %eax
	movl	%eax, %edx
	andl	$127, %edx
	sall	$21, %edx
	orl	%edx, %ebx
	testb	%al, %al
	jns	.L215
	movzbl	65(%rsp), %eax
	subl	$5, %esi
	testb	%al, %al
	jns	.L194
	addq	$4, %r13
	cmpq	%r13, %r12
	je	.L211
	movl	$2, %edx
.L192:
	movl	%edx, %eax
	leal	1(%rdx), %r9d
	movzbl	64(%rsp,%rax), %eax
	movl	%eax, %ebx
	andl	$127, %ebx
	testb	%al, %al
	js	.L181
	subl	$1, %esi
	movl	%r9d, %edx
	movl	$-128, %ecx
	jmp	.L180
	.p2align 4,,10
	.p2align 3
.L212:
	movl	$4096, %r8d
	movq	%rbp, %rdx
	movq	%rdi, %rcx
	cmpl	%r8d, %esi
	cmovbe	%esi, %r8d
	call	_ZNSi4readEPcx
	movzbl	64(%rsp), %eax
	movl	%eax, %ebx
	andl	$127, %ebx
	testb	%al, %al
	jns	.L178
	movl	$2, %ecx
	movl	$1, %eax
.L179:
	movzbl	64(%rsp,%rax), %eax
	movl	%eax, %edx
	andl	$127, %edx
	sall	$7, %edx
	orl	%edx, %ebx
	testb	%al, %al
	jns	.L216
	movl	%ecx, %eax
	leal	1(%rcx), %edx
	movzbl	64(%rsp,%rax), %eax
	movl	%eax, %r8d
	andl	$127, %r8d
	sall	$14, %r8d
	orl	%r8d, %ebx
	testb	%al, %al
	jns	.L217
.L198:
	movl	%edx, %eax
	addl	$2, %ecx
	leal	-4(%rsi), %r8d
	movzbl	64(%rsp,%rax), %eax
	movl	%eax, %r9d
	andl	$127, %r9d
	sall	$21, %r9d
	orl	%r9d, %ebx
	testb	%al, %al
	jns	.L218
	cmpl	$4096, %ecx
	je	.L188
.L187:
	movzbl	64(%rsp,%rcx), %eax
	addl	$2, %edx
	subl	$5, %esi
	testb	%al, %al
	jns	.L219
.L190:
	addq	$4, %r13
	cmpq	%r12, %r13
	jne	.L196
.L211:
	addq	$4168, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.p2align 4,,10
	.p2align 3
.L213:
	movl	$4096, %eax
	movq	%rdi, %rcx
	movq	%rbp, %rdx
	cmpl	%eax, %r8d
	cmova	%eax, %r8d
	call	_ZNSi4readEPcx
	movl	$1, %ecx
	xorl	%eax, %eax
	jmp	.L179
	.p2align 4,,10
	.p2align 3
.L214:
	movl	$4096, %eax
	movq	%rbp, %rdx
	movq	%rdi, %rcx
	cmpl	%eax, %r8d
	cmova	%eax, %r8d
	call	_ZNSi4readEPcx
	movzbl	64(%rsp), %eax
	movl	%eax, %edx
	andl	$127, %edx
	sall	$14, %edx
	orl	%edx, %ebx
	testb	%al, %al
	jns	.L220
	movzbl	65(%rsp), %eax
	movl	$2, %ecx
	movl	%eax, %edx
	andl	$127, %edx
	sall	$21, %edx
	orl	%edx, %ebx
	movl	$1, %edx
	testb	%al, %al
	js	.L187
	subl	$4, %esi
	movl	$-268435456, %ecx
	movl	$2, %edx
	jmp	.L180
	.p2align 4,,10
	.p2align 3
.L188:
	movl	$4096, %eax
	movq	%rbp, %rdx
	movq	%rdi, %rcx
	cmpl	%eax, %r8d
	cmova	%eax, %r8d
	subl	$5, %esi
	call	_ZNSi4readEPcx
	movzbl	64(%rsp), %eax
	testb	%al, %al
	jns	.L191
	addq	$4, %r13
	cmpq	%r13, %r12
	je	.L211
	movl	$1, %edx
	jmp	.L192
	.p2align 4,,10
	.p2align 3
.L175:
	call	_ZNSi4readEPcx
	movzbl	67(%rsp), %esi
	movzbl	66(%rsp), %eax
	sall	$8, %esi
	orl	%eax, %esi
	movzbl	65(%rsp), %eax
	sall	$8, %esi
	orl	%eax, %esi
	movzbl	64(%rsp), %eax
	sall	$8, %esi
	orl	%eax, %esi
	jmp	.L176
.L200:
	movl	%ecx, %edx
	movl	%r8d, %esi
	movl	$-16384, %ecx
	.p2align 4
	.p2align 3
.L180:
	orl	%ebx, %ecx
	testb	$64, %al
	cmovne	%ecx, %ebx
.L195:
	movl	%ebx, 0(%r13)
	jmp	.L190
.L199:
	movl	%r8d, %esi
	movl	%r9d, %edx
	movl	$-128, %ecx
	jmp	.L180
.L218:
	movl	%ecx, %edx
	movl	%r8d, %esi
	movl	$-268435456, %ecx
	jmp	.L180
.L219:
	sall	$28, %eax
	orl	%eax, %ebx
	jmp	.L195
.L217:
	subl	$3, %esi
	movl	$-2097152, %ecx
	jmp	.L180
.L216:
	movl	%ecx, %edx
	subl	$2, %esi
	movl	$-16384, %ecx
	jmp	.L180
.L201:
	movl	%r8d, %esi
	movl	$-2097152, %ecx
	jmp	.L180
.L178:
	subl	$1, %esi
	movl	$-128, %ecx
	movl	$1, %edx
	jmp	.L180
.L220:
	subl	$3, %esi
	movl	$-2097152, %ecx
	movl	$1, %edx
	jmp	.L180
.L215:
	subl	$4, %esi
	movl	$-268435456, %ecx
	movl	$1, %edx
	jmp	.L180
.L194:
	sall	$28, %eax
	addq	$4, %r13
	movl	$2, %edx
	orl	%ebx, %eax
	movl	%eax, -4(%r13)
	cmpq	%r13, %r12
	jne	.L177
	jmp	.L211
.L191:
	sall	$28, %eax
	addq	$4, %r13
	orl	%ebx, %eax
	movl	%eax, -4(%r13)
	cmpq	%r13, %r12
	je	.L211
	movl	$1, %edx
	jmp	.L177
	.seh_endproc
	.p2align 4
	.def	_ZN9Stockfish4Eval4NNUE13write_leb_128IsEEvRSoPKT_y.constprop.0;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE13write_leb_128IsEEvRSoPKT_y.constprop.0
_ZN9Stockfish4Eval4NNUE13write_leb_128IsEEvRSoPKT_y.constprop.0:
.LFB6593:
	pushq	%r12
	.seh_pushreg	%r12
	movl	$4144, %eax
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
	.seh_stackalloc	4144
	.seh_endprologue
	movl	$17, %r8d
	movq	%rdx, %rdi
	leaq	_ZN9Stockfish4Eval4NNUEL17Leb128MagicStringE(%rip), %rdx
	movq	%rcx, %rsi
	call	_ZNSo5writeEPKcx
	leaq	5767168(%rdi), %r12
	movq	%rdi, %r8
	xorl	%edx, %edx
	.p2align 4
	.p2align 3
.L224:
	movzwl	(%r8), %eax
	jmp	.L238
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L253:
	cmpw	$-1, %ax
	setne	%cl
	testb	%cl, %cl
	je	.L252
.L238:
	movl	%eax, %ecx
	addl	$1, %edx
	sarw	$7, %ax
	andl	$64, %ecx
	jne	.L253
	testw	%ax, %ax
	setne	%cl
	testb	%cl, %cl
	jne	.L238
.L252:
	addq	$2, %r8
	cmpq	%r8, %r12
	jne	.L224
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movl	%edx, 44(%rsp)
	jne	.L254
	movl	%edx, 48(%rsp)
	movl	$4, %r8d
	leaq	48(%rsp), %rdx
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
.L226:
	xorl	%edx, %edx
	leaq	48(%rsp), %rbp
	.p2align 4
	.p2align 3
.L236:
	movzwl	(%rdi), %ebx
	movl	%ebx, %eax
	sarw	$7, %bx
	testb	$64, %al
	jne	.L228
	.p2align 4
	.p2align 3
.L256:
	testw	%bx, %bx
	je	.L232
.L229:
	movl	%edx, %ecx
	orl	$-128, %eax
	leal	1(%rdx), %r8d
	movb	%al, 48(%rsp,%rcx)
	cmpl	$4095, %edx
	je	.L255
.L237:
	movl	%ebx, %eax
	movl	%r8d, %edx
	sarw	$7, %bx
	testb	$64, %al
	je	.L256
.L228:
	cmpw	$-1, %bx
	jne	.L229
.L232:
	movl	%edx, %ecx
	andl	$127, %eax
	leal	1(%rdx), %r8d
	movb	%al, 48(%rsp,%rcx)
	cmpl	$4095, %edx
	je	.L257
	addq	$2, %rdi
	cmpq	%r12, %rdi
	je	.L258
.L233:
	movl	%r8d, %edx
	jmp	.L236
	.p2align 4,,10
	.p2align 3
.L255:
	movl	$4096, %r8d
	movq	%rbp, %rdx
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
	xorl	%r8d, %r8d
	jmp	.L237
	.p2align 4,,10
	.p2align 3
.L258:
	testl	%r8d, %r8d
	je	.L251
	leaq	48(%rsp), %rdx
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
	nop
.L251:
	addq	$4144, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	ret
	.p2align 4,,10
	.p2align 3
.L257:
	leaq	48(%rsp), %rdx
	movl	$4096, %r8d
	movq	%rsi, %rcx
	addq	$2, %rdi
	call	_ZNSo5writeEPKcx
	cmpq	%rdi, %r12
	je	.L251
	xorl	%r8d, %r8d
	jmp	.L233
.L254:
	leaq	44(%rsp), %rdx
	movl	$4, %r8d
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
	jmp	.L226
	.seh_endproc
	.p2align 4
	.def	_ZN9Stockfish4Eval4NNUE13write_leb_128IsEEvRSoPKT_y.constprop.1;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE13write_leb_128IsEEvRSoPKT_y.constprop.1
_ZN9Stockfish4Eval4NNUE13write_leb_128IsEEvRSoPKT_y.constprop.1:
.LFB6594:
	pushq	%r12
	.seh_pushreg	%r12
	movl	$4144, %eax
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
	.seh_stackalloc	4144
	.seh_endprologue
	movl	$17, %r8d
	movq	%rdx, %rdi
	leaq	_ZN9Stockfish4Eval4NNUEL17Leb128MagicStringE(%rip), %rdx
	movq	%rcx, %rsi
	call	_ZNSo5writeEPKcx
	leaq	256(%rdi), %r12
	movq	%rdi, %r8
	xorl	%edx, %edx
	.p2align 4
	.p2align 3
.L262:
	movzwl	(%r8), %eax
	jmp	.L276
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L291:
	cmpw	$-1, %ax
	setne	%cl
	testb	%cl, %cl
	je	.L290
.L276:
	movl	%eax, %ecx
	addl	$1, %edx
	sarw	$7, %ax
	andl	$64, %ecx
	jne	.L291
	testw	%ax, %ax
	setne	%cl
	testb	%cl, %cl
	jne	.L276
.L290:
	addq	$2, %r8
	cmpq	%r8, %r12
	jne	.L262
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movl	%edx, 44(%rsp)
	jne	.L292
	movl	%edx, 48(%rsp)
	movl	$4, %r8d
	leaq	48(%rsp), %rdx
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
.L264:
	xorl	%edx, %edx
	leaq	48(%rsp), %rbp
	.p2align 4
	.p2align 3
.L274:
	movzwl	(%rdi), %ebx
	movl	%ebx, %eax
	sarw	$7, %bx
	testb	$64, %al
	jne	.L266
	.p2align 4
	.p2align 3
.L294:
	testw	%bx, %bx
	je	.L270
.L267:
	movl	%edx, %ecx
	orl	$-128, %eax
	leal	1(%rdx), %r8d
	movb	%al, 48(%rsp,%rcx)
	cmpl	$4095, %edx
	je	.L293
.L275:
	movl	%ebx, %eax
	movl	%r8d, %edx
	sarw	$7, %bx
	testb	$64, %al
	je	.L294
.L266:
	cmpw	$-1, %bx
	jne	.L267
.L270:
	movl	%edx, %ecx
	andl	$127, %eax
	leal	1(%rdx), %r8d
	movb	%al, 48(%rsp,%rcx)
	cmpl	$4095, %edx
	je	.L295
	addq	$2, %rdi
	cmpq	%r12, %rdi
	je	.L296
.L271:
	movl	%r8d, %edx
	jmp	.L274
	.p2align 4,,10
	.p2align 3
.L293:
	movl	$4096, %r8d
	movq	%rbp, %rdx
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
	xorl	%r8d, %r8d
	jmp	.L275
	.p2align 4,,10
	.p2align 3
.L296:
	testl	%r8d, %r8d
	je	.L289
	leaq	48(%rsp), %rdx
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
	nop
.L289:
	addq	$4144, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	ret
	.p2align 4,,10
	.p2align 3
.L295:
	leaq	48(%rsp), %rdx
	movl	$4096, %r8d
	movq	%rsi, %rcx
	addq	$2, %rdi
	call	_ZNSo5writeEPKcx
	cmpq	%rdi, %r12
	je	.L289
	xorl	%r8d, %r8d
	jmp	.L271
.L292:
	leaq	44(%rsp), %rdx
	movl	$4, %r8d
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
	jmp	.L264
	.seh_endproc
	.p2align 4
	.def	_ZN9Stockfish4Eval4NNUE13write_leb_128IsEEvRSoPKT_y.constprop.2;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE13write_leb_128IsEEvRSoPKT_y.constprop.2
_ZN9Stockfish4Eval4NNUE13write_leb_128IsEEvRSoPKT_y.constprop.2:
.LFB6595:
	pushq	%r12
	.seh_pushreg	%r12
	movl	$4144, %eax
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
	.seh_stackalloc	4144
	.seh_endprologue
	movl	$17, %r8d
	movq	%rdx, %rdi
	leaq	_ZN9Stockfish4Eval4NNUEL17Leb128MagicStringE(%rip), %rdx
	movq	%rcx, %rsi
	call	_ZNSo5writeEPKcx
	leaq	138412032(%rdi), %r12
	movq	%rdi, %r8
	xorl	%edx, %edx
	.p2align 4
	.p2align 3
.L300:
	movzwl	(%r8), %eax
	jmp	.L314
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L329:
	cmpw	$-1, %ax
	setne	%cl
	testb	%cl, %cl
	je	.L328
.L314:
	movl	%eax, %ecx
	addl	$1, %edx
	sarw	$7, %ax
	andl	$64, %ecx
	jne	.L329
	testw	%ax, %ax
	setne	%cl
	testb	%cl, %cl
	jne	.L314
.L328:
	addq	$2, %r8
	cmpq	%r8, %r12
	jne	.L300
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movl	%edx, 44(%rsp)
	jne	.L330
	movl	%edx, 48(%rsp)
	movl	$4, %r8d
	leaq	48(%rsp), %rdx
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
.L302:
	xorl	%edx, %edx
	leaq	48(%rsp), %rbp
	.p2align 4
	.p2align 3
.L312:
	movzwl	(%rdi), %ebx
	movl	%ebx, %eax
	sarw	$7, %bx
	testb	$64, %al
	jne	.L304
	.p2align 4
	.p2align 3
.L332:
	testw	%bx, %bx
	je	.L308
.L305:
	movl	%edx, %ecx
	orl	$-128, %eax
	leal	1(%rdx), %r8d
	movb	%al, 48(%rsp,%rcx)
	cmpl	$4095, %edx
	je	.L331
.L313:
	movl	%ebx, %eax
	movl	%r8d, %edx
	sarw	$7, %bx
	testb	$64, %al
	je	.L332
.L304:
	cmpw	$-1, %bx
	jne	.L305
.L308:
	movl	%edx, %ecx
	andl	$127, %eax
	leal	1(%rdx), %r8d
	movb	%al, 48(%rsp,%rcx)
	cmpl	$4095, %edx
	je	.L333
	addq	$2, %rdi
	cmpq	%r12, %rdi
	je	.L334
.L309:
	movl	%r8d, %edx
	jmp	.L312
	.p2align 4,,10
	.p2align 3
.L331:
	movl	$4096, %r8d
	movq	%rbp, %rdx
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
	xorl	%r8d, %r8d
	jmp	.L313
	.p2align 4,,10
	.p2align 3
.L334:
	testl	%r8d, %r8d
	je	.L327
	leaq	48(%rsp), %rdx
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
	nop
.L327:
	addq	$4144, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	ret
	.p2align 4,,10
	.p2align 3
.L333:
	leaq	48(%rsp), %rdx
	movl	$4096, %r8d
	movq	%rsi, %rcx
	addq	$2, %rdi
	call	_ZNSo5writeEPKcx
	cmpq	%rdi, %r12
	je	.L327
	xorl	%r8d, %r8d
	jmp	.L309
.L330:
	leaq	44(%rsp), %rdx
	movl	$4, %r8d
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
	jmp	.L302
	.seh_endproc
	.p2align 4
	.def	_ZN9Stockfish4Eval4NNUE13write_leb_128IsEEvRSoPKT_y.constprop.3;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE13write_leb_128IsEEvRSoPKT_y.constprop.3
_ZN9Stockfish4Eval4NNUE13write_leb_128IsEEvRSoPKT_y.constprop.3:
.LFB6596:
	pushq	%r12
	.seh_pushreg	%r12
	movl	$4144, %eax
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
	.seh_stackalloc	4144
	.seh_endprologue
	movl	$17, %r8d
	movq	%rdx, %rdi
	leaq	_ZN9Stockfish4Eval4NNUEL17Leb128MagicStringE(%rip), %rdx
	movq	%rcx, %rsi
	call	_ZNSo5writeEPKcx
	leaq	6144(%rdi), %r12
	movq	%rdi, %r8
	xorl	%edx, %edx
	.p2align 4
	.p2align 3
.L338:
	movzwl	(%r8), %eax
	jmp	.L352
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L367:
	cmpw	$-1, %ax
	setne	%cl
	testb	%cl, %cl
	je	.L366
.L352:
	movl	%eax, %ecx
	addl	$1, %edx
	sarw	$7, %ax
	andl	$64, %ecx
	jne	.L367
	testw	%ax, %ax
	setne	%cl
	testb	%cl, %cl
	jne	.L352
.L366:
	addq	$2, %r8
	cmpq	%r8, %r12
	jne	.L338
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movl	%edx, 44(%rsp)
	jne	.L368
	movl	%edx, 48(%rsp)
	movl	$4, %r8d
	leaq	48(%rsp), %rdx
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
.L340:
	xorl	%edx, %edx
	leaq	48(%rsp), %rbp
	.p2align 4
	.p2align 3
.L350:
	movzwl	(%rdi), %ebx
	movl	%ebx, %eax
	sarw	$7, %bx
	testb	$64, %al
	jne	.L342
	.p2align 4
	.p2align 3
.L370:
	testw	%bx, %bx
	je	.L346
.L343:
	movl	%edx, %ecx
	orl	$-128, %eax
	leal	1(%rdx), %r8d
	movb	%al, 48(%rsp,%rcx)
	cmpl	$4095, %edx
	je	.L369
.L351:
	movl	%ebx, %eax
	movl	%r8d, %edx
	sarw	$7, %bx
	testb	$64, %al
	je	.L370
.L342:
	cmpw	$-1, %bx
	jne	.L343
.L346:
	movl	%edx, %ecx
	andl	$127, %eax
	leal	1(%rdx), %r8d
	movb	%al, 48(%rsp,%rcx)
	cmpl	$4095, %edx
	je	.L371
	addq	$2, %rdi
	cmpq	%r12, %rdi
	je	.L372
.L347:
	movl	%r8d, %edx
	jmp	.L350
	.p2align 4,,10
	.p2align 3
.L369:
	movl	$4096, %r8d
	movq	%rbp, %rdx
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
	xorl	%r8d, %r8d
	jmp	.L351
	.p2align 4,,10
	.p2align 3
.L372:
	testl	%r8d, %r8d
	je	.L365
	leaq	48(%rsp), %rdx
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
	nop
.L365:
	addq	$4144, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	ret
	.p2align 4,,10
	.p2align 3
.L371:
	leaq	48(%rsp), %rdx
	movl	$4096, %r8d
	movq	%rsi, %rcx
	addq	$2, %rdi
	call	_ZNSo5writeEPKcx
	cmpq	%rdi, %r12
	je	.L365
	xorl	%r8d, %r8d
	jmp	.L347
.L368:
	leaq	44(%rsp), %rdx
	movl	$4, %r8d
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
	jmp	.L340
	.seh_endproc
	.p2align 4
	.def	_ZN9Stockfish4Eval4NNUE13write_leb_128IiEEvRSoPKT_y.constprop.0;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE13write_leb_128IiEEvRSoPKT_y.constprop.0
_ZN9Stockfish4Eval4NNUE13write_leb_128IiEEvRSoPKT_y.constprop.0:
.LFB6597:
	pushq	%r12
	.seh_pushreg	%r12
	movl	$4144, %eax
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
	.seh_stackalloc	4144
	.seh_endprologue
	movl	$17, %r8d
	movq	%rdx, %rdi
	leaq	_ZN9Stockfish4Eval4NNUEL17Leb128MagicStringE(%rip), %rdx
	movq	%rcx, %rsi
	call	_ZNSo5writeEPKcx
	leaq	720896(%rdi), %r12
	movq	%rdi, %r8
	xorl	%edx, %edx
	.p2align 4
	.p2align 3
.L376:
	movl	(%r8), %eax
	jmp	.L390
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L405:
	cmpl	$-1, %eax
	setne	%cl
	testb	%cl, %cl
	je	.L404
.L390:
	movl	%eax, %ecx
	addl	$1, %edx
	sarl	$7, %eax
	andl	$64, %ecx
	jne	.L405
	testl	%eax, %eax
	setne	%cl
	testb	%cl, %cl
	jne	.L390
.L404:
	addq	$4, %r8
	cmpq	%r8, %r12
	jne	.L376
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movl	%edx, 44(%rsp)
	jne	.L406
	movl	%edx, 48(%rsp)
	movl	$4, %r8d
	leaq	48(%rsp), %rdx
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
.L378:
	xorl	%edx, %edx
	leaq	48(%rsp), %rbp
	.p2align 4
	.p2align 3
.L388:
	movl	(%rdi), %ebx
	movl	%ebx, %eax
	sarl	$7, %ebx
	testb	$64, %al
	jne	.L380
	.p2align 4
	.p2align 3
.L408:
	testl	%ebx, %ebx
	je	.L384
.L381:
	movl	%edx, %ecx
	orl	$-128, %eax
	leal	1(%rdx), %r8d
	movb	%al, 48(%rsp,%rcx)
	cmpl	$4095, %edx
	je	.L407
.L389:
	movl	%ebx, %eax
	movl	%r8d, %edx
	sarl	$7, %ebx
	testb	$64, %al
	je	.L408
.L380:
	cmpl	$-1, %ebx
	jne	.L381
.L384:
	movl	%edx, %ecx
	andl	$127, %eax
	leal	1(%rdx), %r8d
	movb	%al, 48(%rsp,%rcx)
	cmpl	$4095, %edx
	je	.L409
	addq	$4, %rdi
	cmpq	%r12, %rdi
	je	.L410
.L385:
	movl	%r8d, %edx
	jmp	.L388
	.p2align 4,,10
	.p2align 3
.L407:
	movl	$4096, %r8d
	movq	%rbp, %rdx
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
	xorl	%r8d, %r8d
	jmp	.L389
	.p2align 4,,10
	.p2align 3
.L410:
	testl	%r8d, %r8d
	je	.L403
	leaq	48(%rsp), %rdx
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
	nop
.L403:
	addq	$4144, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	ret
	.p2align 4,,10
	.p2align 3
.L409:
	leaq	48(%rsp), %rdx
	movl	$4096, %r8d
	movq	%rsi, %rcx
	addq	$4, %rdi
	call	_ZNSo5writeEPKcx
	cmpq	%rdi, %r12
	je	.L403
	xorl	%r8d, %r8d
	jmp	.L385
.L406:
	leaq	44(%rsp), %rdx
	movl	$4, %r8d
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
	jmp	.L378
	.seh_endproc
	.section	.text$_ZSt27__throw_bad_optional_accessv,"x"
	.linkonce discard
	.globl	_ZSt27__throw_bad_optional_accessv
	.def	_ZSt27__throw_bad_optional_accessv;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZSt27__throw_bad_optional_accessv
_ZSt27__throw_bad_optional_accessv:
.LFB3198:
	subq	$40, %rsp
	.seh_stackalloc	40
	.seh_endprologue
	movl	$8, %ecx
	call	__cxa_allocate_exception
	leaq	16+_ZTVSt19bad_optional_access(%rip), %rdx
	leaq	_ZNSt19bad_optional_accessD1Ev(%rip), %r8
	movq	%rdx, (%rax)
	movq	%rax, %rcx
	leaq	_ZTISt19bad_optional_access(%rip), %rdx
	call	__cxa_throw
	nop
	.seh_endproc
	.section	.text$_ZN9Stockfish4Eval4NNUE8EvalFileD1Ev,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZN9Stockfish4Eval4NNUE8EvalFileD1Ev
	.def	_ZN9Stockfish4Eval4NNUE8EvalFileD1Ev;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE8EvalFileD1Ev
_ZN9Stockfish4Eval4NNUE8EvalFileD1Ev:
.LFB4763:
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$32, %rsp
	.seh_stackalloc	32
	.seh_endprologue
	movq	%rcx, %rbx
	movq	64(%rcx), %rcx
	leaq	80(%rbx), %rax
	cmpq	%rax, %rcx
	je	.L413
	movq	80(%rbx), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L413:
	movq	32(%rbx), %rcx
	leaq	48(%rbx), %rax
	cmpq	%rax, %rcx
	je	.L414
	movq	48(%rbx), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L414:
	movq	(%rbx), %rcx
	leaq	16(%rbx), %rax
	cmpq	%rax, %rcx
	je	.L416
	movq	16(%rbx), %rdx
	addq	$1, %rdx
	addq	$32, %rsp
	popq	%rbx
	jmp	_ZdlPvy
	.p2align 4,,10
	.p2align 3
.L416:
	addq	$32, %rsp
	popq	%rbx
	ret
	.seh_endproc
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEEC2ENS1_8EvalFileENS1_16EmbeddedNNUETypeE,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEEC2ENS1_8EvalFileENS1_16EmbeddedNNUETypeE
	.def	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEEC2ENS1_8EvalFileENS1_16EmbeddedNNUETypeE;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEEC2ENS1_8EvalFileENS1_16EmbeddedNNUETypeE
_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEEC2ENS1_8EvalFileENS1_16EmbeddedNNUETypeE:
.LFB5384:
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
	subq	$80, %rsp
	.seh_stackalloc	80
	.seh_endprologue
	vpxor	%xmm0, %xmm0, %xmm0
	vmovdqu	%xmm0, (%rcx)
	movq	%rdx, %rsi
	movq	8(%rdx), %rdx
	movq	%rcx, %rbx
	leaq	16(%rcx), %rbp
	leaq	32(%rcx), %rcx
	movl	%r8d, %edi
	movq	%rcx, 16(%rbx)
	movq	(%rsi), %r12
	movq	%rdx, 56(%rsp)
	cmpq	$15, %rdx
	ja	.L418
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L419
.L420:
	movq	%r12, %rdx
	call	memcpy
	movq	56(%rsp), %rax
.L422:
	movq	%rax, 24(%rbx)
	movq	40(%rsi), %rdx
	leaq	64(%rbx), %rcx
	leaq	48(%rbx), %r12
	movq	%rcx, 48(%rbx)
	movq	32(%rsi), %r9
	movq	%rdx, 64(%rsp)
	cmpq	$15, %rdx
	ja	.L423
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L424
.L425:
	movq	%r9, %rdx
	call	memcpy
	movq	64(%rsp), %rax
.L427:
	movq	%rax, 56(%rbx)
	movq	72(%rsi), %rdx
	leaq	96(%rbx), %rcx
	movq	%rcx, 80(%rbx)
	movq	64(%rsi), %rsi
	movq	%rdx, 72(%rsp)
	cmpq	$15, %rdx
	ja	.L428
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L429
.L430:
	movq	%rsi, %rdx
	call	memcpy
	movq	72(%rsp), %rax
.L432:
	movq	%rax, 88(%rbx)
	movl	%edi, 112(%rbx)
	addq	$80, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	ret
	.p2align 4,,10
	.p2align 3
.L419:
	movzbl	(%r12), %eax
	movb	%al, (%rcx)
	movq	56(%rsp), %rax
	jmp	.L422
	.p2align 4,,10
	.p2align 3
.L429:
	movzbl	(%rsi), %eax
	movb	%al, (%rcx)
	movq	72(%rsp), %rax
	jmp	.L432
	.p2align 4,,10
	.p2align 3
.L424:
	movzbl	(%r9), %eax
	movb	%al, (%rcx)
	movq	64(%rsp), %rax
	jmp	.L427
	.p2align 4,,10
	.p2align 3
.L423:
	leaq	64(%rsp), %rdx
	xorl	%r8d, %r8d
	movq	%r12, %rcx
	movq	%r9, 40(%rsp)
.LEHB0:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE0:
	movq	%rax, 48(%rbx)
	movq	%rax, %rcx
	movq	64(%rsp), %rax
	movq	40(%rsp), %r9
	testq	%rax, %rax
	movq	%rax, 64(%rbx)
	leaq	1(%rax), %r8
	je	.L424
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L427
	jmp	.L425
	.p2align 4,,10
	.p2align 3
.L418:
	leaq	56(%rsp), %rdx
	xorl	%r8d, %r8d
	movq	%rbp, %rcx
.LEHB1:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE1:
	movq	%rax, 16(%rbx)
	movq	%rax, %rcx
	movq	56(%rsp), %rax
	movq	%rax, 32(%rbx)
	leaq	1(%rax), %r8
	testq	%rax, %rax
	je	.L419
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L422
	jmp	.L420
	.p2align 4,,10
	.p2align 3
.L428:
	leaq	72(%rsp), %rdx
	xorl	%r8d, %r8d
	leaq	80(%rbx), %rcx
.LEHB2:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE2:
	movq	%rax, 80(%rbx)
	movq	%rax, %rcx
	movq	72(%rsp), %rax
	movq	%rax, 96(%rbx)
	leaq	1(%rax), %r8
	testq	%rax, %rax
	je	.L429
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L432
	jmp	.L430
.L442:
	movq	%rax, %rsi
	vzeroupper
.L434:
	movq	%rbp, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L435:
	movq	8(%rbx), %rax
	testq	%rax, %rax
	je	.L436
	leaq	-64(%rax), %rcx
	call	_ZN9Stockfish16std_aligned_freeEPv
.L436:
	movq	(%rbx), %rcx
	testq	%rcx, %rcx
	je	.L437
	call	_ZN9Stockfish24aligned_large_pages_freeEPv
.L437:
	movq	%rsi, %rcx
.LEHB3:
	call	_Unwind_Resume
.LEHE3:
.L441:
	movq	%rax, %rsi
	vzeroupper
	jmp	.L435
.L443:
	movq	%r12, %rcx
	movq	%rax, %rsi
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L434
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA5384:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5384-.LLSDACSB5384
.LLSDACSB5384:
	.uleb128 .LEHB0-.LFB5384
	.uleb128 .LEHE0-.LEHB0
	.uleb128 .L442-.LFB5384
	.uleb128 0
	.uleb128 .LEHB1-.LFB5384
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L441-.LFB5384
	.uleb128 0
	.uleb128 .LEHB2-.LFB5384
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L443-.LFB5384
	.uleb128 0
	.uleb128 .LEHB3-.LFB5384
	.uleb128 .LEHE3-.LEHB3
	.uleb128 0
	.uleb128 0
.LLSDACSE5384:
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEEC2ENS1_8EvalFileENS1_16EmbeddedNNUETypeE,"x"
	.linkonce discard
	.seh_endproc
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEEC1ENS1_8EvalFileENS1_16EmbeddedNNUETypeE,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEEC1ENS1_8EvalFileENS1_16EmbeddedNNUETypeE
	.def	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEEC1ENS1_8EvalFileENS1_16EmbeddedNNUETypeE;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEEC1ENS1_8EvalFileENS1_16EmbeddedNNUETypeE
_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEEC1ENS1_8EvalFileENS1_16EmbeddedNNUETypeE:
.LFB5385:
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
	subq	$80, %rsp
	.seh_stackalloc	80
	.seh_endprologue
	vpxor	%xmm0, %xmm0, %xmm0
	vmovdqu	%xmm0, (%rcx)
	movq	%rdx, %rsi
	movq	8(%rdx), %rdx
	movq	%rcx, %rbx
	leaq	16(%rcx), %rbp
	leaq	32(%rcx), %rcx
	movl	%r8d, %edi
	movq	%rcx, 16(%rbx)
	movq	(%rsi), %r12
	movq	%rdx, 56(%rsp)
	cmpq	$15, %rdx
	ja	.L465
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L466
.L467:
	movq	%r12, %rdx
	call	memcpy
	movq	56(%rsp), %rax
.L469:
	movq	%rax, 24(%rbx)
	movq	40(%rsi), %rdx
	leaq	64(%rbx), %rcx
	leaq	48(%rbx), %r12
	movq	%rcx, 48(%rbx)
	movq	32(%rsi), %r9
	movq	%rdx, 64(%rsp)
	cmpq	$15, %rdx
	ja	.L470
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L471
.L472:
	movq	%r9, %rdx
	call	memcpy
	movq	64(%rsp), %rax
.L474:
	movq	%rax, 56(%rbx)
	movq	72(%rsi), %rdx
	leaq	96(%rbx), %rcx
	movq	%rcx, 80(%rbx)
	movq	64(%rsi), %rsi
	movq	%rdx, 72(%rsp)
	cmpq	$15, %rdx
	ja	.L475
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L476
.L477:
	movq	%rsi, %rdx
	call	memcpy
	movq	72(%rsp), %rax
.L479:
	movq	%rax, 88(%rbx)
	movl	%edi, 112(%rbx)
	addq	$80, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	ret
	.p2align 4,,10
	.p2align 3
.L466:
	movzbl	(%r12), %eax
	movb	%al, (%rcx)
	movq	56(%rsp), %rax
	jmp	.L469
	.p2align 4,,10
	.p2align 3
.L476:
	movzbl	(%rsi), %eax
	movb	%al, (%rcx)
	movq	72(%rsp), %rax
	jmp	.L479
	.p2align 4,,10
	.p2align 3
.L471:
	movzbl	(%r9), %eax
	movb	%al, (%rcx)
	movq	64(%rsp), %rax
	jmp	.L474
	.p2align 4,,10
	.p2align 3
.L470:
	leaq	64(%rsp), %rdx
	xorl	%r8d, %r8d
	movq	%r12, %rcx
	movq	%r9, 40(%rsp)
.LEHB4:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE4:
	movq	%rax, 48(%rbx)
	movq	%rax, %rcx
	movq	64(%rsp), %rax
	movq	40(%rsp), %r9
	testq	%rax, %rax
	movq	%rax, 64(%rbx)
	leaq	1(%rax), %r8
	je	.L471
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L474
	jmp	.L472
	.p2align 4,,10
	.p2align 3
.L465:
	leaq	56(%rsp), %rdx
	xorl	%r8d, %r8d
	movq	%rbp, %rcx
.LEHB5:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE5:
	movq	%rax, 16(%rbx)
	movq	%rax, %rcx
	movq	56(%rsp), %rax
	movq	%rax, 32(%rbx)
	leaq	1(%rax), %r8
	testq	%rax, %rax
	je	.L466
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L469
	jmp	.L467
	.p2align 4,,10
	.p2align 3
.L475:
	leaq	72(%rsp), %rdx
	xorl	%r8d, %r8d
	leaq	80(%rbx), %rcx
.LEHB6:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE6:
	movq	%rax, 80(%rbx)
	movq	%rax, %rcx
	movq	72(%rsp), %rax
	movq	%rax, 96(%rbx)
	leaq	1(%rax), %r8
	testq	%rax, %rax
	je	.L476
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L479
	jmp	.L477
.L489:
	movq	%rax, %rsi
	vzeroupper
.L481:
	movq	%rbp, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L482:
	movq	8(%rbx), %rax
	testq	%rax, %rax
	je	.L483
	leaq	-64(%rax), %rcx
	call	_ZN9Stockfish16std_aligned_freeEPv
.L483:
	movq	(%rbx), %rcx
	testq	%rcx, %rcx
	je	.L484
	call	_ZN9Stockfish24aligned_large_pages_freeEPv
.L484:
	movq	%rsi, %rcx
.LEHB7:
	call	_Unwind_Resume
.LEHE7:
.L488:
	movq	%rax, %rsi
	vzeroupper
	jmp	.L482
.L490:
	movq	%r12, %rcx
	movq	%rax, %rsi
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L481
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA5385:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5385-.LLSDACSB5385
.LLSDACSB5385:
	.uleb128 .LEHB4-.LFB5385
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L489-.LFB5385
	.uleb128 0
	.uleb128 .LEHB5-.LFB5385
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L488-.LFB5385
	.uleb128 0
	.uleb128 .LEHB6-.LFB5385
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L490-.LFB5385
	.uleb128 0
	.uleb128 .LEHB7-.LFB5385
	.uleb128 .LEHE7-.LEHB7
	.uleb128 0
	.uleb128 0
.LLSDACSE5385:
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEEC1ENS1_8EvalFileENS1_16EmbeddedNNUETypeE,"x"
	.linkonce discard
	.seh_endproc
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEEC2ERKS8_,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEEC2ERKS8_
	.def	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEEC2ERKS8_;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEEC2ERKS8_
_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEEC2ERKS8_:
.LFB5391:
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$88, %rsp
	.seh_stackalloc	88
	.seh_endprologue
	vpxor	%xmm0, %xmm0, %xmm0
	vmovdqu	%xmm0, (%rcx)
	movq	%rdx, %rsi
	movq	24(%rdx), %rdx
	movq	%rcx, %rbx
	leaq	16(%rcx), %rdi
	leaq	32(%rcx), %rcx
	movq	%rcx, 16(%rbx)
	movq	16(%rsi), %rbp
	movq	%rdx, 56(%rsp)
	cmpq	$15, %rdx
	ja	.L512
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L513
.L514:
	movq	%rbp, %rdx
	call	memcpy
	movq	56(%rsp), %rax
.L516:
	movq	%rax, 24(%rbx)
	movq	56(%rsi), %rdx
	leaq	64(%rbx), %rcx
	leaq	48(%rbx), %rbp
	movq	%rcx, 48(%rbx)
	movq	48(%rsi), %r9
	movq	%rdx, 64(%rsp)
	cmpq	$15, %rdx
	ja	.L517
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L518
.L519:
	movq	%r9, %rdx
	call	memcpy
	movq	64(%rsp), %rax
.L521:
	movq	%rax, 56(%rbx)
	movq	88(%rsi), %rdx
	leaq	96(%rbx), %rcx
	movq	%rcx, 80(%rbx)
	movq	80(%rsi), %r9
	movq	%rdx, 72(%rsp)
	cmpq	$15, %rdx
	ja	.L522
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L523
.L524:
	movq	%r9, %rdx
	call	memcpy
	movq	72(%rsp), %rax
.L526:
	movq	%rax, 88(%rbx)
	movq	(%rsi), %rbp
	movl	112(%rsi), %eax
	movl	%eax, 112(%rbx)
	testq	%rbp, %rbp
	je	.L528
	movl	$139139072, %ecx
.LEHB8:
	call	_ZN9Stockfish25aligned_large_pages_allocEy
.LEHE8:
	movq	%rax, %rcx
	movl	$139139072, %r8d
	movq	%rbp, %rdx
	call	memcpy
	movq	%rax, %rcx
	movq	(%rbx), %rax
	movq	%rcx, (%rbx)
	testq	%rax, %rax
	je	.L528
	movq	%rax, %rcx
	call	_ZN9Stockfish24aligned_large_pages_freeEPv
.L528:
	movl	$405056, %edx
	movl	$64, %ecx
.LEHB9:
	call	_ZN9Stockfish17std_aligned_allocEyy
.LEHE9:
	movq	$8, (%rax)
	leaq	64(%rax), %rcx
	movl	$404992, %r8d
	xorl	%edx, %edx
	call	memset
	movq	8(%rbx), %rcx
	movq	%rax, 8(%rbx)
	testq	%rcx, %rcx
	je	.L533
	subq	$64, %rcx
	call	_ZN9Stockfish16std_aligned_freeEPv
.L533:
	movq	8(%rsi), %rsi
	testq	%rsi, %rsi
	je	.L570
	movq	8(%rbx), %rbx
	movl	$50624, %r8d
	movq	%rsi, %rdx
	movq	%rbx, %rcx
	call	memcpy
	leaq	50624(%rbx), %rcx
	leaq	50624(%rsi), %rdx
	movl	$50624, %r8d
	call	memcpy
	leaq	101248(%rbx), %rcx
	leaq	101248(%rsi), %rdx
	movl	$50624, %r8d
	call	memcpy
	leaq	151872(%rbx), %rcx
	leaq	151872(%rsi), %rdx
	movl	$50624, %r8d
	call	memcpy
	leaq	202496(%rbx), %rcx
	leaq	202496(%rsi), %rdx
	movl	$50624, %r8d
	call	memcpy
	leaq	253120(%rbx), %rcx
	leaq	253120(%rsi), %rdx
	movl	$50624, %r8d
	call	memcpy
	leaq	303744(%rbx), %rcx
	leaq	303744(%rsi), %rdx
	movl	$50624, %r8d
	call	memcpy
	leaq	354368(%rbx), %rcx
	leaq	354368(%rsi), %rdx
	movl	$50624, %r8d
	call	memcpy
	nop
.L570:
	addq	$88, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	ret
	.p2align 4,,10
	.p2align 3
.L513:
	movzbl	0(%rbp), %eax
	movb	%al, (%rcx)
	movq	56(%rsp), %rax
	jmp	.L516
	.p2align 4,,10
	.p2align 3
.L523:
	movzbl	(%r9), %eax
	movb	%al, (%rcx)
	movq	72(%rsp), %rax
	jmp	.L526
	.p2align 4,,10
	.p2align 3
.L518:
	movzbl	(%r9), %eax
	movb	%al, (%rcx)
	movq	64(%rsp), %rax
	jmp	.L521
	.p2align 4,,10
	.p2align 3
.L517:
	leaq	64(%rsp), %rdx
	xorl	%r8d, %r8d
	movq	%rbp, %rcx
	movq	%r9, 40(%rsp)
.LEHB10:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE10:
	movq	%rax, 48(%rbx)
	movq	%rax, %rcx
	movq	64(%rsp), %rax
	movq	40(%rsp), %r9
	testq	%rax, %rax
	movq	%rax, 64(%rbx)
	leaq	1(%rax), %r8
	je	.L518
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L521
	jmp	.L519
	.p2align 4,,10
	.p2align 3
.L512:
	leaq	56(%rsp), %rdx
	xorl	%r8d, %r8d
	movq	%rdi, %rcx
.LEHB11:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE11:
	movq	%rax, 16(%rbx)
	movq	%rax, %rcx
	movq	56(%rsp), %rax
	movq	%rax, 32(%rbx)
	leaq	1(%rax), %r8
	testq	%rax, %rax
	je	.L513
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L516
	jmp	.L514
	.p2align 4,,10
	.p2align 3
.L522:
	leaq	72(%rsp), %rdx
	xorl	%r8d, %r8d
	leaq	80(%rbx), %rcx
	movq	%r9, 40(%rsp)
.LEHB12:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE12:
	movq	%rax, 80(%rbx)
	movq	%rax, %rcx
	movq	72(%rsp), %rax
	movq	40(%rsp), %r9
	testq	%rax, %rax
	movq	%rax, 96(%rbx)
	leaq	1(%rax), %r8
	je	.L523
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L526
	jmp	.L524
.L543:
	movq	%rdi, %rcx
	movq	%rax, %rsi
	vzeroupper
	call	_ZN9Stockfish4Eval4NNUE8EvalFileD1Ev
.L531:
	movq	8(%rbx), %rax
	testq	%rax, %rax
	je	.L537
	leaq	-64(%rax), %rcx
	call	_ZN9Stockfish16std_aligned_freeEPv
.L537:
	movq	(%rbx), %rcx
	testq	%rcx, %rcx
	je	.L538
	call	_ZN9Stockfish24aligned_large_pages_freeEPv
.L538:
	movq	%rsi, %rcx
.LEHB13:
	call	_Unwind_Resume
.LEHE13:
.L544:
	movq	%rax, %rsi
	vzeroupper
.L530:
	movq	%rdi, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L531
.L542:
	movq	%rax, %rsi
	vzeroupper
	jmp	.L531
.L545:
	movq	%rbp, %rcx
	movq	%rax, %rsi
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L530
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA5391:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5391-.LLSDACSB5391
.LLSDACSB5391:
	.uleb128 .LEHB8-.LFB5391
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L543-.LFB5391
	.uleb128 0
	.uleb128 .LEHB9-.LFB5391
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L543-.LFB5391
	.uleb128 0
	.uleb128 .LEHB10-.LFB5391
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L544-.LFB5391
	.uleb128 0
	.uleb128 .LEHB11-.LFB5391
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L542-.LFB5391
	.uleb128 0
	.uleb128 .LEHB12-.LFB5391
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L545-.LFB5391
	.uleb128 0
	.uleb128 .LEHB13-.LFB5391
	.uleb128 .LEHE13-.LEHB13
	.uleb128 0
	.uleb128 0
.LLSDACSE5391:
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEEC2ERKS8_,"x"
	.linkonce discard
	.seh_endproc
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEEC1ERKS8_,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEEC1ERKS8_
	.def	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEEC1ERKS8_;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEEC1ERKS8_
_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEEC1ERKS8_:
.LFB5392:
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$88, %rsp
	.seh_stackalloc	88
	.seh_endprologue
	vpxor	%xmm0, %xmm0, %xmm0
	vmovdqu	%xmm0, (%rcx)
	movq	%rdx, %rsi
	movq	24(%rdx), %rdx
	movq	%rcx, %rbx
	leaq	16(%rcx), %rdi
	leaq	32(%rcx), %rcx
	movq	%rcx, 16(%rbx)
	movq	16(%rsi), %rbp
	movq	%rdx, 56(%rsp)
	cmpq	$15, %rdx
	ja	.L572
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L573
.L574:
	movq	%rbp, %rdx
	call	memcpy
	movq	56(%rsp), %rax
.L576:
	movq	%rax, 24(%rbx)
	movq	56(%rsi), %rdx
	leaq	64(%rbx), %rcx
	leaq	48(%rbx), %rbp
	movq	%rcx, 48(%rbx)
	movq	48(%rsi), %r9
	movq	%rdx, 64(%rsp)
	cmpq	$15, %rdx
	ja	.L577
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L578
.L579:
	movq	%r9, %rdx
	call	memcpy
	movq	64(%rsp), %rax
.L581:
	movq	%rax, 56(%rbx)
	movq	88(%rsi), %rdx
	leaq	96(%rbx), %rcx
	movq	%rcx, 80(%rbx)
	movq	80(%rsi), %r9
	movq	%rdx, 72(%rsp)
	cmpq	$15, %rdx
	ja	.L582
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L583
.L584:
	movq	%r9, %rdx
	call	memcpy
	movq	72(%rsp), %rax
.L586:
	movq	%rax, 88(%rbx)
	movq	(%rsi), %rbp
	movl	112(%rsi), %eax
	movl	%eax, 112(%rbx)
	testq	%rbp, %rbp
	je	.L588
	movl	$139139072, %ecx
.LEHB14:
	call	_ZN9Stockfish25aligned_large_pages_allocEy
.LEHE14:
	movq	%rax, %rcx
	movl	$139139072, %r8d
	movq	%rbp, %rdx
	call	memcpy
	movq	%rax, %rcx
	movq	(%rbx), %rax
	movq	%rcx, (%rbx)
	testq	%rax, %rax
	je	.L588
	movq	%rax, %rcx
	call	_ZN9Stockfish24aligned_large_pages_freeEPv
.L588:
	movl	$405056, %edx
	movl	$64, %ecx
.LEHB15:
	call	_ZN9Stockfish17std_aligned_allocEyy
.LEHE15:
	movq	$8, (%rax)
	leaq	64(%rax), %rcx
	movl	$404992, %r8d
	xorl	%edx, %edx
	call	memset
	movq	8(%rbx), %rcx
	movq	%rax, 8(%rbx)
	testq	%rcx, %rcx
	je	.L593
	subq	$64, %rcx
	call	_ZN9Stockfish16std_aligned_freeEPv
.L593:
	movq	8(%rsi), %rsi
	testq	%rsi, %rsi
	je	.L630
	movq	8(%rbx), %rbx
	movl	$50624, %r8d
	movq	%rsi, %rdx
	movq	%rbx, %rcx
	call	memcpy
	leaq	50624(%rbx), %rcx
	leaq	50624(%rsi), %rdx
	movl	$50624, %r8d
	call	memcpy
	leaq	101248(%rbx), %rcx
	leaq	101248(%rsi), %rdx
	movl	$50624, %r8d
	call	memcpy
	leaq	151872(%rbx), %rcx
	leaq	151872(%rsi), %rdx
	movl	$50624, %r8d
	call	memcpy
	leaq	202496(%rbx), %rcx
	leaq	202496(%rsi), %rdx
	movl	$50624, %r8d
	call	memcpy
	leaq	253120(%rbx), %rcx
	leaq	253120(%rsi), %rdx
	movl	$50624, %r8d
	call	memcpy
	leaq	303744(%rbx), %rcx
	leaq	303744(%rsi), %rdx
	movl	$50624, %r8d
	call	memcpy
	leaq	354368(%rbx), %rcx
	leaq	354368(%rsi), %rdx
	movl	$50624, %r8d
	call	memcpy
	nop
.L630:
	addq	$88, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	ret
	.p2align 4,,10
	.p2align 3
.L573:
	movzbl	0(%rbp), %eax
	movb	%al, (%rcx)
	movq	56(%rsp), %rax
	jmp	.L576
	.p2align 4,,10
	.p2align 3
.L583:
	movzbl	(%r9), %eax
	movb	%al, (%rcx)
	movq	72(%rsp), %rax
	jmp	.L586
	.p2align 4,,10
	.p2align 3
.L578:
	movzbl	(%r9), %eax
	movb	%al, (%rcx)
	movq	64(%rsp), %rax
	jmp	.L581
	.p2align 4,,10
	.p2align 3
.L577:
	leaq	64(%rsp), %rdx
	xorl	%r8d, %r8d
	movq	%rbp, %rcx
	movq	%r9, 40(%rsp)
.LEHB16:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE16:
	movq	%rax, 48(%rbx)
	movq	%rax, %rcx
	movq	64(%rsp), %rax
	movq	40(%rsp), %r9
	testq	%rax, %rax
	movq	%rax, 64(%rbx)
	leaq	1(%rax), %r8
	je	.L578
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L581
	jmp	.L579
	.p2align 4,,10
	.p2align 3
.L572:
	leaq	56(%rsp), %rdx
	xorl	%r8d, %r8d
	movq	%rdi, %rcx
.LEHB17:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE17:
	movq	%rax, 16(%rbx)
	movq	%rax, %rcx
	movq	56(%rsp), %rax
	movq	%rax, 32(%rbx)
	leaq	1(%rax), %r8
	testq	%rax, %rax
	je	.L573
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L576
	jmp	.L574
	.p2align 4,,10
	.p2align 3
.L582:
	leaq	72(%rsp), %rdx
	xorl	%r8d, %r8d
	leaq	80(%rbx), %rcx
	movq	%r9, 40(%rsp)
.LEHB18:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE18:
	movq	%rax, 80(%rbx)
	movq	%rax, %rcx
	movq	72(%rsp), %rax
	movq	40(%rsp), %r9
	testq	%rax, %rax
	movq	%rax, 96(%rbx)
	leaq	1(%rax), %r8
	je	.L583
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L586
	jmp	.L584
.L603:
	movq	%rdi, %rcx
	movq	%rax, %rsi
	vzeroupper
	call	_ZN9Stockfish4Eval4NNUE8EvalFileD1Ev
.L591:
	movq	8(%rbx), %rax
	testq	%rax, %rax
	je	.L597
	leaq	-64(%rax), %rcx
	call	_ZN9Stockfish16std_aligned_freeEPv
.L597:
	movq	(%rbx), %rcx
	testq	%rcx, %rcx
	je	.L598
	call	_ZN9Stockfish24aligned_large_pages_freeEPv
.L598:
	movq	%rsi, %rcx
.LEHB19:
	call	_Unwind_Resume
.LEHE19:
.L604:
	movq	%rax, %rsi
	vzeroupper
.L590:
	movq	%rdi, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L591
.L602:
	movq	%rax, %rsi
	vzeroupper
	jmp	.L591
.L605:
	movq	%rbp, %rcx
	movq	%rax, %rsi
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L590
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA5392:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5392-.LLSDACSB5392
.LLSDACSB5392:
	.uleb128 .LEHB14-.LFB5392
	.uleb128 .LEHE14-.LEHB14
	.uleb128 .L603-.LFB5392
	.uleb128 0
	.uleb128 .LEHB15-.LFB5392
	.uleb128 .LEHE15-.LEHB15
	.uleb128 .L603-.LFB5392
	.uleb128 0
	.uleb128 .LEHB16-.LFB5392
	.uleb128 .LEHE16-.LEHB16
	.uleb128 .L604-.LFB5392
	.uleb128 0
	.uleb128 .LEHB17-.LFB5392
	.uleb128 .LEHE17-.LEHB17
	.uleb128 .L602-.LFB5392
	.uleb128 0
	.uleb128 .LEHB18-.LFB5392
	.uleb128 .LEHE18-.LEHB18
	.uleb128 .L605-.LFB5392
	.uleb128 0
	.uleb128 .LEHB19-.LFB5392
	.uleb128 .LEHE19-.LEHB19
	.uleb128 0
	.uleb128 0
.LLSDACSE5392:
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEEC1ERKS8_,"x"
	.linkonce discard
	.seh_endproc
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEEaSERKS8_,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEEaSERKS8_
	.def	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEEaSERKS8_;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEEaSERKS8_
_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEEaSERKS8_:
.LFB5393:
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$32, %rsp
	.seh_stackalloc	32
	.seh_endprologue
	movq	%rdx, %rsi
	movq	%rcx, %rbx
	leaq	16(%rdx), %rdx
	leaq	16(%rcx), %rcx
.LEHB20:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
	leaq	48(%rsi), %rdx
	leaq	48(%rbx), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
	leaq	80(%rsi), %rdx
	leaq	80(%rbx), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
	movl	112(%rsi), %eax
	movq	(%rsi), %rdi
	movl	%eax, 112(%rbx)
	testq	%rdi, %rdi
	je	.L633
	movl	$139139072, %ecx
	call	_ZN9Stockfish25aligned_large_pages_allocEy
.LEHE20:
	movl	$139139072, %r8d
	movq	%rdi, %rdx
	movq	%rax, %rcx
	call	memcpy
	movq	%rax, %rcx
	movq	(%rbx), %rax
	movq	%rcx, (%rbx)
	testq	%rax, %rax
	je	.L633
	movq	%rax, %rcx
	call	_ZN9Stockfish24aligned_large_pages_freeEPv
.L633:
	movl	$405056, %edx
	movl	$64, %ecx
.LEHB21:
	call	_ZN9Stockfish17std_aligned_allocEyy
.LEHE21:
	movl	$404992, %r8d
	xorl	%edx, %edx
	movq	$8, (%rax)
	leaq	64(%rax), %rcx
	call	memset
	movq	8(%rbx), %rcx
	movq	%rax, 8(%rbx)
	testq	%rcx, %rcx
	je	.L635
	subq	$64, %rcx
	call	_ZN9Stockfish16std_aligned_freeEPv
.L635:
	movq	8(%rsi), %rsi
	testq	%rsi, %rsi
	je	.L636
	movq	8(%rbx), %rdi
	movl	$50624, %r8d
	movq	%rsi, %rdx
	movq	%rdi, %rcx
	call	memcpy
	leaq	50624(%rdi), %rcx
	leaq	50624(%rsi), %rdx
	movl	$50624, %r8d
	call	memcpy
	leaq	101248(%rdi), %rcx
	leaq	101248(%rsi), %rdx
	movl	$50624, %r8d
	call	memcpy
	leaq	151872(%rdi), %rcx
	leaq	151872(%rsi), %rdx
	movl	$50624, %r8d
	call	memcpy
	leaq	202496(%rdi), %rcx
	leaq	202496(%rsi), %rdx
	movl	$50624, %r8d
	call	memcpy
	leaq	253120(%rdi), %rcx
	leaq	253120(%rsi), %rdx
	movl	$50624, %r8d
	call	memcpy
	leaq	303744(%rdi), %rcx
	leaq	303744(%rsi), %rdx
	movl	$50624, %r8d
	call	memcpy
	leaq	354368(%rdi), %rcx
	leaq	354368(%rsi), %rdx
	movl	$50624, %r8d
	call	memcpy
.L636:
	movq	%rbx, %rax
	addq	$32, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	ret
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA5393:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5393-.LLSDACSB5393
.LLSDACSB5393:
	.uleb128 .LEHB20-.LFB5393
	.uleb128 .LEHE20-.LEHB20
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB21-.LFB5393
	.uleb128 .LEHE21-.LEHB21
	.uleb128 0
	.uleb128 0
.LLSDACSE5393:
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEEaSERKS8_,"x"
	.linkonce discard
	.seh_endproc
	.section	.text$_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE8evaluateERKNS_8PositionERNS1_16AccumulatorStackEPNS1_17AccumulatorCaches5CacheILj3072EEE,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE8evaluateERKNS_8PositionERNS1_16AccumulatorStackEPNS1_17AccumulatorCaches5CacheILj3072EEE
	.def	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE8evaluateERKNS_8PositionERNS1_16AccumulatorStackEPNS1_17AccumulatorCaches5CacheILj3072EEE;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE8evaluateERKNS_8PositionERNS1_16AccumulatorStackEPNS1_17AccumulatorCaches5CacheILj3072EEE
_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE8evaluateERKNS_8PositionERNS1_16AccumulatorStackEPNS1_17AccumulatorCaches5CacheILj3072EEE:
.LFB5401:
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
	subq	$3248, %rsp
	.seh_stackalloc	3248
	vmovups	%xmm6, 3168(%rsp)
	.seh_savexmm	%xmm6, 3168
	vmovups	%xmm7, 3184(%rsp)
	.seh_savexmm	%xmm7, 3184
	vmovups	%xmm8, 3200(%rsp)
	.seh_savexmm	%xmm8, 3200
	vmovups	%xmm9, 3216(%rsp)
	.seh_savexmm	%xmm9, 3216
	vmovups	%xmm10, 3232(%rsp)
	.seh_savexmm	%xmm10, 3232
	.seh_endprologue
	movq	.refptr.board(%rip), %r13
	movq	0(%r13), %rax
	vmovdqu	28(%rax), %xmm0
	vpaddd	44(%rax), %xmm0, %xmm0
	vpaddd	60(%rax), %xmm0, %xmm0
	movq	%r9, %r12
	movq	%rdx, %rdi
	movq	%r8, %rdx
	movq	%rcx, %rbx
	vpsrldq	$8, %xmm0, %xmm1
	movq	(%rdi), %r8
	movq	%r12, %rcx
	leaq	111(%rsp), %rsi
	vpaddd	%xmm1, %xmm0, %xmm0
	vpsrldq	$4, %xmm0, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vmovd	%xmm0, %eax
	leal	2(%rax), %r9d
	subl	$1, %eax
	cmovns	%eax, %r9d
	andq	$-64, %rsi
	sarl	$2, %r9d
	movl	%r9d, %ebp
	movq	3344(%rsp), %r9
	call	_ZN9Stockfish4Eval4NNUE16AccumulatorStack8evaluateILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEvRKNS_8PositionERKNS1_18FeatureTransformerIXT_EXT0_EEERNS1_17AccumulatorCaches5CacheIXT_EEE
	movq	%r12, %rcx
	call	_ZNK9Stockfish4Eval4NNUE16AccumulatorStack6latestEv
	movslq	%ebp, %r9
	vpcmpeqd	%ymm5, %ymm5, %ymm5
	movq	%rsi, %r8
	movq	%rax, %r11
	movq	0(%r13), %rax
	leaq	40(%rsp), %r10
	leaq	3072(%rsi), %r13
	vpxor	%xmm3, %xmm3, %xmm3
	vpsrlw	$8, %ymm5, %ymm5
	movslq	(%rax), %rax
	movl	%eax, %edx
	leaq	(%r9,%rax,8), %rcx
	movl	%eax, 40(%rsp)
	xorl	$1, %edx
	movl	12288(%r11,%rcx,4), %ebp
	movl	%edx, 44(%rsp)
	movslq	%edx, %rdx
	leaq	(%r9,%rdx,8), %rax
	subl	12288(%r11,%rax,4), %ebp
	movl	$16646398, %eax
	vmovd	%eax, %xmm2
	vpbroadcastd	%xmm2, %ymm2
.L648:
	movslq	(%r10), %rax
	leaq	(%rax,%rax,2), %rax
	salq	$11, %rax
	leaq	(%r11,%rax), %rcx
	leaq	3072(%r11,%rax), %rdx
	xorl	%eax, %eax
	.p2align 4
	.p2align 3
.L647:
	vpmaxsw	(%rcx,%rax,2), %ymm3, %ymm0
	vpmaxsw	(%rdx,%rax,2), %ymm3, %ymm1
	vpmaxsw	32(%rdx,%rax,2), %ymm3, %ymm4
	vpminsw	%ymm2, %ymm1, %ymm1
	vpminsw	%ymm2, %ymm0, %ymm0
	vpmullw	%ymm1, %ymm0, %ymm0
	vpmaxsw	32(%rcx,%rax,2), %ymm3, %ymm1
	vpminsw	%ymm2, %ymm4, %ymm4
	vpminsw	%ymm2, %ymm1, %ymm1
	vpmullw	%ymm4, %ymm1, %ymm1
	vpsrlw	$9, %ymm0, %ymm0
	vpand	%ymm0, %ymm5, %ymm0
	vpsrlw	$9, %ymm1, %ymm1
	vpand	%ymm1, %ymm5, %ymm1
	vpackuswb	%ymm1, %ymm0, %ymm0
	vpermq	$216, %ymm0, %ymm0
	vmovdqu	%ymm0, (%r8,%rax)
	addq	$32, %rax
	cmpq	$1536, %rax
	jne	.L647
	addq	$1536, %r8
	addq	$4, %r10
	cmpq	%r8, %r13
	jne	.L648
	imulq	$50624, %r9, %r12
	leaq	__emutls_v._ZGVZN9Stockfish4Eval4NNUE19NetworkArchitectureILj3072ELi15ELi32EE9propagateEPKhE6buffer(%rip), %rcx
	addq	8(%rdi), %r12
	vzeroupper
	call	__emutls_get_address
	leaq	__emutls_v._ZZN9Stockfish4Eval4NNUE19NetworkArchitectureILj3072ELi15ELi32EE9propagateEPKhE6buffer(%rip), %rcx
	movq	%rax, %r14
	call	__emutls_get_address
	movq	%rax, %rdx
	cmpb	$0, (%r14)
	je	.L676
.L649:
	vmovdqu	(%r12), %ymm0
	leaq	64(%r12), %rcx
	vmovdqu	%ymm0, (%rdx)
	vmovdqu	32(%r12), %ymm0
	vmovdqu	%ymm0, 32(%rdx)
	jmp	.L651
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L650:
	addq	$1, %rsi
	addq	$1, %rcx
	cmpq	%rsi, %r13
	je	.L677
.L651:
	movzbl	(%rsi), %eax
	testb	%al, %al
	je	.L650
	movsbl	(%rcx), %r8d
	imull	%eax, %r8d
	addl	%r8d, (%rdx)
	movsbl	3072(%rcx), %r8d
	imull	%eax, %r8d
	addl	%r8d, 4(%rdx)
	movsbl	6144(%rcx), %r8d
	imull	%eax, %r8d
	addl	%r8d, 8(%rdx)
	movsbl	9216(%rcx), %r8d
	imull	%eax, %r8d
	addl	%r8d, 12(%rdx)
	movsbl	12288(%rcx), %r8d
	imull	%eax, %r8d
	addl	%r8d, 16(%rdx)
	movsbl	15360(%rcx), %r8d
	imull	%eax, %r8d
	addl	%r8d, 20(%rdx)
	movsbl	18432(%rcx), %r8d
	imull	%eax, %r8d
	addl	%r8d, 24(%rdx)
	movsbl	21504(%rcx), %r8d
	imull	%eax, %r8d
	addl	%r8d, 28(%rdx)
	movsbl	24576(%rcx), %r8d
	imull	%eax, %r8d
	addl	%r8d, 32(%rdx)
	movsbl	27648(%rcx), %r8d
	imull	%eax, %r8d
	addl	%r8d, 36(%rdx)
	movsbl	30720(%rcx), %r8d
	imull	%eax, %r8d
	addl	%r8d, 40(%rdx)
	movsbl	33792(%rcx), %r8d
	imull	%eax, %r8d
	addl	%r8d, 44(%rdx)
	movsbl	36864(%rcx), %r8d
	imull	%eax, %r8d
	addl	%r8d, 48(%rdx)
	movsbl	39936(%rcx), %r8d
	imull	%eax, %r8d
	addl	%r8d, 52(%rdx)
	movsbl	43008(%rcx), %r8d
	imull	%eax, %r8d
	addl	%r8d, 56(%rdx)
	movsbl	46080(%rcx), %r8d
	imull	%r8d, %eax
	addl	%eax, 60(%rdx)
	addq	$1, %rsi
	addq	$1, %rcx
	cmpq	%rsi, %r13
	jne	.L651
.L677:
	vmovdqu	(%rdx), %xmm6
	movl	$127, %eax
	vmovdqu	16(%rdx), %xmm7
	xorl	%r11d, %r11d
	vmovq	%rax, %xmm8
	vmovdqu	32(%rdx), %xmm3
	vmovdqu	48(%rdx), %xmm4
	leaq	256(%rdx), %rsi
	vpunpckldq	%xmm6, %xmm6, %xmm0
	vpunpcklqdq	%xmm8, %xmm8, %xmm8
	leaq	384(%rdx), %r13
	vpmuldq	%xmm0, %xmm0, %xmm0
	vpsrlq	$19, %xmm0, %xmm1
	vpsrad	$19, %xmm0, %xmm0
	vpblendd	$5, %xmm1, %xmm0, %xmm0
	vpcmpgtq	%xmm8, %xmm0, %xmm1
	vpblendvb	%xmm1, %xmm8, %xmm0, %xmm1
	vpunpckhdq	%xmm6, %xmm6, %xmm0
	vpmuldq	%xmm0, %xmm0, %xmm0
	vpsrlq	$19, %xmm0, %xmm2
	vpsrad	$19, %xmm0, %xmm0
	vpblendd	$5, %xmm2, %xmm0, %xmm0
	vpcmpgtq	%xmm8, %xmm0, %xmm2
	vpblendvb	%xmm2, %xmm8, %xmm0, %xmm0
	vshufps	$136, %xmm0, %xmm1, %xmm1
	vpunpckldq	%xmm7, %xmm7, %xmm0
	vpmuldq	%xmm0, %xmm0, %xmm0
	vpsrlq	$19, %xmm0, %xmm2
	vpsrad	$19, %xmm0, %xmm0
	vpblendd	$5, %xmm2, %xmm0, %xmm0
	vpcmpgtq	%xmm8, %xmm0, %xmm2
	vpblendvb	%xmm2, %xmm8, %xmm0, %xmm2
	vpunpckhdq	%xmm7, %xmm7, %xmm0
	vpmuldq	%xmm0, %xmm0, %xmm0
	vpsrad	$6, %xmm7, %xmm7
	vpsrlq	$19, %xmm0, %xmm5
	vpsrad	$19, %xmm0, %xmm0
	vpblendd	$5, %xmm5, %xmm0, %xmm0
	vpcmpgtq	%xmm8, %xmm0, %xmm5
	vpblendvb	%xmm5, %xmm8, %xmm0, %xmm0
	vpxor	%xmm5, %xmm5, %xmm5
	vshufps	$136, %xmm0, %xmm2, %xmm2
	vpblendw	$85, %xmm1, %xmm5, %xmm0
	vpunpckldq	%xmm3, %xmm3, %xmm1
	vpblendw	$85, %xmm2, %xmm5, %xmm2
	vpmuldq	%xmm1, %xmm1, %xmm1
	vpackusdw	%xmm2, %xmm0, %xmm0
	vpsrlq	$19, %xmm1, %xmm2
	vpsrad	$19, %xmm1, %xmm1
	vpblendd	$5, %xmm2, %xmm1, %xmm1
	vpcmpgtq	%xmm8, %xmm1, %xmm2
	vpblendvb	%xmm2, %xmm8, %xmm1, %xmm1
	vpunpckhdq	%xmm3, %xmm3, %xmm2
	vpmuldq	%xmm2, %xmm2, %xmm2
	vpsrad	$6, %xmm3, %xmm3
	vpsrlq	$19, %xmm2, %xmm9
	vpsrad	$19, %xmm2, %xmm2
	vpblendd	$5, %xmm9, %xmm2, %xmm2
	vpcmpgtq	%xmm8, %xmm2, %xmm9
	vpblendvb	%xmm9, %xmm8, %xmm2, %xmm2
	vshufps	$136, %xmm2, %xmm1, %xmm1
	vpunpckldq	%xmm4, %xmm4, %xmm2
	vpblendw	$85, %xmm1, %xmm5, %xmm1
	vpmuldq	%xmm2, %xmm2, %xmm2
	vpsrlq	$19, %xmm2, %xmm9
	vpsrad	$19, %xmm2, %xmm2
	vpblendd	$5, %xmm9, %xmm2, %xmm2
	vpcmpgtq	%xmm8, %xmm2, %xmm9
	vpblendvb	%xmm9, %xmm8, %xmm2, %xmm2
	vpunpckhdq	%xmm4, %xmm4, %xmm9
	vpmuldq	%xmm9, %xmm9, %xmm9
	vpsrad	$6, %xmm4, %xmm4
	vpsrlq	$19, %xmm9, %xmm10
	vpsrad	$19, %xmm9, %xmm9
	vpblendd	$5, %xmm10, %xmm9, %xmm9
	vpcmpgtq	%xmm8, %xmm9, %xmm10
	vpblendvb	%xmm10, %xmm8, %xmm9, %xmm9
	vshufps	$136, %xmm9, %xmm2, %xmm2
	vpblendw	$85, %xmm2, %xmm5, %xmm2
	vpackusdw	%xmm2, %xmm1, %xmm1
	vpcmpeqd	%xmm2, %xmm2, %xmm2
	vpsrlw	$8, %xmm2, %xmm2
	vpand	%xmm1, %xmm2, %xmm1
	vpand	%xmm0, %xmm2, %xmm0
	vpackuswb	%xmm1, %xmm0, %xmm0
	vpcmpeqd	%xmm1, %xmm1, %xmm1
	vmovdqu	%xmm0, 128(%rdx)
	vpsrad	$6, %xmm6, %xmm0
	vpxor	%xmm6, %xmm6, %xmm6
	vpsrld	$25, %xmm1, %xmm1
	vpmaxsd	%xmm6, %xmm0, %xmm0
	vpmaxsd	%xmm6, %xmm7, %xmm7
	vpmaxsd	%xmm6, %xmm3, %xmm3
	vpmaxsd	%xmm6, %xmm4, %xmm4
	vpminsd	%xmm1, %xmm0, %xmm0
	vpminsd	%xmm1, %xmm7, %xmm7
	vpminsd	%xmm1, %xmm3, %xmm3
	vpminsd	%xmm1, %xmm4, %xmm4
	vpblendw	$85, %xmm0, %xmm5, %xmm0
	vpblendw	$85, %xmm7, %xmm5, %xmm7
	vpblendw	$85, %xmm3, %xmm5, %xmm3
	vpblendw	$85, %xmm4, %xmm5, %xmm5
	vpackusdw	%xmm7, %xmm0, %xmm0
	vpackusdw	%xmm5, %xmm3, %xmm1
	vpand	%xmm0, %xmm2, %xmm0
	vpand	%xmm1, %xmm2, %xmm2
	vpackuswb	%xmm2, %xmm0, %xmm0
	vmovdqu	%xmm0, 192(%rdx)
	movq	199(%rdx), %rax
	vmovq	%xmm0, 143(%rdx)
	movq	%rax, 150(%rdx)
	leaq	49408(%r12), %rax
	vmovdqu	49280(%r12), %ymm0
	vmovdqu	%ymm0, 256(%rdx)
	vmovdqu	49312(%r12), %ymm0
	vmovdqu	%ymm0, 32(%rsi)
	vmovdqu	49344(%r12), %ymm0
	vmovdqu	%ymm0, 64(%rsi)
	vmovdqu	49376(%r12), %ymm0
	vmovdqu	%ymm0, 96(%rsi)
	vpcmpeqd	%ymm0, %ymm0, %ymm0
	vpsrlw	$8, %ymm0, %ymm0
	jmp	.L653
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L657:
	addq	$1, %r11
	addq	$1, %rax
	cmpq	$30, %r11
	je	.L678
.L653:
	movzbl	128(%rdx,%r11), %ecx
	testb	%cl, %cl
	je	.L657
	cmpq	%rax, %r13
	jbe	.L662
	leaq	993(%rax), %r8
	cmpq	%r8, %rsi
	jb	.L655
.L662:
	vpand	32(%rax), %ymm0, %ymm1
	vpand	(%rax), %ymm0, %ymm3
	vmovd	%ecx, %xmm2
	addq	$1, %r11
	vpand	96(%rax), %ymm0, %ymm4
	vpbroadcastw	%xmm2, %ymm2
	addq	$1, %rax
	vpackuswb	%ymm1, %ymm3, %ymm3
	vpand	63(%rax), %ymm0, %ymm1
	vpand	223(%rax), %ymm0, %ymm5
	vpermq	$216, %ymm3, %ymm3
	vpand	479(%rax), %ymm0, %ymm6
	vpackuswb	%ymm4, %ymm1, %ymm1
	vpand	%ymm3, %ymm0, %ymm3
	vpand	159(%rax), %ymm0, %ymm4
	vpermq	$216, %ymm1, %ymm1
	vpand	%ymm1, %ymm0, %ymm1
	vpackuswb	%ymm1, %ymm3, %ymm3
	vpand	127(%rax), %ymm0, %ymm1
	vpermq	$216, %ymm3, %ymm3
	vpackuswb	%ymm4, %ymm1, %ymm1
	vpand	191(%rax), %ymm0, %ymm4
	vpand	%ymm3, %ymm0, %ymm3
	vpermq	$216, %ymm1, %ymm1
	vpackuswb	%ymm5, %ymm4, %ymm4
	vpand	%ymm1, %ymm0, %ymm1
	vpand	351(%rax), %ymm0, %ymm5
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm4
	vpackuswb	%ymm4, %ymm1, %ymm1
	vpand	287(%rax), %ymm0, %ymm4
	vpermq	$216, %ymm1, %ymm1
	vpand	%ymm1, %ymm0, %ymm1
	vpackuswb	%ymm1, %ymm3, %ymm3
	vpand	255(%rax), %ymm0, %ymm1
	vpermq	$216, %ymm3, %ymm3
	vpackuswb	%ymm4, %ymm1, %ymm1
	vpand	319(%rax), %ymm0, %ymm4
	vpand	%ymm3, %ymm0, %ymm3
	vpermq	$216, %ymm1, %ymm1
	vpackuswb	%ymm5, %ymm4, %ymm4
	vpand	%ymm1, %ymm0, %ymm1
	vpand	415(%rax), %ymm0, %ymm5
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm4
	vpackuswb	%ymm4, %ymm1, %ymm1
	vpand	383(%rax), %ymm0, %ymm4
	vpermq	$216, %ymm1, %ymm1
	vpackuswb	%ymm5, %ymm4, %ymm4
	vpand	447(%rax), %ymm0, %ymm5
	vpand	%ymm1, %ymm0, %ymm1
	vpermq	$216, %ymm4, %ymm4
	vpackuswb	%ymm6, %ymm5, %ymm5
	vpand	%ymm4, %ymm0, %ymm4
	vpand	735(%rax), %ymm0, %ymm6
	vpermq	$216, %ymm5, %ymm5
	vpand	%ymm5, %ymm0, %ymm5
	vpackuswb	%ymm5, %ymm4, %ymm4
	vpand	607(%rax), %ymm0, %ymm5
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm4
	vpackuswb	%ymm4, %ymm1, %ymm1
	vpand	543(%rax), %ymm0, %ymm4
	vpermq	$216, %ymm1, %ymm1
	vpand	%ymm1, %ymm0, %ymm1
	vpackuswb	%ymm1, %ymm3, %ymm1
	vpand	511(%rax), %ymm0, %ymm3
	vpermq	$216, %ymm1, %ymm1
	vpackuswb	%ymm4, %ymm3, %ymm3
	vpand	575(%rax), %ymm0, %ymm4
	vpand	%ymm1, %ymm0, %ymm1
	vpermq	$216, %ymm3, %ymm3
	vpackuswb	%ymm5, %ymm4, %ymm4
	vpand	%ymm3, %ymm0, %ymm3
	vpand	671(%rax), %ymm0, %ymm5
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm4
	vpackuswb	%ymm4, %ymm3, %ymm3
	vpand	639(%rax), %ymm0, %ymm4
	vpermq	$216, %ymm3, %ymm3
	vpackuswb	%ymm5, %ymm4, %ymm4
	vpand	703(%rax), %ymm0, %ymm5
	vpand	%ymm3, %ymm0, %ymm3
	vpermq	$216, %ymm4, %ymm4
	vpackuswb	%ymm6, %ymm5, %ymm5
	vpand	%ymm4, %ymm0, %ymm4
	vpand	863(%rax), %ymm0, %ymm6
	vpermq	$216, %ymm5, %ymm5
	vpand	%ymm5, %ymm0, %ymm5
	vpackuswb	%ymm5, %ymm4, %ymm4
	vpand	767(%rax), %ymm0, %ymm5
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm4
	vpackuswb	%ymm4, %ymm3, %ymm3
	vpand	799(%rax), %ymm0, %ymm4
	vpermq	$216, %ymm3, %ymm3
	vpackuswb	%ymm4, %ymm5, %ymm5
	vpand	831(%rax), %ymm0, %ymm4
	vpand	%ymm3, %ymm0, %ymm3
	vpermq	$216, %ymm5, %ymm5
	vpackuswb	%ymm6, %ymm4, %ymm4
	vpand	%ymm5, %ymm0, %ymm5
	vpand	927(%rax), %ymm0, %ymm6
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm4
	vpackuswb	%ymm4, %ymm5, %ymm5
	vpand	895(%rax), %ymm0, %ymm4
	vpermq	$216, %ymm5, %ymm5
	vpackuswb	%ymm6, %ymm4, %ymm4
	vpxor	%xmm6, %xmm6, %xmm6
	vpand	%ymm5, %ymm0, %ymm5
	vpinsrb	$0, 991(%rax), %xmm6, %xmm6
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm4
	vmovdqa	%xmm6, %xmm7
	vpand	959(%rax), %ymm0, %ymm6
	vpand	%ymm7, %ymm0, %ymm7
	vpackuswb	%ymm7, %ymm6, %ymm6
	vpermq	$216, %ymm6, %ymm6
	vpand	%ymm6, %ymm0, %ymm6
	vpackuswb	%ymm6, %ymm4, %ymm4
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm4
	vpackuswb	%ymm4, %ymm5, %ymm4
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm4
	vpackuswb	%ymm4, %ymm3, %ymm3
	vpermq	$216, %ymm3, %ymm3
	vpand	%ymm3, %ymm0, %ymm3
	vpackuswb	%ymm3, %ymm1, %ymm1
	vpermq	$216, %ymm1, %ymm1
	vpmovsxbw	%xmm1, %ymm3
	vextracti128	$0x1, %ymm1, %xmm1
	vpmovsxbw	%xmm1, %ymm1
	vpmullw	%ymm2, %ymm3, %ymm3
	vpmullw	%ymm2, %ymm1, %ymm1
	vextracti128	$0x1, %ymm3, %xmm5
	vpmovsxwd	%xmm3, %ymm2
	vpmovsxwd	%xmm1, %ymm4
	vextracti128	$0x1, %ymm1, %xmm1
	vpmovsxwd	%xmm5, %ymm5
	vpmovsxwd	%xmm1, %ymm1
	vpaddd	288(%rdx), %ymm5, %ymm5
	vpaddd	320(%rdx), %ymm4, %ymm4
	vpaddd	352(%rdx), %ymm1, %ymm1
	vpaddd	256(%rdx), %ymm2, %ymm2
	vmovdqu	%ymm5, 288(%rdx)
	vmovdqu	%ymm2, 256(%rdx)
	vmovdqu	%ymm4, 320(%rdx)
	vmovdqu	%ymm1, 352(%rdx)
	cmpq	$30, %r11
	jne	.L653
.L678:
	vmovdqu	256(%rdx), %ymm0
	vpxor	%xmm5, %xmm5, %xmm5
	vpcmpeqd	%ymm4, %ymm4, %ymm4
	vpxor	%xmm3, %xmm3, %xmm3
	vmovdqu	288(%rdx), %ymm1
	vpsrld	$25, %ymm4, %ymm4
	vmovdqu	352(%rdx), %ymm2
	vpsrad	$6, %ymm0, %ymm0
	vpsrad	$6, %ymm1, %ymm1
	vpsrad	$6, %ymm2, %ymm2
	vpmaxsd	%ymm5, %ymm0, %ymm0
	vpmaxsd	%ymm5, %ymm1, %ymm1
	vpminsd	%ymm4, %ymm0, %ymm0
	vpminsd	%ymm4, %ymm1, %ymm1
	vpblendw	$85, %ymm0, %ymm3, %ymm0
	vpmaxsd	%ymm5, %ymm2, %ymm2
	vpblendw	$85, %ymm1, %ymm3, %ymm1
	vpminsd	%ymm4, %ymm2, %ymm2
	vpackusdw	%ymm1, %ymm0, %ymm0
	vmovdqu	320(%rdx), %ymm1
	vpermq	$216, %ymm0, %ymm0
	vpsrad	$6, %ymm1, %ymm1
	vpmaxsd	%ymm5, %ymm1, %ymm1
	vpminsd	%ymm4, %ymm1, %ymm1
	vpblendw	$85, %ymm1, %ymm3, %ymm1
	vpblendw	$85, %ymm2, %ymm3, %ymm3
	vpcmpeqd	%ymm2, %ymm2, %ymm2
	vpackusdw	%ymm3, %ymm1, %ymm1
	vpsrlw	$8, %ymm2, %ymm2
	vpermq	$216, %ymm1, %ymm1
	vpand	%ymm0, %ymm2, %ymm0
	vpand	%ymm1, %ymm2, %ymm2
	vpackuswb	%ymm2, %ymm0, %ymm0
	vpermq	$216, %ymm0, %ymm0
	vmovdqu	%ymm0, 384(%rdx)
	movl	50496(%r12), %eax
	movl	%eax, 448(%rdx)
	xorl	%eax, %eax
	jmp	.L661
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L660:
	addq	$1, %rax
	cmpq	$32, %rax
	je	.L679
.L661:
	movzbl	384(%rdx,%rax), %ecx
	testb	%cl, %cl
	je	.L660
	movsbl	50560(%r12,%rax), %r8d
	addq	$1, %rax
	imull	%r8d, %ecx
	addl	%ecx, 448(%rdx)
	cmpq	$32, %rax
	jne	.L661
.L679:
	imull	$9600, 60(%rdx), %ecx
	movslq	%ecx, %rax
	imulq	$-2130574327, %rax, %rax
	shrq	$32, %rax
	addl	%ecx, %eax
	sarl	$31, %ecx
	sarl	$12, %eax
	subl	%ecx, %eax
	addl	448(%rdx), %eax
	leal	15(%rax), %edx
	cmovs	%edx, %eax
	sarl	$4, %eax
	testl	%ebp, %ebp
	movl	%eax, (%rbx)
	leal	31(%rbp), %eax
	cmovns	%ebp, %eax
	sarl	$5, %eax
	movl	%eax, 4(%rbx)
	movq	%rbx, %rax
	vzeroupper
	vmovups	3168(%rsp), %xmm6
	vmovups	3184(%rsp), %xmm7
	vmovups	3200(%rsp), %xmm8
	vmovups	3216(%rsp), %xmm9
	vmovups	3232(%rsp), %xmm10
	addq	$3248, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	ret
.L655:
	movzbl	%cl, %r10d
	movq	%rsi, %r8
	movq	%rax, %rcx
	leaq	1024(%rax), %rdi
	.p2align 5
	.p2align 4
	.p2align 3
.L658:
	movsbl	(%rcx), %r9d
	addq	$32, %rcx
	imull	%r10d, %r9d
	addl	%r9d, (%r8)
	addq	$4, %r8
	cmpq	%rcx, %rdi
	jne	.L658
	jmp	.L657
.L676:
	leaq	8(%rax), %rdi
	movq	%rax, %rcx
	movq	$0, (%rax)
	movq	$0, 568(%rax)
	andq	$-8, %rdi
	xorl	%eax, %eax
	subq	%rdi, %rcx
	addl	$576, %ecx
	shrl	$3, %ecx
	rep stosq
	movb	$1, (%r14)
	jmp	.L649
	.seh_endproc
	.section .rdata,"dr"
.LC10:
	.ascii "basic_string::append\0"
.LC11:
	.ascii "The network file \0"
.LC12:
	.ascii " was not loaded successfully.\0"
	.align 8
.LC16:
	.ascii "The default net can be downloaded from: https://tests.stockfishchess.org/api/nn/\0"
.LC18:
	.ascii "ERROR: \0"
.LC23:
	.ascii "NNUE evaluation using \0"
.LC24:
	.ascii " (\0"
.LC25:
	.ascii "MiB, (\0"
.LC26:
	.ascii ", \0"
.LC27:
	.ascii ", 1))\0"
	.section	.text$_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE6verifyENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERKSt8functionIFvSt17basic_string_viewIcSC_EEE,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE6verifyENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERKSt8functionIFvSt17basic_string_viewIcSC_EEE
	.def	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE6verifyENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERKSt8functionIFvSt17basic_string_viewIcSC_EEE;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE6verifyENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERKSt8functionIFvSt17basic_string_viewIcSC_EEE
_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE6verifyENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERKSt8functionIFvSt17basic_string_viewIcSC_EEE:
.LFB5406:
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
	subq	$904, %rsp
	.seh_stackalloc	904
	.seh_endprologue
	movq	8(%rdx), %rax
	movq	%rcx, %rbp
	movq	%rdx, %r12
	movq	%r8, %rbx
	testq	%rax, %rax
	je	.L1438
	movq	56(%rcx), %r8
	cmpq	%r8, %rax
	je	.L1078
.L682:
	cmpq	$0, 16(%rbx)
	je	.L686
	leaq	864(%rsp), %rsi
	leaq	288(%rsp), %rcx
	xorl	%r8d, %r8d
	movq	$75, 864(%rsp)
	leaq	304(%rsp), %rax
	movq	%rsi, %rdx
	movq	%rcx, 280(%rsp)
	leaq	880(%rsp), %rdi
	movq	%rax, 176(%rsp)
	movq	%rax, 288(%rsp)
.LEHB22:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE22:
	movq	864(%rsp), %rdx
	vmovdqu	.LC8(%rip), %ymm0
	movabsq	$3343197468189550945, %rcx
	movq	%rax, 288(%rsp)
	movq	%rdx, 304(%rsp)
	movabsq	$8530134789026509939, %rdx
	vmovdqu	%ymm0, (%rax)
	vmovdqu	.LC9(%rip), %ymm0
	movq	%rcx, 67(%rax)
	movq	%rsi, %rcx
	vmovdqu	%ymm0, 32(%rax)
	movq	%rdx, 59(%rax)
	movq	288(%rsp), %rdx
	movq	864(%rsp), %rax
	movq	%rax, 296(%rsp)
	movb	$0, (%rdx,%rax)
	movq	(%r12), %r13
	movq	%rdi, 864(%rsp)
	movq	8(%r12), %r12
	movq	$0, 872(%rsp)
	movb	$0, 880(%rsp)
	leaq	17(%r12), %rdx
	vzeroupper
.LEHB23:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
	movabsq	$-9223372036854775790, %rax
	addq	872(%rsp), %rax
	cmpq	$16, %rax
	jbe	.L1439
	movl	$17, %r8d
	leaq	.LC11(%rip), %rdx
	movq	%rsi, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
	movabsq	$9223372036854775806, %rax
	subq	872(%rsp), %rax
	cmpq	%r12, %rax
	jb	.L1440
	movq	%r12, %r8
	movq	%r13, %rdx
	movq	%rsi, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE23:
	movabsq	$-9223372036854775778, %rax
	addq	872(%rsp), %rax
	cmpq	$28, %rax
	jbe	.L1441
	movl	$29, %r8d
	leaq	.LC12(%rip), %rdx
	movq	%rsi, %rcx
.LEHB24:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE24:
	leaq	336(%rsp), %rdx
	movq	%rdx, 320(%rsp)
	movq	(%rax), %rcx
	movq	%rdx, 168(%rsp)
	leaq	16(%rax), %rdx
	cmpq	%rdx, %rcx
	je	.L1442
	movq	%rcx, 320(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 336(%rsp)
.L700:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movq	$0, 8(%rax)
	movq	%rcx, 328(%rsp)
	movb	$0, 16(%rax)
	movq	864(%rsp), %rcx
	cmpq	%rdi, %rcx
	je	.L701
	movq	880(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L701:
	leaq	368(%rsp), %rax
	leaq	352(%rsp), %rcx
	xorl	%r8d, %r8d
	movq	%rsi, %rdx
	movq	%rcx, 96(%rsp)
	movq	%rax, 160(%rsp)
	movq	%rax, 352(%rsp)
	movq	$111, 864(%rsp)
.LEHB25:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE25:
	movq	864(%rsp), %rdx
	vmovdqu	.LC13(%rip), %ymm0
	movq	%rax, 352(%rsp)
	movabsq	$3343197498333227890, %rcx
	leaq	400(%rsp), %r13
	movq	%rdx, 368(%rsp)
	movabsq	$8032016439426704744, %rdx
	vmovdqu	%ymm0, (%rax)
	vmovdqu	.LC14(%rip), %ymm0
	movq	%rcx, 103(%rax)
	vmovdqu	%ymm0, 32(%rax)
	vmovdqu	.LC15(%rip), %ymm0
	vmovdqu	%ymm0, 64(%rax)
	movq	%rdx, 95(%rax)
	movq	864(%rsp), %rax
	movq	352(%rsp), %rdx
	movq	%rax, 360(%rsp)
	movb	$0, (%rdx,%rax)
	leaq	384(%rsp), %rax
	movq	16(%rbp), %r12
	movq	%rax, 152(%rsp)
	movq	24(%rbp), %rbp
	movq	%rax, %rcx
	movq	%r13, 384(%rsp)
	movq	$0, 392(%rsp)
	leaq	80(%rbp), %rdx
	movb	$0, 400(%rsp)
	vzeroupper
.LEHB26:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
	movabsq	$-9223372036854775727, %rax
	addq	392(%rsp), %rax
	cmpq	$79, %rax
	jbe	.L1443
	movq	152(%rsp), %rcx
	movl	$80, %r8d
	leaq	.LC16(%rip), %rdx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
	movabsq	$9223372036854775806, %rax
	subq	392(%rsp), %rax
	cmpq	%rbp, %rax
	jb	.L1444
	movq	152(%rsp), %rcx
	movq	%rbp, %r8
	movq	%r12, %rdx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE26:
	leaq	432(%rsp), %rax
	leaq	416(%rsp), %rcx
	xorl	%r8d, %r8d
	movq	%rsi, %rdx
	movq	%rcx, 184(%rsp)
	movq	%rax, 104(%rsp)
	movq	%rax, 416(%rsp)
	movq	$34, 864(%rsp)
.LEHB27:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE27:
	movq	864(%rsp), %rdx
	vmovdqu	.LC17(%rip), %ymm0
	movl	$11895, %r9d
	movq	%rax, 416(%rsp)
	leaq	496(%rsp), %r14
	movq	%rdx, 432(%rsp)
	vmovdqu	%ymm0, (%rax)
	movw	%r9w, 32(%rax)
	movq	864(%rsp), %rax
	movq	416(%rsp), %rdx
	movq	%rax, 424(%rsp)
	movb	$0, (%rdx,%rax)
	leaq	480(%rsp), %rax
	movq	296(%rsp), %rbp
	movq	%rax, 56(%rsp)
	movq	%rax, %rcx
	movq	288(%rsp), %r12
	movq	%r14, 480(%rsp)
	leaq	7(%rbp), %rdx
	movq	$0, 488(%rsp)
	movb	$0, 496(%rsp)
	vzeroupper
.LEHB28:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
	movabsq	$-9223372036854775800, %rax
	addq	488(%rsp), %rax
	cmpq	$6, %rax
	jbe	.L1445
	movq	56(%rsp), %rcx
	movl	$7, %r8d
	leaq	.LC18(%rip), %rdx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
	movabsq	$9223372036854775806, %rax
	subq	488(%rsp), %rax
	cmpq	%rbp, %rax
	jb	.L1446
	movq	56(%rsp), %rcx
	movq	%rbp, %r8
	movq	%r12, %rdx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE28:
	movl	$10, 32(%rsp)
	movq	56(%rsp), %rcx
	movl	$1, %r9d
	xorl	%r8d, %r8d
	movq	488(%rsp), %rdx
.LEHB29:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE14_M_replace_auxEyyyc
.LEHE29:
	leaq	528(%rsp), %rdx
	movq	%rdx, 512(%rsp)
	movq	(%rax), %rcx
	movq	%rdx, 64(%rsp)
	leaq	16(%rax), %rdx
	cmpq	%rdx, %rcx
	je	.L1447
	movq	%rcx, 512(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 528(%rsp)
.L719:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movq	$0, 8(%rax)
	movq	%rcx, 520(%rsp)
	movb	$0, 16(%rax)
	movabsq	$-9223372036854775800, %rax
	addq	520(%rsp), %rax
	cmpq	$6, %rax
	leaq	512(%rsp), %rax
	movq	%rax, 192(%rsp)
	jbe	.L1448
	movl	$7, %r8d
	leaq	.LC18(%rip), %rdx
	movq	%rax, %rcx
.LEHB30:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE30:
	leaq	560(%rsp), %rdx
	movq	%rdx, 544(%rsp)
	movq	(%rax), %rcx
	movq	%rdx, 120(%rsp)
	leaq	16(%rax), %rdx
	cmpq	%rdx, %rcx
	je	.L1449
	movq	%rcx, 544(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 560(%rsp)
.L728:
	movq	8(%rax), %rcx
	movq	$0, 8(%rax)
	movq	%rdx, (%rax)
	movq	%rcx, 552(%rsp)
	movb	$0, 16(%rax)
	movq	328(%rsp), %r8
	movabsq	$9223372036854775806, %rax
	subq	552(%rsp), %rax
	movq	320(%rsp), %rdx
	cmpq	%r8, %rax
	leaq	544(%rsp), %rax
	movq	%rax, 224(%rsp)
	jb	.L1450
	movq	%rax, %rcx
.LEHB31:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE31:
	leaq	592(%rsp), %r15
	leaq	16(%rax), %rdx
	movq	%r15, 576(%rsp)
	movq	(%rax), %rcx
	cmpq	%rdx, %rcx
	je	.L1451
	movq	%rcx, 576(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 592(%rsp)
.L737:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movl	$1, %r9d
	xorl	%r8d, %r8d
	movq	$0, 8(%rax)
	movq	%rcx, 584(%rsp)
	movb	$0, 16(%rax)
	leaq	576(%rsp), %rax
	movq	584(%rsp), %rdx
	movl	$10, 32(%rsp)
	movq	%rax, %rcx
	movq	%rax, 232(%rsp)
.LEHB32:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE14_M_replace_auxEyyyc
.LEHE32:
	leaq	624(%rsp), %rdx
	movq	%rdx, 608(%rsp)
	movq	(%rax), %rcx
	movq	%rdx, 72(%rsp)
	leaq	16(%rax), %rdx
	cmpq	%rdx, %rcx
	je	.L1452
	movq	%rcx, 608(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 624(%rsp)
.L745:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movq	$0, 8(%rax)
	movq	%rcx, 616(%rsp)
	movb	$0, 16(%rax)
	movabsq	$-9223372036854775800, %rax
	addq	616(%rsp), %rax
	cmpq	$6, %rax
	leaq	608(%rsp), %rax
	movq	%rax, 200(%rsp)
	jbe	.L1453
	movl	$7, %r8d
	leaq	.LC18(%rip), %rdx
	movq	%rax, %rcx
.LEHB33:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE33:
	leaq	656(%rsp), %rdx
	movq	%rdx, 640(%rsp)
	movq	(%rax), %rcx
	movq	%rdx, 128(%rsp)
	leaq	16(%rax), %rdx
	cmpq	%rdx, %rcx
	je	.L1454
	movq	%rcx, 640(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 656(%rsp)
.L754:
	movq	8(%rax), %rcx
	movq	$0, 8(%rax)
	movq	%rdx, (%rax)
	movq	%rcx, 648(%rsp)
	movb	$0, 16(%rax)
	movq	360(%rsp), %r8
	movabsq	$9223372036854775806, %rax
	subq	648(%rsp), %rax
	movq	352(%rsp), %rdx
	cmpq	%r8, %rax
	leaq	640(%rsp), %rax
	movq	%rax, 240(%rsp)
	jb	.L1455
	movq	%rax, %rcx
.LEHB34:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE34:
	leaq	688(%rsp), %rbp
	leaq	16(%rax), %rdx
	movq	%rbp, 672(%rsp)
	movq	(%rax), %rcx
	cmpq	%rdx, %rcx
	je	.L1456
	movq	%rcx, 672(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 688(%rsp)
.L763:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movl	$1, %r9d
	xorl	%r8d, %r8d
	movq	$0, 8(%rax)
	movq	%rcx, 680(%rsp)
	movb	$0, 16(%rax)
	leaq	672(%rsp), %rax
	movq	680(%rsp), %rdx
	movl	$10, 32(%rsp)
	movq	%rax, %rcx
	movq	%rax, 248(%rsp)
.LEHB35:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE14_M_replace_auxEyyyc
.LEHE35:
	leaq	720(%rsp), %rdx
	movq	%rdx, 704(%rsp)
	movq	(%rax), %rcx
	movq	%rdx, 80(%rsp)
	leaq	16(%rax), %rdx
	cmpq	%rdx, %rcx
	je	.L1457
	movq	%rcx, 704(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 720(%rsp)
.L771:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movq	$0, 8(%rax)
	movq	%rcx, 712(%rsp)
	movb	$0, 16(%rax)
	movabsq	$-9223372036854775800, %rax
	addq	712(%rsp), %rax
	cmpq	$6, %rax
	leaq	704(%rsp), %rax
	movq	%rax, 208(%rsp)
	jbe	.L1458
	movl	$7, %r8d
	leaq	.LC18(%rip), %rdx
	movq	%rax, %rcx
.LEHB36:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE36:
	leaq	752(%rsp), %rdx
	movq	%rdx, 736(%rsp)
	movq	(%rax), %rcx
	movq	%rdx, 136(%rsp)
	leaq	16(%rax), %rdx
	cmpq	%rdx, %rcx
	je	.L1459
	movq	%rcx, 736(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 752(%rsp)
.L780:
	movq	8(%rax), %rcx
	movq	$0, 8(%rax)
	movq	%rdx, (%rax)
	movq	%rcx, 744(%rsp)
	movb	$0, 16(%rax)
	movq	392(%rsp), %r8
	movabsq	$9223372036854775806, %rax
	subq	744(%rsp), %rax
	movq	384(%rsp), %rdx
	cmpq	%r8, %rax
	leaq	736(%rsp), %rax
	movq	%rax, 256(%rsp)
	jb	.L1460
	movq	%rax, %rcx
.LEHB37:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE37:
	leaq	784(%rsp), %r12
	leaq	16(%rax), %rdx
	movq	%r12, 768(%rsp)
	movq	(%rax), %rcx
	cmpq	%rdx, %rcx
	je	.L1461
	movq	%rcx, 768(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 784(%rsp)
.L789:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movl	$1, %r9d
	xorl	%r8d, %r8d
	movq	$0, 8(%rax)
	movq	%rcx, 776(%rsp)
	movb	$0, 16(%rax)
	leaq	768(%rsp), %rax
	movq	776(%rsp), %rdx
	movl	$10, 32(%rsp)
	movq	%rax, %rcx
	movq	%rax, 264(%rsp)
.LEHB38:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE14_M_replace_auxEyyyc
.LEHE38:
	leaq	816(%rsp), %rdx
	movq	%rdx, 800(%rsp)
	movq	(%rax), %rcx
	movq	%rdx, 88(%rsp)
	leaq	16(%rax), %rdx
	cmpq	%rdx, %rcx
	je	.L1462
	movq	%rcx, 800(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 816(%rsp)
.L797:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movq	$0, 8(%rax)
	movq	%rcx, 808(%rsp)
	movb	$0, 16(%rax)
	movabsq	$-9223372036854775800, %rax
	addq	808(%rsp), %rax
	cmpq	$6, %rax
	leaq	800(%rsp), %rax
	movq	%rax, 216(%rsp)
	jbe	.L1463
	movl	$7, %r8d
	leaq	.LC18(%rip), %rdx
	movq	%rax, %rcx
.LEHB39:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE39:
	leaq	848(%rsp), %rdx
	movq	%rdx, 832(%rsp)
	movq	(%rax), %rcx
	movq	%rdx, 144(%rsp)
	leaq	16(%rax), %rdx
	cmpq	%rdx, %rcx
	je	.L1464
	movq	%rcx, 832(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 848(%rsp)
.L806:
	movq	8(%rax), %rcx
	movq	$0, 8(%rax)
	movq	%rdx, (%rax)
	movq	%rcx, 840(%rsp)
	movb	$0, 16(%rax)
	movq	424(%rsp), %r8
	movabsq	$9223372036854775806, %rax
	subq	840(%rsp), %rax
	movq	416(%rsp), %rdx
	cmpq	%r8, %rax
	leaq	832(%rsp), %rax
	movq	%rax, 272(%rsp)
	jb	.L1465
	movq	%rax, %rcx
.LEHB40:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE40:
	movq	%rdi, 864(%rsp)
	movq	(%rax), %rcx
	leaq	16(%rax), %rdx
	cmpq	%rdx, %rcx
	je	.L1466
	movq	%rcx, 864(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 880(%rsp)
.L815:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movl	$1, %r9d
	xorl	%r8d, %r8d
	movq	$0, 8(%rax)
	movq	%rcx, 872(%rsp)
	movq	%rsi, %rcx
	movb	$0, 16(%rax)
	movq	872(%rsp), %rdx
	movl	$10, 32(%rsp)
.LEHB41:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE14_M_replace_auxEyyyc
.LEHE41:
	leaq	464(%rsp), %rdx
	movq	%rdx, 448(%rsp)
	movq	(%rax), %rcx
	movq	%rdx, 112(%rsp)
	leaq	16(%rax), %rdx
	cmpq	%rdx, %rcx
	je	.L1467
	movq	%rcx, 448(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 464(%rsp)
.L823:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movq	$0, 8(%rax)
	movq	%rcx, 456(%rsp)
	movb	$0, 16(%rax)
	movq	864(%rsp), %rcx
	cmpq	%rdi, %rcx
	je	.L824
	movq	880(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L824:
	movq	832(%rsp), %rcx
	cmpq	144(%rsp), %rcx
	je	.L825
	movq	848(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L825:
	movq	800(%rsp), %rcx
	cmpq	88(%rsp), %rcx
	je	.L826
	movq	816(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L826:
	movq	768(%rsp), %rcx
	cmpq	%r12, %rcx
	je	.L827
	movq	784(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L827:
	movq	736(%rsp), %rcx
	cmpq	136(%rsp), %rcx
	je	.L828
	movq	752(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L828:
	movq	704(%rsp), %rcx
	cmpq	80(%rsp), %rcx
	je	.L829
	movq	720(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L829:
	movq	672(%rsp), %rcx
	cmpq	%rbp, %rcx
	je	.L830
	movq	688(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L830:
	movq	640(%rsp), %rcx
	cmpq	128(%rsp), %rcx
	je	.L831
	movq	656(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L831:
	movq	608(%rsp), %rcx
	cmpq	72(%rsp), %rcx
	je	.L832
	movq	624(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L832:
	movq	576(%rsp), %rcx
	cmpq	%r15, %rcx
	je	.L833
	movq	592(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L833:
	movq	544(%rsp), %rcx
	cmpq	120(%rsp), %rcx
	je	.L834
	movq	560(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L834:
	movq	512(%rsp), %rcx
	cmpq	64(%rsp), %rcx
	je	.L835
	movq	528(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L835:
	movq	480(%rsp), %rcx
	cmpq	%r14, %rcx
	je	.L836
	movq	496(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L836:
	movq	456(%rsp), %rax
	movq	%rax, 864(%rsp)
	movq	448(%rsp), %rax
	movq	%rax, 872(%rsp)
	cmpq	$0, 16(%rbx)
	je	.L1468
	movq	%rsi, %rdx
	movq	%rbx, %rcx
.LEHB42:
	call	*24(%rbx)
.LEHE42:
	movq	448(%rsp), %rcx
	cmpq	112(%rsp), %rcx
	je	.L838
	movq	464(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L838:
	movq	416(%rsp), %rcx
	cmpq	104(%rsp), %rcx
	je	.L839
	movq	432(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L839:
	movq	384(%rsp), %rcx
	cmpq	%r13, %rcx
	je	.L840
	movq	400(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L840:
	movq	352(%rsp), %rcx
	cmpq	160(%rsp), %rcx
	je	.L841
	movq	368(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L841:
	movq	320(%rsp), %rcx
	cmpq	168(%rsp), %rcx
	je	.L842
	movq	336(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L842:
	movq	288(%rsp), %rcx
	cmpq	176(%rsp), %rcx
	je	.L686
	movq	304(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L686:
	movl	$1, %ecx
	call	exit
	.p2align 4,,10
	.p2align 3
.L1438:
	leaq	16(%rcx), %rdx
	movq	%r12, %rcx
.LEHB43:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
.LEHE43:
	movq	56(%rbp), %r8
	cmpq	8(%r12), %r8
	jne	.L682
	testq	%r8, %r8
	je	.L683
	.p2align 4
	.p2align 3
.L1078:
	movq	(%r12), %rdx
	movq	48(%rbp), %rcx
	call	memcmp
	testl	%eax, %eax
	jne	.L682
.L683:
	cmpq	$0, 16(%rbx)
	je	.L1436
	leaq	816(%rsp), %rax
	leaq	800(%rsp), %rcx
	movl	$2, %edx
	movq	$0, 808(%rsp)
	movq	%rcx, 216(%rsp)
	movq	%rax, 88(%rsp)
	movq	%rax, 800(%rsp)
	movb	$0, 816(%rsp)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
	movl	$12851, %ecx
	movl	$2, %edx
	movq	800(%rsp), %rax
	movw	%cx, (%rax)
	movq	800(%rsp), %rax
	leaq	704(%rsp), %rcx
	movq	$2, 808(%rsp)
	movb	$0, 2(%rax)
	leaq	720(%rsp), %rax
	movq	%rcx, 208(%rsp)
	movq	%rax, 80(%rsp)
	movq	%rax, 704(%rsp)
	movq	$0, 712(%rsp)
	movb	$0, 720(%rsp)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
	movl	$13617, %r8d
	movl	$4, %edx
	movq	704(%rsp), %rax
	leaq	608(%rsp), %rcx
	movw	%r8w, (%rax)
	movq	704(%rsp), %rax
	movq	$2, 712(%rsp)
	movb	$0, 2(%rax)
	leaq	624(%rsp), %rax
	movq	%rcx, 200(%rsp)
	movq	%rax, 72(%rsp)
	movq	%rax, 608(%rsp)
	movq	$0, 616(%rsp)
	movb	$0, 624(%rsp)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
	movq	608(%rsp), %rax
	movl	$5, %edx
	leaq	512(%rsp), %rcx
	movq	%rcx, 192(%rsp)
	movl	$842477619, (%rax)
	movq	608(%rsp), %rax
	movq	$4, 616(%rsp)
	movb	$0, 4(%rax)
	leaq	528(%rsp), %rax
	movq	%rax, 64(%rsp)
	movq	%rax, 512(%rsp)
	movq	$0, 520(%rsp)
	movb	$0, 528(%rsp)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
	movq	512(%rsp), %rax
	movl	$3, %edx
	leaq	416(%rsp), %rcx
	movq	%rcx, 184(%rsp)
	movl	$842347058, (%rax)
	movb	$56, 4(%rax)
	movq	512(%rsp), %rax
	movq	$5, 520(%rsp)
	movb	$0, 5(%rax)
	leaq	432(%rsp), %rax
	movq	%rax, 104(%rsp)
	movq	%rax, 416(%rsp)
	movq	$0, 424(%rsp)
	movb	$0, 432(%rsp)
.LEHB44:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
.LEHE44:
	movq	416(%rsp), %rax
	movl	$13105, %edx
	leaq	352(%rsp), %rcx
	movq	%rcx, 96(%rsp)
	movw	%dx, (%rax)
	movb	$51, 2(%rax)
	movq	416(%rsp), %rax
	movq	$3, 424(%rsp)
	movb	$0, 3(%rax)
	leaq	368(%rsp), %rax
	movq	8(%r12), %rsi
	movq	%rax, 160(%rsp)
	movq	(%r12), %rdi
	leaq	22(%rsi), %rdx
	movq	%rax, 352(%rsp)
	movq	$0, 360(%rsp)
	movb	$0, 368(%rsp)
.LEHB45:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
	movabsq	$-9223372036854775785, %rax
	addq	360(%rsp), %rax
	cmpq	$21, %rax
	jbe	.L1469
	movq	96(%rsp), %rcx
	movl	$22, %r8d
	leaq	.LC23(%rip), %rdx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
	movabsq	$9223372036854775806, %rax
	subq	360(%rsp), %rax
	cmpq	%rsi, %rax
	jb	.L1470
	movq	96(%rsp), %rcx
	movq	%rsi, %r8
	movq	%rdi, %rdx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE45:
	movabsq	$-9223372036854775805, %rax
	addq	360(%rsp), %rax
	cmpq	$1, %rax
	jbe	.L1471
	movq	96(%rsp), %rcx
	movl	$2, %r8d
	leaq	.LC24(%rip), %rdx
.LEHB46:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE46:
	leaq	400(%rsp), %r13
	leaq	16(%rax), %rdx
	movq	%r13, 384(%rsp)
	movq	(%rax), %rcx
	cmpq	%rdx, %rcx
	je	.L1472
	movq	%rcx, 384(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 400(%rsp)
.L860:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movq	$0, 8(%rax)
	movq	%rcx, 392(%rsp)
	movb	$0, 16(%rax)
	movq	392(%rsp), %rax
	movq	424(%rsp), %r8
	movq	384(%rsp), %r9
	leaq	(%rax,%r8), %rdx
	cmpq	%r13, %r9
	je	.L1473
	movq	416(%rsp), %rcx
	cmpq	%rdx, 400(%rsp)
	jnb	.L865
	cmpq	104(%rsp), %rcx
	je	.L865
.L867:
	cmpq	%rdx, 432(%rsp)
	jnb	.L868
.L865:
	movabsq	$9223372036854775806, %rdx
	subq	%rax, %rdx
	cmpq	%r8, %rdx
	jb	.L1474
.L866:
	leaq	384(%rsp), %rax
	movq	%rcx, %rdx
	movq	%rax, %rcx
	movq	%rax, 152(%rsp)
.LEHB47:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE47:
	leaq	464(%rsp), %rdi
	leaq	16(%rax), %rdx
	movq	%rdi, 448(%rsp)
	movq	(%rax), %rcx
	movq	%rdi, 112(%rsp)
	cmpq	%rdx, %rcx
	je	.L1475
.L878:
	movq	%rcx, 448(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 464(%rsp)
.L885:
	movq	8(%rax), %rcx
	leaq	448(%rsp), %rsi
	movq	%rcx, 456(%rsp)
	movq	$0, 8(%rax)
	movb	$0, 16(%rax)
	movq	%rdx, (%rax)
	movabsq	$-9223372036854775801, %rax
	addq	456(%rsp), %rax
	cmpq	$5, %rax
	jbe	.L1476
	movl	$6, %r8d
	leaq	.LC25(%rip), %rdx
	movq	%rsi, %rcx
.LEHB48:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE48:
	leaq	496(%rsp), %r14
	leaq	16(%rax), %rdx
	movq	%r14, 480(%rsp)
	movq	(%rax), %rcx
	cmpq	%rdx, %rcx
	je	.L1477
	movq	%rcx, 480(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 496(%rsp)
.L894:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movq	$0, 8(%rax)
	movq	%rcx, 488(%rsp)
	movb	$0, 16(%rax)
	movq	488(%rsp), %rax
	movq	520(%rsp), %r8
	movq	480(%rsp), %r9
	leaq	(%rax,%r8), %rdx
	cmpq	%r14, %r9
	je	.L1478
	movq	512(%rsp), %rcx
	cmpq	%rdx, 496(%rsp)
	jnb	.L899
	cmpq	64(%rsp), %rcx
	je	.L899
.L901:
	cmpq	%rdx, 528(%rsp)
	jnb	.L902
.L899:
	movabsq	$9223372036854775806, %rdx
	subq	%rax, %rdx
	cmpq	%r8, %rdx
	jb	.L1479
.L900:
	leaq	480(%rsp), %rax
	movq	%rcx, %rdx
	movq	%rax, %rcx
	movq	%rax, 56(%rsp)
.LEHB49:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE49:
	leaq	560(%rsp), %rdi
	leaq	16(%rax), %rdx
	movq	%rdi, 544(%rsp)
	movq	(%rax), %rcx
	movq	%rdi, 120(%rsp)
	cmpq	%rdx, %rcx
	je	.L1480
.L912:
	movq	%rcx, 544(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 560(%rsp)
.L919:
	movq	8(%rax), %rcx
	movq	%rcx, 552(%rsp)
	movq	$0, 8(%rax)
	movb	$0, 16(%rax)
	movq	%rdx, (%rax)
	movabsq	$-9223372036854775805, %rax
	addq	552(%rsp), %rax
	cmpq	$1, %rax
	leaq	544(%rsp), %rax
	movq	%rax, 224(%rsp)
	jbe	.L1481
	movl	$2, %r8d
	leaq	.LC26(%rip), %rdx
	movq	%rax, %rcx
.LEHB50:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE50:
	leaq	592(%rsp), %r15
	leaq	16(%rax), %rdx
	movq	%r15, 576(%rsp)
	movq	(%rax), %rcx
	cmpq	%rdx, %rcx
	je	.L1482
	movq	%rcx, 576(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 592(%rsp)
.L928:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movq	$0, 8(%rax)
	movq	%rcx, 584(%rsp)
	movb	$0, 16(%rax)
	movq	584(%rsp), %rax
	movq	616(%rsp), %r8
	movq	576(%rsp), %r9
	leaq	(%rax,%r8), %rdx
	cmpq	%r15, %r9
	je	.L1483
	movq	608(%rsp), %rcx
	cmpq	%rdx, 592(%rsp)
	jnb	.L933
	cmpq	72(%rsp), %rcx
	je	.L933
.L935:
	cmpq	%rdx, 624(%rsp)
	jnb	.L936
.L933:
	movabsq	$9223372036854775806, %rdx
	subq	%rax, %rdx
	cmpq	%r8, %rdx
	jb	.L1484
.L934:
	leaq	576(%rsp), %rax
	movq	%rcx, %rdx
	movq	%rax, %rcx
	movq	%rax, 232(%rsp)
.LEHB51:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE51:
	leaq	656(%rsp), %rdi
	leaq	16(%rax), %rdx
	movq	%rdi, 640(%rsp)
	movq	(%rax), %rcx
	movq	%rdi, 128(%rsp)
	cmpq	%rdx, %rcx
	je	.L1485
.L946:
	movq	%rcx, 640(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 656(%rsp)
.L953:
	movq	8(%rax), %rcx
	movq	%rcx, 648(%rsp)
	movq	$0, 8(%rax)
	movb	$0, 16(%rax)
	movq	%rdx, (%rax)
	movabsq	$-9223372036854775805, %rax
	addq	648(%rsp), %rax
	cmpq	$1, %rax
	leaq	640(%rsp), %rax
	movq	%rax, 240(%rsp)
	jbe	.L1486
	movl	$2, %r8d
	leaq	.LC26(%rip), %rdx
	movq	%rax, %rcx
.LEHB52:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE52:
	leaq	688(%rsp), %rbp
	leaq	16(%rax), %rdx
	movq	%rbp, 672(%rsp)
	movq	(%rax), %rcx
	cmpq	%rdx, %rcx
	je	.L1487
	movq	%rcx, 672(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 688(%rsp)
.L962:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movq	$0, 8(%rax)
	movq	%rcx, 680(%rsp)
	movb	$0, 16(%rax)
	movq	680(%rsp), %rax
	movq	712(%rsp), %r8
	movq	672(%rsp), %r9
	leaq	(%rax,%r8), %rdx
	cmpq	%rbp, %r9
	je	.L1488
	movq	704(%rsp), %rcx
	cmpq	%rdx, 688(%rsp)
	jnb	.L967
	cmpq	80(%rsp), %rcx
	je	.L967
.L969:
	cmpq	%rdx, 720(%rsp)
	jnb	.L970
.L967:
	movabsq	$9223372036854775806, %rdx
	subq	%rax, %rdx
	cmpq	%r8, %rdx
	jb	.L1489
.L968:
	leaq	672(%rsp), %rax
	movq	%rcx, %rdx
	movq	%rax, %rcx
	movq	%rax, 248(%rsp)
.LEHB53:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE53:
	leaq	752(%rsp), %rdi
	leaq	16(%rax), %rdx
	movq	%rdi, 736(%rsp)
	movq	(%rax), %rcx
	movq	%rdi, 136(%rsp)
	cmpq	%rdx, %rcx
	je	.L1490
.L980:
	movq	%rcx, 736(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 752(%rsp)
.L987:
	movq	8(%rax), %rcx
	movq	%rcx, 744(%rsp)
	movq	$0, 8(%rax)
	movb	$0, 16(%rax)
	movq	%rdx, (%rax)
	movabsq	$-9223372036854775805, %rax
	addq	744(%rsp), %rax
	cmpq	$1, %rax
	leaq	736(%rsp), %rax
	movq	%rax, 256(%rsp)
	jbe	.L1491
	movl	$2, %r8d
	leaq	.LC26(%rip), %rdx
	movq	%rax, %rcx
.LEHB54:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE54:
	leaq	784(%rsp), %r12
	leaq	16(%rax), %rdx
	movq	%r12, 768(%rsp)
	movq	(%rax), %rcx
	cmpq	%rdx, %rcx
	je	.L1492
	movq	%rcx, 768(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 784(%rsp)
.L996:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movq	$0, 8(%rax)
	movq	%rcx, 776(%rsp)
	movb	$0, 16(%rax)
	movq	776(%rsp), %rax
	movq	808(%rsp), %r8
	movq	768(%rsp), %r9
	leaq	(%rax,%r8), %rdx
	cmpq	%r12, %r9
	je	.L1493
	movq	800(%rsp), %rcx
	cmpq	%rdx, 784(%rsp)
	jnb	.L1001
	cmpq	88(%rsp), %rcx
	je	.L1001
.L1003:
	cmpq	%rdx, 816(%rsp)
	jnb	.L1004
.L1001:
	movabsq	$9223372036854775806, %rdx
	subq	%rax, %rdx
	cmpq	%r8, %rdx
	jb	.L1494
.L1002:
	leaq	768(%rsp), %rax
	movq	%rcx, %rdx
	movq	%rax, %rcx
	movq	%rax, 264(%rsp)
.LEHB55:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE55:
	leaq	848(%rsp), %rdi
	leaq	16(%rax), %rdx
	movq	%rdi, 832(%rsp)
	movq	(%rax), %rcx
	movq	%rdi, 144(%rsp)
	cmpq	%rdx, %rcx
	je	.L1495
.L1014:
	movq	%rcx, 832(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 848(%rsp)
.L1021:
	movq	8(%rax), %rcx
	movq	%rcx, 840(%rsp)
	movq	$0, 8(%rax)
	movb	$0, 16(%rax)
	movq	%rdx, (%rax)
	movabsq	$-9223372036854775802, %rax
	addq	840(%rsp), %rax
	cmpq	$4, %rax
	leaq	832(%rsp), %rax
	movq	%rax, 272(%rsp)
	jbe	.L1496
	movl	$5, %r8d
	leaq	.LC27(%rip), %rdx
	movq	%rax, %rcx
.LEHB56:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE56:
	leaq	880(%rsp), %rdi
	leaq	16(%rax), %rdx
	movq	%rdi, 864(%rsp)
	movq	(%rax), %rcx
	cmpq	%rdx, %rcx
	je	.L1497
	movq	%rcx, 864(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 880(%rsp)
.L1030:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movq	$0, 8(%rax)
	movq	%rcx, 872(%rsp)
	movb	$0, 16(%rax)
	movq	872(%rsp), %rax
	movq	%rax, 320(%rsp)
	movq	864(%rsp), %rax
	movq	%rax, 328(%rsp)
	cmpq	$0, 16(%rbx)
	je	.L1498
	leaq	320(%rsp), %rdx
	movq	%rbx, %rcx
.LEHB57:
	call	*24(%rbx)
.LEHE57:
	movq	864(%rsp), %rcx
	cmpq	%rdi, %rcx
	je	.L1032
	movq	880(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L1032:
	movq	832(%rsp), %rcx
	cmpq	144(%rsp), %rcx
	je	.L1033
	movq	848(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L1033:
	movq	768(%rsp), %rcx
	cmpq	%r12, %rcx
	je	.L1034
	movq	784(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L1034:
	movq	736(%rsp), %rcx
	cmpq	136(%rsp), %rcx
	je	.L1035
	movq	752(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L1035:
	movq	672(%rsp), %rcx
	cmpq	%rbp, %rcx
	je	.L1036
	movq	688(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L1036:
	movq	640(%rsp), %rcx
	cmpq	128(%rsp), %rcx
	je	.L1037
	movq	656(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L1037:
	movq	576(%rsp), %rcx
	cmpq	%r15, %rcx
	je	.L1038
	movq	592(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L1038:
	movq	544(%rsp), %rcx
	cmpq	120(%rsp), %rcx
	je	.L1039
	movq	560(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L1039:
	movq	480(%rsp), %rcx
	cmpq	%r14, %rcx
	je	.L1040
	movq	496(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L1040:
	movq	448(%rsp), %rcx
	cmpq	112(%rsp), %rcx
	je	.L1041
	movq	464(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L1041:
	movq	384(%rsp), %rcx
	cmpq	%r13, %rcx
	je	.L1042
	movq	400(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L1042:
	movq	352(%rsp), %rcx
	cmpq	160(%rsp), %rcx
	je	.L1043
	movq	368(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L1043:
	movq	416(%rsp), %rcx
	cmpq	104(%rsp), %rcx
	je	.L1044
	movq	432(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L1044:
	movq	512(%rsp), %rcx
	cmpq	64(%rsp), %rcx
	je	.L1045
	movq	528(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L1045:
	movq	608(%rsp), %rcx
	cmpq	72(%rsp), %rcx
	je	.L1046
	movq	624(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L1046:
	movq	704(%rsp), %rcx
	cmpq	80(%rsp), %rcx
	je	.L1047
	movq	720(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L1047:
	movq	800(%rsp), %rcx
	cmpq	88(%rsp), %rcx
	je	.L1436
	movq	816(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
	nop
.L1436:
	addq	$904, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.p2align 4,,10
	.p2align 3
.L1442:
	movq	8(%rax), %rcx
	movq	168(%rsp), %r10
	movq	%rdx, %r8
	addq	$1, %rcx
	cmpl	$8, %ecx
	jnb	.L1499
.L694:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L697
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L697:
	testb	$2, %cl
	je	.L698
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L698:
	andl	$1, %ecx
	je	.L700
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L700
	.p2align 4,,10
	.p2align 3
.L1467:
	movq	8(%rax), %rcx
	movq	112(%rsp), %r10
	movq	%rdx, %r8
	addq	$1, %rcx
	cmpl	$8, %ecx
	jnb	.L1500
.L817:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L820
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L820:
	testb	$2, %cl
	je	.L821
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L821:
	andl	$1, %ecx
	je	.L823
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L823
	.p2align 4,,10
	.p2align 3
.L1466:
	movq	8(%rax), %rcx
	movq	%rdi, %r10
	movq	%rdx, %r8
	addq	$1, %rcx
	cmpl	$8, %ecx
	jnb	.L1501
.L809:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L812
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L812:
	testb	$2, %cl
	je	.L813
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L813:
	andl	$1, %ecx
	je	.L815
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L815
	.p2align 4,,10
	.p2align 3
.L1464:
	movq	8(%rax), %rcx
	movq	144(%rsp), %r10
	movq	%rdx, %r8
	addq	$1, %rcx
	cmpl	$8, %ecx
	jnb	.L1502
.L800:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L803
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L803:
	testb	$2, %cl
	je	.L804
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L804:
	andl	$1, %ecx
	je	.L806
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L806
	.p2align 4,,10
	.p2align 3
.L1462:
	movq	8(%rax), %rcx
	movq	88(%rsp), %r10
	movq	%rdx, %r8
	addq	$1, %rcx
	cmpl	$8, %ecx
	jnb	.L1503
.L791:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L794
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L794:
	testb	$2, %cl
	je	.L795
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L795:
	andl	$1, %ecx
	je	.L797
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L797
	.p2align 4,,10
	.p2align 3
.L1461:
	movq	8(%rax), %rcx
	movq	%r12, %r10
	movq	%rdx, %r8
	addq	$1, %rcx
	cmpl	$8, %ecx
	jnb	.L1504
.L783:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L786
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L786:
	testb	$2, %cl
	je	.L787
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L787:
	andl	$1, %ecx
	je	.L789
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L789
	.p2align 4,,10
	.p2align 3
.L1459:
	movq	8(%rax), %rcx
	movq	136(%rsp), %r10
	movq	%rdx, %r8
	addq	$1, %rcx
	cmpl	$8, %ecx
	jnb	.L1505
.L774:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L777
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L777:
	testb	$2, %cl
	je	.L778
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L778:
	andl	$1, %ecx
	je	.L780
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L780
	.p2align 4,,10
	.p2align 3
.L1457:
	movq	8(%rax), %rcx
	movq	80(%rsp), %r10
	movq	%rdx, %r8
	addq	$1, %rcx
	cmpl	$8, %ecx
	jnb	.L1506
.L765:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L768
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L768:
	testb	$2, %cl
	je	.L769
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L769:
	andl	$1, %ecx
	je	.L771
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L771
	.p2align 4,,10
	.p2align 3
.L1456:
	movq	8(%rax), %rcx
	movq	%rbp, %r10
	movq	%rdx, %r8
	addq	$1, %rcx
	cmpl	$8, %ecx
	jnb	.L1507
.L757:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L760
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L760:
	testb	$2, %cl
	je	.L761
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L761:
	andl	$1, %ecx
	je	.L763
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L763
	.p2align 4,,10
	.p2align 3
.L1454:
	movq	8(%rax), %rcx
	movq	128(%rsp), %r10
	movq	%rdx, %r8
	addq	$1, %rcx
	cmpl	$8, %ecx
	jnb	.L1508
.L748:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L751
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L751:
	testb	$2, %cl
	je	.L752
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L752:
	andl	$1, %ecx
	je	.L754
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L754
	.p2align 4,,10
	.p2align 3
.L1452:
	movq	8(%rax), %rcx
	movq	72(%rsp), %r10
	movq	%rdx, %r8
	addq	$1, %rcx
	cmpl	$8, %ecx
	jnb	.L1509
.L739:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L742
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L742:
	testb	$2, %cl
	je	.L743
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L743:
	andl	$1, %ecx
	je	.L745
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L745
	.p2align 4,,10
	.p2align 3
.L1451:
	movq	8(%rax), %rcx
	movq	%r15, %r10
	movq	%rdx, %r8
	addq	$1, %rcx
	cmpl	$8, %ecx
	jnb	.L1510
.L731:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L734
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L734:
	testb	$2, %cl
	je	.L735
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L735:
	andl	$1, %ecx
	je	.L737
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L737
	.p2align 4,,10
	.p2align 3
.L1449:
	movq	8(%rax), %rcx
	movq	120(%rsp), %r10
	movq	%rdx, %r8
	addq	$1, %rcx
	cmpl	$8, %ecx
	jnb	.L1511
.L722:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L725
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L725:
	testb	$2, %cl
	je	.L726
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L726:
	andl	$1, %ecx
	je	.L728
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L728
	.p2align 4,,10
	.p2align 3
.L1447:
	movq	8(%rax), %rcx
	movq	64(%rsp), %r10
	movq	%rdx, %r8
	addq	$1, %rcx
	cmpl	$8, %ecx
	jnb	.L1512
.L713:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L716
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L716:
	testb	$2, %cl
	je	.L717
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L717:
	andl	$1, %ecx
	je	.L719
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L719
	.p2align 4,,10
	.p2align 3
.L868:
	movq	%rax, 32(%rsp)
	movq	184(%rsp), %rcx
	xorl	%r8d, %r8d
	xorl	%edx, %edx
	leaq	384(%rsp), %rax
	movq	%rax, 152(%rsp)
.LEHB58:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy
.LEHE58:
	leaq	464(%rsp), %rsi
	leaq	16(%rax), %rdx
	movq	%rsi, 448(%rsp)
	movq	(%rax), %rcx
	movq	%rsi, 112(%rsp)
	cmpq	%rdx, %rcx
	jne	.L878
	movq	%rsi, %r10
	movq	8(%rax), %rsi
	movq	%rdx, %r8
	leaq	1(%rsi), %rcx
	cmpl	$8, %ecx
	jnb	.L1513
.L879:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L882
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L882:
	testb	$2, %cl
	je	.L883
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L883:
	andl	$1, %ecx
	je	.L885
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L885
	.p2align 4,,10
	.p2align 3
.L902:
	movq	%rax, 32(%rsp)
	movq	192(%rsp), %rcx
	xorl	%r8d, %r8d
	xorl	%edx, %edx
	leaq	480(%rsp), %rax
	movq	%rax, 56(%rsp)
.LEHB59:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy
.LEHE59:
	leaq	560(%rsp), %rdi
	leaq	16(%rax), %rdx
	movq	%rdi, 544(%rsp)
	movq	(%rax), %rcx
	movq	%rdi, 120(%rsp)
	cmpq	%rdx, %rcx
	jne	.L912
	movq	%rdi, %r10
	movq	8(%rax), %rdi
	movq	%rdx, %r8
	leaq	1(%rdi), %rcx
	cmpl	$8, %ecx
	jnb	.L1514
.L913:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L916
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L916:
	testb	$2, %cl
	je	.L917
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L917:
	andl	$1, %ecx
	je	.L919
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L919
	.p2align 4,,10
	.p2align 3
.L936:
	movq	%rax, 32(%rsp)
	movq	200(%rsp), %rcx
	xorl	%r8d, %r8d
	xorl	%edx, %edx
	leaq	576(%rsp), %rax
	movq	%rax, 232(%rsp)
.LEHB60:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy
.LEHE60:
	leaq	656(%rsp), %rdi
	leaq	16(%rax), %rdx
	movq	%rdi, 640(%rsp)
	movq	(%rax), %rcx
	movq	%rdi, 128(%rsp)
	cmpq	%rdx, %rcx
	jne	.L946
	movq	%rdi, %r10
	movq	8(%rax), %rdi
	movq	%rdx, %r8
	leaq	1(%rdi), %rcx
	cmpl	$8, %ecx
	jnb	.L1515
.L947:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L950
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L950:
	testb	$2, %cl
	je	.L951
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L951:
	andl	$1, %ecx
	je	.L953
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L953
	.p2align 4,,10
	.p2align 3
.L970:
	movq	%rax, 32(%rsp)
	movq	208(%rsp), %rcx
	xorl	%r8d, %r8d
	xorl	%edx, %edx
	leaq	672(%rsp), %rax
	movq	%rax, 248(%rsp)
.LEHB61:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy
.LEHE61:
	leaq	752(%rsp), %rdi
	leaq	16(%rax), %rdx
	movq	%rdi, 736(%rsp)
	movq	(%rax), %rcx
	movq	%rdi, 136(%rsp)
	cmpq	%rdx, %rcx
	jne	.L980
	movq	%rdi, %r10
	movq	8(%rax), %rdi
	movq	%rdx, %r8
	leaq	1(%rdi), %rcx
	cmpl	$8, %ecx
	jnb	.L1516
.L981:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L984
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L984:
	testb	$2, %cl
	je	.L985
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L985:
	andl	$1, %ecx
	je	.L987
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L987
	.p2align 4,,10
	.p2align 3
.L1004:
	movq	%rax, 32(%rsp)
	movq	216(%rsp), %rcx
	xorl	%r8d, %r8d
	xorl	%edx, %edx
	leaq	768(%rsp), %rax
	movq	%rax, 264(%rsp)
.LEHB62:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy
.LEHE62:
	leaq	848(%rsp), %rdi
	leaq	16(%rax), %rdx
	movq	%rdi, 832(%rsp)
	movq	(%rax), %rcx
	movq	%rdi, 144(%rsp)
	cmpq	%rdx, %rcx
	jne	.L1014
	movq	%rdi, %r10
	movq	8(%rax), %rdi
	movq	%rdx, %r8
	leaq	1(%rdi), %rcx
	cmpl	$8, %ecx
	jnb	.L1517
.L1015:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L1018
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L1018:
	testb	$2, %cl
	je	.L1019
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L1019:
	andl	$1, %ecx
	je	.L1021
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L1021
.L1499:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L695:
	movl	%r8d, %r9d
	movq	168(%rsp), %r15
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%r15,%r9)
	cmpl	%r10d, %r8d
	jb	.L695
	leaq	(%r15,%r8), %r10
	addq	%rdx, %r8
	jmp	.L694
.L1501:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L810:
	movl	%r8d, %r9d
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%rdi,%r9)
	cmpl	%r10d, %r8d
	jb	.L810
	leaq	(%rdi,%r8), %r10
	addq	%rdx, %r8
	jmp	.L809
.L1505:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L775:
	movl	%r8d, %r9d
	movq	136(%rsp), %r12
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%r12,%r9)
	cmpl	%r10d, %r8d
	jb	.L775
	leaq	(%r12,%r8), %r10
	addq	%rdx, %r8
	jmp	.L774
.L1503:
	movq	%rax, 112(%rsp)
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L792:
	movl	%r8d, %r9d
	movq	88(%rsp), %rax
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%rax,%r9)
	cmpl	%r10d, %r8d
	jb	.L792
	movq	%rax, %r11
	movq	112(%rsp), %rax
	leaq	(%r11,%r8), %r10
	addq	%rdx, %r8
	jmp	.L791
.L1509:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L740:
	movl	%r8d, %r9d
	movq	72(%rsp), %rbp
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, 0(%rbp,%r9)
	cmpl	%r10d, %r8d
	jb	.L740
	leaq	0(%rbp,%r8), %r10
	addq	%rdx, %r8
	jmp	.L739
.L1500:
	movq	%rax, 56(%rsp)
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L818:
	movl	%r8d, %r9d
	movq	112(%rsp), %rax
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%rax,%r9)
	cmpl	%r10d, %r8d
	jb	.L818
	movq	%rax, %r11
	movq	56(%rsp), %rax
	leaq	(%r11,%r8), %r10
	addq	%rdx, %r8
	jmp	.L817
.L1507:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L758:
	movl	%r8d, %r9d
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, 0(%rbp,%r9)
	cmpl	%r10d, %r8d
	jb	.L758
	leaq	0(%rbp,%r8), %r10
	addq	%rdx, %r8
	jmp	.L757
.L1502:
	movq	%rax, 112(%rsp)
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L801:
	movl	%r8d, %r9d
	movq	144(%rsp), %rax
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%rax,%r9)
	cmpl	%r10d, %r8d
	jb	.L801
	movq	%rax, %r11
	movq	112(%rsp), %rax
	leaq	(%r11,%r8), %r10
	addq	%rdx, %r8
	jmp	.L800
.L1511:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L723:
	movl	%r8d, %r9d
	movq	120(%rsp), %r15
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%r15,%r9)
	cmpl	%r10d, %r8d
	jb	.L723
	leaq	(%r15,%r8), %r10
	addq	%rdx, %r8
	jmp	.L722
.L1504:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L784:
	movl	%r8d, %r9d
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%r12,%r9)
	cmpl	%r10d, %r8d
	jb	.L784
	leaq	(%r12,%r8), %r10
	addq	%rdx, %r8
	jmp	.L783
.L1508:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L749:
	movl	%r8d, %r9d
	movq	128(%rsp), %rbp
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, 0(%rbp,%r9)
	cmpl	%r10d, %r8d
	jb	.L749
	leaq	0(%rbp,%r8), %r10
	addq	%rdx, %r8
	jmp	.L748
.L1506:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L766:
	movl	%r8d, %r9d
	movq	80(%rsp), %r12
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%r12,%r9)
	cmpl	%r10d, %r8d
	jb	.L766
	leaq	(%r12,%r8), %r10
	addq	%rdx, %r8
	jmp	.L765
.L1510:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L732:
	movl	%r8d, %r9d
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%r15,%r9)
	cmpl	%r10d, %r8d
	jb	.L732
	leaq	(%r15,%r8), %r10
	addq	%rdx, %r8
	jmp	.L731
.L1512:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L714:
	movl	%r8d, %r9d
	movq	64(%rsp), %r15
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%r15,%r9)
	cmpl	%r10d, %r8d
	jb	.L714
	leaq	(%r15,%r8), %r10
	addq	%rdx, %r8
	jmp	.L713
	.p2align 4,,10
	.p2align 3
.L1497:
	movq	8(%rax), %rcx
	movq	%rdi, %r10
	movq	%rdx, %r8
	addq	$1, %rcx
	cmpl	$8, %ecx
	jnb	.L1518
.L1024:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L1027
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L1027:
	testb	$2, %cl
	je	.L1028
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L1028:
	andl	$1, %ecx
	je	.L1030
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L1030
	.p2align 4,,10
	.p2align 3
.L1493:
	cmpq	$15, %rdx
	jbe	.L1519
	movq	800(%rsp), %rcx
	cmpq	88(%rsp), %rcx
	jne	.L1003
	jmp	.L1002
	.p2align 4,,10
	.p2align 3
.L1492:
	movq	8(%rax), %rdi
	movq	%r12, %r10
	movq	%rdx, %r8
	leaq	1(%rdi), %rcx
	cmpl	$8, %ecx
	jnb	.L1520
.L990:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L993
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L993:
	testb	$2, %cl
	je	.L994
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L994:
	andl	$1, %ecx
	je	.L996
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L996
	.p2align 4,,10
	.p2align 3
.L1488:
	cmpq	$15, %rdx
	jbe	.L1521
	movq	704(%rsp), %rcx
	cmpq	80(%rsp), %rcx
	jne	.L969
	jmp	.L968
	.p2align 4,,10
	.p2align 3
.L1487:
	movq	8(%rax), %rdi
	movq	%rbp, %r10
	movq	%rdx, %r8
	leaq	1(%rdi), %rcx
	cmpl	$8, %ecx
	jnb	.L1522
.L956:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L959
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L959:
	testb	$2, %cl
	je	.L960
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L960:
	andl	$1, %ecx
	je	.L962
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L962
	.p2align 4,,10
	.p2align 3
.L1472:
	movq	8(%rax), %rsi
	movq	%r13, %r10
	movq	%rdx, %r8
	leaq	1(%rsi), %rcx
	cmpl	$8, %ecx
	jnb	.L1523
.L854:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L857
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L857:
	testb	$2, %cl
	je	.L858
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L858:
	andl	$1, %ecx
	je	.L860
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L860
	.p2align 4,,10
	.p2align 3
.L1473:
	cmpq	$15, %rdx
	jbe	.L1524
	movq	416(%rsp), %rcx
	cmpq	104(%rsp), %rcx
	jne	.L867
	jmp	.L866
	.p2align 4,,10
	.p2align 3
.L1483:
	cmpq	$15, %rdx
	jbe	.L1525
	movq	608(%rsp), %rcx
	cmpq	72(%rsp), %rcx
	jne	.L935
	jmp	.L934
	.p2align 4,,10
	.p2align 3
.L1477:
	movq	8(%rax), %rdi
	movq	%r14, %r10
	movq	%rdx, %r8
	leaq	1(%rdi), %rcx
	cmpl	$8, %ecx
	jnb	.L1526
.L888:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L891
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L891:
	testb	$2, %cl
	je	.L892
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L892:
	andl	$1, %ecx
	je	.L894
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L894
	.p2align 4,,10
	.p2align 3
.L1478:
	cmpq	$15, %rdx
	jbe	.L1527
	movq	512(%rsp), %rcx
	cmpq	64(%rsp), %rcx
	jne	.L901
	jmp	.L900
	.p2align 4,,10
	.p2align 3
.L1482:
	movq	8(%rax), %rdi
	movq	%r15, %r10
	movq	%rdx, %r8
	leaq	1(%rdi), %rcx
	cmpl	$8, %ecx
	jnb	.L1528
.L922:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L925
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L925:
	testb	$2, %cl
	je	.L926
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L926:
	andl	$1, %ecx
	je	.L928
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L928
	.p2align 4,,10
	.p2align 3
.L1495:
	movq	%rdi, %r10
	movq	8(%rax), %rdi
	movq	%rdx, %rcx
	leaq	1(%rdi), %r8
	cmpl	$8, %r8d
	jnb	.L1529
.L1006:
	xorl	%r9d, %r9d
	testb	$4, %r8b
	je	.L1009
	movl	(%rcx), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L1009:
	testb	$2, %r8b
	je	.L1010
	movzwl	(%rcx,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L1010:
	andl	$1, %r8d
	je	.L1021
	movzbl	(%rcx,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L1021
	.p2align 4,,10
	.p2align 3
.L1490:
	movq	%rdi, %r10
	movq	8(%rax), %rdi
	movq	%rdx, %rcx
	leaq	1(%rdi), %r8
	cmpl	$8, %r8d
	jnb	.L1530
.L972:
	xorl	%r9d, %r9d
	testb	$4, %r8b
	je	.L975
	movl	(%rcx), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L975:
	testb	$2, %r8b
	je	.L976
	movzwl	(%rcx,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L976:
	andl	$1, %r8d
	je	.L987
	movzbl	(%rcx,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L987
	.p2align 4,,10
	.p2align 3
.L1485:
	movq	%rdi, %r10
	movq	8(%rax), %rdi
	movq	%rdx, %rcx
	leaq	1(%rdi), %r8
	cmpl	$8, %r8d
	jnb	.L1531
.L938:
	xorl	%r9d, %r9d
	testb	$4, %r8b
	je	.L941
	movl	(%rcx), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L941:
	testb	$2, %r8b
	je	.L942
	movzwl	(%rcx,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L942:
	andl	$1, %r8d
	je	.L953
	movzbl	(%rcx,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L953
	.p2align 4,,10
	.p2align 3
.L1475:
	movq	8(%rax), %rsi
	movq	%rdi, %r10
	movq	%rdx, %rcx
	leaq	1(%rsi), %r8
	cmpl	$8, %r8d
	jnb	.L1532
.L870:
	xorl	%r9d, %r9d
	testb	$4, %r8b
	je	.L873
	movl	(%rcx), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L873:
	testb	$2, %r8b
	je	.L874
	movzwl	(%rcx,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L874:
	andl	$1, %r8d
	je	.L885
	movzbl	(%rcx,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L885
	.p2align 4,,10
	.p2align 3
.L1480:
	movq	%rdi, %r10
	movq	8(%rax), %rdi
	movq	%rdx, %rcx
	leaq	1(%rdi), %r8
	cmpl	$8, %r8d
	jnb	.L1533
.L904:
	xorl	%r9d, %r9d
	testb	$4, %r8b
	je	.L907
	movl	(%rcx), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L907:
	testb	$2, %r8b
	je	.L908
	movzwl	(%rcx,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L908:
	andl	$1, %r8d
	je	.L919
	movzbl	(%rcx,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L919
.L1528:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L923:
	movl	%r8d, %r9d
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%r15,%r9)
	cmpl	%r10d, %r8d
	jb	.L923
	leaq	(%r15,%r8), %r10
	addq	%rdx, %r8
	jmp	.L922
.L1520:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L991:
	movl	%r8d, %r9d
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%r12,%r9)
	cmpl	%r10d, %r8d
	jb	.L991
	leaq	(%r12,%r8), %r10
	addq	%rdx, %r8
	jmp	.L990
.L1518:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L1025:
	movl	%r8d, %r9d
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%rdi,%r9)
	cmpl	%r10d, %r8d
	jb	.L1025
	leaq	(%rdi,%r8), %r10
	addq	%rdx, %r8
	jmp	.L1024
.L1526:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L889:
	movl	%r8d, %r9d
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%r14,%r9)
	cmpl	%r10d, %r8d
	jb	.L889
	leaq	(%r14,%r8), %r10
	addq	%rdx, %r8
	jmp	.L888
.L1523:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L855:
	movl	%r8d, %r9d
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, 0(%r13,%r9)
	cmpl	%r10d, %r8d
	jb	.L855
	leaq	0(%r13,%r8), %r10
	addq	%rdx, %r8
	jmp	.L854
.L1522:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L957:
	movl	%r8d, %r9d
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, 0(%rbp,%r9)
	cmpl	%r10d, %r8d
	jb	.L957
	leaq	0(%rbp,%r8), %r10
	addq	%rdx, %r8
	jmp	.L956
.L1519:
	movq	800(%rsp), %rcx
	jmp	.L1002
.L1521:
	movq	704(%rsp), %rcx
	jmp	.L968
.L1524:
	movq	416(%rsp), %rcx
	jmp	.L866
.L1527:
	movq	512(%rsp), %rcx
	jmp	.L900
.L1525:
	movq	608(%rsp), %rcx
	jmp	.L934
.L1531:
	movl	%r8d, %r10d
	xorl	%ecx, %ecx
	andl	$-8, %r10d
.L939:
	movl	%ecx, %r9d
	movq	128(%rsp), %rdi
	addl	$8, %ecx
	movq	(%rdx,%r9), %r11
	movq	%r11, (%rdi,%r9)
	cmpl	%r10d, %ecx
	jb	.L939
	leaq	(%rdi,%rcx), %r10
	addq	%rdx, %rcx
	jmp	.L938
.L1532:
	movl	%r8d, %r10d
	xorl	%ecx, %ecx
	andl	$-8, %r10d
.L871:
	movl	%ecx, %r9d
	movq	112(%rsp), %rsi
	addl	$8, %ecx
	movq	(%rdx,%r9), %r11
	movq	%r11, (%rsi,%r9)
	cmpl	%r10d, %ecx
	jb	.L871
	leaq	(%rsi,%rcx), %r10
	addq	%rdx, %rcx
	jmp	.L870
.L1529:
	movl	%r8d, %r10d
	xorl	%ecx, %ecx
	andl	$-8, %r10d
.L1007:
	movl	%ecx, %r9d
	movq	144(%rsp), %rdi
	addl	$8, %ecx
	movq	(%rdx,%r9), %r11
	movq	%r11, (%rdi,%r9)
	cmpl	%r10d, %ecx
	jb	.L1007
	leaq	(%rdi,%rcx), %r10
	addq	%rdx, %rcx
	jmp	.L1006
.L1533:
	movl	%r8d, %r10d
	xorl	%ecx, %ecx
	andl	$-8, %r10d
.L905:
	movl	%ecx, %r9d
	movq	120(%rsp), %rdi
	addl	$8, %ecx
	movq	(%rdx,%r9), %r11
	movq	%r11, (%rdi,%r9)
	cmpl	%r10d, %ecx
	jb	.L905
	leaq	(%rdi,%rcx), %r10
	addq	%rdx, %rcx
	jmp	.L904
.L1530:
	movl	%r8d, %r10d
	xorl	%ecx, %ecx
	andl	$-8, %r10d
.L973:
	movl	%ecx, %r9d
	movq	136(%rsp), %rdi
	addl	$8, %ecx
	movq	(%rdx,%r9), %r11
	movq	%r11, (%rdi,%r9)
	cmpl	%r10d, %ecx
	jb	.L973
	leaq	(%rdi,%rcx), %r10
	addq	%rdx, %rcx
	jmp	.L972
.L1514:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L914:
	movl	%r8d, %r9d
	movq	120(%rsp), %rdi
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%rdi,%r9)
	cmpl	%r10d, %r8d
	jb	.L914
	leaq	(%rdi,%r8), %r10
	addq	%rdx, %r8
	jmp	.L913
.L1516:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L982:
	movl	%r8d, %r9d
	movq	136(%rsp), %rdi
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%rdi,%r9)
	cmpl	%r10d, %r8d
	jb	.L982
	leaq	(%rdi,%r8), %r10
	addq	%rdx, %r8
	jmp	.L981
.L1513:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L880:
	movl	%r8d, %r9d
	movq	112(%rsp), %rsi
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%rsi,%r9)
	cmpl	%r10d, %r8d
	jb	.L880
	leaq	(%rsi,%r8), %r10
	addq	%rdx, %r8
	jmp	.L879
.L1515:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L948:
	movl	%r8d, %r9d
	movq	128(%rsp), %rdi
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%rdi,%r9)
	cmpl	%r10d, %r8d
	jb	.L948
	leaq	(%rdi,%r8), %r10
	addq	%rdx, %r8
	jmp	.L947
.L1517:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L1016:
	movl	%r8d, %r9d
	movq	144(%rsp), %rdi
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%rdi,%r9)
	cmpl	%r10d, %r8d
	jb	.L1016
	leaq	(%rdi,%r8), %r10
	addq	%rdx, %r8
	jmp	.L1015
.L1476:
	leaq	.LC10(%rip), %rcx
.LEHB63:
	call	_ZSt20__throw_length_errorPKc
.LEHE63:
.L1109:
	movq	%rax, %rbx
	vzeroupper
.L1074:
	movq	56(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1075:
	movq	%rsi, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	384(%rsp), %rax
	movq	%rax, 152(%rsp)
.L1076:
	movq	152(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1077:
	movq	96(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L851:
	movq	184(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L846:
	movq	192(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	200(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	208(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	216(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%rbx, %rcx
.LEHB64:
	call	_Unwind_Resume
.LEHE64:
.L1117:
	leaq	864(%rsp), %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1067:
	movq	272(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	768(%rsp), %rax
	movq	%rax, 264(%rsp)
.L1068:
	movq	264(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1069:
	movq	256(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	672(%rsp), %rax
	movq	%rax, 248(%rsp)
.L1070:
	movq	248(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1071:
	movq	240(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	576(%rsp), %rax
	movq	%rax, 232(%rsp)
.L1072:
	movq	232(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1073
.L1498:
.LEHB65:
	call	_ZSt25__throw_bad_function_callv
.LEHE65:
.L1479:
	leaq	480(%rsp), %rax
	leaq	.LC10(%rip), %rcx
	movq	%rax, 56(%rsp)
.LEHB66:
	call	_ZSt20__throw_length_errorPKc
.LEHE66:
.L1115:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1068
.L1494:
	leaq	768(%rsp), %rax
	leaq	.LC10(%rip), %rcx
	movq	%rax, 264(%rsp)
.LEHB67:
	call	_ZSt20__throw_length_errorPKc
.LEHE67:
.L1489:
	leaq	672(%rsp), %rax
	leaq	.LC10(%rip), %rcx
	movq	%rax, 248(%rsp)
.LEHB68:
	call	_ZSt20__throw_length_errorPKc
.LEHE68:
.L1110:
	movq	%rax, %rbx
	vzeroupper
.L1073:
	movq	224(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	480(%rsp), %rax
	movq	%rax, 56(%rsp)
	jmp	.L1074
.L1107:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1076
.L1474:
	leaq	384(%rsp), %rax
	leaq	.LC10(%rip), %rcx
	movq	%rax, 152(%rsp)
.LEHB69:
	call	_ZSt20__throw_length_errorPKc
.LEHE69:
.L1097:
	movq	%rax, %rbx
	vzeroupper
.L1057:
	movq	240(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1058:
	movq	200(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1059:
	movq	232(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1060:
	movq	224(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1061:
	movq	192(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1062:
	movq	56(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L711:
	movq	184(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1064:
	movq	152(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L706:
	movq	96(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1065:
	leaq	320(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L691:
	movq	280(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%rbx, %rcx
.LEHB70:
	call	_Unwind_Resume
.LEHE70:
.L1098:
	movq	%rax, %rbx
	vzeroupper
.L1056:
	movq	248(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1057
.L1112:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1071
.L1108:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1075
.L1481:
	leaq	.LC10(%rip), %rcx
.LEHB71:
	call	_ZSt20__throw_length_errorPKc
.LEHE71:
.L1458:
	leaq	.LC10(%rip), %rcx
.LEHB72:
	call	_ZSt20__throw_length_errorPKc
.LEHE72:
.L1099:
	movq	%rax, %rbx
	vzeroupper
.L1055:
	movq	208(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1056
.L1453:
	leaq	.LC10(%rip), %rcx
.LEHB73:
	call	_ZSt20__throw_length_errorPKc
.LEHE73:
.L1096:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1058
.L1095:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1059
.L1455:
	leaq	.LC10(%rip), %rcx
.LEHB74:
	call	_ZSt20__throw_length_errorPKc
.LEHE74:
.L1103:
	movq	%rax, %rbx
	vzeroupper
.L1051:
	movq	272(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1052:
	movq	216(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1053:
	movq	264(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1054:
	movq	256(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1055
.L1104:
	movq	%rsi, %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1051
.L1460:
	leaq	.LC10(%rip), %rcx
.LEHB75:
	call	_ZSt20__throw_length_errorPKc
.LEHE75:
.L1100:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1054
.L1448:
	leaq	.LC10(%rip), %rcx
.LEHB76:
	call	_ZSt20__throw_length_errorPKc
.LEHE76:
.L1093:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1061
.L1450:
	leaq	.LC10(%rip), %rcx
.LEHB77:
	call	_ZSt20__throw_length_errorPKc
.LEHE77:
.L1094:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1060
.L1090:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1065
.L1119:
	movq	152(%rsp), %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L706
.L1486:
	leaq	.LC10(%rip), %rcx
.LEHB78:
	call	_ZSt20__throw_length_errorPKc
.LEHE78:
.L1116:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1067
.L1113:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1070
.L1496:
	leaq	.LC10(%rip), %rcx
.LEHB79:
	call	_ZSt20__throw_length_errorPKc
.LEHE79:
.L1114:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1069
.L1491:
	leaq	.LC10(%rip), %rcx
.LEHB80:
	call	_ZSt20__throw_length_errorPKc
.LEHE80:
.L1111:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1072
.L1484:
	leaq	576(%rsp), %rax
	leaq	.LC10(%rip), %rcx
	movq	%rax, 232(%rsp)
.LEHB81:
	call	_ZSt20__throw_length_errorPKc
.LEHE81:
.L1469:
	leaq	.LC10(%rip), %rcx
.LEHB82:
	call	_ZSt20__throw_length_errorPKc
.L1470:
	leaq	.LC10(%rip), %rcx
	call	_ZSt20__throw_length_errorPKc
.LEHE82:
.L1468:
.LEHB83:
	call	_ZSt25__throw_bad_function_callv
.LEHE83:
.L1105:
	leaq	448(%rsp), %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L711
.L1118:
.L1437:
	movq	%rsi, %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L691
.L1439:
	leaq	.LC10(%rip), %rcx
.LEHB84:
	call	_ZSt20__throw_length_errorPKc
.LEHE84:
.L1471:
	leaq	.LC10(%rip), %rcx
.LEHB85:
	call	_ZSt20__throw_length_errorPKc
.LEHE85:
.L1106:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1077
.L1443:
	leaq	.LC10(%rip), %rcx
.LEHB86:
	call	_ZSt20__throw_length_errorPKc
.L1444:
	leaq	.LC10(%rip), %rcx
	call	_ZSt20__throw_length_errorPKc
.LEHE86:
.L1091:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1064
.L1120:
	movq	56(%rsp), %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L711
.L1445:
	leaq	.LC10(%rip), %rcx
.LEHB87:
	call	_ZSt20__throw_length_errorPKc
.L1446:
	leaq	.LC10(%rip), %rcx
	call	_ZSt20__throw_length_errorPKc
.LEHE87:
.L1463:
	leaq	.LC10(%rip), %rcx
.LEHB88:
	call	_ZSt20__throw_length_errorPKc
.LEHE88:
.L1102:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1052
.L1101:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1053
.L1465:
	leaq	.LC10(%rip), %rcx
.LEHB89:
	call	_ZSt20__throw_length_errorPKc
.LEHE89:
.L1440:
	leaq	.LC10(%rip), %rcx
.LEHB90:
	call	_ZSt20__throw_length_errorPKc
.LEHE90:
.L1441:
	leaq	.LC10(%rip), %rcx
.LEHB91:
	call	_ZSt20__throw_length_errorPKc
.LEHE91:
.L1089:
	jmp	.L1437
.L1092:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L1062
.L1121:
	movq	184(%rsp), %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L846
.L1122:
	movq	96(%rsp), %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L851
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA5406:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5406-.LLSDACSB5406
.LLSDACSB5406:
	.uleb128 .LEHB22-.LFB5406
	.uleb128 .LEHE22-.LEHB22
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB23-.LFB5406
	.uleb128 .LEHE23-.LEHB23
	.uleb128 .L1118-.LFB5406
	.uleb128 0
	.uleb128 .LEHB24-.LFB5406
	.uleb128 .LEHE24-.LEHB24
	.uleb128 .L1089-.LFB5406
	.uleb128 0
	.uleb128 .LEHB25-.LFB5406
	.uleb128 .LEHE25-.LEHB25
	.uleb128 .L1090-.LFB5406
	.uleb128 0
	.uleb128 .LEHB26-.LFB5406
	.uleb128 .LEHE26-.LEHB26
	.uleb128 .L1119-.LFB5406
	.uleb128 0
	.uleb128 .LEHB27-.LFB5406
	.uleb128 .LEHE27-.LEHB27
	.uleb128 .L1091-.LFB5406
	.uleb128 0
	.uleb128 .LEHB28-.LFB5406
	.uleb128 .LEHE28-.LEHB28
	.uleb128 .L1120-.LFB5406
	.uleb128 0
	.uleb128 .LEHB29-.LFB5406
	.uleb128 .LEHE29-.LEHB29
	.uleb128 .L1092-.LFB5406
	.uleb128 0
	.uleb128 .LEHB30-.LFB5406
	.uleb128 .LEHE30-.LEHB30
	.uleb128 .L1093-.LFB5406
	.uleb128 0
	.uleb128 .LEHB31-.LFB5406
	.uleb128 .LEHE31-.LEHB31
	.uleb128 .L1094-.LFB5406
	.uleb128 0
	.uleb128 .LEHB32-.LFB5406
	.uleb128 .LEHE32-.LEHB32
	.uleb128 .L1095-.LFB5406
	.uleb128 0
	.uleb128 .LEHB33-.LFB5406
	.uleb128 .LEHE33-.LEHB33
	.uleb128 .L1096-.LFB5406
	.uleb128 0
	.uleb128 .LEHB34-.LFB5406
	.uleb128 .LEHE34-.LEHB34
	.uleb128 .L1097-.LFB5406
	.uleb128 0
	.uleb128 .LEHB35-.LFB5406
	.uleb128 .LEHE35-.LEHB35
	.uleb128 .L1098-.LFB5406
	.uleb128 0
	.uleb128 .LEHB36-.LFB5406
	.uleb128 .LEHE36-.LEHB36
	.uleb128 .L1099-.LFB5406
	.uleb128 0
	.uleb128 .LEHB37-.LFB5406
	.uleb128 .LEHE37-.LEHB37
	.uleb128 .L1100-.LFB5406
	.uleb128 0
	.uleb128 .LEHB38-.LFB5406
	.uleb128 .LEHE38-.LEHB38
	.uleb128 .L1101-.LFB5406
	.uleb128 0
	.uleb128 .LEHB39-.LFB5406
	.uleb128 .LEHE39-.LEHB39
	.uleb128 .L1102-.LFB5406
	.uleb128 0
	.uleb128 .LEHB40-.LFB5406
	.uleb128 .LEHE40-.LEHB40
	.uleb128 .L1103-.LFB5406
	.uleb128 0
	.uleb128 .LEHB41-.LFB5406
	.uleb128 .LEHE41-.LEHB41
	.uleb128 .L1104-.LFB5406
	.uleb128 0
	.uleb128 .LEHB42-.LFB5406
	.uleb128 .LEHE42-.LEHB42
	.uleb128 .L1105-.LFB5406
	.uleb128 0
	.uleb128 .LEHB43-.LFB5406
	.uleb128 .LEHE43-.LEHB43
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB44-.LFB5406
	.uleb128 .LEHE44-.LEHB44
	.uleb128 .L1121-.LFB5406
	.uleb128 0
	.uleb128 .LEHB45-.LFB5406
	.uleb128 .LEHE45-.LEHB45
	.uleb128 .L1122-.LFB5406
	.uleb128 0
	.uleb128 .LEHB46-.LFB5406
	.uleb128 .LEHE46-.LEHB46
	.uleb128 .L1106-.LFB5406
	.uleb128 0
	.uleb128 .LEHB47-.LFB5406
	.uleb128 .LEHE47-.LEHB47
	.uleb128 .L1107-.LFB5406
	.uleb128 0
	.uleb128 .LEHB48-.LFB5406
	.uleb128 .LEHE48-.LEHB48
	.uleb128 .L1108-.LFB5406
	.uleb128 0
	.uleb128 .LEHB49-.LFB5406
	.uleb128 .LEHE49-.LEHB49
	.uleb128 .L1109-.LFB5406
	.uleb128 0
	.uleb128 .LEHB50-.LFB5406
	.uleb128 .LEHE50-.LEHB50
	.uleb128 .L1110-.LFB5406
	.uleb128 0
	.uleb128 .LEHB51-.LFB5406
	.uleb128 .LEHE51-.LEHB51
	.uleb128 .L1111-.LFB5406
	.uleb128 0
	.uleb128 .LEHB52-.LFB5406
	.uleb128 .LEHE52-.LEHB52
	.uleb128 .L1112-.LFB5406
	.uleb128 0
	.uleb128 .LEHB53-.LFB5406
	.uleb128 .LEHE53-.LEHB53
	.uleb128 .L1113-.LFB5406
	.uleb128 0
	.uleb128 .LEHB54-.LFB5406
	.uleb128 .LEHE54-.LEHB54
	.uleb128 .L1114-.LFB5406
	.uleb128 0
	.uleb128 .LEHB55-.LFB5406
	.uleb128 .LEHE55-.LEHB55
	.uleb128 .L1115-.LFB5406
	.uleb128 0
	.uleb128 .LEHB56-.LFB5406
	.uleb128 .LEHE56-.LEHB56
	.uleb128 .L1116-.LFB5406
	.uleb128 0
	.uleb128 .LEHB57-.LFB5406
	.uleb128 .LEHE57-.LEHB57
	.uleb128 .L1117-.LFB5406
	.uleb128 0
	.uleb128 .LEHB58-.LFB5406
	.uleb128 .LEHE58-.LEHB58
	.uleb128 .L1107-.LFB5406
	.uleb128 0
	.uleb128 .LEHB59-.LFB5406
	.uleb128 .LEHE59-.LEHB59
	.uleb128 .L1109-.LFB5406
	.uleb128 0
	.uleb128 .LEHB60-.LFB5406
	.uleb128 .LEHE60-.LEHB60
	.uleb128 .L1111-.LFB5406
	.uleb128 0
	.uleb128 .LEHB61-.LFB5406
	.uleb128 .LEHE61-.LEHB61
	.uleb128 .L1113-.LFB5406
	.uleb128 0
	.uleb128 .LEHB62-.LFB5406
	.uleb128 .LEHE62-.LEHB62
	.uleb128 .L1115-.LFB5406
	.uleb128 0
	.uleb128 .LEHB63-.LFB5406
	.uleb128 .LEHE63-.LEHB63
	.uleb128 .L1108-.LFB5406
	.uleb128 0
	.uleb128 .LEHB64-.LFB5406
	.uleb128 .LEHE64-.LEHB64
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB65-.LFB5406
	.uleb128 .LEHE65-.LEHB65
	.uleb128 .L1117-.LFB5406
	.uleb128 0
	.uleb128 .LEHB66-.LFB5406
	.uleb128 .LEHE66-.LEHB66
	.uleb128 .L1109-.LFB5406
	.uleb128 0
	.uleb128 .LEHB67-.LFB5406
	.uleb128 .LEHE67-.LEHB67
	.uleb128 .L1115-.LFB5406
	.uleb128 0
	.uleb128 .LEHB68-.LFB5406
	.uleb128 .LEHE68-.LEHB68
	.uleb128 .L1113-.LFB5406
	.uleb128 0
	.uleb128 .LEHB69-.LFB5406
	.uleb128 .LEHE69-.LEHB69
	.uleb128 .L1107-.LFB5406
	.uleb128 0
	.uleb128 .LEHB70-.LFB5406
	.uleb128 .LEHE70-.LEHB70
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB71-.LFB5406
	.uleb128 .LEHE71-.LEHB71
	.uleb128 .L1110-.LFB5406
	.uleb128 0
	.uleb128 .LEHB72-.LFB5406
	.uleb128 .LEHE72-.LEHB72
	.uleb128 .L1099-.LFB5406
	.uleb128 0
	.uleb128 .LEHB73-.LFB5406
	.uleb128 .LEHE73-.LEHB73
	.uleb128 .L1096-.LFB5406
	.uleb128 0
	.uleb128 .LEHB74-.LFB5406
	.uleb128 .LEHE74-.LEHB74
	.uleb128 .L1097-.LFB5406
	.uleb128 0
	.uleb128 .LEHB75-.LFB5406
	.uleb128 .LEHE75-.LEHB75
	.uleb128 .L1100-.LFB5406
	.uleb128 0
	.uleb128 .LEHB76-.LFB5406
	.uleb128 .LEHE76-.LEHB76
	.uleb128 .L1093-.LFB5406
	.uleb128 0
	.uleb128 .LEHB77-.LFB5406
	.uleb128 .LEHE77-.LEHB77
	.uleb128 .L1094-.LFB5406
	.uleb128 0
	.uleb128 .LEHB78-.LFB5406
	.uleb128 .LEHE78-.LEHB78
	.uleb128 .L1112-.LFB5406
	.uleb128 0
	.uleb128 .LEHB79-.LFB5406
	.uleb128 .LEHE79-.LEHB79
	.uleb128 .L1116-.LFB5406
	.uleb128 0
	.uleb128 .LEHB80-.LFB5406
	.uleb128 .LEHE80-.LEHB80
	.uleb128 .L1114-.LFB5406
	.uleb128 0
	.uleb128 .LEHB81-.LFB5406
	.uleb128 .LEHE81-.LEHB81
	.uleb128 .L1111-.LFB5406
	.uleb128 0
	.uleb128 .LEHB82-.LFB5406
	.uleb128 .LEHE82-.LEHB82
	.uleb128 .L1122-.LFB5406
	.uleb128 0
	.uleb128 .LEHB83-.LFB5406
	.uleb128 .LEHE83-.LEHB83
	.uleb128 .L1105-.LFB5406
	.uleb128 0
	.uleb128 .LEHB84-.LFB5406
	.uleb128 .LEHE84-.LEHB84
	.uleb128 .L1118-.LFB5406
	.uleb128 0
	.uleb128 .LEHB85-.LFB5406
	.uleb128 .LEHE85-.LEHB85
	.uleb128 .L1106-.LFB5406
	.uleb128 0
	.uleb128 .LEHB86-.LFB5406
	.uleb128 .LEHE86-.LEHB86
	.uleb128 .L1119-.LFB5406
	.uleb128 0
	.uleb128 .LEHB87-.LFB5406
	.uleb128 .LEHE87-.LEHB87
	.uleb128 .L1120-.LFB5406
	.uleb128 0
	.uleb128 .LEHB88-.LFB5406
	.uleb128 .LEHE88-.LEHB88
	.uleb128 .L1102-.LFB5406
	.uleb128 0
	.uleb128 .LEHB89-.LFB5406
	.uleb128 .LEHE89-.LEHB89
	.uleb128 .L1103-.LFB5406
	.uleb128 0
	.uleb128 .LEHB90-.LFB5406
	.uleb128 .LEHE90-.LEHB90
	.uleb128 .L1118-.LFB5406
	.uleb128 0
	.uleb128 .LEHB91-.LFB5406
	.uleb128 .LEHE91-.LEHB91
	.uleb128 .L1089-.LFB5406
	.uleb128 0
.LLSDACSE5406:
	.section	.text$_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE6verifyENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERKSt8functionIFvSt17basic_string_viewIcSC_EEE,"x"
	.linkonce discard
	.seh_endproc
	.section	.text$_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE14trace_evaluateERKNS_8PositionERNS1_16AccumulatorStackEPNS1_17AccumulatorCaches5CacheILj3072EEE,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE14trace_evaluateERKNS_8PositionERNS1_16AccumulatorStackEPNS1_17AccumulatorCaches5CacheILj3072EEE
	.def	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE14trace_evaluateERKNS_8PositionERNS1_16AccumulatorStackEPNS1_17AccumulatorCaches5CacheILj3072EEE;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE14trace_evaluateERKNS_8PositionERNS1_16AccumulatorStackEPNS1_17AccumulatorCaches5CacheILj3072EEE
_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE14trace_evaluateERKNS_8PositionERNS1_16AccumulatorStackEPNS1_17AccumulatorCaches5CacheILj3072EEE:
.LFB5407:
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
	subq	$3304, %rsp
	.seh_stackalloc	3304
	vmovups	%xmm6, 3232(%rsp)
	.seh_savexmm	%xmm6, 3232
	vmovups	%xmm7, 3248(%rsp)
	.seh_savexmm	%xmm7, 3248
	vmovups	%xmm8, 3264(%rsp)
	.seh_savexmm	%xmm8, 3264
	vmovups	%xmm9, 3280(%rsp)
	.seh_savexmm	%xmm9, 3280
	.seh_endprologue
	vpxor	%xmm0, %xmm0, %xmm0
	leaq	175(%rsp), %rax
	vmovdqu	%ymm0, (%rcx)
	andq	$-64, %rax
	vmovdqu	%ymm0, 32(%rcx)
	movq	%rax, 88(%rsp)
	leaq	3072(%rax), %r15
	movq	.refptr.board(%rip), %rax
	movq	%rdx, 3384(%rsp)
	movq	(%rax), %rax
	movq	%r8, 3392(%rsp)
	movq	%r9, 3400(%rsp)
	vmovdqu	28(%rax), %xmm0
	vpaddd	44(%rax), %xmm0, %xmm0
	movq	%rcx, 56(%rsp)
	vpaddd	60(%rax), %xmm0, %xmm0
	movl	$0, 40(%rsp)
	movq	$0, 48(%rsp)
	vpsrldq	$8, %xmm0, %xmm1
	movq	%rcx, 3376(%rsp)
	vpaddd	%xmm1, %xmm0, %xmm0
	vpsrldq	$4, %xmm0, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vmovd	%xmm0, %eax
	leal	2(%rax), %edx
	subl	$1, %eax
	cmovs	%edx, %eax
	sarl	$2, %eax
	cltq
	movq	%rax, 64(%rcx)
.L1550:
	movq	3384(%rsp), %rax
	movq	3408(%rsp), %r9
	movq	3392(%rsp), %rdx
	movq	3400(%rsp), %rcx
	movq	(%rax), %r8
	vzeroupper
	call	_ZN9Stockfish4Eval4NNUE16AccumulatorStack8evaluateILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEvRKNS_8PositionERKNS1_18FeatureTransformerIXT_EXT0_EEERNS1_17AccumulatorCaches5CacheIXT_EEE
	movq	3400(%rsp), %rcx
	call	_ZNK9Stockfish4Eval4NNUE16AccumulatorStack6latestEv
	movslq	40(%rsp), %rdx
	leaq	104(%rsp), %r9
	vmovdqu	.LC2(%rip), %ymm2
	movq	%rax, %r10
	movq	.refptr.board(%rip), %rax
	vmovdqu	.LC7(%rip), %ymm3
	vpxor	%xmm4, %xmm4, %xmm4
	movq	(%rax), %rax
	movslq	(%rax), %rax
	movl	%eax, %ecx
	leaq	(%rdx,%rax,8), %r8
	movl	%eax, 104(%rsp)
	xorl	$1, %ecx
	movl	%ecx, 108(%rsp)
	movslq	%ecx, %rcx
	leaq	(%rdx,%rcx,8), %rax
	movl	12288(%r10,%r8,4), %edx
	movq	88(%rsp), %r8
	subl	12288(%r10,%rax,4), %edx
	movl	%edx, 64(%rsp)
	movq	%r8, %rsi
.L1536:
	movslq	(%r9), %rax
	leaq	(%rax,%rax,2), %rax
	salq	$11, %rax
	leaq	(%r10,%rax), %rcx
	leaq	3072(%r10,%rax), %rdx
	xorl	%eax, %eax
	.p2align 4
	.p2align 3
.L1535:
	vpmaxsw	(%rdx,%rax,2), %ymm4, %ymm0
	vpmaxsw	(%rcx,%rax,2), %ymm4, %ymm1
	vpmaxsw	32(%rcx,%rax,2), %ymm4, %ymm5
	vpminsw	%ymm3, %ymm1, %ymm1
	vpminsw	%ymm3, %ymm0, %ymm0
	vpmullw	%ymm1, %ymm0, %ymm0
	vpmaxsw	32(%rdx,%rax,2), %ymm4, %ymm1
	vpminsw	%ymm3, %ymm5, %ymm5
	vpminsw	%ymm3, %ymm1, %ymm1
	vpmullw	%ymm5, %ymm1, %ymm1
	vpsrlw	$9, %ymm0, %ymm0
	vpand	%ymm0, %ymm2, %ymm0
	vpsrlw	$9, %ymm1, %ymm1
	vpand	%ymm1, %ymm2, %ymm1
	vpackuswb	%ymm1, %ymm0, %ymm0
	vpermq	$216, %ymm0, %ymm0
	vmovdqu	%ymm0, (%r8,%rax)
	addq	$32, %rax
	cmpq	$1536, %rax
	jne	.L1535
	addq	$1536, %r8
	addq	$4, %r9
	cmpq	%r15, %r8
	jne	.L1536
	movq	3384(%rsp), %rax
	movq	48(%rsp), %rbx
	leaq	__emutls_v._ZGVZN9Stockfish4Eval4NNUE19NetworkArchitectureILj3072ELi15ELi32EE9propagateEPKhE6buffer(%rip), %rcx
	addq	8(%rax), %rbx
	vzeroupper
	call	__emutls_get_address
	leaq	__emutls_v._ZZN9Stockfish4Eval4NNUE19NetworkArchitectureILj3072ELi15ELi32EE9propagateEPKhE6buffer(%rip), %rcx
	movq	%rax, %rbp
	call	__emutls_get_address
	cmpb	$0, 0(%rbp)
	vmovdqu	.LC2(%rip), %ymm2
	movq	%rax, %rdx
	je	.L1566
.L1537:
	vmovdqu	(%rbx), %ymm0
	leaq	64(%rbx), %rcx
	vmovdqu	%ymm0, (%rdx)
	vmovdqu	32(%rbx), %ymm0
	vmovdqu	%ymm0, 32(%rdx)
	jmp	.L1539
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L1538:
	addq	$1, %rsi
	addq	$1, %rcx
	cmpq	%r15, %rsi
	je	.L1567
.L1539:
	movzbl	(%rsi), %eax
	testb	%al, %al
	je	.L1538
	movsbl	(%rcx), %r8d
	imull	%eax, %r8d
	addl	%r8d, (%rdx)
	movsbl	3072(%rcx), %r8d
	imull	%eax, %r8d
	addl	%r8d, 4(%rdx)
	movsbl	6144(%rcx), %r8d
	imull	%eax, %r8d
	addl	%r8d, 8(%rdx)
	movsbl	9216(%rcx), %r8d
	imull	%eax, %r8d
	addl	%r8d, 12(%rdx)
	movsbl	12288(%rcx), %r8d
	imull	%eax, %r8d
	addl	%r8d, 16(%rdx)
	movsbl	15360(%rcx), %r8d
	imull	%eax, %r8d
	addl	%r8d, 20(%rdx)
	movsbl	18432(%rcx), %r8d
	imull	%eax, %r8d
	addl	%r8d, 24(%rdx)
	movsbl	21504(%rcx), %r8d
	imull	%eax, %r8d
	addl	%r8d, 28(%rdx)
	movsbl	24576(%rcx), %r8d
	imull	%eax, %r8d
	addl	%r8d, 32(%rdx)
	movsbl	27648(%rcx), %r8d
	imull	%eax, %r8d
	addl	%r8d, 36(%rdx)
	movsbl	30720(%rcx), %r8d
	imull	%eax, %r8d
	addl	%r8d, 40(%rdx)
	movsbl	33792(%rcx), %r8d
	imull	%eax, %r8d
	addl	%r8d, 44(%rdx)
	movsbl	36864(%rcx), %r8d
	imull	%eax, %r8d
	addl	%r8d, 48(%rdx)
	movsbl	39936(%rcx), %r8d
	imull	%eax, %r8d
	addl	%r8d, 52(%rdx)
	movsbl	43008(%rcx), %r8d
	imull	%eax, %r8d
	addl	%r8d, 56(%rdx)
	movsbl	46080(%rcx), %r8d
	imull	%r8d, %eax
	addl	%eax, 60(%rdx)
	addq	$1, %rsi
	addq	$1, %rcx
	cmpq	%r15, %rsi
	jne	.L1539
.L1567:
	movslq	(%rdx), %rcx
	movl	$127, %ebp
	movslq	4(%rdx), %r8
	movslq	8(%rdx), %r9
	movslq	12(%rdx), %r10
	imulq	%rcx, %rcx
	movq	%r8, %r13
	movslq	16(%rdx), %r11
	movslq	20(%rdx), %rsi
	movq	%r10, %r12
	movslq	24(%rdx), %rdi
	movslq	28(%rdx), %rax
	vpmovsxdq	32(%rdx), %ymm4
	sarq	$19, %rcx
	vpsrlq	$32, %ymm4, %ymm1
	vpmuludq	%ymm4, %ymm4, %ymm0
	cmpq	%rbp, %rcx
	cmovg	%rbp, %rcx
	imulq	%r8, %r8
	vpmuludq	%ymm4, %ymm1, %ymm1
	movzbl	%cl, %ecx
	sarq	$19, %r8
	cmpq	%rbp, %r8
	cmovg	%rbp, %r8
	imulq	%r9, %r9
	vpaddq	%ymm1, %ymm1, %ymm1
	movzbl	%r8b, %r8d
	vpsllq	$32, %ymm1, %ymm1
	sarq	$19, %r9
	vpaddq	%ymm1, %ymm0, %ymm0
	cmpq	%rbp, %r9
	vpsrlq	$19, %ymm0, %ymm1
	cmovg	%rbp, %r9
	imulq	%r10, %r10
	vpsrad	$19, %ymm0, %ymm0
	movzbl	%r9b, %r9d
	vpblendd	$85, %ymm1, %ymm0, %ymm0
	vpbroadcastq	.LC32(%rip), %ymm1
	sarq	$19, %r10
	cmpq	%rbp, %r10
	vpcmpgtq	%ymm1, %ymm0, %ymm4
	cmovg	%rbp, %r10
	imulq	%r11, %r11
	movzbl	%r10b, %r10d
	vpblendvb	%ymm4, %ymm1, %ymm0, %ymm0
	vpshufb	.LC29(%rip), %ymm0, %ymm1
	sarq	$19, %r11
	vpshufb	.LC30(%rip), %ymm0, %ymm0
	cmpq	%rbp, %r11
	vpermq	$78, %ymm1, %ymm1
	cmovg	%rbp, %r11
	imulq	%rsi, %rsi
	vpor	%ymm1, %ymm0, %ymm0
	vmovd	%xmm0, 136(%rdx)
	movzbl	%r11b, %r11d
	sarq	$19, %rsi
	cmpq	%rbp, %rsi
	cmovg	%rbp, %rsi
	imulq	%rdi, %rdi
	movzbl	%sil, %esi
	sarq	$19, %rdi
	cmpq	%rbp, %rdi
	cmovg	%rbp, %rdi
	imulq	%rax, %rax
	movzbl	%dil, %edi
	sarq	$19, %rax
	cmpq	%rbp, %rax
	cmovg	%rbp, %rax
	movzbl	%al, %eax
	salq	$8, %rax
	orq	%rdi, %rax
	salq	$8, %rax
	orq	%rsi, %rax
	salq	$8, %rax
	orq	%r11, %rax
	salq	$8, %rax
	orq	%r10, %rax
	salq	$8, %rax
	orq	%r9, %rax
	salq	$8, %rax
	orq	%r8, %rax
	salq	$8, %rax
	orq	%rcx, %rax
	movl	$127, %ecx
	movq	%rax, 128(%rdx)
	movslq	48(%rdx), %rax
	imulq	%rax, %rax
	sarq	$19, %rax
	cmpq	%rcx, %rax
	cmovg	%rcx, %rax
	movb	%al, 140(%rdx)
	movslq	52(%rdx), %rax
	imulq	%rax, %rax
	sarq	$19, %rax
	cmpq	%rcx, %rax
	cmovg	%rcx, %rax
	movb	%al, 141(%rdx)
	movslq	56(%rdx), %rax
	movl	%eax, 44(%rsp)
	imulq	%rax, %rax
	sarq	$19, %rax
	cmpq	%rcx, %rax
	cmovg	%rcx, %rax
	movl	$6, %ecx
	sarx	%ecx, (%rdx), %edi
	sarx	%ecx, 8(%rdx), %esi
	sarx	%ecx, 16(%rdx), %r11d
	sarx	%ecx, 20(%rdx), %ebp
	sarx	%ecx, 24(%rdx), %r10d
	movl	%ecx, %r9d
	movb	%al, 142(%rdx)
	xorl	%eax, %eax
	testl	%edi, %edi
	cmovs	%eax, %edi
	movl	$127, %eax
	cmpl	%eax, %edi
	cmovg	%eax, %edi
	sarl	$6, %r13d
	movl	$0, %eax
	cmovs	%eax, %r13d
	movl	$127, %eax
	vmovd	%edi, %xmm0
	leaq	256(%rdx), %rdi
	cmpl	%eax, %r13d
	cmovg	%eax, %r13d
	xorl	%eax, %eax
	testl	%esi, %esi
	cmovs	%eax, %esi
	movl	$127, %eax
	vpinsrb	$1, %r13d, %xmm0, %xmm0
	cmpl	%eax, %esi
	cmovg	%eax, %esi
	sarl	$6, %r12d
	movl	$0, %eax
	cmovs	%eax, %r12d
	movl	$127, %eax
	vmovd	%esi, %xmm9
	cmpl	%eax, %r12d
	cmovg	%eax, %r12d
	xorl	%eax, %eax
	testl	%r11d, %r11d
	cmovs	%eax, %r11d
	movl	$127, %eax
	vpinsrb	$1, %r12d, %xmm9, %xmm9
	cmpl	%eax, %r11d
	vpunpcklwd	%xmm9, %xmm0, %xmm9
	cmovg	%eax, %r11d
	xorl	%eax, %eax
	testl	%ebp, %ebp
	cmovs	%eax, %ebp
	movl	$127, %eax
	vmovd	%r11d, %xmm5
	cmpl	%eax, %ebp
	cmovg	%eax, %ebp
	xorl	%eax, %eax
	testl	%r10d, %r10d
	cmovs	%eax, %r10d
	movl	$127, %eax
	vpinsrb	$1, %ebp, %xmm5, %xmm5
	leaq	384(%rdx), %rbp
	cmpl	%eax, %r10d
	cmovle	%r10d, %eax
	sarx	%ecx, 28(%rdx), %r10d
	sarx	%r9d, 32(%rdx), %ecx
	movl	%eax, 68(%rsp)
	xorl	%eax, %eax
	testl	%r10d, %r10d
	cmovs	%eax, %r10d
	movl	$127, %eax
	cmpl	%eax, %r10d
	cmovle	%r10d, %eax
	sarx	%r9d, 36(%rdx), %r10d
	movl	%eax, 72(%rsp)
	xorl	%eax, %eax
	testl	%ecx, %ecx
	cmovs	%eax, %ecx
	movl	$127, %eax
	cmpl	%eax, %ecx
	cmovg	%eax, %ecx
	xorl	%eax, %eax
	testl	%r10d, %r10d
	cmovs	%eax, %r10d
	movl	$127, %eax
	vmovd	%ecx, %xmm1
	cmpl	%eax, %r10d
	cmovg	%eax, %r10d
	sarx	%r9d, 40(%rdx), %eax
	xorl	%r8d, %r8d
	testl	%eax, %eax
	cmovs	%r8d, %eax
	movl	$127, %r8d
	vpinsrb	$1, %r10d, %xmm1, %xmm1
	cmpl	%r8d, %eax
	cmovg	%r8d, %eax
	sarx	%r9d, 44(%rdx), %r8d
	testl	%r8d, %r8d
	movl	%r8d, %r14d
	movl	$0, %r8d
	vmovd	68(%rsp), %xmm8
	vpinsrb	$1, 72(%rsp), %xmm8, %xmm8
	cmovs	%r8d, %r14d
	movl	$127, %r8d
	vmovd	%eax, %xmm7
	vpunpcklwd	%xmm8, %xmm5, %xmm5
	cmpl	%r8d, %r14d
	cmovle	%r14d, %r8d
	movl	%r8d, 76(%rsp)
	movl	%r9d, %r8d
	sarx	%r8d, 48(%rdx), %r8d
	movl	%r8d, %r14d
	testl	%r8d, %r8d
	movl	$0, %r8d
	vpinsrb	$1, 76(%rsp), %xmm7, %xmm7
	cmovns	%r14d, %r8d
	movl	$127, %r14d
	vpunpcklwd	%xmm7, %xmm1, %xmm0
	cmpl	$127, %r8d
	cmovle	%r8d, %r14d
	movl	$6, %r8d
	movl	%r14d, 80(%rsp)
	sarx	%r8d, 52(%rdx), %r14d
	xorl	%r8d, %r8d
	testl	%r14d, %r14d
	cmovns	%r14d, %r8d
	movl	$127, %r14d
	vmovd	80(%rsp), %xmm4
	cmpl	$127, %r8d
	cmovle	%r8d, %r14d
	movl	$0, %r8d
	movl	%r14d, 84(%rsp)
	movl	44(%rsp), %r14d
	vpinsrb	$1, 84(%rsp), %xmm4, %xmm4
	sarl	$6, %r14d
	cmovs	%r8d, %r14d
	movl	$127, %r8d
	cmpl	%r8d, %r14d
	cmovg	%r8d, %r14d
	xorl	%r9d, %r9d
	movl	$6, %r8d
	sarx	%r8d, 60(%rdx), %r8d
	testl	%r8d, %r8d
	cmovs	%r9d, %r8d
	movl	$127, %r9d
	vmovd	%r14d, %xmm6
	cmpl	$127, %r8d
	cmovg	%r9d, %r8d
	xorl	%r11d, %r11d
	vpinsrb	$1, %r8d, %xmm6, %xmm6
	vpunpcklwd	%xmm6, %xmm4, %xmm1
	vpunpckldq	%xmm5, %xmm9, %xmm4
	vpunpckldq	%xmm1, %xmm0, %xmm0
	vpunpcklqdq	%xmm0, %xmm4, %xmm0
	vmovdqu	%xmm0, 192(%rdx)
	movq	199(%rdx), %rax
	vmovq	%xmm0, 143(%rdx)
	movq	%rax, 150(%rdx)
	vmovdqu	49280(%rbx), %ymm0
	leaq	49408(%rbx), %rax
	vmovdqu	%ymm0, 256(%rdx)
	vmovdqu	49312(%rbx), %ymm0
	vmovdqu	%ymm0, 32(%rdi)
	vmovdqu	49344(%rbx), %ymm0
	vmovdqu	%ymm0, 64(%rdi)
	vmovdqu	49376(%rbx), %ymm0
	vmovdqu	%ymm0, 96(%rdi)
	jmp	.L1541
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L1545:
	addq	$1, %r11
	addq	$1, %rax
	cmpq	$30, %r11
	je	.L1568
.L1541:
	movzbl	128(%rdx,%r11), %ecx
	testb	%cl, %cl
	je	.L1545
	cmpq	%rax, %rbp
	jbe	.L1551
	leaq	993(%rax), %r8
	cmpq	%r8, %rdi
	jb	.L1543
.L1551:
	vpand	32(%rax), %ymm2, %ymm4
	vpand	(%rax), %ymm2, %ymm0
	vmovd	%ecx, %xmm1
	addq	$1, %r11
	vpand	96(%rax), %ymm2, %ymm5
	vpbroadcastw	%xmm1, %ymm1
	addq	$1, %rax
	vpackuswb	%ymm4, %ymm0, %ymm0
	vpand	63(%rax), %ymm2, %ymm4
	vpand	223(%rax), %ymm2, %ymm6
	vpermq	$216, %ymm0, %ymm0
	vpand	479(%rax), %ymm2, %ymm7
	vpackuswb	%ymm5, %ymm4, %ymm4
	vpand	%ymm0, %ymm2, %ymm0
	vpand	159(%rax), %ymm2, %ymm5
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm2, %ymm4
	vpackuswb	%ymm4, %ymm0, %ymm0
	vpand	127(%rax), %ymm2, %ymm4
	vpermq	$216, %ymm0, %ymm0
	vpackuswb	%ymm5, %ymm4, %ymm4
	vpand	191(%rax), %ymm2, %ymm5
	vpand	%ymm0, %ymm2, %ymm0
	vpermq	$216, %ymm4, %ymm4
	vpackuswb	%ymm6, %ymm5, %ymm5
	vpand	%ymm4, %ymm2, %ymm4
	vpand	351(%rax), %ymm2, %ymm6
	vpermq	$216, %ymm5, %ymm5
	vpand	%ymm5, %ymm2, %ymm5
	vpackuswb	%ymm5, %ymm4, %ymm4
	vpand	255(%rax), %ymm2, %ymm5
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm2, %ymm4
	vpackuswb	%ymm4, %ymm0, %ymm0
	vpand	287(%rax), %ymm2, %ymm4
	vpermq	$216, %ymm0, %ymm0
	vpackuswb	%ymm4, %ymm5, %ymm5
	vpand	319(%rax), %ymm2, %ymm4
	vpand	%ymm0, %ymm2, %ymm0
	vpermq	$216, %ymm5, %ymm5
	vpackuswb	%ymm6, %ymm4, %ymm4
	vpand	%ymm5, %ymm2, %ymm5
	vpand	415(%rax), %ymm2, %ymm6
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm2, %ymm4
	vpackuswb	%ymm4, %ymm5, %ymm5
	vpand	383(%rax), %ymm2, %ymm4
	vpermq	$216, %ymm5, %ymm5
	vpackuswb	%ymm6, %ymm4, %ymm4
	vpand	447(%rax), %ymm2, %ymm6
	vpand	%ymm5, %ymm2, %ymm5
	vpermq	$216, %ymm4, %ymm4
	vpackuswb	%ymm7, %ymm6, %ymm6
	vpand	%ymm4, %ymm2, %ymm4
	vpand	735(%rax), %ymm2, %ymm7
	vpermq	$216, %ymm6, %ymm6
	vpand	%ymm6, %ymm2, %ymm6
	vpackuswb	%ymm6, %ymm4, %ymm4
	vpand	607(%rax), %ymm2, %ymm6
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm2, %ymm4
	vpackuswb	%ymm4, %ymm5, %ymm4
	vpand	543(%rax), %ymm2, %ymm5
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm2, %ymm4
	vpackuswb	%ymm4, %ymm0, %ymm0
	vpand	511(%rax), %ymm2, %ymm4
	vpermq	$216, %ymm0, %ymm0
	vpackuswb	%ymm5, %ymm4, %ymm4
	vpand	575(%rax), %ymm2, %ymm5
	vpand	%ymm0, %ymm2, %ymm0
	vpermq	$216, %ymm4, %ymm4
	vpackuswb	%ymm6, %ymm5, %ymm5
	vpand	%ymm4, %ymm2, %ymm4
	vpermq	$216, %ymm5, %ymm5
	vpand	%ymm5, %ymm2, %ymm5
	vpackuswb	%ymm5, %ymm4, %ymm4
	vpand	671(%rax), %ymm2, %ymm5
	vpermq	$216, %ymm4, %ymm6
	vpand	639(%rax), %ymm2, %ymm4
	vpackuswb	%ymm5, %ymm4, %ymm4
	vpand	703(%rax), %ymm2, %ymm5
	vpermq	$216, %ymm4, %ymm4
	vpackuswb	%ymm7, %ymm5, %ymm5
	vpand	%ymm4, %ymm2, %ymm4
	vpand	863(%rax), %ymm2, %ymm7
	vpermq	$216, %ymm5, %ymm5
	vpand	%ymm5, %ymm2, %ymm5
	vpackuswb	%ymm5, %ymm4, %ymm4
	vpand	%ymm6, %ymm2, %ymm5
	vpand	767(%rax), %ymm2, %ymm6
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm2, %ymm4
	vpackuswb	%ymm4, %ymm5, %ymm4
	vpermq	$216, %ymm4, %ymm5
	vpand	799(%rax), %ymm2, %ymm4
	vpackuswb	%ymm4, %ymm6, %ymm6
	vpand	831(%rax), %ymm2, %ymm4
	vpermq	$216, %ymm6, %ymm6
	vpackuswb	%ymm7, %ymm4, %ymm4
	vpand	%ymm6, %ymm2, %ymm6
	vpand	927(%rax), %ymm2, %ymm7
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm2, %ymm4
	vpackuswb	%ymm4, %ymm6, %ymm6
	vpand	895(%rax), %ymm2, %ymm4
	vpermq	$216, %ymm6, %ymm6
	vpackuswb	%ymm7, %ymm4, %ymm4
	vpxor	%xmm7, %xmm7, %xmm7
	vpand	%ymm6, %ymm2, %ymm6
	vpinsrb	$0, 991(%rax), %xmm7, %xmm7
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm2, %ymm4
	vmovdqa	%xmm7, %xmm8
	vpand	959(%rax), %ymm2, %ymm7
	vpand	%ymm8, %ymm2, %ymm8
	vpackuswb	%ymm8, %ymm7, %ymm7
	vpermq	$216, %ymm7, %ymm7
	vpand	%ymm7, %ymm2, %ymm7
	vpackuswb	%ymm7, %ymm4, %ymm4
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm2, %ymm4
	vpackuswb	%ymm4, %ymm6, %ymm6
	vpand	%ymm5, %ymm2, %ymm4
	vpermq	$216, %ymm6, %ymm6
	vpand	%ymm6, %ymm2, %ymm5
	vpackuswb	%ymm5, %ymm4, %ymm4
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm2, %ymm4
	vpackuswb	%ymm4, %ymm0, %ymm0
	vpermq	$216, %ymm0, %ymm0
	vpmovsxbw	%xmm0, %ymm4
	vextracti128	$0x1, %ymm0, %xmm0
	vpmovsxbw	%xmm0, %ymm0
	vpmullw	%ymm1, %ymm4, %ymm4
	vpmullw	%ymm1, %ymm0, %ymm0
	vextracti128	$0x1, %ymm4, %xmm6
	vpmovsxwd	%xmm4, %ymm1
	vpmovsxwd	%xmm0, %ymm5
	vextracti128	$0x1, %ymm0, %xmm0
	vpmovsxwd	%xmm6, %ymm6
	vpmovsxwd	%xmm0, %ymm0
	vpaddd	288(%rdx), %ymm6, %ymm6
	vpaddd	320(%rdx), %ymm5, %ymm5
	vpaddd	352(%rdx), %ymm0, %ymm0
	vpaddd	256(%rdx), %ymm1, %ymm1
	vmovdqu	%ymm6, 288(%rdx)
	vmovdqu	%ymm1, 256(%rdx)
	vmovdqu	%ymm5, 320(%rdx)
	vmovdqu	%ymm0, 352(%rdx)
	cmpq	$30, %r11
	jne	.L1541
.L1568:
	vmovdqu	256(%rdx), %ymm0
	vpxor	%xmm7, %xmm7, %xmm7
	vpcmpeqd	%ymm6, %ymm6, %ymm6
	vpxor	%xmm5, %xmm5, %xmm5
	vmovdqu	288(%rdx), %ymm1
	vpsrld	$25, %ymm6, %ymm6
	vmovdqu	352(%rdx), %ymm4
	vpsrad	$6, %ymm0, %ymm0
	vpsrad	$6, %ymm1, %ymm1
	vpsrad	$6, %ymm4, %ymm4
	vpmaxsd	%ymm7, %ymm0, %ymm0
	vpmaxsd	%ymm7, %ymm1, %ymm1
	vpminsd	%ymm6, %ymm0, %ymm0
	vpminsd	%ymm6, %ymm1, %ymm1
	vpblendw	$85, %ymm0, %ymm5, %ymm0
	vpmaxsd	%ymm7, %ymm4, %ymm4
	vpblendw	$85, %ymm1, %ymm5, %ymm1
	vpminsd	%ymm6, %ymm4, %ymm4
	vpackusdw	%ymm1, %ymm0, %ymm0
	vmovdqu	320(%rdx), %ymm1
	vpermq	$216, %ymm0, %ymm0
	vpsrad	$6, %ymm1, %ymm1
	vpand	%ymm0, %ymm2, %ymm0
	vpmaxsd	%ymm7, %ymm1, %ymm1
	vpminsd	%ymm6, %ymm1, %ymm1
	vpblendw	$85, %ymm1, %ymm5, %ymm1
	vpblendw	$85, %ymm4, %ymm5, %ymm5
	vpackusdw	%ymm5, %ymm1, %ymm1
	vpermq	$216, %ymm1, %ymm1
	vpand	%ymm1, %ymm2, %ymm1
	vpackuswb	%ymm1, %ymm0, %ymm0
	vpermq	$216, %ymm0, %ymm0
	vmovdqu	%ymm0, 384(%rdx)
	movl	50496(%rbx), %eax
	movl	%eax, 448(%rdx)
	xorl	%eax, %eax
	jmp	.L1549
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L1548:
	addq	$1, %rax
	cmpq	$32, %rax
	je	.L1569
.L1549:
	movzbl	384(%rdx,%rax), %ecx
	testb	%cl, %cl
	je	.L1548
	movsbl	50560(%rbx,%rax), %r8d
	addq	$1, %rax
	imull	%r8d, %ecx
	addl	%ecx, 448(%rdx)
	cmpq	$32, %rax
	jne	.L1549
.L1569:
	imull	$9600, 60(%rdx), %ecx
	movl	64(%rsp), %ebx
	movq	56(%rsp), %rdi
	movslq	%ecx, %rax
	imulq	$-2130574327, %rax, %rax
	shrq	$32, %rax
	addl	%ecx, %eax
	sarl	$31, %ecx
	sarl	$12, %eax
	subl	%ecx, %eax
	addl	448(%rdx), %eax
	leal	31(%rbx), %edx
	testl	%ebx, %ebx
	cmovns	%ebx, %edx
	sarl	$5, %edx
	testl	%eax, %eax
	movl	%edx, (%rdi)
	leal	15(%rax), %edx
	cmovs	%edx, %eax
	addl	$1, 40(%rsp)
	addq	$4, %rdi
	addq	$50624, 48(%rsp)
	sarl	$4, %eax
	movl	%eax, 28(%rdi)
	movl	40(%rsp), %eax
	movq	%rdi, 56(%rsp)
	cmpl	$8, %eax
	jne	.L1550
	movq	3376(%rsp), %rax
	vzeroupper
	vmovups	3232(%rsp), %xmm6
	vmovups	3248(%rsp), %xmm7
	vmovups	3264(%rsp), %xmm8
	vmovups	3280(%rsp), %xmm9
	addq	$3304, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
.L1543:
	movzbl	%cl, %r10d
	movq	%rdi, %r8
	movq	%rax, %rcx
	leaq	1024(%rax), %rsi
	.p2align 5
	.p2align 4
	.p2align 3
.L1546:
	movsbl	(%rcx), %r9d
	addq	$32, %rcx
	imull	%r10d, %r9d
	addl	%r9d, (%r8)
	addq	$4, %r8
	cmpq	%rcx, %rsi
	jne	.L1546
	jmp	.L1545
.L1566:
	leaq	8(%rax), %rdi
	movq	%rax, %rcx
	movq	$0, (%rax)
	movq	$0, 568(%rax)
	andq	$-8, %rdi
	xorl	%eax, %eax
	subq	%rdi, %rcx
	addl	$576, %ecx
	shrl	$3, %ecx
	rep stosq
	movb	$1, 0(%rbp)
	jmp	.L1537
	.seh_endproc
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE10initializeEv,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE10initializeEv
	.def	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE10initializeEv;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE10initializeEv
_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE10initializeEv:
.LFB5426:
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$32, %rsp
	.seh_stackalloc	32
	.seh_endprologue
	movq	%rcx, %rbx
	movl	$139139072, %ecx
.LEHB92:
	call	_ZN9Stockfish25aligned_large_pages_allocEy
.LEHE92:
	movl	$139139072, %r8d
	xorl	%edx, %edx
	movq	%rax, %rcx
	call	memset
	movq	%rax, %rcx
	movq	(%rbx), %rax
	movq	%rcx, (%rbx)
	testq	%rax, %rax
	je	.L1571
	movq	%rax, %rcx
	call	_ZN9Stockfish24aligned_large_pages_freeEPv
.L1571:
	movl	$405056, %edx
	movl	$64, %ecx
.LEHB93:
	call	_ZN9Stockfish17std_aligned_allocEyy
.LEHE93:
	movl	$404992, %r8d
	xorl	%edx, %edx
	movq	$8, (%rax)
	leaq	64(%rax), %rcx
	call	memset
	movq	8(%rbx), %rcx
	movq	%rax, 8(%rbx)
	testq	%rcx, %rcx
	je	.L1579
	subq	$64, %rcx
	call	_ZN9Stockfish16std_aligned_freeEPv
	nop
.L1579:
	addq	$32, %rsp
	popq	%rbx
	ret
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA5426:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5426-.LLSDACSB5426
.LLSDACSB5426:
	.uleb128 .LEHB92-.LFB5426
	.uleb128 .LEHE92-.LEHB92
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB93-.LFB5426
	.uleb128 .LEHE93-.LEHB93
	.uleb128 0
	.uleb128 0
.LLSDACSE5426:
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE10initializeEv,"x"
	.linkonce discard
	.seh_endproc
	.section	.text$_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE11read_headerERSiPjPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE11read_headerERSiPjPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	.def	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE11read_headerERSiPjPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE11read_headerERSiPjPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE11read_headerERSiPjPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
.LFB5454:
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
	.seh_endprologue
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movq	%rdx, %rbx
	leaq	44(%rsp), %rdi
	movq	%r8, %rbp
	movq	%r9, %r12
	movl	$4, %r8d
	movq	%rdi, %rdx
	movq	%rbx, %rcx
	je	.L1581
	call	_ZNSi4readEPcx
	movl	44(%rsp), %esi
.L1582:
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movl	$4, %r8d
	movq	%rdi, %rdx
	movq	%rbx, %rcx
	je	.L1583
	call	_ZNSi4readEPcx
	movl	44(%rsp), %eax
.L1584:
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movl	%eax, 0(%rbp)
	movq	%rdi, %rdx
	movq	%rbx, %rcx
	movl	$4, %r8d
	je	.L1585
	call	_ZNSi4readEPcx
	movl	44(%rsp), %r8d
.L1586:
	movq	(%rbx), %rax
	movq	-24(%rax), %rax
	testb	$5, 32(%rbx,%rax)
	jne	.L1588
	cmpl	$2062757664, %esi
	je	.L1589
.L1588:
	xorl	%eax, %eax
	addq	$48, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	ret
	.p2align 4,,10
	.p2align 3
.L1585:
	call	_ZNSi4readEPcx
	movzbl	47(%rsp), %r8d
	movzbl	46(%rsp), %eax
	sall	$8, %r8d
	orl	%eax, %r8d
	movzbl	45(%rsp), %eax
	sall	$8, %r8d
	orl	%eax, %r8d
	movzbl	44(%rsp), %eax
	sall	$8, %r8d
	orl	%eax, %r8d
	jmp	.L1586
	.p2align 4,,10
	.p2align 3
.L1583:
	call	_ZNSi4readEPcx
	movzbl	47(%rsp), %eax
	movzbl	46(%rsp), %edx
	sall	$8, %eax
	orl	%edx, %eax
	movzbl	45(%rsp), %edx
	sall	$8, %eax
	orl	%edx, %eax
	movzbl	44(%rsp), %edx
	sall	$8, %eax
	orl	%edx, %eax
	jmp	.L1584
	.p2align 4,,10
	.p2align 3
.L1581:
	call	_ZNSi4readEPcx
	movzbl	47(%rsp), %esi
	movzbl	46(%rsp), %eax
	sall	$8, %esi
	orl	%eax, %esi
	movzbl	45(%rsp), %eax
	sall	$8, %esi
	orl	%eax, %esi
	movzbl	44(%rsp), %eax
	sall	$8, %esi
	orl	%eax, %esi
	jmp	.L1582
	.p2align 4,,10
	.p2align 3
.L1589:
	movl	%r8d, %esi
	movq	%r12, %rcx
	xorl	%r8d, %r8d
	movq	%rsi, %rdx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6resizeEyc
	movq	(%r12), %rdx
	movq	%rsi, %r8
	movq	%rbx, %rcx
	call	_ZNSi4readEPcx
	movq	(%rbx), %rax
	movq	-24(%rax), %rax
	testb	$5, 32(%rbx,%rax)
	sete	%al
	addq	$48, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	ret
	.seh_endproc
	.section	.text$_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE12write_headerERSojRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE12write_headerERSojRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	.def	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE12write_headerERSojRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE12write_headerERSojRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE12write_headerERSojRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
.LFB5455:
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$48, %rsp
	.seh_stackalloc	48
	.seh_endprologue
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movl	$2062757664, 40(%rsp)
	movq	%rdx, %rbx
	movl	%r8d, %edi
	movq	%r9, %rsi
	jne	.L1597
	leaq	44(%rsp), %rdx
	movl	$4, %r8d
	movq	%rbx, %rcx
	movl	$2062757664, 44(%rsp)
	call	_ZNSo5writeEPKcx
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movl	%edi, 40(%rsp)
	jne	.L1598
.L1593:
	leaq	44(%rsp), %rdx
	movl	$4, %r8d
	movq	%rbx, %rcx
	movl	%edi, 44(%rsp)
	call	_ZNSo5writeEPKcx
.L1594:
	movq	8(%rsi), %rax
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movl	8(%rsi), %edx
	movl	%eax, 40(%rsp)
	jne	.L1599
	movl	%edx, 44(%rsp)
	movl	$4, %r8d
	leaq	44(%rsp), %rdx
	movq	%rbx, %rcx
	call	_ZNSo5writeEPKcx
.L1596:
	movq	(%rsi), %rdx
	movq	8(%rsi), %r8
	movq	%rbx, %rcx
	call	_ZNSo5writeEPKcx
	movq	(%rbx), %rax
	movq	-24(%rax), %rax
	testb	$5, 32(%rbx,%rax)
	sete	%al
	addq	$48, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	ret
	.p2align 4,,10
	.p2align 3
.L1597:
	leaq	40(%rsp), %rdx
	movl	$4, %r8d
	movq	%rbx, %rcx
	call	_ZNSo5writeEPKcx
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movl	%edi, 40(%rsp)
	je	.L1593
.L1598:
	leaq	40(%rsp), %rdx
	movl	$4, %r8d
	movq	%rbx, %rcx
	call	_ZNSo5writeEPKcx
	jmp	.L1594
	.p2align 4,,10
	.p2align 3
.L1599:
	leaq	40(%rsp), %rdx
	movl	$4, %r8d
	movq	%rbx, %rcx
	call	_ZNSo5writeEPKcx
	jmp	.L1596
	.seh_endproc
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEEC2ENS1_8EvalFileENS1_16EmbeddedNNUETypeE,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEEC2ENS1_8EvalFileENS1_16EmbeddedNNUETypeE
	.def	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEEC2ENS1_8EvalFileENS1_16EmbeddedNNUETypeE;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEEC2ENS1_8EvalFileENS1_16EmbeddedNNUETypeE
_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEEC2ENS1_8EvalFileENS1_16EmbeddedNNUETypeE:
.LFB5459:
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
	subq	$80, %rsp
	.seh_stackalloc	80
	.seh_endprologue
	vpxor	%xmm0, %xmm0, %xmm0
	vmovdqu	%xmm0, (%rcx)
	movq	%rdx, %rsi
	movq	8(%rdx), %rdx
	movq	%rcx, %rbx
	leaq	16(%rcx), %rbp
	leaq	32(%rcx), %rcx
	movl	%r8d, %edi
	movq	%rcx, 16(%rbx)
	movq	(%rsi), %r12
	movq	%rdx, 56(%rsp)
	cmpq	$15, %rdx
	ja	.L1601
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L1602
.L1603:
	movq	%r12, %rdx
	call	memcpy
	movq	56(%rsp), %rax
.L1605:
	movq	%rax, 24(%rbx)
	movq	40(%rsi), %rdx
	leaq	64(%rbx), %rcx
	leaq	48(%rbx), %r12
	movq	%rcx, 48(%rbx)
	movq	32(%rsi), %r9
	movq	%rdx, 64(%rsp)
	cmpq	$15, %rdx
	ja	.L1606
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L1607
.L1608:
	movq	%r9, %rdx
	call	memcpy
	movq	64(%rsp), %rax
.L1610:
	movq	%rax, 56(%rbx)
	movq	72(%rsi), %rdx
	leaq	96(%rbx), %rcx
	movq	%rcx, 80(%rbx)
	movq	64(%rsi), %rsi
	movq	%rdx, 72(%rsp)
	cmpq	$15, %rdx
	ja	.L1611
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L1612
.L1613:
	movq	%rsi, %rdx
	call	memcpy
	movq	72(%rsp), %rax
.L1615:
	movq	%rax, 88(%rbx)
	movl	%edi, 112(%rbx)
	addq	$80, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	ret
	.p2align 4,,10
	.p2align 3
.L1602:
	movzbl	(%r12), %eax
	movb	%al, (%rcx)
	movq	56(%rsp), %rax
	jmp	.L1605
	.p2align 4,,10
	.p2align 3
.L1612:
	movzbl	(%rsi), %eax
	movb	%al, (%rcx)
	movq	72(%rsp), %rax
	jmp	.L1615
	.p2align 4,,10
	.p2align 3
.L1607:
	movzbl	(%r9), %eax
	movb	%al, (%rcx)
	movq	64(%rsp), %rax
	jmp	.L1610
	.p2align 4,,10
	.p2align 3
.L1606:
	leaq	64(%rsp), %rdx
	xorl	%r8d, %r8d
	movq	%r12, %rcx
	movq	%r9, 40(%rsp)
.LEHB94:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE94:
	movq	%rax, 48(%rbx)
	movq	%rax, %rcx
	movq	64(%rsp), %rax
	movq	40(%rsp), %r9
	testq	%rax, %rax
	movq	%rax, 64(%rbx)
	leaq	1(%rax), %r8
	je	.L1607
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L1610
	jmp	.L1608
	.p2align 4,,10
	.p2align 3
.L1601:
	leaq	56(%rsp), %rdx
	xorl	%r8d, %r8d
	movq	%rbp, %rcx
.LEHB95:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE95:
	movq	%rax, 16(%rbx)
	movq	%rax, %rcx
	movq	56(%rsp), %rax
	movq	%rax, 32(%rbx)
	leaq	1(%rax), %r8
	testq	%rax, %rax
	je	.L1602
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L1605
	jmp	.L1603
	.p2align 4,,10
	.p2align 3
.L1611:
	leaq	72(%rsp), %rdx
	xorl	%r8d, %r8d
	leaq	80(%rbx), %rcx
.LEHB96:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE96:
	movq	%rax, 80(%rbx)
	movq	%rax, %rcx
	movq	72(%rsp), %rax
	movq	%rax, 96(%rbx)
	leaq	1(%rax), %r8
	testq	%rax, %rax
	je	.L1612
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L1615
	jmp	.L1613
.L1625:
	movq	%rax, %rsi
	vzeroupper
.L1617:
	movq	%rbp, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1618:
	movq	8(%rbx), %rax
	testq	%rax, %rax
	je	.L1619
	leaq	-64(%rax), %rcx
	call	_ZN9Stockfish16std_aligned_freeEPv
.L1619:
	movq	(%rbx), %rcx
	testq	%rcx, %rcx
	je	.L1620
	call	_ZN9Stockfish24aligned_large_pages_freeEPv
.L1620:
	movq	%rsi, %rcx
.LEHB97:
	call	_Unwind_Resume
.LEHE97:
.L1624:
	movq	%rax, %rsi
	vzeroupper
	jmp	.L1618
.L1626:
	movq	%r12, %rcx
	movq	%rax, %rsi
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1617
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA5459:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5459-.LLSDACSB5459
.LLSDACSB5459:
	.uleb128 .LEHB94-.LFB5459
	.uleb128 .LEHE94-.LEHB94
	.uleb128 .L1625-.LFB5459
	.uleb128 0
	.uleb128 .LEHB95-.LFB5459
	.uleb128 .LEHE95-.LEHB95
	.uleb128 .L1624-.LFB5459
	.uleb128 0
	.uleb128 .LEHB96-.LFB5459
	.uleb128 .LEHE96-.LEHB96
	.uleb128 .L1626-.LFB5459
	.uleb128 0
	.uleb128 .LEHB97-.LFB5459
	.uleb128 .LEHE97-.LEHB97
	.uleb128 0
	.uleb128 0
.LLSDACSE5459:
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEEC2ENS1_8EvalFileENS1_16EmbeddedNNUETypeE,"x"
	.linkonce discard
	.seh_endproc
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEEC1ENS1_8EvalFileENS1_16EmbeddedNNUETypeE,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEEC1ENS1_8EvalFileENS1_16EmbeddedNNUETypeE
	.def	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEEC1ENS1_8EvalFileENS1_16EmbeddedNNUETypeE;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEEC1ENS1_8EvalFileENS1_16EmbeddedNNUETypeE
_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEEC1ENS1_8EvalFileENS1_16EmbeddedNNUETypeE:
.LFB5460:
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
	subq	$80, %rsp
	.seh_stackalloc	80
	.seh_endprologue
	vpxor	%xmm0, %xmm0, %xmm0
	vmovdqu	%xmm0, (%rcx)
	movq	%rdx, %rsi
	movq	8(%rdx), %rdx
	movq	%rcx, %rbx
	leaq	16(%rcx), %rbp
	leaq	32(%rcx), %rcx
	movl	%r8d, %edi
	movq	%rcx, 16(%rbx)
	movq	(%rsi), %r12
	movq	%rdx, 56(%rsp)
	cmpq	$15, %rdx
	ja	.L1648
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L1649
.L1650:
	movq	%r12, %rdx
	call	memcpy
	movq	56(%rsp), %rax
.L1652:
	movq	%rax, 24(%rbx)
	movq	40(%rsi), %rdx
	leaq	64(%rbx), %rcx
	leaq	48(%rbx), %r12
	movq	%rcx, 48(%rbx)
	movq	32(%rsi), %r9
	movq	%rdx, 64(%rsp)
	cmpq	$15, %rdx
	ja	.L1653
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L1654
.L1655:
	movq	%r9, %rdx
	call	memcpy
	movq	64(%rsp), %rax
.L1657:
	movq	%rax, 56(%rbx)
	movq	72(%rsi), %rdx
	leaq	96(%rbx), %rcx
	movq	%rcx, 80(%rbx)
	movq	64(%rsi), %rsi
	movq	%rdx, 72(%rsp)
	cmpq	$15, %rdx
	ja	.L1658
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L1659
.L1660:
	movq	%rsi, %rdx
	call	memcpy
	movq	72(%rsp), %rax
.L1662:
	movq	%rax, 88(%rbx)
	movl	%edi, 112(%rbx)
	addq	$80, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	ret
	.p2align 4,,10
	.p2align 3
.L1649:
	movzbl	(%r12), %eax
	movb	%al, (%rcx)
	movq	56(%rsp), %rax
	jmp	.L1652
	.p2align 4,,10
	.p2align 3
.L1659:
	movzbl	(%rsi), %eax
	movb	%al, (%rcx)
	movq	72(%rsp), %rax
	jmp	.L1662
	.p2align 4,,10
	.p2align 3
.L1654:
	movzbl	(%r9), %eax
	movb	%al, (%rcx)
	movq	64(%rsp), %rax
	jmp	.L1657
	.p2align 4,,10
	.p2align 3
.L1653:
	leaq	64(%rsp), %rdx
	xorl	%r8d, %r8d
	movq	%r12, %rcx
	movq	%r9, 40(%rsp)
.LEHB98:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE98:
	movq	%rax, 48(%rbx)
	movq	%rax, %rcx
	movq	64(%rsp), %rax
	movq	40(%rsp), %r9
	testq	%rax, %rax
	movq	%rax, 64(%rbx)
	leaq	1(%rax), %r8
	je	.L1654
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L1657
	jmp	.L1655
	.p2align 4,,10
	.p2align 3
.L1648:
	leaq	56(%rsp), %rdx
	xorl	%r8d, %r8d
	movq	%rbp, %rcx
.LEHB99:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE99:
	movq	%rax, 16(%rbx)
	movq	%rax, %rcx
	movq	56(%rsp), %rax
	movq	%rax, 32(%rbx)
	leaq	1(%rax), %r8
	testq	%rax, %rax
	je	.L1649
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L1652
	jmp	.L1650
	.p2align 4,,10
	.p2align 3
.L1658:
	leaq	72(%rsp), %rdx
	xorl	%r8d, %r8d
	leaq	80(%rbx), %rcx
.LEHB100:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE100:
	movq	%rax, 80(%rbx)
	movq	%rax, %rcx
	movq	72(%rsp), %rax
	movq	%rax, 96(%rbx)
	leaq	1(%rax), %r8
	testq	%rax, %rax
	je	.L1659
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L1662
	jmp	.L1660
.L1672:
	movq	%rax, %rsi
	vzeroupper
.L1664:
	movq	%rbp, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1665:
	movq	8(%rbx), %rax
	testq	%rax, %rax
	je	.L1666
	leaq	-64(%rax), %rcx
	call	_ZN9Stockfish16std_aligned_freeEPv
.L1666:
	movq	(%rbx), %rcx
	testq	%rcx, %rcx
	je	.L1667
	call	_ZN9Stockfish24aligned_large_pages_freeEPv
.L1667:
	movq	%rsi, %rcx
.LEHB101:
	call	_Unwind_Resume
.LEHE101:
.L1671:
	movq	%rax, %rsi
	vzeroupper
	jmp	.L1665
.L1673:
	movq	%r12, %rcx
	movq	%rax, %rsi
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1664
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA5460:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5460-.LLSDACSB5460
.LLSDACSB5460:
	.uleb128 .LEHB98-.LFB5460
	.uleb128 .LEHE98-.LEHB98
	.uleb128 .L1672-.LFB5460
	.uleb128 0
	.uleb128 .LEHB99-.LFB5460
	.uleb128 .LEHE99-.LEHB99
	.uleb128 .L1671-.LFB5460
	.uleb128 0
	.uleb128 .LEHB100-.LFB5460
	.uleb128 .LEHE100-.LEHB100
	.uleb128 .L1673-.LFB5460
	.uleb128 0
	.uleb128 .LEHB101-.LFB5460
	.uleb128 .LEHE101-.LEHB101
	.uleb128 0
	.uleb128 0
.LLSDACSE5460:
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEEC1ENS1_8EvalFileENS1_16EmbeddedNNUETypeE,"x"
	.linkonce discard
	.seh_endproc
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEEC2ERKS8_,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEEC2ERKS8_
	.def	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEEC2ERKS8_;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEEC2ERKS8_
_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEEC2ERKS8_:
.LFB5466:
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$88, %rsp
	.seh_stackalloc	88
	.seh_endprologue
	vpxor	%xmm0, %xmm0, %xmm0
	vmovdqu	%xmm0, (%rcx)
	movq	%rdx, %rsi
	movq	24(%rdx), %rdx
	movq	%rcx, %rbx
	leaq	16(%rcx), %rdi
	leaq	32(%rcx), %rcx
	movq	%rcx, 16(%rbx)
	movq	16(%rsi), %rbp
	movq	%rdx, 56(%rsp)
	cmpq	$15, %rdx
	ja	.L1695
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L1696
.L1697:
	movq	%rbp, %rdx
	call	memcpy
	movq	56(%rsp), %rax
.L1699:
	movq	%rax, 24(%rbx)
	movq	56(%rsi), %rdx
	leaq	64(%rbx), %rcx
	leaq	48(%rbx), %rbp
	movq	%rcx, 48(%rbx)
	movq	48(%rsi), %r9
	movq	%rdx, 64(%rsp)
	cmpq	$15, %rdx
	ja	.L1700
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L1701
.L1702:
	movq	%r9, %rdx
	call	memcpy
	movq	64(%rsp), %rax
.L1704:
	movq	%rax, 56(%rbx)
	movq	88(%rsi), %rdx
	leaq	96(%rbx), %rcx
	movq	%rcx, 80(%rbx)
	movq	80(%rsi), %r9
	movq	%rdx, 72(%rsp)
	cmpq	$15, %rdx
	ja	.L1705
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L1706
.L1707:
	movq	%r9, %rdx
	call	memcpy
	movq	72(%rsp), %rax
.L1709:
	movq	%rax, 88(%rbx)
	movq	(%rsi), %rbp
	movl	112(%rsi), %eax
	movl	%eax, 112(%rbx)
	testq	%rbp, %rbp
	je	.L1711
	movl	$6488320, %ecx
.LEHB102:
	call	_ZN9Stockfish25aligned_large_pages_allocEy
.LEHE102:
	movq	%rax, %rcx
	movl	$6488320, %r8d
	movq	%rbp, %rdx
	call	memcpy
	movq	%rax, %rcx
	movq	(%rbx), %rax
	movq	%rcx, (%rbx)
	testq	%rax, %rax
	je	.L1711
	movq	%rax, %rcx
	call	_ZN9Stockfish24aligned_large_pages_freeEPv
.L1711:
	movl	$28224, %edx
	movl	$64, %ecx
.LEHB103:
	call	_ZN9Stockfish17std_aligned_allocEyy
.LEHE103:
	movq	$8, (%rax)
	leaq	64(%rax), %rcx
	movl	$28160, %r8d
	xorl	%edx, %edx
	call	memset
	movq	8(%rbx), %rcx
	movq	%rax, 8(%rbx)
	testq	%rcx, %rcx
	je	.L1716
	subq	$64, %rcx
	call	_ZN9Stockfish16std_aligned_freeEPv
.L1716:
	movq	8(%rsi), %rax
	testq	%rax, %rax
	je	.L1753
	movq	8(%rbx), %rdx
	movl	$440, %ecx
	movq	%rax, %rsi
	movq	%rdx, %rdi
	rep movsq
	leaq	3520(%rdx), %rdi
	leaq	3520(%rax), %rsi
	movl	$440, %ecx
	rep movsq
	leaq	7040(%rdx), %rdi
	leaq	7040(%rax), %rsi
	movl	$440, %ecx
	rep movsq
	leaq	10560(%rdx), %rdi
	leaq	10560(%rax), %rsi
	movl	$440, %ecx
	rep movsq
	leaq	14080(%rdx), %rdi
	leaq	14080(%rax), %rsi
	movl	$440, %ecx
	rep movsq
	leaq	17600(%rdx), %rdi
	leaq	17600(%rax), %rsi
	movl	$440, %ecx
	rep movsq
	leaq	21120(%rdx), %rdi
	leaq	21120(%rax), %rsi
	movl	$440, %ecx
	rep movsq
	leaq	24640(%rdx), %rdi
	leaq	24640(%rax), %rsi
	movl	$440, %ecx
	rep movsq
.L1753:
	addq	$88, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	ret
	.p2align 4,,10
	.p2align 3
.L1696:
	movzbl	0(%rbp), %eax
	movb	%al, (%rcx)
	movq	56(%rsp), %rax
	jmp	.L1699
	.p2align 4,,10
	.p2align 3
.L1706:
	movzbl	(%r9), %eax
	movb	%al, (%rcx)
	movq	72(%rsp), %rax
	jmp	.L1709
	.p2align 4,,10
	.p2align 3
.L1701:
	movzbl	(%r9), %eax
	movb	%al, (%rcx)
	movq	64(%rsp), %rax
	jmp	.L1704
	.p2align 4,,10
	.p2align 3
.L1700:
	leaq	64(%rsp), %rdx
	xorl	%r8d, %r8d
	movq	%rbp, %rcx
	movq	%r9, 40(%rsp)
.LEHB104:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE104:
	movq	%rax, 48(%rbx)
	movq	%rax, %rcx
	movq	64(%rsp), %rax
	movq	40(%rsp), %r9
	testq	%rax, %rax
	movq	%rax, 64(%rbx)
	leaq	1(%rax), %r8
	je	.L1701
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L1704
	jmp	.L1702
	.p2align 4,,10
	.p2align 3
.L1695:
	leaq	56(%rsp), %rdx
	xorl	%r8d, %r8d
	movq	%rdi, %rcx
.LEHB105:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE105:
	movq	%rax, 16(%rbx)
	movq	%rax, %rcx
	movq	56(%rsp), %rax
	movq	%rax, 32(%rbx)
	leaq	1(%rax), %r8
	testq	%rax, %rax
	je	.L1696
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L1699
	jmp	.L1697
	.p2align 4,,10
	.p2align 3
.L1705:
	leaq	72(%rsp), %rdx
	xorl	%r8d, %r8d
	leaq	80(%rbx), %rcx
	movq	%r9, 40(%rsp)
.LEHB106:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE106:
	movq	%rax, 80(%rbx)
	movq	%rax, %rcx
	movq	72(%rsp), %rax
	movq	40(%rsp), %r9
	testq	%rax, %rax
	movq	%rax, 96(%rbx)
	leaq	1(%rax), %r8
	je	.L1706
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L1709
	jmp	.L1707
.L1726:
	movq	%rdi, %rcx
	movq	%rax, %rsi
	vzeroupper
	call	_ZN9Stockfish4Eval4NNUE8EvalFileD1Ev
.L1714:
	movq	8(%rbx), %rax
	testq	%rax, %rax
	je	.L1720
	leaq	-64(%rax), %rcx
	call	_ZN9Stockfish16std_aligned_freeEPv
.L1720:
	movq	(%rbx), %rcx
	testq	%rcx, %rcx
	je	.L1721
	call	_ZN9Stockfish24aligned_large_pages_freeEPv
.L1721:
	movq	%rsi, %rcx
.LEHB107:
	call	_Unwind_Resume
.LEHE107:
.L1727:
	movq	%rax, %rsi
	vzeroupper
.L1713:
	movq	%rdi, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1714
.L1725:
	movq	%rax, %rsi
	vzeroupper
	jmp	.L1714
.L1728:
	movq	%rbp, %rcx
	movq	%rax, %rsi
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1713
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA5466:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5466-.LLSDACSB5466
.LLSDACSB5466:
	.uleb128 .LEHB102-.LFB5466
	.uleb128 .LEHE102-.LEHB102
	.uleb128 .L1726-.LFB5466
	.uleb128 0
	.uleb128 .LEHB103-.LFB5466
	.uleb128 .LEHE103-.LEHB103
	.uleb128 .L1726-.LFB5466
	.uleb128 0
	.uleb128 .LEHB104-.LFB5466
	.uleb128 .LEHE104-.LEHB104
	.uleb128 .L1727-.LFB5466
	.uleb128 0
	.uleb128 .LEHB105-.LFB5466
	.uleb128 .LEHE105-.LEHB105
	.uleb128 .L1725-.LFB5466
	.uleb128 0
	.uleb128 .LEHB106-.LFB5466
	.uleb128 .LEHE106-.LEHB106
	.uleb128 .L1728-.LFB5466
	.uleb128 0
	.uleb128 .LEHB107-.LFB5466
	.uleb128 .LEHE107-.LEHB107
	.uleb128 0
	.uleb128 0
.LLSDACSE5466:
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEEC2ERKS8_,"x"
	.linkonce discard
	.seh_endproc
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEEC1ERKS8_,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEEC1ERKS8_
	.def	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEEC1ERKS8_;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEEC1ERKS8_
_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEEC1ERKS8_:
.LFB5467:
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$88, %rsp
	.seh_stackalloc	88
	.seh_endprologue
	vpxor	%xmm0, %xmm0, %xmm0
	vmovdqu	%xmm0, (%rcx)
	movq	%rdx, %rsi
	movq	24(%rdx), %rdx
	movq	%rcx, %rbx
	leaq	16(%rcx), %rdi
	leaq	32(%rcx), %rcx
	movq	%rcx, 16(%rbx)
	movq	16(%rsi), %rbp
	movq	%rdx, 56(%rsp)
	cmpq	$15, %rdx
	ja	.L1755
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L1756
.L1757:
	movq	%rbp, %rdx
	call	memcpy
	movq	56(%rsp), %rax
.L1759:
	movq	%rax, 24(%rbx)
	movq	56(%rsi), %rdx
	leaq	64(%rbx), %rcx
	leaq	48(%rbx), %rbp
	movq	%rcx, 48(%rbx)
	movq	48(%rsi), %r9
	movq	%rdx, 64(%rsp)
	cmpq	$15, %rdx
	ja	.L1760
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L1761
.L1762:
	movq	%r9, %rdx
	call	memcpy
	movq	64(%rsp), %rax
.L1764:
	movq	%rax, 56(%rbx)
	movq	88(%rsi), %rdx
	leaq	96(%rbx), %rcx
	movq	%rcx, 80(%rbx)
	movq	80(%rsi), %r9
	movq	%rdx, 72(%rsp)
	cmpq	$15, %rdx
	ja	.L1765
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L1766
.L1767:
	movq	%r9, %rdx
	call	memcpy
	movq	72(%rsp), %rax
.L1769:
	movq	%rax, 88(%rbx)
	movq	(%rsi), %rbp
	movl	112(%rsi), %eax
	movl	%eax, 112(%rbx)
	testq	%rbp, %rbp
	je	.L1771
	movl	$6488320, %ecx
.LEHB108:
	call	_ZN9Stockfish25aligned_large_pages_allocEy
.LEHE108:
	movq	%rax, %rcx
	movl	$6488320, %r8d
	movq	%rbp, %rdx
	call	memcpy
	movq	%rax, %rcx
	movq	(%rbx), %rax
	movq	%rcx, (%rbx)
	testq	%rax, %rax
	je	.L1771
	movq	%rax, %rcx
	call	_ZN9Stockfish24aligned_large_pages_freeEPv
.L1771:
	movl	$28224, %edx
	movl	$64, %ecx
.LEHB109:
	call	_ZN9Stockfish17std_aligned_allocEyy
.LEHE109:
	movq	$8, (%rax)
	leaq	64(%rax), %rcx
	movl	$28160, %r8d
	xorl	%edx, %edx
	call	memset
	movq	8(%rbx), %rcx
	movq	%rax, 8(%rbx)
	testq	%rcx, %rcx
	je	.L1776
	subq	$64, %rcx
	call	_ZN9Stockfish16std_aligned_freeEPv
.L1776:
	movq	8(%rsi), %rax
	testq	%rax, %rax
	je	.L1813
	movq	8(%rbx), %rdx
	movl	$440, %ecx
	movq	%rax, %rsi
	movq	%rdx, %rdi
	rep movsq
	leaq	3520(%rdx), %rdi
	leaq	3520(%rax), %rsi
	movl	$440, %ecx
	rep movsq
	leaq	7040(%rdx), %rdi
	leaq	7040(%rax), %rsi
	movl	$440, %ecx
	rep movsq
	leaq	10560(%rdx), %rdi
	leaq	10560(%rax), %rsi
	movl	$440, %ecx
	rep movsq
	leaq	14080(%rdx), %rdi
	leaq	14080(%rax), %rsi
	movl	$440, %ecx
	rep movsq
	leaq	17600(%rdx), %rdi
	leaq	17600(%rax), %rsi
	movl	$440, %ecx
	rep movsq
	leaq	21120(%rdx), %rdi
	leaq	21120(%rax), %rsi
	movl	$440, %ecx
	rep movsq
	leaq	24640(%rdx), %rdi
	leaq	24640(%rax), %rsi
	movl	$440, %ecx
	rep movsq
.L1813:
	addq	$88, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	ret
	.p2align 4,,10
	.p2align 3
.L1756:
	movzbl	0(%rbp), %eax
	movb	%al, (%rcx)
	movq	56(%rsp), %rax
	jmp	.L1759
	.p2align 4,,10
	.p2align 3
.L1766:
	movzbl	(%r9), %eax
	movb	%al, (%rcx)
	movq	72(%rsp), %rax
	jmp	.L1769
	.p2align 4,,10
	.p2align 3
.L1761:
	movzbl	(%r9), %eax
	movb	%al, (%rcx)
	movq	64(%rsp), %rax
	jmp	.L1764
	.p2align 4,,10
	.p2align 3
.L1760:
	leaq	64(%rsp), %rdx
	xorl	%r8d, %r8d
	movq	%rbp, %rcx
	movq	%r9, 40(%rsp)
.LEHB110:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE110:
	movq	%rax, 48(%rbx)
	movq	%rax, %rcx
	movq	64(%rsp), %rax
	movq	40(%rsp), %r9
	testq	%rax, %rax
	movq	%rax, 64(%rbx)
	leaq	1(%rax), %r8
	je	.L1761
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L1764
	jmp	.L1762
	.p2align 4,,10
	.p2align 3
.L1755:
	leaq	56(%rsp), %rdx
	xorl	%r8d, %r8d
	movq	%rdi, %rcx
.LEHB111:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE111:
	movq	%rax, 16(%rbx)
	movq	%rax, %rcx
	movq	56(%rsp), %rax
	movq	%rax, 32(%rbx)
	leaq	1(%rax), %r8
	testq	%rax, %rax
	je	.L1756
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L1759
	jmp	.L1757
	.p2align 4,,10
	.p2align 3
.L1765:
	leaq	72(%rsp), %rdx
	xorl	%r8d, %r8d
	leaq	80(%rbx), %rcx
	movq	%r9, 40(%rsp)
.LEHB112:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE112:
	movq	%rax, 80(%rbx)
	movq	%rax, %rcx
	movq	72(%rsp), %rax
	movq	40(%rsp), %r9
	testq	%rax, %rax
	movq	%rax, 96(%rbx)
	leaq	1(%rax), %r8
	je	.L1766
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L1769
	jmp	.L1767
.L1786:
	movq	%rdi, %rcx
	movq	%rax, %rsi
	vzeroupper
	call	_ZN9Stockfish4Eval4NNUE8EvalFileD1Ev
.L1774:
	movq	8(%rbx), %rax
	testq	%rax, %rax
	je	.L1780
	leaq	-64(%rax), %rcx
	call	_ZN9Stockfish16std_aligned_freeEPv
.L1780:
	movq	(%rbx), %rcx
	testq	%rcx, %rcx
	je	.L1781
	call	_ZN9Stockfish24aligned_large_pages_freeEPv
.L1781:
	movq	%rsi, %rcx
.LEHB113:
	call	_Unwind_Resume
.LEHE113:
.L1787:
	movq	%rax, %rsi
	vzeroupper
.L1773:
	movq	%rdi, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1774
.L1785:
	movq	%rax, %rsi
	vzeroupper
	jmp	.L1774
.L1788:
	movq	%rbp, %rcx
	movq	%rax, %rsi
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1773
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA5467:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5467-.LLSDACSB5467
.LLSDACSB5467:
	.uleb128 .LEHB108-.LFB5467
	.uleb128 .LEHE108-.LEHB108
	.uleb128 .L1786-.LFB5467
	.uleb128 0
	.uleb128 .LEHB109-.LFB5467
	.uleb128 .LEHE109-.LEHB109
	.uleb128 .L1786-.LFB5467
	.uleb128 0
	.uleb128 .LEHB110-.LFB5467
	.uleb128 .LEHE110-.LEHB110
	.uleb128 .L1787-.LFB5467
	.uleb128 0
	.uleb128 .LEHB111-.LFB5467
	.uleb128 .LEHE111-.LEHB111
	.uleb128 .L1785-.LFB5467
	.uleb128 0
	.uleb128 .LEHB112-.LFB5467
	.uleb128 .LEHE112-.LEHB112
	.uleb128 .L1788-.LFB5467
	.uleb128 0
	.uleb128 .LEHB113-.LFB5467
	.uleb128 .LEHE113-.LEHB113
	.uleb128 0
	.uleb128 0
.LLSDACSE5467:
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEEC1ERKS8_,"x"
	.linkonce discard
	.seh_endproc
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEEaSERKS8_,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEEaSERKS8_
	.def	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEEaSERKS8_;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEEaSERKS8_
_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEEaSERKS8_:
.LFB5468:
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$48, %rsp
	.seh_stackalloc	48
	.seh_endprologue
	movq	%rdx, %rsi
	movq	%rcx, %rbx
	leaq	16(%rdx), %rdx
	leaq	16(%rcx), %rcx
.LEHB114:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
	leaq	48(%rsi), %rdx
	leaq	48(%rbx), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
	leaq	80(%rsi), %rdx
	leaq	80(%rbx), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
	movl	112(%rsi), %eax
	movq	(%rsi), %rdx
	movl	%eax, 112(%rbx)
	testq	%rdx, %rdx
	je	.L1816
	movl	$6488320, %ecx
	movq	%rdx, 40(%rsp)
	call	_ZN9Stockfish25aligned_large_pages_allocEy
.LEHE114:
	movq	40(%rsp), %rdx
	movl	$6488320, %r8d
	movq	%rax, %rcx
	call	memcpy
	movq	%rax, %rcx
	movq	(%rbx), %rax
	movq	%rcx, (%rbx)
	testq	%rax, %rax
	je	.L1816
	movq	%rax, %rcx
	call	_ZN9Stockfish24aligned_large_pages_freeEPv
.L1816:
	movl	$28224, %edx
	movl	$64, %ecx
.LEHB115:
	call	_ZN9Stockfish17std_aligned_allocEyy
.LEHE115:
	movl	$28160, %r8d
	xorl	%edx, %edx
	movq	$8, (%rax)
	leaq	64(%rax), %rcx
	call	memset
	movq	8(%rbx), %rcx
	movq	%rax, 8(%rbx)
	testq	%rcx, %rcx
	je	.L1818
	subq	$64, %rcx
	call	_ZN9Stockfish16std_aligned_freeEPv
.L1818:
	movq	8(%rsi), %rax
	testq	%rax, %rax
	je	.L1819
	movq	8(%rbx), %rdx
	movl	$440, %ecx
	movq	%rax, %rsi
	movq	%rdx, %rdi
	rep movsq
	leaq	3520(%rax), %rsi
	movl	$440, %ecx
	leaq	3520(%rdx), %rdi
	rep movsq
	leaq	7040(%rax), %rsi
	movl	$440, %ecx
	leaq	7040(%rdx), %rdi
	rep movsq
	leaq	10560(%rax), %rsi
	movl	$440, %ecx
	leaq	10560(%rdx), %rdi
	rep movsq
	leaq	14080(%rax), %rsi
	movl	$440, %ecx
	leaq	14080(%rdx), %rdi
	rep movsq
	leaq	17600(%rax), %rsi
	movl	$440, %ecx
	leaq	17600(%rdx), %rdi
	rep movsq
	leaq	21120(%rax), %rsi
	movl	$440, %ecx
	leaq	21120(%rdx), %rdi
	rep movsq
	leaq	24640(%rax), %rsi
	movl	$440, %ecx
	leaq	24640(%rdx), %rdi
	rep movsq
.L1819:
	movq	%rbx, %rax
	addq	$48, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	ret
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA5468:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5468-.LLSDACSB5468
.LLSDACSB5468:
	.uleb128 .LEHB114-.LFB5468
	.uleb128 .LEHE114-.LEHB114
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB115-.LFB5468
	.uleb128 .LEHE115-.LEHB115
	.uleb128 0
	.uleb128 0
.LLSDACSE5468:
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEEaSERKS8_,"x"
	.linkonce discard
	.seh_endproc
	.section	.text$_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE8evaluateERKNS_8PositionERNS1_16AccumulatorStackEPNS1_17AccumulatorCaches5CacheILj128EEE,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE8evaluateERKNS_8PositionERNS1_16AccumulatorStackEPNS1_17AccumulatorCaches5CacheILj128EEE
	.def	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE8evaluateERKNS_8PositionERNS1_16AccumulatorStackEPNS1_17AccumulatorCaches5CacheILj128EEE;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE8evaluateERKNS_8PositionERNS1_16AccumulatorStackEPNS1_17AccumulatorCaches5CacheILj128EEE
_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE8evaluateERKNS_8PositionERNS1_16AccumulatorStackEPNS1_17AccumulatorCaches5CacheILj128EEE:
.LFB5471:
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
	subq	$296, %rsp
	.seh_stackalloc	296
	vmovups	%xmm6, 208(%rsp)
	.seh_savexmm	%xmm6, 208
	vmovups	%xmm7, 224(%rsp)
	.seh_savexmm	%xmm7, 224
	vmovups	%xmm8, 240(%rsp)
	.seh_savexmm	%xmm8, 240
	vmovups	%xmm9, 256(%rsp)
	.seh_savexmm	%xmm9, 256
	vmovups	%xmm10, 272(%rsp)
	.seh_savexmm	%xmm10, 272
	.seh_endprologue
	movq	.refptr.board(%rip), %r13
	movq	0(%r13), %rax
	vmovdqu	28(%rax), %xmm0
	vpaddd	44(%rax), %xmm0, %xmm0
	vpaddd	60(%rax), %xmm0, %xmm0
	movq	%rdx, %rdi
	movq	%r8, %rdx
	leaq	95(%rsp), %r8
	movq	%r9, %rbp
	vpsrldq	$8, %xmm0, %xmm1
	andq	$-64, %r8
	movq	384(%rsp), %r9
	movq	%rcx, %rbx
	vpaddd	%xmm1, %xmm0, %xmm0
	movq	%r8, %r12
	movq	(%rdi), %r8
	movq	%rbp, %rcx
	vpsrldq	$4, %xmm0, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vmovd	%xmm0, %eax
	leal	2(%rax), %esi
	subl	$1, %eax
	cmovs	%esi, %eax
	sarl	$2, %eax
	movl	%eax, %esi
	call	_ZN9Stockfish4Eval4NNUE16AccumulatorStack8evaluateILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEvRKNS_8PositionERKNS1_18FeatureTransformerIXT_EXT0_EEERNS1_17AccumulatorCaches5CacheIXT_EEE
	movq	%rbp, %rcx
	call	_ZNK9Stockfish4Eval4NNUE16AccumulatorStack6latestEv
	vpxor	%xmm0, %xmm0, %xmm0
	movq	%rax, %r8
	movq	0(%r13), %rax
	movslq	(%rax), %rdx
	movslq	%esi, %rax
	imulq	$3520, %rax, %rsi
	addq	8(%rdi), %rsi
	movl	%edx, %ecx
	leaq	(%rax,%rdx,8), %r10
	salq	$8, %rdx
	xorl	$1, %ecx
	movl	12928(%r8,%r10,4), %ebp
	movl	$16646398, %r10d
	movslq	%ecx, %rcx
	vmovd	%r10d, %xmm1
	leaq	(%rax,%rcx,8), %r9
	vpbroadcastd	%xmm1, %ymm1
	subl	12928(%r8,%r9,4), %ebp
	leaq	12416(%r8,%rdx), %r9
	leaq	12544(%r8,%rdx), %rdx
	vpmaxsw	(%r9), %ymm0, %ymm2
	vpmaxsw	(%rdx), %ymm0, %ymm3
	vpmaxsw	32(%rdx), %ymm0, %ymm4
	vpmaxsw	96(%rdx), %ymm0, %ymm5
	vpminsw	%ymm1, %ymm3, %ymm3
	vpminsw	%ymm1, %ymm2, %ymm2
	vpmullw	%ymm3, %ymm2, %ymm2
	vpmaxsw	32(%r9), %ymm0, %ymm3
	vpminsw	%ymm1, %ymm4, %ymm4
	vpminsw	%ymm1, %ymm5, %ymm5
	vpminsw	%ymm1, %ymm3, %ymm3
	vpmullw	%ymm4, %ymm3, %ymm4
	vpcmpeqd	%ymm3, %ymm3, %ymm3
	vpsrlw	$8, %ymm3, %ymm3
	vpsrlw	$9, %ymm2, %ymm2
	vpand	%ymm2, %ymm3, %ymm2
	vpsrlw	$9, %ymm4, %ymm4
	vpand	%ymm4, %ymm3, %ymm4
	vpackuswb	%ymm4, %ymm2, %ymm2
	vpmaxsw	64(%r9), %ymm0, %ymm4
	vpermq	$216, %ymm2, %ymm2
	vmovdqu	%ymm2, (%r12)
	vpmaxsw	64(%rdx), %ymm0, %ymm2
	vpminsw	%ymm1, %ymm4, %ymm4
	movq	%rcx, %rdx
	salq	$8, %rdx
	vpminsw	%ymm1, %ymm2, %ymm2
	leaq	12416(%r8,%rdx), %rcx
	vpmullw	%ymm4, %ymm2, %ymm2
	vpmaxsw	96(%r9), %ymm0, %ymm4
	leaq	12544(%r8,%rdx), %rdx
	vpminsw	%ymm1, %ymm4, %ymm4
	vpmullw	%ymm5, %ymm4, %ymm4
	vpmaxsw	32(%rcx), %ymm0, %ymm5
	vpsrlw	$9, %ymm2, %ymm2
	vpminsw	%ymm1, %ymm5, %ymm5
	vpand	%ymm2, %ymm3, %ymm2
	vpsrlw	$9, %ymm4, %ymm4
	vpand	%ymm4, %ymm3, %ymm4
	vpackuswb	%ymm4, %ymm2, %ymm2
	vpmaxsw	(%rcx), %ymm0, %ymm4
	vpermq	$216, %ymm2, %ymm2
	vmovdqu	%ymm2, 32(%r12)
	vpmaxsw	(%rdx), %ymm0, %ymm2
	vpminsw	%ymm1, %ymm4, %ymm4
	vpminsw	%ymm1, %ymm2, %ymm2
	vpmullw	%ymm4, %ymm2, %ymm2
	vpmaxsw	32(%rdx), %ymm0, %ymm4
	vpminsw	%ymm1, %ymm4, %ymm4
	vpmullw	%ymm5, %ymm4, %ymm4
	vpsrlw	$9, %ymm2, %ymm2
	vpand	%ymm2, %ymm3, %ymm2
	vpsrlw	$9, %ymm4, %ymm4
	vpand	%ymm4, %ymm3, %ymm4
	vpackuswb	%ymm4, %ymm2, %ymm2
	vpmaxsw	64(%rdx), %ymm0, %ymm4
	vpermq	$216, %ymm2, %ymm2
	vmovdqu	%ymm2, 64(%r12)
	vpmaxsw	64(%rcx), %ymm0, %ymm2
	vpminsw	%ymm1, %ymm4, %ymm4
	vpminsw	%ymm1, %ymm2, %ymm2
	vpmullw	%ymm4, %ymm2, %ymm2
	vpmaxsw	96(%rcx), %ymm0, %ymm4
	vpmaxsw	96(%rdx), %ymm0, %ymm0
	leaq	__emutls_v._ZGVZN9Stockfish4Eval4NNUE19NetworkArchitectureILj128ELi15ELi32EE9propagateEPKhE6buffer(%rip), %rcx
	vpminsw	%ymm1, %ymm4, %ymm4
	vpminsw	%ymm1, %ymm0, %ymm0
	vpmullw	%ymm0, %ymm4, %ymm1
	vpsrlw	$9, %ymm2, %ymm2
	vpand	%ymm2, %ymm3, %ymm0
	vpsrlw	$9, %ymm1, %ymm1
	vpand	%ymm1, %ymm3, %ymm3
	vpackuswb	%ymm3, %ymm0, %ymm0
	vpermq	$216, %ymm0, %ymm0
	vmovdqu	%ymm0, 96(%r12)
	vzeroupper
	call	__emutls_get_address
	leaq	__emutls_v._ZZN9Stockfish4Eval4NNUE19NetworkArchitectureILj128ELi15ELi32EE9propagateEPKhE6buffer(%rip), %rcx
	movq	%rax, %r13
	call	__emutls_get_address
	movq	%rax, %rdx
	cmpb	$0, 0(%r13)
	je	.L1855
.L1830:
	vmovdqu	(%rsi), %ymm0
	movq	%r12, %r8
	leaq	64(%rsi), %rcx
	leaq	128(%r12), %r10
	vmovdqu	%ymm0, (%rdx)
	vmovdqu	32(%rsi), %ymm0
	vmovdqu	%ymm0, 32(%rdx)
	jmp	.L1832
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L1831:
	addq	$1, %r8
	addq	$1, %rcx
	cmpq	%r8, %r10
	je	.L1856
.L1832:
	movzbl	(%r8), %eax
	testb	%al, %al
	je	.L1831
	movsbl	(%rcx), %r9d
	imull	%eax, %r9d
	addl	%r9d, (%rdx)
	movsbl	128(%rcx), %r9d
	imull	%eax, %r9d
	addl	%r9d, 4(%rdx)
	movsbl	256(%rcx), %r9d
	imull	%eax, %r9d
	addl	%r9d, 8(%rdx)
	movsbl	384(%rcx), %r9d
	imull	%eax, %r9d
	addl	%r9d, 12(%rdx)
	movsbl	512(%rcx), %r9d
	imull	%eax, %r9d
	addl	%r9d, 16(%rdx)
	movsbl	640(%rcx), %r9d
	imull	%eax, %r9d
	addl	%r9d, 20(%rdx)
	movsbl	768(%rcx), %r9d
	imull	%eax, %r9d
	addl	%r9d, 24(%rdx)
	movsbl	896(%rcx), %r9d
	imull	%eax, %r9d
	addl	%r9d, 28(%rdx)
	movsbl	1024(%rcx), %r9d
	imull	%eax, %r9d
	addl	%r9d, 32(%rdx)
	movsbl	1152(%rcx), %r9d
	imull	%eax, %r9d
	addl	%r9d, 36(%rdx)
	movsbl	1280(%rcx), %r9d
	imull	%eax, %r9d
	addl	%r9d, 40(%rdx)
	movsbl	1408(%rcx), %r9d
	imull	%eax, %r9d
	addl	%r9d, 44(%rdx)
	movsbl	1536(%rcx), %r9d
	imull	%eax, %r9d
	addl	%r9d, 48(%rdx)
	movsbl	1664(%rcx), %r9d
	imull	%eax, %r9d
	addl	%r9d, 52(%rdx)
	movsbl	1792(%rcx), %r9d
	imull	%eax, %r9d
	addl	%r9d, 56(%rdx)
	movsbl	1920(%rcx), %r9d
	imull	%r9d, %eax
	addl	%eax, 60(%rdx)
	addq	$1, %r8
	addq	$1, %rcx
	cmpq	%r8, %r10
	jne	.L1832
.L1856:
	vmovdqu	(%rdx), %xmm6
	movl	$127, %eax
	vmovdqu	16(%rdx), %xmm7
	xorl	%r11d, %r11d
	vmovq	%rax, %xmm8
	vmovdqu	32(%rdx), %xmm3
	vmovdqu	48(%rdx), %xmm4
	leaq	256(%rdx), %rdi
	vpunpckldq	%xmm6, %xmm6, %xmm0
	vpunpcklqdq	%xmm8, %xmm8, %xmm8
	leaq	384(%rdx), %r12
	vpmuldq	%xmm0, %xmm0, %xmm0
	vpsrlq	$19, %xmm0, %xmm1
	vpsrad	$19, %xmm0, %xmm0
	vpblendd	$5, %xmm1, %xmm0, %xmm0
	vpcmpgtq	%xmm8, %xmm0, %xmm1
	vpblendvb	%xmm1, %xmm8, %xmm0, %xmm1
	vpunpckhdq	%xmm6, %xmm6, %xmm0
	vpmuldq	%xmm0, %xmm0, %xmm0
	vpsrlq	$19, %xmm0, %xmm2
	vpsrad	$19, %xmm0, %xmm0
	vpblendd	$5, %xmm2, %xmm0, %xmm0
	vpcmpgtq	%xmm8, %xmm0, %xmm2
	vpblendvb	%xmm2, %xmm8, %xmm0, %xmm0
	vshufps	$136, %xmm0, %xmm1, %xmm1
	vpunpckldq	%xmm7, %xmm7, %xmm0
	vpmuldq	%xmm0, %xmm0, %xmm0
	vpsrlq	$19, %xmm0, %xmm2
	vpsrad	$19, %xmm0, %xmm0
	vpblendd	$5, %xmm2, %xmm0, %xmm0
	vpcmpgtq	%xmm8, %xmm0, %xmm2
	vpblendvb	%xmm2, %xmm8, %xmm0, %xmm2
	vpunpckhdq	%xmm7, %xmm7, %xmm0
	vpmuldq	%xmm0, %xmm0, %xmm0
	vpsrad	$6, %xmm7, %xmm7
	vpsrlq	$19, %xmm0, %xmm5
	vpsrad	$19, %xmm0, %xmm0
	vpblendd	$5, %xmm5, %xmm0, %xmm0
	vpcmpgtq	%xmm8, %xmm0, %xmm5
	vpblendvb	%xmm5, %xmm8, %xmm0, %xmm0
	vpxor	%xmm5, %xmm5, %xmm5
	vshufps	$136, %xmm0, %xmm2, %xmm2
	vpblendw	$85, %xmm1, %xmm5, %xmm0
	vpunpckldq	%xmm3, %xmm3, %xmm1
	vpblendw	$85, %xmm2, %xmm5, %xmm2
	vpmuldq	%xmm1, %xmm1, %xmm1
	vpackusdw	%xmm2, %xmm0, %xmm0
	vpsrlq	$19, %xmm1, %xmm2
	vpsrad	$19, %xmm1, %xmm1
	vpblendd	$5, %xmm2, %xmm1, %xmm1
	vpcmpgtq	%xmm8, %xmm1, %xmm2
	vpblendvb	%xmm2, %xmm8, %xmm1, %xmm1
	vpunpckhdq	%xmm3, %xmm3, %xmm2
	vpmuldq	%xmm2, %xmm2, %xmm2
	vpsrad	$6, %xmm3, %xmm3
	vpsrlq	$19, %xmm2, %xmm9
	vpsrad	$19, %xmm2, %xmm2
	vpblendd	$5, %xmm9, %xmm2, %xmm2
	vpcmpgtq	%xmm8, %xmm2, %xmm9
	vpblendvb	%xmm9, %xmm8, %xmm2, %xmm2
	vshufps	$136, %xmm2, %xmm1, %xmm1
	vpunpckldq	%xmm4, %xmm4, %xmm2
	vpblendw	$85, %xmm1, %xmm5, %xmm1
	vpmuldq	%xmm2, %xmm2, %xmm2
	vpsrlq	$19, %xmm2, %xmm9
	vpsrad	$19, %xmm2, %xmm2
	vpblendd	$5, %xmm9, %xmm2, %xmm2
	vpcmpgtq	%xmm8, %xmm2, %xmm9
	vpblendvb	%xmm9, %xmm8, %xmm2, %xmm2
	vpunpckhdq	%xmm4, %xmm4, %xmm9
	vpmuldq	%xmm9, %xmm9, %xmm9
	vpsrad	$6, %xmm4, %xmm4
	vpsrlq	$19, %xmm9, %xmm10
	vpsrad	$19, %xmm9, %xmm9
	vpblendd	$5, %xmm10, %xmm9, %xmm9
	vpcmpgtq	%xmm8, %xmm9, %xmm10
	vpblendvb	%xmm10, %xmm8, %xmm9, %xmm9
	vshufps	$136, %xmm9, %xmm2, %xmm2
	vpblendw	$85, %xmm2, %xmm5, %xmm2
	vpackusdw	%xmm2, %xmm1, %xmm1
	vpcmpeqd	%xmm2, %xmm2, %xmm2
	vpsrlw	$8, %xmm2, %xmm2
	vpand	%xmm1, %xmm2, %xmm1
	vpand	%xmm0, %xmm2, %xmm0
	vpackuswb	%xmm1, %xmm0, %xmm0
	vpcmpeqd	%xmm1, %xmm1, %xmm1
	vmovdqu	%xmm0, 128(%rdx)
	vpsrad	$6, %xmm6, %xmm0
	vpxor	%xmm6, %xmm6, %xmm6
	vpsrld	$25, %xmm1, %xmm1
	vpmaxsd	%xmm6, %xmm0, %xmm0
	vpmaxsd	%xmm6, %xmm7, %xmm7
	vpmaxsd	%xmm6, %xmm3, %xmm3
	vpmaxsd	%xmm6, %xmm4, %xmm4
	vpminsd	%xmm1, %xmm0, %xmm0
	vpminsd	%xmm1, %xmm7, %xmm7
	vpminsd	%xmm1, %xmm3, %xmm3
	vpminsd	%xmm1, %xmm4, %xmm4
	vpblendw	$85, %xmm0, %xmm5, %xmm0
	vpblendw	$85, %xmm7, %xmm5, %xmm7
	vpblendw	$85, %xmm3, %xmm5, %xmm3
	vpblendw	$85, %xmm4, %xmm5, %xmm5
	vpackusdw	%xmm7, %xmm0, %xmm0
	vpackusdw	%xmm5, %xmm3, %xmm1
	vpand	%xmm0, %xmm2, %xmm0
	vpand	%xmm1, %xmm2, %xmm2
	vpackuswb	%xmm2, %xmm0, %xmm0
	vmovdqu	%xmm0, 192(%rdx)
	movq	199(%rdx), %rax
	vmovq	%xmm0, 143(%rdx)
	movq	%rax, 150(%rdx)
	vmovdqu	2176(%rsi), %ymm0
	leaq	2304(%rsi), %rax
	vmovdqu	%ymm0, 256(%rdx)
	vmovdqu	2208(%rsi), %ymm0
	vmovdqu	%ymm0, 32(%rdi)
	vmovdqu	2240(%rsi), %ymm0
	vmovdqu	%ymm0, 64(%rdi)
	vmovdqu	2272(%rsi), %ymm0
	vmovdqu	%ymm0, 96(%rdi)
	vpcmpeqd	%ymm0, %ymm0, %ymm0
	vpsrlw	$8, %ymm0, %ymm0
	jmp	.L1834
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L1838:
	addq	$1, %r11
	addq	$1, %rax
	cmpq	$30, %r11
	je	.L1857
.L1834:
	movzbl	128(%rdx,%r11), %ecx
	testb	%cl, %cl
	je	.L1838
	cmpq	%rax, %r12
	jbe	.L1843
	leaq	993(%rax), %r8
	cmpq	%r8, %rdi
	jb	.L1836
.L1843:
	vpand	32(%rax), %ymm0, %ymm1
	vpand	(%rax), %ymm0, %ymm3
	vmovd	%ecx, %xmm2
	addq	$1, %r11
	vpand	96(%rax), %ymm0, %ymm4
	vpbroadcastw	%xmm2, %ymm2
	addq	$1, %rax
	vpackuswb	%ymm1, %ymm3, %ymm3
	vpand	63(%rax), %ymm0, %ymm1
	vpand	223(%rax), %ymm0, %ymm5
	vpermq	$216, %ymm3, %ymm3
	vpand	479(%rax), %ymm0, %ymm6
	vpackuswb	%ymm4, %ymm1, %ymm1
	vpand	%ymm3, %ymm0, %ymm3
	vpand	159(%rax), %ymm0, %ymm4
	vpermq	$216, %ymm1, %ymm1
	vpand	%ymm1, %ymm0, %ymm1
	vpackuswb	%ymm1, %ymm3, %ymm3
	vpand	127(%rax), %ymm0, %ymm1
	vpermq	$216, %ymm3, %ymm3
	vpackuswb	%ymm4, %ymm1, %ymm1
	vpand	191(%rax), %ymm0, %ymm4
	vpand	%ymm3, %ymm0, %ymm3
	vpermq	$216, %ymm1, %ymm1
	vpackuswb	%ymm5, %ymm4, %ymm4
	vpand	%ymm1, %ymm0, %ymm1
	vpand	351(%rax), %ymm0, %ymm5
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm4
	vpackuswb	%ymm4, %ymm1, %ymm1
	vpand	287(%rax), %ymm0, %ymm4
	vpermq	$216, %ymm1, %ymm1
	vpand	%ymm1, %ymm0, %ymm1
	vpackuswb	%ymm1, %ymm3, %ymm3
	vpand	255(%rax), %ymm0, %ymm1
	vpermq	$216, %ymm3, %ymm3
	vpackuswb	%ymm4, %ymm1, %ymm1
	vpand	319(%rax), %ymm0, %ymm4
	vpand	%ymm3, %ymm0, %ymm3
	vpermq	$216, %ymm1, %ymm1
	vpackuswb	%ymm5, %ymm4, %ymm4
	vpand	%ymm1, %ymm0, %ymm1
	vpand	415(%rax), %ymm0, %ymm5
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm4
	vpackuswb	%ymm4, %ymm1, %ymm1
	vpand	383(%rax), %ymm0, %ymm4
	vpermq	$216, %ymm1, %ymm1
	vpackuswb	%ymm5, %ymm4, %ymm4
	vpand	447(%rax), %ymm0, %ymm5
	vpand	%ymm1, %ymm0, %ymm1
	vpermq	$216, %ymm4, %ymm4
	vpackuswb	%ymm6, %ymm5, %ymm5
	vpand	%ymm4, %ymm0, %ymm4
	vpand	735(%rax), %ymm0, %ymm6
	vpermq	$216, %ymm5, %ymm5
	vpand	%ymm5, %ymm0, %ymm5
	vpackuswb	%ymm5, %ymm4, %ymm4
	vpand	607(%rax), %ymm0, %ymm5
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm4
	vpackuswb	%ymm4, %ymm1, %ymm1
	vpand	543(%rax), %ymm0, %ymm4
	vpermq	$216, %ymm1, %ymm1
	vpand	%ymm1, %ymm0, %ymm1
	vpackuswb	%ymm1, %ymm3, %ymm1
	vpand	511(%rax), %ymm0, %ymm3
	vpermq	$216, %ymm1, %ymm1
	vpackuswb	%ymm4, %ymm3, %ymm3
	vpand	575(%rax), %ymm0, %ymm4
	vpand	%ymm1, %ymm0, %ymm1
	vpermq	$216, %ymm3, %ymm3
	vpackuswb	%ymm5, %ymm4, %ymm4
	vpand	%ymm3, %ymm0, %ymm3
	vpand	671(%rax), %ymm0, %ymm5
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm4
	vpackuswb	%ymm4, %ymm3, %ymm3
	vpand	639(%rax), %ymm0, %ymm4
	vpermq	$216, %ymm3, %ymm3
	vpackuswb	%ymm5, %ymm4, %ymm4
	vpand	703(%rax), %ymm0, %ymm5
	vpand	%ymm3, %ymm0, %ymm3
	vpermq	$216, %ymm4, %ymm4
	vpackuswb	%ymm6, %ymm5, %ymm5
	vpand	%ymm4, %ymm0, %ymm4
	vpand	863(%rax), %ymm0, %ymm6
	vpermq	$216, %ymm5, %ymm5
	vpand	%ymm5, %ymm0, %ymm5
	vpackuswb	%ymm5, %ymm4, %ymm4
	vpand	767(%rax), %ymm0, %ymm5
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm4
	vpackuswb	%ymm4, %ymm3, %ymm3
	vpand	799(%rax), %ymm0, %ymm4
	vpermq	$216, %ymm3, %ymm3
	vpackuswb	%ymm4, %ymm5, %ymm5
	vpand	831(%rax), %ymm0, %ymm4
	vpand	%ymm3, %ymm0, %ymm3
	vpermq	$216, %ymm5, %ymm5
	vpackuswb	%ymm6, %ymm4, %ymm4
	vpand	%ymm5, %ymm0, %ymm5
	vpand	927(%rax), %ymm0, %ymm6
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm4
	vpackuswb	%ymm4, %ymm5, %ymm5
	vpand	895(%rax), %ymm0, %ymm4
	vpermq	$216, %ymm5, %ymm5
	vpackuswb	%ymm6, %ymm4, %ymm4
	vpxor	%xmm6, %xmm6, %xmm6
	vpand	%ymm5, %ymm0, %ymm5
	vpinsrb	$0, 991(%rax), %xmm6, %xmm6
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm4
	vmovdqa	%xmm6, %xmm7
	vpand	959(%rax), %ymm0, %ymm6
	vpand	%ymm7, %ymm0, %ymm7
	vpackuswb	%ymm7, %ymm6, %ymm6
	vpermq	$216, %ymm6, %ymm6
	vpand	%ymm6, %ymm0, %ymm6
	vpackuswb	%ymm6, %ymm4, %ymm4
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm4
	vpackuswb	%ymm4, %ymm5, %ymm4
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm4
	vpackuswb	%ymm4, %ymm3, %ymm3
	vpermq	$216, %ymm3, %ymm3
	vpand	%ymm3, %ymm0, %ymm3
	vpackuswb	%ymm3, %ymm1, %ymm1
	vpermq	$216, %ymm1, %ymm1
	vpmovsxbw	%xmm1, %ymm3
	vextracti128	$0x1, %ymm1, %xmm1
	vpmovsxbw	%xmm1, %ymm1
	vpmullw	%ymm2, %ymm3, %ymm3
	vpmullw	%ymm2, %ymm1, %ymm1
	vextracti128	$0x1, %ymm3, %xmm5
	vpmovsxwd	%xmm3, %ymm2
	vpmovsxwd	%xmm1, %ymm4
	vextracti128	$0x1, %ymm1, %xmm1
	vpmovsxwd	%xmm5, %ymm5
	vpmovsxwd	%xmm1, %ymm1
	vpaddd	288(%rdx), %ymm5, %ymm5
	vpaddd	320(%rdx), %ymm4, %ymm4
	vpaddd	352(%rdx), %ymm1, %ymm1
	vpaddd	256(%rdx), %ymm2, %ymm2
	vmovdqu	%ymm5, 288(%rdx)
	vmovdqu	%ymm2, 256(%rdx)
	vmovdqu	%ymm4, 320(%rdx)
	vmovdqu	%ymm1, 352(%rdx)
	cmpq	$30, %r11
	jne	.L1834
.L1857:
	vmovdqu	256(%rdx), %ymm0
	vpxor	%xmm5, %xmm5, %xmm5
	vpcmpeqd	%ymm4, %ymm4, %ymm4
	vpxor	%xmm3, %xmm3, %xmm3
	vmovdqu	288(%rdx), %ymm1
	vpsrld	$25, %ymm4, %ymm4
	vmovdqu	352(%rdx), %ymm2
	vpsrad	$6, %ymm0, %ymm0
	vpsrad	$6, %ymm1, %ymm1
	vpsrad	$6, %ymm2, %ymm2
	vpmaxsd	%ymm5, %ymm0, %ymm0
	vpmaxsd	%ymm5, %ymm1, %ymm1
	vpminsd	%ymm4, %ymm0, %ymm0
	vpminsd	%ymm4, %ymm1, %ymm1
	vpblendw	$85, %ymm0, %ymm3, %ymm0
	vpmaxsd	%ymm5, %ymm2, %ymm2
	vpblendw	$85, %ymm1, %ymm3, %ymm1
	vpminsd	%ymm4, %ymm2, %ymm2
	vpackusdw	%ymm1, %ymm0, %ymm0
	vmovdqu	320(%rdx), %ymm1
	vpermq	$216, %ymm0, %ymm0
	vpsrad	$6, %ymm1, %ymm1
	vpmaxsd	%ymm5, %ymm1, %ymm1
	vpminsd	%ymm4, %ymm1, %ymm1
	vpblendw	$85, %ymm1, %ymm3, %ymm1
	vpblendw	$85, %ymm2, %ymm3, %ymm3
	vpcmpeqd	%ymm2, %ymm2, %ymm2
	vpackusdw	%ymm3, %ymm1, %ymm1
	vpsrlw	$8, %ymm2, %ymm2
	vpermq	$216, %ymm1, %ymm1
	vpand	%ymm0, %ymm2, %ymm0
	vpand	%ymm1, %ymm2, %ymm2
	vpackuswb	%ymm2, %ymm0, %ymm0
	vpermq	$216, %ymm0, %ymm0
	vmovdqu	%ymm0, 384(%rdx)
	movl	3392(%rsi), %eax
	movl	%eax, 448(%rdx)
	xorl	%eax, %eax
	jmp	.L1842
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L1841:
	addq	$1, %rax
	cmpq	$32, %rax
	je	.L1858
.L1842:
	movzbl	384(%rdx,%rax), %ecx
	testb	%cl, %cl
	je	.L1841
	movsbl	3456(%rsi,%rax), %r8d
	addq	$1, %rax
	imull	%r8d, %ecx
	addl	%ecx, 448(%rdx)
	cmpq	$32, %rax
	jne	.L1842
.L1858:
	imull	$9600, 60(%rdx), %ecx
	movslq	%ecx, %rax
	imulq	$-2130574327, %rax, %rax
	shrq	$32, %rax
	addl	%ecx, %eax
	sarl	$31, %ecx
	sarl	$12, %eax
	subl	%ecx, %eax
	addl	448(%rdx), %eax
	leal	15(%rax), %edx
	cmovs	%edx, %eax
	sarl	$4, %eax
	testl	%ebp, %ebp
	movl	%eax, (%rbx)
	leal	31(%rbp), %eax
	cmovns	%ebp, %eax
	sarl	$5, %eax
	movl	%eax, 4(%rbx)
	movq	%rbx, %rax
	vzeroupper
	vmovups	208(%rsp), %xmm6
	vmovups	224(%rsp), %xmm7
	vmovups	240(%rsp), %xmm8
	vmovups	256(%rsp), %xmm9
	vmovups	272(%rsp), %xmm10
	addq	$296, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
.L1836:
	movzbl	%cl, %r10d
	movq	%rdi, %r8
	movq	%rax, %rcx
	leaq	1024(%rax), %r13
	.p2align 5
	.p2align 4
	.p2align 3
.L1839:
	movsbl	(%rcx), %r9d
	addq	$32, %rcx
	imull	%r10d, %r9d
	addl	%r9d, (%r8)
	addq	$4, %r8
	cmpq	%rcx, %r13
	jne	.L1839
	jmp	.L1838
.L1855:
	leaq	8(%rax), %rdi
	movq	%rax, %rcx
	movq	$0, (%rax)
	movq	$0, 568(%rax)
	andq	$-8, %rdi
	xorl	%eax, %eax
	subq	%rdi, %rcx
	addl	$576, %ecx
	shrl	$3, %ecx
	rep stosq
	movb	$1, 0(%r13)
	jmp	.L1830
	.seh_endproc
	.section	.text$_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE6verifyENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERKSt8functionIFvSt17basic_string_viewIcSC_EEE,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE6verifyENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERKSt8functionIFvSt17basic_string_viewIcSC_EEE
	.def	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE6verifyENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERKSt8functionIFvSt17basic_string_viewIcSC_EEE;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE6verifyENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERKSt8functionIFvSt17basic_string_viewIcSC_EEE
_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE6verifyENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERKSt8functionIFvSt17basic_string_viewIcSC_EEE:
.LFB5475:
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
	subq	$904, %rsp
	.seh_stackalloc	904
	.seh_endprologue
	movq	8(%rdx), %rax
	movq	%rcx, %rbp
	movq	%rdx, %r12
	movq	%r8, %rbx
	testq	%rax, %rax
	je	.L2617
	movq	56(%rcx), %r8
	cmpq	%r8, %rax
	je	.L2257
.L1861:
	cmpq	$0, 16(%rbx)
	je	.L1865
	leaq	864(%rsp), %rsi
	leaq	288(%rsp), %rcx
	xorl	%r8d, %r8d
	movq	$75, 864(%rsp)
	leaq	304(%rsp), %rax
	movq	%rsi, %rdx
	movq	%rcx, 280(%rsp)
	leaq	880(%rsp), %rdi
	movq	%rax, 176(%rsp)
	movq	%rax, 288(%rsp)
.LEHB116:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE116:
	movq	864(%rsp), %rdx
	vmovdqu	.LC8(%rip), %ymm0
	movabsq	$3343197468189550945, %rcx
	movq	%rax, 288(%rsp)
	movq	%rdx, 304(%rsp)
	movabsq	$8530134789026509939, %rdx
	vmovdqu	%ymm0, (%rax)
	vmovdqu	.LC9(%rip), %ymm0
	movq	%rcx, 67(%rax)
	movq	%rsi, %rcx
	vmovdqu	%ymm0, 32(%rax)
	movq	%rdx, 59(%rax)
	movq	288(%rsp), %rdx
	movq	864(%rsp), %rax
	movq	%rax, 296(%rsp)
	movb	$0, (%rdx,%rax)
	movq	(%r12), %r13
	movq	%rdi, 864(%rsp)
	movq	8(%r12), %r12
	movq	$0, 872(%rsp)
	movb	$0, 880(%rsp)
	leaq	17(%r12), %rdx
	vzeroupper
.LEHB117:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
	movabsq	$-9223372036854775790, %rax
	addq	872(%rsp), %rax
	cmpq	$16, %rax
	jbe	.L2618
	movl	$17, %r8d
	leaq	.LC11(%rip), %rdx
	movq	%rsi, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
	movabsq	$9223372036854775806, %rax
	subq	872(%rsp), %rax
	cmpq	%r12, %rax
	jb	.L2619
	movq	%r12, %r8
	movq	%r13, %rdx
	movq	%rsi, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE117:
	movabsq	$-9223372036854775778, %rax
	addq	872(%rsp), %rax
	cmpq	$28, %rax
	jbe	.L2620
	movl	$29, %r8d
	leaq	.LC12(%rip), %rdx
	movq	%rsi, %rcx
.LEHB118:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE118:
	leaq	336(%rsp), %rdx
	movq	%rdx, 320(%rsp)
	movq	(%rax), %rcx
	movq	%rdx, 168(%rsp)
	leaq	16(%rax), %rdx
	cmpq	%rdx, %rcx
	je	.L2621
	movq	%rcx, 320(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 336(%rsp)
.L1879:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movq	$0, 8(%rax)
	movq	%rcx, 328(%rsp)
	movb	$0, 16(%rax)
	movq	864(%rsp), %rcx
	cmpq	%rdi, %rcx
	je	.L1880
	movq	880(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L1880:
	leaq	368(%rsp), %rax
	leaq	352(%rsp), %rcx
	xorl	%r8d, %r8d
	movq	%rsi, %rdx
	movq	%rcx, 96(%rsp)
	movq	%rax, 160(%rsp)
	movq	%rax, 352(%rsp)
	movq	$111, 864(%rsp)
.LEHB119:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE119:
	movq	864(%rsp), %rdx
	vmovdqu	.LC13(%rip), %ymm0
	movq	%rax, 352(%rsp)
	movabsq	$3343197498333227890, %rcx
	leaq	400(%rsp), %r13
	movq	%rdx, 368(%rsp)
	movabsq	$8032016439426704744, %rdx
	vmovdqu	%ymm0, (%rax)
	vmovdqu	.LC14(%rip), %ymm0
	movq	%rcx, 103(%rax)
	vmovdqu	%ymm0, 32(%rax)
	vmovdqu	.LC15(%rip), %ymm0
	vmovdqu	%ymm0, 64(%rax)
	movq	%rdx, 95(%rax)
	movq	864(%rsp), %rax
	movq	352(%rsp), %rdx
	movq	%rax, 360(%rsp)
	movb	$0, (%rdx,%rax)
	leaq	384(%rsp), %rax
	movq	16(%rbp), %r12
	movq	%rax, 152(%rsp)
	movq	24(%rbp), %rbp
	movq	%rax, %rcx
	movq	%r13, 384(%rsp)
	movq	$0, 392(%rsp)
	leaq	80(%rbp), %rdx
	movb	$0, 400(%rsp)
	vzeroupper
.LEHB120:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
	movabsq	$-9223372036854775727, %rax
	addq	392(%rsp), %rax
	cmpq	$79, %rax
	jbe	.L2622
	movq	152(%rsp), %rcx
	movl	$80, %r8d
	leaq	.LC16(%rip), %rdx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
	movabsq	$9223372036854775806, %rax
	subq	392(%rsp), %rax
	cmpq	%rbp, %rax
	jb	.L2623
	movq	152(%rsp), %rcx
	movq	%rbp, %r8
	movq	%r12, %rdx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE120:
	leaq	432(%rsp), %rax
	leaq	416(%rsp), %rcx
	xorl	%r8d, %r8d
	movq	%rsi, %rdx
	movq	%rcx, 184(%rsp)
	movq	%rax, 104(%rsp)
	movq	%rax, 416(%rsp)
	movq	$34, 864(%rsp)
.LEHB121:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE121:
	movq	864(%rsp), %rdx
	vmovdqu	.LC17(%rip), %ymm0
	movl	$11895, %r9d
	movq	%rax, 416(%rsp)
	leaq	496(%rsp), %r14
	movq	%rdx, 432(%rsp)
	vmovdqu	%ymm0, (%rax)
	movw	%r9w, 32(%rax)
	movq	864(%rsp), %rax
	movq	416(%rsp), %rdx
	movq	%rax, 424(%rsp)
	movb	$0, (%rdx,%rax)
	leaq	480(%rsp), %rax
	movq	296(%rsp), %rbp
	movq	%rax, 56(%rsp)
	movq	%rax, %rcx
	movq	288(%rsp), %r12
	movq	%r14, 480(%rsp)
	leaq	7(%rbp), %rdx
	movq	$0, 488(%rsp)
	movb	$0, 496(%rsp)
	vzeroupper
.LEHB122:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
	movabsq	$-9223372036854775800, %rax
	addq	488(%rsp), %rax
	cmpq	$6, %rax
	jbe	.L2624
	movq	56(%rsp), %rcx
	movl	$7, %r8d
	leaq	.LC18(%rip), %rdx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
	movabsq	$9223372036854775806, %rax
	subq	488(%rsp), %rax
	cmpq	%rbp, %rax
	jb	.L2625
	movq	56(%rsp), %rcx
	movq	%rbp, %r8
	movq	%r12, %rdx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE122:
	movl	$10, 32(%rsp)
	movq	56(%rsp), %rcx
	movl	$1, %r9d
	xorl	%r8d, %r8d
	movq	488(%rsp), %rdx
.LEHB123:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE14_M_replace_auxEyyyc
.LEHE123:
	leaq	528(%rsp), %rdx
	movq	%rdx, 512(%rsp)
	movq	(%rax), %rcx
	movq	%rdx, 64(%rsp)
	leaq	16(%rax), %rdx
	cmpq	%rdx, %rcx
	je	.L2626
	movq	%rcx, 512(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 528(%rsp)
.L1898:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movq	$0, 8(%rax)
	movq	%rcx, 520(%rsp)
	movb	$0, 16(%rax)
	movabsq	$-9223372036854775800, %rax
	addq	520(%rsp), %rax
	cmpq	$6, %rax
	leaq	512(%rsp), %rax
	movq	%rax, 192(%rsp)
	jbe	.L2627
	movl	$7, %r8d
	leaq	.LC18(%rip), %rdx
	movq	%rax, %rcx
.LEHB124:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE124:
	leaq	560(%rsp), %rdx
	movq	%rdx, 544(%rsp)
	movq	(%rax), %rcx
	movq	%rdx, 120(%rsp)
	leaq	16(%rax), %rdx
	cmpq	%rdx, %rcx
	je	.L2628
	movq	%rcx, 544(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 560(%rsp)
.L1907:
	movq	8(%rax), %rcx
	movq	$0, 8(%rax)
	movq	%rdx, (%rax)
	movq	%rcx, 552(%rsp)
	movb	$0, 16(%rax)
	movq	328(%rsp), %r8
	movabsq	$9223372036854775806, %rax
	subq	552(%rsp), %rax
	movq	320(%rsp), %rdx
	cmpq	%r8, %rax
	leaq	544(%rsp), %rax
	movq	%rax, 224(%rsp)
	jb	.L2629
	movq	%rax, %rcx
.LEHB125:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE125:
	leaq	592(%rsp), %r15
	leaq	16(%rax), %rdx
	movq	%r15, 576(%rsp)
	movq	(%rax), %rcx
	cmpq	%rdx, %rcx
	je	.L2630
	movq	%rcx, 576(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 592(%rsp)
.L1916:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movl	$1, %r9d
	xorl	%r8d, %r8d
	movq	$0, 8(%rax)
	movq	%rcx, 584(%rsp)
	movb	$0, 16(%rax)
	leaq	576(%rsp), %rax
	movq	584(%rsp), %rdx
	movl	$10, 32(%rsp)
	movq	%rax, %rcx
	movq	%rax, 232(%rsp)
.LEHB126:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE14_M_replace_auxEyyyc
.LEHE126:
	leaq	624(%rsp), %rdx
	movq	%rdx, 608(%rsp)
	movq	(%rax), %rcx
	movq	%rdx, 72(%rsp)
	leaq	16(%rax), %rdx
	cmpq	%rdx, %rcx
	je	.L2631
	movq	%rcx, 608(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 624(%rsp)
.L1924:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movq	$0, 8(%rax)
	movq	%rcx, 616(%rsp)
	movb	$0, 16(%rax)
	movabsq	$-9223372036854775800, %rax
	addq	616(%rsp), %rax
	cmpq	$6, %rax
	leaq	608(%rsp), %rax
	movq	%rax, 200(%rsp)
	jbe	.L2632
	movl	$7, %r8d
	leaq	.LC18(%rip), %rdx
	movq	%rax, %rcx
.LEHB127:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE127:
	leaq	656(%rsp), %rdx
	movq	%rdx, 640(%rsp)
	movq	(%rax), %rcx
	movq	%rdx, 128(%rsp)
	leaq	16(%rax), %rdx
	cmpq	%rdx, %rcx
	je	.L2633
	movq	%rcx, 640(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 656(%rsp)
.L1933:
	movq	8(%rax), %rcx
	movq	$0, 8(%rax)
	movq	%rdx, (%rax)
	movq	%rcx, 648(%rsp)
	movb	$0, 16(%rax)
	movq	360(%rsp), %r8
	movabsq	$9223372036854775806, %rax
	subq	648(%rsp), %rax
	movq	352(%rsp), %rdx
	cmpq	%r8, %rax
	leaq	640(%rsp), %rax
	movq	%rax, 240(%rsp)
	jb	.L2634
	movq	%rax, %rcx
.LEHB128:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE128:
	leaq	688(%rsp), %rbp
	leaq	16(%rax), %rdx
	movq	%rbp, 672(%rsp)
	movq	(%rax), %rcx
	cmpq	%rdx, %rcx
	je	.L2635
	movq	%rcx, 672(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 688(%rsp)
.L1942:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movl	$1, %r9d
	xorl	%r8d, %r8d
	movq	$0, 8(%rax)
	movq	%rcx, 680(%rsp)
	movb	$0, 16(%rax)
	leaq	672(%rsp), %rax
	movq	680(%rsp), %rdx
	movl	$10, 32(%rsp)
	movq	%rax, %rcx
	movq	%rax, 248(%rsp)
.LEHB129:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE14_M_replace_auxEyyyc
.LEHE129:
	leaq	720(%rsp), %rdx
	movq	%rdx, 704(%rsp)
	movq	(%rax), %rcx
	movq	%rdx, 80(%rsp)
	leaq	16(%rax), %rdx
	cmpq	%rdx, %rcx
	je	.L2636
	movq	%rcx, 704(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 720(%rsp)
.L1950:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movq	$0, 8(%rax)
	movq	%rcx, 712(%rsp)
	movb	$0, 16(%rax)
	movabsq	$-9223372036854775800, %rax
	addq	712(%rsp), %rax
	cmpq	$6, %rax
	leaq	704(%rsp), %rax
	movq	%rax, 208(%rsp)
	jbe	.L2637
	movl	$7, %r8d
	leaq	.LC18(%rip), %rdx
	movq	%rax, %rcx
.LEHB130:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE130:
	leaq	752(%rsp), %rdx
	movq	%rdx, 736(%rsp)
	movq	(%rax), %rcx
	movq	%rdx, 136(%rsp)
	leaq	16(%rax), %rdx
	cmpq	%rdx, %rcx
	je	.L2638
	movq	%rcx, 736(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 752(%rsp)
.L1959:
	movq	8(%rax), %rcx
	movq	$0, 8(%rax)
	movq	%rdx, (%rax)
	movq	%rcx, 744(%rsp)
	movb	$0, 16(%rax)
	movq	392(%rsp), %r8
	movabsq	$9223372036854775806, %rax
	subq	744(%rsp), %rax
	movq	384(%rsp), %rdx
	cmpq	%r8, %rax
	leaq	736(%rsp), %rax
	movq	%rax, 256(%rsp)
	jb	.L2639
	movq	%rax, %rcx
.LEHB131:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE131:
	leaq	784(%rsp), %r12
	leaq	16(%rax), %rdx
	movq	%r12, 768(%rsp)
	movq	(%rax), %rcx
	cmpq	%rdx, %rcx
	je	.L2640
	movq	%rcx, 768(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 784(%rsp)
.L1968:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movl	$1, %r9d
	xorl	%r8d, %r8d
	movq	$0, 8(%rax)
	movq	%rcx, 776(%rsp)
	movb	$0, 16(%rax)
	leaq	768(%rsp), %rax
	movq	776(%rsp), %rdx
	movl	$10, 32(%rsp)
	movq	%rax, %rcx
	movq	%rax, 264(%rsp)
.LEHB132:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE14_M_replace_auxEyyyc
.LEHE132:
	leaq	816(%rsp), %rdx
	movq	%rdx, 800(%rsp)
	movq	(%rax), %rcx
	movq	%rdx, 88(%rsp)
	leaq	16(%rax), %rdx
	cmpq	%rdx, %rcx
	je	.L2641
	movq	%rcx, 800(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 816(%rsp)
.L1976:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movq	$0, 8(%rax)
	movq	%rcx, 808(%rsp)
	movb	$0, 16(%rax)
	movabsq	$-9223372036854775800, %rax
	addq	808(%rsp), %rax
	cmpq	$6, %rax
	leaq	800(%rsp), %rax
	movq	%rax, 216(%rsp)
	jbe	.L2642
	movl	$7, %r8d
	leaq	.LC18(%rip), %rdx
	movq	%rax, %rcx
.LEHB133:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE133:
	leaq	848(%rsp), %rdx
	movq	%rdx, 832(%rsp)
	movq	(%rax), %rcx
	movq	%rdx, 144(%rsp)
	leaq	16(%rax), %rdx
	cmpq	%rdx, %rcx
	je	.L2643
	movq	%rcx, 832(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 848(%rsp)
.L1985:
	movq	8(%rax), %rcx
	movq	$0, 8(%rax)
	movq	%rdx, (%rax)
	movq	%rcx, 840(%rsp)
	movb	$0, 16(%rax)
	movq	424(%rsp), %r8
	movabsq	$9223372036854775806, %rax
	subq	840(%rsp), %rax
	movq	416(%rsp), %rdx
	cmpq	%r8, %rax
	leaq	832(%rsp), %rax
	movq	%rax, 272(%rsp)
	jb	.L2644
	movq	%rax, %rcx
.LEHB134:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE134:
	movq	%rdi, 864(%rsp)
	movq	(%rax), %rcx
	leaq	16(%rax), %rdx
	cmpq	%rdx, %rcx
	je	.L2645
	movq	%rcx, 864(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 880(%rsp)
.L1994:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movl	$1, %r9d
	xorl	%r8d, %r8d
	movq	$0, 8(%rax)
	movq	%rcx, 872(%rsp)
	movq	%rsi, %rcx
	movb	$0, 16(%rax)
	movq	872(%rsp), %rdx
	movl	$10, 32(%rsp)
.LEHB135:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE14_M_replace_auxEyyyc
.LEHE135:
	leaq	464(%rsp), %rdx
	movq	%rdx, 448(%rsp)
	movq	(%rax), %rcx
	movq	%rdx, 112(%rsp)
	leaq	16(%rax), %rdx
	cmpq	%rdx, %rcx
	je	.L2646
	movq	%rcx, 448(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 464(%rsp)
.L2002:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movq	$0, 8(%rax)
	movq	%rcx, 456(%rsp)
	movb	$0, 16(%rax)
	movq	864(%rsp), %rcx
	cmpq	%rdi, %rcx
	je	.L2003
	movq	880(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2003:
	movq	832(%rsp), %rcx
	cmpq	144(%rsp), %rcx
	je	.L2004
	movq	848(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2004:
	movq	800(%rsp), %rcx
	cmpq	88(%rsp), %rcx
	je	.L2005
	movq	816(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2005:
	movq	768(%rsp), %rcx
	cmpq	%r12, %rcx
	je	.L2006
	movq	784(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2006:
	movq	736(%rsp), %rcx
	cmpq	136(%rsp), %rcx
	je	.L2007
	movq	752(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2007:
	movq	704(%rsp), %rcx
	cmpq	80(%rsp), %rcx
	je	.L2008
	movq	720(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2008:
	movq	672(%rsp), %rcx
	cmpq	%rbp, %rcx
	je	.L2009
	movq	688(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2009:
	movq	640(%rsp), %rcx
	cmpq	128(%rsp), %rcx
	je	.L2010
	movq	656(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2010:
	movq	608(%rsp), %rcx
	cmpq	72(%rsp), %rcx
	je	.L2011
	movq	624(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2011:
	movq	576(%rsp), %rcx
	cmpq	%r15, %rcx
	je	.L2012
	movq	592(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2012:
	movq	544(%rsp), %rcx
	cmpq	120(%rsp), %rcx
	je	.L2013
	movq	560(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2013:
	movq	512(%rsp), %rcx
	cmpq	64(%rsp), %rcx
	je	.L2014
	movq	528(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2014:
	movq	480(%rsp), %rcx
	cmpq	%r14, %rcx
	je	.L2015
	movq	496(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2015:
	movq	456(%rsp), %rax
	movq	%rax, 864(%rsp)
	movq	448(%rsp), %rax
	movq	%rax, 872(%rsp)
	cmpq	$0, 16(%rbx)
	je	.L2647
	movq	%rsi, %rdx
	movq	%rbx, %rcx
.LEHB136:
	call	*24(%rbx)
.LEHE136:
	movq	448(%rsp), %rcx
	cmpq	112(%rsp), %rcx
	je	.L2017
	movq	464(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2017:
	movq	416(%rsp), %rcx
	cmpq	104(%rsp), %rcx
	je	.L2018
	movq	432(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2018:
	movq	384(%rsp), %rcx
	cmpq	%r13, %rcx
	je	.L2019
	movq	400(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2019:
	movq	352(%rsp), %rcx
	cmpq	160(%rsp), %rcx
	je	.L2020
	movq	368(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2020:
	movq	320(%rsp), %rcx
	cmpq	168(%rsp), %rcx
	je	.L2021
	movq	336(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2021:
	movq	288(%rsp), %rcx
	cmpq	176(%rsp), %rcx
	je	.L1865
	movq	304(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L1865:
	movl	$1, %ecx
	call	exit
	.p2align 4,,10
	.p2align 3
.L2617:
	leaq	16(%rcx), %rdx
	movq	%r12, %rcx
.LEHB137:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
.LEHE137:
	movq	56(%rbp), %r8
	cmpq	8(%r12), %r8
	jne	.L1861
	testq	%r8, %r8
	je	.L1862
	.p2align 4
	.p2align 3
.L2257:
	movq	(%r12), %rdx
	movq	48(%rbp), %rcx
	call	memcmp
	testl	%eax, %eax
	jne	.L1861
.L1862:
	cmpq	$0, 16(%rbx)
	je	.L2615
	leaq	816(%rsp), %rax
	leaq	800(%rsp), %rcx
	movl	$2, %edx
	movq	$0, 808(%rsp)
	movq	%rcx, 216(%rsp)
	movq	%rax, 88(%rsp)
	movq	%rax, 800(%rsp)
	movb	$0, 816(%rsp)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
	movq	800(%rsp), %rax
	movl	$12851, %edx
	leaq	704(%rsp), %rcx
	movq	%rcx, 208(%rsp)
	movw	%dx, (%rax)
	movq	800(%rsp), %rax
	movl	$2, %edx
	movq	$2, 808(%rsp)
	movb	$0, 2(%rax)
	leaq	720(%rsp), %rax
	movq	%rax, 80(%rsp)
	movq	%rax, 704(%rsp)
	movq	$0, 712(%rsp)
	movb	$0, 720(%rsp)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
	movl	$13617, %ecx
	movl	$3, %edx
	movq	704(%rsp), %rax
	movw	%cx, (%rax)
	movq	704(%rsp), %rax
	leaq	608(%rsp), %rcx
	movq	$2, 712(%rsp)
	movb	$0, 2(%rax)
	leaq	624(%rsp), %rax
	movq	%rcx, 200(%rsp)
	movq	%rax, 72(%rsp)
	movq	%rax, 608(%rsp)
	movq	$0, 616(%rsp)
	movb	$0, 624(%rsp)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
	movl	$12849, %r8d
	movl	$5, %edx
	movq	608(%rsp), %rax
	leaq	512(%rsp), %rcx
	movb	$56, 2(%rax)
	movw	%r8w, (%rax)
	movq	608(%rsp), %rax
	movq	$3, 616(%rsp)
	movb	$0, 3(%rax)
	leaq	528(%rsp), %rax
	movq	%rcx, 192(%rsp)
	movq	%rax, 64(%rsp)
	movq	%rax, 512(%rsp)
	movq	$0, 520(%rsp)
	movb	$0, 528(%rsp)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
	movq	512(%rsp), %rax
	movl	$1, %edx
	leaq	416(%rsp), %rcx
	movq	%rcx, 184(%rsp)
	movl	$842347058, (%rax)
	movb	$56, 4(%rax)
	movq	512(%rsp), %rax
	movq	$5, 520(%rsp)
	movb	$0, 5(%rax)
	leaq	432(%rsp), %rax
	movq	%rax, 104(%rsp)
	movq	%rax, 416(%rsp)
	movq	$0, 424(%rsp)
	movb	$0, 432(%rsp)
.LEHB138:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
.LEHE138:
	movq	416(%rsp), %rax
	leaq	352(%rsp), %rcx
	movq	%rcx, 96(%rsp)
	movb	$54, (%rax)
	movq	416(%rsp), %rax
	movq	$1, 424(%rsp)
	movb	$0, 1(%rax)
	leaq	368(%rsp), %rax
	movq	8(%r12), %rsi
	movq	%rax, 160(%rsp)
	movq	(%r12), %rdi
	leaq	22(%rsi), %rdx
	movq	%rax, 352(%rsp)
	movq	$0, 360(%rsp)
	movb	$0, 368(%rsp)
.LEHB139:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
	movabsq	$-9223372036854775785, %rax
	addq	360(%rsp), %rax
	cmpq	$21, %rax
	jbe	.L2648
	movq	96(%rsp), %rcx
	movl	$22, %r8d
	leaq	.LC23(%rip), %rdx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
	movabsq	$9223372036854775806, %rax
	subq	360(%rsp), %rax
	cmpq	%rsi, %rax
	jb	.L2649
	movq	96(%rsp), %rcx
	movq	%rsi, %r8
	movq	%rdi, %rdx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE139:
	movabsq	$-9223372036854775805, %rax
	addq	360(%rsp), %rax
	cmpq	$1, %rax
	jbe	.L2650
	movq	96(%rsp), %rcx
	movl	$2, %r8d
	leaq	.LC24(%rip), %rdx
.LEHB140:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE140:
	leaq	400(%rsp), %r13
	leaq	16(%rax), %rdx
	movq	%r13, 384(%rsp)
	movq	(%rax), %rcx
	cmpq	%rdx, %rcx
	je	.L2651
	movq	%rcx, 384(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 400(%rsp)
.L2039:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movq	$0, 8(%rax)
	movq	%rcx, 392(%rsp)
	movb	$0, 16(%rax)
	movq	392(%rsp), %rax
	movq	424(%rsp), %r8
	movq	384(%rsp), %r9
	leaq	(%rax,%r8), %rdx
	cmpq	%r13, %r9
	je	.L2652
	movq	416(%rsp), %rcx
	cmpq	%rdx, 400(%rsp)
	jnb	.L2044
	cmpq	104(%rsp), %rcx
	je	.L2044
.L2046:
	cmpq	%rdx, 432(%rsp)
	jnb	.L2047
.L2044:
	movabsq	$9223372036854775806, %rdx
	subq	%rax, %rdx
	cmpq	%r8, %rdx
	jb	.L2653
.L2045:
	leaq	384(%rsp), %rax
	movq	%rcx, %rdx
	movq	%rax, %rcx
	movq	%rax, 152(%rsp)
.LEHB141:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE141:
	leaq	464(%rsp), %rdi
	leaq	16(%rax), %rdx
	movq	%rdi, 448(%rsp)
	movq	(%rax), %rcx
	movq	%rdi, 112(%rsp)
	cmpq	%rdx, %rcx
	je	.L2654
.L2057:
	movq	%rcx, 448(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 464(%rsp)
.L2064:
	movq	8(%rax), %rcx
	leaq	448(%rsp), %rsi
	movq	%rcx, 456(%rsp)
	movq	$0, 8(%rax)
	movb	$0, 16(%rax)
	movq	%rdx, (%rax)
	movabsq	$-9223372036854775801, %rax
	addq	456(%rsp), %rax
	cmpq	$5, %rax
	jbe	.L2655
	movl	$6, %r8d
	leaq	.LC25(%rip), %rdx
	movq	%rsi, %rcx
.LEHB142:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE142:
	leaq	496(%rsp), %r14
	leaq	16(%rax), %rdx
	movq	%r14, 480(%rsp)
	movq	(%rax), %rcx
	cmpq	%rdx, %rcx
	je	.L2656
	movq	%rcx, 480(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 496(%rsp)
.L2073:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movq	$0, 8(%rax)
	movq	%rcx, 488(%rsp)
	movb	$0, 16(%rax)
	movq	488(%rsp), %rax
	movq	520(%rsp), %r8
	movq	480(%rsp), %r9
	leaq	(%rax,%r8), %rdx
	cmpq	%r14, %r9
	je	.L2657
	movq	512(%rsp), %rcx
	cmpq	%rdx, 496(%rsp)
	jnb	.L2078
	cmpq	64(%rsp), %rcx
	je	.L2078
.L2080:
	cmpq	%rdx, 528(%rsp)
	jnb	.L2081
.L2078:
	movabsq	$9223372036854775806, %rdx
	subq	%rax, %rdx
	cmpq	%r8, %rdx
	jb	.L2658
.L2079:
	leaq	480(%rsp), %rax
	movq	%rcx, %rdx
	movq	%rax, %rcx
	movq	%rax, 56(%rsp)
.LEHB143:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE143:
	leaq	560(%rsp), %rdi
	leaq	16(%rax), %rdx
	movq	%rdi, 544(%rsp)
	movq	(%rax), %rcx
	movq	%rdi, 120(%rsp)
	cmpq	%rdx, %rcx
	je	.L2659
.L2091:
	movq	%rcx, 544(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 560(%rsp)
.L2098:
	movq	8(%rax), %rcx
	movq	%rcx, 552(%rsp)
	movq	$0, 8(%rax)
	movb	$0, 16(%rax)
	movq	%rdx, (%rax)
	movabsq	$-9223372036854775805, %rax
	addq	552(%rsp), %rax
	cmpq	$1, %rax
	leaq	544(%rsp), %rax
	movq	%rax, 224(%rsp)
	jbe	.L2660
	movl	$2, %r8d
	leaq	.LC26(%rip), %rdx
	movq	%rax, %rcx
.LEHB144:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE144:
	leaq	592(%rsp), %r15
	leaq	16(%rax), %rdx
	movq	%r15, 576(%rsp)
	movq	(%rax), %rcx
	cmpq	%rdx, %rcx
	je	.L2661
	movq	%rcx, 576(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 592(%rsp)
.L2107:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movq	$0, 8(%rax)
	movq	%rcx, 584(%rsp)
	movb	$0, 16(%rax)
	movq	584(%rsp), %rax
	movq	616(%rsp), %r8
	movq	576(%rsp), %r9
	leaq	(%rax,%r8), %rdx
	cmpq	%r15, %r9
	je	.L2662
	movq	608(%rsp), %rcx
	cmpq	%rdx, 592(%rsp)
	jnb	.L2112
	cmpq	72(%rsp), %rcx
	je	.L2112
.L2114:
	cmpq	%rdx, 624(%rsp)
	jnb	.L2115
.L2112:
	movabsq	$9223372036854775806, %rdx
	subq	%rax, %rdx
	cmpq	%r8, %rdx
	jb	.L2663
.L2113:
	leaq	576(%rsp), %rax
	movq	%rcx, %rdx
	movq	%rax, %rcx
	movq	%rax, 232(%rsp)
.LEHB145:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE145:
	leaq	656(%rsp), %rdi
	leaq	16(%rax), %rdx
	movq	%rdi, 640(%rsp)
	movq	(%rax), %rcx
	movq	%rdi, 128(%rsp)
	cmpq	%rdx, %rcx
	je	.L2664
.L2125:
	movq	%rcx, 640(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 656(%rsp)
.L2132:
	movq	8(%rax), %rcx
	movq	%rcx, 648(%rsp)
	movq	$0, 8(%rax)
	movb	$0, 16(%rax)
	movq	%rdx, (%rax)
	movabsq	$-9223372036854775805, %rax
	addq	648(%rsp), %rax
	cmpq	$1, %rax
	leaq	640(%rsp), %rax
	movq	%rax, 240(%rsp)
	jbe	.L2665
	movl	$2, %r8d
	leaq	.LC26(%rip), %rdx
	movq	%rax, %rcx
.LEHB146:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE146:
	leaq	688(%rsp), %rbp
	leaq	16(%rax), %rdx
	movq	%rbp, 672(%rsp)
	movq	(%rax), %rcx
	cmpq	%rdx, %rcx
	je	.L2666
	movq	%rcx, 672(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 688(%rsp)
.L2141:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movq	$0, 8(%rax)
	movq	%rcx, 680(%rsp)
	movb	$0, 16(%rax)
	movq	680(%rsp), %rax
	movq	712(%rsp), %r8
	movq	672(%rsp), %r9
	leaq	(%rax,%r8), %rdx
	cmpq	%rbp, %r9
	je	.L2667
	movq	704(%rsp), %rcx
	cmpq	%rdx, 688(%rsp)
	jnb	.L2146
	cmpq	80(%rsp), %rcx
	je	.L2146
.L2148:
	cmpq	%rdx, 720(%rsp)
	jnb	.L2149
.L2146:
	movabsq	$9223372036854775806, %rdx
	subq	%rax, %rdx
	cmpq	%r8, %rdx
	jb	.L2668
.L2147:
	leaq	672(%rsp), %rax
	movq	%rcx, %rdx
	movq	%rax, %rcx
	movq	%rax, 248(%rsp)
.LEHB147:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE147:
	leaq	752(%rsp), %rdi
	leaq	16(%rax), %rdx
	movq	%rdi, 736(%rsp)
	movq	(%rax), %rcx
	movq	%rdi, 136(%rsp)
	cmpq	%rdx, %rcx
	je	.L2669
.L2159:
	movq	%rcx, 736(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 752(%rsp)
.L2166:
	movq	8(%rax), %rcx
	movq	%rcx, 744(%rsp)
	movq	$0, 8(%rax)
	movb	$0, 16(%rax)
	movq	%rdx, (%rax)
	movabsq	$-9223372036854775805, %rax
	addq	744(%rsp), %rax
	cmpq	$1, %rax
	leaq	736(%rsp), %rax
	movq	%rax, 256(%rsp)
	jbe	.L2670
	movl	$2, %r8d
	leaq	.LC26(%rip), %rdx
	movq	%rax, %rcx
.LEHB148:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE148:
	leaq	784(%rsp), %r12
	leaq	16(%rax), %rdx
	movq	%r12, 768(%rsp)
	movq	(%rax), %rcx
	cmpq	%rdx, %rcx
	je	.L2671
	movq	%rcx, 768(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 784(%rsp)
.L2175:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movq	$0, 8(%rax)
	movq	%rcx, 776(%rsp)
	movb	$0, 16(%rax)
	movq	776(%rsp), %rax
	movq	808(%rsp), %r8
	movq	768(%rsp), %r9
	leaq	(%rax,%r8), %rdx
	cmpq	%r12, %r9
	je	.L2672
	movq	800(%rsp), %rcx
	cmpq	%rdx, 784(%rsp)
	jnb	.L2180
	cmpq	88(%rsp), %rcx
	je	.L2180
.L2182:
	cmpq	%rdx, 816(%rsp)
	jnb	.L2183
.L2180:
	movabsq	$9223372036854775806, %rdx
	subq	%rax, %rdx
	cmpq	%r8, %rdx
	jb	.L2673
.L2181:
	leaq	768(%rsp), %rax
	movq	%rcx, %rdx
	movq	%rax, %rcx
	movq	%rax, 264(%rsp)
.LEHB149:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE149:
	leaq	848(%rsp), %rdi
	leaq	16(%rax), %rdx
	movq	%rdi, 832(%rsp)
	movq	(%rax), %rcx
	movq	%rdi, 144(%rsp)
	cmpq	%rdx, %rcx
	je	.L2674
.L2193:
	movq	%rcx, 832(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 848(%rsp)
.L2200:
	movq	8(%rax), %rcx
	movq	%rcx, 840(%rsp)
	movq	$0, 8(%rax)
	movb	$0, 16(%rax)
	movq	%rdx, (%rax)
	movabsq	$-9223372036854775802, %rax
	addq	840(%rsp), %rax
	cmpq	$4, %rax
	leaq	832(%rsp), %rax
	movq	%rax, 272(%rsp)
	jbe	.L2675
	movl	$5, %r8d
	leaq	.LC27(%rip), %rdx
	movq	%rax, %rcx
.LEHB150:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE150:
	leaq	880(%rsp), %rdi
	leaq	16(%rax), %rdx
	movq	%rdi, 864(%rsp)
	movq	(%rax), %rcx
	cmpq	%rdx, %rcx
	je	.L2676
	movq	%rcx, 864(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 880(%rsp)
.L2209:
	movq	8(%rax), %rcx
	movq	%rdx, (%rax)
	movq	$0, 8(%rax)
	movq	%rcx, 872(%rsp)
	movb	$0, 16(%rax)
	movq	872(%rsp), %rax
	movq	%rax, 320(%rsp)
	movq	864(%rsp), %rax
	movq	%rax, 328(%rsp)
	cmpq	$0, 16(%rbx)
	je	.L2677
	leaq	320(%rsp), %rdx
	movq	%rbx, %rcx
.LEHB151:
	call	*24(%rbx)
.LEHE151:
	movq	864(%rsp), %rcx
	cmpq	%rdi, %rcx
	je	.L2211
	movq	880(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2211:
	movq	832(%rsp), %rcx
	cmpq	144(%rsp), %rcx
	je	.L2212
	movq	848(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2212:
	movq	768(%rsp), %rcx
	cmpq	%r12, %rcx
	je	.L2213
	movq	784(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2213:
	movq	736(%rsp), %rcx
	cmpq	136(%rsp), %rcx
	je	.L2214
	movq	752(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2214:
	movq	672(%rsp), %rcx
	cmpq	%rbp, %rcx
	je	.L2215
	movq	688(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2215:
	movq	640(%rsp), %rcx
	cmpq	128(%rsp), %rcx
	je	.L2216
	movq	656(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2216:
	movq	576(%rsp), %rcx
	cmpq	%r15, %rcx
	je	.L2217
	movq	592(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2217:
	movq	544(%rsp), %rcx
	cmpq	120(%rsp), %rcx
	je	.L2218
	movq	560(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2218:
	movq	480(%rsp), %rcx
	cmpq	%r14, %rcx
	je	.L2219
	movq	496(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2219:
	movq	448(%rsp), %rcx
	cmpq	112(%rsp), %rcx
	je	.L2220
	movq	464(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2220:
	movq	384(%rsp), %rcx
	cmpq	%r13, %rcx
	je	.L2221
	movq	400(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2221:
	movq	352(%rsp), %rcx
	cmpq	160(%rsp), %rcx
	je	.L2222
	movq	368(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2222:
	movq	416(%rsp), %rcx
	cmpq	104(%rsp), %rcx
	je	.L2223
	movq	432(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2223:
	movq	512(%rsp), %rcx
	cmpq	64(%rsp), %rcx
	je	.L2224
	movq	528(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2224:
	movq	608(%rsp), %rcx
	cmpq	72(%rsp), %rcx
	je	.L2225
	movq	624(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2225:
	movq	704(%rsp), %rcx
	cmpq	80(%rsp), %rcx
	je	.L2226
	movq	720(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2226:
	movq	800(%rsp), %rcx
	cmpq	88(%rsp), %rcx
	je	.L2615
	movq	816(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
	nop
.L2615:
	addq	$904, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.p2align 4,,10
	.p2align 3
.L2621:
	movq	8(%rax), %rcx
	movq	168(%rsp), %r10
	movq	%rdx, %r8
	addq	$1, %rcx
	cmpl	$8, %ecx
	jnb	.L2678
.L1873:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L1876
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L1876:
	testb	$2, %cl
	je	.L1877
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L1877:
	andl	$1, %ecx
	je	.L1879
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L1879
	.p2align 4,,10
	.p2align 3
.L2646:
	movq	8(%rax), %rcx
	movq	112(%rsp), %r10
	movq	%rdx, %r8
	addq	$1, %rcx
	cmpl	$8, %ecx
	jnb	.L2679
.L1996:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L1999
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L1999:
	testb	$2, %cl
	je	.L2000
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L2000:
	andl	$1, %ecx
	je	.L2002
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L2002
	.p2align 4,,10
	.p2align 3
.L2645:
	movq	8(%rax), %rcx
	movq	%rdi, %r10
	movq	%rdx, %r8
	addq	$1, %rcx
	cmpl	$8, %ecx
	jnb	.L2680
.L1988:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L1991
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L1991:
	testb	$2, %cl
	je	.L1992
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L1992:
	andl	$1, %ecx
	je	.L1994
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L1994
	.p2align 4,,10
	.p2align 3
.L2643:
	movq	8(%rax), %rcx
	movq	144(%rsp), %r10
	movq	%rdx, %r8
	addq	$1, %rcx
	cmpl	$8, %ecx
	jnb	.L2681
.L1979:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L1982
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L1982:
	testb	$2, %cl
	je	.L1983
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L1983:
	andl	$1, %ecx
	je	.L1985
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L1985
	.p2align 4,,10
	.p2align 3
.L2641:
	movq	8(%rax), %rcx
	movq	88(%rsp), %r10
	movq	%rdx, %r8
	addq	$1, %rcx
	cmpl	$8, %ecx
	jnb	.L2682
.L1970:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L1973
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L1973:
	testb	$2, %cl
	je	.L1974
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L1974:
	andl	$1, %ecx
	je	.L1976
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L1976
	.p2align 4,,10
	.p2align 3
.L2640:
	movq	8(%rax), %rcx
	movq	%r12, %r10
	movq	%rdx, %r8
	addq	$1, %rcx
	cmpl	$8, %ecx
	jnb	.L2683
.L1962:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L1965
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L1965:
	testb	$2, %cl
	je	.L1966
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L1966:
	andl	$1, %ecx
	je	.L1968
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L1968
	.p2align 4,,10
	.p2align 3
.L2638:
	movq	8(%rax), %rcx
	movq	136(%rsp), %r10
	movq	%rdx, %r8
	addq	$1, %rcx
	cmpl	$8, %ecx
	jnb	.L2684
.L1953:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L1956
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L1956:
	testb	$2, %cl
	je	.L1957
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L1957:
	andl	$1, %ecx
	je	.L1959
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L1959
	.p2align 4,,10
	.p2align 3
.L2636:
	movq	8(%rax), %rcx
	movq	80(%rsp), %r10
	movq	%rdx, %r8
	addq	$1, %rcx
	cmpl	$8, %ecx
	jnb	.L2685
.L1944:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L1947
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L1947:
	testb	$2, %cl
	je	.L1948
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L1948:
	andl	$1, %ecx
	je	.L1950
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L1950
	.p2align 4,,10
	.p2align 3
.L2635:
	movq	8(%rax), %rcx
	movq	%rbp, %r10
	movq	%rdx, %r8
	addq	$1, %rcx
	cmpl	$8, %ecx
	jnb	.L2686
.L1936:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L1939
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L1939:
	testb	$2, %cl
	je	.L1940
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L1940:
	andl	$1, %ecx
	je	.L1942
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L1942
	.p2align 4,,10
	.p2align 3
.L2633:
	movq	8(%rax), %rcx
	movq	128(%rsp), %r10
	movq	%rdx, %r8
	addq	$1, %rcx
	cmpl	$8, %ecx
	jnb	.L2687
.L1927:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L1930
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L1930:
	testb	$2, %cl
	je	.L1931
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L1931:
	andl	$1, %ecx
	je	.L1933
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L1933
	.p2align 4,,10
	.p2align 3
.L2631:
	movq	8(%rax), %rcx
	movq	72(%rsp), %r10
	movq	%rdx, %r8
	addq	$1, %rcx
	cmpl	$8, %ecx
	jnb	.L2688
.L1918:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L1921
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L1921:
	testb	$2, %cl
	je	.L1922
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L1922:
	andl	$1, %ecx
	je	.L1924
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L1924
	.p2align 4,,10
	.p2align 3
.L2630:
	movq	8(%rax), %rcx
	movq	%r15, %r10
	movq	%rdx, %r8
	addq	$1, %rcx
	cmpl	$8, %ecx
	jnb	.L2689
.L1910:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L1913
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L1913:
	testb	$2, %cl
	je	.L1914
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L1914:
	andl	$1, %ecx
	je	.L1916
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L1916
	.p2align 4,,10
	.p2align 3
.L2628:
	movq	8(%rax), %rcx
	movq	120(%rsp), %r10
	movq	%rdx, %r8
	addq	$1, %rcx
	cmpl	$8, %ecx
	jnb	.L2690
.L1901:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L1904
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L1904:
	testb	$2, %cl
	je	.L1905
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L1905:
	andl	$1, %ecx
	je	.L1907
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L1907
	.p2align 4,,10
	.p2align 3
.L2626:
	movq	8(%rax), %rcx
	movq	64(%rsp), %r10
	movq	%rdx, %r8
	addq	$1, %rcx
	cmpl	$8, %ecx
	jnb	.L2691
.L1892:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L1895
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L1895:
	testb	$2, %cl
	je	.L1896
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L1896:
	andl	$1, %ecx
	je	.L1898
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L1898
	.p2align 4,,10
	.p2align 3
.L2047:
	movq	%rax, 32(%rsp)
	movq	184(%rsp), %rcx
	xorl	%r8d, %r8d
	xorl	%edx, %edx
	leaq	384(%rsp), %rax
	movq	%rax, 152(%rsp)
.LEHB152:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy
.LEHE152:
	leaq	464(%rsp), %rsi
	leaq	16(%rax), %rdx
	movq	%rsi, 448(%rsp)
	movq	(%rax), %rcx
	movq	%rsi, 112(%rsp)
	cmpq	%rdx, %rcx
	jne	.L2057
	movq	%rsi, %r10
	movq	8(%rax), %rsi
	movq	%rdx, %r8
	leaq	1(%rsi), %rcx
	cmpl	$8, %ecx
	jnb	.L2692
.L2058:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L2061
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L2061:
	testb	$2, %cl
	je	.L2062
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L2062:
	andl	$1, %ecx
	je	.L2064
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L2064
	.p2align 4,,10
	.p2align 3
.L2081:
	movq	%rax, 32(%rsp)
	movq	192(%rsp), %rcx
	xorl	%r8d, %r8d
	xorl	%edx, %edx
	leaq	480(%rsp), %rax
	movq	%rax, 56(%rsp)
.LEHB153:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy
.LEHE153:
	leaq	560(%rsp), %rdi
	leaq	16(%rax), %rdx
	movq	%rdi, 544(%rsp)
	movq	(%rax), %rcx
	movq	%rdi, 120(%rsp)
	cmpq	%rdx, %rcx
	jne	.L2091
	movq	%rdi, %r10
	movq	8(%rax), %rdi
	movq	%rdx, %r8
	leaq	1(%rdi), %rcx
	cmpl	$8, %ecx
	jnb	.L2693
.L2092:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L2095
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L2095:
	testb	$2, %cl
	je	.L2096
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L2096:
	andl	$1, %ecx
	je	.L2098
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L2098
	.p2align 4,,10
	.p2align 3
.L2115:
	movq	%rax, 32(%rsp)
	movq	200(%rsp), %rcx
	xorl	%r8d, %r8d
	xorl	%edx, %edx
	leaq	576(%rsp), %rax
	movq	%rax, 232(%rsp)
.LEHB154:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy
.LEHE154:
	leaq	656(%rsp), %rdi
	leaq	16(%rax), %rdx
	movq	%rdi, 640(%rsp)
	movq	(%rax), %rcx
	movq	%rdi, 128(%rsp)
	cmpq	%rdx, %rcx
	jne	.L2125
	movq	%rdi, %r10
	movq	8(%rax), %rdi
	movq	%rdx, %r8
	leaq	1(%rdi), %rcx
	cmpl	$8, %ecx
	jnb	.L2694
.L2126:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L2129
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L2129:
	testb	$2, %cl
	je	.L2130
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L2130:
	andl	$1, %ecx
	je	.L2132
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L2132
	.p2align 4,,10
	.p2align 3
.L2149:
	movq	%rax, 32(%rsp)
	movq	208(%rsp), %rcx
	xorl	%r8d, %r8d
	xorl	%edx, %edx
	leaq	672(%rsp), %rax
	movq	%rax, 248(%rsp)
.LEHB155:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy
.LEHE155:
	leaq	752(%rsp), %rdi
	leaq	16(%rax), %rdx
	movq	%rdi, 736(%rsp)
	movq	(%rax), %rcx
	movq	%rdi, 136(%rsp)
	cmpq	%rdx, %rcx
	jne	.L2159
	movq	%rdi, %r10
	movq	8(%rax), %rdi
	movq	%rdx, %r8
	leaq	1(%rdi), %rcx
	cmpl	$8, %ecx
	jnb	.L2695
.L2160:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L2163
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L2163:
	testb	$2, %cl
	je	.L2164
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L2164:
	andl	$1, %ecx
	je	.L2166
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L2166
	.p2align 4,,10
	.p2align 3
.L2183:
	movq	%rax, 32(%rsp)
	movq	216(%rsp), %rcx
	xorl	%r8d, %r8d
	xorl	%edx, %edx
	leaq	768(%rsp), %rax
	movq	%rax, 264(%rsp)
.LEHB156:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy
.LEHE156:
	leaq	848(%rsp), %rdi
	leaq	16(%rax), %rdx
	movq	%rdi, 832(%rsp)
	movq	(%rax), %rcx
	movq	%rdi, 144(%rsp)
	cmpq	%rdx, %rcx
	jne	.L2193
	movq	%rdi, %r10
	movq	8(%rax), %rdi
	movq	%rdx, %r8
	leaq	1(%rdi), %rcx
	cmpl	$8, %ecx
	jnb	.L2696
.L2194:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L2197
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L2197:
	testb	$2, %cl
	je	.L2198
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L2198:
	andl	$1, %ecx
	je	.L2200
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L2200
.L2678:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L1874:
	movl	%r8d, %r9d
	movq	168(%rsp), %r15
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%r15,%r9)
	cmpl	%r10d, %r8d
	jb	.L1874
	leaq	(%r15,%r8), %r10
	addq	%rdx, %r8
	jmp	.L1873
.L2680:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L1989:
	movl	%r8d, %r9d
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%rdi,%r9)
	cmpl	%r10d, %r8d
	jb	.L1989
	leaq	(%rdi,%r8), %r10
	addq	%rdx, %r8
	jmp	.L1988
.L2684:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L1954:
	movl	%r8d, %r9d
	movq	136(%rsp), %r12
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%r12,%r9)
	cmpl	%r10d, %r8d
	jb	.L1954
	leaq	(%r12,%r8), %r10
	addq	%rdx, %r8
	jmp	.L1953
.L2682:
	movq	%rax, 112(%rsp)
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L1971:
	movl	%r8d, %r9d
	movq	88(%rsp), %rax
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%rax,%r9)
	cmpl	%r10d, %r8d
	jb	.L1971
	movq	%rax, %r11
	movq	112(%rsp), %rax
	leaq	(%r11,%r8), %r10
	addq	%rdx, %r8
	jmp	.L1970
.L2688:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L1919:
	movl	%r8d, %r9d
	movq	72(%rsp), %rbp
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, 0(%rbp,%r9)
	cmpl	%r10d, %r8d
	jb	.L1919
	leaq	0(%rbp,%r8), %r10
	addq	%rdx, %r8
	jmp	.L1918
.L2679:
	movq	%rax, 56(%rsp)
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L1997:
	movl	%r8d, %r9d
	movq	112(%rsp), %rax
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%rax,%r9)
	cmpl	%r10d, %r8d
	jb	.L1997
	movq	%rax, %r11
	movq	56(%rsp), %rax
	leaq	(%r11,%r8), %r10
	addq	%rdx, %r8
	jmp	.L1996
.L2686:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L1937:
	movl	%r8d, %r9d
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, 0(%rbp,%r9)
	cmpl	%r10d, %r8d
	jb	.L1937
	leaq	0(%rbp,%r8), %r10
	addq	%rdx, %r8
	jmp	.L1936
.L2681:
	movq	%rax, 112(%rsp)
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L1980:
	movl	%r8d, %r9d
	movq	144(%rsp), %rax
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%rax,%r9)
	cmpl	%r10d, %r8d
	jb	.L1980
	movq	%rax, %r11
	movq	112(%rsp), %rax
	leaq	(%r11,%r8), %r10
	addq	%rdx, %r8
	jmp	.L1979
.L2690:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L1902:
	movl	%r8d, %r9d
	movq	120(%rsp), %r15
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%r15,%r9)
	cmpl	%r10d, %r8d
	jb	.L1902
	leaq	(%r15,%r8), %r10
	addq	%rdx, %r8
	jmp	.L1901
.L2683:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L1963:
	movl	%r8d, %r9d
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%r12,%r9)
	cmpl	%r10d, %r8d
	jb	.L1963
	leaq	(%r12,%r8), %r10
	addq	%rdx, %r8
	jmp	.L1962
.L2687:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L1928:
	movl	%r8d, %r9d
	movq	128(%rsp), %rbp
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, 0(%rbp,%r9)
	cmpl	%r10d, %r8d
	jb	.L1928
	leaq	0(%rbp,%r8), %r10
	addq	%rdx, %r8
	jmp	.L1927
.L2685:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L1945:
	movl	%r8d, %r9d
	movq	80(%rsp), %r12
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%r12,%r9)
	cmpl	%r10d, %r8d
	jb	.L1945
	leaq	(%r12,%r8), %r10
	addq	%rdx, %r8
	jmp	.L1944
.L2689:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L1911:
	movl	%r8d, %r9d
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%r15,%r9)
	cmpl	%r10d, %r8d
	jb	.L1911
	leaq	(%r15,%r8), %r10
	addq	%rdx, %r8
	jmp	.L1910
.L2691:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L1893:
	movl	%r8d, %r9d
	movq	64(%rsp), %r15
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%r15,%r9)
	cmpl	%r10d, %r8d
	jb	.L1893
	leaq	(%r15,%r8), %r10
	addq	%rdx, %r8
	jmp	.L1892
	.p2align 4,,10
	.p2align 3
.L2676:
	movq	8(%rax), %rcx
	movq	%rdi, %r10
	movq	%rdx, %r8
	addq	$1, %rcx
	cmpl	$8, %ecx
	jnb	.L2697
.L2203:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L2206
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L2206:
	testb	$2, %cl
	je	.L2207
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L2207:
	andl	$1, %ecx
	je	.L2209
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L2209
	.p2align 4,,10
	.p2align 3
.L2672:
	cmpq	$15, %rdx
	jbe	.L2698
	movq	800(%rsp), %rcx
	cmpq	88(%rsp), %rcx
	jne	.L2182
	jmp	.L2181
	.p2align 4,,10
	.p2align 3
.L2671:
	movq	8(%rax), %rdi
	movq	%r12, %r10
	movq	%rdx, %r8
	leaq	1(%rdi), %rcx
	cmpl	$8, %ecx
	jnb	.L2699
.L2169:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L2172
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L2172:
	testb	$2, %cl
	je	.L2173
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L2173:
	andl	$1, %ecx
	je	.L2175
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L2175
	.p2align 4,,10
	.p2align 3
.L2667:
	cmpq	$15, %rdx
	jbe	.L2700
	movq	704(%rsp), %rcx
	cmpq	80(%rsp), %rcx
	jne	.L2148
	jmp	.L2147
	.p2align 4,,10
	.p2align 3
.L2666:
	movq	8(%rax), %rdi
	movq	%rbp, %r10
	movq	%rdx, %r8
	leaq	1(%rdi), %rcx
	cmpl	$8, %ecx
	jnb	.L2701
.L2135:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L2138
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L2138:
	testb	$2, %cl
	je	.L2139
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L2139:
	andl	$1, %ecx
	je	.L2141
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L2141
	.p2align 4,,10
	.p2align 3
.L2651:
	movq	8(%rax), %rsi
	movq	%r13, %r10
	movq	%rdx, %r8
	leaq	1(%rsi), %rcx
	cmpl	$8, %ecx
	jnb	.L2702
.L2033:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L2036
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L2036:
	testb	$2, %cl
	je	.L2037
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L2037:
	andl	$1, %ecx
	je	.L2039
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L2039
	.p2align 4,,10
	.p2align 3
.L2652:
	cmpq	$15, %rdx
	jbe	.L2703
	movq	416(%rsp), %rcx
	cmpq	104(%rsp), %rcx
	jne	.L2046
	jmp	.L2045
	.p2align 4,,10
	.p2align 3
.L2662:
	cmpq	$15, %rdx
	jbe	.L2704
	movq	608(%rsp), %rcx
	cmpq	72(%rsp), %rcx
	jne	.L2114
	jmp	.L2113
	.p2align 4,,10
	.p2align 3
.L2656:
	movq	8(%rax), %rdi
	movq	%r14, %r10
	movq	%rdx, %r8
	leaq	1(%rdi), %rcx
	cmpl	$8, %ecx
	jnb	.L2705
.L2067:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L2070
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L2070:
	testb	$2, %cl
	je	.L2071
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L2071:
	andl	$1, %ecx
	je	.L2073
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L2073
	.p2align 4,,10
	.p2align 3
.L2657:
	cmpq	$15, %rdx
	jbe	.L2706
	movq	512(%rsp), %rcx
	cmpq	64(%rsp), %rcx
	jne	.L2080
	jmp	.L2079
	.p2align 4,,10
	.p2align 3
.L2661:
	movq	8(%rax), %rdi
	movq	%r15, %r10
	movq	%rdx, %r8
	leaq	1(%rdi), %rcx
	cmpl	$8, %ecx
	jnb	.L2707
.L2101:
	xorl	%r9d, %r9d
	testb	$4, %cl
	je	.L2104
	movl	(%r8), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L2104:
	testb	$2, %cl
	je	.L2105
	movzwl	(%r8,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L2105:
	andl	$1, %ecx
	je	.L2107
	movzbl	(%r8,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L2107
	.p2align 4,,10
	.p2align 3
.L2674:
	movq	%rdi, %r10
	movq	8(%rax), %rdi
	movq	%rdx, %rcx
	leaq	1(%rdi), %r8
	cmpl	$8, %r8d
	jnb	.L2708
.L2185:
	xorl	%r9d, %r9d
	testb	$4, %r8b
	je	.L2188
	movl	(%rcx), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L2188:
	testb	$2, %r8b
	je	.L2189
	movzwl	(%rcx,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L2189:
	andl	$1, %r8d
	je	.L2200
	movzbl	(%rcx,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L2200
	.p2align 4,,10
	.p2align 3
.L2669:
	movq	%rdi, %r10
	movq	8(%rax), %rdi
	movq	%rdx, %rcx
	leaq	1(%rdi), %r8
	cmpl	$8, %r8d
	jnb	.L2709
.L2151:
	xorl	%r9d, %r9d
	testb	$4, %r8b
	je	.L2154
	movl	(%rcx), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L2154:
	testb	$2, %r8b
	je	.L2155
	movzwl	(%rcx,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L2155:
	andl	$1, %r8d
	je	.L2166
	movzbl	(%rcx,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L2166
	.p2align 4,,10
	.p2align 3
.L2664:
	movq	%rdi, %r10
	movq	8(%rax), %rdi
	movq	%rdx, %rcx
	leaq	1(%rdi), %r8
	cmpl	$8, %r8d
	jnb	.L2710
.L2117:
	xorl	%r9d, %r9d
	testb	$4, %r8b
	je	.L2120
	movl	(%rcx), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L2120:
	testb	$2, %r8b
	je	.L2121
	movzwl	(%rcx,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L2121:
	andl	$1, %r8d
	je	.L2132
	movzbl	(%rcx,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L2132
	.p2align 4,,10
	.p2align 3
.L2654:
	movq	8(%rax), %rsi
	movq	%rdi, %r10
	movq	%rdx, %rcx
	leaq	1(%rsi), %r8
	cmpl	$8, %r8d
	jnb	.L2711
.L2049:
	xorl	%r9d, %r9d
	testb	$4, %r8b
	je	.L2052
	movl	(%rcx), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L2052:
	testb	$2, %r8b
	je	.L2053
	movzwl	(%rcx,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L2053:
	andl	$1, %r8d
	je	.L2064
	movzbl	(%rcx,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L2064
	.p2align 4,,10
	.p2align 3
.L2659:
	movq	%rdi, %r10
	movq	8(%rax), %rdi
	movq	%rdx, %rcx
	leaq	1(%rdi), %r8
	cmpl	$8, %r8d
	jnb	.L2712
.L2083:
	xorl	%r9d, %r9d
	testb	$4, %r8b
	je	.L2086
	movl	(%rcx), %r9d
	movl	%r9d, (%r10)
	movl	$4, %r9d
.L2086:
	testb	$2, %r8b
	je	.L2087
	movzwl	(%rcx,%r9), %r11d
	movw	%r11w, (%r10,%r9)
	addq	$2, %r9
.L2087:
	andl	$1, %r8d
	je	.L2098
	movzbl	(%rcx,%r9), %ecx
	movb	%cl, (%r10,%r9)
	jmp	.L2098
.L2707:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L2102:
	movl	%r8d, %r9d
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%r15,%r9)
	cmpl	%r10d, %r8d
	jb	.L2102
	leaq	(%r15,%r8), %r10
	addq	%rdx, %r8
	jmp	.L2101
.L2699:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L2170:
	movl	%r8d, %r9d
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%r12,%r9)
	cmpl	%r10d, %r8d
	jb	.L2170
	leaq	(%r12,%r8), %r10
	addq	%rdx, %r8
	jmp	.L2169
.L2697:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L2204:
	movl	%r8d, %r9d
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%rdi,%r9)
	cmpl	%r10d, %r8d
	jb	.L2204
	leaq	(%rdi,%r8), %r10
	addq	%rdx, %r8
	jmp	.L2203
.L2705:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L2068:
	movl	%r8d, %r9d
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%r14,%r9)
	cmpl	%r10d, %r8d
	jb	.L2068
	leaq	(%r14,%r8), %r10
	addq	%rdx, %r8
	jmp	.L2067
.L2702:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L2034:
	movl	%r8d, %r9d
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, 0(%r13,%r9)
	cmpl	%r10d, %r8d
	jb	.L2034
	leaq	0(%r13,%r8), %r10
	addq	%rdx, %r8
	jmp	.L2033
.L2701:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L2136:
	movl	%r8d, %r9d
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, 0(%rbp,%r9)
	cmpl	%r10d, %r8d
	jb	.L2136
	leaq	0(%rbp,%r8), %r10
	addq	%rdx, %r8
	jmp	.L2135
.L2698:
	movq	800(%rsp), %rcx
	jmp	.L2181
.L2700:
	movq	704(%rsp), %rcx
	jmp	.L2147
.L2703:
	movq	416(%rsp), %rcx
	jmp	.L2045
.L2706:
	movq	512(%rsp), %rcx
	jmp	.L2079
.L2704:
	movq	608(%rsp), %rcx
	jmp	.L2113
.L2710:
	movl	%r8d, %r10d
	xorl	%ecx, %ecx
	andl	$-8, %r10d
.L2118:
	movl	%ecx, %r9d
	movq	128(%rsp), %rdi
	addl	$8, %ecx
	movq	(%rdx,%r9), %r11
	movq	%r11, (%rdi,%r9)
	cmpl	%r10d, %ecx
	jb	.L2118
	leaq	(%rdi,%rcx), %r10
	addq	%rdx, %rcx
	jmp	.L2117
.L2711:
	movl	%r8d, %r10d
	xorl	%ecx, %ecx
	andl	$-8, %r10d
.L2050:
	movl	%ecx, %r9d
	movq	112(%rsp), %rsi
	addl	$8, %ecx
	movq	(%rdx,%r9), %r11
	movq	%r11, (%rsi,%r9)
	cmpl	%r10d, %ecx
	jb	.L2050
	leaq	(%rsi,%rcx), %r10
	addq	%rdx, %rcx
	jmp	.L2049
.L2708:
	movl	%r8d, %r10d
	xorl	%ecx, %ecx
	andl	$-8, %r10d
.L2186:
	movl	%ecx, %r9d
	movq	144(%rsp), %rdi
	addl	$8, %ecx
	movq	(%rdx,%r9), %r11
	movq	%r11, (%rdi,%r9)
	cmpl	%r10d, %ecx
	jb	.L2186
	leaq	(%rdi,%rcx), %r10
	addq	%rdx, %rcx
	jmp	.L2185
.L2712:
	movl	%r8d, %r10d
	xorl	%ecx, %ecx
	andl	$-8, %r10d
.L2084:
	movl	%ecx, %r9d
	movq	120(%rsp), %rdi
	addl	$8, %ecx
	movq	(%rdx,%r9), %r11
	movq	%r11, (%rdi,%r9)
	cmpl	%r10d, %ecx
	jb	.L2084
	leaq	(%rdi,%rcx), %r10
	addq	%rdx, %rcx
	jmp	.L2083
.L2709:
	movl	%r8d, %r10d
	xorl	%ecx, %ecx
	andl	$-8, %r10d
.L2152:
	movl	%ecx, %r9d
	movq	136(%rsp), %rdi
	addl	$8, %ecx
	movq	(%rdx,%r9), %r11
	movq	%r11, (%rdi,%r9)
	cmpl	%r10d, %ecx
	jb	.L2152
	leaq	(%rdi,%rcx), %r10
	addq	%rdx, %rcx
	jmp	.L2151
.L2693:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L2093:
	movl	%r8d, %r9d
	movq	120(%rsp), %rdi
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%rdi,%r9)
	cmpl	%r10d, %r8d
	jb	.L2093
	leaq	(%rdi,%r8), %r10
	addq	%rdx, %r8
	jmp	.L2092
.L2695:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L2161:
	movl	%r8d, %r9d
	movq	136(%rsp), %rdi
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%rdi,%r9)
	cmpl	%r10d, %r8d
	jb	.L2161
	leaq	(%rdi,%r8), %r10
	addq	%rdx, %r8
	jmp	.L2160
.L2692:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L2059:
	movl	%r8d, %r9d
	movq	112(%rsp), %rsi
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%rsi,%r9)
	cmpl	%r10d, %r8d
	jb	.L2059
	leaq	(%rsi,%r8), %r10
	addq	%rdx, %r8
	jmp	.L2058
.L2694:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L2127:
	movl	%r8d, %r9d
	movq	128(%rsp), %rdi
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%rdi,%r9)
	cmpl	%r10d, %r8d
	jb	.L2127
	leaq	(%rdi,%r8), %r10
	addq	%rdx, %r8
	jmp	.L2126
.L2696:
	movl	%ecx, %r10d
	xorl	%r8d, %r8d
	andl	$-8, %r10d
.L2195:
	movl	%r8d, %r9d
	movq	144(%rsp), %rdi
	addl	$8, %r8d
	movq	(%rdx,%r9), %r11
	movq	%r11, (%rdi,%r9)
	cmpl	%r10d, %r8d
	jb	.L2195
	leaq	(%rdi,%r8), %r10
	addq	%rdx, %r8
	jmp	.L2194
.L2655:
	leaq	.LC10(%rip), %rcx
.LEHB157:
	call	_ZSt20__throw_length_errorPKc
.LEHE157:
.L2288:
	movq	%rax, %rbx
	vzeroupper
.L2253:
	movq	56(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L2254:
	movq	%rsi, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	384(%rsp), %rax
	movq	%rax, 152(%rsp)
.L2255:
	movq	152(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L2256:
	movq	96(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L2030:
	movq	184(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L2025:
	movq	192(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	200(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	208(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	216(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%rbx, %rcx
.LEHB158:
	call	_Unwind_Resume
.LEHE158:
.L2296:
	leaq	864(%rsp), %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L2246:
	movq	272(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	768(%rsp), %rax
	movq	%rax, 264(%rsp)
.L2247:
	movq	264(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L2248:
	movq	256(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	672(%rsp), %rax
	movq	%rax, 248(%rsp)
.L2249:
	movq	248(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L2250:
	movq	240(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	576(%rsp), %rax
	movq	%rax, 232(%rsp)
.L2251:
	movq	232(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L2252
.L2677:
.LEHB159:
	call	_ZSt25__throw_bad_function_callv
.LEHE159:
.L2658:
	leaq	480(%rsp), %rax
	leaq	.LC10(%rip), %rcx
	movq	%rax, 56(%rsp)
.LEHB160:
	call	_ZSt20__throw_length_errorPKc
.LEHE160:
.L2294:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L2247
.L2673:
	leaq	768(%rsp), %rax
	leaq	.LC10(%rip), %rcx
	movq	%rax, 264(%rsp)
.LEHB161:
	call	_ZSt20__throw_length_errorPKc
.LEHE161:
.L2668:
	leaq	672(%rsp), %rax
	leaq	.LC10(%rip), %rcx
	movq	%rax, 248(%rsp)
.LEHB162:
	call	_ZSt20__throw_length_errorPKc
.LEHE162:
.L2289:
	movq	%rax, %rbx
	vzeroupper
.L2252:
	movq	224(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	leaq	480(%rsp), %rax
	movq	%rax, 56(%rsp)
	jmp	.L2253
.L2286:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L2255
.L2653:
	leaq	384(%rsp), %rax
	leaq	.LC10(%rip), %rcx
	movq	%rax, 152(%rsp)
.LEHB163:
	call	_ZSt20__throw_length_errorPKc
.LEHE163:
.L2276:
	movq	%rax, %rbx
	vzeroupper
.L2236:
	movq	240(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L2237:
	movq	200(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L2238:
	movq	232(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L2239:
	movq	224(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L2240:
	movq	192(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L2241:
	movq	56(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1890:
	movq	184(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L2243:
	movq	152(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1885:
	movq	96(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L2244:
	leaq	320(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L1870:
	movq	280(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%rbx, %rcx
.LEHB164:
	call	_Unwind_Resume
.LEHE164:
.L2277:
	movq	%rax, %rbx
	vzeroupper
.L2235:
	movq	248(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L2236
.L2291:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L2250
.L2287:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L2254
.L2660:
	leaq	.LC10(%rip), %rcx
.LEHB165:
	call	_ZSt20__throw_length_errorPKc
.LEHE165:
.L2637:
	leaq	.LC10(%rip), %rcx
.LEHB166:
	call	_ZSt20__throw_length_errorPKc
.LEHE166:
.L2278:
	movq	%rax, %rbx
	vzeroupper
.L2234:
	movq	208(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L2235
.L2632:
	leaq	.LC10(%rip), %rcx
.LEHB167:
	call	_ZSt20__throw_length_errorPKc
.LEHE167:
.L2275:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L2237
.L2274:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L2238
.L2634:
	leaq	.LC10(%rip), %rcx
.LEHB168:
	call	_ZSt20__throw_length_errorPKc
.LEHE168:
.L2282:
	movq	%rax, %rbx
	vzeroupper
.L2230:
	movq	272(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L2231:
	movq	216(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L2232:
	movq	264(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L2233:
	movq	256(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L2234
.L2283:
	movq	%rsi, %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L2230
.L2639:
	leaq	.LC10(%rip), %rcx
.LEHB169:
	call	_ZSt20__throw_length_errorPKc
.LEHE169:
.L2279:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L2233
.L2627:
	leaq	.LC10(%rip), %rcx
.LEHB170:
	call	_ZSt20__throw_length_errorPKc
.LEHE170:
.L2272:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L2240
.L2629:
	leaq	.LC10(%rip), %rcx
.LEHB171:
	call	_ZSt20__throw_length_errorPKc
.LEHE171:
.L2273:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L2239
.L2269:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L2244
.L2298:
	movq	152(%rsp), %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1885
.L2665:
	leaq	.LC10(%rip), %rcx
.LEHB172:
	call	_ZSt20__throw_length_errorPKc
.LEHE172:
.L2295:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L2246
.L2292:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L2249
.L2675:
	leaq	.LC10(%rip), %rcx
.LEHB173:
	call	_ZSt20__throw_length_errorPKc
.LEHE173:
.L2293:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L2248
.L2670:
	leaq	.LC10(%rip), %rcx
.LEHB174:
	call	_ZSt20__throw_length_errorPKc
.LEHE174:
.L2290:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L2251
.L2663:
	leaq	576(%rsp), %rax
	leaq	.LC10(%rip), %rcx
	movq	%rax, 232(%rsp)
.LEHB175:
	call	_ZSt20__throw_length_errorPKc
.LEHE175:
.L2648:
	leaq	.LC10(%rip), %rcx
.LEHB176:
	call	_ZSt20__throw_length_errorPKc
.L2649:
	leaq	.LC10(%rip), %rcx
	call	_ZSt20__throw_length_errorPKc
.LEHE176:
.L2647:
.LEHB177:
	call	_ZSt25__throw_bad_function_callv
.LEHE177:
.L2284:
	leaq	448(%rsp), %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1890
.L2297:
.L2616:
	movq	%rsi, %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1870
.L2618:
	leaq	.LC10(%rip), %rcx
.LEHB178:
	call	_ZSt20__throw_length_errorPKc
.LEHE178:
.L2650:
	leaq	.LC10(%rip), %rcx
.LEHB179:
	call	_ZSt20__throw_length_errorPKc
.LEHE179:
.L2285:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L2256
.L2622:
	leaq	.LC10(%rip), %rcx
.LEHB180:
	call	_ZSt20__throw_length_errorPKc
.L2623:
	leaq	.LC10(%rip), %rcx
	call	_ZSt20__throw_length_errorPKc
.LEHE180:
.L2270:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L2243
.L2299:
	movq	56(%rsp), %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L1890
.L2624:
	leaq	.LC10(%rip), %rcx
.LEHB181:
	call	_ZSt20__throw_length_errorPKc
.L2625:
	leaq	.LC10(%rip), %rcx
	call	_ZSt20__throw_length_errorPKc
.LEHE181:
.L2642:
	leaq	.LC10(%rip), %rcx
.LEHB182:
	call	_ZSt20__throw_length_errorPKc
.LEHE182:
.L2281:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L2231
.L2280:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L2232
.L2644:
	leaq	.LC10(%rip), %rcx
.LEHB183:
	call	_ZSt20__throw_length_errorPKc
.LEHE183:
.L2619:
	leaq	.LC10(%rip), %rcx
.LEHB184:
	call	_ZSt20__throw_length_errorPKc
.LEHE184:
.L2620:
	leaq	.LC10(%rip), %rcx
.LEHB185:
	call	_ZSt20__throw_length_errorPKc
.LEHE185:
.L2268:
	jmp	.L2616
.L2271:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L2241
.L2300:
	movq	184(%rsp), %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L2025
.L2301:
	movq	96(%rsp), %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L2030
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA5475:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5475-.LLSDACSB5475
.LLSDACSB5475:
	.uleb128 .LEHB116-.LFB5475
	.uleb128 .LEHE116-.LEHB116
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB117-.LFB5475
	.uleb128 .LEHE117-.LEHB117
	.uleb128 .L2297-.LFB5475
	.uleb128 0
	.uleb128 .LEHB118-.LFB5475
	.uleb128 .LEHE118-.LEHB118
	.uleb128 .L2268-.LFB5475
	.uleb128 0
	.uleb128 .LEHB119-.LFB5475
	.uleb128 .LEHE119-.LEHB119
	.uleb128 .L2269-.LFB5475
	.uleb128 0
	.uleb128 .LEHB120-.LFB5475
	.uleb128 .LEHE120-.LEHB120
	.uleb128 .L2298-.LFB5475
	.uleb128 0
	.uleb128 .LEHB121-.LFB5475
	.uleb128 .LEHE121-.LEHB121
	.uleb128 .L2270-.LFB5475
	.uleb128 0
	.uleb128 .LEHB122-.LFB5475
	.uleb128 .LEHE122-.LEHB122
	.uleb128 .L2299-.LFB5475
	.uleb128 0
	.uleb128 .LEHB123-.LFB5475
	.uleb128 .LEHE123-.LEHB123
	.uleb128 .L2271-.LFB5475
	.uleb128 0
	.uleb128 .LEHB124-.LFB5475
	.uleb128 .LEHE124-.LEHB124
	.uleb128 .L2272-.LFB5475
	.uleb128 0
	.uleb128 .LEHB125-.LFB5475
	.uleb128 .LEHE125-.LEHB125
	.uleb128 .L2273-.LFB5475
	.uleb128 0
	.uleb128 .LEHB126-.LFB5475
	.uleb128 .LEHE126-.LEHB126
	.uleb128 .L2274-.LFB5475
	.uleb128 0
	.uleb128 .LEHB127-.LFB5475
	.uleb128 .LEHE127-.LEHB127
	.uleb128 .L2275-.LFB5475
	.uleb128 0
	.uleb128 .LEHB128-.LFB5475
	.uleb128 .LEHE128-.LEHB128
	.uleb128 .L2276-.LFB5475
	.uleb128 0
	.uleb128 .LEHB129-.LFB5475
	.uleb128 .LEHE129-.LEHB129
	.uleb128 .L2277-.LFB5475
	.uleb128 0
	.uleb128 .LEHB130-.LFB5475
	.uleb128 .LEHE130-.LEHB130
	.uleb128 .L2278-.LFB5475
	.uleb128 0
	.uleb128 .LEHB131-.LFB5475
	.uleb128 .LEHE131-.LEHB131
	.uleb128 .L2279-.LFB5475
	.uleb128 0
	.uleb128 .LEHB132-.LFB5475
	.uleb128 .LEHE132-.LEHB132
	.uleb128 .L2280-.LFB5475
	.uleb128 0
	.uleb128 .LEHB133-.LFB5475
	.uleb128 .LEHE133-.LEHB133
	.uleb128 .L2281-.LFB5475
	.uleb128 0
	.uleb128 .LEHB134-.LFB5475
	.uleb128 .LEHE134-.LEHB134
	.uleb128 .L2282-.LFB5475
	.uleb128 0
	.uleb128 .LEHB135-.LFB5475
	.uleb128 .LEHE135-.LEHB135
	.uleb128 .L2283-.LFB5475
	.uleb128 0
	.uleb128 .LEHB136-.LFB5475
	.uleb128 .LEHE136-.LEHB136
	.uleb128 .L2284-.LFB5475
	.uleb128 0
	.uleb128 .LEHB137-.LFB5475
	.uleb128 .LEHE137-.LEHB137
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB138-.LFB5475
	.uleb128 .LEHE138-.LEHB138
	.uleb128 .L2300-.LFB5475
	.uleb128 0
	.uleb128 .LEHB139-.LFB5475
	.uleb128 .LEHE139-.LEHB139
	.uleb128 .L2301-.LFB5475
	.uleb128 0
	.uleb128 .LEHB140-.LFB5475
	.uleb128 .LEHE140-.LEHB140
	.uleb128 .L2285-.LFB5475
	.uleb128 0
	.uleb128 .LEHB141-.LFB5475
	.uleb128 .LEHE141-.LEHB141
	.uleb128 .L2286-.LFB5475
	.uleb128 0
	.uleb128 .LEHB142-.LFB5475
	.uleb128 .LEHE142-.LEHB142
	.uleb128 .L2287-.LFB5475
	.uleb128 0
	.uleb128 .LEHB143-.LFB5475
	.uleb128 .LEHE143-.LEHB143
	.uleb128 .L2288-.LFB5475
	.uleb128 0
	.uleb128 .LEHB144-.LFB5475
	.uleb128 .LEHE144-.LEHB144
	.uleb128 .L2289-.LFB5475
	.uleb128 0
	.uleb128 .LEHB145-.LFB5475
	.uleb128 .LEHE145-.LEHB145
	.uleb128 .L2290-.LFB5475
	.uleb128 0
	.uleb128 .LEHB146-.LFB5475
	.uleb128 .LEHE146-.LEHB146
	.uleb128 .L2291-.LFB5475
	.uleb128 0
	.uleb128 .LEHB147-.LFB5475
	.uleb128 .LEHE147-.LEHB147
	.uleb128 .L2292-.LFB5475
	.uleb128 0
	.uleb128 .LEHB148-.LFB5475
	.uleb128 .LEHE148-.LEHB148
	.uleb128 .L2293-.LFB5475
	.uleb128 0
	.uleb128 .LEHB149-.LFB5475
	.uleb128 .LEHE149-.LEHB149
	.uleb128 .L2294-.LFB5475
	.uleb128 0
	.uleb128 .LEHB150-.LFB5475
	.uleb128 .LEHE150-.LEHB150
	.uleb128 .L2295-.LFB5475
	.uleb128 0
	.uleb128 .LEHB151-.LFB5475
	.uleb128 .LEHE151-.LEHB151
	.uleb128 .L2296-.LFB5475
	.uleb128 0
	.uleb128 .LEHB152-.LFB5475
	.uleb128 .LEHE152-.LEHB152
	.uleb128 .L2286-.LFB5475
	.uleb128 0
	.uleb128 .LEHB153-.LFB5475
	.uleb128 .LEHE153-.LEHB153
	.uleb128 .L2288-.LFB5475
	.uleb128 0
	.uleb128 .LEHB154-.LFB5475
	.uleb128 .LEHE154-.LEHB154
	.uleb128 .L2290-.LFB5475
	.uleb128 0
	.uleb128 .LEHB155-.LFB5475
	.uleb128 .LEHE155-.LEHB155
	.uleb128 .L2292-.LFB5475
	.uleb128 0
	.uleb128 .LEHB156-.LFB5475
	.uleb128 .LEHE156-.LEHB156
	.uleb128 .L2294-.LFB5475
	.uleb128 0
	.uleb128 .LEHB157-.LFB5475
	.uleb128 .LEHE157-.LEHB157
	.uleb128 .L2287-.LFB5475
	.uleb128 0
	.uleb128 .LEHB158-.LFB5475
	.uleb128 .LEHE158-.LEHB158
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB159-.LFB5475
	.uleb128 .LEHE159-.LEHB159
	.uleb128 .L2296-.LFB5475
	.uleb128 0
	.uleb128 .LEHB160-.LFB5475
	.uleb128 .LEHE160-.LEHB160
	.uleb128 .L2288-.LFB5475
	.uleb128 0
	.uleb128 .LEHB161-.LFB5475
	.uleb128 .LEHE161-.LEHB161
	.uleb128 .L2294-.LFB5475
	.uleb128 0
	.uleb128 .LEHB162-.LFB5475
	.uleb128 .LEHE162-.LEHB162
	.uleb128 .L2292-.LFB5475
	.uleb128 0
	.uleb128 .LEHB163-.LFB5475
	.uleb128 .LEHE163-.LEHB163
	.uleb128 .L2286-.LFB5475
	.uleb128 0
	.uleb128 .LEHB164-.LFB5475
	.uleb128 .LEHE164-.LEHB164
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB165-.LFB5475
	.uleb128 .LEHE165-.LEHB165
	.uleb128 .L2289-.LFB5475
	.uleb128 0
	.uleb128 .LEHB166-.LFB5475
	.uleb128 .LEHE166-.LEHB166
	.uleb128 .L2278-.LFB5475
	.uleb128 0
	.uleb128 .LEHB167-.LFB5475
	.uleb128 .LEHE167-.LEHB167
	.uleb128 .L2275-.LFB5475
	.uleb128 0
	.uleb128 .LEHB168-.LFB5475
	.uleb128 .LEHE168-.LEHB168
	.uleb128 .L2276-.LFB5475
	.uleb128 0
	.uleb128 .LEHB169-.LFB5475
	.uleb128 .LEHE169-.LEHB169
	.uleb128 .L2279-.LFB5475
	.uleb128 0
	.uleb128 .LEHB170-.LFB5475
	.uleb128 .LEHE170-.LEHB170
	.uleb128 .L2272-.LFB5475
	.uleb128 0
	.uleb128 .LEHB171-.LFB5475
	.uleb128 .LEHE171-.LEHB171
	.uleb128 .L2273-.LFB5475
	.uleb128 0
	.uleb128 .LEHB172-.LFB5475
	.uleb128 .LEHE172-.LEHB172
	.uleb128 .L2291-.LFB5475
	.uleb128 0
	.uleb128 .LEHB173-.LFB5475
	.uleb128 .LEHE173-.LEHB173
	.uleb128 .L2295-.LFB5475
	.uleb128 0
	.uleb128 .LEHB174-.LFB5475
	.uleb128 .LEHE174-.LEHB174
	.uleb128 .L2293-.LFB5475
	.uleb128 0
	.uleb128 .LEHB175-.LFB5475
	.uleb128 .LEHE175-.LEHB175
	.uleb128 .L2290-.LFB5475
	.uleb128 0
	.uleb128 .LEHB176-.LFB5475
	.uleb128 .LEHE176-.LEHB176
	.uleb128 .L2301-.LFB5475
	.uleb128 0
	.uleb128 .LEHB177-.LFB5475
	.uleb128 .LEHE177-.LEHB177
	.uleb128 .L2284-.LFB5475
	.uleb128 0
	.uleb128 .LEHB178-.LFB5475
	.uleb128 .LEHE178-.LEHB178
	.uleb128 .L2297-.LFB5475
	.uleb128 0
	.uleb128 .LEHB179-.LFB5475
	.uleb128 .LEHE179-.LEHB179
	.uleb128 .L2285-.LFB5475
	.uleb128 0
	.uleb128 .LEHB180-.LFB5475
	.uleb128 .LEHE180-.LEHB180
	.uleb128 .L2298-.LFB5475
	.uleb128 0
	.uleb128 .LEHB181-.LFB5475
	.uleb128 .LEHE181-.LEHB181
	.uleb128 .L2299-.LFB5475
	.uleb128 0
	.uleb128 .LEHB182-.LFB5475
	.uleb128 .LEHE182-.LEHB182
	.uleb128 .L2281-.LFB5475
	.uleb128 0
	.uleb128 .LEHB183-.LFB5475
	.uleb128 .LEHE183-.LEHB183
	.uleb128 .L2282-.LFB5475
	.uleb128 0
	.uleb128 .LEHB184-.LFB5475
	.uleb128 .LEHE184-.LEHB184
	.uleb128 .L2297-.LFB5475
	.uleb128 0
	.uleb128 .LEHB185-.LFB5475
	.uleb128 .LEHE185-.LEHB185
	.uleb128 .L2268-.LFB5475
	.uleb128 0
.LLSDACSE5475:
	.section	.text$_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE6verifyENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERKSt8functionIFvSt17basic_string_viewIcSC_EEE,"x"
	.linkonce discard
	.seh_endproc
	.section	.text$_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE14trace_evaluateERKNS_8PositionERNS1_16AccumulatorStackEPNS1_17AccumulatorCaches5CacheILj128EEE,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE14trace_evaluateERKNS_8PositionERNS1_16AccumulatorStackEPNS1_17AccumulatorCaches5CacheILj128EEE
	.def	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE14trace_evaluateERKNS_8PositionERNS1_16AccumulatorStackEPNS1_17AccumulatorCaches5CacheILj128EEE;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE14trace_evaluateERKNS_8PositionERNS1_16AccumulatorStackEPNS1_17AccumulatorCaches5CacheILj128EEE
_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE14trace_evaluateERKNS_8PositionERNS1_16AccumulatorStackEPNS1_17AccumulatorCaches5CacheILj128EEE:
.LFB5476:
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
	subq	$344, %rsp
	.seh_stackalloc	344
	vmovups	%xmm6, 272(%rsp)
	.seh_savexmm	%xmm6, 272
	vmovups	%xmm7, 288(%rsp)
	.seh_savexmm	%xmm7, 288
	vmovups	%xmm8, 304(%rsp)
	.seh_savexmm	%xmm8, 304
	vmovups	%xmm9, 320(%rsp)
	.seh_savexmm	%xmm9, 320
	.seh_endprologue
	vpxor	%xmm0, %xmm0, %xmm0
	leaq	159(%rsp), %rax
	vmovdqu	%ymm0, (%rcx)
	andq	$-64, %rax
	vmovdqu	%ymm0, 32(%rcx)
	movq	%rax, 64(%rsp)
	leaq	128(%rax), %r15
	movq	.refptr.board(%rip), %rax
	movq	%rdx, 424(%rsp)
	movq	(%rax), %rax
	movq	%r8, 432(%rsp)
	movq	%r9, 440(%rsp)
	vmovdqu	28(%rax), %xmm0
	vpaddd	44(%rax), %xmm0, %xmm0
	movq	%rcx, 56(%rsp)
	vpaddd	60(%rax), %xmm0, %xmm0
	movl	$0, 40(%rsp)
	movq	$0, 48(%rsp)
	vpsrldq	$8, %xmm0, %xmm1
	movq	%rcx, 416(%rsp)
	vpaddd	%xmm1, %xmm0, %xmm0
	vpsrldq	$4, %xmm0, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vmovd	%xmm0, %eax
	leal	2(%rax), %edx
	subl	$1, %eax
	cmovs	%edx, %eax
	sarl	$2, %eax
	cltq
	movq	%rax, 64(%rcx)
.L2727:
	movq	424(%rsp), %rax
	movq	448(%rsp), %r9
	movq	432(%rsp), %rdx
	movq	440(%rsp), %rcx
	movq	(%rax), %r8
	vzeroupper
	call	_ZN9Stockfish4Eval4NNUE16AccumulatorStack8evaluateILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEvRKNS_8PositionERKNS1_18FeatureTransformerIXT_EXT0_EEERNS1_17AccumulatorCaches5CacheIXT_EEE
	movq	440(%rsp), %rcx
	call	_ZNK9Stockfish4Eval4NNUE16AccumulatorStack6latestEv
	movslq	40(%rsp), %r8
	vmovdqu	.LC7(%rip), %ymm2
	vpxor	%xmm1, %xmm1, %xmm1
	movq	%rax, %rcx
	movq	64(%rsp), %rdi
	movq	48(%rsp), %rbx
	movq	.refptr.board(%rip), %rax
	vmovdqu	.LC2(%rip), %ymm0
	movq	(%rax), %rax
	movslq	(%rax), %rdx
	movl	%edx, %eax
	leaq	(%r8,%rdx,8), %r9
	salq	$8, %rdx
	xorl	$1, %eax
	movl	12928(%rcx,%r9,4), %r9d
	cltq
	leaq	(%r8,%rax,8), %r8
	salq	$8, %rax
	subl	12928(%rcx,%r8,4), %r9d
	leaq	12416(%rcx,%rdx), %r8
	leaq	12544(%rcx,%rdx), %rdx
	vpmaxsw	(%r8), %ymm1, %ymm4
	vpmaxsw	(%rdx), %ymm1, %ymm3
	movl	%r9d, 72(%rsp)
	vpmaxsw	32(%r8), %ymm1, %ymm5
	vpminsw	%ymm2, %ymm4, %ymm4
	vpminsw	%ymm2, %ymm3, %ymm3
	vpmullw	%ymm4, %ymm3, %ymm3
	vpmaxsw	32(%rdx), %ymm1, %ymm4
	vpminsw	%ymm2, %ymm5, %ymm5
	vpminsw	%ymm2, %ymm4, %ymm4
	vpmullw	%ymm5, %ymm4, %ymm4
	vpmaxsw	96(%rdx), %ymm1, %ymm5
	vpsrlw	$9, %ymm3, %ymm3
	vpminsw	%ymm2, %ymm5, %ymm5
	vpand	%ymm3, %ymm0, %ymm3
	vpsrlw	$9, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm4
	vpackuswb	%ymm4, %ymm3, %ymm3
	vpmaxsw	64(%rdx), %ymm1, %ymm4
	leaq	12416(%rcx,%rax), %rdx
	vpermq	$216, %ymm3, %ymm3
	leaq	12544(%rcx,%rax), %rax
	leaq	__emutls_v._ZGVZN9Stockfish4Eval4NNUE19NetworkArchitectureILj128ELi15ELi32EE9propagateEPKhE6buffer(%rip), %rcx
	vmovdqu	%ymm3, (%rdi)
	vpmaxsw	64(%r8), %ymm1, %ymm3
	vpminsw	%ymm2, %ymm4, %ymm4
	vpminsw	%ymm2, %ymm3, %ymm3
	vpmullw	%ymm4, %ymm3, %ymm3
	vpmaxsw	96(%r8), %ymm1, %ymm4
	vpminsw	%ymm2, %ymm4, %ymm4
	vpmullw	%ymm5, %ymm4, %ymm4
	vpmaxsw	32(%rax), %ymm1, %ymm5
	vpsrlw	$9, %ymm3, %ymm3
	vpminsw	%ymm2, %ymm5, %ymm5
	vpand	%ymm3, %ymm0, %ymm3
	vpsrlw	$9, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm4
	vpackuswb	%ymm4, %ymm3, %ymm3
	vpmaxsw	(%rax), %ymm1, %ymm4
	vpermq	$216, %ymm3, %ymm3
	vmovdqu	%ymm3, 32(%rdi)
	vpmaxsw	(%rdx), %ymm1, %ymm3
	vpminsw	%ymm2, %ymm4, %ymm4
	vpminsw	%ymm2, %ymm3, %ymm3
	vpmullw	%ymm4, %ymm3, %ymm3
	vpmaxsw	32(%rdx), %ymm1, %ymm4
	vpminsw	%ymm2, %ymm4, %ymm4
	vpmullw	%ymm5, %ymm4, %ymm4
	vpsrlw	$9, %ymm3, %ymm3
	vpand	%ymm3, %ymm0, %ymm3
	vpsrlw	$9, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm4
	vpackuswb	%ymm4, %ymm3, %ymm3
	vpmaxsw	64(%rdx), %ymm1, %ymm4
	vpermq	$216, %ymm3, %ymm3
	vmovdqu	%ymm3, 64(%rdi)
	vpmaxsw	64(%rax), %ymm1, %ymm3
	vpminsw	%ymm2, %ymm4, %ymm4
	vpminsw	%ymm2, %ymm3, %ymm3
	vpmullw	%ymm4, %ymm3, %ymm3
	vpmaxsw	96(%rax), %ymm1, %ymm4
	vpmaxsw	96(%rdx), %ymm1, %ymm1
	movq	424(%rsp), %rax
	vpminsw	%ymm2, %ymm1, %ymm1
	vpminsw	%ymm2, %ymm4, %ymm4
	vpmullw	%ymm1, %ymm4, %ymm4
	vpsrlw	$9, %ymm3, %ymm3
	vpand	%ymm3, %ymm0, %ymm1
	vpsrlw	$9, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm3
	vpackuswb	%ymm3, %ymm1, %ymm1
	vpermq	$216, %ymm1, %ymm1
	vmovdqu	%ymm1, 96(%rdi)
	addq	8(%rax), %rbx
	vzeroupper
	call	__emutls_get_address
	leaq	__emutls_v._ZZN9Stockfish4Eval4NNUE19NetworkArchitectureILj128ELi15ELi32EE9propagateEPKhE6buffer(%rip), %rcx
	movq	%rax, %rsi
	call	__emutls_get_address
	cmpb	$0, (%rsi)
	vmovdqu	.LC2(%rip), %ymm0
	movq	%rax, %rdx
	je	.L2741
.L2714:
	vmovdqu	(%rbx), %ymm1
	movq	64(%rsp), %r8
	leaq	64(%rbx), %rcx
	vmovdqu	%ymm1, (%rdx)
	vmovdqu	32(%rbx), %ymm1
	vmovdqu	%ymm1, 32(%rdx)
	jmp	.L2716
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L2715:
	addq	$1, %r8
	addq	$1, %rcx
	cmpq	%r8, %r15
	je	.L2742
.L2716:
	movzbl	(%r8), %eax
	testb	%al, %al
	je	.L2715
	movsbl	(%rcx), %r9d
	imull	%eax, %r9d
	addl	%r9d, (%rdx)
	movsbl	128(%rcx), %r9d
	imull	%eax, %r9d
	addl	%r9d, 4(%rdx)
	movsbl	256(%rcx), %r9d
	imull	%eax, %r9d
	addl	%r9d, 8(%rdx)
	movsbl	384(%rcx), %r9d
	imull	%eax, %r9d
	addl	%r9d, 12(%rdx)
	movsbl	512(%rcx), %r9d
	imull	%eax, %r9d
	addl	%r9d, 16(%rdx)
	movsbl	640(%rcx), %r9d
	imull	%eax, %r9d
	addl	%r9d, 20(%rdx)
	movsbl	768(%rcx), %r9d
	imull	%eax, %r9d
	addl	%r9d, 24(%rdx)
	movsbl	896(%rcx), %r9d
	imull	%eax, %r9d
	addl	%r9d, 28(%rdx)
	movsbl	1024(%rcx), %r9d
	imull	%eax, %r9d
	addl	%r9d, 32(%rdx)
	movsbl	1152(%rcx), %r9d
	imull	%eax, %r9d
	addl	%r9d, 36(%rdx)
	movsbl	1280(%rcx), %r9d
	imull	%eax, %r9d
	addl	%r9d, 40(%rdx)
	movsbl	1408(%rcx), %r9d
	imull	%eax, %r9d
	addl	%r9d, 44(%rdx)
	movsbl	1536(%rcx), %r9d
	imull	%eax, %r9d
	addl	%r9d, 48(%rdx)
	movsbl	1664(%rcx), %r9d
	imull	%eax, %r9d
	addl	%r9d, 52(%rdx)
	movsbl	1792(%rcx), %r9d
	imull	%eax, %r9d
	addl	%r9d, 56(%rdx)
	movsbl	1920(%rcx), %r9d
	imull	%r9d, %eax
	addl	%eax, 60(%rdx)
	addq	$1, %r8
	addq	$1, %rcx
	cmpq	%r8, %r15
	jne	.L2716
.L2742:
	movslq	(%rdx), %rcx
	movl	$127, %ebp
	movslq	4(%rdx), %r8
	movslq	8(%rdx), %r9
	movslq	12(%rdx), %r10
	imulq	%rcx, %rcx
	movq	%r8, %r13
	movslq	16(%rdx), %r11
	movslq	20(%rdx), %rsi
	movq	%r10, %r12
	movslq	24(%rdx), %rdi
	movslq	28(%rdx), %rax
	vpmovsxdq	32(%rdx), %ymm4
	sarq	$19, %rcx
	vpsrlq	$32, %ymm4, %ymm3
	vpmuludq	%ymm4, %ymm4, %ymm1
	cmpq	%rbp, %rcx
	cmovg	%rbp, %rcx
	imulq	%r8, %r8
	vpmuludq	%ymm4, %ymm3, %ymm3
	movzbl	%cl, %ecx
	sarq	$19, %r8
	cmpq	%rbp, %r8
	cmovg	%rbp, %r8
	imulq	%r9, %r9
	vpaddq	%ymm3, %ymm3, %ymm3
	movzbl	%r8b, %r8d
	vpsllq	$32, %ymm3, %ymm3
	sarq	$19, %r9
	vpaddq	%ymm3, %ymm1, %ymm1
	cmpq	%rbp, %r9
	vpsrlq	$19, %ymm1, %ymm3
	cmovg	%rbp, %r9
	imulq	%r10, %r10
	vpsrad	$19, %ymm1, %ymm1
	movzbl	%r9b, %r9d
	vpblendd	$85, %ymm3, %ymm1, %ymm1
	vpbroadcastq	.LC32(%rip), %ymm3
	sarq	$19, %r10
	cmpq	%rbp, %r10
	vpcmpgtq	%ymm3, %ymm1, %ymm4
	cmovg	%rbp, %r10
	imulq	%r11, %r11
	movzbl	%r10b, %r10d
	vpblendvb	%ymm4, %ymm3, %ymm1, %ymm1
	vpshufb	.LC29(%rip), %ymm1, %ymm3
	sarq	$19, %r11
	vpshufb	.LC30(%rip), %ymm1, %ymm1
	cmpq	%rbp, %r11
	vpermq	$78, %ymm3, %ymm3
	cmovg	%rbp, %r11
	imulq	%rsi, %rsi
	vpor	%ymm3, %ymm1, %ymm1
	vmovd	%xmm1, 136(%rdx)
	movzbl	%r11b, %r11d
	sarq	$19, %rsi
	cmpq	%rbp, %rsi
	cmovg	%rbp, %rsi
	imulq	%rdi, %rdi
	movzbl	%sil, %esi
	sarq	$19, %rdi
	cmpq	%rbp, %rdi
	cmovg	%rbp, %rdi
	imulq	%rax, %rax
	movzbl	%dil, %edi
	sarq	$19, %rax
	cmpq	%rbp, %rax
	cmovg	%rbp, %rax
	movzbl	%al, %eax
	salq	$8, %rax
	orq	%rdi, %rax
	salq	$8, %rax
	orq	%rsi, %rax
	salq	$8, %rax
	orq	%r11, %rax
	salq	$8, %rax
	orq	%r10, %rax
	salq	$8, %rax
	orq	%r9, %rax
	salq	$8, %rax
	orq	%r8, %rax
	salq	$8, %rax
	orq	%rcx, %rax
	movl	$127, %ecx
	movq	%rax, 128(%rdx)
	movslq	48(%rdx), %rax
	imulq	%rax, %rax
	sarq	$19, %rax
	cmpq	%rcx, %rax
	cmovg	%rcx, %rax
	movb	%al, 140(%rdx)
	movslq	52(%rdx), %rax
	imulq	%rax, %rax
	sarq	$19, %rax
	cmpq	%rcx, %rax
	cmovg	%rcx, %rax
	movb	%al, 141(%rdx)
	movslq	56(%rdx), %rax
	movl	%eax, 44(%rsp)
	imulq	%rax, %rax
	sarq	$19, %rax
	cmpq	%rcx, %rax
	cmovg	%rcx, %rax
	movl	$6, %ecx
	sarx	%ecx, (%rdx), %edi
	sarx	%ecx, 8(%rdx), %esi
	sarx	%ecx, 16(%rdx), %r11d
	sarx	%ecx, 20(%rdx), %ebp
	sarx	%ecx, 24(%rdx), %r10d
	movl	%ecx, %r9d
	movb	%al, 142(%rdx)
	xorl	%eax, %eax
	testl	%edi, %edi
	cmovs	%eax, %edi
	movl	$127, %eax
	cmpl	%eax, %edi
	cmovg	%eax, %edi
	sarl	$6, %r13d
	movl	$0, %eax
	cmovs	%eax, %r13d
	movl	$127, %eax
	vmovd	%edi, %xmm1
	leaq	256(%rdx), %rdi
	cmpl	%eax, %r13d
	cmovg	%eax, %r13d
	xorl	%eax, %eax
	testl	%esi, %esi
	cmovs	%eax, %esi
	movl	$127, %eax
	vpinsrb	$1, %r13d, %xmm1, %xmm1
	cmpl	%eax, %esi
	cmovg	%eax, %esi
	sarl	$6, %r12d
	movl	$0, %eax
	cmovs	%eax, %r12d
	movl	$127, %eax
	vmovd	%esi, %xmm9
	cmpl	%eax, %r12d
	cmovg	%eax, %r12d
	xorl	%eax, %eax
	testl	%r11d, %r11d
	cmovs	%eax, %r11d
	movl	$127, %eax
	vpinsrb	$1, %r12d, %xmm9, %xmm9
	cmpl	%eax, %r11d
	vpunpcklwd	%xmm9, %xmm1, %xmm9
	cmovg	%eax, %r11d
	xorl	%eax, %eax
	testl	%ebp, %ebp
	cmovs	%eax, %ebp
	movl	$127, %eax
	vmovd	%r11d, %xmm5
	cmpl	%eax, %ebp
	cmovg	%eax, %ebp
	xorl	%eax, %eax
	testl	%r10d, %r10d
	cmovs	%eax, %r10d
	movl	$127, %eax
	vpinsrb	$1, %ebp, %xmm5, %xmm5
	leaq	384(%rdx), %rbp
	cmpl	%eax, %r10d
	cmovle	%r10d, %eax
	sarx	%ecx, 28(%rdx), %r10d
	sarx	%r9d, 32(%rdx), %ecx
	movl	%eax, 76(%rsp)
	xorl	%eax, %eax
	testl	%r10d, %r10d
	cmovs	%eax, %r10d
	movl	$127, %eax
	cmpl	%eax, %r10d
	cmovle	%r10d, %eax
	sarx	%r9d, 36(%rdx), %r10d
	movl	%eax, 80(%rsp)
	xorl	%eax, %eax
	testl	%ecx, %ecx
	cmovs	%eax, %ecx
	movl	$127, %eax
	cmpl	%eax, %ecx
	cmovg	%eax, %ecx
	xorl	%eax, %eax
	testl	%r10d, %r10d
	cmovs	%eax, %r10d
	movl	$127, %eax
	vmovd	%ecx, %xmm3
	cmpl	%eax, %r10d
	cmovg	%eax, %r10d
	sarx	%r9d, 40(%rdx), %eax
	xorl	%r8d, %r8d
	testl	%eax, %eax
	cmovs	%r8d, %eax
	movl	$127, %r8d
	vpinsrb	$1, %r10d, %xmm3, %xmm3
	cmpl	%r8d, %eax
	cmovg	%r8d, %eax
	sarx	%r9d, 44(%rdx), %r8d
	testl	%r8d, %r8d
	movl	%r8d, %r14d
	movl	$0, %r8d
	vmovd	76(%rsp), %xmm8
	vpinsrb	$1, 80(%rsp), %xmm8, %xmm8
	cmovs	%r8d, %r14d
	movl	$127, %r8d
	vmovd	%eax, %xmm7
	vpunpcklwd	%xmm8, %xmm5, %xmm5
	cmpl	%r8d, %r14d
	cmovle	%r14d, %r8d
	movl	%r8d, 84(%rsp)
	movl	%r9d, %r8d
	sarx	%r8d, 48(%rdx), %r8d
	movl	%r8d, %r14d
	testl	%r8d, %r8d
	movl	$0, %r8d
	vpinsrb	$1, 84(%rsp), %xmm7, %xmm7
	cmovns	%r14d, %r8d
	movl	$127, %r14d
	vpunpcklwd	%xmm7, %xmm3, %xmm1
	cmpl	$127, %r8d
	cmovle	%r8d, %r14d
	movl	$6, %r8d
	movl	%r14d, 88(%rsp)
	sarx	%r8d, 52(%rdx), %r14d
	xorl	%r8d, %r8d
	testl	%r14d, %r14d
	cmovns	%r14d, %r8d
	movl	$127, %r14d
	vmovd	88(%rsp), %xmm4
	cmpl	$127, %r8d
	cmovle	%r8d, %r14d
	movl	$0, %r8d
	movl	%r14d, 92(%rsp)
	movl	44(%rsp), %r14d
	vpinsrb	$1, 92(%rsp), %xmm4, %xmm4
	sarl	$6, %r14d
	cmovs	%r8d, %r14d
	movl	$127, %r8d
	cmpl	%r8d, %r14d
	cmovg	%r8d, %r14d
	xorl	%r9d, %r9d
	movl	$6, %r8d
	sarx	%r8d, 60(%rdx), %r8d
	testl	%r8d, %r8d
	cmovs	%r9d, %r8d
	movl	$127, %r9d
	vmovd	%r14d, %xmm6
	cmpl	$127, %r8d
	cmovg	%r9d, %r8d
	xorl	%r11d, %r11d
	vpinsrb	$1, %r8d, %xmm6, %xmm6
	vpunpcklwd	%xmm6, %xmm4, %xmm3
	vpunpckldq	%xmm5, %xmm9, %xmm4
	vpunpckldq	%xmm3, %xmm1, %xmm1
	vpunpcklqdq	%xmm1, %xmm4, %xmm1
	vmovdqu	%xmm1, 192(%rdx)
	movq	199(%rdx), %rax
	vmovq	%xmm1, 143(%rdx)
	movq	%rax, 150(%rdx)
	vmovdqu	2176(%rbx), %ymm1
	leaq	2304(%rbx), %rax
	vmovdqu	%ymm1, 256(%rdx)
	vmovdqu	2208(%rbx), %ymm1
	vmovdqu	%ymm1, 32(%rdi)
	vmovdqu	2240(%rbx), %ymm1
	vmovdqu	%ymm1, 64(%rdi)
	vmovdqu	2272(%rbx), %ymm1
	vmovdqu	%ymm1, 96(%rdi)
	jmp	.L2718
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L2722:
	addq	$1, %r11
	addq	$1, %rax
	cmpq	$30, %r11
	je	.L2743
.L2718:
	movzbl	128(%rdx,%r11), %ecx
	testb	%cl, %cl
	je	.L2722
	cmpq	%rax, %rbp
	jbe	.L2728
	leaq	993(%rax), %r8
	cmpq	%r8, %rdi
	jb	.L2720
.L2728:
	vpand	32(%rax), %ymm0, %ymm4
	vpand	(%rax), %ymm0, %ymm1
	vmovd	%ecx, %xmm3
	addq	$1, %r11
	vpand	96(%rax), %ymm0, %ymm5
	vpbroadcastw	%xmm3, %ymm3
	addq	$1, %rax
	vpackuswb	%ymm4, %ymm1, %ymm1
	vpand	63(%rax), %ymm0, %ymm4
	vpand	223(%rax), %ymm0, %ymm6
	vpermq	$216, %ymm1, %ymm1
	vpand	479(%rax), %ymm0, %ymm7
	vpackuswb	%ymm5, %ymm4, %ymm4
	vpand	%ymm1, %ymm0, %ymm1
	vpand	159(%rax), %ymm0, %ymm5
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm4
	vpackuswb	%ymm4, %ymm1, %ymm1
	vpand	127(%rax), %ymm0, %ymm4
	vpermq	$216, %ymm1, %ymm1
	vpackuswb	%ymm5, %ymm4, %ymm4
	vpand	191(%rax), %ymm0, %ymm5
	vpand	%ymm1, %ymm0, %ymm1
	vpermq	$216, %ymm4, %ymm4
	vpackuswb	%ymm6, %ymm5, %ymm5
	vpand	%ymm4, %ymm0, %ymm4
	vpand	351(%rax), %ymm0, %ymm6
	vpermq	$216, %ymm5, %ymm5
	vpand	%ymm5, %ymm0, %ymm5
	vpackuswb	%ymm5, %ymm4, %ymm4
	vpand	255(%rax), %ymm0, %ymm5
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm4
	vpackuswb	%ymm4, %ymm1, %ymm1
	vpand	287(%rax), %ymm0, %ymm4
	vpermq	$216, %ymm1, %ymm1
	vpackuswb	%ymm4, %ymm5, %ymm5
	vpand	319(%rax), %ymm0, %ymm4
	vpand	%ymm1, %ymm0, %ymm1
	vpermq	$216, %ymm5, %ymm5
	vpackuswb	%ymm6, %ymm4, %ymm4
	vpand	%ymm5, %ymm0, %ymm5
	vpand	415(%rax), %ymm0, %ymm6
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm4
	vpackuswb	%ymm4, %ymm5, %ymm5
	vpand	383(%rax), %ymm0, %ymm4
	vpermq	$216, %ymm5, %ymm5
	vpackuswb	%ymm6, %ymm4, %ymm4
	vpand	447(%rax), %ymm0, %ymm6
	vpand	%ymm5, %ymm0, %ymm5
	vpermq	$216, %ymm4, %ymm4
	vpackuswb	%ymm7, %ymm6, %ymm6
	vpand	%ymm4, %ymm0, %ymm4
	vpand	735(%rax), %ymm0, %ymm7
	vpermq	$216, %ymm6, %ymm6
	vpand	%ymm6, %ymm0, %ymm6
	vpackuswb	%ymm6, %ymm4, %ymm4
	vpand	607(%rax), %ymm0, %ymm6
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm4
	vpackuswb	%ymm4, %ymm5, %ymm4
	vpand	543(%rax), %ymm0, %ymm5
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm4
	vpackuswb	%ymm4, %ymm1, %ymm1
	vpand	511(%rax), %ymm0, %ymm4
	vpermq	$216, %ymm1, %ymm1
	vpackuswb	%ymm5, %ymm4, %ymm4
	vpand	575(%rax), %ymm0, %ymm5
	vpand	%ymm1, %ymm0, %ymm1
	vpermq	$216, %ymm4, %ymm4
	vpackuswb	%ymm6, %ymm5, %ymm5
	vpand	%ymm4, %ymm0, %ymm4
	vpermq	$216, %ymm5, %ymm5
	vpand	%ymm5, %ymm0, %ymm5
	vpackuswb	%ymm5, %ymm4, %ymm4
	vpand	671(%rax), %ymm0, %ymm5
	vpermq	$216, %ymm4, %ymm6
	vpand	639(%rax), %ymm0, %ymm4
	vpackuswb	%ymm5, %ymm4, %ymm4
	vpand	703(%rax), %ymm0, %ymm5
	vpermq	$216, %ymm4, %ymm4
	vpackuswb	%ymm7, %ymm5, %ymm5
	vpand	%ymm4, %ymm0, %ymm4
	vpand	863(%rax), %ymm0, %ymm7
	vpermq	$216, %ymm5, %ymm5
	vpand	%ymm5, %ymm0, %ymm5
	vpackuswb	%ymm5, %ymm4, %ymm4
	vpand	%ymm6, %ymm0, %ymm5
	vpand	767(%rax), %ymm0, %ymm6
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm4
	vpackuswb	%ymm4, %ymm5, %ymm4
	vpermq	$216, %ymm4, %ymm5
	vpand	799(%rax), %ymm0, %ymm4
	vpackuswb	%ymm4, %ymm6, %ymm6
	vpand	831(%rax), %ymm0, %ymm4
	vpermq	$216, %ymm6, %ymm6
	vpackuswb	%ymm7, %ymm4, %ymm4
	vpand	%ymm6, %ymm0, %ymm6
	vpand	927(%rax), %ymm0, %ymm7
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm4
	vpackuswb	%ymm4, %ymm6, %ymm6
	vpand	895(%rax), %ymm0, %ymm4
	vpermq	$216, %ymm6, %ymm6
	vpackuswb	%ymm7, %ymm4, %ymm4
	vpxor	%xmm7, %xmm7, %xmm7
	vpand	%ymm6, %ymm0, %ymm6
	vpinsrb	$0, 991(%rax), %xmm7, %xmm7
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm4
	vmovdqa	%xmm7, %xmm8
	vpand	959(%rax), %ymm0, %ymm7
	vpand	%ymm8, %ymm0, %ymm8
	vpackuswb	%ymm8, %ymm7, %ymm7
	vpermq	$216, %ymm7, %ymm7
	vpand	%ymm7, %ymm0, %ymm7
	vpackuswb	%ymm7, %ymm4, %ymm4
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm4
	vpackuswb	%ymm4, %ymm6, %ymm6
	vpand	%ymm5, %ymm0, %ymm4
	vpermq	$216, %ymm6, %ymm6
	vpand	%ymm6, %ymm0, %ymm5
	vpackuswb	%ymm5, %ymm4, %ymm4
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm4, %ymm0, %ymm4
	vpackuswb	%ymm4, %ymm1, %ymm1
	vpermq	$216, %ymm1, %ymm1
	vpmovsxbw	%xmm1, %ymm4
	vextracti128	$0x1, %ymm1, %xmm1
	vpmovsxbw	%xmm1, %ymm1
	vpmullw	%ymm3, %ymm4, %ymm4
	vpmullw	%ymm3, %ymm1, %ymm1
	vextracti128	$0x1, %ymm4, %xmm6
	vpmovsxwd	%xmm4, %ymm3
	vpmovsxwd	%xmm1, %ymm5
	vextracti128	$0x1, %ymm1, %xmm1
	vpmovsxwd	%xmm6, %ymm6
	vpmovsxwd	%xmm1, %ymm1
	vpaddd	288(%rdx), %ymm6, %ymm6
	vpaddd	320(%rdx), %ymm5, %ymm5
	vpaddd	352(%rdx), %ymm1, %ymm1
	vpaddd	256(%rdx), %ymm3, %ymm3
	vmovdqu	%ymm6, 288(%rdx)
	vmovdqu	%ymm3, 256(%rdx)
	vmovdqu	%ymm5, 320(%rdx)
	vmovdqu	%ymm1, 352(%rdx)
	cmpq	$30, %r11
	jne	.L2718
.L2743:
	vmovdqu	256(%rdx), %ymm1
	vpxor	%xmm7, %xmm7, %xmm7
	vpcmpeqd	%ymm6, %ymm6, %ymm6
	vpxor	%xmm5, %xmm5, %xmm5
	vmovdqu	288(%rdx), %ymm3
	vpsrld	$25, %ymm6, %ymm6
	vmovdqu	352(%rdx), %ymm4
	vpsrad	$6, %ymm1, %ymm1
	vpsrad	$6, %ymm3, %ymm3
	vpsrad	$6, %ymm4, %ymm4
	vpmaxsd	%ymm7, %ymm1, %ymm1
	vpmaxsd	%ymm7, %ymm3, %ymm3
	vpminsd	%ymm6, %ymm1, %ymm1
	vpminsd	%ymm6, %ymm3, %ymm3
	vpblendw	$85, %ymm1, %ymm5, %ymm1
	vpmaxsd	%ymm7, %ymm4, %ymm4
	vpblendw	$85, %ymm3, %ymm5, %ymm3
	vpminsd	%ymm6, %ymm4, %ymm4
	vpackusdw	%ymm3, %ymm1, %ymm1
	vmovdqu	320(%rdx), %ymm3
	vpermq	$216, %ymm1, %ymm1
	vpsrad	$6, %ymm3, %ymm3
	vpand	%ymm1, %ymm0, %ymm1
	vpmaxsd	%ymm7, %ymm3, %ymm3
	vpminsd	%ymm6, %ymm3, %ymm3
	vpblendw	$85, %ymm3, %ymm5, %ymm3
	vpblendw	$85, %ymm4, %ymm5, %ymm5
	vpackusdw	%ymm5, %ymm3, %ymm3
	vpermq	$216, %ymm3, %ymm3
	vpand	%ymm3, %ymm0, %ymm3
	vpackuswb	%ymm3, %ymm1, %ymm1
	vpermq	$216, %ymm1, %ymm1
	vmovdqu	%ymm1, 384(%rdx)
	movl	3392(%rbx), %eax
	movl	%eax, 448(%rdx)
	xorl	%eax, %eax
	jmp	.L2726
	.p2align 5
	.p2align 4,,10
	.p2align 3
.L2725:
	addq	$1, %rax
	cmpq	$32, %rax
	je	.L2744
.L2726:
	movzbl	384(%rdx,%rax), %ecx
	testb	%cl, %cl
	je	.L2725
	movsbl	3456(%rbx,%rax), %r8d
	addq	$1, %rax
	imull	%r8d, %ecx
	addl	%ecx, 448(%rdx)
	cmpq	$32, %rax
	jne	.L2726
.L2744:
	imull	$9600, 60(%rdx), %ecx
	movl	72(%rsp), %ebx
	movslq	%ecx, %rax
	imulq	$-2130574327, %rax, %rax
	shrq	$32, %rax
	addl	%ecx, %eax
	sarl	$31, %ecx
	sarl	$12, %eax
	subl	%ecx, %eax
	addl	448(%rdx), %eax
	leal	31(%rbx), %edx
	testl	%ebx, %ebx
	cmovns	%ebx, %edx
	movq	56(%rsp), %rbx
	sarl	$5, %edx
	testl	%eax, %eax
	movl	%edx, (%rbx)
	leal	15(%rax), %edx
	cmovs	%edx, %eax
	addl	$1, 40(%rsp)
	addq	$4, %rbx
	addq	$3520, 48(%rsp)
	sarl	$4, %eax
	movl	%eax, 28(%rbx)
	movl	40(%rsp), %eax
	movq	%rbx, 56(%rsp)
	cmpl	$8, %eax
	jne	.L2727
	movq	416(%rsp), %rax
	vzeroupper
	vmovups	272(%rsp), %xmm6
	vmovups	288(%rsp), %xmm7
	vmovups	304(%rsp), %xmm8
	vmovups	320(%rsp), %xmm9
	addq	$344, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
.L2720:
	movzbl	%cl, %r10d
	movq	%rdi, %r8
	movq	%rax, %rcx
	leaq	1024(%rax), %rsi
	.p2align 5
	.p2align 4
	.p2align 3
.L2723:
	movsbl	(%rcx), %r9d
	addq	$32, %rcx
	imull	%r10d, %r9d
	addl	%r9d, (%r8)
	addq	$4, %r8
	cmpq	%rsi, %rcx
	jne	.L2723
	jmp	.L2722
.L2741:
	leaq	8(%rax), %rdi
	movq	%rax, %rcx
	movq	$0, (%rax)
	movq	$0, 568(%rax)
	andq	$-8, %rdi
	xorl	%eax, %eax
	subq	%rdi, %rcx
	addl	$576, %ecx
	shrl	$3, %ecx
	rep stosq
	movb	$1, (%rsi)
	jmp	.L2714
	.seh_endproc
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE10initializeEv,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE10initializeEv
	.def	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE10initializeEv;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE10initializeEv
_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE10initializeEv:
.LFB5486:
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$32, %rsp
	.seh_stackalloc	32
	.seh_endprologue
	movq	%rcx, %rbx
	movl	$6488320, %ecx
.LEHB186:
	call	_ZN9Stockfish25aligned_large_pages_allocEy
.LEHE186:
	movl	$6488320, %r8d
	xorl	%edx, %edx
	movq	%rax, %rcx
	call	memset
	movq	%rax, %rcx
	movq	(%rbx), %rax
	movq	%rcx, (%rbx)
	testq	%rax, %rax
	je	.L2746
	movq	%rax, %rcx
	call	_ZN9Stockfish24aligned_large_pages_freeEPv
.L2746:
	movl	$28224, %edx
	movl	$64, %ecx
.LEHB187:
	call	_ZN9Stockfish17std_aligned_allocEyy
.LEHE187:
	movl	$28160, %r8d
	xorl	%edx, %edx
	movq	$8, (%rax)
	leaq	64(%rax), %rcx
	call	memset
	movq	8(%rbx), %rcx
	movq	%rax, 8(%rbx)
	testq	%rcx, %rcx
	je	.L2754
	subq	$64, %rcx
	call	_ZN9Stockfish16std_aligned_freeEPv
	nop
.L2754:
	addq	$32, %rsp
	popq	%rbx
	ret
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA5486:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5486-.LLSDACSB5486
.LLSDACSB5486:
	.uleb128 .LEHB186-.LFB5486
	.uleb128 .LEHE186-.LEHB186
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB187-.LFB5486
	.uleb128 .LEHE187-.LEHB187
	.uleb128 0
	.uleb128 0
.LLSDACSE5486:
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE10initializeEv,"x"
	.linkonce discard
	.seh_endproc
	.section	.text$_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE11read_headerERSiPjPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE11read_headerERSiPjPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	.def	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE11read_headerERSiPjPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE11read_headerERSiPjPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE11read_headerERSiPjPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
.LFB5489:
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
	.seh_endprologue
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movq	%rdx, %rbx
	leaq	44(%rsp), %rdi
	movq	%r8, %rbp
	movq	%r9, %r12
	movl	$4, %r8d
	movq	%rdi, %rdx
	movq	%rbx, %rcx
	je	.L2756
	call	_ZNSi4readEPcx
	movl	44(%rsp), %esi
.L2757:
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movl	$4, %r8d
	movq	%rdi, %rdx
	movq	%rbx, %rcx
	je	.L2758
	call	_ZNSi4readEPcx
	movl	44(%rsp), %eax
.L2759:
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movl	%eax, 0(%rbp)
	movq	%rdi, %rdx
	movq	%rbx, %rcx
	movl	$4, %r8d
	je	.L2760
	call	_ZNSi4readEPcx
	movl	44(%rsp), %r8d
.L2761:
	movq	(%rbx), %rax
	movq	-24(%rax), %rax
	testb	$5, 32(%rbx,%rax)
	jne	.L2763
	cmpl	$2062757664, %esi
	je	.L2764
.L2763:
	xorl	%eax, %eax
	addq	$48, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	ret
	.p2align 4,,10
	.p2align 3
.L2760:
	call	_ZNSi4readEPcx
	movzbl	47(%rsp), %r8d
	movzbl	46(%rsp), %eax
	sall	$8, %r8d
	orl	%eax, %r8d
	movzbl	45(%rsp), %eax
	sall	$8, %r8d
	orl	%eax, %r8d
	movzbl	44(%rsp), %eax
	sall	$8, %r8d
	orl	%eax, %r8d
	jmp	.L2761
	.p2align 4,,10
	.p2align 3
.L2758:
	call	_ZNSi4readEPcx
	movzbl	47(%rsp), %eax
	movzbl	46(%rsp), %edx
	sall	$8, %eax
	orl	%edx, %eax
	movzbl	45(%rsp), %edx
	sall	$8, %eax
	orl	%edx, %eax
	movzbl	44(%rsp), %edx
	sall	$8, %eax
	orl	%edx, %eax
	jmp	.L2759
	.p2align 4,,10
	.p2align 3
.L2756:
	call	_ZNSi4readEPcx
	movzbl	47(%rsp), %esi
	movzbl	46(%rsp), %eax
	sall	$8, %esi
	orl	%eax, %esi
	movzbl	45(%rsp), %eax
	sall	$8, %esi
	orl	%eax, %esi
	movzbl	44(%rsp), %eax
	sall	$8, %esi
	orl	%eax, %esi
	jmp	.L2757
	.p2align 4,,10
	.p2align 3
.L2764:
	movl	%r8d, %esi
	movq	%r12, %rcx
	xorl	%r8d, %r8d
	movq	%rsi, %rdx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6resizeEyc
	movq	(%r12), %rdx
	movq	%rsi, %r8
	movq	%rbx, %rcx
	call	_ZNSi4readEPcx
	movq	(%rbx), %rax
	movq	-24(%rax), %rax
	testb	$5, 32(%rbx,%rax)
	sete	%al
	addq	$48, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	ret
	.seh_endproc
	.section	.text$_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE12write_headerERSojRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE12write_headerERSojRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	.def	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE12write_headerERSojRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE12write_headerERSojRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE12write_headerERSojRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
.LFB5490:
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$48, %rsp
	.seh_stackalloc	48
	.seh_endprologue
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movl	$2062757664, 40(%rsp)
	movq	%rdx, %rbx
	movl	%r8d, %edi
	movq	%r9, %rsi
	jne	.L2772
	leaq	44(%rsp), %rdx
	movl	$4, %r8d
	movq	%rbx, %rcx
	movl	$2062757664, 44(%rsp)
	call	_ZNSo5writeEPKcx
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movl	%edi, 40(%rsp)
	jne	.L2773
.L2768:
	leaq	44(%rsp), %rdx
	movl	$4, %r8d
	movq	%rbx, %rcx
	movl	%edi, 44(%rsp)
	call	_ZNSo5writeEPKcx
.L2769:
	movq	8(%rsi), %rax
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movl	8(%rsi), %edx
	movl	%eax, 40(%rsp)
	jne	.L2774
	movl	%edx, 44(%rsp)
	movl	$4, %r8d
	leaq	44(%rsp), %rdx
	movq	%rbx, %rcx
	call	_ZNSo5writeEPKcx
.L2771:
	movq	(%rsi), %rdx
	movq	8(%rsi), %r8
	movq	%rbx, %rcx
	call	_ZNSo5writeEPKcx
	movq	(%rbx), %rax
	movq	-24(%rax), %rax
	testb	$5, 32(%rbx,%rax)
	sete	%al
	addq	$48, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	ret
	.p2align 4,,10
	.p2align 3
.L2772:
	leaq	40(%rsp), %rdx
	movl	$4, %r8d
	movq	%rbx, %rcx
	call	_ZNSo5writeEPKcx
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movl	%edi, 40(%rsp)
	je	.L2768
.L2773:
	leaq	40(%rsp), %rdx
	movl	$4, %r8d
	movq	%rbx, %rcx
	call	_ZNSo5writeEPKcx
	jmp	.L2769
	.p2align 4,,10
	.p2align 3
.L2774:
	leaq	40(%rsp), %rdx
	movl	$4, %r8d
	movq	%rbx, %rcx
	call	_ZNSo5writeEPKcx
	jmp	.L2771
	.seh_endproc
	.section	.text$_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED1Ev,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED1Ev
	.def	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED1Ev;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED1Ev
_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED1Ev:
.LFB5758:
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$32, %rsp
	.seh_stackalloc	32
	.seh_endprologue
	movq	8(%rcx), %rsi
	movq	(%rcx), %rbx
	movq	%rcx, %rdi
	cmpq	%rbx, %rsi
	je	.L2776
	.p2align 4
	.p2align 3
.L2778:
	movq	(%rbx), %rcx
	leaq	16(%rbx), %rax
	cmpq	%rax, %rcx
	je	.L2777
	movq	16(%rbx), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2777:
	addq	$32, %rbx
	cmpq	%rbx, %rsi
	jne	.L2778
	movq	(%rdi), %rbx
.L2776:
	testq	%rbx, %rbx
	je	.L2781
	movq	16(%rdi), %rdx
	movq	%rbx, %rcx
	subq	%rbx, %rdx
	addq	$32, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	jmp	_ZdlPvy
	.p2align 4,,10
	.p2align 3
.L2781:
	addq	$32, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	ret
	.seh_endproc
	.section	.text$_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy3072ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE,"x"
	.linkonce discard
	.p2align 4
	.globl	_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy3072ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE
	.def	_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy3072ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy3072ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE
_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy3072ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE:
.LFB6426:
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$40, %rsp
	.seh_stackalloc	40
	vmovups	%xmm6, (%rsp)
	.seh_savexmm	%xmm6, 0
	vmovups	%xmm8, 16(%rsp)
	.seh_savexmm	%xmm8, 16
	.seh_endprologue
	movq	%rcx, %rax
	leaq	6144(%rcx), %rbx
	.p2align 4
	.p2align 3
.L2783:
	movl	$4, %esi
	shlx	%rsi, (%rdx), %rcx
	vmovdqu	(%rax,%rcx), %xmm4
	shlx	%rsi, 8(%rdx), %rcx
	vmovdqu	(%rax,%rcx), %xmm2
	shlx	%rsi, 16(%rdx), %rcx
	vmovdqu	(%rax,%rcx), %xmm0
	shlx	%rsi, 24(%rdx), %rcx
	vmovdqu	(%rax,%rcx), %xmm6
	shlx	%rsi, 32(%rdx), %rcx
	movq	(%rax,%rcx), %r10
	subq	$-128, %rax
	movq	-120(%rax,%rcx), %r11
	shlx	%rsi, 40(%rdx), %rcx
	vmovdqu	-128(%rax,%rcx), %xmm8
	shlx	%rsi, 48(%rdx), %rcx
	movq	-128(%rax,%rcx), %r8
	movq	-120(%rax,%rcx), %r9
	shlx	%rsi, 56(%rdx), %rcx
	vmovdqu	-128(%rax,%rcx), %xmm1
	vmovdqu	%xmm4, -128(%rax)
	vmovdqu	%xmm2, -112(%rax)
	vmovdqu	%xmm1, -16(%rax)
	vmovdqu	%xmm0, -96(%rax)
	vmovdqu	%xmm6, -80(%rax)
	movq	%r10, -64(%rax)
	movq	%r11, -56(%rax)
	vmovdqu	%xmm8, -48(%rax)
	movq	%r8, -32(%rax)
	movq	%r9, -24(%rax)
	cmpq	%rax, %rbx
	jne	.L2783
	vmovups	(%rsp), %xmm6
	vmovups	16(%rsp), %xmm8
	addq	$40, %rsp
	popq	%rbx
	popq	%rsi
	ret
	.seh_endproc
	.section	.text$_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy69206016ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE,"x"
	.linkonce discard
	.p2align 4
	.globl	_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy69206016ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE
	.def	_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy69206016ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy69206016ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE
_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy69206016ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE:
.LFB6432:
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$40, %rsp
	.seh_stackalloc	40
	vmovups	%xmm6, (%rsp)
	.seh_savexmm	%xmm6, 0
	vmovups	%xmm8, 16(%rsp)
	.seh_savexmm	%xmm8, 16
	.seh_endprologue
	movq	%rcx, %rax
	leaq	138412032(%rcx), %rbx
	.p2align 4
	.p2align 3
.L2786:
	movl	$4, %esi
	shlx	%rsi, (%rdx), %rcx
	vmovdqu	(%rax,%rcx), %xmm4
	shlx	%rsi, 8(%rdx), %rcx
	vmovdqu	(%rax,%rcx), %xmm2
	shlx	%rsi, 16(%rdx), %rcx
	vmovdqu	(%rax,%rcx), %xmm0
	shlx	%rsi, 24(%rdx), %rcx
	vmovdqu	(%rax,%rcx), %xmm6
	shlx	%rsi, 32(%rdx), %rcx
	movq	(%rax,%rcx), %r10
	subq	$-128, %rax
	movq	-120(%rax,%rcx), %r11
	shlx	%rsi, 40(%rdx), %rcx
	vmovdqu	-128(%rax,%rcx), %xmm8
	shlx	%rsi, 48(%rdx), %rcx
	movq	-128(%rax,%rcx), %r8
	movq	-120(%rax,%rcx), %r9
	shlx	%rsi, 56(%rdx), %rcx
	vmovdqu	-128(%rax,%rcx), %xmm1
	vmovdqu	%xmm4, -128(%rax)
	vmovdqu	%xmm2, -112(%rax)
	vmovdqu	%xmm1, -16(%rax)
	vmovdqu	%xmm0, -96(%rax)
	vmovdqu	%xmm6, -80(%rax)
	movq	%r10, -64(%rax)
	movq	%r11, -56(%rax)
	vmovdqu	%xmm8, -48(%rax)
	movq	%r8, -32(%rax)
	movq	%r9, -24(%rax)
	cmpq	%rax, %rbx
	jne	.L2786
	vmovups	(%rsp), %xmm6
	vmovups	16(%rsp), %xmm8
	addq	$40, %rsp
	popq	%rbx
	popq	%rsi
	ret
	.seh_endproc
	.section	.text$_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE15read_parametersERSiRNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE15read_parametersERSiRNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	.def	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE15read_parametersERSiRNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE15read_parametersERSiRNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE15read_parametersERSiRNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
.LFB5456:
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
	subq	$48, %rsp
	.seh_stackalloc	48
	.seh_endprologue
	movq	%r8, %r9
	leaq	40(%rsp), %r8
	movq	%rcx, %rbp
	movq	%rdx, %rsi
	call	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE11read_headerERSiPjPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	testb	%al, %al
	je	.L2791
	cmpl	$470819058, 40(%rsp)
	je	.L2835
.L2791:
	xorl	%eax, %eax
.L2788:
	addq	$48, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	ret
.L2835:
	leaq	44(%rsp), %rdi
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movq	0(%rbp), %rbx
	movq	%rsi, %rcx
	movl	$4, %r8d
	movq	%rdi, %rdx
	jne	.L2836
	call	_ZNSi4readEPcx
	movzbl	47(%rsp), %eax
	movzbl	46(%rsp), %edx
	sall	$8, %eax
	orl	%edx, %eax
	movzbl	45(%rsp), %edx
	sall	$8, %eax
	orl	%edx, %eax
	movzbl	44(%rsp), %edx
	sall	$8, %eax
	orl	%edx, %eax
.L2793:
	movq	(%rsi), %rdx
	movq	-24(%rdx), %rdx
	testb	$5, 32(%rsi,%rdx)
	jne	.L2791
	cmpl	$2133021880, %eax
	jne	.L2791
	leaq	6144(%rbx), %r12
	movq	%rbx, %rdx
	movq	%rsi, %rcx
	call	_ZN9Stockfish4Eval4NNUE12read_leb_128IsEEvRSiPT_y.constprop.3
	movq	%r12, %rdx
	movq	%rsi, %rcx
	call	_ZN9Stockfish4Eval4NNUE12read_leb_128IsEEvRSiPT_y.constprop.2
	leaq	138418176(%rbx), %rdx
	movq	%rsi, %rcx
	call	_ZN9Stockfish4Eval4NNUE12read_leb_128IiEEvRSiPT_y.constprop.0
	leaq	_ZN9Stockfish4Eval4NNUE18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEE16PackusEpi16OrderE(%rip), %rdx
	movq	%rbx, %rcx
	call	_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy3072ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE
	leaq	_ZN9Stockfish4Eval4NNUE18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEE16PackusEpi16OrderE(%rip), %rdx
	movq	%r12, %rcx
	call	_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy69206016ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE
	movq	%rbx, %rcx
	leaq	12288(%rbx), %rdx
	movq	%r12, %r8
	leaq	138424320(%rbx), %r9
	.p2align 4
	.p2align 3
.L2795:
	movq	%r8, %rax
	.p2align 5
	.p2align 4
	.p2align 3
.L2794:
	vmovdqu	(%rax), %ymm0
	addq	$32, %rax
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, -32(%rax)
	cmpq	%rax, %rdx
	jne	.L2794
	addq	$6144, %rdx
	addq	$6144, %r8
	cmpq	%rdx, %r9
	jne	.L2795
	.p2align 5
	.p2align 4
	.p2align 3
.L2796:
	vmovdqu	(%rcx), %ymm0
	addq	$32, %rcx
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, -32(%rcx)
	cmpq	%rcx, %r12
	jne	.L2796
	movq	(%rsi), %rax
	movq	-24(%rax), %rax
	testb	$5, 32(%rsi,%rax)
	jne	.L2832
	xorl	%r13d, %r13d
	vzeroupper
.L2823:
	movq	%rdi, %rdx
	movl	$4, %r8d
	movq	%rsi, %rcx
	movq	8(%rbp), %r12
	call	_ZNSi4readEPcx
	movq	(%rsi), %rdx
	movl	44(%rsp), %eax
	movq	-24(%rdx), %rdx
	testb	$5, 32(%rsi,%rdx)
	jne	.L2791
	cmpl	$1664316490, %eax
	jne	.L2791
	addq	%r13, %r12
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movq	%r12, %r14
	leaq	64(%r12), %rbx
	jne	.L2837
.L2801:
	movl	$4, %r8d
	movq	%rdi, %rdx
	movq	%rsi, %rcx
	addq	$4, %r14
	call	_ZNSi4readEPcx
	movl	44(%rsp), %eax
	movl	%eax, -4(%r14)
	cmpq	%r14, %rbx
	je	.L2800
.L2833:
	movzbl	_ZN9StockfishL14IsLittleEndianE(%rip), %eax
	testb	%al, %al
	je	.L2801
	movl	$4, %r8d
	movq	%rdi, %rdx
	movq	%rsi, %rcx
	addq	$4, %r14
	call	_ZNSi4readEPcx
	movl	44(%rsp), %eax
	movl	%eax, -4(%r14)
	cmpq	%rbx, %r14
	jne	.L2833
.L2800:
	leaq	49216(%r12), %r14
	.p2align 4
	.p2align 3
.L2807:
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movl	$1, %r8d
	movq	%rdi, %rdx
	movq	%rsi, %rcx
	je	.L2804
	call	_ZNSi4readEPcx
	movzbl	44(%rsp), %eax
	addq	$1, %rbx
	movb	%al, -1(%rbx)
	cmpq	%rbx, %r14
	jne	.L2807
.L2806:
	movq	(%rsi), %rax
	movq	-24(%rax), %rax
	testb	$5, 32(%rsi,%rax)
	jne	.L2791
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	leaq	49280(%r12), %r14
	leaq	49408(%r12), %rbx
	jne	.L2838
.L2810:
	movl	$4, %r8d
	movq	%rdi, %rdx
	movq	%rsi, %rcx
	addq	$4, %r14
	call	_ZNSi4readEPcx
	movl	44(%rsp), %eax
	movl	%eax, -4(%r14)
	cmpq	%rbx, %r14
	je	.L2809
.L2834:
	movzbl	_ZN9StockfishL14IsLittleEndianE(%rip), %eax
	testb	%al, %al
	je	.L2810
	movl	$4, %r8d
	movq	%rdi, %rdx
	movq	%rsi, %rcx
	addq	$4, %r14
	call	_ZNSi4readEPcx
	movl	44(%rsp), %eax
	movl	%eax, -4(%r14)
	cmpq	%r14, %rbx
	jne	.L2834
.L2809:
	leaq	50432(%r12), %r14
	.p2align 4
	.p2align 3
.L2816:
	movl	$1, %r8d
	movq	%rdi, %rdx
	movq	%rsi, %rcx
	addq	$1, %rbx
	call	_ZNSi4readEPcx
	movzbl	44(%rsp), %eax
	movb	%al, -1(%rbx)
	cmpq	%rbx, %r14
	jne	.L2816
	movq	(%rsi), %rax
	movq	-24(%rax), %rax
	testb	$5, 32(%rsi,%rax)
	jne	.L2791
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	jne	.L2817
	movl	$4, %r8d
	movq	%rdi, %rdx
	movq	%rsi, %rcx
	call	_ZNSi4readEPcx
	movl	44(%rsp), %eax
	movl	%eax, 50496(%r12)
.L2818:
	leaq	50560(%r12), %rbx
	addq	$50592, %r12
.L2822:
	movl	$1, %r8d
	movq	%rdi, %rdx
	movq	%rsi, %rcx
	addq	$1, %rbx
	call	_ZNSi4readEPcx
	movzbl	44(%rsp), %eax
	movb	%al, -1(%rbx)
	cmpq	%rbx, %r12
	jne	.L2822
	movq	(%rsi), %rax
	movq	-24(%rax), %rax
	testb	$5, 32(%rsi,%rax)
	jne	.L2791
	addq	$50624, %r13
	cmpq	$404992, %r13
	jne	.L2823
	movq	%rsi, %rcx
	call	_ZNSi4peekEv
	cmpl	$-1, %eax
	sete	%al
	jmp	.L2788
.L2836:
	call	_ZNSi4readEPcx
	movl	44(%rsp), %eax
	jmp	.L2793
	.p2align 4,,10
	.p2align 3
.L2804:
	call	_ZNSi4readEPcx
	movzbl	44(%rsp), %eax
	addq	$1, %rbx
	movb	%al, -1(%rbx)
	cmpq	%r14, %rbx
	jne	.L2807
	jmp	.L2806
.L2837:
	movl	$64, %r8d
	movq	%r12, %rdx
	movq	%rsi, %rcx
	call	_ZNSi4readEPcx
	jmp	.L2800
.L2838:
	movl	$128, %r8d
	movq	%r14, %rdx
	movq	%rsi, %rcx
	call	_ZNSi4readEPcx
	jmp	.L2809
.L2832:
	vzeroupper
	jmp	.L2791
	.p2align 4,,10
	.p2align 3
.L2817:
	leaq	50496(%r12), %rdx
	movl	$4, %r8d
	movq	%rsi, %rcx
	call	_ZNSi4readEPcx
	jmp	.L2818
	.seh_endproc
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE4loadB5cxx11ERSi,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE4loadB5cxx11ERSi
	.def	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE4loadB5cxx11ERSi;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE4loadB5cxx11ERSi
_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE4loadB5cxx11ERSi:
.LFB5428:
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
	subq	$80, %rsp
	.seh_stackalloc	80
	.seh_endprologue
	movq	%rdx, %rsi
	movq	%r8, %rdi
	leaq	64(%rsp), %rbp
	movq	%rcx, %rbx
	movq	%rdx, %rcx
.LEHB188:
	call	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE10initializeEv
.LEHE188:
	leaq	48(%rsp), %r8
	movq	%rdi, %rdx
	movq	%rsi, %rcx
	movq	%rbp, 48(%rsp)
	movq	$0, 56(%rsp)
	movb	$0, 64(%rsp)
.LEHB189:
	call	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE15read_parametersERSiRNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	testb	%al, %al
	je	.L2840
	movq	56(%rsp), %rdx
	leaq	16(%rbx), %rcx
	movq	48(%rsp), %rsi
	movq	%rcx, (%rbx)
	movq	%rdx, 40(%rsp)
	cmpq	$15, %rdx
	ja	.L2841
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L2842
.L2843:
	movq	%rsi, %rdx
	call	memcpy
	movq	40(%rsp), %rax
.L2845:
	movq	%rax, 8(%rbx)
	movb	$1, 32(%rbx)
	jmp	.L2846
	.p2align 4,,10
	.p2align 3
.L2840:
	movq	$0, 32(%rbx)
	vpxor	%xmm0, %xmm0, %xmm0
	vmovdqu	%ymm0, (%rbx)
	vzeroupper
.L2846:
	movq	48(%rsp), %rcx
	cmpq	%rbp, %rcx
	je	.L2839
	movq	64(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2839:
	movq	%rbx, %rax
	addq	$80, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	ret
	.p2align 4,,10
	.p2align 3
.L2841:
	leaq	40(%rsp), %rdx
	xorl	%r8d, %r8d
	movq	%rbx, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE189:
	movq	%rax, (%rbx)
	movq	%rax, %rcx
	movq	40(%rsp), %rax
	movq	%rax, 16(%rbx)
	leaq	1(%rax), %r8
	testq	%rax, %rax
	je	.L2842
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L2845
	jmp	.L2843
	.p2align 4,,10
	.p2align 3
.L2842:
	movzbl	(%rsi), %eax
	movb	%al, (%rcx)
	movq	40(%rsp), %rax
	movb	$1, 32(%rbx)
	movq	%rax, 8(%rbx)
	jmp	.L2846
.L2850:
	movq	%rax, %rbx
	leaq	48(%rsp), %rcx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%rbx, %rcx
.LEHB190:
	call	_Unwind_Resume
	nop
.LEHE190:
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA5428:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5428-.LLSDACSB5428
.LLSDACSB5428:
	.uleb128 .LEHB188-.LFB5428
	.uleb128 .LEHE188-.LEHB188
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB189-.LFB5428
	.uleb128 .LEHE189-.LEHB189
	.uleb128 .L2850-.LFB5428
	.uleb128 0
	.uleb128 .LEHB190-.LFB5428
	.uleb128 .LEHE190-.LEHB190
	.uleb128 0
	.uleb128 0
.LLSDACSE5428:
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE4loadB5cxx11ERSi,"x"
	.linkonce discard
	.seh_endproc
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEv,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEv
	.def	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEv;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEv
_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEv:
.LFB5418:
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
	subq	$520, %rsp
	.seh_stackalloc	520
	vmovups	%xmm6, 496(%rsp)
	.seh_savexmm	%xmm6, 496
	.seh_endprologue
	movq	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	addq	$16, %rax
	vmovq	%rax, %xmm0
	movq	%rcx, %rbx
	movl	112(%rcx), %ecx
	testl	%ecx, %ecx
	jne	.L2856
	movq	.refptr.gEmbeddedNNUEBigSize(%rip), %rax
	movq	.refptr.gEmbeddedNNUEBigData(%rip), %rbp
	movl	(%rax), %esi
.L2857:
	vmovdqu	%ymm0, 144(%rsp)
	vpxor	%xmm0, %xmm0, %xmm0
	vmovq	%rbp, %xmm1
	leaq	200(%rsp), %rcx
	movq	$0, 192(%rsp)
	vpunpcklqdq	%xmm1, %xmm1, %xmm6
	vmovdqu	%xmm0, 176(%rsp)
	vzeroupper
	call	_ZNSt6localeC1Ev
	leaq	16+_ZTVZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEvE12MemoryBuffer(%rip), %rax
	movq	%rbp, 152(%rsp)
	movq	%rax, 144(%rsp)
	movl	%esi, %eax
	addq	%rbp, %rax
	movq	%rbp, 160(%rsp)
	leaq	224(%rsp), %rbp
	movq	%rbp, %rcx
	movq	%rax, 168(%rsp)
	movq	%rax, 192(%rsp)
	vmovdqu	%xmm6, 176(%rsp)
	call	_ZNSt8ios_baseC2Ev
	xorl	%edx, %edx
	vpxor	%xmm0, %xmm0, %xmm0
	movq	%rbp, %rcx
	movq	.refptr._ZTVSi(%rip), %rsi
	movw	%dx, 448(%rsp)
	leaq	144(%rsp), %rdx
	movq	$0, 440(%rsp)
	movq	$0, 216(%rsp)
	leaq	24(%rsi), %rax
	movq	%rax, 208(%rsp)
	leaq	64(%rsi), %rax
	movq	%rax, 224(%rsp)
	vmovdqu	%ymm0, 456(%rsp)
	vzeroupper
.LEHB191:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E
.LEHE191:
	movq	%rbx, %rcx
.LEHB192:
	call	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE10initializeEv
.LEHE192:
	leaq	80(%rsp), %r12
	leaq	64(%rsp), %r8
	movq	%rbx, %rcx
	movb	$0, 80(%rsp)
	leaq	208(%rsp), %rdx
	movq	%r12, 64(%rsp)
	movq	$0, 72(%rsp)
.LEHB193:
	call	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE15read_parametersERSiRNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.LEHE193:
	testb	%al, %al
	je	.L2861
	movq	72(%rsp), %rax
	leaq	112(%rsp), %rcx
	movq	64(%rsp), %r9
	movq	%rcx, 96(%rsp)
	movq	%rax, 56(%rsp)
	cmpq	$15, %rax
	ja	.L2862
	leaq	1(%rax), %r8
	testq	%rax, %rax
	je	.L2863
.L2864:
	movq	%r9, %rdx
	call	memcpy
	movq	56(%rsp), %rax
.L2866:
	movq	64(%rsp), %rcx
	movq	%rax, 104(%rsp)
	movb	$1, 128(%rsp)
	cmpq	%r12, %rcx
	jne	.L2868
.L2870:
	leaq	16(%rbx), %rdx
	leaq	48(%rbx), %rcx
.LEHB194:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
	cmpb	$0, 128(%rsp)
	je	.L2874
	leaq	96(%rsp), %rdx
	leaq	80(%rbx), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
.LEHE194:
	cmpb	$0, 128(%rsp)
	je	.L2871
	movq	96(%rsp), %rcx
	leaq	112(%rsp), %rax
	cmpq	%rax, %rcx
	je	.L2871
	movq	112(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
	jmp	.L2871
	.p2align 4,,10
	.p2align 3
.L2856:
	movq	.refptr.gEmbeddedNNUESmallSize(%rip), %rax
	movq	.refptr.gEmbeddedNNUESmallData(%rip), %rbp
	movl	(%rax), %esi
	jmp	.L2857
	.p2align 4,,10
	.p2align 3
.L2861:
	movq	64(%rsp), %rcx
	vpxor	%xmm0, %xmm0, %xmm0
	movq	$0, 128(%rsp)
	vmovdqu	%ymm0, 96(%rsp)
	cmpq	%r12, %rcx
	je	.L2888
	vzeroupper
.L2868:
	movq	80(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
	cmpb	$0, 128(%rsp)
	jne	.L2870
.L2871:
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	movq	%rbp, %rcx
	addq	$24, %rsi
	movq	$0, 216(%rsp)
	movq	%rsi, 208(%rsp)
	addq	$16, %rax
	movq	%rax, 224(%rsp)
	call	_ZNSt8ios_baseD2Ev
	movq	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	leaq	200(%rsp), %rcx
	addq	$16, %rax
	movq	%rax, 144(%rsp)
	call	_ZNSt6localeD1Ev
	nop
	vmovups	496(%rsp), %xmm6
	addq	$520, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.p2align 4,,10
	.p2align 3
.L2862:
	leaq	56(%rsp), %rdx
	xorl	%r8d, %r8d
	leaq	96(%rsp), %rcx
	movq	%r9, 40(%rsp)
.LEHB195:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE195:
	movq	%rax, 96(%rsp)
	movq	%rax, %rcx
	movq	56(%rsp), %rax
	movq	40(%rsp), %r9
	testq	%rax, %rax
	movq	%rax, 112(%rsp)
	leaq	1(%rax), %r8
	je	.L2863
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L2866
	jmp	.L2864
	.p2align 4,,10
	.p2align 3
.L2888:
	vzeroupper
	jmp	.L2871
	.p2align 4,,10
	.p2align 3
.L2863:
	movzbl	(%r9), %eax
	movb	%al, (%rcx)
	movq	56(%rsp), %rax
	jmp	.L2866
.L2883:
	leaq	64(%rsp), %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L2873:
	xorl	%eax, %eax
	addq	$24, %rsi
	movq	%rbp, %rcx
	movq	%rax, 216(%rsp)
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	movq	%rsi, 208(%rsp)
	addq	$16, %rax
	movq	%rax, 224(%rsp)
	call	_ZNSt8ios_baseD2Ev
.L2860:
	movq	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	leaq	200(%rsp), %rcx
	addq	$16, %rax
	movq	%rax, 144(%rsp)
	call	_ZNSt6localeD1Ev
	movq	%rbx, %rcx
.LEHB196:
	call	_Unwind_Resume
.LEHE196:
.L2881:
	movq	%rax, %rbx
	cmpb	$0, 128(%rsp)
	je	.L2889
	movb	$0, 128(%rsp)
	leaq	96(%rsp), %rcx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L2873
.L2874:
.LEHB197:
	call	_ZSt27__throw_bad_optional_accessv
.LEHE197:
.L2889:
	vzeroupper
	jmp	.L2873
.L2880:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L2873
.L2882:
	movq	%rax, %rbx
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	movq	%rbp, %rcx
	addq	$16, %rax
	movq	%rax, 224(%rsp)
	vzeroupper
	call	_ZNSt8ios_baseD2Ev
	jmp	.L2860
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA5418:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5418-.LLSDACSB5418
.LLSDACSB5418:
	.uleb128 .LEHB191-.LFB5418
	.uleb128 .LEHE191-.LEHB191
	.uleb128 .L2882-.LFB5418
	.uleb128 0
	.uleb128 .LEHB192-.LFB5418
	.uleb128 .LEHE192-.LEHB192
	.uleb128 .L2880-.LFB5418
	.uleb128 0
	.uleb128 .LEHB193-.LFB5418
	.uleb128 .LEHE193-.LEHB193
	.uleb128 .L2883-.LFB5418
	.uleb128 0
	.uleb128 .LEHB194-.LFB5418
	.uleb128 .LEHE194-.LEHB194
	.uleb128 .L2881-.LFB5418
	.uleb128 0
	.uleb128 .LEHB195-.LFB5418
	.uleb128 .LEHE195-.LEHB195
	.uleb128 .L2883-.LFB5418
	.uleb128 0
	.uleb128 .LEHB196-.LFB5418
	.uleb128 .LEHE196-.LEHB196
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB197-.LFB5418
	.uleb128 .LEHE197-.LEHB197
	.uleb128 .L2881-.LFB5418
	.uleb128 0
.LLSDACSE5418:
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEv,"x"
	.linkonce discard
	.seh_endproc
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_user_netERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESG_,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_user_netERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESG_
	.def	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_user_netERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESG_;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_user_netERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESG_
_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_user_netERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESG_:
.LFB5408:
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
	subq	$664, %rsp
	.seh_stackalloc	664
	.seh_endprologue
	movq	8(%r8), %rbx
	movq	8(%rdx), %r13
	movq	(%rdx), %r14
	movq	(%r8), %rdi
	leaq	(%rbx,%r13), %rdx
	leaq	112(%rsp), %rbp
	movq	%r8, %rsi
	movq	%rcx, 736(%rsp)
	leaq	128(%rsp), %r12
	movq	%rbp, %rcx
	movq	%r12, 112(%rsp)
	movq	$0, 120(%rsp)
	movb	$0, 128(%rsp)
.LEHB198:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
	movabsq	$9223372036854775806, %rax
	subq	120(%rsp), %rax
	cmpq	%r13, %rax
	jb	.L2940
	movq	%r13, %r8
	movq	%r14, %rdx
	movq	%rbp, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
	movabsq	$9223372036854775806, %rax
	subq	120(%rsp), %rax
	cmpq	%rbx, %rax
	jb	.L2941
	movq	%rbx, %r8
	movq	%rdi, %rdx
	movq	%rbp, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE198:
	leaq	384(%rsp), %r14
	leaq	160(%rsp), %r13
	movq	%r14, %rcx
	call	_ZNSt8ios_baseC2Ev
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	vpxor	%xmm0, %xmm0, %xmm0
	movw	%cx, 608(%rsp)
	vmovdqu	%ymm0, 616(%rsp)
	addq	$16, %rax
	movq	%rax, 384(%rsp)
	movq	.refptr._ZTTSt14basic_ifstreamIcSt11char_traitsIcEE(%rip), %rax
	movq	$0, 600(%rsp)
	movq	8(%rax), %rbx
	movq	16(%rax), %r15
	movq	-24(%rbx), %rax
	movq	%rbx, 160(%rsp)
	movq	%r15, 160(%rsp,%rax)
	movq	$0, 168(%rsp)
	movq	-24(%rbx), %rcx
	addq	%r13, %rcx
	vzeroupper
.LEHB199:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E
.LEHE199:
	movq	.refptr._ZTVSt14basic_ifstreamIcSt11char_traitsIcEE(%rip), %rax
	leaq	176(%rsp), %rdi
	movq	%rdi, %rcx
	addq	$24, %rax
	movq	%rax, 160(%rsp)
	movq	.refptr._ZTVSt14basic_ifstreamIcSt11char_traitsIcEE(%rip), %rax
	addq	$64, %rax
	movq	%rax, 384(%rsp)
.LEHB200:
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEEC1Ev
.LEHE200:
	movq	%rdi, %rdx
	movq	%r14, %rcx
.LEHB201:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E
	movq	112(%rsp), %rdx
	movl	$12, %r8d
	movq	%rdi, %rcx
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmode
	movq	160(%rsp), %rdx
	movq	-24(%rdx), %rcx
	addq	%r13, %rcx
	testq	%rax, %rax
	je	.L2942
	xorl	%edx, %edx
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.LEHE201:
.L2897:
	movq	112(%rsp), %rcx
	cmpq	%r12, %rcx
	je	.L2898
	movq	128(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2898:
	movq	736(%rsp), %rcx
.LEHB202:
	call	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE10initializeEv
.LEHE202:
	movq	736(%rsp), %rcx
	leaq	96(%rsp), %r9
	leaq	80(%rsp), %r8
	movq	%r13, %rdx
	movq	%r8, 48(%rsp)
	movq	%r9, 80(%rsp)
	movq	%r9, 40(%rsp)
	movq	$0, 88(%rsp)
	movb	$0, 96(%rsp)
.LEHB203:
	call	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE15read_parametersERSiRNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.LEHE203:
	testb	%al, %al
	movq	40(%rsp), %r9
	je	.L2903
	movq	88(%rsp), %rax
	movq	80(%rsp), %r10
	movq	%r12, 112(%rsp)
	movq	%rax, 72(%rsp)
	cmpq	$15, %rax
	ja	.L2904
	leaq	1(%rax), %r8
	movq	%r12, %rcx
	testq	%rax, %rax
	je	.L2905
.L2906:
	movq	%r10, %rdx
	movq	%r9, 40(%rsp)
	call	memcpy
	movq	72(%rsp), %rax
	movq	40(%rsp), %r9
.L2908:
	movq	80(%rsp), %rcx
	movq	%rax, 120(%rsp)
	movb	$1, 144(%rsp)
	cmpq	%r9, %rcx
	jne	.L2910
.L2912:
	movq	736(%rsp), %rax
	movq	%rsi, %rdx
	leaq	48(%rax), %rcx
.LEHB204:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
	cmpb	$0, 144(%rsp)
	je	.L2916
	movq	736(%rsp), %rax
	movq	%rbp, %rdx
	leaq	80(%rax), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
.LEHE204:
	cmpb	$0, 144(%rsp)
	je	.L2913
	movq	112(%rsp), %rcx
	cmpq	%r12, %rcx
	je	.L2913
	movq	128(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
	jmp	.L2913
	.p2align 4,,10
	.p2align 3
.L2903:
	movq	80(%rsp), %rcx
	vpxor	%xmm0, %xmm0, %xmm0
	movq	$0, 144(%rsp)
	vmovdqu	%ymm0, 112(%rsp)
	cmpq	%r9, %rcx
	je	.L2937
	vzeroupper
.L2910:
	movq	96(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
	cmpb	$0, 144(%rsp)
	jne	.L2912
.L2913:
	movq	.refptr._ZTVSt14basic_ifstreamIcSt11char_traitsIcEE(%rip), %rax
	movq	%rdi, %rcx
	addq	$24, %rax
	movq	%rax, 160(%rsp)
	movq	.refptr._ZTVSt14basic_ifstreamIcSt11char_traitsIcEE(%rip), %rax
	addq	$64, %rax
	movq	%rax, 384(%rsp)
	movq	.refptr._ZTVSt13basic_filebufIcSt11char_traitsIcEE(%rip), %rax
	addq	$16, %rax
	movq	%rax, 176(%rsp)
.LEHB205:
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEE5closeEv
.LEHE205:
.L2919:
	leaq	248(%rsp), %rcx
	call	_ZNSt12__basic_fileIcED1Ev
	movq	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	leaq	232(%rsp), %rcx
	addq	$16, %rax
	movq	%rax, 176(%rsp)
	call	_ZNSt6localeD1Ev
	movq	-24(%rbx), %rax
	movq	%rbx, 160(%rsp)
	movq	%r14, %rcx
	movq	%r15, 160(%rsp,%rax)
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	movq	$0, 168(%rsp)
	addq	$16, %rax
	movq	%rax, 384(%rsp)
	call	_ZNSt8ios_baseD2Ev
	nop
	addq	$664, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.p2align 4,,10
	.p2align 3
.L2942:
	movl	32(%rcx), %edx
	orl	$4, %edx
.LEHB206:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.LEHE206:
	jmp	.L2897
	.p2align 4,,10
	.p2align 3
.L2904:
	leaq	72(%rsp), %rdx
	xorl	%r8d, %r8d
	movq	%rbp, %rcx
	movq	%r9, 56(%rsp)
	movq	%r10, 40(%rsp)
.LEHB207:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE207:
	movq	%rax, 112(%rsp)
	movq	%rax, %rcx
	movq	72(%rsp), %rax
	movq	40(%rsp), %r10
	movq	56(%rsp), %r9
	testq	%rax, %rax
	movq	%rax, 128(%rsp)
	leaq	1(%rax), %r8
	je	.L2905
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L2908
	jmp	.L2906
	.p2align 4,,10
	.p2align 3
.L2937:
	vzeroupper
	jmp	.L2913
	.p2align 4,,10
	.p2align 3
.L2905:
	movzbl	(%r10), %eax
	movb	%al, (%rcx)
	movq	72(%rsp), %rax
	jmp	.L2908
.L2930:
	movq	48(%rsp), %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L2915:
	movq	%r13, %rcx
	call	_ZNSt14basic_ifstreamIcSt11char_traitsIcEED1Ev
	movq	%rbx, %rcx
.LEHB208:
	call	_Unwind_Resume
.L2924:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L2915
.L2928:
	movq	%rax, %rsi
	movq	%rdi, %rcx
	vzeroupper
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEED1Ev
	movq	%rsi, %rax
	jmp	.L2901
.L2927:
	vzeroupper
.L2901:
	movq	-24(%rbx), %rdx
	movq	%rbx, 160(%rsp)
	movq	%rax, %rbx
	movq	%r15, 160(%rsp,%rdx)
	xorl	%edx, %edx
	movq	%rdx, 168(%rsp)
	jmp	.L2902
.L2929:
	movq	%rax, %rbx
	movq	%rbp, %rcx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%rbx, %rcx
	call	_Unwind_Resume
.LEHE208:
.L2941:
	leaq	.LC10(%rip), %rcx
.LEHB209:
	call	_ZSt20__throw_length_errorPKc
.LEHE209:
.L2926:
	movq	%rax, %rbx
	vzeroupper
.L2902:
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	movq	%r14, %rcx
	addq	$16, %rax
	movq	%rax, 384(%rsp)
	call	_ZNSt8ios_baseD2Ev
	movq	%rbp, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%rbx, %rcx
.LEHB210:
	call	_Unwind_Resume
.LEHE210:
.L2940:
	leaq	.LC10(%rip), %rcx
.LEHB211:
	call	_ZSt20__throw_length_errorPKc
.LEHE211:
.L2925:
	movq	%rax, %rbx
	cmpb	$0, 144(%rsp)
	je	.L2938
	movb	$0, 144(%rsp)
	movq	%rbp, %rcx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L2915
.L2931:
	movq	%rax, %rcx
	vzeroupper
	call	__cxa_begin_catch
	call	__cxa_end_catch
	jmp	.L2919
.L2916:
.LEHB212:
	call	_ZSt27__throw_bad_optional_accessv
.LEHE212:
.L2938:
	vzeroupper
	jmp	.L2915
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
	.align 4
.LLSDA5408:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATT5408-.LLSDATTD5408
.LLSDATTD5408:
	.byte	0x1
	.uleb128 .LLSDACSE5408-.LLSDACSB5408
.LLSDACSB5408:
	.uleb128 .LEHB198-.LFB5408
	.uleb128 .LEHE198-.LEHB198
	.uleb128 .L2929-.LFB5408
	.uleb128 0
	.uleb128 .LEHB199-.LFB5408
	.uleb128 .LEHE199-.LEHB199
	.uleb128 .L2926-.LFB5408
	.uleb128 0
	.uleb128 .LEHB200-.LFB5408
	.uleb128 .LEHE200-.LEHB200
	.uleb128 .L2927-.LFB5408
	.uleb128 0
	.uleb128 .LEHB201-.LFB5408
	.uleb128 .LEHE201-.LEHB201
	.uleb128 .L2928-.LFB5408
	.uleb128 0
	.uleb128 .LEHB202-.LFB5408
	.uleb128 .LEHE202-.LEHB202
	.uleb128 .L2924-.LFB5408
	.uleb128 0
	.uleb128 .LEHB203-.LFB5408
	.uleb128 .LEHE203-.LEHB203
	.uleb128 .L2930-.LFB5408
	.uleb128 0
	.uleb128 .LEHB204-.LFB5408
	.uleb128 .LEHE204-.LEHB204
	.uleb128 .L2925-.LFB5408
	.uleb128 0
	.uleb128 .LEHB205-.LFB5408
	.uleb128 .LEHE205-.LEHB205
	.uleb128 .L2931-.LFB5408
	.uleb128 0x1
	.uleb128 .LEHB206-.LFB5408
	.uleb128 .LEHE206-.LEHB206
	.uleb128 .L2928-.LFB5408
	.uleb128 0
	.uleb128 .LEHB207-.LFB5408
	.uleb128 .LEHE207-.LEHB207
	.uleb128 .L2930-.LFB5408
	.uleb128 0
	.uleb128 .LEHB208-.LFB5408
	.uleb128 .LEHE208-.LEHB208
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB209-.LFB5408
	.uleb128 .LEHE209-.LEHB209
	.uleb128 .L2929-.LFB5408
	.uleb128 0
	.uleb128 .LEHB210-.LFB5408
	.uleb128 .LEHE210-.LEHB210
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB211-.LFB5408
	.uleb128 .LEHE211-.LEHB211
	.uleb128 .L2929-.LFB5408
	.uleb128 0
	.uleb128 .LEHB212-.LFB5408
	.uleb128 .LEHE212-.LEHB212
	.uleb128 .L2925-.LFB5408
	.uleb128 0
.LLSDACSE5408:
	.byte	0x1
	.byte	0
	.align 4
	.long	0

.LLSDATT5408:
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_user_netERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESG_,"x"
	.linkonce discard
	.seh_endproc
	.section .rdata,"dr"
.LC35:
	.ascii "<internal>\0"
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE4loadERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESE_,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE4loadERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESE_
	.def	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE4loadERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESE_;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE4loadERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESE_
_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE4loadERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESE_:
.LFB5395:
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
	subq	$184, %rsp
	.seh_stackalloc	184
	.seh_endprologue
	movq	(%rdx), %rbx
	leaq	96(%rsp), %rax
	movq	%rcx, %r12
	movb	$0, 106(%rsp)
	movq	%r8, %rbp
	movq	%rax, 80(%rsp)
	movabsq	$7020674649187838268, %rax
	leaq	160(%rsp), %rcx
	movq	%rax, 96(%rsp)
	movl	$15980, %eax
	movw	%ax, 104(%rsp)
	leaq	128(%rsp), %rax
	movq	%rax, 112(%rsp)
	movq	8(%rdx), %rax
	movq	$10, 88(%rsp)
	movq	$0, 120(%rsp)
	movb	$0, 128(%rsp)
	movq	%rcx, 144(%rsp)
	movq	%rax, 40(%rsp)
	cmpq	$15, %rax
	ja	.L2944
	leaq	1(%rax), %r8
	testq	%rax, %rax
	je	.L2945
.L2946:
	movq	%rbx, %rdx
	call	memcpy
	movq	40(%rsp), %rax
.L2951:
	movl	$96, %ecx
	movq	%rax, 152(%rsp)
.LEHB213:
	call	_Znwy
.LEHE213:
	movq	88(%rsp), %rdx
	leaq	16(%rax), %rcx
	movq	80(%rsp), %rbx
	movq	%rax, %rdi
	movq	%rcx, (%rax)
	movq	%rdx, 48(%rsp)
	cmpq	$15, %rdx
	ja	.L2952
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L2953
.L2954:
	movq	%rbx, %rdx
	call	memcpy
	movq	48(%rsp), %rax
.L2955:
	movq	120(%rsp), %rdx
	leaq	48(%rdi), %rcx
	movq	%rax, 8(%rdi)
	movq	%rcx, 32(%rdi)
	movq	112(%rsp), %rbx
	movq	%rdx, 48(%rsp)
	cmpq	$15, %rdx
	ja	.L2956
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L2957
.L2958:
	movq	%rbx, %rdx
	call	memcpy
	movq	48(%rsp), %rax
.L2959:
	movq	152(%rsp), %rdx
	leaq	80(%rdi), %rcx
	movq	%rax, 40(%rdi)
	movq	%rcx, 64(%rdi)
	movq	144(%rsp), %rbx
	movq	%rdx, 48(%rsp)
	cmpq	$15, %rdx
	ja	.L2960
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L2961
.L2962:
	movq	%rbx, %rdx
	call	memcpy
	movq	48(%rsp), %rax
.L2964:
	leaq	96(%rdi), %rsi
	movq	%rax, 72(%rdi)
	leaq	80(%rsp), %r13
	movq	%rsi, 56(%rsp)
	leaq	176(%rsp), %rbx
.L2965:
	subq	$32, %rbx
	movq	(%rbx), %rcx
	leaq	16(%rbx), %rax
	cmpq	%rax, %rcx
	je	.L2971
	movq	16(%rbx), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2971:
	cmpq	%r13, %rbx
	jne	.L2965
	cmpq	$0, 8(%rbp)
	je	.L2972
.L2974:
	movabsq	$7020674649187838268, %r13
	movq	%rdi, %rbx
	jmp	.L2973
	.p2align 4,,10
	.p2align 3
.L3035:
	movq	8(%rbx), %rax
	cmpq	$10, %rax
	je	.L3038
.L2977:
	movq	%rbp, %r8
	movq	%rbx, %rdx
	movq	%r12, %rcx
.LEHB214:
	call	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_user_netERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESG_
.LEHE214:
	cmpq	$10, 8(%rbx)
	je	.L3039
.L2976:
	addq	$32, %rbx
	cmpq	%rsi, %rbx
	je	.L3040
.L2973:
	movq	56(%r12), %r8
	cmpq	8(%rbp), %r8
	jne	.L3035
	testq	%r8, %r8
	je	.L2976
	movq	0(%rbp), %rdx
	movq	48(%r12), %rcx
	call	memcmp
	testl	%eax, %eax
	jne	.L3035
	addq	$32, %rbx
	cmpq	%rsi, %rbx
	jne	.L2973
	.p2align 4
	.p2align 3
.L3040:
	movq	%rdi, %rbx
	.p2align 4
	.p2align 3
.L2985:
	movq	(%rbx), %rcx
	leaq	16(%rbx), %rax
	cmpq	%rax, %rcx
	je	.L2984
	movq	16(%rbx), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L2984:
	addq	$32, %rbx
	cmpq	%rbx, %rsi
	jne	.L2985
	movl	$96, %edx
	movq	%rdi, %rcx
	addq	$184, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
.LEHB215:
	jmp	_ZdlPvy
.LEHE215:
	.p2align 4,,10
	.p2align 3
.L2945:
	movzbl	(%rbx), %eax
	movb	%al, (%rcx)
	movq	40(%rsp), %rax
	jmp	.L2951
	.p2align 4,,10
	.p2align 3
.L3038:
	movq	(%rbx), %rax
	cmpq	%r13, (%rax)
	jne	.L2977
	cmpw	$15980, 8(%rax)
	jne	.L2977
.L2980:
	movq	8(%rbp), %r8
	cmpq	24(%r12), %r8
	jne	.L2976
	testq	%r8, %r8
	je	.L2983
	movq	16(%r12), %rdx
	movq	0(%rbp), %rcx
	call	memcmp
	testl	%eax, %eax
	jne	.L2976
.L2983:
	movq	%r12, %rcx
.LEHB216:
	call	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEv
.LEHE216:
	jmp	.L2976
	.p2align 4,,10
	.p2align 3
.L3039:
	movabsq	$7020674649187838268, %rdx
	movq	(%rbx), %rax
	cmpq	%rdx, (%rax)
	jne	.L2976
	cmpw	$15980, 8(%rax)
	jne	.L2976
	jmp	.L2980
	.p2align 4,,10
	.p2align 3
.L2953:
	movzbl	(%rbx), %eax
	movb	%al, (%rcx)
	movq	48(%rsp), %rax
	jmp	.L2955
	.p2align 4,,10
	.p2align 3
.L2961:
	movzbl	(%rbx), %eax
	movb	%al, (%rcx)
	movq	48(%rsp), %rax
	jmp	.L2964
	.p2align 4,,10
	.p2align 3
.L2957:
	movzbl	(%rbx), %eax
	movb	%al, (%rcx)
	movq	48(%rsp), %rax
	jmp	.L2959
	.p2align 4,,10
	.p2align 3
.L2956:
	leaq	32(%rdi), %rsi
	leaq	48(%rsp), %rdx
	xorl	%r8d, %r8d
	movq	%rsi, %rcx
.LEHB217:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE217:
	movq	%rax, 32(%rdi)
	movq	%rax, %rcx
	movq	48(%rsp), %rax
	movq	%rax, 48(%rdi)
	leaq	1(%rax), %r8
	testq	%rax, %rax
	je	.L2957
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L2959
	jmp	.L2958
	.p2align 4,,10
	.p2align 3
.L2972:
	leaq	16(%r12), %rdx
	movq	%rbp, %rcx
.LEHB218:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
.LEHE218:
	jmp	.L2974
	.p2align 4,,10
	.p2align 3
.L2944:
	leaq	40(%rsp), %rdx
	leaq	144(%rsp), %rcx
	xorl	%r8d, %r8d
.LEHB219:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE219:
	movq	%rax, 144(%rsp)
	movq	%rax, %rcx
	movq	40(%rsp), %rax
	movq	%rax, 160(%rsp)
	leaq	1(%rax), %r8
	testq	%rax, %rax
	je	.L2945
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L2951
	jmp	.L2946
	.p2align 4,,10
	.p2align 3
.L2952:
	leaq	48(%rsp), %rdx
	xorl	%r8d, %r8d
	movq	%rax, %rcx
.LEHB220:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE220:
	movq	%rax, (%rdi)
	movq	%rax, %rcx
	movq	48(%rsp), %rax
	movq	%rax, 16(%rdi)
	leaq	1(%rax), %r8
	testq	%rax, %rax
	je	.L2953
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L2955
	jmp	.L2954
	.p2align 4,,10
	.p2align 3
.L2960:
	leaq	64(%rdi), %rsi
	leaq	48(%rsp), %rdx
	xorl	%r8d, %r8d
	movq	%rsi, %rcx
.LEHB221:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE221:
	movq	%rax, 64(%rdi)
	movq	%rax, %rcx
	movq	48(%rsp), %rax
	movq	%rax, 80(%rdi)
	leaq	1(%rax), %r8
	testq	%rax, %rax
	je	.L2961
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L2964
	jmp	.L2962
.L2998:
	movq	%rax, %rbx
	leaq	176(%rsp), %rsi
	vzeroupper
.L2970:
	leaq	80(%rsp), %r13
.L2987:
	subq	$32, %rsi
	movq	%rsi, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	cmpq	%r13, %rsi
	jne	.L2987
	movl	$2, %eax
	jmp	.L2949
.L2999:
	movq	%rdi, 48(%rsp)
	leaq	48(%rsp), %rcx
	movq	%rax, %rbx
	movq	%rsi, 64(%rsp)
	vzeroupper
	call	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED1Ev
.L3036:
	movq	%rbx, %rcx
.LEHB222:
	call	_Unwind_Resume
.LEHE222:
.L2997:
	movq	%rax, %rbx
	xorl	%eax, %eax
	leaq	80(%rsp), %r13
	vzeroupper
.L2949:
	movl	$2, %esi
	subq	%rax, %rsi
	salq	$5, %rsi
	addq	%r13, %rsi
.L2989:
	cmpq	%r13, %rsi
	je	.L3036
	subq	$32, %rsi
	movq	%rsi, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L2989
.L3001:
	movq	%rax, %rbx
	movq	%rdi, %rsi
.L2967:
	movq	%rdi, %rbp
	vzeroupper
.L2968:
	cmpq	%rsi, %rbp
	je	.L3041
	movq	%rbp, %rcx
	addq	$32, %rbp
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L2968
.L3041:
	movl	$96, %edx
	movq	%rdi, %rcx
	leaq	176(%rsp), %rsi
	call	_ZdlPvy
	jmp	.L2970
.L3000:
	movq	%rax, %rbx
	jmp	.L2967
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA5395:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5395-.LLSDACSB5395
.LLSDACSB5395:
	.uleb128 .LEHB213-.LFB5395
	.uleb128 .LEHE213-.LEHB213
	.uleb128 .L2998-.LFB5395
	.uleb128 0
	.uleb128 .LEHB214-.LFB5395
	.uleb128 .LEHE214-.LEHB214
	.uleb128 .L2999-.LFB5395
	.uleb128 0
	.uleb128 .LEHB215-.LFB5395
	.uleb128 .LEHE215-.LEHB215
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB216-.LFB5395
	.uleb128 .LEHE216-.LEHB216
	.uleb128 .L2999-.LFB5395
	.uleb128 0
	.uleb128 .LEHB217-.LFB5395
	.uleb128 .LEHE217-.LEHB217
	.uleb128 .L3000-.LFB5395
	.uleb128 0
	.uleb128 .LEHB218-.LFB5395
	.uleb128 .LEHE218-.LEHB218
	.uleb128 .L2999-.LFB5395
	.uleb128 0
	.uleb128 .LEHB219-.LFB5395
	.uleb128 .LEHE219-.LEHB219
	.uleb128 .L2997-.LFB5395
	.uleb128 0
	.uleb128 .LEHB220-.LFB5395
	.uleb128 .LEHE220-.LEHB220
	.uleb128 .L3001-.LFB5395
	.uleb128 0
	.uleb128 .LEHB221-.LFB5395
	.uleb128 .LEHE221-.LEHB221
	.uleb128 .L3000-.LFB5395
	.uleb128 0
	.uleb128 .LEHB222-.LFB5395
	.uleb128 .LEHE222-.LEHB222
	.uleb128 0
	.uleb128 0
.LLSDACSE5395:
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE4loadERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESE_,"x"
	.linkonce discard
	.seh_endproc
	.section	.text$_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE16write_parametersERSoRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE16write_parametersERSoRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	.def	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE16write_parametersERSoRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE16write_parametersERSoRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE16write_parametersERSoRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
.LFB5457:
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
	subq	$88, %rsp
	.seh_stackalloc	88
	vmovups	%xmm6, 64(%rsp)
	.seh_savexmm	%xmm6, 64
	.seh_endprologue
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movl	$2062757664, 56(%rsp)
	movq	%rcx, %r12
	movq	%rdx, %rsi
	movq	%r8, %rbx
	jne	.L3105
	leaq	60(%rsp), %rdx
	movl	$4, %r8d
	movq	%rsi, %rcx
	movl	$2062757664, 60(%rsp)
	call	_ZNSo5writeEPKcx
.L3044:
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movl	$470819058, 56(%rsp)
	jne	.L3106
	leaq	60(%rsp), %rdx
	movl	$4, %r8d
	movq	%rsi, %rcx
	movl	$470819058, 60(%rsp)
	call	_ZNSo5writeEPKcx
.L3046:
	movq	8(%rbx), %rdx
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movl	8(%rbx), %eax
	movl	%edx, 56(%rsp)
	jne	.L3107
	leaq	60(%rsp), %rdx
	movl	$4, %r8d
	movq	%rsi, %rcx
	movl	%eax, 60(%rsp)
	call	_ZNSo5writeEPKcx
.L3048:
	movq	(%rbx), %rdx
	movq	8(%rbx), %r8
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
	movq	(%rsi), %rax
	movq	-24(%rax), %rax
	testb	$5, 32(%rsi,%rax)
	je	.L3049
.L3059:
	xorl	%eax, %eax
.L3042:
	vmovups	64(%rsp), %xmm6
	addq	$88, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
.L3049:
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movq	(%r12), %rbp
	movl	$2133021880, 56(%rsp)
	jne	.L3108
	leaq	60(%rsp), %rdx
	movl	$4, %r8d
	movq	%rsi, %rcx
	movl	$2133021880, 60(%rsp)
	call	_ZNSo5writeEPKcx
.L3052:
	leaq	_ZN9Stockfish4Eval4NNUE18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEE23InversePackusEpi16OrderE(%rip), %rdx
	movq	%rbp, %rcx
	movq	%rbp, %rdi
	leaq	6144(%rbp), %r13
	leaq	12288(%rbp), %rbx
	call	_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy3072ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE
	leaq	_ZN9Stockfish4Eval4NNUE18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEE23InversePackusEpi16OrderE(%rip), %rdx
	movq	%r13, %rcx
	leaq	138424320(%rbp), %r14
	call	_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy69206016ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE
	movq	%rbx, %rdx
	movq	%r13, %rcx
	.p2align 4
	.p2align 3
.L3054:
	movq	%rcx, %rax
	.p2align 5
	.p2align 4
	.p2align 3
.L3053:
	vmovdqu	(%rax), %ymm1
	addq	$32, %rax
	vpsrlw	$15, %ymm1, %ymm0
	vpaddw	%ymm1, %ymm0, %ymm0
	vpsraw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, -32(%rax)
	cmpq	%rdx, %rax
	jne	.L3053
	leaq	6144(%rax), %rdx
	addq	$6144, %rcx
	cmpq	%rdx, %r14
	jne	.L3054
	movq	%rbp, %rax
	.p2align 5
	.p2align 4
	.p2align 3
.L3055:
	vmovdqu	(%rax), %ymm1
	addq	$32, %rax
	vpsrlw	$15, %ymm1, %ymm0
	vpaddw	%ymm1, %ymm0, %ymm0
	vpsraw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, -32(%rax)
	cmpq	%rax, %r13
	jne	.L3055
	movq	%rbp, %rdx
	movq	%rsi, %rcx
	vzeroupper
	call	_ZN9Stockfish4Eval4NNUE13write_leb_128IsEEvRSoPKT_y.constprop.3
	movq	%r13, %rdx
	movq	%rsi, %rcx
	call	_ZN9Stockfish4Eval4NNUE13write_leb_128IsEEvRSoPKT_y.constprop.2
	leaq	138418176(%rbp), %rdx
	movq	%rsi, %rcx
	call	_ZN9Stockfish4Eval4NNUE13write_leb_128IiEEvRSoPKT_y.constprop.0
	leaq	_ZN9Stockfish4Eval4NNUE18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEE16PackusEpi16OrderE(%rip), %rdx
	movq	%rbp, %rcx
	call	_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy3072ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE
	leaq	_ZN9Stockfish4Eval4NNUE18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEE16PackusEpi16OrderE(%rip), %rdx
	movq	%r13, %rcx
	call	_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy69206016ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE
	movq	%r13, %rdx
	.p2align 4
	.p2align 3
.L3057:
	movq	%rdx, %rax
	.p2align 5
	.p2align 4
	.p2align 3
.L3056:
	vmovdqu	(%rax), %ymm0
	addq	$32, %rax
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, -32(%rax)
	cmpq	%rbx, %rax
	jne	.L3056
	addq	$6144, %rbx
	addq	$6144, %rdx
	cmpq	%r14, %rbx
	jne	.L3057
	.p2align 5
	.p2align 4
	.p2align 3
.L3058:
	vmovdqu	(%rdi), %ymm0
	addq	$32, %rdi
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, -32(%rdi)
	cmpq	%rdi, %r13
	jne	.L3058
	movq	(%rsi), %rax
	movq	-24(%rax), %rax
	testb	$5, 32(%rsi,%rax)
	jne	.L3096
	xorl	%r14d, %r14d
	leaq	60(%rsp), %rbp
	leaq	56(%rsp), %rdi
	vmovd	.LC38(%rip), %xmm6
	vzeroupper
.L3086:
	movq	8(%r12), %r13
	movl	$1664316490, 56(%rsp)
	addq	%r14, %r13
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	jne	.L3109
	movl	$4, %r8d
	movq	%rbp, %rdx
	movq	%rsi, %rcx
	vmovd	%xmm6, 60(%rsp)
	call	_ZNSo5writeEPKcx
.L3061:
	movzbl	_ZN9StockfishL14IsLittleEndianE(%rip), %eax
	movq	%r13, %r15
	leaq	64(%r13), %rbx
	testb	%al, %al
	je	.L3067
	jmp	.L3110
.L3064:
	movl	%edx, 60(%rsp)
	movl	$4, %r8d
	movq	%rbp, %rdx
.L3099:
	movq	%rsi, %rcx
	addq	$4, %r15
	call	_ZNSo5writeEPKcx
	cmpq	%rbx, %r15
	je	.L3065
	movzbl	_ZN9StockfishL14IsLittleEndianE(%rip), %eax
.L3067:
	movl	(%r15), %edx
	movl	%edx, 56(%rsp)
	testb	%al, %al
	je	.L3064
	movl	$4, %r8d
	movq	%rdi, %rdx
	jmp	.L3099
.L3110:
	movl	$64, %r8d
	movq	%r13, %rdx
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
.L3065:
	leaq	49216(%r13), %r15
	jmp	.L3063
	.p2align 4,,10
	.p2align 3
.L3112:
	movl	$1, %r8d
	movq	%rdi, %rdx
.L3100:
	movq	%rsi, %rcx
	addq	$1, %rbx
	call	_ZNSo5writeEPKcx
	cmpq	%rbx, %r15
	je	.L3111
.L3063:
	movzbl	(%rbx), %eax
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movb	%al, 56(%rsp)
	jne	.L3112
	movb	%al, 60(%rsp)
	movl	$1, %r8d
	movq	%rbp, %rdx
	jmp	.L3100
.L3111:
	movq	(%rsi), %rax
	movq	-24(%rax), %rax
	testb	$5, 32(%rsi,%rax)
	jne	.L3059
	movzbl	_ZN9StockfishL14IsLittleEndianE(%rip), %eax
	leaq	49280(%r13), %r15
	leaq	49408(%r13), %rbx
	testb	%al, %al
	je	.L3076
	jmp	.L3113
	.p2align 4,,10
	.p2align 3
.L3073:
	movl	%edx, 60(%rsp)
	movl	$4, %r8d
	movq	%rbp, %rdx
.L3103:
	movq	%rsi, %rcx
	addq	$4, %r15
	call	_ZNSo5writeEPKcx
	cmpq	%r15, %rbx
	je	.L3074
	movzbl	_ZN9StockfishL14IsLittleEndianE(%rip), %eax
.L3076:
	movl	(%r15), %edx
	movl	%edx, 56(%rsp)
	testb	%al, %al
	je	.L3073
	movl	$4, %r8d
	movq	%rdi, %rdx
	jmp	.L3103
.L3107:
	leaq	56(%rsp), %rdx
	movl	$4, %r8d
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
	jmp	.L3048
.L3113:
	movl	$128, %r8d
	movq	%r15, %rdx
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
.L3074:
	leaq	50432(%r13), %r15
	jmp	.L3072
.L3115:
	movl	$1, %r8d
	movq	%rdi, %rdx
.L3104:
	movq	%rsi, %rcx
	addq	$1, %rbx
	call	_ZNSo5writeEPKcx
	cmpq	%rbx, %r15
	je	.L3114
.L3072:
	movzbl	(%rbx), %eax
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movb	%al, 56(%rsp)
	jne	.L3115
	movb	%al, 60(%rsp)
	movl	$1, %r8d
	movq	%rbp, %rdx
	jmp	.L3104
.L3114:
	movq	(%rsi), %rax
	movq	-24(%rax), %rax
	testb	$5, 32(%rsi,%rax)
	jne	.L3059
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	jne	.L3080
	movl	50496(%r13), %eax
	leaq	60(%rsp), %rdx
	movl	$4, %r8d
	movq	%rsi, %rcx
	movl	%eax, 60(%rsp)
	call	_ZNSo5writeEPKcx
.L3082:
	leaq	56(%rsp), %rax
	leaq	50560(%r13), %rbx
	addq	$50592, %r13
	movq	%rax, 40(%rsp)
.L3081:
	movzbl	(%rbx), %eax
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movb	%al, 56(%rsp)
	je	.L3083
	movq	40(%rsp), %rdx
	movl	$1, %r8d
	movq	%rsi, %rcx
	addq	$1, %rbx
	call	_ZNSo5writeEPKcx
	cmpq	%rbx, %r13
	jne	.L3081
.L3085:
	movq	(%rsi), %rax
	movq	-24(%rax), %rax
	testb	$5, 32(%rsi,%rax)
	jne	.L3059
	addq	$50624, %r14
	cmpq	$404992, %r14
	jne	.L3086
	movl	$1, %eax
	jmp	.L3042
.L3109:
	movl	$4, %r8d
	movq	%rdi, %rdx
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
	jmp	.L3061
.L3106:
	leaq	56(%rsp), %rdx
	movl	$4, %r8d
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
	jmp	.L3046
.L3105:
	leaq	56(%rsp), %rdx
	movl	$4, %r8d
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
	jmp	.L3044
.L3108:
	leaq	56(%rsp), %rdx
	movl	$4, %r8d
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
	jmp	.L3052
	.p2align 4,,10
	.p2align 3
.L3083:
	leaq	60(%rsp), %rdx
	movq	%rsi, %rcx
	addq	$1, %rbx
	movb	%al, 60(%rsp)
	movl	$1, %r8d
	call	_ZNSo5writeEPKcx
	cmpq	%r13, %rbx
	jne	.L3081
	jmp	.L3085
.L3080:
	leaq	50496(%r13), %rdx
	movl	$4, %r8d
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
	jmp	.L3082
.L3096:
	vzeroupper
	jmp	.L3059
	.seh_endproc
	.section	.text$_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE4saveERSoRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESH_,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE4saveERSoRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESH_
	.def	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE4saveERSoRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESH_;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE4saveERSoRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESH_
_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE4saveERSoRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESH_:
.LFB5427:
	.seh_endprologue
	movq	8(%r8), %rax
	testq	%rax, %rax
	je	.L3116
	cmpq	$4, %rax
	je	.L3122
.L3118:
	movq	%r9, %r8
	jmp	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE16write_parametersERSoRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	.p2align 4,,10
	.p2align 3
.L3122:
	movq	(%r8), %rax
	cmpl	$1701736270, (%rax)
	jne	.L3118
.L3116:
	xorl	%eax, %eax
	ret
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC39:
	.ascii "Failed to export a net. A non-embedded net can only be saved if the filename is specified\0"
	.align 8
.LC40:
	.ascii "Network saved successfully to \0"
	.section	.text$_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE4saveERKSt8optionalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE4saveERKSt8optionalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE
	.def	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE4saveERKSt8optionalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE4saveERKSt8optionalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE
_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE4saveERKSt8optionalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE:
.LFB5400:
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
	subq	$696, %rsp
	.seh_stackalloc	696
	.seh_endprologue
	movzbl	32(%rdx), %ebx
	leaq	112(%rsp), %rax
	movq	%rcx, %r14
	leaq	128(%rsp), %r12
	movq	$0, 120(%rsp)
	leaq	160(%rsp), %rbp
	movq	%rax, 48(%rsp)
	movq	%r12, 112(%rsp)
	movb	$0, 128(%rsp)
	movq	%rbp, 144(%rsp)
	movq	$0, 152(%rsp)
	movb	$0, 160(%rsp)
	testb	%bl, %bl
	jne	.L3206
	movq	56(%rcx), %r8
	cmpq	24(%rcx), %r8
	je	.L3207
.L3126:
	movq	$89, 32(%rsp)
	leaq	144(%rsp), %rdi
	xorl	%r8d, %r8d
	xorl	%edx, %edx
	leaq	.LC39(%rip), %r9
	movq	%rdi, %rcx
.LEHB223:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy
	movq	.refptr._ZSt4cout(%rip), %rcx
	xorl	%edx, %edx
	call	_ZN9StockfishlsERSoNS_8SyncCoutE
	movq	152(%rsp), %r8
	movq	144(%rsp), %rdx
	movq	%rax, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %r13
	movq	(%rax), %rax
	movq	-24(%rax), %rax
	movq	240(%r13,%rax), %rsi
	testq	%rsi, %rsi
	je	.L3208
	cmpb	$0, 56(%rsi)
	je	.L3129
	movsbl	67(%rsi), %edx
.L3130:
	movq	%r13, %rcx
	call	_ZNSo3putEc
	movq	%rax, %rcx
	call	_ZNSo5flushEv
	movl	$1, %edx
	movq	%rax, %rcx
	call	_ZN9StockfishlsERSoNS_8SyncCoutE
	jmp	.L3131
	.p2align 4,,10
	.p2align 3
.L3207:
	testq	%r8, %r8
	je	.L3127
	movq	16(%rcx), %rdx
	movq	48(%rcx), %rcx
	call	memcmp
	testl	%eax, %eax
	jne	.L3126
.L3127:
	movq	48(%rsp), %rcx
	leaq	16(%r14), %rdx
	leaq	144(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
.LEHE223:
.L3125:
	leaq	424(%rsp), %rbx
	leaq	208(%rsp), %r13
	movq	%rbx, %rcx
	movq	%rbx, 56(%rsp)
	call	_ZNSt8ios_baseC2Ev
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	vpxor	%xmm0, %xmm0, %xmm0
	xorl	%edx, %edx
	vmovdqu	%ymm0, 656(%rsp)
	movq	$0, 640(%rsp)
	addq	$16, %rax
	movq	%rax, 424(%rsp)
	xorl	%eax, %eax
	movw	%ax, 648(%rsp)
	movq	.refptr._ZTTSt14basic_ofstreamIcSt11char_traitsIcEE(%rip), %rax
	movq	8(%rax), %rsi
	movq	16(%rax), %r15
	movq	-24(%rsi), %rcx
	movq	%rsi, 208(%rsp)
	addq	%r13, %rcx
	movq	%r15, (%rcx)
	vzeroupper
.LEHB224:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E
.LEHE224:
	movq	.refptr._ZTVSt14basic_ofstreamIcSt11char_traitsIcEE(%rip), %rax
	leaq	216(%rsp), %rdi
	movq	%rdi, %rcx
	addq	$24, %rax
	movq	%rax, 208(%rsp)
	movq	.refptr._ZTVSt14basic_ofstreamIcSt11char_traitsIcEE(%rip), %rax
	addq	$64, %rax
	movq	%rax, 424(%rsp)
.LEHB225:
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEEC1Ev
.LEHE225:
	movq	%rdi, %rdx
	movq	%rbx, %rcx
.LEHB226:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E
	movq	112(%rsp), %rdx
	movl	$20, %r8d
	movq	%rdi, %rcx
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmode
	movq	208(%rsp), %rdx
	movq	-24(%rdx), %rcx
	addq	%r13, %rcx
	testq	%rax, %rax
	je	.L3209
	xorl	%edx, %edx
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.LEHE226:
.L3133:
	movq	56(%r14), %rax
	testq	%rax, %rax
	je	.L3134
	cmpq	$4, %rax
	je	.L3210
.L3140:
	leaq	80(%r14), %r8
	movq	%r13, %rdx
	movq	%r14, %rcx
.LEHB227:
	call	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE16write_parametersERSoRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.LEHE227:
	movl	%eax, %ebx
	testb	%al, %al
	je	.L3134
	movq	112(%rsp), %rax
	leaq	176(%rsp), %rcx
	leaq	192(%rsp), %r14
	movq	$0, 184(%rsp)
	movq	%rcx, 64(%rsp)
	movq	%rax, 88(%rsp)
	movq	120(%rsp), %rax
	movq	%r14, 176(%rsp)
	leaq	30(%rax), %rdx
	movq	%rax, 80(%rsp)
	movb	$0, 192(%rsp)
.LEHB228:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
	movabsq	$-9223372036854775777, %rax
	addq	184(%rsp), %rax
	cmpq	$29, %rax
	jbe	.L3211
	movq	64(%rsp), %rcx
	movl	$30, %r8d
	leaq	.LC40(%rip), %rdx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
	movabsq	$9223372036854775806, %rax
	subq	184(%rsp), %rax
	cmpq	80(%rsp), %rax
	jb	.L3212
	movq	80(%rsp), %r8
	movq	88(%rsp), %rdx
	movq	64(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE228:
	movq	144(%rsp), %rax
	movq	%rax, %r8
	cmpq	%rbp, %rax
	je	.L3213
.L3200:
	movq	176(%rsp), %rcx
	movq	184(%rsp), %rdx
	cmpq	%r14, %rcx
	je	.L3169
	vmovq	%rdx, %xmm1
	movq	160(%rsp), %r8
	vpinsrq	$1, 192(%rsp), %xmm1, %xmm0
	movq	%rcx, 144(%rsp)
	vmovdqu	%xmm0, 152(%rsp)
	testq	%rax, %rax
	je	.L3158
	movq	%rax, 176(%rsp)
	movq	%r8, 192(%rsp)
.L3157:
	movb	$0, (%rax)
	movq	176(%rsp), %rcx
	cmpq	%r14, %rcx
	je	.L3159
	movq	192(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L3159:
	movq	.refptr._ZSt4cout(%rip), %rcx
	xorl	%edx, %edx
.LEHB229:
	call	_ZN9StockfishlsERSoNS_8SyncCoutE
	movq	152(%rsp), %r8
	movq	144(%rsp), %rdx
	movq	%rax, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %r8
	movq	(%rax), %rax
	movq	-24(%rax), %rax
	movq	240(%r8,%rax), %r14
	testq	%r14, %r14
	je	.L3214
	cmpb	$0, 56(%r14)
	je	.L3161
	movsbl	67(%r14), %edx
.L3162:
	movq	%r8, %rcx
	call	_ZNSo3putEc
	movq	%rax, %rcx
	call	_ZNSo5flushEv
	movq	.refptr._ZTVSt14basic_ofstreamIcSt11char_traitsIcEE(%rip), %rdx
	movq	%rax, %rcx
	movq	.refptr._ZTVSt13basic_filebufIcSt11char_traitsIcEE(%rip), %rax
	addq	$24, %rdx
	addq	$16, %rax
	vmovq	%rdx, %xmm0
	movl	$1, %edx
	vpinsrq	$1, %rax, %xmm0, %xmm0
	vmovdqu	%xmm0, 64(%rsp)
	call	_ZN9StockfishlsERSoNS_8SyncCoutE
.LEHE229:
	movq	.refptr._ZTVSt14basic_ofstreamIcSt11char_traitsIcEE(%rip), %rax
	vmovdqu	64(%rsp), %xmm0
	movq	%rdi, %rcx
	vmovdqu	%xmm0, 208(%rsp)
	addq	$64, %rax
	movq	%rax, 424(%rsp)
.LEHB230:
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEE5closeEv
.LEHE230:
.L3164:
	leaq	288(%rsp), %rcx
	call	_ZNSt12__basic_fileIcED1Ev
	movq	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	leaq	272(%rsp), %rcx
	addq	$16, %rax
	movq	%rax, 216(%rsp)
	call	_ZNSt6localeD1Ev
	movq	-24(%rsi), %rax
	movq	56(%rsp), %rcx
	movq	%rsi, 208(%rsp)
	movq	%r15, 208(%rsp,%rax)
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	addq	$16, %rax
	movq	%rax, 424(%rsp)
	call	_ZNSt8ios_baseD2Ev
.L3131:
	movq	144(%rsp), %rcx
	cmpq	%rbp, %rcx
	je	.L3165
	movq	160(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L3165:
	movq	112(%rsp), %rcx
	cmpq	%r12, %rcx
	je	.L3123
	movq	128(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L3123:
	movl	%ebx, %eax
	addq	$696, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.p2align 4,,10
	.p2align 3
.L3210:
	movq	48(%r14), %rax
	cmpl	$1701736270, (%rax)
	jne	.L3140
.L3134:
	leaq	192(%rsp), %r14
	leaq	176(%rsp), %rcx
	xorl	%r8d, %r8d
	movq	$22, 104(%rsp)
	leaq	104(%rsp), %rdx
	movq	%r14, 176(%rsp)
.LEHB231:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
	movq	%rax, %rdx
	movq	%rax, 176(%rsp)
	movq	104(%rsp), %rax
	movabsq	$8390891584591569007, %rbx
	movabsq	$8367798494427701574, %rcx
	movq	%rax, 192(%rsp)
	movq	%rbx, 8(%rdx)
	movabsq	$8387230966394942578, %rbx
	movq	%rcx, (%rdx)
	movq	%rbx, 14(%rdx)
	movq	176(%rsp), %rdx
	xorl	%ebx, %ebx
	movq	%rax, 184(%rsp)
	movb	$0, (%rdx,%rax)
	movq	144(%rsp), %rax
	movq	%rax, %r8
	cmpq	%rbp, %rax
	jne	.L3200
.L3213:
	movq	176(%rsp), %rax
	cmpq	%r14, %rax
	je	.L3215
	vmovq	184(%rsp), %xmm2
	movq	%rax, 144(%rsp)
	vpinsrq	$1, 192(%rsp), %xmm2, %xmm0
	vmovdqu	%xmm0, 152(%rsp)
.L3158:
	movq	%r14, 176(%rsp)
	leaq	192(%rsp), %r14
	movq	%r14, %rax
	jmp	.L3157
	.p2align 4,,10
	.p2align 3
.L3161:
	movq	%r14, %rcx
	movq	%r8, 64(%rsp)
	call	_ZNKSt5ctypeIcE13_M_widen_initEv
	movq	(%r14), %rax
	movq	64(%rsp), %r8
	movl	$10, %edx
	leaq	_ZNKSt5ctypeIcE8do_widenEc(%rip), %rcx
	movq	48(%rax), %rax
	cmpq	%rcx, %rax
	je	.L3162
	movq	%r14, %rcx
	call	*%rax
.LEHE231:
	movq	64(%rsp), %r8
	movsbl	%al, %edx
	jmp	.L3162
	.p2align 4,,10
	.p2align 3
.L3206:
	movq	%rax, %rcx
	leaq	144(%rsp), %rdi
.LEHB232:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
.LEHE232:
	jmp	.L3125
	.p2align 4,,10
	.p2align 3
.L3209:
	movl	32(%rcx), %edx
	orl	$4, %edx
.LEHB233:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.LEHE233:
	jmp	.L3133
	.p2align 4,,10
	.p2align 3
.L3129:
	movq	%rsi, %rcx
.LEHB234:
	call	_ZNKSt5ctypeIcE13_M_widen_initEv
	movq	(%rsi), %rax
	leaq	_ZNKSt5ctypeIcE8do_widenEc(%rip), %rcx
	movl	$10, %edx
	movq	48(%rax), %rax
	cmpq	%rcx, %rax
	je	.L3130
	movq	%rsi, %rcx
	call	*%rax
.LEHE234:
	movsbl	%al, %edx
	jmp	.L3130
	.p2align 4,,10
	.p2align 3
.L3215:
	movq	184(%rsp), %rdx
	.p2align 4
	.p2align 3
.L3169:
	testq	%rdx, %rdx
	je	.L3148
	cmpq	$1, %rdx
	je	.L3216
	movl	%edx, %eax
	cmpl	$8, %edx
	jnb	.L3151
	testb	$4, %dl
	jne	.L3217
	testl	%edx, %edx
	je	.L3148
	movzbl	192(%rsp), %eax
	movb	%al, (%r8)
	testb	$2, %dl
	jne	.L3201
.L3205:
	movq	144(%rsp), %r8
	movq	184(%rsp), %rdx
	.p2align 4
	.p2align 3
.L3148:
	movq	%rdx, 152(%rsp)
	movb	$0, (%r8,%rdx)
	movq	176(%rsp), %rax
	jmp	.L3157
	.p2align 4,,10
	.p2align 3
.L3216:
	movzbl	192(%rsp), %eax
	movb	%al, (%r8)
	movq	144(%rsp), %r8
	movq	184(%rsp), %rdx
	jmp	.L3148
	.p2align 4,,10
	.p2align 3
.L3151:
	movq	192(%rsp), %rax
	movq	%rax, (%r8)
	movl	%edx, %eax
	movq	-8(%r14,%rax), %rcx
	movq	%rcx, -8(%r8,%rax)
	leaq	8(%r8), %rcx
	movq	%r8, %rax
	movq	%r14, %r8
	andq	$-8, %rcx
	subq	%rcx, %rax
	subq	%rax, %r8
	addl	%edx, %eax
	andl	$-8, %eax
	cmpl	$8, %eax
	jb	.L3205
	andl	$-8, %eax
	xorl	%edx, %edx
.L3155:
	movl	%edx, %r9d
	addl	$8, %edx
	movq	(%r8,%r9), %r10
	movq	%r10, (%rcx,%r9)
	cmpl	%eax, %edx
	jb	.L3155
	jmp	.L3205
.L3217:
	movl	192(%rsp), %edx
	movl	%edx, (%r8)
	movl	-4(%r14,%rax), %edx
	movl	%edx, -4(%r8,%rax)
	movq	144(%rsp), %r8
	movq	184(%rsp), %rdx
	jmp	.L3148
.L3201:
	movl	%edx, %edx
	movzwl	-2(%r14,%rdx), %eax
	movw	%ax, -2(%r8,%rdx)
	movq	144(%rsp), %r8
	movq	184(%rsp), %rdx
	jmp	.L3148
.L3177:
	movq	%rdi, %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEED1Ev
.L3137:
	movq	-24(%rsi), %rax
	movq	%rsi, 208(%rsp)
	movq	%r15, 208(%rsp,%rax)
.L3138:
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	movq	56(%rsp), %rcx
	leaq	144(%rsp), %rdi
	addq	$16, %rax
	movq	%rax, 424(%rsp)
	call	_ZNSt8ios_baseD2Ev
	jmp	.L3139
.L3214:
.LEHB235:
	call	_ZSt16__throw_bad_castv
.LEHE235:
.L3179:
	movq	%rax, %rcx
	vzeroupper
	call	__cxa_begin_catch
	call	__cxa_end_catch
	jmp	.L3164
.L3174:
	movq	%rax, %rbx
	vzeroupper
.L3145:
	movq	%r13, %rcx
	leaq	144(%rsp), %rdi
	call	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	jmp	.L3139
.L3175:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L3138
.L3176:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L3137
.L3173:
	movq	%rax, %rbx
	vzeroupper
.L3139:
	movq	%rdi, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	48(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%rbx, %rcx
.LEHB236:
	call	_Unwind_Resume
.LEHE236:
.L3208:
.LEHB237:
	call	_ZSt16__throw_bad_castv
.LEHE237:
.L3211:
	leaq	.LC10(%rip), %rcx
.LEHB238:
	call	_ZSt20__throw_length_errorPKc
.L3178:
	movq	64(%rsp), %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L3145
.L3212:
	leaq	.LC10(%rip), %rcx
	call	_ZSt20__throw_length_errorPKc
	nop
.LEHE238:
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
	.align 4
.LLSDA5400:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATT5400-.LLSDATTD5400
.LLSDATTD5400:
	.byte	0x1
	.uleb128 .LLSDACSE5400-.LLSDACSB5400
.LLSDACSB5400:
	.uleb128 .LEHB223-.LFB5400
	.uleb128 .LEHE223-.LEHB223
	.uleb128 .L3173-.LFB5400
	.uleb128 0
	.uleb128 .LEHB224-.LFB5400
	.uleb128 .LEHE224-.LEHB224
	.uleb128 .L3175-.LFB5400
	.uleb128 0
	.uleb128 .LEHB225-.LFB5400
	.uleb128 .LEHE225-.LEHB225
	.uleb128 .L3176-.LFB5400
	.uleb128 0
	.uleb128 .LEHB226-.LFB5400
	.uleb128 .LEHE226-.LEHB226
	.uleb128 .L3177-.LFB5400
	.uleb128 0
	.uleb128 .LEHB227-.LFB5400
	.uleb128 .LEHE227-.LEHB227
	.uleb128 .L3174-.LFB5400
	.uleb128 0
	.uleb128 .LEHB228-.LFB5400
	.uleb128 .LEHE228-.LEHB228
	.uleb128 .L3178-.LFB5400
	.uleb128 0
	.uleb128 .LEHB229-.LFB5400
	.uleb128 .LEHE229-.LEHB229
	.uleb128 .L3174-.LFB5400
	.uleb128 0
	.uleb128 .LEHB230-.LFB5400
	.uleb128 .LEHE230-.LEHB230
	.uleb128 .L3179-.LFB5400
	.uleb128 0x1
	.uleb128 .LEHB231-.LFB5400
	.uleb128 .LEHE231-.LEHB231
	.uleb128 .L3174-.LFB5400
	.uleb128 0
	.uleb128 .LEHB232-.LFB5400
	.uleb128 .LEHE232-.LEHB232
	.uleb128 .L3173-.LFB5400
	.uleb128 0
	.uleb128 .LEHB233-.LFB5400
	.uleb128 .LEHE233-.LEHB233
	.uleb128 .L3177-.LFB5400
	.uleb128 0
	.uleb128 .LEHB234-.LFB5400
	.uleb128 .LEHE234-.LEHB234
	.uleb128 .L3173-.LFB5400
	.uleb128 0
	.uleb128 .LEHB235-.LFB5400
	.uleb128 .LEHE235-.LEHB235
	.uleb128 .L3174-.LFB5400
	.uleb128 0
	.uleb128 .LEHB236-.LFB5400
	.uleb128 .LEHE236-.LEHB236
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB237-.LFB5400
	.uleb128 .LEHE237-.LEHB237
	.uleb128 .L3173-.LFB5400
	.uleb128 0
	.uleb128 .LEHB238-.LFB5400
	.uleb128 .LEHE238-.LEHB238
	.uleb128 .L3178-.LFB5400
	.uleb128 0
.LLSDACSE5400:
	.byte	0x1
	.byte	0
	.align 4
	.long	0

.LLSDATT5400:
	.section	.text$_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE4saveERKSt8optionalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE,"x"
	.linkonce discard
	.seh_endproc
	.section	.text$_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy128ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE,"x"
	.linkonce discard
	.p2align 4
	.globl	_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy128ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE
	.def	_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy128ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy128ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE
_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy128ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE:
.LFB6454:
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	.seh_endprologue
	movl	$4, %esi
	movq	%rcx, %rax
	shlx	%rsi, (%rdx), %rcx
	vmovdqu	(%rax,%rcx), %xmm2
	shlx	%rsi, 8(%rdx), %rcx
	vmovdqu	(%rax,%rcx), %xmm0
	shlx	%rsi, 16(%rdx), %rcx
	vmovdqu	(%rax,%rcx), %xmm4
	shlx	%rsi, 24(%rdx), %rcx
	movq	(%rax,%rcx), %r10
	movq	8(%rax,%rcx), %r11
	shlx	%rsi, 32(%rdx), %rcx
	vmovdqu	(%rax,%rcx), %xmm1
	shlx	%rsi, 40(%rdx), %rcx
	vmovdqu	(%rax,%rcx), %xmm3
	shlx	%rsi, 48(%rdx), %rcx
	movq	(%rax,%rcx), %r8
	movq	8(%rax,%rcx), %r9
	shlx	%rsi, 56(%rdx), %rcx
	movq	8(%rax,%rcx), %rbx
	movq	(%rax,%rcx), %rcx
	movq	%r10, 48(%rax)
	movq	%r11, 56(%rax)
	movq	%r9, 104(%rax)
	movq	%rcx, 112(%rax)
	movq	%rbx, 120(%rax)
	movl	%esi, %ebx
	vmovdqu	%xmm2, (%rax)
	vmovdqu	%xmm0, 16(%rax)
	vmovdqu	%xmm1, 64(%rax)
	vmovdqu	%xmm3, 80(%rax)
	movq	%r8, 96(%rax)
	vmovdqu	%xmm4, 32(%rax)
	shlx	%rbx, (%rdx), %r8
	vmovdqu	128(%rax,%r8), %xmm4
	shlx	%rbx, 8(%rdx), %r8
	vmovdqu	128(%rax,%r8), %xmm2
	shlx	%rbx, 16(%rdx), %r8
	vmovdqu	128(%rax,%r8), %xmm0
	shlx	%rbx, 24(%rdx), %r8
	vmovdqu	128(%rax,%r8), %xmm1
	shlx	%rbx, 32(%rdx), %r8
	movq	128(%rax,%r8), %r10
	movq	136(%rax,%r8), %r11
	shlx	%rbx, 40(%rdx), %r8
	shlx	%rbx, 48(%rdx), %rbx
	movq	56(%rdx), %rdx
	movq	136(%rax,%r8), %r9
	vmovdqu	128(%rax,%rbx), %xmm3
	salq	$4, %rdx
	movq	128(%rax,%r8), %r8
	movq	128(%rax,%rdx), %rcx
	movq	136(%rax,%rdx), %rbx
	movq	%r10, 192(%rax)
	movq	%r11, 200(%rax)
	movq	%r8, 208(%rax)
	movq	%r9, 216(%rax)
	movq	%rcx, 240(%rax)
	movq	%rbx, 248(%rax)
	vmovdqu	%xmm4, 128(%rax)
	vmovdqu	%xmm2, 144(%rax)
	vmovdqu	%xmm0, 160(%rax)
	vmovdqu	%xmm1, 176(%rax)
	vmovdqu	%xmm3, 224(%rax)
	popq	%rbx
	popq	%rsi
	ret
	.seh_endproc
	.section	.text$_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy2883584ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE,"x"
	.linkonce discard
	.p2align 4
	.globl	_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy2883584ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE
	.def	_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy2883584ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy2883584ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE
_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy2883584ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE:
.LFB6455:
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$40, %rsp
	.seh_stackalloc	40
	vmovups	%xmm6, (%rsp)
	.seh_savexmm	%xmm6, 0
	vmovups	%xmm8, 16(%rsp)
	.seh_savexmm	%xmm8, 16
	.seh_endprologue
	movq	%rcx, %rax
	leaq	5767168(%rcx), %rbx
	.p2align 4
	.p2align 3
.L3220:
	movl	$4, %esi
	shlx	%rsi, (%rdx), %rcx
	vmovdqu	(%rax,%rcx), %xmm4
	shlx	%rsi, 8(%rdx), %rcx
	vmovdqu	(%rax,%rcx), %xmm2
	shlx	%rsi, 16(%rdx), %rcx
	vmovdqu	(%rax,%rcx), %xmm0
	shlx	%rsi, 24(%rdx), %rcx
	vmovdqu	(%rax,%rcx), %xmm6
	shlx	%rsi, 32(%rdx), %rcx
	movq	(%rax,%rcx), %r10
	subq	$-128, %rax
	movq	-120(%rax,%rcx), %r11
	shlx	%rsi, 40(%rdx), %rcx
	vmovdqu	-128(%rax,%rcx), %xmm8
	shlx	%rsi, 48(%rdx), %rcx
	movq	-128(%rax,%rcx), %r8
	movq	-120(%rax,%rcx), %r9
	shlx	%rsi, 56(%rdx), %rcx
	vmovdqu	-128(%rax,%rcx), %xmm1
	vmovdqu	%xmm4, -128(%rax)
	vmovdqu	%xmm2, -112(%rax)
	vmovdqu	%xmm1, -16(%rax)
	vmovdqu	%xmm0, -96(%rax)
	vmovdqu	%xmm6, -80(%rax)
	movq	%r10, -64(%rax)
	movq	%r11, -56(%rax)
	vmovdqu	%xmm8, -48(%rax)
	movq	%r8, -32(%rax)
	movq	%r9, -24(%rax)
	cmpq	%rax, %rbx
	jne	.L3220
	vmovups	(%rsp), %xmm6
	vmovups	16(%rsp), %xmm8
	addq	$40, %rsp
	popq	%rbx
	popq	%rsi
	ret
	.seh_endproc
	.section	.text$_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE15read_parametersERSiRNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE15read_parametersERSiRNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	.def	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE15read_parametersERSiRNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE15read_parametersERSiRNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE15read_parametersERSiRNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
.LFB5491:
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
	subq	$48, %rsp
	.seh_stackalloc	48
	.seh_endprologue
	movq	%r8, %r9
	leaq	40(%rsp), %r8
	movq	%rcx, %rbp
	movq	%rdx, %rsi
	call	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE11read_headerERSiPjPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	testb	%al, %al
	je	.L3225
	cmpl	$470826130, 40(%rsp)
	je	.L3267
.L3225:
	xorl	%eax, %eax
.L3222:
	addq	$48, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	ret
	.p2align 4,,10
	.p2align 3
.L3267:
	leaq	44(%rsp), %rdi
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movq	0(%rbp), %r12
	movq	%rsi, %rcx
	movl	$4, %r8d
	movq	%rdi, %rdx
	jne	.L3268
	call	_ZNSi4readEPcx
	movzbl	47(%rsp), %eax
	movzbl	46(%rsp), %edx
	sall	$8, %eax
	orl	%edx, %eax
	movzbl	45(%rsp), %edx
	sall	$8, %eax
	orl	%edx, %eax
	movzbl	44(%rsp), %edx
	sall	$8, %eax
	orl	%edx, %eax
.L3227:
	movq	(%rsi), %rdx
	movq	-24(%rdx), %rdx
	testb	$5, 32(%rsi,%rdx)
	jne	.L3225
	cmpl	$2133020088, %eax
	jne	.L3225
	movq	%r12, %rdx
	movq	%rsi, %rcx
	leaq	5767424(%r12), %rbx
	call	_ZN9Stockfish4Eval4NNUE12read_leb_128IsEEvRSiPT_y.constprop.1
	leaq	256(%r12), %rdx
	movq	%rsi, %rcx
	call	_ZN9Stockfish4Eval4NNUE12read_leb_128IsEEvRSiPT_y.constprop.0
	movq	%rbx, %rdx
	movq	%rsi, %rcx
	call	_ZN9Stockfish4Eval4NNUE12read_leb_128IiEEvRSiPT_y.constprop.0
	leaq	_ZN9Stockfish4Eval4NNUE18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEE16PackusEpi16OrderE(%rip), %rdx
	movq	%r12, %rcx
	call	_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy128ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE
	leaq	_ZN9Stockfish4Eval4NNUE18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEE16PackusEpi16OrderE(%rip), %rdx
	leaq	256(%r12), %rcx
	call	_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy2883584ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE
	leaq	256(%r12), %rax
	.p2align 4
	.p2align 3
.L3228:
	vmovdqu	(%rax), %ymm0
	addq	$256, %rax
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, -256(%rax)
	vmovdqu	-224(%rax), %ymm0
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, -224(%rax)
	vmovdqu	-192(%rax), %ymm0
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, -192(%rax)
	vmovdqu	-160(%rax), %ymm0
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, -160(%rax)
	vmovdqu	-128(%rax), %ymm0
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, -128(%rax)
	vmovdqu	-96(%rax), %ymm0
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, -96(%rax)
	vmovdqu	-64(%rax), %ymm0
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, -64(%rax)
	vmovdqu	-32(%rax), %ymm0
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, -32(%rax)
	cmpq	%rbx, %rax
	jne	.L3228
	vmovdqu	(%r12), %ymm0
	movq	(%rsi), %rax
	vpsllw	$1, %ymm0, %ymm0
	movq	-24(%rax), %rax
	vmovdqu	%ymm0, (%r12)
	vmovdqu	32(%r12), %ymm0
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, 32(%r12)
	vmovdqu	64(%r12), %ymm0
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, 64(%r12)
	vmovdqu	96(%r12), %ymm0
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, 96(%r12)
	vmovdqu	128(%r12), %ymm0
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, 128(%r12)
	vmovdqu	160(%r12), %ymm0
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, 160(%r12)
	vmovdqu	192(%r12), %ymm0
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, 192(%r12)
	vmovdqu	224(%r12), %ymm0
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, 224(%r12)
	testb	$5, 32(%rsi,%rax)
	jne	.L3262
	xorl	%r12d, %r12d
	vzeroupper
	.p2align 4
	.p2align 3
.L3255:
	movq	%rdi, %rdx
	movl	$4, %r8d
	movq	%rsi, %rcx
	movq	8(%rbp), %rbx
	call	_ZNSi4readEPcx
	movq	(%rsi), %rax
	movl	44(%rsp), %edx
	movq	-24(%rax), %rax
	testb	$5, 32(%rsi,%rax)
	jne	.L3225
	cmpl	$1664315690, %edx
	jne	.L3225
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	leaq	(%rbx,%r12), %r14
	leaq	(%rbx,%r12), %r13
	leaq	64(%rbx,%r12), %rbx
	jne	.L3269
	.p2align 4
	.p2align 3
.L3233:
	movl	$4, %r8d
	movq	%rdi, %rdx
	movq	%rsi, %rcx
	addq	$4, %r13
	call	_ZNSi4readEPcx
	movl	44(%rsp), %eax
	movl	%eax, -4(%r13)
	cmpq	%r13, %rbx
	jne	.L3233
.L3232:
	leaq	2112(%r14), %r13
	.p2align 4
	.p2align 3
.L3239:
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movl	$1, %r8d
	movq	%rdi, %rdx
	movq	%rsi, %rcx
	je	.L3236
	call	_ZNSi4readEPcx
	movzbl	44(%rsp), %eax
	addq	$1, %rbx
	movb	%al, -1(%rbx)
	cmpq	%r13, %rbx
	jne	.L3239
.L3238:
	movq	(%rsi), %rax
	movq	-24(%rax), %rax
	testb	$5, 32(%rsi,%rax)
	jne	.L3225
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	leaq	2176(%r14), %r13
	leaq	2304(%r14), %rbx
	jne	.L3270
	.p2align 4
	.p2align 3
.L3242:
	movl	$4, %r8d
	movq	%rdi, %rdx
	movq	%rsi, %rcx
	addq	$4, %r13
	call	_ZNSi4readEPcx
	movl	44(%rsp), %eax
	movl	%eax, -4(%r13)
	cmpq	%r13, %rbx
	jne	.L3242
.L3241:
	leaq	3328(%r14), %r13
	.p2align 4
	.p2align 3
.L3248:
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movl	$1, %r8d
	movq	%rdi, %rdx
	movq	%rsi, %rcx
	je	.L3245
	call	_ZNSi4readEPcx
	movzbl	44(%rsp), %eax
	addq	$1, %rbx
	movb	%al, -1(%rbx)
	cmpq	%rbx, %r13
	jne	.L3248
.L3247:
	movq	(%rsi), %rax
	movq	-24(%rax), %rax
	testb	$5, 32(%rsi,%rax)
	jne	.L3225
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	jne	.L3249
	movl	$4, %r8d
	movq	%rdi, %rdx
	movq	%rsi, %rcx
	call	_ZNSi4readEPcx
	movl	44(%rsp), %eax
	movl	%eax, 3392(%r14)
.L3250:
	leaq	3456(%r14), %rbx
	leaq	3488(%r14), %r13
	.p2align 4
	.p2align 3
.L3254:
	movl	$1, %r8d
	movq	%rdi, %rdx
	movq	%rsi, %rcx
	addq	$1, %rbx
	call	_ZNSi4readEPcx
	movzbl	44(%rsp), %eax
	movb	%al, -1(%rbx)
	cmpq	%rbx, %r13
	jne	.L3254
	movq	(%rsi), %rax
	movq	-24(%rax), %rax
	testb	$5, 32(%rsi,%rax)
	jne	.L3225
	addq	$3520, %r12
	cmpq	$28160, %r12
	jne	.L3255
	movq	%rsi, %rcx
	call	_ZNSi4peekEv
	cmpl	$-1, %eax
	sete	%al
	jmp	.L3222
.L3268:
	call	_ZNSi4readEPcx
	movl	44(%rsp), %eax
	jmp	.L3227
	.p2align 4,,10
	.p2align 3
.L3236:
	call	_ZNSi4readEPcx
	movzbl	44(%rsp), %eax
	addq	$1, %rbx
	movb	%al, -1(%rbx)
	cmpq	%rbx, %r13
	jne	.L3239
	jmp	.L3238
	.p2align 4,,10
	.p2align 3
.L3245:
	call	_ZNSi4readEPcx
	movzbl	44(%rsp), %eax
	addq	$1, %rbx
	movb	%al, -1(%rbx)
	cmpq	%r13, %rbx
	jne	.L3248
	jmp	.L3247
.L3269:
	movl	$64, %r8d
	movq	%r14, %rdx
	movq	%rsi, %rcx
	call	_ZNSi4readEPcx
	jmp	.L3232
.L3270:
	movl	$128, %r8d
	movq	%r13, %rdx
	movq	%rsi, %rcx
	call	_ZNSi4readEPcx
	jmp	.L3241
.L3249:
	leaq	3392(%r14), %rdx
	movl	$4, %r8d
	movq	%rsi, %rcx
	call	_ZNSi4readEPcx
	jmp	.L3250
.L3262:
	vzeroupper
	jmp	.L3225
	.seh_endproc
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE4loadB5cxx11ERSi,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE4loadB5cxx11ERSi
	.def	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE4loadB5cxx11ERSi;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE4loadB5cxx11ERSi
_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE4loadB5cxx11ERSi:
.LFB5488:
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
	subq	$80, %rsp
	.seh_stackalloc	80
	.seh_endprologue
	movq	%rdx, %rsi
	movq	%r8, %rdi
	leaq	64(%rsp), %rbp
	movq	%rcx, %rbx
	movq	%rdx, %rcx
.LEHB239:
	call	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE10initializeEv
.LEHE239:
	leaq	48(%rsp), %r8
	movq	%rdi, %rdx
	movq	%rsi, %rcx
	movq	%rbp, 48(%rsp)
	movq	$0, 56(%rsp)
	movb	$0, 64(%rsp)
.LEHB240:
	call	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE15read_parametersERSiRNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	testb	%al, %al
	je	.L3272
	movq	56(%rsp), %rdx
	leaq	16(%rbx), %rcx
	movq	48(%rsp), %rsi
	movq	%rcx, (%rbx)
	movq	%rdx, 40(%rsp)
	cmpq	$15, %rdx
	ja	.L3273
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L3274
.L3275:
	movq	%rsi, %rdx
	call	memcpy
	movq	40(%rsp), %rax
.L3277:
	movq	%rax, 8(%rbx)
	movb	$1, 32(%rbx)
	jmp	.L3278
	.p2align 4,,10
	.p2align 3
.L3272:
	movq	$0, 32(%rbx)
	vpxor	%xmm0, %xmm0, %xmm0
	vmovdqu	%ymm0, (%rbx)
	vzeroupper
.L3278:
	movq	48(%rsp), %rcx
	cmpq	%rbp, %rcx
	je	.L3271
	movq	64(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L3271:
	movq	%rbx, %rax
	addq	$80, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	ret
	.p2align 4,,10
	.p2align 3
.L3273:
	leaq	40(%rsp), %rdx
	xorl	%r8d, %r8d
	movq	%rbx, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE240:
	movq	%rax, (%rbx)
	movq	%rax, %rcx
	movq	40(%rsp), %rax
	movq	%rax, 16(%rbx)
	leaq	1(%rax), %r8
	testq	%rax, %rax
	je	.L3274
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L3277
	jmp	.L3275
	.p2align 4,,10
	.p2align 3
.L3274:
	movzbl	(%rsi), %eax
	movb	%al, (%rcx)
	movq	40(%rsp), %rax
	movb	$1, 32(%rbx)
	movq	%rax, 8(%rbx)
	jmp	.L3278
.L3282:
	movq	%rax, %rbx
	leaq	48(%rsp), %rcx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%rbx, %rcx
.LEHB241:
	call	_Unwind_Resume
	nop
.LEHE241:
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA5488:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5488-.LLSDACSB5488
.LLSDACSB5488:
	.uleb128 .LEHB239-.LFB5488
	.uleb128 .LEHE239-.LEHB239
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB240-.LFB5488
	.uleb128 .LEHE240-.LEHB240
	.uleb128 .L3282-.LFB5488
	.uleb128 0
	.uleb128 .LEHB241-.LFB5488
	.uleb128 .LEHE241-.LEHB241
	.uleb128 0
	.uleb128 0
.LLSDACSE5488:
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE4loadB5cxx11ERSi,"x"
	.linkonce discard
	.seh_endproc
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEv,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEv
	.def	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEv;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEv
_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEv:
.LFB5478:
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
	subq	$520, %rsp
	.seh_stackalloc	520
	vmovups	%xmm6, 496(%rsp)
	.seh_savexmm	%xmm6, 496
	.seh_endprologue
	movq	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	addq	$16, %rax
	vmovq	%rax, %xmm0
	movq	%rcx, %rbx
	movl	112(%rcx), %ecx
	testl	%ecx, %ecx
	jne	.L3288
	movq	.refptr.gEmbeddedNNUEBigSize(%rip), %rax
	movq	.refptr.gEmbeddedNNUEBigData(%rip), %rbp
	movl	(%rax), %esi
.L3289:
	vmovdqu	%ymm0, 144(%rsp)
	vpxor	%xmm0, %xmm0, %xmm0
	vmovq	%rbp, %xmm1
	leaq	200(%rsp), %rcx
	movq	$0, 192(%rsp)
	vpunpcklqdq	%xmm1, %xmm1, %xmm6
	vmovdqu	%xmm0, 176(%rsp)
	vzeroupper
	call	_ZNSt6localeC1Ev
	leaq	16+_ZTVZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEvE12MemoryBuffer(%rip), %rax
	movq	%rbp, 152(%rsp)
	movq	%rax, 144(%rsp)
	movl	%esi, %eax
	addq	%rbp, %rax
	movq	%rbp, 160(%rsp)
	leaq	224(%rsp), %rbp
	movq	%rbp, %rcx
	movq	%rax, 168(%rsp)
	movq	%rax, 192(%rsp)
	vmovdqu	%xmm6, 176(%rsp)
	call	_ZNSt8ios_baseC2Ev
	xorl	%edx, %edx
	vpxor	%xmm0, %xmm0, %xmm0
	movq	%rbp, %rcx
	movq	.refptr._ZTVSi(%rip), %rsi
	movw	%dx, 448(%rsp)
	leaq	144(%rsp), %rdx
	movq	$0, 440(%rsp)
	movq	$0, 216(%rsp)
	leaq	24(%rsi), %rax
	movq	%rax, 208(%rsp)
	leaq	64(%rsi), %rax
	movq	%rax, 224(%rsp)
	vmovdqu	%ymm0, 456(%rsp)
	vzeroupper
.LEHB242:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E
.LEHE242:
	movq	%rbx, %rcx
.LEHB243:
	call	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE10initializeEv
.LEHE243:
	leaq	80(%rsp), %r12
	leaq	64(%rsp), %r8
	movq	%rbx, %rcx
	movb	$0, 80(%rsp)
	leaq	208(%rsp), %rdx
	movq	%r12, 64(%rsp)
	movq	$0, 72(%rsp)
.LEHB244:
	call	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE15read_parametersERSiRNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.LEHE244:
	testb	%al, %al
	je	.L3293
	movq	72(%rsp), %rax
	leaq	112(%rsp), %rcx
	movq	64(%rsp), %r9
	movq	%rcx, 96(%rsp)
	movq	%rax, 56(%rsp)
	cmpq	$15, %rax
	ja	.L3294
	leaq	1(%rax), %r8
	testq	%rax, %rax
	je	.L3295
.L3296:
	movq	%r9, %rdx
	call	memcpy
	movq	56(%rsp), %rax
.L3298:
	movq	64(%rsp), %rcx
	movq	%rax, 104(%rsp)
	movb	$1, 128(%rsp)
	cmpq	%r12, %rcx
	jne	.L3300
.L3302:
	leaq	16(%rbx), %rdx
	leaq	48(%rbx), %rcx
.LEHB245:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
	cmpb	$0, 128(%rsp)
	je	.L3306
	leaq	96(%rsp), %rdx
	leaq	80(%rbx), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
.LEHE245:
	cmpb	$0, 128(%rsp)
	je	.L3303
	movq	96(%rsp), %rcx
	leaq	112(%rsp), %rax
	cmpq	%rax, %rcx
	je	.L3303
	movq	112(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
	jmp	.L3303
	.p2align 4,,10
	.p2align 3
.L3288:
	movq	.refptr.gEmbeddedNNUESmallSize(%rip), %rax
	movq	.refptr.gEmbeddedNNUESmallData(%rip), %rbp
	movl	(%rax), %esi
	jmp	.L3289
	.p2align 4,,10
	.p2align 3
.L3293:
	movq	64(%rsp), %rcx
	vpxor	%xmm0, %xmm0, %xmm0
	movq	$0, 128(%rsp)
	vmovdqu	%ymm0, 96(%rsp)
	cmpq	%r12, %rcx
	je	.L3320
	vzeroupper
.L3300:
	movq	80(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
	cmpb	$0, 128(%rsp)
	jne	.L3302
.L3303:
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	movq	%rbp, %rcx
	addq	$24, %rsi
	movq	$0, 216(%rsp)
	movq	%rsi, 208(%rsp)
	addq	$16, %rax
	movq	%rax, 224(%rsp)
	call	_ZNSt8ios_baseD2Ev
	movq	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	leaq	200(%rsp), %rcx
	addq	$16, %rax
	movq	%rax, 144(%rsp)
	call	_ZNSt6localeD1Ev
	nop
	vmovups	496(%rsp), %xmm6
	addq	$520, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.p2align 4,,10
	.p2align 3
.L3294:
	leaq	56(%rsp), %rdx
	xorl	%r8d, %r8d
	leaq	96(%rsp), %rcx
	movq	%r9, 40(%rsp)
.LEHB246:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE246:
	movq	%rax, 96(%rsp)
	movq	%rax, %rcx
	movq	56(%rsp), %rax
	movq	40(%rsp), %r9
	testq	%rax, %rax
	movq	%rax, 112(%rsp)
	leaq	1(%rax), %r8
	je	.L3295
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L3298
	jmp	.L3296
	.p2align 4,,10
	.p2align 3
.L3320:
	vzeroupper
	jmp	.L3303
	.p2align 4,,10
	.p2align 3
.L3295:
	movzbl	(%r9), %eax
	movb	%al, (%rcx)
	movq	56(%rsp), %rax
	jmp	.L3298
.L3315:
	leaq	64(%rsp), %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L3305:
	xorl	%eax, %eax
	addq	$24, %rsi
	movq	%rbp, %rcx
	movq	%rax, 216(%rsp)
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	movq	%rsi, 208(%rsp)
	addq	$16, %rax
	movq	%rax, 224(%rsp)
	call	_ZNSt8ios_baseD2Ev
.L3292:
	movq	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	leaq	200(%rsp), %rcx
	addq	$16, %rax
	movq	%rax, 144(%rsp)
	call	_ZNSt6localeD1Ev
	movq	%rbx, %rcx
.LEHB247:
	call	_Unwind_Resume
.LEHE247:
.L3313:
	movq	%rax, %rbx
	cmpb	$0, 128(%rsp)
	je	.L3321
	movb	$0, 128(%rsp)
	leaq	96(%rsp), %rcx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L3305
.L3306:
.LEHB248:
	call	_ZSt27__throw_bad_optional_accessv
.LEHE248:
.L3321:
	vzeroupper
	jmp	.L3305
.L3312:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L3305
.L3314:
	movq	%rax, %rbx
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	movq	%rbp, %rcx
	addq	$16, %rax
	movq	%rax, 224(%rsp)
	vzeroupper
	call	_ZNSt8ios_baseD2Ev
	jmp	.L3292
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA5478:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5478-.LLSDACSB5478
.LLSDACSB5478:
	.uleb128 .LEHB242-.LFB5478
	.uleb128 .LEHE242-.LEHB242
	.uleb128 .L3314-.LFB5478
	.uleb128 0
	.uleb128 .LEHB243-.LFB5478
	.uleb128 .LEHE243-.LEHB243
	.uleb128 .L3312-.LFB5478
	.uleb128 0
	.uleb128 .LEHB244-.LFB5478
	.uleb128 .LEHE244-.LEHB244
	.uleb128 .L3315-.LFB5478
	.uleb128 0
	.uleb128 .LEHB245-.LFB5478
	.uleb128 .LEHE245-.LEHB245
	.uleb128 .L3313-.LFB5478
	.uleb128 0
	.uleb128 .LEHB246-.LFB5478
	.uleb128 .LEHE246-.LEHB246
	.uleb128 .L3315-.LFB5478
	.uleb128 0
	.uleb128 .LEHB247-.LFB5478
	.uleb128 .LEHE247-.LEHB247
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB248-.LFB5478
	.uleb128 .LEHE248-.LEHB248
	.uleb128 .L3313-.LFB5478
	.uleb128 0
.LLSDACSE5478:
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEv,"x"
	.linkonce discard
	.seh_endproc
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_user_netERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESG_,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_user_netERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESG_
	.def	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_user_netERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESG_;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_user_netERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESG_
_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_user_netERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESG_:
.LFB5477:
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
	subq	$664, %rsp
	.seh_stackalloc	664
	.seh_endprologue
	movq	8(%r8), %rbx
	movq	8(%rdx), %r13
	movq	(%rdx), %r14
	movq	(%r8), %rdi
	leaq	(%rbx,%r13), %rdx
	leaq	112(%rsp), %rbp
	movq	%r8, %rsi
	movq	%rcx, 736(%rsp)
	leaq	128(%rsp), %r12
	movq	%rbp, %rcx
	movq	%r12, 112(%rsp)
	movq	$0, 120(%rsp)
	movb	$0, 128(%rsp)
.LEHB249:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
	movabsq	$9223372036854775806, %rax
	subq	120(%rsp), %rax
	cmpq	%r13, %rax
	jb	.L3372
	movq	%r13, %r8
	movq	%r14, %rdx
	movq	%rbp, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
	movabsq	$9223372036854775806, %rax
	subq	120(%rsp), %rax
	cmpq	%rbx, %rax
	jb	.L3373
	movq	%rbx, %r8
	movq	%rdi, %rdx
	movq	%rbp, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE249:
	leaq	384(%rsp), %r14
	leaq	160(%rsp), %r13
	movq	%r14, %rcx
	call	_ZNSt8ios_baseC2Ev
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	vpxor	%xmm0, %xmm0, %xmm0
	movw	%cx, 608(%rsp)
	vmovdqu	%ymm0, 616(%rsp)
	addq	$16, %rax
	movq	%rax, 384(%rsp)
	movq	.refptr._ZTTSt14basic_ifstreamIcSt11char_traitsIcEE(%rip), %rax
	movq	$0, 600(%rsp)
	movq	8(%rax), %rbx
	movq	16(%rax), %r15
	movq	-24(%rbx), %rax
	movq	%rbx, 160(%rsp)
	movq	%r15, 160(%rsp,%rax)
	movq	$0, 168(%rsp)
	movq	-24(%rbx), %rcx
	addq	%r13, %rcx
	vzeroupper
.LEHB250:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E
.LEHE250:
	movq	.refptr._ZTVSt14basic_ifstreamIcSt11char_traitsIcEE(%rip), %rax
	leaq	176(%rsp), %rdi
	movq	%rdi, %rcx
	addq	$24, %rax
	movq	%rax, 160(%rsp)
	movq	.refptr._ZTVSt14basic_ifstreamIcSt11char_traitsIcEE(%rip), %rax
	addq	$64, %rax
	movq	%rax, 384(%rsp)
.LEHB251:
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEEC1Ev
.LEHE251:
	movq	%rdi, %rdx
	movq	%r14, %rcx
.LEHB252:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E
	movq	112(%rsp), %rdx
	movl	$12, %r8d
	movq	%rdi, %rcx
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmode
	movq	160(%rsp), %rdx
	movq	-24(%rdx), %rcx
	addq	%r13, %rcx
	testq	%rax, %rax
	je	.L3374
	xorl	%edx, %edx
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.LEHE252:
.L3329:
	movq	112(%rsp), %rcx
	cmpq	%r12, %rcx
	je	.L3330
	movq	128(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L3330:
	movq	736(%rsp), %rcx
.LEHB253:
	call	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE10initializeEv
.LEHE253:
	movq	736(%rsp), %rcx
	leaq	96(%rsp), %r9
	leaq	80(%rsp), %r8
	movq	%r13, %rdx
	movq	%r8, 48(%rsp)
	movq	%r9, 80(%rsp)
	movq	%r9, 40(%rsp)
	movq	$0, 88(%rsp)
	movb	$0, 96(%rsp)
.LEHB254:
	call	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE15read_parametersERSiRNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.LEHE254:
	testb	%al, %al
	movq	40(%rsp), %r9
	je	.L3335
	movq	88(%rsp), %rax
	movq	80(%rsp), %r10
	movq	%r12, 112(%rsp)
	movq	%rax, 72(%rsp)
	cmpq	$15, %rax
	ja	.L3336
	leaq	1(%rax), %r8
	movq	%r12, %rcx
	testq	%rax, %rax
	je	.L3337
.L3338:
	movq	%r10, %rdx
	movq	%r9, 40(%rsp)
	call	memcpy
	movq	72(%rsp), %rax
	movq	40(%rsp), %r9
.L3340:
	movq	80(%rsp), %rcx
	movq	%rax, 120(%rsp)
	movb	$1, 144(%rsp)
	cmpq	%r9, %rcx
	jne	.L3342
.L3344:
	movq	736(%rsp), %rax
	movq	%rsi, %rdx
	leaq	48(%rax), %rcx
.LEHB255:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
	cmpb	$0, 144(%rsp)
	je	.L3348
	movq	736(%rsp), %rax
	movq	%rbp, %rdx
	leaq	80(%rax), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
.LEHE255:
	cmpb	$0, 144(%rsp)
	je	.L3345
	movq	112(%rsp), %rcx
	cmpq	%r12, %rcx
	je	.L3345
	movq	128(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
	jmp	.L3345
	.p2align 4,,10
	.p2align 3
.L3335:
	movq	80(%rsp), %rcx
	vpxor	%xmm0, %xmm0, %xmm0
	movq	$0, 144(%rsp)
	vmovdqu	%ymm0, 112(%rsp)
	cmpq	%r9, %rcx
	je	.L3369
	vzeroupper
.L3342:
	movq	96(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
	cmpb	$0, 144(%rsp)
	jne	.L3344
.L3345:
	movq	.refptr._ZTVSt14basic_ifstreamIcSt11char_traitsIcEE(%rip), %rax
	movq	%rdi, %rcx
	addq	$24, %rax
	movq	%rax, 160(%rsp)
	movq	.refptr._ZTVSt14basic_ifstreamIcSt11char_traitsIcEE(%rip), %rax
	addq	$64, %rax
	movq	%rax, 384(%rsp)
	movq	.refptr._ZTVSt13basic_filebufIcSt11char_traitsIcEE(%rip), %rax
	addq	$16, %rax
	movq	%rax, 176(%rsp)
.LEHB256:
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEE5closeEv
.LEHE256:
.L3351:
	leaq	248(%rsp), %rcx
	call	_ZNSt12__basic_fileIcED1Ev
	movq	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	leaq	232(%rsp), %rcx
	addq	$16, %rax
	movq	%rax, 176(%rsp)
	call	_ZNSt6localeD1Ev
	movq	-24(%rbx), %rax
	movq	%rbx, 160(%rsp)
	movq	%r14, %rcx
	movq	%r15, 160(%rsp,%rax)
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	movq	$0, 168(%rsp)
	addq	$16, %rax
	movq	%rax, 384(%rsp)
	call	_ZNSt8ios_baseD2Ev
	nop
	addq	$664, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.p2align 4,,10
	.p2align 3
.L3374:
	movl	32(%rcx), %edx
	orl	$4, %edx
.LEHB257:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.LEHE257:
	jmp	.L3329
	.p2align 4,,10
	.p2align 3
.L3336:
	leaq	72(%rsp), %rdx
	xorl	%r8d, %r8d
	movq	%rbp, %rcx
	movq	%r9, 56(%rsp)
	movq	%r10, 40(%rsp)
.LEHB258:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE258:
	movq	%rax, 112(%rsp)
	movq	%rax, %rcx
	movq	72(%rsp), %rax
	movq	40(%rsp), %r10
	movq	56(%rsp), %r9
	testq	%rax, %rax
	movq	%rax, 128(%rsp)
	leaq	1(%rax), %r8
	je	.L3337
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L3340
	jmp	.L3338
	.p2align 4,,10
	.p2align 3
.L3369:
	vzeroupper
	jmp	.L3345
	.p2align 4,,10
	.p2align 3
.L3337:
	movzbl	(%r10), %eax
	movb	%al, (%rcx)
	movq	72(%rsp), %rax
	jmp	.L3340
.L3362:
	movq	48(%rsp), %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L3347:
	movq	%r13, %rcx
	call	_ZNSt14basic_ifstreamIcSt11char_traitsIcEED1Ev
	movq	%rbx, %rcx
.LEHB259:
	call	_Unwind_Resume
.L3356:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L3347
.L3360:
	movq	%rax, %rsi
	movq	%rdi, %rcx
	vzeroupper
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEED1Ev
	movq	%rsi, %rax
	jmp	.L3333
.L3359:
	vzeroupper
.L3333:
	movq	-24(%rbx), %rdx
	movq	%rbx, 160(%rsp)
	movq	%rax, %rbx
	movq	%r15, 160(%rsp,%rdx)
	xorl	%edx, %edx
	movq	%rdx, 168(%rsp)
	jmp	.L3334
.L3361:
	movq	%rax, %rbx
	movq	%rbp, %rcx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%rbx, %rcx
	call	_Unwind_Resume
.LEHE259:
.L3373:
	leaq	.LC10(%rip), %rcx
.LEHB260:
	call	_ZSt20__throw_length_errorPKc
.LEHE260:
.L3358:
	movq	%rax, %rbx
	vzeroupper
.L3334:
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	movq	%r14, %rcx
	addq	$16, %rax
	movq	%rax, 384(%rsp)
	call	_ZNSt8ios_baseD2Ev
	movq	%rbp, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%rbx, %rcx
.LEHB261:
	call	_Unwind_Resume
.LEHE261:
.L3372:
	leaq	.LC10(%rip), %rcx
.LEHB262:
	call	_ZSt20__throw_length_errorPKc
.LEHE262:
.L3357:
	movq	%rax, %rbx
	cmpb	$0, 144(%rsp)
	je	.L3370
	movb	$0, 144(%rsp)
	movq	%rbp, %rcx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L3347
.L3363:
	movq	%rax, %rcx
	vzeroupper
	call	__cxa_begin_catch
	call	__cxa_end_catch
	jmp	.L3351
.L3348:
.LEHB263:
	call	_ZSt27__throw_bad_optional_accessv
.LEHE263:
.L3370:
	vzeroupper
	jmp	.L3347
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
	.align 4
.LLSDA5477:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATT5477-.LLSDATTD5477
.LLSDATTD5477:
	.byte	0x1
	.uleb128 .LLSDACSE5477-.LLSDACSB5477
.LLSDACSB5477:
	.uleb128 .LEHB249-.LFB5477
	.uleb128 .LEHE249-.LEHB249
	.uleb128 .L3361-.LFB5477
	.uleb128 0
	.uleb128 .LEHB250-.LFB5477
	.uleb128 .LEHE250-.LEHB250
	.uleb128 .L3358-.LFB5477
	.uleb128 0
	.uleb128 .LEHB251-.LFB5477
	.uleb128 .LEHE251-.LEHB251
	.uleb128 .L3359-.LFB5477
	.uleb128 0
	.uleb128 .LEHB252-.LFB5477
	.uleb128 .LEHE252-.LEHB252
	.uleb128 .L3360-.LFB5477
	.uleb128 0
	.uleb128 .LEHB253-.LFB5477
	.uleb128 .LEHE253-.LEHB253
	.uleb128 .L3356-.LFB5477
	.uleb128 0
	.uleb128 .LEHB254-.LFB5477
	.uleb128 .LEHE254-.LEHB254
	.uleb128 .L3362-.LFB5477
	.uleb128 0
	.uleb128 .LEHB255-.LFB5477
	.uleb128 .LEHE255-.LEHB255
	.uleb128 .L3357-.LFB5477
	.uleb128 0
	.uleb128 .LEHB256-.LFB5477
	.uleb128 .LEHE256-.LEHB256
	.uleb128 .L3363-.LFB5477
	.uleb128 0x1
	.uleb128 .LEHB257-.LFB5477
	.uleb128 .LEHE257-.LEHB257
	.uleb128 .L3360-.LFB5477
	.uleb128 0
	.uleb128 .LEHB258-.LFB5477
	.uleb128 .LEHE258-.LEHB258
	.uleb128 .L3362-.LFB5477
	.uleb128 0
	.uleb128 .LEHB259-.LFB5477
	.uleb128 .LEHE259-.LEHB259
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB260-.LFB5477
	.uleb128 .LEHE260-.LEHB260
	.uleb128 .L3361-.LFB5477
	.uleb128 0
	.uleb128 .LEHB261-.LFB5477
	.uleb128 .LEHE261-.LEHB261
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB262-.LFB5477
	.uleb128 .LEHE262-.LEHB262
	.uleb128 .L3361-.LFB5477
	.uleb128 0
	.uleb128 .LEHB263-.LFB5477
	.uleb128 .LEHE263-.LEHB263
	.uleb128 .L3357-.LFB5477
	.uleb128 0
.LLSDACSE5477:
	.byte	0x1
	.byte	0
	.align 4
	.long	0

.LLSDATT5477:
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_user_netERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESG_,"x"
	.linkonce discard
	.seh_endproc
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE4loadERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESE_,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE4loadERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESE_
	.def	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE4loadERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESE_;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE4loadERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESE_
_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE4loadERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESE_:
.LFB5469:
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
	subq	$184, %rsp
	.seh_stackalloc	184
	.seh_endprologue
	movq	(%rdx), %rbx
	leaq	96(%rsp), %rax
	movq	%rcx, %r12
	movb	$0, 106(%rsp)
	movq	%r8, %rbp
	movq	%rax, 80(%rsp)
	movabsq	$7020674649187838268, %rax
	leaq	160(%rsp), %rcx
	movq	%rax, 96(%rsp)
	movl	$15980, %eax
	movw	%ax, 104(%rsp)
	leaq	128(%rsp), %rax
	movq	%rax, 112(%rsp)
	movq	8(%rdx), %rax
	movq	$10, 88(%rsp)
	movq	$0, 120(%rsp)
	movb	$0, 128(%rsp)
	movq	%rcx, 144(%rsp)
	movq	%rax, 40(%rsp)
	cmpq	$15, %rax
	ja	.L3376
	leaq	1(%rax), %r8
	testq	%rax, %rax
	je	.L3377
.L3378:
	movq	%rbx, %rdx
	call	memcpy
	movq	40(%rsp), %rax
.L3383:
	movl	$96, %ecx
	movq	%rax, 152(%rsp)
.LEHB264:
	call	_Znwy
.LEHE264:
	movq	88(%rsp), %rdx
	leaq	16(%rax), %rcx
	movq	80(%rsp), %rbx
	movq	%rax, %rdi
	movq	%rcx, (%rax)
	movq	%rdx, 48(%rsp)
	cmpq	$15, %rdx
	ja	.L3384
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L3385
.L3386:
	movq	%rbx, %rdx
	call	memcpy
	movq	48(%rsp), %rax
.L3387:
	movq	120(%rsp), %rdx
	leaq	48(%rdi), %rcx
	movq	%rax, 8(%rdi)
	movq	%rcx, 32(%rdi)
	movq	112(%rsp), %rbx
	movq	%rdx, 48(%rsp)
	cmpq	$15, %rdx
	ja	.L3388
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L3389
.L3390:
	movq	%rbx, %rdx
	call	memcpy
	movq	48(%rsp), %rax
.L3391:
	movq	152(%rsp), %rdx
	leaq	80(%rdi), %rcx
	movq	%rax, 40(%rdi)
	movq	%rcx, 64(%rdi)
	movq	144(%rsp), %rbx
	movq	%rdx, 48(%rsp)
	cmpq	$15, %rdx
	ja	.L3392
	leaq	1(%rdx), %r8
	testq	%rdx, %rdx
	je	.L3393
.L3394:
	movq	%rbx, %rdx
	call	memcpy
	movq	48(%rsp), %rax
.L3396:
	leaq	96(%rdi), %rsi
	movq	%rax, 72(%rdi)
	leaq	80(%rsp), %r13
	movq	%rsi, 56(%rsp)
	leaq	176(%rsp), %rbx
.L3397:
	subq	$32, %rbx
	movq	(%rbx), %rcx
	leaq	16(%rbx), %rax
	cmpq	%rax, %rcx
	je	.L3403
	movq	16(%rbx), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L3403:
	cmpq	%r13, %rbx
	jne	.L3397
	cmpq	$0, 8(%rbp)
	je	.L3404
.L3406:
	movabsq	$7020674649187838268, %r13
	movq	%rdi, %rbx
	jmp	.L3405
	.p2align 4,,10
	.p2align 3
.L3467:
	movq	8(%rbx), %rax
	cmpq	$10, %rax
	je	.L3470
.L3409:
	movq	%rbp, %r8
	movq	%rbx, %rdx
	movq	%r12, %rcx
.LEHB265:
	call	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_user_netERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESG_
.LEHE265:
	cmpq	$10, 8(%rbx)
	je	.L3471
.L3408:
	addq	$32, %rbx
	cmpq	%rsi, %rbx
	je	.L3472
.L3405:
	movq	56(%r12), %r8
	cmpq	8(%rbp), %r8
	jne	.L3467
	testq	%r8, %r8
	je	.L3408
	movq	0(%rbp), %rdx
	movq	48(%r12), %rcx
	call	memcmp
	testl	%eax, %eax
	jne	.L3467
	addq	$32, %rbx
	cmpq	%rsi, %rbx
	jne	.L3405
	.p2align 4
	.p2align 3
.L3472:
	movq	%rdi, %rbx
	.p2align 4
	.p2align 3
.L3417:
	movq	(%rbx), %rcx
	leaq	16(%rbx), %rax
	cmpq	%rax, %rcx
	je	.L3416
	movq	16(%rbx), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L3416:
	addq	$32, %rbx
	cmpq	%rbx, %rsi
	jne	.L3417
	movl	$96, %edx
	movq	%rdi, %rcx
	addq	$184, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
.LEHB266:
	jmp	_ZdlPvy
.LEHE266:
	.p2align 4,,10
	.p2align 3
.L3377:
	movzbl	(%rbx), %eax
	movb	%al, (%rcx)
	movq	40(%rsp), %rax
	jmp	.L3383
	.p2align 4,,10
	.p2align 3
.L3470:
	movq	(%rbx), %rax
	cmpq	%r13, (%rax)
	jne	.L3409
	cmpw	$15980, 8(%rax)
	jne	.L3409
.L3412:
	movq	8(%rbp), %r8
	cmpq	24(%r12), %r8
	jne	.L3408
	testq	%r8, %r8
	je	.L3415
	movq	16(%r12), %rdx
	movq	0(%rbp), %rcx
	call	memcmp
	testl	%eax, %eax
	jne	.L3408
.L3415:
	movq	%r12, %rcx
.LEHB267:
	call	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEv
.LEHE267:
	jmp	.L3408
	.p2align 4,,10
	.p2align 3
.L3471:
	movabsq	$7020674649187838268, %rdx
	movq	(%rbx), %rax
	cmpq	%rdx, (%rax)
	jne	.L3408
	cmpw	$15980, 8(%rax)
	jne	.L3408
	jmp	.L3412
	.p2align 4,,10
	.p2align 3
.L3385:
	movzbl	(%rbx), %eax
	movb	%al, (%rcx)
	movq	48(%rsp), %rax
	jmp	.L3387
	.p2align 4,,10
	.p2align 3
.L3393:
	movzbl	(%rbx), %eax
	movb	%al, (%rcx)
	movq	48(%rsp), %rax
	jmp	.L3396
	.p2align 4,,10
	.p2align 3
.L3389:
	movzbl	(%rbx), %eax
	movb	%al, (%rcx)
	movq	48(%rsp), %rax
	jmp	.L3391
	.p2align 4,,10
	.p2align 3
.L3388:
	leaq	32(%rdi), %rsi
	leaq	48(%rsp), %rdx
	xorl	%r8d, %r8d
	movq	%rsi, %rcx
.LEHB268:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE268:
	movq	%rax, 32(%rdi)
	movq	%rax, %rcx
	movq	48(%rsp), %rax
	movq	%rax, 48(%rdi)
	leaq	1(%rax), %r8
	testq	%rax, %rax
	je	.L3389
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L3391
	jmp	.L3390
	.p2align 4,,10
	.p2align 3
.L3404:
	leaq	16(%r12), %rdx
	movq	%rbp, %rcx
.LEHB269:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
.LEHE269:
	jmp	.L3406
	.p2align 4,,10
	.p2align 3
.L3376:
	leaq	40(%rsp), %rdx
	leaq	144(%rsp), %rcx
	xorl	%r8d, %r8d
.LEHB270:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE270:
	movq	%rax, 144(%rsp)
	movq	%rax, %rcx
	movq	40(%rsp), %rax
	movq	%rax, 160(%rsp)
	leaq	1(%rax), %r8
	testq	%rax, %rax
	je	.L3377
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L3383
	jmp	.L3378
	.p2align 4,,10
	.p2align 3
.L3384:
	leaq	48(%rsp), %rdx
	xorl	%r8d, %r8d
	movq	%rax, %rcx
.LEHB271:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE271:
	movq	%rax, (%rdi)
	movq	%rax, %rcx
	movq	48(%rsp), %rax
	movq	%rax, 16(%rdi)
	leaq	1(%rax), %r8
	testq	%rax, %rax
	je	.L3385
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L3387
	jmp	.L3386
	.p2align 4,,10
	.p2align 3
.L3392:
	leaq	64(%rdi), %rsi
	leaq	48(%rsp), %rdx
	xorl	%r8d, %r8d
	movq	%rsi, %rcx
.LEHB272:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE272:
	movq	%rax, 64(%rdi)
	movq	%rax, %rcx
	movq	48(%rsp), %rax
	movq	%rax, 80(%rdi)
	leaq	1(%rax), %r8
	testq	%rax, %rax
	je	.L3393
	movq	$-1, %rax
	testq	%r8, %r8
	je	.L3396
	jmp	.L3394
.L3430:
	movq	%rax, %rbx
	leaq	176(%rsp), %rsi
	vzeroupper
.L3402:
	leaq	80(%rsp), %r13
.L3419:
	subq	$32, %rsi
	movq	%rsi, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	cmpq	%r13, %rsi
	jne	.L3419
	movl	$2, %eax
	jmp	.L3381
.L3431:
	movq	%rdi, 48(%rsp)
	leaq	48(%rsp), %rcx
	movq	%rax, %rbx
	movq	%rsi, 64(%rsp)
	vzeroupper
	call	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED1Ev
.L3468:
	movq	%rbx, %rcx
.LEHB273:
	call	_Unwind_Resume
.LEHE273:
.L3429:
	movq	%rax, %rbx
	xorl	%eax, %eax
	leaq	80(%rsp), %r13
	vzeroupper
.L3381:
	movl	$2, %esi
	subq	%rax, %rsi
	salq	$5, %rsi
	addq	%r13, %rsi
.L3421:
	cmpq	%r13, %rsi
	je	.L3468
	subq	$32, %rsi
	movq	%rsi, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L3421
.L3433:
	movq	%rax, %rbx
	movq	%rdi, %rsi
.L3399:
	movq	%rdi, %rbp
	vzeroupper
.L3400:
	cmpq	%rsi, %rbp
	je	.L3473
	movq	%rbp, %rcx
	addq	$32, %rbp
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L3400
.L3473:
	movl	$96, %edx
	movq	%rdi, %rcx
	leaq	176(%rsp), %rsi
	call	_ZdlPvy
	jmp	.L3402
.L3432:
	movq	%rax, %rbx
	jmp	.L3399
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA5469:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE5469-.LLSDACSB5469
.LLSDACSB5469:
	.uleb128 .LEHB264-.LFB5469
	.uleb128 .LEHE264-.LEHB264
	.uleb128 .L3430-.LFB5469
	.uleb128 0
	.uleb128 .LEHB265-.LFB5469
	.uleb128 .LEHE265-.LEHB265
	.uleb128 .L3431-.LFB5469
	.uleb128 0
	.uleb128 .LEHB266-.LFB5469
	.uleb128 .LEHE266-.LEHB266
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB267-.LFB5469
	.uleb128 .LEHE267-.LEHB267
	.uleb128 .L3431-.LFB5469
	.uleb128 0
	.uleb128 .LEHB268-.LFB5469
	.uleb128 .LEHE268-.LEHB268
	.uleb128 .L3432-.LFB5469
	.uleb128 0
	.uleb128 .LEHB269-.LFB5469
	.uleb128 .LEHE269-.LEHB269
	.uleb128 .L3431-.LFB5469
	.uleb128 0
	.uleb128 .LEHB270-.LFB5469
	.uleb128 .LEHE270-.LEHB270
	.uleb128 .L3429-.LFB5469
	.uleb128 0
	.uleb128 .LEHB271-.LFB5469
	.uleb128 .LEHE271-.LEHB271
	.uleb128 .L3433-.LFB5469
	.uleb128 0
	.uleb128 .LEHB272-.LFB5469
	.uleb128 .LEHE272-.LEHB272
	.uleb128 .L3432-.LFB5469
	.uleb128 0
	.uleb128 .LEHB273-.LFB5469
	.uleb128 .LEHE273-.LEHB273
	.uleb128 0
	.uleb128 0
.LLSDACSE5469:
	.section	.text$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE4loadERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESE_,"x"
	.linkonce discard
	.seh_endproc
	.section	.text$_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE16write_parametersERSoRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE16write_parametersERSoRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	.def	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE16write_parametersERSoRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE16write_parametersERSoRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE16write_parametersERSoRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
.LFB5492:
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
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movl	$2062757664, 56(%rsp)
	movq	%rcx, %r12
	movq	%rdx, %rsi
	movq	%r8, %rbx
	jne	.L3525
	leaq	60(%rsp), %rdx
	movl	$4, %r8d
	movq	%rsi, %rcx
	movl	$2062757664, 60(%rsp)
	call	_ZNSo5writeEPKcx
.L3476:
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movl	$470826130, 56(%rsp)
	jne	.L3526
	leaq	60(%rsp), %rdx
	movl	$4, %r8d
	movq	%rsi, %rcx
	movl	$470826130, 60(%rsp)
	call	_ZNSo5writeEPKcx
.L3478:
	movq	8(%rbx), %rax
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movl	8(%rbx), %edx
	movl	%eax, 56(%rsp)
	jne	.L3527
	movl	%edx, 60(%rsp)
	movl	$4, %r8d
	leaq	60(%rsp), %rdx
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
.L3480:
	movq	(%rbx), %rdx
	movq	8(%rbx), %r8
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
	movq	(%rsi), %rax
	movq	-24(%rax), %rax
	testb	$5, 32(%rsi,%rax)
	je	.L3481
.L3487:
	xorl	%eax, %eax
.L3474:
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
.L3481:
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movq	(%r12), %rdi
	movl	$2133020088, 56(%rsp)
	jne	.L3528
	leaq	60(%rsp), %rdx
	movl	$4, %r8d
	movq	%rsi, %rcx
	movl	$2133020088, 60(%rsp)
	call	_ZNSo5writeEPKcx
.L3484:
	leaq	256(%rdi), %rbp
	leaq	_ZN9Stockfish4Eval4NNUE18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEE23InversePackusEpi16OrderE(%rip), %rdx
	movq	%rdi, %rcx
	call	_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy128ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE
	leaq	_ZN9Stockfish4Eval4NNUE18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEE23InversePackusEpi16OrderE(%rip), %rdx
	movq	%rbp, %rcx
	movq	%rbp, %r13
	call	_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy2883584ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE
	leaq	5767424(%rdi), %rbx
	movq	%rbp, %rdx
	.p2align 4
	.p2align 3
.L3485:
	vmovdqu	(%rdx), %ymm1
	addq	$256, %rdx
	vpsrlw	$15, %ymm1, %ymm0
	vpaddw	%ymm1, %ymm0, %ymm0
	vmovdqu	-224(%rdx), %ymm1
	vpsraw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, -256(%rdx)
	vpsrlw	$15, %ymm1, %ymm0
	vpaddw	%ymm1, %ymm0, %ymm0
	vmovdqu	-192(%rdx), %ymm1
	vpsraw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, -224(%rdx)
	vpsrlw	$15, %ymm1, %ymm0
	vpaddw	%ymm1, %ymm0, %ymm0
	vmovdqu	-160(%rdx), %ymm1
	vpsraw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, -192(%rdx)
	vpsrlw	$15, %ymm1, %ymm0
	vpaddw	%ymm1, %ymm0, %ymm0
	vmovdqu	-128(%rdx), %ymm1
	vpsraw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, -160(%rdx)
	vpsrlw	$15, %ymm1, %ymm0
	vpaddw	%ymm1, %ymm0, %ymm0
	vmovdqu	-96(%rdx), %ymm1
	vpsraw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, -128(%rdx)
	vpsrlw	$15, %ymm1, %ymm0
	vpaddw	%ymm1, %ymm0, %ymm0
	vmovdqu	-64(%rdx), %ymm1
	vpsraw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, -96(%rdx)
	vpsrlw	$15, %ymm1, %ymm0
	vpaddw	%ymm1, %ymm0, %ymm0
	vmovdqu	-32(%rdx), %ymm1
	vpsraw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, -64(%rdx)
	vpsrlw	$15, %ymm1, %ymm0
	vpaddw	%ymm1, %ymm0, %ymm0
	vpsraw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, -32(%rdx)
	cmpq	%rbx, %rdx
	jne	.L3485
	vmovdqu	(%rdi), %ymm1
	movq	%rdi, %rdx
	movq	%rsi, %rcx
	vpsrlw	$15, %ymm1, %ymm0
	vpaddw	%ymm1, %ymm0, %ymm0
	vmovdqu	32(%rdi), %ymm1
	vpsraw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, (%rdi)
	vpsrlw	$15, %ymm1, %ymm0
	vpaddw	%ymm1, %ymm0, %ymm0
	vmovdqu	64(%rdi), %ymm1
	vpsraw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, 32(%rdi)
	vpsrlw	$15, %ymm1, %ymm0
	vpaddw	%ymm1, %ymm0, %ymm0
	vmovdqu	96(%rdi), %ymm1
	vpsraw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, 64(%rdi)
	vpsrlw	$15, %ymm1, %ymm0
	vpaddw	%ymm1, %ymm0, %ymm0
	vmovdqu	128(%rdi), %ymm1
	vpsraw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, 96(%rdi)
	vpsrlw	$15, %ymm1, %ymm0
	vpaddw	%ymm1, %ymm0, %ymm0
	vmovdqu	160(%rdi), %ymm1
	vpsraw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, 128(%rdi)
	vpsrlw	$15, %ymm1, %ymm0
	vpaddw	%ymm1, %ymm0, %ymm0
	vmovdqu	192(%rdi), %ymm1
	vpsraw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, 160(%rdi)
	vpsrlw	$15, %ymm1, %ymm0
	vpaddw	%ymm1, %ymm0, %ymm0
	vmovdqu	224(%rdi), %ymm1
	vpsraw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, 192(%rdi)
	vpsrlw	$15, %ymm1, %ymm0
	vpaddw	%ymm1, %ymm0, %ymm0
	vpsraw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, 224(%rdi)
	vzeroupper
	call	_ZN9Stockfish4Eval4NNUE13write_leb_128IsEEvRSoPKT_y.constprop.1
	movq	%rbp, %rdx
	movq	%rsi, %rcx
	call	_ZN9Stockfish4Eval4NNUE13write_leb_128IsEEvRSoPKT_y.constprop.0
	movq	%rbx, %rdx
	movq	%rsi, %rcx
	call	_ZN9Stockfish4Eval4NNUE13write_leb_128IiEEvRSoPKT_y.constprop.0
	leaq	_ZN9Stockfish4Eval4NNUE18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEE16PackusEpi16OrderE(%rip), %rdx
	movq	%rdi, %rcx
	call	_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy128ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE
	leaq	_ZN9Stockfish4Eval4NNUE18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEE16PackusEpi16OrderE(%rip), %rdx
	movq	%rbp, %rcx
	call	_ZN9Stockfish4Eval4NNUE7permuteILy16EsLy2883584ELy8EEEvRAT1__T0_RKSt5arrayIyXT2_EE
	.p2align 4
	.p2align 3
.L3486:
	vmovdqu	0(%r13), %ymm0
	addq	$256, %r13
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, -256(%r13)
	vmovdqu	-224(%r13), %ymm0
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, -224(%r13)
	vmovdqu	-192(%r13), %ymm0
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, -192(%r13)
	vmovdqu	-160(%r13), %ymm0
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, -160(%r13)
	vmovdqu	-128(%r13), %ymm0
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, -128(%r13)
	vmovdqu	-96(%r13), %ymm0
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, -96(%r13)
	vmovdqu	-64(%r13), %ymm0
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, -64(%r13)
	vmovdqu	-32(%r13), %ymm0
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, -32(%r13)
	cmpq	%rbx, %r13
	jne	.L3486
	vmovdqu	(%rdi), %ymm0
	movq	(%rsi), %rax
	vpsllw	$1, %ymm0, %ymm0
	movq	-24(%rax), %rax
	vmovdqu	%ymm0, (%rdi)
	vmovdqu	32(%rdi), %ymm0
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, 32(%rdi)
	vmovdqu	64(%rdi), %ymm0
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, 64(%rdi)
	vmovdqu	96(%rdi), %ymm0
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, 96(%rdi)
	vmovdqu	128(%rdi), %ymm0
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, 128(%rdi)
	vmovdqu	160(%rdi), %ymm0
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, 160(%rdi)
	vmovdqu	192(%rdi), %ymm0
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, 192(%rdi)
	vmovdqu	224(%rdi), %ymm0
	vpsllw	$1, %ymm0, %ymm0
	vmovdqu	%ymm0, 224(%rdi)
	testb	$5, 32(%rsi,%rax)
	jne	.L3520
	xorl	%r14d, %r14d
	leaq	60(%rsp), %rdi
	leaq	56(%rsp), %rbp
	vzeroupper
	.p2align 4
	.p2align 3
.L3514:
	movq	8(%r12), %r13
	movl	$1664315690, 56(%rsp)
	addq	%r14, %r13
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	jne	.L3529
	movl	.LC43(%rip), %eax
	movl	$4, %r8d
	movq	%rdi, %rdx
	movq	%rsi, %rcx
	movl	%eax, 60(%rsp)
	call	_ZNSo5writeEPKcx
.L3489:
	movzbl	_ZN9StockfishL14IsLittleEndianE(%rip), %edx
	movq	%r13, %r15
	leaq	64(%r13), %rbx
	testb	%dl, %dl
	je	.L3495
	jmp	.L3530
	.p2align 4,,10
	.p2align 3
.L3492:
	movl	%eax, 60(%rsp)
	movl	$4, %r8d
	movq	%rdi, %rdx
.L3523:
	movq	%rsi, %rcx
	addq	$4, %r15
	call	_ZNSo5writeEPKcx
	cmpq	%rbx, %r15
	je	.L3493
	movzbl	_ZN9StockfishL14IsLittleEndianE(%rip), %edx
.L3495:
	movl	(%r15), %eax
	movl	%eax, 56(%rsp)
	testb	%dl, %dl
	je	.L3492
	movl	$4, %r8d
	movq	%rbp, %rdx
	jmp	.L3523
.L3530:
	movl	$64, %r8d
	movq	%r13, %rdx
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
.L3493:
	leaq	2112(%r13), %r15
	.p2align 4
	.p2align 3
.L3491:
	movzbl	(%rbx), %eax
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movb	%al, 56(%rsp)
	je	.L3496
	movl	$1, %r8d
	movq	%rbp, %rdx
	movq	%rsi, %rcx
	addq	$1, %rbx
	call	_ZNSo5writeEPKcx
	cmpq	%r15, %rbx
	jne	.L3491
.L3498:
	movq	(%rsi), %rax
	movq	-24(%rax), %rax
	testb	$5, 32(%rsi,%rax)
	jne	.L3487
	movzbl	_ZN9StockfishL14IsLittleEndianE(%rip), %edx
	leaq	2176(%r13), %r15
	leaq	2304(%r13), %rbx
	testb	%dl, %dl
	je	.L3504
	jmp	.L3531
	.p2align 4,,10
	.p2align 3
.L3501:
	movl	$4, %r8d
	movq	%rdi, %rdx
	movq	%rsi, %rcx
	addq	$4, %r15
	movl	%eax, 60(%rsp)
	call	_ZNSo5writeEPKcx
	cmpq	%rbx, %r15
	je	.L3502
.L3524:
	movzbl	_ZN9StockfishL14IsLittleEndianE(%rip), %edx
.L3504:
	movl	(%r15), %eax
	movl	%eax, 56(%rsp)
	testb	%dl, %dl
	je	.L3501
	movl	$4, %r8d
	movq	%rbp, %rdx
	movq	%rsi, %rcx
	addq	$4, %r15
	call	_ZNSo5writeEPKcx
	cmpq	%r15, %rbx
	jne	.L3524
.L3502:
	leaq	3328(%r13), %r15
	.p2align 4
	.p2align 3
.L3500:
	movzbl	(%rbx), %eax
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movb	%al, 56(%rsp)
	je	.L3505
	movl	$1, %r8d
	movq	%rbp, %rdx
	movq	%rsi, %rcx
	addq	$1, %rbx
	call	_ZNSo5writeEPKcx
	cmpq	%rbx, %r15
	jne	.L3500
	movq	(%rsi), %rax
	movq	-24(%rax), %rax
	testb	$5, 32(%rsi,%rax)
	jne	.L3487
.L3532:
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	jne	.L3508
	movl	3392(%r13), %eax
	leaq	60(%rsp), %rdx
	movl	$4, %r8d
	movq	%rsi, %rcx
	movl	%eax, 60(%rsp)
	call	_ZNSo5writeEPKcx
.L3510:
	leaq	56(%rsp), %rax
	leaq	3456(%r13), %rbx
	addq	$3488, %r13
	movq	%rax, 40(%rsp)
	.p2align 4
	.p2align 3
.L3509:
	movzbl	(%rbx), %eax
	cmpb	$0, _ZN9StockfishL14IsLittleEndianE(%rip)
	movb	%al, 56(%rsp)
	je	.L3511
	movq	40(%rsp), %rdx
	movl	$1, %r8d
	movq	%rsi, %rcx
	addq	$1, %rbx
	call	_ZNSo5writeEPKcx
	cmpq	%r13, %rbx
	jne	.L3509
.L3513:
	movq	(%rsi), %rax
	movq	-24(%rax), %rax
	testb	$5, 32(%rsi,%rax)
	jne	.L3487
	addq	$3520, %r14
	cmpq	$28160, %r14
	jne	.L3514
	movl	$1, %eax
	jmp	.L3474
	.p2align 4,,10
	.p2align 3
.L3496:
	movl	$1, %r8d
	movq	%rdi, %rdx
	movq	%rsi, %rcx
	addq	$1, %rbx
	movb	%al, 60(%rsp)
	call	_ZNSo5writeEPKcx
	cmpq	%rbx, %r15
	jne	.L3491
	jmp	.L3498
	.p2align 4,,10
	.p2align 3
.L3505:
	movl	$1, %r8d
	movq	%rdi, %rdx
	movq	%rsi, %rcx
	addq	$1, %rbx
	movb	%al, 60(%rsp)
	call	_ZNSo5writeEPKcx
	cmpq	%r15, %rbx
	jne	.L3500
	movq	(%rsi), %rax
	movq	-24(%rax), %rax
	testb	$5, 32(%rsi,%rax)
	jne	.L3487
	jmp	.L3532
.L3529:
	movl	$4, %r8d
	movq	%rbp, %rdx
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
	jmp	.L3489
.L3527:
	leaq	56(%rsp), %rdx
	movl	$4, %r8d
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
	jmp	.L3480
.L3526:
	leaq	56(%rsp), %rdx
	movl	$4, %r8d
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
	jmp	.L3478
.L3525:
	leaq	56(%rsp), %rdx
	movl	$4, %r8d
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
	jmp	.L3476
	.p2align 4,,10
	.p2align 3
.L3511:
	leaq	60(%rsp), %rdx
	movq	%rsi, %rcx
	addq	$1, %rbx
	movb	%al, 60(%rsp)
	movl	$1, %r8d
	call	_ZNSo5writeEPKcx
	cmpq	%rbx, %r13
	jne	.L3509
	jmp	.L3513
.L3531:
	movl	$128, %r8d
	movq	%r15, %rdx
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
	jmp	.L3502
.L3520:
	vzeroupper
	jmp	.L3487
.L3528:
	leaq	56(%rsp), %rdx
	movl	$4, %r8d
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
	jmp	.L3484
.L3508:
	leaq	3392(%r13), %rdx
	movl	$4, %r8d
	movq	%rsi, %rcx
	call	_ZNSo5writeEPKcx
	jmp	.L3510
	.seh_endproc
	.section	.text$_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE4saveERSoRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESH_,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE4saveERSoRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESH_
	.def	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE4saveERSoRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESH_;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE4saveERSoRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESH_
_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE4saveERSoRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESH_:
.LFB5487:
	.seh_endprologue
	movq	8(%r8), %rax
	testq	%rax, %rax
	je	.L3533
	cmpq	$4, %rax
	je	.L3539
.L3535:
	movq	%r9, %r8
	jmp	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE16write_parametersERSoRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	.p2align 4,,10
	.p2align 3
.L3539:
	movq	(%r8), %rax
	cmpl	$1701736270, (%rax)
	jne	.L3535
.L3533:
	xorl	%eax, %eax
	ret
	.seh_endproc
	.section	.text$_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE4saveERKSt8optionalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE4saveERKSt8optionalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE
	.def	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE4saveERKSt8optionalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE4saveERKSt8optionalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE
_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE4saveERKSt8optionalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE:
.LFB5470:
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
	subq	$696, %rsp
	.seh_stackalloc	696
	.seh_endprologue
	movzbl	32(%rdx), %ebx
	leaq	112(%rsp), %rax
	movq	%rcx, %r14
	leaq	128(%rsp), %r12
	movq	$0, 120(%rsp)
	leaq	160(%rsp), %rbp
	movq	%rax, 48(%rsp)
	movq	%r12, 112(%rsp)
	movb	$0, 128(%rsp)
	movq	%rbp, 144(%rsp)
	movq	$0, 152(%rsp)
	movb	$0, 160(%rsp)
	testb	%bl, %bl
	jne	.L3623
	movq	56(%rcx), %r8
	cmpq	24(%rcx), %r8
	je	.L3624
.L3543:
	movq	$89, 32(%rsp)
	leaq	144(%rsp), %rdi
	xorl	%r8d, %r8d
	xorl	%edx, %edx
	leaq	.LC39(%rip), %r9
	movq	%rdi, %rcx
.LEHB274:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy
	movq	.refptr._ZSt4cout(%rip), %rcx
	xorl	%edx, %edx
	call	_ZN9StockfishlsERSoNS_8SyncCoutE
	movq	152(%rsp), %r8
	movq	144(%rsp), %rdx
	movq	%rax, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %r13
	movq	(%rax), %rax
	movq	-24(%rax), %rax
	movq	240(%r13,%rax), %rsi
	testq	%rsi, %rsi
	je	.L3625
	cmpb	$0, 56(%rsi)
	je	.L3546
	movsbl	67(%rsi), %edx
.L3547:
	movq	%r13, %rcx
	call	_ZNSo3putEc
	movq	%rax, %rcx
	call	_ZNSo5flushEv
	movl	$1, %edx
	movq	%rax, %rcx
	call	_ZN9StockfishlsERSoNS_8SyncCoutE
	jmp	.L3548
	.p2align 4,,10
	.p2align 3
.L3624:
	testq	%r8, %r8
	je	.L3544
	movq	16(%rcx), %rdx
	movq	48(%rcx), %rcx
	call	memcmp
	testl	%eax, %eax
	jne	.L3543
.L3544:
	movq	48(%rsp), %rcx
	leaq	16(%r14), %rdx
	leaq	144(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
.LEHE274:
.L3542:
	leaq	424(%rsp), %rbx
	leaq	208(%rsp), %r13
	movq	%rbx, %rcx
	movq	%rbx, 56(%rsp)
	call	_ZNSt8ios_baseC2Ev
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	vpxor	%xmm0, %xmm0, %xmm0
	xorl	%edx, %edx
	vmovdqu	%ymm0, 656(%rsp)
	movq	$0, 640(%rsp)
	addq	$16, %rax
	movq	%rax, 424(%rsp)
	xorl	%eax, %eax
	movw	%ax, 648(%rsp)
	movq	.refptr._ZTTSt14basic_ofstreamIcSt11char_traitsIcEE(%rip), %rax
	movq	8(%rax), %rsi
	movq	16(%rax), %r15
	movq	-24(%rsi), %rcx
	movq	%rsi, 208(%rsp)
	addq	%r13, %rcx
	movq	%r15, (%rcx)
	vzeroupper
.LEHB275:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E
.LEHE275:
	movq	.refptr._ZTVSt14basic_ofstreamIcSt11char_traitsIcEE(%rip), %rax
	leaq	216(%rsp), %rdi
	movq	%rdi, %rcx
	addq	$24, %rax
	movq	%rax, 208(%rsp)
	movq	.refptr._ZTVSt14basic_ofstreamIcSt11char_traitsIcEE(%rip), %rax
	addq	$64, %rax
	movq	%rax, 424(%rsp)
.LEHB276:
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEEC1Ev
.LEHE276:
	movq	%rdi, %rdx
	movq	%rbx, %rcx
.LEHB277:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E
	movq	112(%rsp), %rdx
	movl	$20, %r8d
	movq	%rdi, %rcx
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmode
	movq	208(%rsp), %rdx
	movq	-24(%rdx), %rcx
	addq	%r13, %rcx
	testq	%rax, %rax
	je	.L3626
	xorl	%edx, %edx
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.LEHE277:
.L3550:
	movq	56(%r14), %rax
	testq	%rax, %rax
	je	.L3551
	cmpq	$4, %rax
	je	.L3627
.L3557:
	leaq	80(%r14), %r8
	movq	%r13, %rdx
	movq	%r14, %rcx
.LEHB278:
	call	_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE16write_parametersERSoRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.LEHE278:
	movl	%eax, %ebx
	testb	%al, %al
	je	.L3551
	movq	112(%rsp), %rax
	leaq	176(%rsp), %rcx
	leaq	192(%rsp), %r14
	movq	$0, 184(%rsp)
	movq	%rcx, 64(%rsp)
	movq	%rax, 88(%rsp)
	movq	120(%rsp), %rax
	movq	%r14, 176(%rsp)
	leaq	30(%rax), %rdx
	movq	%rax, 80(%rsp)
	movb	$0, 192(%rsp)
.LEHB279:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy
	movabsq	$-9223372036854775777, %rax
	addq	184(%rsp), %rax
	cmpq	$29, %rax
	jbe	.L3628
	movq	64(%rsp), %rcx
	movl	$30, %r8d
	leaq	.LC40(%rip), %rdx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
	movabsq	$9223372036854775806, %rax
	subq	184(%rsp), %rax
	cmpq	80(%rsp), %rax
	jb	.L3629
	movq	80(%rsp), %r8
	movq	88(%rsp), %rdx
	movq	64(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy
.LEHE279:
	movq	144(%rsp), %rax
	movq	%rax, %r8
	cmpq	%rbp, %rax
	je	.L3630
.L3617:
	movq	176(%rsp), %rcx
	movq	184(%rsp), %rdx
	cmpq	%r14, %rcx
	je	.L3586
	vmovq	%rdx, %xmm1
	movq	160(%rsp), %r8
	vpinsrq	$1, 192(%rsp), %xmm1, %xmm0
	movq	%rcx, 144(%rsp)
	vmovdqu	%xmm0, 152(%rsp)
	testq	%rax, %rax
	je	.L3575
	movq	%rax, 176(%rsp)
	movq	%r8, 192(%rsp)
.L3574:
	movb	$0, (%rax)
	movq	176(%rsp), %rcx
	cmpq	%r14, %rcx
	je	.L3576
	movq	192(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L3576:
	movq	.refptr._ZSt4cout(%rip), %rcx
	xorl	%edx, %edx
.LEHB280:
	call	_ZN9StockfishlsERSoNS_8SyncCoutE
	movq	152(%rsp), %r8
	movq	144(%rsp), %rdx
	movq	%rax, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %r8
	movq	(%rax), %rax
	movq	-24(%rax), %rax
	movq	240(%r8,%rax), %r14
	testq	%r14, %r14
	je	.L3631
	cmpb	$0, 56(%r14)
	je	.L3578
	movsbl	67(%r14), %edx
.L3579:
	movq	%r8, %rcx
	call	_ZNSo3putEc
	movq	%rax, %rcx
	call	_ZNSo5flushEv
	movq	.refptr._ZTVSt14basic_ofstreamIcSt11char_traitsIcEE(%rip), %rdx
	movq	%rax, %rcx
	movq	.refptr._ZTVSt13basic_filebufIcSt11char_traitsIcEE(%rip), %rax
	addq	$24, %rdx
	addq	$16, %rax
	vmovq	%rdx, %xmm0
	movl	$1, %edx
	vpinsrq	$1, %rax, %xmm0, %xmm0
	vmovdqu	%xmm0, 64(%rsp)
	call	_ZN9StockfishlsERSoNS_8SyncCoutE
.LEHE280:
	movq	.refptr._ZTVSt14basic_ofstreamIcSt11char_traitsIcEE(%rip), %rax
	vmovdqu	64(%rsp), %xmm0
	movq	%rdi, %rcx
	vmovdqu	%xmm0, 208(%rsp)
	addq	$64, %rax
	movq	%rax, 424(%rsp)
.LEHB281:
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEE5closeEv
.LEHE281:
.L3581:
	leaq	288(%rsp), %rcx
	call	_ZNSt12__basic_fileIcED1Ev
	movq	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	leaq	272(%rsp), %rcx
	addq	$16, %rax
	movq	%rax, 216(%rsp)
	call	_ZNSt6localeD1Ev
	movq	-24(%rsi), %rax
	movq	56(%rsp), %rcx
	movq	%rsi, 208(%rsp)
	movq	%r15, 208(%rsp,%rax)
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	addq	$16, %rax
	movq	%rax, 424(%rsp)
	call	_ZNSt8ios_baseD2Ev
.L3548:
	movq	144(%rsp), %rcx
	cmpq	%rbp, %rcx
	je	.L3582
	movq	160(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L3582:
	movq	112(%rsp), %rcx
	cmpq	%r12, %rcx
	je	.L3540
	movq	128(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L3540:
	movl	%ebx, %eax
	addq	$696, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.p2align 4,,10
	.p2align 3
.L3627:
	movq	48(%r14), %rax
	cmpl	$1701736270, (%rax)
	jne	.L3557
.L3551:
	leaq	192(%rsp), %r14
	leaq	176(%rsp), %rcx
	xorl	%r8d, %r8d
	movq	$22, 104(%rsp)
	leaq	104(%rsp), %rdx
	movq	%r14, 176(%rsp)
.LEHB282:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
	movq	%rax, %rdx
	movq	%rax, 176(%rsp)
	movq	104(%rsp), %rax
	movabsq	$8390891584591569007, %rbx
	movabsq	$8367798494427701574, %rcx
	movq	%rax, 192(%rsp)
	movq	%rbx, 8(%rdx)
	movabsq	$8387230966394942578, %rbx
	movq	%rcx, (%rdx)
	movq	%rbx, 14(%rdx)
	movq	176(%rsp), %rdx
	xorl	%ebx, %ebx
	movq	%rax, 184(%rsp)
	movb	$0, (%rdx,%rax)
	movq	144(%rsp), %rax
	movq	%rax, %r8
	cmpq	%rbp, %rax
	jne	.L3617
.L3630:
	movq	176(%rsp), %rax
	cmpq	%r14, %rax
	je	.L3632
	vmovq	184(%rsp), %xmm2
	movq	%rax, 144(%rsp)
	vpinsrq	$1, 192(%rsp), %xmm2, %xmm0
	vmovdqu	%xmm0, 152(%rsp)
.L3575:
	movq	%r14, 176(%rsp)
	leaq	192(%rsp), %r14
	movq	%r14, %rax
	jmp	.L3574
	.p2align 4,,10
	.p2align 3
.L3578:
	movq	%r14, %rcx
	movq	%r8, 64(%rsp)
	call	_ZNKSt5ctypeIcE13_M_widen_initEv
	movq	(%r14), %rax
	movq	64(%rsp), %r8
	movl	$10, %edx
	leaq	_ZNKSt5ctypeIcE8do_widenEc(%rip), %rcx
	movq	48(%rax), %rax
	cmpq	%rcx, %rax
	je	.L3579
	movq	%r14, %rcx
	call	*%rax
.LEHE282:
	movq	64(%rsp), %r8
	movsbl	%al, %edx
	jmp	.L3579
	.p2align 4,,10
	.p2align 3
.L3623:
	movq	%rax, %rcx
	leaq	144(%rsp), %rdi
.LEHB283:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
.LEHE283:
	jmp	.L3542
	.p2align 4,,10
	.p2align 3
.L3626:
	movl	32(%rcx), %edx
	orl	$4, %edx
.LEHB284:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.LEHE284:
	jmp	.L3550
	.p2align 4,,10
	.p2align 3
.L3546:
	movq	%rsi, %rcx
.LEHB285:
	call	_ZNKSt5ctypeIcE13_M_widen_initEv
	movq	(%rsi), %rax
	leaq	_ZNKSt5ctypeIcE8do_widenEc(%rip), %rcx
	movl	$10, %edx
	movq	48(%rax), %rax
	cmpq	%rcx, %rax
	je	.L3547
	movq	%rsi, %rcx
	call	*%rax
.LEHE285:
	movsbl	%al, %edx
	jmp	.L3547
	.p2align 4,,10
	.p2align 3
.L3632:
	movq	184(%rsp), %rdx
	.p2align 4
	.p2align 3
.L3586:
	testq	%rdx, %rdx
	je	.L3565
	cmpq	$1, %rdx
	je	.L3633
	movl	%edx, %eax
	cmpl	$8, %edx
	jnb	.L3568
	testb	$4, %dl
	jne	.L3634
	testl	%edx, %edx
	je	.L3565
	movzbl	192(%rsp), %eax
	movb	%al, (%r8)
	testb	$2, %dl
	jne	.L3618
.L3622:
	movq	144(%rsp), %r8
	movq	184(%rsp), %rdx
	.p2align 4
	.p2align 3
.L3565:
	movq	%rdx, 152(%rsp)
	movb	$0, (%r8,%rdx)
	movq	176(%rsp), %rax
	jmp	.L3574
	.p2align 4,,10
	.p2align 3
.L3633:
	movzbl	192(%rsp), %eax
	movb	%al, (%r8)
	movq	144(%rsp), %r8
	movq	184(%rsp), %rdx
	jmp	.L3565
	.p2align 4,,10
	.p2align 3
.L3568:
	movq	192(%rsp), %rax
	movq	%rax, (%r8)
	movl	%edx, %eax
	movq	-8(%r14,%rax), %rcx
	movq	%rcx, -8(%r8,%rax)
	leaq	8(%r8), %rcx
	movq	%r8, %rax
	movq	%r14, %r8
	andq	$-8, %rcx
	subq	%rcx, %rax
	subq	%rax, %r8
	addl	%edx, %eax
	andl	$-8, %eax
	cmpl	$8, %eax
	jb	.L3622
	andl	$-8, %eax
	xorl	%edx, %edx
.L3572:
	movl	%edx, %r9d
	addl	$8, %edx
	movq	(%r8,%r9), %r10
	movq	%r10, (%rcx,%r9)
	cmpl	%eax, %edx
	jb	.L3572
	jmp	.L3622
.L3634:
	movl	192(%rsp), %edx
	movl	%edx, (%r8)
	movl	-4(%r14,%rax), %edx
	movl	%edx, -4(%r8,%rax)
	movq	144(%rsp), %r8
	movq	184(%rsp), %rdx
	jmp	.L3565
.L3618:
	movl	%edx, %edx
	movzwl	-2(%r14,%rdx), %eax
	movw	%ax, -2(%r8,%rdx)
	movq	144(%rsp), %r8
	movq	184(%rsp), %rdx
	jmp	.L3565
.L3594:
	movq	%rdi, %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEED1Ev
.L3554:
	movq	-24(%rsi), %rax
	movq	%rsi, 208(%rsp)
	movq	%r15, 208(%rsp,%rax)
.L3555:
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	movq	56(%rsp), %rcx
	leaq	144(%rsp), %rdi
	addq	$16, %rax
	movq	%rax, 424(%rsp)
	call	_ZNSt8ios_baseD2Ev
	jmp	.L3556
.L3631:
.LEHB286:
	call	_ZSt16__throw_bad_castv
.LEHE286:
.L3596:
	movq	%rax, %rcx
	vzeroupper
	call	__cxa_begin_catch
	call	__cxa_end_catch
	jmp	.L3581
.L3591:
	movq	%rax, %rbx
	vzeroupper
.L3562:
	movq	%r13, %rcx
	leaq	144(%rsp), %rdi
	call	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	jmp	.L3556
.L3592:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L3555
.L3593:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L3554
.L3590:
	movq	%rax, %rbx
	vzeroupper
.L3556:
	movq	%rdi, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	48(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%rbx, %rcx
.LEHB287:
	call	_Unwind_Resume
.LEHE287:
.L3625:
.LEHB288:
	call	_ZSt16__throw_bad_castv
.LEHE288:
.L3628:
	leaq	.LC10(%rip), %rcx
.LEHB289:
	call	_ZSt20__throw_length_errorPKc
.L3595:
	movq	64(%rsp), %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L3562
.L3629:
	leaq	.LC10(%rip), %rcx
	call	_ZSt20__throw_length_errorPKc
	nop
.LEHE289:
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
	.align 4
.LLSDA5470:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATT5470-.LLSDATTD5470
.LLSDATTD5470:
	.byte	0x1
	.uleb128 .LLSDACSE5470-.LLSDACSB5470
.LLSDACSB5470:
	.uleb128 .LEHB274-.LFB5470
	.uleb128 .LEHE274-.LEHB274
	.uleb128 .L3590-.LFB5470
	.uleb128 0
	.uleb128 .LEHB275-.LFB5470
	.uleb128 .LEHE275-.LEHB275
	.uleb128 .L3592-.LFB5470
	.uleb128 0
	.uleb128 .LEHB276-.LFB5470
	.uleb128 .LEHE276-.LEHB276
	.uleb128 .L3593-.LFB5470
	.uleb128 0
	.uleb128 .LEHB277-.LFB5470
	.uleb128 .LEHE277-.LEHB277
	.uleb128 .L3594-.LFB5470
	.uleb128 0
	.uleb128 .LEHB278-.LFB5470
	.uleb128 .LEHE278-.LEHB278
	.uleb128 .L3591-.LFB5470
	.uleb128 0
	.uleb128 .LEHB279-.LFB5470
	.uleb128 .LEHE279-.LEHB279
	.uleb128 .L3595-.LFB5470
	.uleb128 0
	.uleb128 .LEHB280-.LFB5470
	.uleb128 .LEHE280-.LEHB280
	.uleb128 .L3591-.LFB5470
	.uleb128 0
	.uleb128 .LEHB281-.LFB5470
	.uleb128 .LEHE281-.LEHB281
	.uleb128 .L3596-.LFB5470
	.uleb128 0x1
	.uleb128 .LEHB282-.LFB5470
	.uleb128 .LEHE282-.LEHB282
	.uleb128 .L3591-.LFB5470
	.uleb128 0
	.uleb128 .LEHB283-.LFB5470
	.uleb128 .LEHE283-.LEHB283
	.uleb128 .L3590-.LFB5470
	.uleb128 0
	.uleb128 .LEHB284-.LFB5470
	.uleb128 .LEHE284-.LEHB284
	.uleb128 .L3594-.LFB5470
	.uleb128 0
	.uleb128 .LEHB285-.LFB5470
	.uleb128 .LEHE285-.LEHB285
	.uleb128 .L3590-.LFB5470
	.uleb128 0
	.uleb128 .LEHB286-.LFB5470
	.uleb128 .LEHE286-.LEHB286
	.uleb128 .L3591-.LFB5470
	.uleb128 0
	.uleb128 .LEHB287-.LFB5470
	.uleb128 .LEHE287-.LEHB287
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB288-.LFB5470
	.uleb128 .LEHE288-.LEHB288
	.uleb128 .L3590-.LFB5470
	.uleb128 0
	.uleb128 .LEHB289-.LFB5470
	.uleb128 .LEHE289-.LEHB289
	.uleb128 .L3595-.LFB5470
	.uleb128 0
.LLSDACSE5470:
	.byte	0x1
	.byte	0
	.align 4
	.long	0

.LLSDATT5470:
	.section	.text$_ZNK9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE4saveERKSt8optionalINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE,"x"
	.linkonce discard
	.seh_endproc
	.section	.text.startup,"x"
	.p2align 4
	.def	_GLOBAL__sub_I_network.cpp;	.scl	3;	.type	32;	.endef
	.seh_proc	_GLOBAL__sub_I_network.cpp
_GLOBAL__sub_I_network.cpp:
.LFB6575:
	.seh_endprologue
	movb	$1, _ZN9StockfishL14IsLittleEndianE(%rip)
	ret
	.seh_endproc
	.section	.ctors,"w"
	.align 8
	.quad	_GLOBAL__sub_I_network.cpp
	.globl	__emutls_v._ZZN9Stockfish4Eval4NNUE19NetworkArchitectureILj3072ELi15ELi32EE9propagateEPKhE6buffer
	.section	.data$__emutls_v._ZZN9Stockfish4Eval4NNUE19NetworkArchitectureILj3072ELi15ELi32EE9propagateEPKhE6buffer,"w"
	.linkonce same_size
	.align 32
__emutls_v._ZZN9Stockfish4Eval4NNUE19NetworkArchitectureILj3072ELi15ELi32EE9propagateEPKhE6buffer:
	.quad	576
	.quad	64
	.quad	0
	.quad	0
	.globl	__emutls_v._ZGVZN9Stockfish4Eval4NNUE19NetworkArchitectureILj3072ELi15ELi32EE9propagateEPKhE6buffer
	.section	.data$__emutls_v._ZGVZN9Stockfish4Eval4NNUE19NetworkArchitectureILj3072ELi15ELi32EE9propagateEPKhE6buffer,"w"
	.linkonce same_size
	.align 32
__emutls_v._ZGVZN9Stockfish4Eval4NNUE19NetworkArchitectureILj3072ELi15ELi32EE9propagateEPKhE6buffer:
	.quad	8
	.quad	8
	.quad	0
	.quad	0
	.globl	__emutls_v._ZZN9Stockfish4Eval4NNUE19NetworkArchitectureILj128ELi15ELi32EE9propagateEPKhE6buffer
	.section	.data$__emutls_v._ZZN9Stockfish4Eval4NNUE19NetworkArchitectureILj128ELi15ELi32EE9propagateEPKhE6buffer,"w"
	.linkonce same_size
	.align 32
__emutls_v._ZZN9Stockfish4Eval4NNUE19NetworkArchitectureILj128ELi15ELi32EE9propagateEPKhE6buffer:
	.quad	576
	.quad	64
	.quad	0
	.quad	0
	.globl	__emutls_v._ZGVZN9Stockfish4Eval4NNUE19NetworkArchitectureILj128ELi15ELi32EE9propagateEPKhE6buffer
	.section	.data$__emutls_v._ZGVZN9Stockfish4Eval4NNUE19NetworkArchitectureILj128ELi15ELi32EE9propagateEPKhE6buffer,"w"
	.linkonce same_size
	.align 32
__emutls_v._ZGVZN9Stockfish4Eval4NNUE19NetworkArchitectureILj128ELi15ELi32EE9propagateEPKhE6buffer:
	.quad	8
	.quad	8
	.quad	0
	.quad	0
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
	.globl	_ZTSSt19bad_optional_access
	.section	.rdata$_ZTSSt19bad_optional_access,"dr"
	.linkonce same_size
	.align 16
_ZTSSt19bad_optional_access:
	.ascii "St19bad_optional_access\0"
	.globl	_ZTISt19bad_optional_access
	.section	.rdata$_ZTISt19bad_optional_access,"dr"
	.linkonce same_size
	.align 8
_ZTISt19bad_optional_access:
	.quad	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	_ZTSSt19bad_optional_access
	.quad	_ZTISt9exception
	.globl	_ZTSZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEvE12MemoryBuffer
	.section	.rdata$_ZTSZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEvE12MemoryBuffer,"dr"
	.linkonce same_size
	.align 32
_ZTSZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEvE12MemoryBuffer:
	.ascii "ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEvE12MemoryBuffer\0"
	.globl	_ZTIZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEvE12MemoryBuffer
	.section	.rdata$_ZTIZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEvE12MemoryBuffer,"dr"
	.linkonce same_size
	.align 8
_ZTIZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEvE12MemoryBuffer:
	.quad	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	_ZTSZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEvE12MemoryBuffer
	.quad	_ZTISt15basic_streambufIcSt11char_traitsIcEE
	.globl	_ZTSZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEvE12MemoryBuffer
	.section	.rdata$_ZTSZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEvE12MemoryBuffer,"dr"
	.linkonce same_size
	.align 32
_ZTSZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEvE12MemoryBuffer:
	.ascii "ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEvE12MemoryBuffer\0"
	.globl	_ZTIZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEvE12MemoryBuffer
	.section	.rdata$_ZTIZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEvE12MemoryBuffer,"dr"
	.linkonce same_size
	.align 8
_ZTIZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEvE12MemoryBuffer:
	.quad	_ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	_ZTSZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEvE12MemoryBuffer
	.quad	_ZTISt15basic_streambufIcSt11char_traitsIcEE
	.globl	_ZTVSt19bad_optional_access
	.section	.rdata$_ZTVSt19bad_optional_access,"dr"
	.linkonce same_size
	.align 8
_ZTVSt19bad_optional_access:
	.quad	0
	.quad	_ZTISt19bad_optional_access
	.quad	_ZNSt19bad_optional_accessD1Ev
	.quad	_ZNSt19bad_optional_accessD0Ev
	.quad	_ZNKSt19bad_optional_access4whatEv
	.globl	_ZTVZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEvE12MemoryBuffer
	.section	.rdata$_ZTVZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEvE12MemoryBuffer,"dr"
	.linkonce same_size
	.align 8
_ZTVZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEvE12MemoryBuffer:
	.quad	0
	.quad	_ZTIZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEvE12MemoryBuffer
	.quad	_ZZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEvEN12MemoryBufferD1Ev
	.quad	_ZZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE13load_internalEvEN12MemoryBufferD0Ev
	.quad	_ZNSt15basic_streambufIcSt11char_traitsIcEE5imbueERKSt6locale
	.quad	_ZNSt15basic_streambufIcSt11char_traitsIcEE6setbufEPcx
	.quad	_ZNSt15basic_streambufIcSt11char_traitsIcEE7seekoffExSt12_Ios_SeekdirSt13_Ios_Openmode
	.quad	_ZNSt15basic_streambufIcSt11char_traitsIcEE7seekposESt4fposI9_MbstatetESt13_Ios_Openmode
	.quad	_ZNSt15basic_streambufIcSt11char_traitsIcEE4syncEv
	.quad	_ZNSt15basic_streambufIcSt11char_traitsIcEE9showmanycEv
	.quad	_ZNSt15basic_streambufIcSt11char_traitsIcEE6xsgetnEPcx
	.quad	_ZNSt15basic_streambufIcSt11char_traitsIcEE9underflowEv
	.quad	_ZNSt15basic_streambufIcSt11char_traitsIcEE5uflowEv
	.quad	_ZNSt15basic_streambufIcSt11char_traitsIcEE9pbackfailEi
	.quad	_ZNSt15basic_streambufIcSt11char_traitsIcEE6xsputnEPKcx
	.quad	_ZNSt15basic_streambufIcSt11char_traitsIcEE8overflowEi
	.globl	_ZTVZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEvE12MemoryBuffer
	.section	.rdata$_ZTVZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEvE12MemoryBuffer,"dr"
	.linkonce same_size
	.align 8
_ZTVZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEvE12MemoryBuffer:
	.quad	0
	.quad	_ZTIZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEvE12MemoryBuffer
	.quad	_ZZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEvEN12MemoryBufferD1Ev
	.quad	_ZZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE13load_internalEvEN12MemoryBufferD0Ev
	.quad	_ZNSt15basic_streambufIcSt11char_traitsIcEE5imbueERKSt6locale
	.quad	_ZNSt15basic_streambufIcSt11char_traitsIcEE6setbufEPcx
	.quad	_ZNSt15basic_streambufIcSt11char_traitsIcEE7seekoffExSt12_Ios_SeekdirSt13_Ios_Openmode
	.quad	_ZNSt15basic_streambufIcSt11char_traitsIcEE7seekposESt4fposI9_MbstatetESt13_Ios_Openmode
	.quad	_ZNSt15basic_streambufIcSt11char_traitsIcEE4syncEv
	.quad	_ZNSt15basic_streambufIcSt11char_traitsIcEE9showmanycEv
	.quad	_ZNSt15basic_streambufIcSt11char_traitsIcEE6xsgetnEPcx
	.quad	_ZNSt15basic_streambufIcSt11char_traitsIcEE9underflowEv
	.quad	_ZNSt15basic_streambufIcSt11char_traitsIcEE5uflowEv
	.quad	_ZNSt15basic_streambufIcSt11char_traitsIcEE9pbackfailEi
	.quad	_ZNSt15basic_streambufIcSt11char_traitsIcEE6xsputnEPKcx
	.quad	_ZNSt15basic_streambufIcSt11char_traitsIcEE8overflowEi
	.globl	_ZN9Stockfish4Eval4NNUE18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEE23InversePackusEpi16OrderE
	.section	.rdata$_ZN9Stockfish4Eval4NNUE18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEE23InversePackusEpi16OrderE,"dr"
	.linkonce same_size
	.align 32
_ZN9Stockfish4Eval4NNUE18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEE23InversePackusEpi16OrderE:
	.quad	0
	.quad	1
	.quad	2
	.quad	3
	.quad	4
	.quad	5
	.quad	6
	.quad	7
	.globl	_ZN9Stockfish4Eval4NNUE18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEE16PackusEpi16OrderE
	.section	.rdata$_ZN9Stockfish4Eval4NNUE18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEE16PackusEpi16OrderE,"dr"
	.linkonce same_size
	.align 32
_ZN9Stockfish4Eval4NNUE18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEE16PackusEpi16OrderE:
	.quad	0
	.quad	1
	.quad	2
	.quad	3
	.quad	4
	.quad	5
	.quad	6
	.quad	7
	.globl	_ZN9Stockfish4Eval4NNUE18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEE23InversePackusEpi16OrderE
	.section	.rdata$_ZN9Stockfish4Eval4NNUE18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEE23InversePackusEpi16OrderE,"dr"
	.linkonce same_size
	.align 32
_ZN9Stockfish4Eval4NNUE18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEE23InversePackusEpi16OrderE:
	.quad	0
	.quad	1
	.quad	2
	.quad	3
	.quad	4
	.quad	5
	.quad	6
	.quad	7
	.globl	_ZN9Stockfish4Eval4NNUE18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEE16PackusEpi16OrderE
	.section	.rdata$_ZN9Stockfish4Eval4NNUE18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEE16PackusEpi16OrderE,"dr"
	.linkonce same_size
	.align 32
_ZN9Stockfish4Eval4NNUE18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEE16PackusEpi16OrderE:
	.quad	0
	.quad	1
	.quad	2
	.quad	3
	.quad	4
	.quad	5
	.quad	6
	.quad	7
	.globl	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE4hashE
	.section	.rdata$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE4hashE,"dr"
	.linkonce same_size
	.align 4
_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE4hashE:
	.long	470826130
	.globl	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE12FTDimensionsE
	.section	.rdata$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE12FTDimensionsE,"dr"
	.linkonce same_size
	.align 4
_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj128ELi15ELi32EEENS1_18FeatureTransformerILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEE12FTDimensionsE:
	.long	128
	.globl	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE4hashE
	.section	.rdata$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE4hashE,"dr"
	.linkonce same_size
	.align 4
_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE4hashE:
	.long	470819058
	.globl	_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE12FTDimensionsE
	.section	.rdata$_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE12FTDimensionsE,"dr"
	.linkonce same_size
	.align 4
_ZN9Stockfish4Eval4NNUE7NetworkINS1_19NetworkArchitectureILj3072ELi15ELi32EEENS1_18FeatureTransformerILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEE12FTDimensionsE:
	.long	3072
	.section .rdata,"dr"
	.align 16
_ZN9Stockfish4Eval4NNUEL17Leb128MagicStringE:
	.ascii "COMPRESSED_LEB128\0"
.lcomm _ZN9StockfishL14IsLittleEndianE,1,1
	.align 32
.LC2:
	.word	255
	.word	255
	.word	255
	.word	255
	.word	255
	.word	255
	.word	255
	.word	255
	.word	255
	.word	255
	.word	255
	.word	255
	.word	255
	.word	255
	.word	255
	.word	255
	.align 32
.LC7:
	.long	16646398
	.long	16646398
	.long	16646398
	.long	16646398
	.long	16646398
	.long	16646398
	.long	16646398
	.long	16646398
	.align 32
.LC8:
	.quad	2336086654792787278
	.quad	7598805628238263909
	.quad	7881706585693646447
	.quad	8026294641116935269
	.align 32
.LC9:
	.quad	7308324500379103341
	.quad	7526676510244697888
	.quad	7308895138223562853
	.quad	7305437230073736480
	.align 32
.LC13:
	.quad	2326464715408369748
	.quad	4981102612661432431
	.quad	2334391181270344054
	.quad	7308814929608796525
	.align 32
.LC14:
	.quad	8102855817631392869
	.quad	7526676583024255845
	.quad	8079576944584564837
	.quad	7164779644097950817
	.align 32
.LC15:
	.quad	8367801831566636396
	.quad	7162256579379619176
	.quad	7881701908630630260
	.quad	7526676540304665701
	.align 32
.LC17:
	.quad	7595160677197899860
	.quad	2336361506924422510
	.quad	7596853926509438306
	.quad	8029390801219117422
	.align 32
.LC29:
	.byte	-128
	.byte	-128
	.byte	-128
	.byte	-128
	.byte	-128
	.byte	-128
	.byte	-128
	.byte	-128
	.byte	-128
	.byte	-128
	.byte	-128
	.byte	-128
	.byte	-128
	.byte	-128
	.byte	-128
	.byte	-128
	.byte	-128
	.byte	-128
	.byte	0
	.byte	8
	.byte	-128
	.byte	-128
	.byte	-128
	.byte	-128
	.byte	-128
	.byte	-128
	.byte	-128
	.byte	-128
	.byte	-128
	.byte	-128
	.byte	-128
	.byte	-128
	.align 32
.LC30:
	.byte	0
	.byte	8
	.byte	-128
	.byte	-128
	.byte	4
	.byte	5
	.byte	6
	.byte	7
	.byte	8
	.byte	9
	.byte	10
	.byte	11
	.byte	12
	.byte	13
	.byte	14
	.byte	15
	.byte	0
	.byte	1
	.byte	2
	.byte	3
	.byte	4
	.byte	5
	.byte	6
	.byte	7
	.byte	8
	.byte	9
	.byte	10
	.byte	11
	.byte	12
	.byte	13
	.byte	14
	.byte	15
	.align 8
.LC32:
	.quad	127
	.align 4
.LC38:
	.byte	74
	.byte	116
	.byte	51
	.byte	99
	.align 4
.LC43:
	.byte	42
	.byte	113
	.byte	51
	.byte	99
	.def	__gxx_personality_seh0;	.scl	2;	.type	32;	.endef
	.ident	"GCC: (Rev8, Built by MSYS2 project) 15.2.0"
	.def	_ZNSt9exceptionD2Ev;	.scl	2;	.type	32;	.endef
	.def	_ZdlPvy;	.scl	2;	.type	32;	.endef
	.def	_ZNSt6localeD1Ev;	.scl	2;	.type	32;	.endef
	.def	_ZNSi4readEPcx;	.scl	2;	.type	32;	.endef
	.def	_ZNSo5writeEPKcx;	.scl	2;	.type	32;	.endef
	.def	__cxa_allocate_exception;	.scl	2;	.type	32;	.endef
	.def	__cxa_throw;	.scl	2;	.type	32;	.endef
	.def	memcpy;	.scl	2;	.type	32;	.endef
	.def	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy;	.scl	2;	.type	32;	.endef
	.def	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv;	.scl	2;	.type	32;	.endef
	.def	_ZN9Stockfish16std_aligned_freeEPv;	.scl	2;	.type	32;	.endef
	.def	_ZN9Stockfish24aligned_large_pages_freeEPv;	.scl	2;	.type	32;	.endef
	.def	_Unwind_Resume;	.scl	2;	.type	32;	.endef
	.def	_ZN9Stockfish25aligned_large_pages_allocEy;	.scl	2;	.type	32;	.endef
	.def	_ZN9Stockfish17std_aligned_allocEyy;	.scl	2;	.type	32;	.endef
	.def	memset;	.scl	2;	.type	32;	.endef
	.def	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_;	.scl	2;	.type	32;	.endef
	.def	_ZN9Stockfish4Eval4NNUE16AccumulatorStack8evaluateILj3072EXadL_ZNS1_16AccumulatorState14accumulatorBigEEEEEvRKNS_8PositionERKNS1_18FeatureTransformerIXT_EXT0_EEERNS1_17AccumulatorCaches5CacheIXT_EEE;	.scl	2;	.type	32;	.endef
	.def	_ZNK9Stockfish4Eval4NNUE16AccumulatorStack6latestEv;	.scl	2;	.type	32;	.endef
	.def	__emutls_get_address;	.scl	2;	.type	32;	.endef
	.def	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7reserveEy;	.scl	2;	.type	32;	.endef
	.def	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcy;	.scl	2;	.type	32;	.endef
	.def	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE14_M_replace_auxEyyyc;	.scl	2;	.type	32;	.endef
	.def	exit;	.scl	2;	.type	32;	.endef
	.def	memcmp;	.scl	2;	.type	32;	.endef
	.def	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy;	.scl	2;	.type	32;	.endef
	.def	_ZSt20__throw_length_errorPKc;	.scl	2;	.type	32;	.endef
	.def	_ZSt25__throw_bad_function_callv;	.scl	2;	.type	32;	.endef
	.def	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6resizeEyc;	.scl	2;	.type	32;	.endef
	.def	_ZN9Stockfish4Eval4NNUE16AccumulatorStack8evaluateILj128EXadL_ZNS1_16AccumulatorState16accumulatorSmallEEEEEvRKNS_8PositionERKNS1_18FeatureTransformerIXT_EXT0_EEERNS1_17AccumulatorCaches5CacheIXT_EEE;	.scl	2;	.type	32;	.endef
	.def	_ZNSi4peekEv;	.scl	2;	.type	32;	.endef
	.def	_ZNSt6localeC1Ev;	.scl	2;	.type	32;	.endef
	.def	_ZNSt8ios_baseC2Ev;	.scl	2;	.type	32;	.endef
	.def	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E;	.scl	2;	.type	32;	.endef
	.def	_ZNSt8ios_baseD2Ev;	.scl	2;	.type	32;	.endef
	.def	_ZNSt13basic_filebufIcSt11char_traitsIcEEC1Ev;	.scl	2;	.type	32;	.endef
	.def	_ZNSt13basic_filebufIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmode;	.scl	2;	.type	32;	.endef
	.def	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate;	.scl	2;	.type	32;	.endef
	.def	_ZNSt13basic_filebufIcSt11char_traitsIcEE5closeEv;	.scl	2;	.type	32;	.endef
	.def	_ZNSt12__basic_fileIcED1Ev;	.scl	2;	.type	32;	.endef
	.def	_ZNSt14basic_ifstreamIcSt11char_traitsIcEED1Ev;	.scl	2;	.type	32;	.endef
	.def	_ZNSt13basic_filebufIcSt11char_traitsIcEED1Ev;	.scl	2;	.type	32;	.endef
	.def	__cxa_begin_catch;	.scl	2;	.type	32;	.endef
	.def	__cxa_end_catch;	.scl	2;	.type	32;	.endef
	.def	_Znwy;	.scl	2;	.type	32;	.endef
	.def	_ZN9StockfishlsERSoNS_8SyncCoutE;	.scl	2;	.type	32;	.endef
	.def	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x;	.scl	2;	.type	32;	.endef
	.def	_ZNSo3putEc;	.scl	2;	.type	32;	.endef
	.def	_ZNSo5flushEv;	.scl	2;	.type	32;	.endef
	.def	_ZNKSt5ctypeIcE13_M_widen_initEv;	.scl	2;	.type	32;	.endef
	.def	_ZSt16__throw_bad_castv;	.scl	2;	.type	32;	.endef
	.def	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev;	.scl	2;	.type	32;	.endef
	.def	_ZNSt15basic_streambufIcSt11char_traitsIcEE5imbueERKSt6locale;	.scl	2;	.type	32;	.endef
	.def	_ZNSt15basic_streambufIcSt11char_traitsIcEE6setbufEPcx;	.scl	2;	.type	32;	.endef
	.def	_ZNSt15basic_streambufIcSt11char_traitsIcEE7seekoffExSt12_Ios_SeekdirSt13_Ios_Openmode;	.scl	2;	.type	32;	.endef
	.def	_ZNSt15basic_streambufIcSt11char_traitsIcEE7seekposESt4fposI9_MbstatetESt13_Ios_Openmode;	.scl	2;	.type	32;	.endef
	.def	_ZNSt15basic_streambufIcSt11char_traitsIcEE4syncEv;	.scl	2;	.type	32;	.endef
	.def	_ZNSt15basic_streambufIcSt11char_traitsIcEE9showmanycEv;	.scl	2;	.type	32;	.endef
	.def	_ZNSt15basic_streambufIcSt11char_traitsIcEE6xsgetnEPcx;	.scl	2;	.type	32;	.endef
	.def	_ZNSt15basic_streambufIcSt11char_traitsIcEE9underflowEv;	.scl	2;	.type	32;	.endef
	.def	_ZNSt15basic_streambufIcSt11char_traitsIcEE5uflowEv;	.scl	2;	.type	32;	.endef
	.def	_ZNSt15basic_streambufIcSt11char_traitsIcEE9pbackfailEi;	.scl	2;	.type	32;	.endef
	.def	_ZNSt15basic_streambufIcSt11char_traitsIcEE6xsputnEPKcx;	.scl	2;	.type	32;	.endef
	.def	_ZNSt15basic_streambufIcSt11char_traitsIcEE8overflowEi;	.scl	2;	.type	32;	.endef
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
	.section	.rdata$.refptr._ZSt4cout, "dr"
	.p2align	3, 0
	.globl	.refptr._ZSt4cout
	.linkonce	discard
.refptr._ZSt4cout:
	.quad	_ZSt4cout
	.section	.rdata$.refptr._ZTVSt13basic_filebufIcSt11char_traitsIcEE, "dr"
	.p2align	3, 0
	.globl	.refptr._ZTVSt13basic_filebufIcSt11char_traitsIcEE
	.linkonce	discard
.refptr._ZTVSt13basic_filebufIcSt11char_traitsIcEE:
	.quad	_ZTVSt13basic_filebufIcSt11char_traitsIcEE
	.section	.rdata$.refptr._ZTVSt14basic_ifstreamIcSt11char_traitsIcEE, "dr"
	.p2align	3, 0
	.globl	.refptr._ZTVSt14basic_ifstreamIcSt11char_traitsIcEE
	.linkonce	discard
.refptr._ZTVSt14basic_ifstreamIcSt11char_traitsIcEE:
	.quad	_ZTVSt14basic_ifstreamIcSt11char_traitsIcEE
	.section	.rdata$.refptr._ZTTSt14basic_ifstreamIcSt11char_traitsIcEE, "dr"
	.p2align	3, 0
	.globl	.refptr._ZTTSt14basic_ifstreamIcSt11char_traitsIcEE
	.linkonce	discard
.refptr._ZTTSt14basic_ifstreamIcSt11char_traitsIcEE:
	.quad	_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE
	.section	.rdata$.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE, "dr"
	.p2align	3, 0
	.globl	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE
	.linkonce	discard
.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE:
	.quad	_ZTVSt9basic_iosIcSt11char_traitsIcEE
	.section	.rdata$.refptr._ZTVSi, "dr"
	.p2align	3, 0
	.globl	.refptr._ZTVSi
	.linkonce	discard
.refptr._ZTVSi:
	.quad	_ZTVSi
	.section	.rdata$.refptr.gEmbeddedNNUESmallSize, "dr"
	.p2align	3, 0
	.globl	.refptr.gEmbeddedNNUESmallSize
	.linkonce	discard
.refptr.gEmbeddedNNUESmallSize:
	.quad	gEmbeddedNNUESmallSize
	.section	.rdata$.refptr.gEmbeddedNNUEBigSize, "dr"
	.p2align	3, 0
	.globl	.refptr.gEmbeddedNNUEBigSize
	.linkonce	discard
.refptr.gEmbeddedNNUEBigSize:
	.quad	gEmbeddedNNUEBigSize
	.section	.rdata$.refptr.gEmbeddedNNUESmallData, "dr"
	.p2align	3, 0
	.globl	.refptr.gEmbeddedNNUESmallData
	.linkonce	discard
.refptr.gEmbeddedNNUESmallData:
	.quad	gEmbeddedNNUESmallData
	.section	.rdata$.refptr.gEmbeddedNNUEBigData, "dr"
	.p2align	3, 0
	.globl	.refptr.gEmbeddedNNUEBigData
	.linkonce	discard
.refptr.gEmbeddedNNUEBigData:
	.quad	gEmbeddedNNUEBigData
	.section	.rdata$.refptr.board, "dr"
	.p2align	3, 0
	.globl	.refptr.board
	.linkonce	discard
.refptr.board:
	.quad	board
	.section	.rdata$.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE, "dr"
	.p2align	3, 0
	.globl	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE
	.linkonce	discard
.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE:
	.quad	_ZTVSt15basic_streambufIcSt11char_traitsIcEE
