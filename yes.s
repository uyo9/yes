.global _start

.section .data
y: .ascii "y"
yes: .ascii "yes"
YES: .ascii "YES"
n: .ascii "\n"

.section .text
_start:

load_flag:
	ldr x0, [sp]

	cmp x0, #1
	b.le set_yes

parse_flag:
	ldr x19, [sp, #16]

	ldrb w9, [x19]
	cmp w9, #'-'
	b.ne set_custom

	ldrb w9, [x19, #2]
	cbnz w9, set_custom

	ldrb w9, [x19, #1]
	cmp w9, #'y'
	b.eq set_y
	cmp w9, #'Y'
	b.eq set_YES

	b set_custom

set_y:
	ldr x19, =y
	mov x20, #1
	b set_writev

set_yes:
	ldr x19, =yes
	mov x20, #3
	b set_writev

set_YES:
	ldr x19, =YES
	mov x20, #3
	b set_writev

set_custom:
	mov x20, #0

loop_custom:
	ldrb w9, [x19, x20]
	cbz w9, set_writev
	add x20, x20, #1
	b loop_custom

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

