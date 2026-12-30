.section .data
	niz: .long 5, 7, 6, 23, 9 ,10 , 11, 53, 22
	kraj_niza:
.section .text
.globl main
main:
	movl $(kraj_niza-niz)/4, %eax
	decl %eax
spoljna:
	cmpl $0, %eax
	je kraj
	
	movl $niz, %ebx
	movl %eax ,%ecx
unutrasnja:
	movl (%ebx), %edx
	movl 4(%ebx), %esi
	
	cmpl %esi, %edx
	jle dalje
	
	movl %esi, (%ebx)
	movl %edx, 4(%ebx)
dalje:
	addl $4, %ebx
	decl %ecx
	jne unutrasnja

	decl %eax
	jmp spoljna
kraj:
	movl $1, %eax
	movl $0, %ebx
	int $0x80
