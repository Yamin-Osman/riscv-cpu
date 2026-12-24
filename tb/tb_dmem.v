`default_nettype none

module tb();
    reg clk = 0;
    always #5 clk = ~clk;
    reg we;
    reg [31:0]addr;
    reg [31:0]wdata;
    wire [31:0]rdata;
    integer errors = 0;

    dmem tub(.clk(clk), .we(we), .funct3(3'b010), .addr(addr), .wdata(wdata), .rdata(rdata));

    task check(input [31:0]a, input enable, input [31:0]w, input [31:0]expected);
        begin
            addr = a;
            we = enable;
            wdata = w;

            @(negedge clk);

            if (rdata !== expected) begin
                $display("FAIL, ADDR = %h, WE = %h, WDATA = %h GOT = %h, EXPECTED = %h", addr, we, wdata, rdata, expected);
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        check(32'd0, 1'b0, 32'd0, 32'h11111111);
        check(32'd4, 1'b0, 32'd0, 32'h22222222);
        check(32'd8, 1'b1, 32'hCAFEF0D0, 32'hCAFEF0D0);
        check(32'd4, 1'b0, 32'd99, 32'h22222222);
        check(32'd8, 1'b0, 32'd0, 32'hCAFEF0D0);
        check(32'h100, 1'b1, 32'd7, 32'h7);
        check(32'd0, 1'b0, 32'd0, 32'h11111111);

        if (errors == 0) $display("PASSED");
        else $display("%d ERRORS FOUND", errors);
        $finish;
    end
endmodule