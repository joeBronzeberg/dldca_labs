module CLA_4bit(a, b, cin, sum, cout);
    input [3:0] a,b;
    input cin;
    output [3:0] sum;
    output cout;

    wire [3:0] G,P,C;
    assign G = a&b;
    assign P = a^b;

    assign C[0] = cin;
    assign C[1] = (G[0]) | (P[0]&cin);
    assign C[2] = (G[1]) | (P[1]&G[0]) | (P[1]&P[0]&cin);
    assign C[3] = (G[2]) | (P[2]&G[1]) | (P[2]&P[1]&G[0]) | (P[2]&P[1]&P[0]&cin);

    assign sum = P^C;
    assign cout = (G[3]) | (P[3]&G[2]) | (P[3]&P[2]&G[1]) | (P[3]&P[2]&P[1]&G[0]) | (P[3]&P[2]&P[1]&P[0]&cin);

endmodule


module CLA_4bit_P_G(a, b, cin, sum, Px, Gx);
    input [3:0] a,b;
    input cin;
    output [3:0] sum;
    output Px,Gx;

    wire [3:0] G,P,C;
    assign G = a&b;
    assign P = a^b;

    assign C[0] = cin;
    assign C[1] = (G[0]) | (P[0]&cin);
    assign C[2] = (G[1]) | (P[1]&G[0]) | (P[1]&P[0]&cin);
    assign C[3] = (G[2]) | (P[2]&G[1]) | (P[2]&P[1]&G[0]) | (P[2]&P[1]&P[0]&cin);

    assign sum = P^C;
    assign Gx = (G[3]) | (P[3]&G[2]) | (P[3]&P[2]&G[1]) | (P[3]&P[2]&P[1]&G[0]);
    assign Px = P[3]&P[2]&P[1]&P[0];

endmodule


module lookahead_carry_unit_16_bit(P0, G0, P1, G1, P2, G2, P3, G3, cin, C4, C8, C12, C16, GF, PF);
    input P0,P1,P2,P3,G0,G1,G2,G3;
    input cin;
    output C4,C8,C12,C16,GF,PF;

    assign C4 = G0 | (P0&cin);
    assign C8 = G1 | (P1&G0) | (P1&P0&cin);
    assign C12 = G2 | (P2&G1) | (P2&P1&G0) | (P2&P1&P0&cin);
    assign C16 = G3 | (P3&G2) | (P3&P2&G1) | (P3&P2&P1&G0) | (P3&P2&P1&P0&cin);

    assign PF = P3&P2&P1&P0;
    assign GF = G3 | (P3&G2) | (P3&P2&G1) | (P3&P2&P1&G0) ;

endmodule


module CLA_16bit(a, b, cin, sum, cout, Pout, Gout);
    input [15:0] a,b;
    input cin;
    output [15:0] sum;
    output cout,Pout,Gout;

    wire [3:0] P,G;
    wire C4,C8,C12;
    wire dummycin = 1'b0;

    CLA_4bit_P_G PG1(.a(a[3:0]), .b(b[3:0]), .cin(dummycin), .sum(), .Px(P[0]), .Gx(G[0]));
    CLA_4bit_P_G PG2(.a(a[7:4]), .b(b[7:4]), .cin(dummycin), .sum(), .Px(P[1]), .Gx(G[1]));
    CLA_4bit_P_G PG3(.a(a[11:8]), .b(b[11:8]), .cin(dummycin), .sum(), .Px(P[2]), .Gx(G[2]));
    CLA_4bit_P_G PG4(.a(a[15:12]), .b(b[15:12]), .cin(dummycin), .sum(), .Px(P[3]), .Gx(G[3]));

    lookahead_carry_unit_16_bit CU(P[0], G[0], P[1], G[1], P[2], G[2], P[3], G[3], cin, C4, C8, C12, cout, Gout, Pout);

    CLA_4bit_P_G CLA1(.a(a[3:0]), .b(b[3:0]), .cin(cin), .sum(sum[3:0]), .Px(), .Gx());
    CLA_4bit_P_G CLA2(.a(a[7:4]), .b(b[7:4]), .cin(C4), .sum(sum[7:4]), .Px(), .Gx());
    CLA_4bit_P_G CLA3(.a(a[11:8]), .b(b[11:8]), .cin(C8), .sum(sum[11:8]), .Px(), .Gx());
    CLA_4bit_P_G CLA4(.a(a[15:12]), .b(b[15:12]), .cin(C12), .sum(sum[15:12]), .Px(), .Gx());

endmodule


module CLA_32bit(a, b, cin, sum, cout, Pout, Gout);
    input [31:0] a,b;
    input cin;
    output [31:0] sum;
    output cout, Pout, Gout;

    wire [1:0] P,G;
    wire C16;
    wire dummycin = 1'b0;

    CLA_16bit PG1(.a(a[15:0]), .b(b[15:0]),.cin(dummycin),.sum(),.cout(),.Pout(P[0]),.Gout(G[0]));
    CLA_16bit PG2(.a(a[31:16]), .b(b[31:16]),.cin(dummycin),.sum(),.cout(),.Pout(P[1]),.Gout(G[1]));

    lookahead_carry_unit_32_bit CU(P[0],G[0],P[1],G[1],cin,C16,cout,Gout,Pout);

    CLA_16bit CLA1(.a(a[15:0]), .b(b[15:0]),.cin(cin),.sum(sum[15:0]),.cout(),.Pout(),.Gout());
    CLA_16bit CLA2(.a(a[31:16]), .b(b[31:16]),.cin(C16),.sum(sum[31:16]),.cout(),.Pout(),.Gout());


endmodule

module lookahead_carry_unit_32_bit (P0, G0, P1, G1, cin, C16, C32, GF, PF);
    input P0, G0, P1, G1, cin;
    output C16, C32, GF, PF;

    assign C16 = G0 | (P0&cin);
    assign C32 = G1 | (P1&G0) | (P1&P0&cin);
    assign PF = P1&P0;
    assign GF = G1 | (G0&P1);
endmodule

