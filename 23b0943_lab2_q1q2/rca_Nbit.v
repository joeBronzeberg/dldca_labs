module half_adder(
    input a, b,
    output S, cout
);
    assign S = a^b;
    assign cout = a&b;
endmodule


module full_adder(
    input a, b, cin,
    output S, cout
);
    wire g,p,g1;
    half_adder HA1(.a(a),.b(b),.S(p),.cout(g));
    half_adder HA2(.a(p),.b(cin),.S(S),.cout(g1));
    or OR(cout,g,g1);

endmodule

module rca_Nbit #(parameter N = 32) (a, b, cin, S, cout);
    input [N-1:0] a,b;
    input cin;
    output [N-1:0] S;
    output cout;

    wire [N:0] C;
    
    assign C[0]=cin;

    generate
        genvar i;
        for(i=0;i<N;i=i+1) begin
            full_adder FA(.a(a[i]),.b(b[i]),.cin(C[i]),.S(S[i]),.cout(C[i+1]));
        end
    endgenerate
    
    assign cout = C[N];
endmodule


