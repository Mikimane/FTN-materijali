.section .data
	a: .quad 0x8000
	b: .long 0x8001, 1
	greska: .long 0
.section .text
.globl main
main:
	movl a,%eax
	movl b,%ebx
	movl a+4,%ecx
	movl b+4,%edx
	cmpl %ecx,%edx
	jb manji
	ja veci
	cmpl %eax,%ebx
	jb manji
	ja veci
	jmp kraj
manji:
	movl $1, greska
	jmp kraj
veci:
	movl $-1, greska
kraj:
	movl greska, %eax
	movl $1, %eax
	movl $0, %ebx
	int $0x80
