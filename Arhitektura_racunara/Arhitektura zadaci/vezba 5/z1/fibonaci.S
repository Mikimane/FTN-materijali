.section .data
.section .text
globl fibonaci
fibonaci:
	pushl %ebp
	movl %esp, %ebx
	
	movl $1, %eax
	movl %eax, $ecx
fib_petlja:
	cmpl $2, 8(%ebp)
	jbe fib_kraj
	addl %eax, %ecx
	xchgl %eax, %ecx
	decl 8(%ebp)
	jmp fib_petlja
fib_kraj:
	movl %ebp, %esp
	popl %ebp
	ret

