.section .data
.section .text
globl fibonaci
fibonaci:
	pushl %ebp
	movl %esp, %ebp
	
	cmpl $2, 8(%ebp)
	jbe fib_1
	
	movl 8(%ebp), %eax
	decl %eax
	pushl %eax
	call fibonaci
	addl $4, %esp
	pushl %eax
	
	movl 8(%ebp), %eax
	subl $2,  %eax
	pushl %eax
	call fibonaci
	addl $4, %esp
	popl %ecx 
	addl %ecx, %eax
	jmp fib_kraj
fib_1:
	movl $1, %eax
fib_kraj:
	
	movl %ebp, %esp
	popl %ebp
	ret

