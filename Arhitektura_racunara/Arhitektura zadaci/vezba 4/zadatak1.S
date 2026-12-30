.section .data
	string: .ascii "    Veljko Kostic   \0"
.section .text
.globl main
main:
	movl $string, %eax
petlja:
	cmpl $0, (%eax)
	je razmacik
	incl %eax
	jmp petlja
razmacik:
	cmpl $' ',-1(%eax)
	jne izbacik
	decl %eax
	jmp razmacik
izbacik:
	movb $0, (%eax)
razmacip:
	movl $string, %eax
	cmpl $' ', (%eax)
	jne kraj
izbacip:
	cmpl $0, (%eax)
	je razmacip
	movb 1(%eax), %bl
	movb %bl, (%eax)
	incl %eax
	jmp izbacip
	
kraj:
	movl $1, %eax
	movl $0, %ebx
	int $0x80
