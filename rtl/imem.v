`default_nettype none

module imem(input [31:0]addr, output [31:0]instr);
reg [31:0]mem[0:255];
initial $readmemh("tb/imem_test.hex", mem);
assign instr = mem[addr[9:2]];
endmodule