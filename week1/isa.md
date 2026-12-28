# 8-bit Mini CPU — Instruction Set Architecture (ISA)

## Architecture Overview
- **Data Bus Width:** 8-bit
- **Registers:**
  - `A` (8-bit Accumulator — holds main operand and ALU result)
  - `PC` (8-bit Program Counter — holds address of next instruction)
  - `Z` (1-bit Zero Flag — set to `1` when ALU result is `0x00`)
- **Memory:**
  - **Instruction Memory:** 256 × 12-bit (addresses `0x00` to `0xFF`)
  - **Data Memory:** 256 × 8-bit (addresses `0x00` to `0xFF`)

## Instruction Format (12-bit Fixed Width)
| Bits `[11:8]` | Bits `[7:0]` |
| :---: | :---: |
| **Opcode** (4 bits) | **Operand** (8-bit Immediate or Memory Address) |

---

## Instruction Table (12 Instructions)

| Opcode (Bin) | Opcode (Hex) | Mnemonic | Operand Type | Operation (RTL) | Affects `Z`? | Description |
| :---: | :---: | :---: | :---: | :--- | :---: | :--- |
| `0000` | `0x0` | `NOP` | Unused (`0x00`) | `PC ← PC + 1` | No | No operation |
| `0001` | `0x1` | `LOADI` | Immediate (`imm`) | `A ← imm` | Yes | Load immediate 8-bit value into `A` |
| `0010` | `0x2` | `LOAD` | Address (`addr`) | `A ← MEM[addr]` | Yes | Load byte from data memory into `A` |
| `0011` | `0x3` | `STORE` | Address (`addr`) | `MEM[addr] ← A` | No | Store `A` into data memory |
| `0100` | `0x4` | `ADD` | Address (`addr`) | `A ← A + MEM[addr]` | Yes | Add memory value to `A` |
| `0101` | `0x5` | `ADDI` | Immediate (`imm`) | `A ← A + imm` | Yes | Add immediate value to `A` |
| `0110` | `0x6` | `SUB` | Address (`addr`) | `A ← A - MEM[addr]` | Yes | Subtract memory value from `A` |
| `0111` | `0x7` | `SUBI` | Immediate (`imm`) | `A ← A - imm` | Yes | Subtract immediate value from `A` |
| `1000` | `0x8` | `AND` | Address (`addr`) | `A ← A & MEM[addr]` | Yes | Bitwise AND of `A` and memory value |
| `1001` | `0x9` | `JMP` | Address (`target`) | `PC ← target` | No | Unconditional jump to instruction address |
| `1010` | `0xA` | `JZ` | Address (`target`) | `if (Z==1) PC ← target` | No | Jump to address if Zero flag is `1` |
| `1111` | `0xF` | `HALT` | Unused (`0x00`) | Stop execution | No | Halt the CPU |
