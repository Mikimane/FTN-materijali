.section .data
	faktorijel: .long 0
	brojac: .long 0
	n: .long 5
.section .text
.globl main
main:
	movl n, %eax
	movl %eax, faktorijel
zamena:
	movl n, %ebx
	subl $1, %ebx
	movl %ebx, brojac
	jmp petlja
smanji:
	subl $1, brojac
	movl brojac, %ebx
	movl faktorijel, %eax
	movl %eax, n
petlja:
	cmpl $1, %ebx
	je  kraj
mnozenje:
	cmpl $1, %ebx
	je smanji
	movl n, %eax
	addl %eax, faktorijel
	decl %ebx
	jmp mnozenje
kraj:
	movl faktorijel, %ecx
	movl $1, %eax
	movl $0, %ebx
	int $0x80
