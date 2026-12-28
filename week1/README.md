# Week 1 — Instruction Set Architecture & Datapath Design

## What Was Designed
1. **Custom 12-bit ISA (`isa.md`):** Defined 12 instructions (`NOP`, `LOADI`, `LOAD`, `STORE`, `ADD`, `ADDI`, `SUB`, `SUBI`, `AND`, `JMP`, `JZ`, `HALT`) using a fixed 4-bit opcode + 8-bit operand format.
2. **Datapath Diagram (`datapath.png`):** Mapped out the fetch-decode-execute hardware blocks, including PC, Instruction Memory, Data Memory, Accumulator (`A`), ALU with Zero flag (`Z`), and Control Unit.
3. **Hand-Written Assembly (`program.asm`):** Wrote and traced a loop that adds the integers from 1 to 10, producing `55` (`0x37`) in data memory address `0x00` and register `A`.

## Design Choices
- **Accumulator Architecture:** Keeps the instruction encoding compact (only 12 bits) and simplifies the datapath muxing for Week 2 Verilog implementation.
- **Immediate + Direct Addressing:** Including both `LOADI`/`ADDI`/`SUBI` and `LOAD`/`ADD`/`SUB` makes initializing counters and doing loop arithmetic straightforward.

## Next Steps (Week 2)
Implement and simulate the datapath blocks (`alu`, `register_file`/accumulator, `pc`, `imem`, `dmem`) in Verilog with self-checking testbenches.
