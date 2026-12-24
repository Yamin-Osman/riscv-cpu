`default_nettype none

module dmem(input clk, input we, input [2:0]funct3, input [31:0]addr, input [31:0]wdata, output [31:0]rdata);
reg [31:0]mem[0:255];
initial $readmemh("tb/dmem_test.hex", mem);
assign rdata = mem[addr[9:2]];

localparam DMEM_SB = 3'b000;
localparam DMEM_SH = 3'b001;
localparam DMEM_SW = 3'b010;

always @(posedge clk) begin
    if (we) begin
        case (funct3)
            DMEM_SB: begin
                case (addr[1:0])
                    2'd0: mem[addr[9:2]][7:0] <= wdata[7:0];
                    2'd1: mem[addr[9:2]][15:8] <= wdata[7:0];
                    2'd2: mem[addr[9:2]][23:16] <= wdata[7:0];
                    2'd3: mem[addr[9:2]][31:24] <= wdata[7:0];
                endcase
            end
            DMEM_SH: begin
                case (addr[1])
                    1'b0: mem[addr[9:2]][15:0] <= wdata[15:0];
                    1'b1: mem[addr[9:2]][31:16] <= wdata[15:0];
                endcase
            end
            DMEM_SW: mem[addr[9:2]] <= wdata;
        endcase
    end
end
endmodule