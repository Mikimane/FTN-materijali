.section .data
.section .text
.globl inter_to_oct_str
inter_to_oct_str:
	pushl %ebp
	movl %esp, %ebp
	pushl %ebx
	pushl %esi
	pushl %edi
	movl 8(%ebp), %eax
	movl 12(%ebp), %ebx
	movl 16(%ebp), %esi
	movl $8, %edi
	movl $1, %ecx
	cmpl $2, %esi
	jb greska
	cmpl $0, %eax
	jge petlja
upisi_minus:
	movb $'-', (%ebx)
	incl %ebx
	incl %ecx
	negl %eax
petlja:
	cmpl %esi, %ecx
	jae greska
	xorl %edx, %edx
	divl %edi
	addb $'0', %dl
	movb %dl, (%ebx)
	incl %ebx
	incl %ecx
	testl %eax, %eax
	jnz petlja
	movb $0, (%ebx)
	decl %ebx
proveri_znak:
	movl 12(%ebp), %ecx
	cmpb $'-', (%ecx)
	jne obrni
	incl %ecx
obrni:
	cmpl %ecx, %ebx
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
	jmp kraj
kraj:
	popl %edi
	popl %esi
	popl %ebx
	movl %ebp, %esp
	popl %ebp
	ret
	
