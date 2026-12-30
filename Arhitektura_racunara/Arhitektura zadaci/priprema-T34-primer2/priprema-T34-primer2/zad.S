# autor: Imenko Prezimić INDEX ra1234-2018
# unsigned int setOnes(unsigned int numOnes, unsigned int start)
.section .data
.section .text
.globl setOnes
setOnes:
	pushl %ebp
	movl %esp, %ebp
	
	pushl %ebx
	movl 8(%ebp), %eax # broj jedinica
	movl $0, %ebx
	movl $1, %edx
postavi_jedinice:
	cmpl $0, %eax
	je dole
	orl %edx, %ebx
	shll %edx
	decl %eax
	jmp postavi_jedinice
dole:
	movl %ebx, %eax
	movl $0, %ecx
	addl 12(%ebp), %ecx
	shlw %cl, %ax
	
	movl %eax, %edx
	
	movl $16, %ecx
	subl 8(%ebp), %ecx
	shll %cl, %ebx
	
	movl $16, %ecx
	subl 8(%ebp), %ecx
	
	shll %cl, %ebx
	
	movl 8(%ebp), %ecx
	shll %cl, %ebx
	
	movl 12(%ebp), %ecx
	rorl %cl, %ebx
	
	movl %ebx, %edx

	orl %edx, %eax
kraj:
	popl %ebx

	movl %ebp, %esp
	popl %ebp
	ret
	
	
	
