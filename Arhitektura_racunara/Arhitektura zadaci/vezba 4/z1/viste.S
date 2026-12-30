.section .data
	poruka1: .ascii "Unesite ime i prezime: \0"
	poruka1_len = . - poruka1
	poruka2: .ascii "Vi ste: \0"
	poruka2_len = . - poruka2
	imeprezmax = 50
	imeprez: .fill 50,1,42
.section .text
.globl main
main:
	movl $4, %eax
	movl $1, %ebx
	movl $poruka1, %ecx
	movl $poruka1_len, %edx
	int $0x80
	
	movl $3, %eax
	movl $0, %ebx
	movl $imeprez, %ecx
	movl $imeprezmax, %edx
	int $0x80
	movl %eax, %esi 	#duzina unetog stringa
	movl $imeprez, %eax
petlja:
	cmpb $'a',(%eax)
	jb dalje
	cmpb $'z', (%eax)
	ja dalje
	addb $'A'-'a', (%eax)
dalje:
	incl %eax
	cmpb $10,(%eax)
	jne petlja
	
	movl $4, %eax
	movl $1, %ebx
	leal poruka2, %ecx
	movl $poruka2_len, %edx
	int $0x80
	
	movl $4, %eax
	movl $1, %ebx
	movl $imeprez, %ecx
	movl %esi, %edx
	int $0x80
kraj:
	movl $1, %eax
	movl $0, %ebx
	int $0x80

