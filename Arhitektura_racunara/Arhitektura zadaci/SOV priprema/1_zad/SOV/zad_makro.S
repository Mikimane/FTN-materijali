.macro ispis_poruke poruka,poruka_len
	movl $4, %eax
	movl $1, %ebx
	leal \poruka, %ecx
	movl $\poruka_len, %edx
	int $0x80
.endm
.macro unos prom,prom_len
	movl $3, %eax
	movl $0, %ebx
	leal \prom, %ecx
	movl $\prom_len, %edx
	int $0x80
.endm
.section .data
	unet_niz: .ascii "Unesite niz: "
	unet_niz_len = . - unet_niz
	jednaki_msg: .ascii "Iste su aritmeticke sredine pozitivnih i negativnih brojeva!\n"
	jednaki_msg_len = . - jednaki_msg
	veci_pozitivni_msg: .ascii "Veca je aritmeticka sredina pozitivnih brojeva!\n"
	veci_pozitivni_msg_len = . - veci_pozitivni_msg
	veci_negativni_msg: .ascii "Veca je aritmeticka sredina negativnih brojeva!\n"
	veci_negativni_msg_len = . - veci_negativni_msg
	greska_msg: .ascii "Rezultat greske je: "
	greska_msg_len = . - greska_msg
	prek_msg: .ascii "Prekoracenje!\n"
	prek_msg_len = . - prek_msg
	oper_msg: .ascii "Neodgovarajuci operand!\n"
	oper_msg_len = . - oper_msg
	niz: .fill 50,1,42
	niz_len = . - niz
	pozitivni: .long 0
	negativni: .long 0
	pozitivni_count: .long 0
	negativni_count: .long 0
	poz_as: .long 0
	neg_as: .long 0
	znak: .byte 0
	kod_greske: .ascii "0\n"
	kod_greske_len = . - kod_greske
	
.section .text
.globl main
main:
	ispis_poruke unet_niz, unet_niz_len
	
	unos niz, niz_len
	
	movl $niz, %esi
	movb $0, znak
	movl $10, %ecx
	xorl %ebx, %ebx
	
priprema_za_konv:
	movl $0, %eax
	movl $0, %ebx
	movl $10, %eax
	movl $0, znak
	cmpb $'+', (%esi)
	je preskoci
	cmpb $'-', (%esi)
	jne konverzija
	movb $1, znak
	incl %esi
	jmp konverzija
	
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
	movl $kod_greske, %edi
	movb $'2', (%edi)
	
	ispis_poruke oper_msg,oper_msg_len
	jmp kraj
	
prekoracenje:
	movl $kod_greske, %edi
	movb $'1', (%edi)
	
	ispis_poruke prek_msg,prek_msg_len
	jmp kraj

kraj_konv:
	cmpb $0, znak
	je pozitiv
	
	addl %eax, negativni
	incl negativni_count
	jmp sledeci_broj
	
pozitiv:
	addl %eax, pozitivni
	incl pozitivni_count
	jmp sledeci_broj
	
sledeci_broj:
	cmpb $10, (%esi)
	je priprema_za_arit
	incl %esi
	jne priprema_za_konv
	
priprema_za_arit:
	movl $kod_greske, %edi
	movb $'0', (%edi)

	xorl %edx, %edx
	movl pozitivni, %eax
	movl pozitivni_count, %ecx
	divl %ecx
	movl %eax, poz_as
	
	xorl %edx, %edx
	movl negativni, %eax
	movl negativni_count, %ecx
	divl %ecx
	movl %eax, neg_as
	
	cmpl %eax, poz_as
	je jednaki
	ja veci_pozitivni
	jb veci_negativni
	
jednaki:
	ispis_poruke jednaki_msg, jednaki_msg_len
	jmp kraj
	
veci_pozitivni:
	ispis_poruke veci_pozitivni_msg,veci_pozitivni_msg_len
	jmp kraj
	
veci_negativni:
	ispis_poruke veci_negativni_msg,veci_negativni_msg_len
	jmp kraj
		
kraj:
	ispis_poruke greska_msg, greska_msg_len
	
	ispis_poruke kod_greske, kod_greske_len
	
	movl $1, %eax
	movl $0, %ebx
	int $0x80
	
	
	
