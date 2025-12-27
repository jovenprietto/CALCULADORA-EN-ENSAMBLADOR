; ========================================
; ALU 8-bits vía I2C esclavo, dirección 8
; ATmega328P - Arduino Nano
; Luis Alfonso Gonzalez Morales - 2025
; ========================================

.include "m328pdef.inc"

.org 0x0000
  rjmp RESET
.org 0x0028
  rjmp TWI_ISR

; ====== VARIABLES ======
.def op = r16
.def a  = r17
.def b  = r18
.def res = r19
.def counter = r20
.def temp = r21

; ====== RESET ======
RESET:
  ldi r24, low(RAMEND)
  out SPL, r24
  ldi r24, high(RAMEND)
  out SPH, r24

  ; Dirección I2C esclavo 8 << 1 = 0x10
  ldi r24, 0x10
  sts TWAR, r24

  ; Habilita TWI, ACK, Interrupción
  ldi r24, (1<<TWEA)|(1<<TWEN)|(1<<TWIE)
  sts TWCR, r24

  sei

loop:
  rjmp loop

; ====== INTERRUPCIÓN TWI ======
TWI_ISR:
  push r16
  push r17
  push r18
  push r19
  push r20
  push r21
  push r22
  push r23

  lds r22, TWSR
  andi r22, 0xF8

  cpi r22, 0x60
  breq start
  cpi r22, 0x80
  breq receive
  cpi r22, 0xA8
  breq transmit

  rjmp finish

start:
  clr counter
  rjmp twi_continue

receive:
  lds r23, TWDR
  cpi counter, 0
  breq store_op
  cpi counter, 1
  breq store_a
  cpi counter, 2
  breq store_b_and_compute
  rjmp twi_continue

store_op:
  mov op, r23
  inc counter
  rjmp twi_continue

store_a:
  mov a, r23
  inc counter
  rjmp twi_continue

store_b_and_compute:
  mov b, r23
  inc counter
  rcall operar
  rjmp twi_continue

transmit:
  sts TWDR, res
  rjmp twi_continue

twi_continue:
  ldi r24, (1<<TWINT)|(1<<TWEA)|(1<<TWEN)|(1<<TWIE)
  sts TWCR, r24
  rjmp finish

finish:
  pop r23
  pop r22
  pop r21
  pop r20
  pop r19
  pop r18
  pop r17
  pop r16
  reti

; ====== OPERAR ======
operar:
  cpi op, 1
  breq suma
  cpi op, 2
  breq resta
  cpi op, 3
  breq multiplicar
  cpi op, 4
  breq dividir
  cpi op, 5
  breq potencia
  cpi op, 6
  breq raiz
  cpi op, 7
  breq log10
  clr res
  ret

suma:
  mov res, a
  add res, b
  ret

resta:
  cp a, b
  brlo resta_cero
  mov res, a
  sub res, b
  ret
resta_cero:
  clr res
  ret

multiplicar:
  mul a, b
  mov res, r0
  clr r1
  ret

dividir:
  tst b
  breq div_cero
  mov res, a
  ldi temp, 0
div_loop:
  cp res, b
  brlo div_done
  sub res, b
  inc temp
  rjmp div_loop
div_done:
  mov res, temp
  ret
div_cero:
  clr res
  ret

potencia:
  ldi res, 1
  tst b
  breq potencia_fin
pow_loop:
  mul res, a
  mov res, r0
  clr r1
  dec b
  brne pow_loop
potencia_fin:
  ret

raiz:
  clr temp
raiz_loop:
  mov r22, temp
  inc r22
  mov r23, r22
  mul r22, r23
  cp r0, a
  brlo raiz_inc
  breq raiz_inc
  rjmp raiz_listo
raiz_inc:
  inc temp
  rjmp raiz_loop
raiz_listo:
  mov res, temp
  clr r1
  ret

log10:
  tst a
  breq log_cero
  clr temp
  mov r22, a
log_loop:
  cpi r22, 10
  brlo log_fin
  ldi r23, 10
  clr r24
div10_loop:
  cp r22, r23
  brlo div10_end
  sub r22, r23
  inc r24
  rjmp div10_loop
div10_end:
  mov r22, r24
  inc temp
  rjmp log_loop
log_fin:
  mov res, temp
  ret
log_cero:
  clr res
  ret
