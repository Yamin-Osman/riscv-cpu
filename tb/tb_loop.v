`default_nettype none

module tb();
    reg clk = 0;
    always #5 clk = ~clk;
    reg reset;
    integer errors = 0;

    cpu #(.HEXFILE("tb/loop_test.hex")) tub(.clk(clk), .reset(reset));

    task check(input [4:0] r, input [31:0] expected);
    begin
        if (tub.regfile_unit.regs[r] !== expected) begin
            $display("FAIL, R = %0d, GOT = %0d, EXPECTED = %0d", r, tub.regfile_unit.regs[r], expected);
            errors = errors + 1;
        end
    end
    endtask

    always @(negedge clk)
        if (tub.pc_src === 1) $display("jump: pc = %h, x5 = %0d, x6 = %0d", tub.pc, tub.regfile_unit.regs[5], tub.regfile_unit.regs[6]);

    initial begin
        reset = 1;
        @(negedge clk);
        reset = 0;
        repeat (20) @(negedge clk);

        check(5'd5, 32'd0);
        check(5'd6, 32'd15);
        check(5'd7, 32'd99);

        if (errors == 0) $display("PASSED");
        else $display("%0d ERRORS FOUND", errors);
        $finish;
    end
endmodule