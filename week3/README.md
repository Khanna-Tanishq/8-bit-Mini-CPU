# Week 3 — Control Unit & First Program Execution

## What Was Built
1. **Control Unit (`control_unit.v`):** Decodes the 4-bit opcode (`instr[11:8]`) and latched Zero flag (`Z`) into control signals (`pc_sel`, `alu_op`, `alu_src`, `acc_we`, `dmem_we`, `halt`).
2. **Top-Level CPU (`cpu_top.v`):** Connects the Control Unit with all Week 2 datapath modules (`pc`, `imem`, `dmem`, `acc`, `alu`) and adds a Zero flag register (`z_reg`) updated whenever `acc_we` is high.
3. **Full-CPU Testbench (`tb_cpu.v`):** Executes `program.hex` (sum of integers 1 to 10) from reset until `HALT`, logs PC/instruction/accumulator/memory traces each cycle, and dumps `cpu.vcd` for GTKWave.

## Simulation Command
```bash
iverilog -o cpu_sim.out control_unit.v cpu_top.v alu.v acc.v pc.v imem.v dmem.v tb_cpu.v
vvp cpu_sim.out
