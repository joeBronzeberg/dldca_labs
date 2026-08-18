`timescale 1ns/1ps
`include "rca_Nbit.v"
module tb_rca_32_bit;

parameter N = 32;

// declare your signals as reg or wire
reg [N-1:0] A,B;
reg cin;

wire [N-1:0] S;
wire cout;

initial begin	

// write the stimuli conditions
    $monitor(A,B,S);

    A = 32'b00000000000000000000000000000100; B = 32'b00000000000000000000000000001000; cin = 1'b0; #20;

    A = 32'b00000000000000000000000000011001; B = 32'b00000000000000000000000000000110; cin = 1'b0; #20;

    A = 32'b00000000000000000000000000000111; B = 32'b00000000000000000000000000001110; cin = 1'b0; #20;

    A = 32'b00000000000000000000000000100101; B = 32'b00000000000000000000000000101010; cin = 1'b0; #20;

end

rca_Nbit #(.N(N)) dut(.a(A), .b(B), .cin(cin), .S(S), .cout(cout));


initial begin
    $dumpfile("rca_32bit.vcd");
    $dumpvars(0, tb_rca_32_bit);
end

endmodule
