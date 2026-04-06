PRG=hello
SYSTEM=apple2

KEGS=~/work/personal/src/gsplus/gsplus/GSplus.app/Contents/MacOS/GSplus 
APPLECOMMANDER=AppleCommander-ac-13.0.jar
ACJAR=java -jar $(APPLECOMMANDER)
CC65ROOT=/opt/homebrew/share/cc65/
APPLE2_CONFIG=$(CC65ROOT)cfg/$(SYSTEM)-asm.cfg
CC65=/opt/homebrew/bin/cc65
CA65=/opt/homebrew/bin/ca65
CL65=/opt/homebrew/bin/cl65
LD65=/opt/homebrew/bin/ld65

default: disk

$(PRG).bin: $(PRG).s
	$(CA65) -t $(SYSTEM) --cpu 6502 -o $(PRG).o -l $(PRG).lst $(PRG).s
	$(LD65) -C $(APPLE2_CONFIG) -o $(PRG).bin $(PRG).o

clean:
	rm -f $(PRG) *.o
	rm -f $(PRG).dsk
	rm -f $(PRG).bin
	rm -f $(PRG).lst

disk: $(PRG).bin
	rm -f $(PRG).dsk
	cp blank.dsk $(PRG).dsk
	# $(ACJAR) -as $(PRG).dsk $(PRG) < $(PRG).bin
	$(ACJAR) -p $(PRG).dsk $(PRG) bin 0x0300 < $(PRG).bin

kegs: disk
	$(KEGS) -d $(PRG).dsk

all: clean disk

