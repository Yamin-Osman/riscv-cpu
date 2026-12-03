`default_nettype none

module alu (input [3:0] alu_op, input [31:0] a, input [31:0] b, output reg [31:0] out);
    localparam ALU_ADD = 4'd0;
    localparam ALU_SUB = 4'd1;
    localparam ALU_AND = 4'd2;
    localparam ALU_OR = 4'd3;
    localparam ALU_XOR = 4'd4;
    localparam ALU_SLL = 4'd5;
    localparam ALU_SRL = 4'd6;
    localparam ALU_SRA = 4'd7;
    localparam ALU_SLT = 4'd8;
    localparam ALU_SLTU = 4'd9;

    always@(*) begin
        case (alu_op)
            ALU_ADD: out = a + b;
            ALU_SUB: out = a - b;
            ALU_AND: out = a & b;
            ALU_OR: out = a | b;
            ALU_XOR: out = a ^ b;
            ALU_SLL: out = a << b[4:0];
            ALU_SRL: out = a >> b[4:0];
            ALU_SRA: out = $signed(a) >>> b[4:0];
            ALU_SLT: out = $signed(a) < $signed(b);
            ALU_SLTU: out = a < b;
            default: out = 0;
        endcase
    end
endmodule

