.section .data
	vrednost: .long 1
	a: .long 9
	b: .long 1
.section .text
.globl main
main:
	cmpl $2, a
	je  kraj
	movl vrednost, %edx
	addl b, %edx
	movl vrednost, %ebx
	movl %ebx, b
	movl %edx, vrednost
	decl a
	jmp main
kraj:
	movl vrednost, %ecx
	movl $1, %eax
	movl $0, %ebx
	int $0x80
