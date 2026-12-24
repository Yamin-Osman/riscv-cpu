`default_nettype none

module imem #(parameter HEXFILE = "tb/imem_test.hex")(input [31:0]addr, output [31:0]instr);
reg [31:0]mem[0:255];
initial $readmemh(HEXFILE, mem);
assign instr = mem[addr[9:2]];
endmodule