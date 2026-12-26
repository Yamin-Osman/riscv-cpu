`default_nettype none

module branch(
    input [2:0] funct3,
    input [31:0] a,
    input [31:0] b,
    output reg branch_out);

    localparam BRANCH_BEQ = 3'b000;
    localparam BRANCH_BNE = 3'b001;
    localparam BRANCH_BLT = 3'b100;
    localparam BRANCH_BGE = 3'b101;
    localparam BRANCH_BLTU = 3'b110;
    localparam BRANCH_BGEU = 3'b111;

    always @(*) begin
        case (funct3)
            BRANCH_BEQ: branch_out = a == b;
            BRANCH_BNE: branch_out = a != b;
            BRANCH_BLT: branch_out = $signed(a) < $signed(b);
            BRANCH_BGE: branch_out = $signed(a) >= $signed(b);
            BRANCH_BLTU: branch_out = a < b;
            BRANCH_BGEU: branch_out = a >= b;
            default: branch_out = 0;
        endcase
    end
endmodule