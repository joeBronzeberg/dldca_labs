module CLA_4bit(a, b, cin, sum, cout);
    input [3:0] a,b;
    input cin;
    output [3:0] sum;
    output cout;

    wire [3:0] G,P,C;
    assign G = a&b;
    assign P = a^b;

    assign C[0] = cin;
    assign C[1] = G[0] + P[0]&cin;
    assign C[2] = G[1] + P[1]&G[0] + P[1]&P[0]&cin;
    assign C[3] = G[2] + P[2]&G[1] + P[2]&P[1]&G[0] + P[2]&P[1]&P[0]&cin;

    assign sum = P^C;
    assign cout = G[3] + P[3]&G[2] + P[3]&P[2]&G[1] + P[3]&P[2]&P[1]&G[0] + P[3]&P[2]&P[1]&P[0]&cin;

endmodule


module CLA_4bit_P_G(a, b, cin, P, G);
    input [3:0] a,b;
    input cin;
    output P,G;

    wire [3:0] p,g;
    assign p = a^b;
    assign g = a&b;
    assign G = g[3] + p[3]&g[2] + p[3]&p[2]&g[1] + p[3]&p[2]&p[1]&g[0] + p[3]&p[2]&p[1]&p[0]&cin;
    assign P = p[0]&p[1]&p[2]&p[3];
endmodule


module lookahead_carry_unit_16_bit(P0, G0, P1, G1, P2, G2, P3, G3, cin, C4, C8, C12, C16, GF, PF);
    input P0,P1,P2,P3,G0,G1,G2,G3;
    input cin;
    output C4,C8,C12,C16,GF,PF;

    assign C4 = G0|(P0&cin);
    assign C8 = G1|(P1&cin);
    assign C12 = G2|(P2&cin);
    assign C16 = G3|(P3&cin);

endmodule


module CLA_16bit(a, b, cin, sum, cout, Pout, Gout);
    input [15:0] a,b;
    input cin;
    output [15:0] sum;
    output cout;
    output [15:0] Pout,Gout;

    wire [3:0] P,G;
    wire C4,C8,C12, C16;

    generate
        genvar i;
        for(i=0;i<4;i=i+1) begin
        
        end
    endgenerate

    lookahead_carry_unit_16_bit(P[0], G[0], P[1], G[1], P[2], G[2], P[3], G[3], cin, C4, C8, C12, C16, Gout, Pout)

endmodule


module CLA_32bit(a, b, cin, sum, cout, Pout, Gout);

endmodule

module lookahead_carry_unit_32_bit (P0, G0, P1, G1, cin, C16, C32, GF, PF);

endmodule

