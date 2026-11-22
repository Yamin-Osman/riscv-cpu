`timescale 1ns/1ps

module tb();
    reg clk = 0;
    always #5 clk = ~clk;
    reg reset = 0;
    wire [3:0] q;
    counter tub (.clk(clk), .reset(reset), .q(q));

    initial begin
    $dumpfile("counter.vcd");   // name of the capture file
    $dumpvars(0, tb);           // record every signal in module tb and below
    end

    initial begin
        reset = 1;
        @(posedge clk);
        @(negedge clk);
        if (q == 0) $display("PASS");
        else
            $display("FAIL: q = %d", q);
        @(negedge clk);
        
        reset = 0;
        @(posedge clk);
        @(negedge clk);
        if (q == 1) $display("PASS");
        else
            $display("FAIL: q = %d", q);
        @(posedge clk);
        @(negedge clk);
        if (q == 2) $display("PASS");
        else
            $display("FAIL: q = %d", q);
        @(posedge clk);
        @(negedge clk);
        if (q == 3) $display("PASS");
        else
            $display("FAIL: q = %d", q);
        repeat(13)@(posedge clk);
        @(negedge clk);
        if (q == 0) $display("PASS");
        else
            $display("FAIL: q = %d", q);
        $finish;
    end
endmodule