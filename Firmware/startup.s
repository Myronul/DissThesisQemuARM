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
    ldr r0, =_sidata @load the address of the data in flash
    ldr r1, =_sdata @load the address of the data in RAM
    ldr r2, =_edata @load the address of the end of the data in RAM
    loop_copy_data_to_ram:
    cmp r1, r2
    bge end_copy_data_to_ram
    str r0, [r1]@store the data from flash to RAM
    add r0, r0, #4 @increment the flash address
    add r1, r1, #4 @increment the RAM address
    bal loop_copy_data_to_ram
    end_copy_data_to_ram:

    @we need to initialize the bss section to zero
    ldr r1, =_sbss
    ldr r2, =_ebss
    loop_zero_bss:
    cmp r1, r2
    bge end_zero_bss
    mov r3, #0
    str r3, [r1] @store zero in the bss section
    add r1, r1, #4 @increment the RAM address
    bal loop_zero_bss
    end_zero_bss:

    bl main
    loop:
    bal loop
