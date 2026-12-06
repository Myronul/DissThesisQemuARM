@assembler options and indications
.syntax unified
.cpu cortex-m4
.thumb
@start section definitions and startup code

@here we use the "a" argument to indicate an allocatable section, so the
@section will be for sure integrated in the final .elf file
@the progbits argument indicate that the seciton contains effective data, no jsut
@reserved space
.section .isr_vector,"a",%progbits
.balign 512
.word e_stack @start for the SP register
.word Reset_Handler
.word Default_Handler @NMI
.word Default_Handler @HardFault
.word Default_Handler @MemManage
.word Default_Handler @BusFault
.word Default_Handler @UsageFault
.word 0
.word 0
.word 0
.word 0
.word Default_Handler @SVCall
.word Default_Handler @DebugMonitor
.word 0
.word Default_Handler @PendSV
.word Default_Handler @SysTick
.rept 61
.word Default_Handler @External interrupt
.endr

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
    ldr r3, [r0] @store the data from flash to RAM
    str r3, [r1] 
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

.global Default_Handler
.thumb_func
Default_Handler:
    bal Default_Handler
