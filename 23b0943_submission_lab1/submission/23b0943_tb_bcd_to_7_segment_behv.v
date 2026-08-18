`timescale 1ns / 1ns
`include "23b0943_bcd_to_7_segment_behv.v"

module bcd_to_7_segment_behv_tb;

reg x1,x2,x3,x4;
wire A,B,C,D,E,F,G;

bcd_to_7_segment_behv uut(x1,x2,x3,x4,A,B,C,D,E,F,G);

initial begin

    $dumpfile("23b0943_bcd_to_7_segment_behv_tb.vcd");
    $dumpvars( 0 , bcd_to_7_segment_behv_tb);

    $display("Roll Number: 23B0943 Name: Shaik Sahil Chanda");

    $monitor("time=%0t | x1=%b, x2=%b, x3=%b, x4=%b, A=%b, B=%b, C=%b, D=%b, E=%b, F=%b, G=%b", $time, x1, x2, x3, x4, A, B, C, D, E, F, G);

    x1 = 0; x2 = 0; x3 = 0; x4 = 0;
    #10;

    x1 = 0; x2 = 0; x3 = 0; x4 = 1;
    #10;

    x1 = 0; x2 = 0; x3 = 1; x4 = 0;
    #10;

    x1 = 0; x2 = 0; x3 = 1; x4 = 1;
    #10;

    x1 = 0; x2 = 1; x3 = 0; x4 = 0;
    #10;

    x1 = 0; x2 = 1; x3 = 0; x4 = 1;
    #10;

    x1 = 0; x2 = 1; x3 = 1; x4 = 0;
    #10;

    x1 = 0; x2 = 1; x3 = 1; x4 = 1;
    #10;

    
    x1 = 1; x2 = 0; x3 = 0; x4 = 0;
    #10;

    x1 = 1; x2 = 0; x3 = 0; x4 = 1;
    #10;

end

endmodule