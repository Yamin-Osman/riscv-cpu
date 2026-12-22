module tb();
    reg [31:0] instr;
    reg [2:0] imm_src;
    wire [31:0] imm;
    integer errors = 0;

    immgen tub(.instr(instr), .imm_src(imm_src), .imm(imm));

    task check(input [31:0] word, input [2:0] src, input [31:0] expected);
        begin
            instr = word;
            imm_src = src;
            
            #1

            if (imm !== expected) begin
                $display("FAIL, INSTR = %h, IMM_SRC = %h, GOT = %h, EXPECTED = %h", instr, imm_src, imm, expected);
                errors = errors + 1;
            end
        end
    endtask
    initial begin
        check(32'hFFB30293, 3'd0, -32'd5);
        check(32'h7FF30293, 3'd0, 32'd2047);
        check(32'h00552223, 3'd1, 32'd4);
        check(32'HFE752E23, 3'd1, -32'd4);
        check(32'hFE029CE3, 3'd2, -32'd8);
        check(32'h000000E3, 3'd2, 32'd2048);
        check(32'h123452B7, 3'd3, 32'h12345000);
        check(32'hFFFFF2B7, 3'd3, 32'hFFFFF000);
        check(32'hFF9FF0EF, 3'd4, -32'd8);
        check(32'h001000EF, 3'd4, 32'd2048);

        if (errors == 0) $display("PASSED");
        else $display("%d ERRORS FOUND", errors);
    end

endmodule