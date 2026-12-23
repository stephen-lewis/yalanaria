.DEFAULT_GOAL := all

include Make.defaults

IMG = yalanaria.img
OVMF_VARS = /usr/share/edk2/x64/OVMF_VARS.4m.fd
OVMF_CODE = /usr/share/edk2/x64/OVMF_CODE.4m.fd

all: boot

clean:
	$(MAKE) -C src/boot clean
	rm -f $(IMG)
	rm -f OVMF_VARS.4m.fd

boot:
	$(MAKE) -C src/boot all

image: boot
	dd if=/dev/zero of=$(IMG) bs=1M count=40
	/sbin/mkfs.vfat -F 32 $(IMG)
	mmd -i $(IMG) ::/EFI
	mmd -i $(IMG) ::/EFI/BOOT
	mcopy -i $(IMG) src/boot/bootx64.efi ::/EFI/BOOT/BOOTX64.EFI

run: image
	cp $(OVMF_VARS) .
	qemu-system-x86_64 -cpu qemu64 -drive if=pflash,format=raw,unit=0,file=$(OVMF_CODE),readonly=on -drive if=pflash,format=raw,unit=1,file=OVMF_VARS.4m.fd -drive format=raw,file=$(IMG) -net none

.PHONY: all clean boot image run
