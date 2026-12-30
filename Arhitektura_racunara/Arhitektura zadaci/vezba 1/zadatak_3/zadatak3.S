.section .data
	vrednost: .long 1
.section .text
.globl main
main:
	movl $9, %eax
	movl $1, %ebx
petlja:
	cmpl $2, %eax
	je  kraj
	movl vrednost, %edx
	addl %ebx, vrednost
	movl %edx, %ebx
	decl %eax
	jmp petlja
kraj:
	movl vrednost, %ecx
	movl $1, %eax
	movl $0, %ebx
	int $0x80
