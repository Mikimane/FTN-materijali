# autor: Imenko Prezimić INDEX sv1234-2023
.section .data
	niz: .fill 50,1,42
	niz_len = . - niz
	poruka: .ascii "Unesite niz: \0"
	poruka_len = . - poruka
	ispis1: .ascii "Iste su aritmeticke sredine pozitivnih i negativnih brojeva!\n"
	ispis1_len = . - ispis1
	ispis2: .ascii "Veca je aritmeticka sredina negativnih brojeva!\n"
	ispis2_len = . - ispis2
	ispis3: .ascii "Veca je aritmeticka sredina pozitivnih brojeva!\n"
	ispis3_len = . - ispis3
	ispis4: .ascii "Prekoracenje!\n"
	ispis4_len = . - ispis4
	ispis5: .ascii "Neodgovarajuci operand!\n"
	ispis5_len = . - ispis5
	rezultat: .ascii "Rezultat greske je: "
	rezultat_len = . - rezultat
	poz: .long 0
	neg: .long 0
	neg_count: .long 0
	poz_count: .long 0
	poz_as: .long 0
	neg_as: .long 0
	znak: .byte 0
	kod_greske: .ascii "0\n"
	kod_greske_len = . - kod_greske
.section .text
.globl main
main:
	movl $4, %eax
	movl $1, %ebx
	leal poruka, %ecx
	movl $poruka_len, %edx
	int $0x80
	
	movl $3, %eax
	movl $0, %ebx
	leal niz, %ecx
	movl $niz_len, %edx
	int $0x80
	
	movl $niz, %esi
	movl $0, neg_as
	movl $0, poz_as
	movl $0, neg_count
	movl $0, poz_count
	
	
priprema_za_konvertovanje:
	
	movl $0, %eax
	movl $10, %ecx
	movl $0, %ebx
	movb $0, znak
	
	cmpb $'+', (%esi)
	je preskoci
	cmpb $'-', (%esi)
	jne konverzija
	movb $1, znak
	
preskoci:

	incl %esi
	
konverzija:

	cmpb $10, (%esi)
	je kraj_konv
	cmpb $' ', (%esi)
	je kraj_konv
	cmpb $'0', (%esi)
	jb greska
	cmpb $'9', (%esi)
	ja greska
	movb (%esi), %bl
	mull %ecx
	jc prekoracenje
	subb $'0', %bl
	addl %ebx, %eax
	incl %esi
	jmp konverzija
	
greska:

	movl $4, %eax
	movl $1, %ebx
	leal ispis5, %ecx
	movl $ispis5_len, %edx
	int $0x80
	
	movl $kod_greske, %edi
	movl $'2', (%edi)
	jmp kraj
	
kraj_konv:

	cmpb $0, znak
	je pozit
	
	addl %eax, neg
	incl neg_count
	jmp sledeci_broj
	
pozit:

	addl %eax, poz
	incl poz_count
	jmp sledeci_broj
		
sledeci_broj:

	cmpb $10, (%esi)
	je aritmeticka_sredina
	incl %esi
	jmp priprema_za_konvertovanje
	
aritmeticka_sredina:

	movl $kod_greske, %edi
	movl $'0', (%edi)
	
	movl poz, %eax
	xorl %edx, %edx
	divl poz_count
	movl %eax, poz_as
	
	movl neg, %eax
	xorl %edx, %edx
	divl neg_count
	
	cmpl %eax, poz_as
	je jednaki
	ja pozitivni
	jb negativni
	
jednaki:

	movl $4, %eax
	movl $1, %ebx
	leal ispis1, %ecx
	movl $ispis1_len, %edx
	int $0x80
	jmp kraj
	
negativni:

	movl $4, %eax
	movl $1, %ebx
	leal ispis2, %ecx
	movl $ispis2_len, %edx
	int $0x80
	jmp kraj
	
pozitivni:

	movl $4, %eax
	movl $1, %ebx
	leal ispis3, %ecx
	movl $ispis3_len, %edx
	int $0x80
	jmp kraj
	
prekoracenje:

	movl $4, %eax
	movl $1, %ebx
	leal ispis4, %ecx
	movl $ispis4_len, %edx
	int $0x80
	
	movl $kod_greske, %edi
	movl $'1', (%edi)
	jmp kraj
	
kraj:
	movl $4, %eax
	movl $1, %ebx
	leal rezultat, %ecx
	movl $rezultat_len, %edx
	int $0x80
	
	movl $4, %eax
	movl $1, %ebx
	leal kod_greske, %ecx
	movl $kod_greske_len, %edx
	int $0x80
	
	movl $1, %eax
	movl $0, %ebx
	int $0x80
	
	
	
