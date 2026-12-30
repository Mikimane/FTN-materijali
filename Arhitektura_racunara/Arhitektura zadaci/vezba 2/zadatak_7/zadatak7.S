.section .data
	rezultat: .long 0
	ostatak: .quad 0
	a: .quad 28
	b: .quad 13
.section .text
.globl main
main:
	movl a, %edx
	movl b, %ecx
	movl a+4, %eax
	movl b+4, %ebx
petlja:
	subl %ecx, a
	sbbl %ebx,a+4
	incl rezultat
	
	movl a+4,%eax
	cmpl b+4,%eax
	jb kraj
	ja petlja
	
	movl a,%edx
	cmpl b, %edx
	
	jae petlja
kraj:
	movl a,%eax
	movl %eax, ostatak
	movl a+4, %eax
    	movl %eax, ostatak+4
	
	movl $1, %eax
	movl $0, %ebx
	int $0x80
