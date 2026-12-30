.section .data
.section .text
.globl saberi_niz
saberi_niz:
	pushl %ebp
	movl %esp, %ebp
	subl $4, %esp
	
	pushl %ebx
	pushl %esi
	
	movl 8(%ebp), %eax
	movl 12(%ebp), %ebx
	movl 16(%ebp), %ecx
	movl 20(%ebp), %edx
	
	decl %edx
	movl $0, -4(%ebp)
sniz_petlja:
	movl (%eax, %edx, 8), %esi
	addl (%ebx, %edx, 8), %esi
	movl %esi, (%ecx, %edx, 8)
	movl 4(%eax, %edx, 8), %esi
	adcl 4(%ebx, %edx, 8), %esi
	movl %esi, 4(%ecx, %edx, 8)
	jo sniz_greska
	decl %edx
	jns sniz_petlja
	jmp sniz_kraj
sniz_greska:
	incl -4(%ebp)
sniz_kraj:
	movl -4(%ebp), %eax
	popl %esi
	popl %ebx
	movl %ebp, %esp
	popl %ebp
	ret
