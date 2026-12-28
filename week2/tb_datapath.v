`timescale 1ns/1ps

module tb_datapath;
    reg         clk = 0;
    reg         rst = 1;
    reg         halt = 0;
    reg         pc_sel = 0;
    reg  [7:0]  target_addr = 8'h00;
    wire [7:0]  pc_out;
    wire [11:0] instr;

    reg         dmem_we = 0;
    reg  [7:0]  dmem_addr = 8'h00;
    reg  [7:0]  dmem_wdata = 8'h00;
    wire [7:0]  dmem_rdata;

    reg         acc_we = 0;
    wire [7:0]  acc_out;

    reg  [1:0]  alu_op = 2'b00;
    reg  [7:0]  alu_b = 8'h00;
    wire [7:0]  alu_result;
    wire        alu_zero;

    integer errors = 0;

    pc   u_pc   (.clk(clk), .rst(rst), .halt(halt), .pc_sel(pc_sel), .target_addr(target_addr), .pc_out(pc_out));
    imem u_imem (.addr(pc_out), .instr(instr));
    dmem u_dmem (.clk(clk), .we(dmem_we), .addr(dmem_addr), .wdata(dmem_wdata), .rdata(dmem_rdata));
    acc  u_acc  (.clk(clk), .rst(rst), .we(acc_we), .d(alu_result), .q(acc_out));
    alu  u_alu  (.a(acc_out), .b(alu_b), .alu_op(alu_op), .result(alu_result), .zero(alu_zero));

    always #5 clk = ~clk;

    task check_eq(input [7:0] got, input [7:0] exp, input [127:0] label);
        begin
            if (got !== exp) begin
                $display("[FAIL] %0s: got 0x%02h, expected 0x%02h", label, got, exp);
                errors = errors + 1;
            end else begin
                $display("[PASS] %0s: 0x%02h", label, got);
            end
        end
    endtask

    initial begin
        $dumpfile("datapath.vcd");
        $dumpvars(0, tb_datapath);

        // Reset
        #12 rst = 0;

        // 1. Test PC + IMEM ($readmemh check)
        check_eq(pc_out, 8'h00, "PC reset");
        if (instr !== 12'h100) begin
            $display("[FAIL] IMEM[0]: got 0x%03h, expected 0x100", instr);
            errors = errors + 1;
        end else $display("[PASS] IMEM[0]: 0x100");

        // Advance PC to 0x01 and jump to 0x04
        #10;
        check_eq(pc_out, 8'h01, "PC inc");
        pc_sel = 1; target_addr = 8'h04;
        #10;
        pc_sel = 0;
        check_eq(pc_out, 8'h04, "PC jump");

        // 2. Test ALU (PASS_B) + ACC write (LOADI 10)
        alu_op = 2'b11; alu_b = 8'd10; acc_we = 1;
        #10;
        check_eq(acc_out, 8'd10, "ACC load 10");

        // 3. Test ALU (ADD) -> 10 + 5 = 15
        alu_op = 2'b00; alu_b = 8'd5;
        #10;
        check_eq(acc_out, 8'd15, "ALU ADD 10+5");

        // 4. Test ALU (SUB) -> 15 - 15 = 0 (Zero flag = 1)
        alu_op = 2'b01; alu_b = 8'd15;
        #1;
        if (alu_zero !== 1'b1) begin
            $display("[FAIL] ALU Zero flag expected 1");
            errors = errors + 1;
        end else $display("[PASS] ALU Zero flag == 1");
        #9;
        check_eq(acc_out, 8'd0, "ALU SUB 15-15");

        // 5. Test DMEM write/read
        acc_we = 0;
        dmem_we = 1; dmem_addr = 8'h00; dmem_wdata = 8'd55;
        #10;
        dmem_we = 0;
        #2;
        check_eq(dmem_rdata, 8'd55, "DMEM[0] R/W 55");

        if (errors == 0)
            $display("\nALL WEEK 2 DATAPATH TESTS PASSED!");
        else
            $display("\nFAILED WITH %0d ERRORS.", errors);

        $finish;
    end
endmodule
