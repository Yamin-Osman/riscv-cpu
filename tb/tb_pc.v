`default_nettype none

module tb();
    reg clk = 0;
    always #5 clk = ~clk;
    reg reset;
    reg pc_src;
    reg [31:0]target;
    wire [31:0]pc;
    wire [31:0]pc_plus4;
    integer errors = 0;

    pc tub(.clk(clk), .reset(reset), .pc_src(pc_src), .target(target), .pc(pc), .pc_plus4(pc_plus4));

    task check(input r, input src, input [31:0]t, input [31:0]expected);
        begin
            reset = r;
            pc_src = src;
            target = t;

            @(negedge clk);

            if ((pc !== expected) | (pc_plus4 !== pc + 4)) begin
                $display("FAIL, RESET = %h, PC_SRC = %h, TARGET = %h GOT = %h, EXPECTED = %h", reset, pc_src, target, pc, expected);
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        check(1'd1, 1'b0, 32'd0, 32'd0);
        check(1'd0, 1'b0, 32'd0, 32'd4);
        check(1'd0, 1'b0, 32'd0, 32'd8);
        check(1'd0, 1'b1, 32'h100, 32'h100);
        check(1'd0, 1'b0, 32'h100, 32'h104);
        check(1'd1, 1'b1, 32'h100, 32'd0);

        if (errors == 0) $display("PASSED");
        else $display("%d ERRORS FOUND", errors);
        $finish;
    end
endmodule