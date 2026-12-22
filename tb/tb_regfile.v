`default_nettype none

module tb();
    reg clk = 0;
    always #5 clk = ~clk;
    reg we;
    reg [4:0]rs1;
    reg [4:0]rs2;
    reg [4:0]rd;
    reg [31:0]wd;
    wire [31:0]rd1;
    wire [31:0]rd2;
    integer errors = 0;

    regfile tub(.clk(clk), .we(we), .rs1(rs1), .rs2(rs2), .rd(rd), .wd(wd), .rd1(rd1), .rd2(rd2));

    task check(input [4:0]r, input enable, input [31:0]value);
        begin
            rs1 = r;
            rs2 = r;
            rd = r;
            we = enable;
            wd = value;

            @(negedge clk);
            if (we) begin
                if (r == 0) begin
                    if (rd1 !== 0 || rd2 !== 0) begin
                        $display("FAIL, RS1 = %h, RS2 = %h, WD = %h", rs1, rs2, wd);
                        errors = errors + 1;
                    end
                end
                else begin
                    if (rd1 !== wd || rd2 !== wd) begin
                        $display("FAIL, RS1 = %h, RS2 = %h, WD = %h", rs1, rs2, wd);
                        errors = errors + 1;
                    end
                end
            end
            else begin
                if (rd1 === wd || rd2 === wd) begin
                    $display("FAIL, RS1 = %h, RS2 = %h, WD = %h", rs1, rs2, wd);
                    errors = errors + 1;
                end
            end
        end
    endtask

    initial begin
        check(5'd0, 1'b1, 32'd15);
        check(5'd4, 1'b1, 32'd15);
        check(5'd4, 1'b0, 32'd99);
        if (errors == 0) $display("PASSED");
        else $display("%d ERRORS FOUND", errors);
        $finish;
    end
endmodule