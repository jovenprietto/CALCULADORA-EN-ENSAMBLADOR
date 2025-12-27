; m328pdef.inc - definición de registros para ATmega328P

; Definiciones básicas
.equ RAMEND  , 0x08FF
.equ XH      , r27
.equ XL      , r26
.equ YH      , r29
.equ YL      , r28
.equ ZH      , r31
.equ ZL      , r30

; TWI - I2C
.equ TWBR    , 0xB8
.equ TWSR    , 0xB9
.equ TWAR    , 0xBA
.equ TWDR    , 0xBB
.equ TWCR    , 0xBC

; TWI Status Codes
.equ TW_SR_SLA_ACK      , 0x60
.equ TW_SR_DATA_ACK     , 0x80
.equ TW_ST_SLA_ACK      , 0xA8

; TWCR bits
.equ TWINT   , 7
.equ TWEA    , 6
.equ TWSTA   , 5
.equ TWSTO   , 4
.equ TWWC    , 3
.equ TWEN    , 2
.equ TWIE    , 0

; UART
.equ UDR0    , 0xC6
.equ UCSR0A  , 0xC0
.equ UCSR0B  , 0xC1
.equ UCSR0C  , 0xC2
.equ UBRR0L  , 0xC4
.equ UBRR0H  , 0xC5

; Port definitions
.equ PORTB   , 0x25
.equ DDRB    , 0x24
.equ PINB    , 0x23
.equ PORTC   , 0x28
.equ DDRC    , 0x27
.equ PINC    , 0x26
.equ PORTD   , 0x2B
.equ DDRD    , 0x2A
.equ PIND    , 0x29
