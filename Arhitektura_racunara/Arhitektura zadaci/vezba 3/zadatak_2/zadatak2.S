.section .data
	min: .long 9999
	max: .long 0
	niz: .long 5, 7, 6, 23, 9 ,10 , 11, 53, 22
	kraj_niza:
.section .text
.globl main
main:
	movl $(kraj_niza-niz)/4, %eax
	movl $niz, %ebx
	movl max, %ecx
	movl min, %edx
petlja:
	cmpl $kraj_niza, %ebx
	je kraj
	cmpl (%ebx), %ecx
	jl zameni_max
manji:
	cmpl (%ebx), %edx
	jg zameni_min
	addl $4, %ebx
	jmp petlja
zameni_max:
	movl (%ebx), %ecx
	jmp manji
zameni_min:
	movl (%ebx), %edx
	addl $4, %ebx
	jmp petlja
kraj:
	movl %ecx, max
	movl %edx,min 
	movl $1, %eax
	movl $0, %ebx
	int $0x80
