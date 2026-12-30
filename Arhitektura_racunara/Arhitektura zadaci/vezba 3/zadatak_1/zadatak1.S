.section .data
	suma: .long 0
	ind1: .long 3
	ind2: .long 7
	niz: .long 5, 7, 6, 23, 9 ,10 , 11, 53, 22, 27, 4
.section .text
.globl main
main:
	movl ind2, %eax
	movl ind1, %esi
	movl suma, %ebx
petlja:
	incl %esi
	cmpl %esi+$1, %eax
	je kraj
	addl niz(,%esi,4), %ebx
	jmp petlja
kraj:
	movl %ebx, suma
	movl $1, %eax
	movl $0, %ebx
	int $0x80
