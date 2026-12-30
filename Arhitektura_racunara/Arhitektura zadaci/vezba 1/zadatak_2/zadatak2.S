.section .data
	proizvod: .long 0
.section .text
.globl main
main:
	movl $5, %eax
	movl $7, %ebx
	cmpl %eax, %ebx
	jae petlja
	xchgl %eax, %ebx
petlja:
	cmpl $0, %eax
	je  kraj
	addl %ebx, proizvod
	decl %eax
	jmp petlja
kraj:
	movl proizvod, %ecx
	movl $1, %eax
	movl $0, %ebx
	int $0x80
