/*
 * Minimal BL33 stub - infinite loop
 * Entry point for TF-A to jump to after BL31
 */
.section .text
.global _start
_start:
    /* Print a character 'B' to UART to show we reached BL33 */
    ldr x0, =0xF0512000    /* AP806 UART base */
    mov w1, #0x42          /* 'B' */
    str w1, [x0]           /* Write to TX register */
    
    /* Infinite loop */
1:  wfe
    b 1b

.section .data
