FASM pseudo calculator
======================

This repository contains a small demo FASM program: `entry.asm` (ELF64).

Requirements
- `fasm` (Flat Assembler)
- Linux (native) or WSL on Windows — the source uses ELF64 format

Assemble and run
----------------
Open a Linux shell (or WSL) in the project folder and run:

```sh
fasm entry.asm entry
chmod +x entry
./entry
```
