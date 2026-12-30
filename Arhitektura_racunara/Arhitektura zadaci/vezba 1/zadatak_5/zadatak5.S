.section .data
	rezultat: .long 0
.section .text
.globl main
main:
	movl $28, %eax
	movl $13, %ebx
petlja:
	cmpl %eax, %ebx
	ja  kraj
	subl %ebx, %eax
	incl rezultat
	jmp petlja
kraj:
	movl rezultat, %ecx
	movl $1, %eax
	movl $0, %ebx
	int $0x80
