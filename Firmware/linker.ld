ENTRY(Reset_Handler) /*start simbol for the application for dbg*/

/*TO DO: add executable RAM region!*/
MEMORY
{
    FLASH (rx) : ORIGIN = 0x08000000, LENGTH = 1024K
    RAM  (rwx) : ORIGIN = 0x20000000, LENGTH = 64K
}

e_stack = ORIGIN(RAM) + LENGTH(RAM);

SECTIONS
{
    /*At FLASH address 0 we start with vtor*/
    .isr_vector :
    {
        . = ALIGN(4);
        KEEP(*(.isr_vector)) /*KEEP will make the section stay even if it is not used*/
        . = ALIGN(4);
    }>FLASH /*here VMA=LMA because the VMA(runtime addresses) are the one exactly from the FLASH*/

    .text :
    {
        . = ALIGN(4);
        *(.text)
        *(.text*)
        . = ALIGN(4);
        _etext = .;
    }>FLASH

    .rodata :
    {
        . = ALIGN(4);
        *(.rodata)
        *(.rodata*)
        . = ALIGN(4);
    }>FLASH

    _sidata = LOADADDR(.data); /*reference to start address from where the startup code has to copy
                               the section to the RAM*/
    
    /*the section data have 2 addresses: VMA and LMA*/
    .data :
    {
        . = ALIGN(4);
        _sdata = .;     /*start VMA RAM address*/
        *(.data)
        *(.data*)
        . = ALIGN(4);
        _edata = .;   /*end VMA RAM address*/
    }>RAM AT>FLASH


    .bss (NOLOAD) :
    {
        . = ALIGN(4);
        _sbss = .;
        *(.bss)
        *(.bss*)
        *(COMMON)
        . = ALIGN(4);
        _ebss = .;
    }>RAM

    PROVIDE(end = .); /*for _sbrk heap mgmt*/
}