module control_unit (
    input  wire [3:0] opcode,
    input  wire       zero,
    output reg        pc_sel,     // 0: PC + 1, 1: target address
    output reg  [1:0] alu_op,     // 00: ADD, 01: SUB, 10: AND, 11: PASS_B
    output reg        alu_src,    // 0: immediate (operand), 1: memory (dmem_rdata)
    output reg        acc_we,     // 1: write ALU result to Accumulator
    output reg        dmem_we,    // 1: write Accumulator to Data Memory
    output reg        halt        // 1: stop PC
);
    always @(*) begin
        // Safe defaults
        pc_sel  = 1'b0;
        alu_op  = 2'b00;
        alu_src = 1'b0;
        acc_we  = 1'b0;
        dmem_we = 1'b0;
        halt    = 1'b0;

        case (opcode)
            4'h0: begin // NOP
            end
            4'h1: begin // LOADI imm
                alu_op  = 2'b11; // PASS_B
                alu_src = 1'b0;  // imm
                acc_we  = 1'b1;
            end
            4'h2: begin // LOAD addr
                alu_op  = 2'b11; // PASS_B
                alu_src = 1'b1;  // MEM[addr]
                acc_we  = 1'b1;
            end
            4'h3: begin // STORE addr
                dmem_we = 1'b1;
            end
            4'h4: begin // ADD addr
                alu_op  = 2'b00; // ADD
                alu_src = 1'b1;  // MEM[addr]
                acc_we  = 1'b1;
            end
            4'h5: begin // ADDI imm
                alu_op  = 2'b00; // ADD
                alu_src = 1'b0;  // imm
                acc_we  = 1'b1;
            end
            4'h6: begin // SUB addr
                alu_op  = 2'b01; // SUB
                alu_src = 1'b1;  // MEM[addr]
                acc_we  = 1'b1;
            end
            4'h7: begin // SUBI imm
                alu_op  = 2'b01; // SUB
                alu_src = 1'b0;  // imm
                acc_we  = 1'b1;
            end
            4'h8: begin // AND addr
                alu_op  = 2'b10; // AND
                alu_src = 1'b1;  // MEM[addr]
                acc_we  = 1'b1;
            end
            4'h9: begin // JMP target
                pc_sel  = 1'b1;
            end
            4'hA: begin // JZ target
                if (zero)
                    pc_sel = 1'b1;
            end
            4'hF: begin // HALT
                halt = 1'b1;
            end
            default: begin
            end
        endcase
    end
endmodule
