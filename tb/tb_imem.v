module tb();
    reg [31:0] addr;
    wire [31:0] instr;
    integer errors = 0;

    imem tub(.addr(addr), .instr(instr));

    task check(input [31:0]a, input [31:0] expected);
        begin
            addr = a;
            
            #1

            if (instr !== expected) begin
                $display("FAIL, ADDR = %h, GOT = %h, EXPECTED = %h", addr, instr, expected);
                errors = errors + 1;
            end
        end
    endtask
    initial begin
        check(32'h0, 32'hFFB30293);
        check(32'h4, 32'h00552223);
        check(32'h8, 32'h409403B3);
        check(32'h100, 32'h00628663);

        if (errors == 0) $display("PASSED");
        else $display("%d ERRORS FOUND", errors);
    end

endmodule