.global _start

.section __TEXT,__const
yes: .ascii "yes"
y:   .ascii "y"
YES: .ascii "YES"
n:   .ascii "\n"

help:
	.ascii "yes - Repeatedly output a line with all specified string(s), or 'yes'\n"

version:
	.ascii "1.0.0 (macos/arm64)"
	version_len = . - version

	.ascii "\n"
	.ascii "Usage: yes [OPTION]... [STRING]...\n\n"
	.ascii "Options:\n"
	.ascii "  -y          output 'y' instead of 'yes'\n"
	.ascii "  -Y          output 'YES' instead of 'yes'\n"
	.ascii "  --          treat following argument as a literal string\n"
	.ascii "  -n <count>  output <count> times and exit\n"
	.ascii "  -h          display this help and exit\n"
	.ascii "  -v          display version and exit"
	help_len = . - help

.section __TEXT,__text
.p2align 2
_start:

set_default:
	adrp x19, yes@PAGE
	add  x19, x19, yes@PAGEOFF
	mov  x20, #3
	mov  x21, #-1

load_flag:
	sub  x10, x0, #1
	add  x11, x1, #8

loop_flag:
	cbz  x10, set_writev
	ldr  x12, [x11], #8
	sub  x10, x10, #1

parse_flag:
	ldrb w9, [x12]
	cmp  w9, #'-'
	b.ne set_custom

	ldrb w9, [x12, #2]
	cbnz w9, set_custom

	ldrb w9, [x12, #1]
	cmp  w9, #'y'
	b.eq set_y
	cmp  w9, #'Y'
	b.eq set_YES
	cmp  w9, #'-'
	b.eq set_literal
	cmp  w9, #'n'
	b.eq set_counter
	cmp  w9, #'h'
	b.eq set_help
	cmp  w9, #'v'
	b.eq set_version

	b    set_custom

set_y:
	adrp x19, y@PAGE
	add  x19, x19, y@PAGEOFF
	mov  x20, #1
	b    loop_flag

set_YES:
	adrp x19, YES@PAGE
	add  x19, x19, YES@PAGEOFF
	mov  x20, #3
	b    loop_flag

set_literal:
	cbz  x10, set_writev
	ldr  x12, [x11], #8
	sub  x10, x10, #1

set_custom:
	mov  x19, x12
	mov  x20, #0

loop_custom:
	ldrb w9, [x19, x20]
	cbz  w9, loop_flag
	add  x20, x20, #1
	b    loop_custom

set_counter:
	cbz  x10, set_writev
	ldr  x12, [x11], #8
	sub  x10, x10, #1

	mov  x13, #10
	mov  x21, #0

loop_counter:
	ldrb w9, [x12], #1
	cbz  w9, loop_flag
	mul  x21, x21, x13
	sub  w9, w9, #'0'
	add  x21, x21, x9
	b    loop_counter

set_help:
	adrp x19, help@PAGE
	add  x19, x19, help@PAGEOFF
	mov  x20, #help_len
	mov  x21, #1
	b    set_writev

set_version:
	adrp x19, version@PAGE
	add  x19, x19, version@PAGEOFF
	mov  x20, #version_len
	mov  x21, #1
	b    set_writev

set_writev:
	cbz  x21, exit_yes

	sub  sp, sp, #32
	stp  x19, x20, [sp]
	adrp x19, n@PAGE
	add  x19, x19, n@PAGEOFF
	mov  x20, #1
	stp  x19, x20, [sp, #16]

	mov  x2, #2
	mov  x16, #121

loop_put:
	mov  x0, #1
	mov  x1, sp
	svc  #0x80

	tbnz x21, #63, loop_put
	subs x21, x21, #1
	b.ne loop_put

exit_yes:
	mov  x0, #0
	mov  x16, #1
	svc  #0x80

