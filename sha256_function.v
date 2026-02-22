`timescale 1ns / 1ps

module sha256_update (
    input  [31:0] a, b, c, d, e, f, g, h,    // Giá trị thanh ghi sau 64 vòng
    input  [31:0] H0_in, H1_in, H2_in, H3_in, H4_in, H5_in, H6_in, H7_in, // Giá trị hash cũ (H^(i-1))
    output [31:0] H0_out, H1_out, H2_out, H3_out, H4_out, H5_out, H6_out, H7_out // Hash mới (H^(i))
);

    assign H0_out = a + H0_in;
    assign H1_out = b + H1_in;
    assign H2_out = c + H2_in;
    assign H3_out = d + H3_in;
    assign H4_out = e + H4_in;
    assign H5_out = f + H5_in;
    assign H6_out = g + H6_in;
    assign H7_out = h + H7_in;

endmodule

