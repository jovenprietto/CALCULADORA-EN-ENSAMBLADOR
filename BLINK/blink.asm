.section .text
.global main

main:
    ldi r16, (1 << 2)     ; Bit 2 = PD2
    out 0x2A, r16         ; DDRD = salida
    out 0x2B, r16         ; PORTD = HIGH

loop:
    rjmp loop