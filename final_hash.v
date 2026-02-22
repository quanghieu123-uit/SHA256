module final_hash(
    input  [31:0] H0_out, H1_out, H2_out, H3_out,
    input  [31:0] H4_out, H5_out, H6_out, H7_out,
    output [255:0] hash_out
);

    // Nối các giá trị hash thành 1 chuỗi 256 bit
    assign hash_out = {H0_out, H1_out, H2_out, H3_out,
                       H4_out, H5_out, H6_out, H7_out};

endmodule

