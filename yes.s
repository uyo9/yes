.global _start

.section .data
yes: .ascii "yes"
n: .ascii "\n"

.section .text
_start:
	ldr x19, =yes
	mov x20, #3

set_writev:
	sub sp, sp, #32
	stp x19, x20, [sp]
	ldr x19, =n
	mov x20, #1
	stp x19, x20, [sp, #16]

loop_put:
	mov x0, #1
	mov x1, sp
	mov x2, #2
	mov x8, #66
	svc #0
	b loop_put

