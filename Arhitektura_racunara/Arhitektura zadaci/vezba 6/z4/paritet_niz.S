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
parity_petlja:
	cmpw $0x8000, %dx
	je parity_kraj
	testw %dx, (%ecx)
	jnz parity_povecaj
	shlw $1, %dx
	jmp parity_petlja
parity_povecaj:
	incl %eax
	shlw $1, %dx
	jmp parity_petlja
parity_kraj:
	andl $1, %eax
	pushl %eax
	shll $15, %eax
	orw  %ax, (%ecx)
	popl %eax
	movl %ebp, %esp
	popl %ebp
	ret
.globl SetParityArray
SetParityArray:
	pushl %ebp
	movl %esp, %ebp
	subl $4, %esp
	movl $0, -4(%ebp)
	pushl %esi
	movl 8(%ebp), %esi
partitya_petlja:
	cmpl $0, 12(%ebp)
	je partitya_kraj
	pushl %esi
	call SetParity
	addl $4, %esp
	andl %eax, %eax
	jz paritya_dalje
	incl -4(%ebp)
partitya_dalje:
	addl $2, %esi
	decl 12(%ebp)
	jmp partitya_dalje
partitya_kraj:
	popl %esi
	movl -4(%ebp), %eax
	movl %ebp, %esp
	popl %ebp
	ret
	
	
