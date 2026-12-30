.section .data
.section .text
.globl maska
maska:
	pushl %ebp
	movl %esp, %ebp
	movl 8(%ebp), %ecx
	cmpl $31, 8(%ebp)
	ja maska_nula
	cmpl $1, 12(%ebp)
	ja maska_nula
	movl $1, %eax
	shll %cl, %eax
	cmpl $0, 12(%ebp)
	je okreni
	jmp kraj
okreni:
	notl %eax
	jmp kraj
maska_nula:
	xorl %eax, %eax
kraj:
	movl %ebp, %esp
	popl %ebp
	ret
