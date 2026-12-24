`default_nettype none

module cpu(input clk, input reset);

    wire [31:0] pc;
    wire [31:0] pc_plus4;
    wire [31:0] instr;

    pc pc_unit(.clk(clk), .reset(reset), .pc_src(1'b0), .target(32'd0), .pc(pc), .pc_plus4(pc_plus4));
    imem #(.HEXFILE("tb/cpu_test.hex")) imem_unit(.addr(pc), .instr(instr));

    // instruction wires
    wire [6:0] opcode = instr[6:0];    
    wire [4:0] rd = instr[11:7];    
    wire [2:0] funct3 = instr[14:12];    
    wire [4:0] rs1 = instr[19:15];    
    wire [4:0] rs2 = instr[24:20];    
    wire [6:0] funct7 = instr[31:25];

    // control wires
    wire reg_write;
    wire alu_src;
    wire [2:0] imm_src;
    wire [3:0] alu_op;
    wire mem_to_reg;
    wire mem_write;

    // data wires
    wire [31:0] rd1;
    wire [31:0] rd2;
    wire [31:0] imm;
    wire [31:0] alu_out;
    wire [31:0] rdata;
    wire [31:0] load_out;

    control control_unit(.opcode(opcode), .funct3(funct3), .funct7(funct7), .reg_write(reg_write), .alu_src(alu_src), .imm_src(imm_src), .alu_op(alu_op), .mem_write(mem_write), .mem_to_reg(mem_to_reg));
    
    immgen immgen_unit(.instr(instr), .imm_src(imm_src), .imm(imm));

    load load_unit(.word(rdata), .offset(alu_out[1:0]), .funct3(funct3), .out(load_out));

    wire [31:0]alu_b = alu_src ? imm : rd2;
    wire [31:0]result = mem_to_reg ? load_out : alu_out;

    alu alu_unit(.alu_op(alu_op), .a(rd1), .b(alu_b), .out(alu_out));

    dmem dmem_unit(.clk(clk), .we(mem_write), .funct3(funct3), .addr(alu_out), .wdata(rd2), .rdata(rdata));

    regfile regfile_unit(.clk(clk), .we(reg_write), .wd(result), .rs1(rs1), .rs2(rs2), .rd(rd), .rd1(rd1), .rd2(rd2));

    

    

    
endmodule