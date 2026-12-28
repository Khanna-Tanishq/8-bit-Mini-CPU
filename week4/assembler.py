#!/usr/bin/env python3
"""
Two-pass assembler for the custom 12-bit 8-bit Mini CPU ISA.
Usage: python3 assembler.py demo.asm program.hex
"""
import sys

OPCODES = {
    "NOP":   0x0,
    "LOADI": 0x1,
    "LOAD":  0x2,
    "STORE": 0x3,
    "ADD":   0x4,
    "ADDI":  0x5,
    "SUB":   0x6,
    "SUBI":  0x7,
    "AND":   0x8,
    "JMP":   0x9,
    "JZ":    0xA,
    "HALT":  0xF,
}

NO_OPERAND = {"NOP", "HALT"}


def parse_value(token, labels):
    if token in labels:
        return labels[token]
    return int(token, 0)  # Supports decimal (10) and hex (0x0A)


def assemble(lines):
    # Pass 1: strip comments/whitespace and collect label addresses
    labels = {}
    instructions = []
    pc = 0

    for raw in lines:
        line = raw.split(";")[0].split("#")[0].strip()
        if not line:
            continue
        if ":" in line:
            label, rest = line.split(":", 1)
            labels[label.strip().upper()] = pc
            line = rest.strip()
            if not line:
                continue
        instructions.append((pc, line))
        pc += 1

    # Pass 2: encode each instruction into 3-hex-digit (12-bit) machine code
    hex_lines = []
    for addr, line in instructions:
        parts = line.replace(",", " ").split()
        mnemonic = parts[0].upper()
        if mnemonic not in OPCODES:
            raise ValueError(f"Line at PC=0x{addr:02X}: unknown instruction '{mnemonic}'")

        opcode = OPCODES[mnemonic]
        if mnemonic in NO_OPERAND:
            operand = 0
        else:
            if len(parts) < 2:
                raise ValueError(f"Line at PC=0x{addr:02X}: '{mnemonic}' requires an operand")
            operand = parse_value(parts[1].upper(), labels)
            if not (0 <= operand <= 0xFF):
                raise ValueError(f"Line at PC=0x{addr:02X}: operand {operand} out of 8-bit range (0..255)")

        word = (opcode << 8) | operand
        hex_lines.append(f"{word:03X}")

    return hex_lines, labels


def main():
    if len(sys.argv) != 3:
        print("Usage: python3 assembler.py <input.asm> <output.hex>")
        sys.exit(1)

    in_path, out_path = sys.argv[1], sys.argv[2]
    with open(in_path, "r") as f:
        hex_lines, labels = assemble(f.readlines())

    with open(out_path, "w") as f:
        for h in hex_lines:
            f.write(h + "\n")

    print(f"Assembled {len(hex_lines)} instructions -> {out_path}")
    if labels:
        print("Labels:", {k: f"0x{v:02X}" for k, v in labels.items()})


if __name__ == "__main__":
    main()
