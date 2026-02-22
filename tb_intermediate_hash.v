`timescale 1ns/1ps
module tb_intermediate_hash;

    reg  [31:0] a, b, c, d, e, f, g, h;
    reg  [31:0] H0_prev, H1_prev, H2_prev, H3_prev;
    reg  [31:0] H4_prev, H5_prev, H6_prev, H7_prev;
    wire [31:0] H0_out, H1_out, H2_out, H3_out;
    wire [31:0] H4_out, H5_out, H6_out, H7_out;

    intermediate_hash uut (
        .a(a), .b(b), .c(c), .d(d),
        .e(e), .f(f), .g(g), .h(h),
        .H0_prev(H0_prev), .H1_prev(H1_prev), .H2_prev(H2_prev), .H3_prev(H3_prev),
        .H4_prev(H4_prev), .H5_prev(H5_prev), .H6_prev(H6_prev), .H7_prev(H7_prev),
        .H0_out(H0_out), .H1_out(H1_out), .H2_out(H2_out), .H3_out(H3_out),
        .H4_out(H4_out), .H5_out(H5_out), .H6_out(H6_out), .H7_out(H7_out)
    );

    initial begin
        // Giá trị ví dụ giả định (giá trị sau vòng lặp + hash trước đó)
        a = 32'h6a09e667; b = 32'hbb67ae85; c = 32'h3c6ef372; d = 32'ha54ff53a;
        e = 32'h510e527f; f = 32'h9b05688c; g = 32'h1f83d9ab; h = 32'h5be0cd19;

        H0_prev = 32'h6a09e667; H1_prev = 32'hbb67ae85;
        H2_prev = 32'h3c6ef372; H3_prev = 32'ha54ff53a;
        H4_prev = 32'h510e527f; H5_prev = 32'h9b05688c;
        H6_prev = 32'h1f83d9ab; H7_prev = 32'h5be0cd19;

        #10;
        $display("=== Intermediate Hash Output ===");
        $display("H0 = %h", H0_out);
        $display("H1 = %h", H1_out);
        $display("H2 = %h", H2_out);
        $display("H3 = %h", H3_out);
        $display("H4 = %h", H4_out);
        $display("H5 = %h", H5_out);
        $display("H6 = %h", H6_out);
        $display("H7 = %h", H7_out);

        $finish;
    end

endmodule

