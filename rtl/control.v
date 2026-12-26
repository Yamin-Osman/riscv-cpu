`default_nettype none

module control(
    input [6:0] opcode,
    input [2:0] funct3,
    input [6:0] funct7,
    output reg reg_write,
    output reg alu_src,
    output reg [2:0] imm_src,
    output reg [3:0] alu_op,
    output reg mem_write,
    output reg mem_to_reg,
    output reg is_branch,
    output reg is_jump,
    output reg is_jalr,
    output reg is_lui,
    output reg is_auipc,
    output reg is_halt);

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

    localparam OP_REG = 7'b0110011;
    localparam OP_IMM = 7'b0010011;
    localparam OP_LOAD = 7'b0000011;
    localparam OP_STORE = 7'b0100011;
    localparam OP_BRANCH = 7'b1100011;
    localparam OP_JAL = 7'b1101111;
    localparam OP_JALR = 7'b1100111;
    localparam OP_LUI = 7'b0110111;
    localparam OP_AUIPC = 7'b0010111;
    localparam OP_SYSTEM = 7'b1110011;

    always @(*) begin
        // safe values first
        reg_write = 0;
        alu_src = 0;
        imm_src = 0;
        alu_op = 0;
        mem_write = 0;
        mem_to_reg = 0;
        is_branch = 0;
        is_jump = 0;
        is_jalr = 0;
        is_lui = 0;
        is_auipc = 0;
        is_halt = 0;


        case (opcode)
            OP_REG: begin
                reg_write = 1;
                alu_src = 0;
                case (funct3)
                    3'b000: alu_op = funct7[5] ? ALU_SUB : ALU_ADD;
                    3'b001: alu_op = ALU_SLL;
                    3'b010: alu_op = ALU_SLT;
                    3'b011: alu_op = ALU_SLTU;
                    3'b100: alu_op = ALU_XOR;
                    3'b101: alu_op = funct7[5] ? ALU_SRA : ALU_SRL;
                    3'b110: alu_op = ALU_OR;
                    3'b111: alu_op = ALU_AND;
                endcase

            end
            OP_IMM: begin
                reg_write = 1;
                alu_src = 1;
                imm_src = 0;
                case (funct3)
                    3'b000: alu_op = ALU_ADD;
                    3'b001: alu_op = ALU_SLL;
                    3'b010: alu_op = ALU_SLT;
                    3'b011: alu_op = ALU_SLTU;
                    3'b100: alu_op = ALU_XOR;
                    3'b101: alu_op = funct7[5] ? ALU_SRA : ALU_SRL;
                    3'b110: alu_op = ALU_OR;
                    3'b111: alu_op = ALU_AND;
                endcase 
            end
            OP_LOAD: begin
                reg_write = 1;
                alu_src = 1;
                imm_src = 3'd0;
                alu_op = ALU_ADD;
                mem_to_reg = 1;
            end
            OP_STORE: begin
                alu_src = 1;
                imm_src = 3'd1;
                alu_op = ALU_ADD;
                mem_write = 1;
            end
            OP_BRANCH: begin
                is_branch = 1;
                imm_src = 3'd2;
            end
            OP_JAL: begin
                is_jump = 1;
                reg_write = 1;
                imm_src = 3'd4;
            end
            OP_JALR: begin
                is_jump = 1;
                is_jalr = 1;
                reg_write = 1;
                alu_src = 1;
                alu_op = ALU_ADD;
                imm_src = 3'd0;
            end
            OP_LUI: begin
                is_lui = 1;
                reg_write = 1;
                imm_src = 3'd3;
            end
            OP_AUIPC: begin
                is_auipc = 1;
                reg_write = 1;
                imm_src = 3'd3;
            end
            OP_SYSTEM: is_halt = 1;
        endcase
    end
endmodule