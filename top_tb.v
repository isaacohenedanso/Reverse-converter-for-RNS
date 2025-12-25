`timescale 1ns / 1ps
module top_tb;
    parameter n = 3;
    reg  [n: 0] R1;
    reg  [n-1: 0] R0, R_1;
    wire [3*n-1: 0] N;

    top dut (.R1(R1), .R0(R0), .R_1(R_1), .N(N));

    integer i, pass, fail;
    initial begin
        $dumpfile("top.vcd");
        $dumpvars(0);
        pass = 0;
        fail = 0;
        for(i = 0; i <(2**(3*n) - (2**n)); i = i + 1) begin
            R1 = i % 9;
            R0 = i % 8;
            R_1 = i % 7;
            #10
            if(N == i[3*n-1:0])
                pass = pass + 1;
            else begin
                fail = fail + 1;
            $display("failed: expected %0d, got N=%0d", i, N);
            end
        end
        $display("Passes = %0d", pass);
        $display("Fails = %0d", fail);
        $finish;
    end
endmodule
