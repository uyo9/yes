.global _start

.section .data
yes:
	.ascii "yes\n"
	len = . - yes

.section .text
_start:
	mov x0, #1
	ldr x1, =yes
	mov x2, #len
	mov x8, #64
	svc #0
	b _start

