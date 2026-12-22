module tb();
    reg [31:0] a;
    reg [31:0] b;
    wire [31:0] out;
    reg [3:0] alu_op;
    integer errors = 0;

    alu tub(.alu_op(alu_op), .a(a), .b(b), .out(out));

    task check(input [3:0] op, input [31:0] x, input [31:0] y, input [31:0] expected);
        begin
            alu_op = op;
            a = x;
            b = y;
            
            #1

            if (out !== expected) begin
                $display("FAIL, OP = %h, A = %h, B = %h GOT = %h, EXPECTED = %h", alu_op, x, y, out, expected);
                errors = errors + 1;
            end
        end
    endtask
    initial begin
        check(4'd0, 32'h00000001, 32'h00000001, 32'h00000002);
        check(4'd1, 32'h00000000, 32'h00000001, 32'hFFFFFFFF);
        check(4'd2, 32'b1, 32'b1, 32'b1);
        check(4'd3, 32'b0, 32'b0, 32'b0);
        check(4'd4, 32'b1, 32'b0, 32'b1);
        check(4'd5, 32'b1, 32'b1, 32'b10);
        check(4'd6, 32'hF0000000, 32'h00000008, 32'h00F00000);
        check(4'd7, 32'hF0000000, 32'h00000008, 32'hFFF00000);
        check(4'd8, 32'hF0000000, 32'h00000008, 32'h00000001);
        check(4'd9, 32'hF0000000, 32'h00000008, 32'h00000000);

        if (errors == 0) $display("PASSED");
        else $display("%d ERRORS FOUND", errors);
    end

endmodule