.section .data
.section .text
.globl maska64
maska64:
	pushl %ebp
	movl %esp, %ebp
	movl 8(%ebp), %ecx
	cmpl $63, 8(%ebp)
	ja maska_nula
	cmpl $1, 12(%ebp)
	ja maska_nula
	cmpl $31, 8(%ebp)
	ja visi
	jbe nizi
okreni:
	notl %eax
	notl %edx
	jmp kraj
visi:	
	movl $1, %edx
	movl $0, %eax
	subb $32, %cl
	shll %cl, %edx
	cmpl $0, 12(%ebp)
	je okreni
	jmp kraj
nizi:
	movl $1, %eax
	movl $0, %edx
	shll %cl, %eax
	cmpl $0, 12(%ebp)
	je okreni
	jmp kraj
maska_nula:
	xorl %eax, %eax
	xorl %edx, %edx
kraj:
	movl %ebp, %esp
	popl %ebp
	ret
