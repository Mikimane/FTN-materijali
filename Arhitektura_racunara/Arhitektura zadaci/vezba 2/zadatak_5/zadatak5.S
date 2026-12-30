.section .data
	vrednost: .quad 1
	a: .long 9
	b: .quad 1
.section .text
.globl main
main:
	cmpl $2, a
	je  kraj
	movl vrednost, %eax
	movl vrednost+4, %edx
	addl b, %eax
	adcl b+4, %edx
	movl vrednost+4, %ebx
	movl vrednost, %ecx
	movl %ebx, b+4
	movl %ecx, b
	movl %edx, vrednost+4
	movl %eax, vrednost
	decl a
	jmp main
kraj:
	movl vrednost, %ecx
	movl vrednost+4, %edx
	movl $1, %eax
	movl $0, %ebx
	int $0x80
