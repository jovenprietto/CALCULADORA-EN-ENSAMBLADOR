MCU = atmega328p
F_CPU = 16000000
PORT = COM4           # Cambia por tu puerto real si es diferente
BAUD = 57600
PROGRAMMER = arduino
TARGET = blink

all: $(TARGET).hex

$(TARGET).o: $(TARGET).asm
	avr-as -mmcu=$(MCU) -o $(TARGET).o $(TARGET).asm

$(TARGET).elf: $(TARGET).o
	avr-ld -o $(TARGET).elf $(TARGET).o

$(TARGET).hex: $(TARGET).elf
	avr-objcopy -O ihex $(TARGET).elf $(TARGET).hex

upload: $(TARGET).hex
	avrdude -p $(MCU) -c $(PROGRAMMER) -P $(PORT) -b $(BAUD) -U flash:w:$(TARGET).hex

clean:
	rm -f *.o *.elf *.hex
