module pc (
    input  wire       clk,
    input  wire       rst,
    input  wire       halt,
    input  wire       pc_sel,     // 0: PC + 1, 1: target address
    input  wire [7:0] target_addr,
    output reg  [7:0] pc_out
);
    always @(posedge clk or posedge rst) begin
        if (rst)
            pc_out <= 8'h00;
        else if (!halt)
            pc_out <= pc_sel ? target_addr : (pc_out + 8'd1);
    end
endmodule
