.section .data
	str_unos:   .ascii "Unesite string:\0"
	str_unos_len = . - str_unos
	str_ispis:  .ascii "\nObrnuti redosled:\n\0"
	str_ispis_len = . - str_ispis
	tajstr: .long 0                       
	tajstradr: .long 0
	str_lens: .fill str_num,4,0             # dužina za svaki string
	str_len = 21    # dužina jednog stringa (20 znakova + Enter)
	str_num = 10    # broj stringova
	strings: .fill str_len*str_num,1,42
.section .text
.globl main
main:
	movl $0, tajstr
	movl $strings, %eax
	movl %eax, tajstradr
petlja1:
	movl $4, %eax       
	movl $1, %ebx
	movl $str_unos, %ecx
	movl $str_unos_len, %edx
	int $0x80
	
	movl $3, %eax       
	movl $0, %ebx
	movl tajstradr, %ecx
	movl $str_len, %edx
   	int $0x80
   	
	movl tajstr, %esi
	movl %eax , str_lens(,%esi,4)
	addl $str_len, tajstradr
	incl tajstr
	cmpl $str_num, tajstr
	jl petlja1
	
	movl $4, %eax       
	movl $1, %ebx
	movl $str_ispis, %ecx
	movl $str_ispis_len, %edx
	int $0x80
	
	decl tajstr
	subl $str_len , tajstradr
petlja2:
	movl $4, %eax       
	movl $1, %ebx
	movl tajstradr, %ecx
	movl tajstr, %edx
	movl str_lens(,%edx,4), %edx
	int $0x80
	
	subl $str_len, tajstradr # adresa prethodnog stringa
   	decl tajstr
   	jns petlja2
kraj:
	movl $1, %eax
	movl $0, %ebx
	int $0x80
