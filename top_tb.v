`timescale 1ns / 1ps
module top_tb;
    parameter n = 3;
    reg  [n-1: 0] R1, R0, R_1;
    wire [3*n-1: 0] N;

    top dut (.R1(R1), .R0(R0), .R_1(R_1), .N(N));
    initial begin
        $dumpfile("top.vcd");
        $dumpvars(0);
        $monitor("T=%0t | R1=%0b R0=%0b R_1=%0b | N=%0d", $time, R1, R0, R_1, N);

        R1 = 4;
        R0 = 6;
        R_1 = 3;
        #10;
        R1 = 7;
        R0 = 2;
        R_1 = 1;
        #10;
        R1 = 5;
        R0 = 2;
        R_1 = 1;
        #10;

        $finish;
    end
endmodule
