.section .data
	poruka: .ascii "Unesite string:\0"
	poruka_len = . - poruka
	nijep:  .ascii "String nije palindrom.\n\0"
	nijep_len = . - nijep
	jestep: .ascii "String je palindrom.\n\0"
	jestep_len = . - jestep
	unos:   .fill 50,1,42
	maxunos = 50
.section .text
.globl main
main:
	movl $4, %eax
	movl $1, %ebx
	movl $poruka, %ecx
	movl $poruka_len, %edx
	int $0x80
	
	movl $3, %eax
	movl $0, %ebx
	movl $unos, %ecx
	movl $maxunos, %edx
	int $0x80
	movl %eax, %esi
	decl %esi
	decl %esi
	movl $unos, %eax
	leal unos(,%esi,1), %edx
palindrom:
	cmpl %eax, %edx
	jbe ispisij
	movb (%edx), %bl
	cmpb (%eax), %bl
	jne ispisin
	incl %eax
	decl %edx
	jmp palindrom
ispisij:
	movl $4, %eax
	movl $1, %ebx
	movl $jestep, %ecx
	movl $jestep_len, %edx
	int $0x80
	jmp kraj
ispisin:
	movl $4, %eax
	movl $1, %ebx
	movl $nijep, %ecx
	movl $nijep_len, %edx
	int $0x80
	jmp kraj1
kraj:
	movl $1, %eax
	movl $0, %ebx
	int $0x80
kraj1:
	movl $1, %eax
	movl $1, %ebx
	int $0x80

