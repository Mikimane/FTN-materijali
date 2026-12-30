#autor: Imenko Prezimić INDEX pr1234-2022

.section .data
	ulaz_str: .ascii "Unesite string: \0"
	ulaz_len = . - ulaz_str
	max_str = 50
	str : .fill max_str, 1 ,42
	izlaz_str: .ascii "Izlazni kod: \0"
	izlaz_len = . - izlaz_str
.section .text
.globl main
main:
	movl $4, %eax
	movl $1, %ebx
	movl $ulaz_str, %ecx
	movl $ulaz_len, %edx
	int $0x80
	
	movl $3, %eax
	movl $0, %ebx
	movl $str, %ecx
	movl $max_str, %edx
	int $0x80
	
	movl $0, %esi
petlja:
	movb 1(%ecx) , %dl
	cmpb $10, %dl
	je kraj
	cmpb $'a', (%ecx)
	jb ne_broji
	cmpb $'z', (%ecx)
	ja ne_broji
	cmpb $'a', %dl
	jb ne_broji
	cmpb $'z', %dl
	ja ne_broji
	incl %esi
ne_broji:
	incl %ecx
	jmp petlja
kraj:
	movl $4, %eax
	movl $1, %ebx
	movl $izlaz_str, %ecx
	movl $izlaz_len, %edx
	
	movl $1, %eax
	movl %esi, %ebx
	int $0x80
	
	
