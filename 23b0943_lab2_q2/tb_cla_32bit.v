`timescale 1ns/1ps
`include "cla_Nbit.v"
module tb_cla_32bit;

parameter N = 32;     /*Change this to 16 if you want to test CLA 16-bit*/

// declare your signals as reg or wire
reg [N-1:0] A,B;
reg cin;

wire [N-1:0] S;
wire cout, Pout, Gout;

initial begin

// write the stimuli conditions
    $monitor(A,B,S);
    
    A = 32'b00000000000000000000000000000100; B = 32'b00000000000000000000000000001000; cin = 1'b0; #20;

    A = 32'b00000000000000000000000000011001; B = 32'b00000000000000000000000000000110; cin = 1'b0; #20;

    A = 32'b00000000000000000000000000000111; B = 32'b00000000000000000000000000001110; cin = 1'b0; #20;

    A = 32'b00000000000000000000000000100101; B = 32'b00000000000000000000000000101010; cin = 1'b0; #20;

end

CLA_32bit dut (.a(A), .b(B), .cin(cin), .sum(S), .cout(cout), .Pout(Pout), .Gout(Gout));


initial begin
    $dumpfile("cla_32bit.vcd");
    $dumpvars(0, tb_cla_32bit);
end

endmodule
