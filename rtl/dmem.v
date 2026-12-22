`default_nettype none

module dmem(input clk, input we, input [31:0]addr, input [31:0]wdata, output [31:0]rdata);
reg [31:0]mem[0:255];
initial $readmemh("tb/dmem_test.hex", mem);
assign rdata = mem[addr[9:2]];

always@(posedge clk) begin
    if (we) mem[addr[9:2]] <= wdata;
end
endmodule