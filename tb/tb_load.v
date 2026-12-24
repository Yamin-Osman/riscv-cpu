module tb();
    reg [31:0] word;
    reg [1:0] offset;
    reg [2:0] funct3;
    wire [31:0] out;
    integer errors = 0;

    load tub(.word(word), .offset(offset), .funct3(funct3), .out(out));

    task check(input [2:0]f3, input [1:0]o, input [31:0]expected);
        begin
            funct3 = f3;
            offset = o;
            
            #1

            if (out !== expected) begin
                $display("FAIL, WORD = %h, OFFSET = %h, FUNCT3 = %h, GOT = %h, EXPECTED = %h", word, offset, funct3, out, expected);
                errors = errors + 1;
            end
        end
    endtask
    initial begin
        word = 32'h9AA23380;

        check(3'b000, 2'd0, 32'hFFFFFF80);
        check(3'b000, 2'd1, 32'h00000033);
        check(3'b000, 2'd2, 32'hFFFFFFA2);
        check(3'b000, 2'd3, 32'hFFFFFF9A);
        check(3'b100, 2'd0, 32'h00000080);
        check(3'b100, 2'd3, 32'h0000009A);
        check(3'b001, 2'd0, 32'h00003380);
        check(3'b001, 2'd2, 32'hFFFF9AA2);
        check(3'b101, 2'd2, 32'h00009AA2);
        check(3'b010, 2'd0, 32'h9AA23380);

        if (errors == 0) $display("PASSED");
        else $display("%d ERRORS FOUND", errors);
    end

endmodule