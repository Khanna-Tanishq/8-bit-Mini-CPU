module acc (
    input  wire       clk,
    input  wire       rst,
    input  wire       we,
    input  wire [7:0] d,
    output reg  [7:0] q
);
    always @(posedge clk or posedge rst) begin
        if (rst)
            q <= 8'h00;
        else if (we)
            q <= d;
    end
endmodule
