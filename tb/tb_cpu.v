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

    task check_mem(input [7:0] slot, input [31:0] expected);
    begin
        if (tub.dmem_unit.mem[slot] !== expected) begin
            $display("FAIL, SLOT = %0d, GOT = %h, EXPECTED = %h", slot, tub.dmem_unit.mem[slot], expected);
            errors = errors + 1;
        end
    end
    endtask



    initial begin
        reset = 1;
        @(negedge clk);
        reset = 0;
        repeat (36) @(negedge clk);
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
        check(5'd22, 32'hFFFFFFE7);
        check(5'd23, 32'h0000000C);
        check(5'd24, 32'hFFFFFFED);
        check(5'd25, 32'h00000013);
        check(5'd26, 32'h00000001);
        check(5'd27, 32'h00000000);
        check(5'd28, 32'hFFFFFEC0);
        check(5'd29, 32'h0FFFFFFE);
        check(5'd30, 32'hFFFFFFFE);
        check(5'd1, 32'h22222222);
        check(5'd3, 32'd42);
        check(5'd4, 32'hFFFFFFEC);
        check(5'd9, 32'h11111111);
        check(5'd31, 32'hFFFFFFEC);      // lb after sb
        check_mem(8'd12, 32'h002AEC22);

        if (errors == 0) $display("PASSED");
        else $display("%d ERRORS FOUND", errors);
        $finish;
    end
endmodule