.section .data
.section .text
.globl inter_to_oct_str_float
inter_to_oct_str_float:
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
	cmpl $4, %esi
	jb greska
priprema:
	movb $'0', (%ebx)
	incl %ebx
	movb $'.', (%ebx)
	incl %ebx
	incl %ecx
	incl %ecx
petlja:
	leal 1(%ecx), %edx
	cmpl %esi, %edx
	ja kraj_stringa
	xorl %edx, %edx
	mull %edi
	movl $100000000, %edi
	divl %edi
	addb $'0', %al
	movb %al, (%ebx)
	incl %ebx
	incl %ecx
	movl $8, %edi
	movl %edx, %eax
	testl %eax, %eax
	jnz petlja
kraj_stringa:
	movb $0, (%ebx)
	xorl %eax, %eax
	jmp kraj
	jmp kraj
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
	
