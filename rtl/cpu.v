`default_nettype none

module cpu #(parameter HEXFILE = "tb/cpu_test.hex")(input clk, input reset);

    // pc wires
    wire [31:0] pc;
    wire [31:0] pc_plus4;
    wire [31:0] target;
    wire pc_src;

    // instruction wires
    wire [31:0] instr;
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
    wire mem_write;
    wire mem_to_reg;
    wire is_branch;
    wire is_jump;
    wire is_jalr;
    wire is_lui;
    wire is_auipc;
    wire is_halt;

    // data wires
    wire [31:0] rd1;
    wire [31:0] rd2;
    wire [31:0] imm;
    wire [31:0] alu_b;
    wire [31:0] alu_out;
    wire [31:0] rdata;
    wire [31:0] load_out;
    wire [31:0] result;
    wire branch_out;

    // muxes and small logic
    assign target = is_halt ? pc :
                    is_jalr ? {alu_out[31:1], 1'b0} : pc + imm;
    assign pc_src = (is_branch & branch_out) | is_jump | is_halt;
    assign alu_b = alu_src ? imm : rd2;
    assign result = is_auipc ? target :
                    is_lui ? imm :
                    is_jump ? pc_plus4 : 
                    mem_to_reg ? load_out : alu_out;

    // get the instruction
    pc pc_unit(.clk(clk), .reset(reset), .pc_src(pc_src), .target(target), .pc(pc), .pc_plus4(pc_plus4));
    imem #(.HEXFILE(HEXFILE)) imem_unit(.addr(pc), .instr(instr));

    // decode instruction, read registers, and generate immediate
    control control_unit(.opcode(opcode), .funct3(funct3), .funct7(funct7), .reg_write(reg_write), .alu_src(alu_src), .imm_src(imm_src), .alu_op(alu_op), .mem_write(mem_write), .mem_to_reg(mem_to_reg), .is_branch(is_branch), .is_jump(is_jump), .is_jalr(is_jalr), .is_lui(is_lui), .is_auipc(is_auipc), .is_halt(is_halt));
    immgen immgen_unit(.instr(instr), .imm_src(imm_src), .imm(imm));
    regfile regfile_unit(.clk(clk), .we(reg_write), .wd(result), .rs1(rs1), .rs2(rs2), .rd(rd), .rd1(rd1), .rd2(rd2));

    // math and logic
    alu alu_unit(.alu_op(alu_op), .a(rd1), .b(alu_b), .out(alu_out));
    branch branch_unit(.funct3(funct3), .a(rd1), .b(rd2), .branch_out(branch_out));

    // memory
    dmem dmem_unit(.clk(clk), .we(mem_write), .funct3(funct3), .addr(alu_out), .wdata(rd2), .rdata(rdata));
    load load_unit(.word(rdata), .offset(alu_out[1:0]), .funct3(funct3), .out(load_out));

endmodule