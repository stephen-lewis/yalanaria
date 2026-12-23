include ../../Make.defaults

EFI_LD := lld-link

EFI_CFLAGS	:= $(CFLAGS) -target x86_64-pc-win32-coff # -fshort-wchar -mno-red-zone are implied by target
EFI_LDFLAGS	:= $(LDFLAGS) -subsystem:efi_application -nodefaultlib -entry:efi_main

all: bootx64.efi

clean:
	rm -f bootx64.efi
	rm -f main.o

bootx64.efi: main.o
	$(EFI_LD) $(EFI_LDFLAGS) $^ -out:$@

main.o: main.c
	$(CC) $(EFI_CFLAGS) -c $< -o $@

.PHONY: all clean
