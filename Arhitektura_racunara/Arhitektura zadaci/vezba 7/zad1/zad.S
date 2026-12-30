.section .data
.section .text
.globl inter_to_oct_str
inter_to_oct_str:
	pushl %ebp
	movl %esp, %ebp
	pushl %ebx
	pushl %esi
	movl 8(%ebp), %eax
	movl 12(%ebp), %ebx
	movl 16(%ebp), %esi
	movl $8, %edi
	cmpl $2, %esi
	movl $1, %ecx
	jb greska
petlja:
	cmpl %ecx, %esi
	je greska
	xorl %edx, %edx
	divl %edi
	addb $'0', %dl
	movb %dl, (%ebx)
	incl %ebx
	incl %ecx
	andl %eax, %eax
	jnz petlja
	movb $0, (%ebx)
	decl %ebx
	movl 12(%ebp), %ecx
obrni:
	cmpb %ecx, %ebx
	jbe kraj
	movb (%ecx), %dl
	movb (%ebx), %dh
	movb %dl , (%ebx)
	movb %dh , (%ecx)
	incl %ecx
	decl %ebx
	jmp obrni
greska:
	movl $1, %eax
kraj:
	popl %esi
	popl %ebx
	movl %ebp, %esp
	popl %ebp
	ret
	
