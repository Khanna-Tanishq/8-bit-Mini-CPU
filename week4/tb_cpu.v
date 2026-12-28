`timescale 1ns/1ps

module tb_cpu;
    reg         clk = 0;
    reg         rst = 1;
    wire [7:0]  pc_out;
    wire [11:0] instr;
    wire [7:0]  acc_out;
    wire        zero_flag;
    wire        halt_out;

    integer cycles = 0;

    cpu_top dut (
        .clk       (clk),
        .rst       (rst),
        .pc_out    (pc_out),
        .instr     (instr),
        .acc_out   (acc_out),
        .zero_flag (zero_flag),
        .halt_out  (halt_out)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("cpu.vcd");
        $dumpvars(0, tb_cpu);

        #12 rst = 0;

        // Run until HALT or timeout (max 200 cycles)
        while (!halt_out && cycles < 200) begin
            @(posedge clk);
            #1;
            $display("Cycle %0d | PC=0x%02h | INSTR=0x%03h | A=%0d (0x%02h) | Z=%b | sum(DMEM[0])=%0d",
                     cycles, pc_out, instr, acc_out, acc_out, zero_flag, dut.u_dmem.mem[0]);
            cycles = cycles + 1;
        end

        if (!halt_out) begin
            $display("[FAIL] CPU timed out before hitting HALT!");
        end else if (acc_out == 8'd55 && dut.u_dmem.mem[0] == 8'd55) begin
            $display("\n[PASS] CPU halted cleanly in %0d cycles!", cycles);
            $display("[PASS] Final result: A = %0d (0x%02h), DMEM[0x00] = %0d (0x%02h)",
                     acc_out, acc_out, dut.u_dmem.mem[0], dut.u_dmem.mem[0]);
        end else begin
            $display("\n[FAIL] Expected 55 (0x37), got A=%0d, DMEM[0]=%0d",
                     acc_out, dut.u_dmem.mem[0]);
        end

        $finish;
    end
endmodule
