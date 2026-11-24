.syntax unified
.cpu cortex-m4
.thumb

.section .is_vector
.word e_stack @start for the SP register
.word Reset_Handler

.section .text
Reset_Handler:
    ldr r0, =e_stack
    mov sp, r0
    bl main
    loop:
    b loop