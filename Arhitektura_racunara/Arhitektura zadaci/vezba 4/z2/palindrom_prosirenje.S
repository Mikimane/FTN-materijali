.section .data
	poruka: .ascii "Unesite string:\0"
	poruka_len = . - poruka
	nijep:  .ascii "String nije palindrom.\n\0"
	nijep_len = . - nijep
	jestep: .ascii "String je palindrom.\n\0"
	jestep_len = . - jestep
	unos:   .fill 50,1,42
	maxunos = . - 50

.section .text
.globl main
main:
	movl $4, %eax
	movl $1, %ebx
	movl $poruka, %ecx
	movl $poruka_len, %edx
	int $0x80
	
	movl $3, %eax
	movl $0, %ebx
	movl $unos, %ecx
	movl $maxunos, %edx
	int $0x80
	movl %eax, %esi
	decl %esi
	decl %esi
	movl $unos, %eax
	leal unos(,%esi,1), %edx
palindrom:
    	# Provera da li smo stigli do sredine
    	cmpl %eax, %edx
    	jbe palindrom_jeste

    	# Provera levog karaktera
    	movb (%eax), %bl

    	cmpb $'A', %bl
    	jb preskoci_levo
    	cmpb $'Z', %bl
    	jbe levo_veliko

    	cmpb $'a', %bl
    	jb preskoci_levo
    	cmpb $'z', %bl
    	ja preskoci_levo
    	jmp levo_slovo

levo_veliko:
    	addb $'a'-'A', %bl

levo_slovo:
    # Provera desnog karaktera
    	movb (%edx), %bh

    	cmpb $'A', %bh
    	jb preskoci_desno
    	cmpb $'Z', %bh
    	jbe desno_veliko

    	cmpb $'a', %bh
    	jb preskoci_desno
    	cmpb $'z', %bh
    	ja preskoci_desno
    	jmp desno_slovo

desno_veliko:
    	addb $'a'-'A', %bh
	
desno_slovo:
    # Poređenje karaktera
    	cmpb %bh, %bl
    	jne palindrom_nije
	
    # Pomeri oba pokazivača
    	incl %eax
    	decl %edx
    	jmp palindrom

preskoci_levo:
    	incl %eax
    	jmp palindrom

preskoci_desno:
    	decl %edx
    	jmp palindrom

palindrom_jeste:
    	movl $4, %eax
    	movl $1, %ebx
    	movl $jestep, %ecx
    	movl $jestep_len, %edx
    	int $0x80
    	jmp kraj

palindrom_nije:
    	movl $4, %eax
    	movl $1, %ebx
    	movl $nijep, %ecx
    	movl $nijep_len, %edx
    	int $0x80

kraj:
    	movl $1, %eax
    	movl $0, %ebx
    	int $0x80
