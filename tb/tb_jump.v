`default_nettype none

module tb();
    reg clk = 0;
    always #5 clk = ~clk;
    reg reset;
    integer errors = 0;

    cpu #(.HEXFILE("tb/jump_test.hex")) tub(.clk(clk), .reset(reset));

    task check(input [4:0] r, input [31:0] expected);
    begin
        if (tub.regfile_unit.regs[r] !== expected) begin
            $display("FAIL, R = %0d, GOT = %0d, EXPECTED = %0d", r, tub.regfile_unit.regs[r], expected);
            errors = errors + 1;
        end
    end
    endtask

    initial begin
        reset = 1;
        @(negedge clk);
        reset = 0;
        repeat (20) @(negedge clk);

        check(5'd1, 32'h00000010);
        check(5'd10, 32'd20);
        check(5'd11, 32'd10);
        check(5'd12, 32'd20);
        check(5'd13, 32'h12345000);
        check(5'd14, 32'h00001018);
        if (tub.pc !== 32'h0000001C) begin
            $display("FAIL, DIDN'T STOP, PC = %h", tub.pc);
            errors = errors + 1;
        end
        if (errors == 0) $display("PASSED");
        else $display("%0d ERRORS FOUND", errors);
        $finish;
    end
endmodule