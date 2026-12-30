.section .data
	zbir: .long 0
.section .text
.globl main
main:
	movl $7, %eax
petlja:
	cmpl $0, %eax
	je  kraj
	addl %eax, zbir
	decl %eax
	jmp petlja
kraj:
	movl zbir, %ecx
	movl $1, %eax
	movl $0, %ebx
	int $0x80
