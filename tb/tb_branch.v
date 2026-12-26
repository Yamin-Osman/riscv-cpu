module tb();
    reg [31:0] a;
    reg [31:0] b;
    reg [2:0] funct3;
    wire branch_out;
    integer errors = 0;

    branch tub(.funct3(funct3), .a(a), .b(b), .branch_out(branch_out));

    task check(input [2:0]f3, input [31:0]value_a, input [31:0]value_b, input expected);
        begin
            funct3 = f3;
            a = value_a;
            b = value_b;
            
            #1

            if (branch_out !== expected) begin
                $display("FAIL, F3 = %h, A = %h, B = %h, GOT = %h, EXPECTED = %h", f3, a, b, branch_out, expected);
                errors = errors + 1;
            end
        end
    endtask
    initial begin

        // beq, bne
        check(3'b000, 32'd5, 32'd5, 1'b1);
        check(3'b000, 32'd5, 32'd6, 1'b0);
        check(3'b001, 32'd5, 32'd6, 1'b1);
        check(3'b001, 32'd5, 32'd5, 1'b0);
        // blt
        check(3'b100, 32'hFFFFFFFF, 32'd1, 1'b1);
        check(3'b100, 32'd1, 32'hFFFFFFFF, 1'b0);
        check(3'b100, 32'd5, 32'd5, 1'b0);
        // bge
        check(3'b101, 32'hFFFFFFFF, 32'd1, 1'b0);
        check(3'b101, 32'd1, 32'hFFFFFFFF, 1'b1);
        check(3'b101, 32'd5, 32'd5, 1'b1);
        // bltu
        check(3'b110, 32'hFFFFFFFF, 32'd1, 1'b0);
        check(3'b110, 32'd1, 32'hFFFFFFFF, 1'b1);
        check(3'b110, 32'd5, 32'd5, 1'b0);
        // bgeu
        check(3'b111, 32'hFFFFFFFF, 32'd1, 1'b1);
        check(3'b111, 32'd1, 32'hFFFFFFFF, 1'b0);
        check(3'b111, 32'd5, 32'd5, 1'b1);

        if (errors == 0) $display("PASSED");
        else $display("%d ERRORS FOUND", errors);
    end

endmodule