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
.macro ispis_prom prom,prom_len
    movl $4, %eax
    movl $1, %ebx
    leal \prom, %ecx
    movl \prom_len, %edx
    int $0x80
.endm
.section .data
	
	br_voznji_msg: .ascii "Broj voznji: "
	br_voznji_msg_len = . - br_voznji_msg
	start_msg: .ascii "Start: "
	start_msg_len = . - start_msg
	dan_msg: .ascii "Dnevna tarifa: "
	dan_msg_len = . - dan_msg
	noc_msg: .ascii "Nocna tarifa: "
	noc_msg_len = . - noc_msg
	voznje_msg: .ascii "Voznje: \n"
	voznje_msg_len = . -voznje_msg
	ukupno_msg: .ascii "\nUkupna zarada: "
	ukupno_msg_len = . -ukupno_msg
	vise_dan: .ascii "Bilo je vise dnevnih voznji za: "
    	vise_dan_len = . -vise_dan
	vise_noc: .ascii "Bilo je vise nocnih voznji za: "
    	vise_noc_len = . -vise_noc
	jednako_dan_noc: .ascii "Bio je jednak broj dnevnih i nocnih voznji.\n"
	jednako_dan_noc_len = . - jednako_dan_noc
	
	start_str: .fill 12,1,0
	dnt_str: .fill 12,1,0
	nct_str: .fill 12,1,0
	brv_str: .fill 12,1,0
	start_br: .long 0
	nct_br: .long 0
	dnt_br: .long 0
	brv_br: .long 0
	voznja_str: .fill 12,1,0
	voznja_br: .long 0
	ukupno: .long 0
	nv: .long 0
	dv: .long 0
	ukupno_str_len: .long 0
	ukupno_str: .fill 12,1,0
	razlika: .long 0
	razlika_str: .fill 12,1,0
	razlika_str_len: .long 0
	novired: .ascii "\n"
.section .text
.globl main
main:
    ispis_poruke start_msg,start_msg_len
    unos start_str,12
    
    pushl $start_str
    call str_to_num
    addl $4, %esp
    movl %eax, start_br
    
    ispis_poruke dan_msg,dan_msg_len
    unos dnt_str,12
    
    pushl $dnt_str
    call str_to_num
    addl $4, %esp
    movl %eax, dnt_br
    
    ispis_poruke noc_msg,noc_msg_len
    unos nct_str,12
    
    pushl $nct_str
    call str_to_num
    addl $4, %esp
    movl %eax, nct_br
    
    ispis_poruke br_voznji_msg,br_voznji_msg_len
    unos brv_str,12
    
    pushl $brv_str
    call str_to_num
    addl $4, %esp
    movl %eax, brv_br
    
    cmpl $0, brv_br
    je kraj_ispis
    ispis_poruke voznje_msg,voznje_msg_len
unos_voznji:
    cmpl $0, brv_br
    je kraj_ispis
    
    unos voznja_str,12
    
    pushl start_br
    pushl dnt_br
    pushl nct_br
    pushl $voznja_str
    call iznos_voznje
    addl $16, %esp
    addl %eax, ukupno
    
    pushl $voznja_str
    call noc_ili_dan
    addl $4, %esp
    cmpl $1, %eax
    je povecaj_noc
    incl dv
    decl brv_br
    jmp unos_voznji
    
povecaj_noc:
    incl nv
    decl brv_br
    jmp unos_voznji
    
kraj_ispis:
    ispis_poruke ukupno_msg, ukupno_msg_len
    
    pushl ukupno
    pushl $ukupno_str
    call num_to_str
    addl $8, %esp
    movl %eax, ukupno_str_len
    
    ispis_prom ukupno_str, ukupno_str_len
    ispis_poruke novired,1
    
    movl dv, %eax
    cmpl %eax, nv
    je jednaki
    ja vise_noci
    jb vise_dani
    
jednaki:
    ispis_poruke jednako_dan_noc, jednako_dan_noc_len
    jmp kraj_kraj
    
vise_noci:
    subl %eax, nv
    movl nv, %eax
    movl %eax, razlika
    ispis_poruke vise_noc, vise_noc_len
    
    pushl razlika
    pushl $razlika_str
    call num_to_str
    addl $8, %esp
    movl %eax, razlika_str_len
    
    ispis_prom razlika_str, razlika_str_len
    ispis_poruke novired,1
    jmp kraj_kraj
    
vise_dani:
    subl nv, %eax
    movl %eax, razlika
    ispis_poruke vise_dan, vise_dan_len
    
    pushl razlika
    pushl $razlika_str
    call num_to_str
    addl $8, %esp
    movl %eax, razlika_str_len
    
    ispis_prom razlika_str, razlika_str_len
    ispis_poruke novired,1
    jmp kraj_kraj
    
kraj_kraj:
    movl $1, %eax
    movl $0, %ebx
    int $0x80
    
.globl str_to_num
str_to_num:
    pushl %ebp
    movl %esp, %ebp
    pushl %esi
    pushl %ebx
    pushl %ecx
    movl 8(%ebp), %esi
    xorl %ebx, %ebx
    xorl %eax, %eax
    movl $10, %ecx
    
number:
    movb (%esi), %bl
    cmpb $10, %bl
    je kraj
    subb $'0', %bl
    mull %ecx
    addl %ebx, %eax
    incl %esi
    jmp number
kraj:
    popl %ecx
    popl %ebx
    popl %esi
    movl %ebp, %esp
    popl %ebp
    ret

.globl iznos_voznje
iznos_voznje:
    pushl %ebp
    movl %esp, %ebp
    pushl %esi
    pushl %edi
    pushl %ebx
    pushl %ecx
    pushl %edx
    movl 8(%ebp), %esi
    movl $10, %ecx
    xorl %eax, %eax
    xorl %ebx, %ebx
    
konvertuj:
	cmpb $' ', (%esi)
	je provera_tarife
	movb (%esi), %bl
	subb $'0', %bl
	mull %ecx
	addl %ebx, %eax
	incl %esi
	jmp konvertuj
	
provera_tarife:
    movl %eax, %edi
    incl %esi
    cmpb $'1', (%esi)
    je noc
    
dan:
    movl 16(%ebp), %edx
    mull %edx
    addl 20(%ebp), %eax
    cmpl $20, %edi
    ja popust
    jmp kraj1
    
noc:
    movl 12(%ebp), %edx
    mull %edx
    addl 20(%ebp), %eax
    cmpl $20, %edi
    ja popust
    jmp kraj1
    
popust:
    xorl %edx, %edx
    movl $10, %ecx
    divl %ecx
    movl $9, %ecx
    mull %ecx
    
kraj1:
    popl %edx
    popl %ecx
    popl %ebx
    popl %edi
    popl %esi
    movl %ebp, %esp
    popl %ebp
    ret
    
.globl noc_ili_dan
noc_ili_dan:
    pushl %ebp
    movl %esp, %ebp
    pushl %esi
    movl 8(%ebp), %esi
    xorl %eax, %eax

noc_dan:
    incl %esi
    cmpb $10, (%esi)
    jne noc_dan
    decl %esi
    cmpb $'1', (%esi)
    je pov_noc
    jne pov_dan
    
pov_noc:
    movl $1, %eax
    jmp kraj_nocdan
    
pov_dan:
    movl $0, %eax
    jmp kraj_nocdan
    
kraj_nocdan:
    popl %esi
    movl %ebp, %esp
    popl %ebp
    ret
    
.globl num_to_str
num_to_str:
    pushl %ebp
    movl %esp, %ebp
    pushl %esi
    pushl %edi
    pushl %edx
    pushl %ebx
    pushl %ecx
    movl 8(%ebp), %esi
    movl 12(%ebp), %eax
    xorl %edx, %edx
    xorl %ebx, %ebx
    movl $10, %ebx
    movl $0, %ecx
    
num_str:
    xorl %edx, %edx
    divl %ebx
    addb $'0', %dl
    movb %dl, (%esi)
    incl %esi
    incl %ecx
    andl %eax, %eax
    jne num_str
    movb $0, (%esi)
    decl %esi
    movl 8(%ebp), %edi
    
obrni:
    cmpl %esi, %edi
    jae kraj_konverzije
    movb (%esi), %al
    movb (%edi), %ah
    movb %al, (%edi)
    movb %ah, (%esi)
    incl %edi
    decl %esi
    jmp obrni
    
kraj_konverzije:
    movl %ecx, %eax
    popl %ecx
    popl %ebx
    popl %edx
    popl %edi
    popl %esi
    movl %ebp, %esp
    popl %ebp
    ret
