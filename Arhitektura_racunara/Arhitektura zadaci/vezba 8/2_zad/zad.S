.section .data
	greska: .byte 0
	negativan: .byte 0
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
	movl $0, negativan
provera_plus:
	cmpb $'+', (%esi)
	jne provera_minus
	incl %esi
	jmp dec_cifra
provera_minus:
	cmpb $'-', (%esi)
	jne dec_cifra
	incl %esi
	incb negativan
dec_cifra:
	movb (%esi), %bl
	andb %bl, %bl
	jz kraj_dec
	subb $'0', %bl
	jc povecaj
	cmpb $7, %bl
	ja povecaj
	imull %ecx
	jo povecaj2
	
	cmpb $1, negativan
	je oduzmi
	
	addl %ebx, %eax
	jo povecaj2
	jmp nastavi
oduzmi:
	subl %ebx, %eax
	jo povecaj2
nastavi:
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
	
