#Autor: Imenko Prezimic SV1234-2025
.macro ispis_poruke poruka,poruka_len
    movl $4, %eax
    movl $1, %ebx
    leal \poruka, %ecx
    movl $\poruka_len, %edx
    int $0x80
.endm
.macro unos unos_prom, unos_len
    movl $3, %eax
    movl $0, %ebx
    leal \unos_prom, %ecx
    movl $\unos_len, %edx
    int $0x80
.endm
.macro ispis_prom poruka, poruka_len
    movl $4, %eax
    movl $1, %ebx
    leal \poruka, %ecx
    movl \poruka_len, %edx     
    int $0x80
.endm
.section .data

	valid_pin: .ascii "4321"
	valid_pin_len = . - valid_pin
	pin_msg: .ascii "Enter pin: "
	pin_msg_len = . - pin_msg
	wrong_pin_msg: .ascii "Wrong pin\n"
	wrong_pin_msg_len = . - wrong_pin_msg
	card_blocked_msg: .ascii "Card blocked\n"
	card_blocked_msg_len = . - card_blocked_msg
	
	pin_ok_msg: .ascii "Pin ok\n"
	pin_ok_msg_len = . - pin_ok_msg
	initial_msg: .ascii "Initial balance: "
	initial_msg_len = . - initial_msg
	
	transaction_num_msg: .ascii "Number of transactions: "
	transaction_num_msg_len = . - transaction_num_msg 
	transactions_msg: .ascii "Transactions: \n"
	transactions_msg_len = . - transactions_msg
	
	final_msg: .ascii "\nFinal balance: "
	final_msg_len = . - final_msg
	min_msg: .ascii "Min balance: "
	min_msg_len = . - min_msg
	
	pin: .fill 6,1,42
	greska: .long 0
	greska_br: .long 0
	stanje: .fill 12, 1, 42
	broj_tran: .fill 12,1,42
	stanje_br: .long 0
	broj_tran_br: .long 0
	transakcija_str: .fill 12,1,42
	transakcija_br: .long 0
	min: .long 0
	final_str: .fill 12,1,42
	min_str: .fill 12,1,42
	final_str_len : .long 0
	min_str_len : .long 0
	
	novi_red: .ascii "\n"
.section .text
.globl main
main:
	
	movl $0, %esi
	movl $0, greska_br
petlja_provere:
    cmpl $3, %esi
    je kraj_unosa
    
    ispis_poruke pin_msg,pin_msg_len
    unos pin, 6
    pushl $valid_pin
    pushl $pin
    call check_pin
    addl $8, %esp
    
    cmpl $0, %eax
    je pin_ok
    ispis_poruke wrong_pin_msg, wrong_pin_msg_len
    incl %esi
    jmp petlja_provere
	
pin_ok:
    
    ispis_poruke pin_ok_msg, pin_ok_msg_len
    jmp na_stanju

kraj_unosa:
    ispis_poruke card_blocked_msg, card_blocked_msg_len
    movl $1, greska_br
    jmp izlaz

na_stanju:
    ispis_poruke initial_msg, initial_msg_len
    unos stanje, 12
    
    pushl $stanje
    call str_to_num
    addl $4, %esp
    movl %eax, stanje_br
    
    ispis_poruke transaction_num_msg, transaction_num_msg_len
    unos broj_tran, 12
    
    pushl $broj_tran
    call str_to_num
    addl $4, %esp
    movl %eax, broj_tran_br
    
    movl broj_tran_br, %edi
    movl stanje_br, %eax
    movl %eax, min 
    
    movl broj_tran_br, %edi
    cmpl $0, %edi
    je kraj_ispis
    ispis_poruke transactions_msg, transactions_msg_len
unos_transakcije:
    cmpl $0, %edi
    je kraj_ispis
    unos transakcija_str, 12
    
    pushl $transakcija_str
    call str_to_num
    addl $4, %esp
    movl %eax, transakcija_br
    
    movl transakcija_br, %eax
    addl %eax, stanje_br
    movl stanje_br, %eax
    cmpl $0, %eax
    jl negativno
    decl %edi
    cmpl min, %eax
    jg unos_transakcije
    movl %eax, min
    jmp unos_transakcije
    
negativno:
    negl transakcija_br
    movl transakcija_br, %eax
    addl %eax, stanje_br
    decl %edi
    jmp unos_transakcije

kraj_ispis:

    ispis_poruke final_msg, final_msg_len
    
    pushl $final_str
    pushl stanje_br
    call num_to_str
    addl $8, %esp
    movl %eax, final_str_len
    
    ispis_prom final_str, final_str_len
    ispis_poruke novi_red,1
    
    ispis_poruke min_msg, min_msg_len
    
    pushl $min_str
    pushl min
    call num_to_str
    addl $8, %esp
    movl %eax, min_str_len
    
    ispis_prom min_str, min_str_len
    ispis_poruke novi_red,1
    
izlaz:
    movl $1, %eax
    movl greska_br, %ebx
    int $0x80
    
    
.globl check_pin
check_pin:
	pushl %ebp
	movl %esp, %ebp
	pushl %esi
	pushl %ebx
	pushl %ecx
	movl 8(%ebp), %esi
	movl 12(%ebp), %ebx
	movl $0, greska
check:
	cmpb $10, (%esi)
	je kraj
	movb (%ebx), %cl
	cmpb %cl, (%esi)
	jne pogresan_pin
	incl %esi
	incl %ebx
	jmp check

pogresan_pin:
	movl $1, greska
kraj:
	movl greska, %eax
	popl %ecx
	popl %ebx
	popl %esi
	movl %ebp, %esp
	popl %ebp
    	ret
	
.globl str_to_num
str_to_num:
    pushl %ebp
    movl %esp, %ebp

    pushl %esi
    pushl %ebx
    pushl %ecx
    pushl %edi
    movl 8(%ebp), %esi
    movl $10, %ecx
    xorl %eax, %eax
    xorl %ebx, %ebx
    xorl %edi, %edi
    
    cmpb $'-', (%esi)
    jne konvertuj
    movl $1, %edi
    incl %esi
    
konvertuj:
    movb (%esi), %bl
    cmpb $10, %bl
    je kraj_n
    subb $'0', %bl
    mull %ecx
    addl %ebx, %eax
    incl %esi
    jmp konvertuj
    
kraj_n:
    cmpl $1, %edi
    jne kraj_konv
    negl %eax
    
kraj_konv:
    popl %edi
    popl %ecx
    popl %ebx
    popl %esi
    movl %ebp, %esp
    popl %ebp
    ret
    
.globl num_to_str
num_to_str:
    pushl %ebp
    movl %esp, %ebp
    pushl %edi
    pushl %ebx
    pushl %esi
    pushl %ecx

    movl 8(%ebp), %eax
    movl 12(%ebp), %edi
    movl %edi, %esi
    movl $10, %ebx
    movl $0, %ecx

    cmpl $0, %eax
    jge konvert

    movb $'-', (%edi)
    incl %edi
    movl %edi, %esi
    incl %ecx
    negl %eax

konvert:
    xorl %edx, %edx
    divl %ebx
    addb $'0', %dl
    movb %dl, (%edi)
    incl %edi
    incl %ecx
    andl %eax, %eax
    jnz konvert

    movb $0, (%edi)
    decl %edi                  # vrati %edi na poslednju cifru (%esi je već na prvoj cifri)

obrni:
    cmpl %edi, %esi
    jae kraj_str
    movb (%edi), %al
    movb (%esi), %ah
    movb %al, (%esi)
    movb %ah, (%edi)
    incl %esi
    decl %edi
    jmp obrni

kraj_str:
    movl %ecx, %eax
    popl %ecx
    popl %esi
    popl %ebx
    popl %edi
    movl %ebp, %esp
    popl %ebp
    ret
