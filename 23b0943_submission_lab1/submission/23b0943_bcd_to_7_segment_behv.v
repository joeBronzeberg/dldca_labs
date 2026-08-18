module bcd_to_7_segment_behv(input x1, x2, x3, x4, output A, B, C, D, E, F, G);

    assign A = (x2 & x4) | (x1) | (~x2 & ~x4) | (~x2 & x3);
    assign B = (x1) | (~x2) | (x3 & x4) | (~x3 & ~x4);
    assign C = (x1) | (x2) | (~x3) | (x4);
    assign D = (x2 & ~x3 & x4) | (x3 & ~x4) | (~x2 & x3) | (~x2 & ~x4);
    assign E = (x3 & ~x4) | (~x2 & ~x4);
    assign F = (~x3 & ~x4) | (x1) | (x2 & ~x3) | (x2 & ~x4);
    assign G = (x3 & ~x4) | (x1 & ~x2) | (x2 & ~x3) | (~x2 & x3);
endmodule