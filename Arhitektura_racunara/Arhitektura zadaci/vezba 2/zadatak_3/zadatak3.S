.section .data
	a: .quad 0x0000000200000005
	b: .quad 4
	greska: .byte 0
	proizvod: .quad 0
.section .text
.globl main
main:
	movl a,%eax
	movl a+4,%edx
petlja:
	cmpl $0, b
	jne sabiranje
	cmpl $0, b+4
	je kraj
sabiranje:
	addl %eax, proizvod
	adcl %edx, proizvod+4
	jc prekoracenje
	subl $1, b
	sbbl $0, b+4
	jmp petlja
prekoracenje:
	movb $1, greska
kraj:
	movl $1, %eax
	movl $0, %ebx
	int $0x80
