# Student: 
.section .data
    	poruka_unos: .ascii "Unesite namirnice:\n"
    	poruka_unos_len = . - poruka_unos
    	poruka_greska: .ascii "Pogresna oznaka makro-nutrijenta.\n"
    	poruka_greska_len = . - poruka_greska
    	poruka_kalorije: .ascii "Ukupno kalorija: "
    	poruka_kalorije_len = . - poruka_kalorije
    	poruka_p: .ascii "Protein: "
    	poruka_p_len = . - poruka_p
    	poruka_c: .ascii "Ugljenih-hidrati: "
    	poruka_c_len = . - poruka_c
    	poruka_f: .ascii "Masti: "
    	poruka_f_len = . - poruka_f
    	MAX_LEN = 1000
    	namirnice: .fill MAX_LEN, 1, 42
    	kod_greske: .byte 0
    	proteini: .long 0
    	ugljeni_hidrati: .long 0
    	masti: .long 0
    	kalorije: .long 0
    	kalorije_str: .fill 10, 1, 42
    	masti_str: .fill 10, 1, 42
    	ugljeni_str: .fill 10, 1, 42
    	proteini_str: .fill 10, 1, 42
    	kalorije_len: .long 0
    	proteini_len: .long 0
    	masti_len: .long 0
    	ugljeni_len: .long 0
.section .text
.globl main
main:
	movl $4, %eax
	movl $1, %ebx
	leal poruka_unos, %ecx
	movl $poruka_unos_len, %edx
	int $0x80
	
	movl $3, %eax
	movl $0, %ebx
	leal namirnice, %ecx
	movl $MAX_LEN, %edx
	int $0x80
	
	movl $namirnice, %esi
	movl $0, %eax
	
pripremi:
	cmpb $':', (%esi)
	je konverzija_p
	incl %esi
	jmp pripremi
	
konverzija_p:
	addl %eax, masti
	incl %esi
	incl %esi
	cmpb $'P', (%esi)
	jne greska
	incl %esi
	incl %esi
	movl $10, %ecx
	movl $0, %eax
	movl $0, %ebx
	
konverzija_p_broja:
	cmpb $' ',(%esi)
	je konverzija_c
	cmpb $'0', (%esi)
	jb greska
	cmpb $'9', (%esi)
	ja greska
	
	movb (%esi), %bl
	subb $'0', %bl
	mull %ecx
	jc greska
	addl %ebx, %eax
	incl %esi
	jmp konverzija_p_broja

konverzija_c:
	addl %eax, proteini
	incl %esi
	cmpb $'C', (%esi)
	jne greska
	incl %esi
	incl %esi
	movl $10, %ecx
	movl $0, %eax
	movl $0, %ebx
	
konverzija_c_broja:
	cmpb $' ',(%esi)
	je konverzija_f
	cmpb $'0', (%esi)
	jb greska
	cmpb $'9', (%esi)
	ja greska
	
	movb (%esi), %bl
	subb $'0', %bl
	mull %ecx
	jc greska
	addl %ebx, %eax
	incl %esi
	jmp konverzija_c_broja
	
konverzija_f:
	addl %eax, ugljeni_hidrati
	incl %esi
	cmpb $'F', (%esi)
	jne greska
	incl %esi
	incl %esi
	movl $10, %ecx
	movl $0, %eax
	movl $0, %ebx
	
konverzija_f_broja:
	cmpb $',',(%esi)
	je pripremi
	cmpb $10, (%esi)
	je racunaj
	cmpb $'0', (%esi)
	jb greska
	cmpb $'9', (%esi)
	ja greska
	
	movb (%esi), %bl
	subb $'0', %bl
	mull %ecx
	jc greska
	addl %ebx, %eax
	incl %esi
	jmp konverzija_f_broja
	
racunaj:
	addl %eax, masti
	movb $0, kod_greske
	movl proteini, %eax
	movl $4, %ebx
	mull %ebx
	addl %eax, kalorije
	movl ugljeni_hidrati, %eax
	mull %ebx
	addl %eax, kalorije
	movl masti, %eax
	movl $9, %ebx
	mull %ebx
	addl %eax, kalorije
	
	
ispisi_kalorije:
	movl $4, %eax
	movl $1, %ebx
	leal poruka_kalorije, %ecx
	movl $poruka_kalorije_len, %edx
	int $0x80
	
	pushl kalorije
	pushl $kalorije_str
	call dec_to_str
	addl $8, %esp
	movl %eax, kalorije_len
	
	
	movl $4, %eax
	movl $1, %ebx
	leal kalorije_str, %ecx
	movl kalorije_len, %edx
	int $0x80
	
ispisi_proteine:
	movl $4, %eax
	movl $1, %ebx
	leal poruka_p, %ecx
	movl $poruka_p_len, %edx
	int $0x80
	
	pushl proteini
	pushl $proteini_str
	call dec_to_strg
	addl $8, %esp
	movl %eax, proteini_len
	
	
	movl $4, %eax
	movl $1, %ebx
	leal proteini_str, %ecx
	movl proteini_len, %edx
	int $0x80
	
ispisi_ugljeni:
	movl $4, %eax
	movl $1, %ebx
	leal poruka_c, %ecx
	movl $poruka_c_len, %edx
	int $0x80
	
	pushl ugljeni_hidrati
	pushl $ugljeni_str
	call dec_to_strg
	addl $8, %esp
	movl %eax, ugljeni_len
	
	
	movl $4, %eax
	movl $1, %ebx
	leal ugljeni_str, %ecx
	movl ugljeni_len, %edx
	int $0x80
	
ispisi_masti:
	movl $4, %eax
	movl $1, %ebx
	leal poruka_f, %ecx
	movl $poruka_f_len, %edx
	int $0x80
	
	pushl masti
	pushl $masti_str
	call dec_to_strg
	addl $8, %esp
	movl %eax, masti_len
	
	
	movl $4, %eax
	movl $1, %ebx
	leal masti_str, %ecx
	movl masti_len, %edx
	int $0x80
	jmp kraj
	
greska:
	movl $4, %eax
	movl $1, %ebx
	leal poruka_greska, %ecx
	movl $poruka_greska_len, %edx
	int $0x80
	
	movl $1, %edi
	movl %edi, kod_greske
	jmp kraj
kraj:
	movl $1, %eax
	movzbl kod_greske, %ebx
	int $0x80
	
.globl dec_to_str
dec_to_str:
	pushl %ebp
	movl %esp, %ebp
	pushl %edi
	pushl %ebx
	pushl %esi
	movl 12(%ebp), %eax
	movl 8(%ebp), %edi
	movl $10, %ebx
	xorl %ecx, %ecx
dec_cifra:
	xorl %edx, %edx
	divl %ebx
	addb $'0', %dl
	movb %dl, (%edi)
	incl %edi
	incl %ecx
	andl %eax, %eax
	jnz dec_cifra
	movl $10, (%edi)
	incl %edi
	incl %ecx
	movb $0, (%edi)
	decl %edi
	decl %edi
	movl 8(%ebp), %esi
obrni:
	cmpl %edi, %esi
	jae kraj1
	movb (%esi), %ah
	movb (%edi), %al
	movb %ah, (%edi)
	movb %al, (%esi)
	decl %edi
	incl %esi
	jmp obrni

kraj1:
	movl %ecx, %eax
	popl %esi
	popl %ebx
	popl %edi
	movl %ebp, %esp
	popl %ebp
	ret
	
.globl dec_to_strg
dec_to_strg:
	pushl %ebp
	movl %esp, %ebp
	pushl %edi
	pushl %ebx
	pushl %esi
	movl 12(%ebp), %eax
	movl 8(%ebp), %edi
	movl $10, %ebx
	xorl %ecx, %ecx
dec_cifrag:
	xorl %edx, %edx
	divl %ebx
	addb $'0', %dl
	movb %dl, (%edi)
	incl %edi
	incl %ecx
	andl %eax, %eax
	jnz dec_cifrag
	movb $'g', (%edi)
	incl %edi
	incl %ecx
	movl $10, (%edi)
	incl %edi
	incl %ecx
	movb $0, (%edi)
	decl %edi
	decl %edi
	decl %edi
	movl 8(%ebp), %esi
obrnig:
	cmpl %edi, %esi
	jae kraj1g
	movb (%esi), %ah
	movb (%edi), %al
	movb %ah, (%edi)
	movb %al, (%esi)
	decl %edi
	incl %esi
	jmp obrnig

kraj1g:
	movl %ecx, %eax
	popl %esi
	popl %ebx
	popl %edi
	movl %ebp, %esp
	popl %ebp
	ret
