`default_nettype none

module load(input [31:0] word, input [1:0] offset, input [2:0] funct3,
            output reg [31:0] out);

    localparam LOAD_LB = 3'b000;
    localparam LOAD_LH = 3'b001;
    localparam LOAD_LW = 3'b010;
    localparam LOAD_LBU = 3'b100;
    localparam LOAD_LHU = 3'b101;

    reg [7:0]  b;
    reg [15:0] h;

    always @(*) begin
        case (offset)
            2'd0: b = word[7:0];
            2'd1: b = word[15:8];
            2'd2: b = word[23:16];
            2'd3: b = word[31:24];
        endcase

        h = offset[1] ? word[31:16] : word[15:0];

        case (funct3)
            LOAD_LB: out = $signed(b);
            LOAD_LH: out = $signed(h);
            LOAD_LW: out = word;
            LOAD_LBU: out = b;
            LOAD_LHU: out = h;
            default: out = word;
        endcase
    end
endmodule