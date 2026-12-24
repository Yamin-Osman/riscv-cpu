`default_nettype none

module tb();
    reg clk = 0;
    always #5 clk = ~clk;
    reg reset;
    integer errors = 0;

    cpu tub(.clk(clk), .reset(reset));

    task check(input [4:0] r, input [31:0] expected);
    begin
        if (tub.regfile_unit.regs[r] !== expected) begin
            $display("FAIL, R = %h, GOT = %h, EXPECTED = %h", r, tub.regfile_unit.regs[r], expected);
            errors = errors + 1;
        end
    end
    endtask

    initial begin
        reset = 1;
        @(negedge clk);
        reset = 0;
        repeat (16) @(negedge clk);
        check(4'h6, 20);
        check(4'h7, 22);
        check(4'h5, 42);
        check(4'h8, 40);
        check(5'd12, 32'hFFFFFFF2);
        check(5'd13, 32'hFFFFFFE6);
        check(5'd14, 32'hFFFFFB00);
        check(5'd15, 32'h00000001);
        check(5'd16, 32'h00000000);
        check(5'd17, 32'hFFFFFFEA);
        check(5'd18, 32'h03FFFFFF);
        check(5'd19, 32'hFFFFFFFF);
        check(5'd20, 32'hFFFFFFEE);
        check(5'd21, 32'h00000004);
        
        if (errors == 0) $display("PASSED");
        else $display("%d ERRORS FOUND", errors);
        $finish;
    end
endmodule