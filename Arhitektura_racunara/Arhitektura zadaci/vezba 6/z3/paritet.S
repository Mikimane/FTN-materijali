.section .data
.section .text
.globl SetParity
SetParity:
	pushl %ebp
	movl %esp, %ebp
	movl 8(%ebp), %ecx
	
	andw $0x7fff, (%ecx)
	movw $1, %dx
	xorl %eax, %eax
petlja:
	cmpw $0x8000, %dx
	je kraj
	testw %dx, (%ecx)
	jnz povecaj
	shlw $1, %dx
	jmp petlja
povecaj:
	incl %eax
	shlw $1, %dx
	jmp petlja
kraj:
	andl $1, %eax
	pushl %eax
	shll $15, %eax
	orw  %ax, (%ecx)
	popl %eax
	movl %ebp, %esp
	popl %ebp
	ret
	
	
	
