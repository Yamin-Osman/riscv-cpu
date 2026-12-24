`default_nettype none

module control(
    input [6:0] opcode,
    output reg reg_write,
    output reg alu_src,
    output reg [2:0] imm_src,
    output reg [3:0] alu_op);

    localparam OP_REG = 7'b0110011;   // add, sub, and, or...
    localparam OP_IMM = 7'b0010011;   // addi, andi, ori...

    always @(*) begin
        // safe values first
        reg_write = 0;
        alu_src   = 0;
        imm_src   = 0;
        alu_op    = 0;

        case (opcode)
            OP_REG: begin
                reg_write = 1;
                alu_src = 0;
                alu_op = 0;
            end
            OP_IMM: begin
                reg_write = 1;
                alu_src = 1;
                imm_src = 0;
                alu_op = 0; 
            end
        endcase
    end
endmodule