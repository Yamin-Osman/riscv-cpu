`default_nettype none
module pc (input clk, input reset, input pc_src, input [31:0]target, output reg [31:0]pc, output reg [31:0]pc_plus4);
    always@(posedge clk) begin
        if (reset) pc <= 0;
        else if (pc_src) pc <= target;
        else pc <= pc + 32'd4;
    end

    always@(*) begin
        pc_plus4 = pc + 32'd4;
    end
endmodule