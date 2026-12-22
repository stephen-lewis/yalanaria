# Yalanaria Development Roadmap

## Purpose

Deliver the version 0.1 scope defined in [README.md](README.md) through observable, independently testable milestones. This is an untimed roadmap, not a delivery commitment. The sequence is a proposed dependency-aware order and may be revised by the author.

## Phase 1 — Boot and kernel foundations

| ID | Milestone | Scope | Completion criterion |
| --- | --- | --- | --- |
| 01 | UEFI bootloader | EFI application, kernel loading, memory map, GOP discovery, exit boot services | Control passes to the kernel after successful exit from boot services |
| 02 | Kernel environment | Kernel entry, stack, execution environment, early serial diagnostics, panic handling | Kernel emits diagnostics independently of firmware boot services |
| 03 | Processor foundations | GDT, IDT, CPU exceptions | Deliberately triggered exceptions are caught and reported |
| 04 | Physical memory | Memory map interpretation, page allocation, safe reclamation | Pages can be allocated and released without overlapping reserved or live allocations |
| 05 | Virtual memory | Page tables, mappings, permissions, kernel virtual memory allocation | Kernel manages its mappings and verifies memory protection |

## Phase 2 — Execution and multitasking

| ID | Milestone | Scope | Completion criterion |
| --- | --- | --- | --- |
| 06 | Interrupts and timing | ACPI discovery, local APIC, I/O APIC, timer interrupts | Reliable timer interrupts and interrupt acknowledgement |
| 07 | Kernel tasks | Execution contexts, task stacks, context switching | Multiple kernel tasks can resume with their state intact |
| 08 | Pre-emptive scheduling | Scheduler, task states, blocking, waking, synchronisation | CPU-bound tasks share processor time without voluntary yields |
| 09 | User mode | Ring 3 execution, TSS, separate address spaces, privilege transitions | User code runs without kernel privileges; prohibited access is rejected |
| 10 | System calls | Controlled kernel entry, argument validation, user memory access | User tasks request services; invalid requests do not compromise kernel isolation |

## Phase 3 — Devices and storage

| ID | Milestone | Scope | Completion criterion |
| --- | --- | --- | --- |
| 11 | PCI/PCIe | Enumeration, device discovery, configuration space | AHCI controller is identified |
| 12 | AHCI | Controller initialisation, DMA, command submission, sector reads and writes | Known data is written to a disposable test disk and read back correctly |
| 13 | Storage abstraction | Block devices, partition discovery, filesystem interfaces | Filesystem access is independent of the physical storage driver |
| 14 | FAT32 | Volume interpretation, directories, cluster chains, allocation, metadata updates | Files and directories can be manipulated and changes survive reboot |

## Phase 4 — Interactive environment

| ID | Milestone | Scope | Completion criterion |
| --- | --- | --- | --- |
| 15 | Keyboard | PS/2 controller, scan codes, key events | Reliable keyboard input |
| 16 | Terminal | Framebuffer text rendering, fonts, cursor, scrolling | Interactive text display |
| 17 | Program loading | Executable format, process creation and termination | Programs load from disk and execute in user space |
| 18 | Shell | Command parsing, program execution, filesystem utilities | Interactive prompt supports the version 0.1 file operations |

## Validation and sequencing notes

- Introduce diagnostic output early; full terminal functionality is not required for kernel debugging.
- Earlier milestones may use temporary test mechanisms, such as embedded user-mode test programs before disk-based executable loading.
- A successful build is not behavioural validation. Record observed results and test conditions before declaring a milestone complete.
- Test storage writes on disposable disk images; check persistence and filesystem integrity independently.
- Emulator success does not establish physical hardware compatibility.
- No milestone is marked complete by this initial roadmap.

## Immediate focus

Milestones 01 and 02: load the kernel, transfer the required machine information, terminate UEFI boot services, and establish independent diagnostic output.

## Decisions reserved for the author

Executable format, boot information interface, memory layout and allocation strategies, scheduling policy, system call ABI, filesystem interfaces, and internal kernel organisation remain open. This roadmap does not prescribe their implementation.

Completion of all four phases, with the README acceptance criterion demonstrated, constitutes version 0.1.
