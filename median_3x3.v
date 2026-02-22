module median_3x3_core(
    input  [7:0] p1,p2,p3,
    input  [7:0] p4,p5,p6,
    input  [7:0] p7,p8,p9,
    output [7:0] median
);
    // row min/max
    wire [7:0] r1_min, r1_max;
    wire [7:0] r2_min, r2_max;
    wire [7:0] r3_min, r3_max;

    wire [7:0] t1,t2;

    min2 a1(p1,p2,t1);
    min2 a2(t1,p3,r1_min);
    max2 b1(p1,p2,t2);
    max2 b2(t2,p3,r1_max);

    min2 a3(p4,p5,t1);
    min2 a4(t1,p6,r2_min);
    max2 b3(p4,p5,t2);
    max2 b4(t2,p6,r2_max);

    min2 a5(p7,p8,t1);
    min2 a6(t1,p9,r3_min);
    max2 b5(p7,p8,t2);
    max2 b6(t2,p9,r3_max);

    // max of mins
    wire [7:0] max_min;
    max2 c1(r1_min,r2_min,t1);
    max2 c2(t1,r3_min,max_min);

    // min of maxs
    wire [7:0] min_max;
    min2 c3(r1_max,r2_max,t2);
    min2 c4(t2,r3_max,min_max);

    // clamp center
    wire [7:0] lo;
    max2 c5(p5,max_min,lo);
    min2 c6(lo,min_max,median);
endmodule
