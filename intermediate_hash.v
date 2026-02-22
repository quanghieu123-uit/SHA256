module intermediate_hash(
    input  [31:0] a, b, c, d, e, f, g, h,            // Giá trị làm việc sau vòng lặp
    input  [31:0] H0_prev, H1_prev, H2_prev, H3_prev, // Giá trị hash trước đó (i-1)
    input  [31:0] H4_prev, H5_prev, H6_prev, H7_prev,
    output [31:0] H0_out, H1_out, H2_out, H3_out,     // Hash trung gian (i)
    output [31:0] H4_out, H5_out, H6_out, H7_out
);

    assign H0_out = a + H0_prev;
    assign H1_out = b + H1_prev;
    assign H2_out = c + H2_prev;
    assign H3_out = d + H3_prev;
    assign H4_out = e + H4_prev;
    assign H5_out = f + H5_prev;
    assign H6_out = g + H6_prev;
    assign H7_out = h + H7_prev;

endmodule

