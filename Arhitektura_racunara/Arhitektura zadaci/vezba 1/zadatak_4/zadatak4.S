.section .data
	faktorijel: .long 0
	brojac: .long 0
.section .text
.globl main
main:
	movl $5, %eax
	movl %eax, faktorijel
zamena:
	movl %eax, %ebx
	subl $1, %ebx
	movl %ebx, brojac
	jmp petlja
smanji:
	subl $1, brojac
	movl brojac, %ebx
	movl faktorijel, %eax
petlja:
	cmpl $1, %ebx
	je  kraj
mnozenje:
	cmpl $1, %ebx
	je smanji
	addl %eax, faktorijel
	decl %ebx
	jmp mnozenje
kraj:
	movl faktorijel, %ecx
	movl $1, %eax
	movl $0, %ebx
	int $0x80
