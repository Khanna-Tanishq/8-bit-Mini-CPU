# Week 4 — Python Assembler & End-to-End CPU Demo

## What Was Built
1. **Two-Pass Python Assembler (`assembler.py`):** Converts human-readable assembly (`.asm`) with comments, decimal/hex operands, and symbolic labels (`INIT:`, `LOOP:`, `DONE:`) into 12-bit hex machine code (`.hex`) matching the custom Week 1 ISA.
2. **Demo Program (`demo.asm`):** Label-based implementation of the 1-to-10 sum program assembled cleanly into `program.hex`.
3. **End-to-End Simulation (`demo_log.txt`):** Runs the assembled `program.hex` on the complete Week 3 Verilog CPU (`cpu_top.v`) and confirms `A = 55 (0x37)` and `DMEM[0x00] = 55 (0x37)` at `HALT`.

## How to Run
```bash
python3 assembler.py demo.asm program.hex
iverilog -o cpu_sim.out control_unit.v cpu_top.v alu.v acc.v pc.v imem.v dmem.v tb_cpu.v
vvp cpu_sim.out | tee demo_log.txt
