@assembler options and indications
.syntax unified
.cpu cortex-m4
.thumb
@start section definitions and startup code

.section .isr_vector
.word e_stack @start for the SP register
.word Reset_Handler

.section .text
.global Reset_Handler
.thumb_func @assembler directive for LSB seta at 1 for func addr
Reset_Handler:
    ldr r0, =e_stack
    mov sp, r0
    @we need to copy the data from flash to RAM
    @TO DO: implement the data copy routine
    bl main
    loop:
    b loop