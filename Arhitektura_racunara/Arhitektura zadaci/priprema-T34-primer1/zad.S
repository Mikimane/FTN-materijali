# autor: Imenko Prezimić INDEX ra1234-2023
# int prebrojNajviseUzastopnih(unsigned long long* vrednost)
.section .data
.section .text
.globl prebrojNajviseUzastopnih
prebrojNajviseUzastopnih:
	pushl %ebp
	movl %esp, %ebp
	movl $0, %ebx
	movl $0, %esi
	pushl %esi 
	pushl %ebx
	pushl %edi
	movl 8(%ebp), %ecx
	movl (%ecx), %edx
	movl $1, %edi
petlja1:
	testl %edi, %edx
	jnz nije_nula1
	incl %esi
	jmp sledeci1
nije_nula1:
	cmpl %ebx, %esi
	jb reset1
	movl %esi, %ebx
reset1:
	movl $0, %esi
sledeci1:
	shll $1, %edi
	jnz petlja1
	
	movl 4(%ecx), %edx
	movl $1, %edi
petlja2:
	testl %edi, %edx
	jnz nije_nula2
	incl %esi
	jmp sledeci2
nije_nula2:
	cmpl %ebx, %esi
	jb reset2
	movl %esi, %ebx
reset2:
	movl $0, %esi
sledeci2:
	shll $1, %edi
	jnz petlja2
	
	cmpl %ebx, %esi
	jb kraj
	movl %esi, %ebx
kraj:
	movl %ebx, %eax
	popl %edi
	popl %ebx
	popl %esi
	movl %ebp, %esp
	popl %ebp
	ret
