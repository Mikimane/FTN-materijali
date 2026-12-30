.section .data
	greska: .byte 0
.section .text
.globl oct_str_to_inter
oct_str_to_inter:
	pushl %ebp
	movl %esp, %ebp
	pushl %ebx
	pushl %ecx
	movl 8(%ebp), %esi
	movl 12(%ebp), %edi
	xorl %eax, %eax
	xorl %ebx, %ebx
	movb $0, greska
	movl $8, %ecx
	cmpb $0, (%esi)
	je povecaj
	movl $0, %edx
	cmpb $'\n', (%esi)
	je povecaj
dec_cifra:
	movb (%esi), %bl
	andb %bl, %bl
	jz kraj_dec
	subb $'0', %bl
	jc povecaj
	cmpb $7, %bl
	ja povecaj
	mull %ecx
	testl %edx, %edx
	jnz povecaj2
	addl %ebx, %eax
	jc povecaj2
	cmpl $0, %eax
	je povecaj
	incl %esi
	jmp dec_cifra
povecaj:
	movl $1, %eax
	movb %al, greska
	jmp kraj_dec
povecaj2:
	movl $2, %eax
	movb %al, greska
kraj_dec:
	movb greska, %bl
	movl %ebx, (%edi)
	popl %ecx
	popl %ebx
	movl %ebp, %esp
	popl %ebp
	ret
	
