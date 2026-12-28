module cpu_top (
    input  wire       clk,
    input  wire       rst,
    output wire [7:0] pc_out,
    output wire [11:0] instr,
    output wire [7:0] acc_out,
    output wire       zero_flag,
    output wire       halt_out
);
    wire [3:0] opcode  = instr[11:8];
    wire [7:0] operand = instr[7:0];

    wire       pc_sel;
    wire [1:0] alu_op;
    wire       alu_src;
    wire       acc_we;
    wire       dmem_we;
    wire       halt;

    wire [7:0] dmem_rdata;
    wire [7:0] alu_b;
    wire [7:0] alu_result;
    wire       alu_zero;

    reg        z_reg;

    // Store Zero flag from instructions that update the Accumulator
    always @(posedge clk or posedge rst) begin
        if (rst)
            z_reg <= 1'b0;
        else if (acc_we)
            z_reg <= alu_zero;
    end

    assign alu_b     = alu_src ? dmem_rdata : operand;
    assign zero_flag = z_reg;
    assign halt_out  = halt;

    control_unit u_cu (
        .opcode  (opcode),
        .zero    (z_reg),
        .pc_sel  (pc_sel),
        .alu_op  (alu_op),
        .alu_src (alu_src),
        .acc_we  (acc_we),
        .dmem_we (dmem_we),
        .halt    (halt)
    );

    pc u_pc (
        .clk         (clk),
        .rst         (rst),
        .halt        (halt),
        .pc_sel      (pc_sel),
        .target_addr (operand),
        .pc_out      (pc_out)
    );

    imem u_imem (
        .addr  (pc_out),
        .instr (instr)
    );

    dmem u_dmem (
        .clk   (clk),
        .we    (dmem_we),
        .addr  (operand),
        .wdata (acc_out),
        .rdata (dmem_rdata)
    );

    acc u_acc (
        .clk (clk),
        .rst (rst),
        .we  (acc_we),
        .d   (alu_result),
        .q   (acc_out)
    );

    alu u_alu (
        .a      (acc_out),
        .b      (alu_b),
        .alu_op (alu_op),
        .result (alu_result),
        .zero   (alu_zero)
    );
endmodule
