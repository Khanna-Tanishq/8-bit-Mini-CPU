<div align="center">

# 🧠⚡ 8-bit Mini CPU

**An 8-bit Mini CPU built from the ground up with a custom 8–12 Instruction Set Architecture (ISA), modular datapath blocks, and a dedicated control unit.**

![Language](https://img.shields.io/badge/Language-Assembly-blueviolet?style=for-the-badge&logo=assemblyscript&logoColor=white)
![HDL](https://img.shields.io/badge/HDL-Verilog-00599C?style=for-the-badge&logo=verilog&logoColor=white)
![Architecture](https://img.shields.io/badge/Architecture-8--bit%20CPU-orange?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Functional%20Processor-success?style=for-the-badge)

</div>

---

## 🌟 Overview

**8-bit Mini CPU** is a ground-up hardware design project that progresses from initial architecture diagrams and hand-written assembly to a fully functional, simulated 8-bit processor.

### ✨ Key Features
- 🧩 **Custom ISA** — Designed with a compact 8–12 instruction set architecture.
- 🏗️ **Modular Datapath** — Built using clean, reusable Verilog datapath blocks.
- 🎛️ **Dedicated Control Unit** — Orchestrates instruction decoding and execution.
- 🔢 **Custom Encoding & Assembler** — Translates human-readable assembly into machine code.
- 🧪 **Self-Checking Verification** — Includes testbenches and simulation logs to validate behavior.
- 🚀 **Working Demo Programs** — Runs real programs like 1-to-10 summation, multiplication, and parity checking.

---

## 🗺️ Project Progression

| Folder | Milestone | Highlights |
| :---: | :--- | :--- |
| **[`week1`](./week1)** | 📐 **Architecture & Assembly** | ISA design, datapath diagram, and 1-to-10 sum program |
| **[`week2`](./week2)** | 🔧 **Datapath Implementation** | Verilog datapath blocks and self-checking testbench |
| **[`week3`](./week3)** | 🎛️ **Control & Integration** | Control unit, top-level CPU, and full 1-to-10 sum simulation |
| **[`week4`](./week4)** | 🎬 **Programs & Verification** | Added `mul.asm`, `parity.asm`, simulation logs, and demo video |

---

## 📂 Repository Structure

```text
8-bit-Mini-CPU/
├── 📁 week1/        # ISA design, datapath diagram, & 1-to-10 sum program
├── 📁 week2/        # Verilog datapath blocks & self-checking testbench
├── 📁 week3/        # Control unit, top-level CPU, & full simulation
├── 📁 week4/        # mul.asm, parity.asm, simulation logs, & demo video
└── 📄 README.md     # Project documentation
```

---

## 🧪 Demo Programs

- ➕ **1-to-10 Sum** (`week1` / `week3`) — Computes the cumulative sum from 1 to 10 across the CPU datapath.
- ✖️ **Multiplication (`mul.asm`)** (`week4`) — Demonstrates iterative multiplication using the custom ISA.
- ⚖️ **Parity Check (`parity.asm`)** (`week4`) — Evaluates bit parity and verifies logic/control flow.

---

## 🛠️ Getting Started

1. **Clone the repository**
   ```bash
   git clone [https://github.com/Khanna-Tanishq/8-bit-Mini-CPU.git](https://github.com/Khanna-Tanishq/8-bit-Mini-CPU.git)
   cd 8-bit-Mini-CPU
   ```

2. **Explore the modules**
   - Review the ISA and datapath diagram in `week1/`.
   - Run the Verilog datapath testbench in `week2/`.
   - Simulate the full CPU and demo programs in `week3/` and `week4/`.

---

## 👤 Author

**Tanishq Khanna**  
- GitHub: [@Khanna-Tanishq](https://github.com/Khanna-Tanishq)

---

<div align="center">

⭐ **If you found this project interesting, consider giving it a star!** ⭐

</div>
