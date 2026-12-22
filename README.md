# Yalanaria

Yalanaria is a self-authored hobby operating system for x86-64. Its primary purpose is learning operating system development from first principles, rather than producing a general-purpose commercial operating system.

## Version 0.1

The initial goal is an independently bootable, pre-emptively multitasking operating system with isolated user-space execution, an interactive terminal, and persistent file storage.

### Reference platform

| Component | Target |
| --- | --- |
| Architecture | x86-64 |
| Machine | QEMU Q35 |
| Firmware | UEFI (OVMF) |
| Processor | Single core initially; future SMP |
| Memory | 256 MiB nominal |
| Interrupt controllers | Local APIC and I/O APIC |
| Expansion bus | PCI/PCIe |
| Storage | AHCI SATA |
| Filesystem | FAT32, read and write |
| Keyboard | PS/2 |
| Display | UEFI GOP framebuffer |

### Functional scope

- Independent kernel execution following UEFI boot.
- Physical and virtual memory management, interrupts, and timers.
- Pre-emptive multitasking on a single processor.
- Ring 0 kernel, Ring 3 applications, process address-space isolation, system calls, and executable loading.
- Keyboard input, framebuffer text rendering, and an interactive command shell.
- Storage and filesystem interfaces capable of accommodating additional drivers.
- FAT32 file and directory creation, reading, modification, deletion, listing, and navigation.

### Deferred scope

SMP, multiple terminals, tiled window management, networking, USB, audio, multimedia, native GPU acceleration, and physical hardware compatibility are outside version 0.1.

### Acceptance criterion

Yalanaria boots independently, executes isolated user-space programs under a pre-emptive scheduler, presents an interactive terminal, and supports persistent file and directory manipulation on a FAT32 disk.

## Development philosophy

Depth before breadth. Understanding, correctness, and maintainability take precedence over development speed. Design with awareness of future SMP and filesystem drivers, but avoid implementing speculative abstractions.

All project code, including tools and tests, is personally authored. EFI support routines are a possible exception, not a blanket permission to incorporate third-party code. External development tools, specifications, and emulators are distinct from project code.

## Project documentation

- [ROADMAP.md](ROADMAP.md): development milestones and acceptance criteria.
- [AGENTS.md](AGENTS.md): mandatory rules for AI-assisted learning and collaboration.
