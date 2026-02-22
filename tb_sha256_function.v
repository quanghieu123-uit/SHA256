`timescale 1ns / 1ps

module tb_sha256_update;

    reg  [31:0] a, b, c, d, e, f, g, h;
    reg  [31:0] H0_in, H1_in, H2_in, H3_in, H4_in, H5_in, H6_in, H7_in;
    wire [31:0] H0_out, H1_out, H2_out, H3_out, H4_out, H5_out, H6_out, H7_out;

    // Gọi module
    sha256_update uut (
        .a(a), .b(b), .c(c), .d(d), .e(e), .f(f), .g(g), .h(h),
        .H0_in(H0_in), .H1_in(H1_in), .H2_in(H2_in), .H3_in(H3_in),
        .H4_in(H4_in), .H5_in(H5_in), .H6_in(H6_in), .H7_in(H7_in),
        .H0_out(H0_out), .H1_out(H1_out), .H2_out(H2_out), .H3_out(H3_out),
        .H4_out(H4_out), .H5_out(H5_out), .H6_out(H6_out), .H7_out(H7_out)
    );

    initial begin
        $display("===  SHA256 Hash Value Update Test ===");

        // Giá trị thanh ghi sau vòng nén (giả sử)
        a = 32'h11111111; b = 32'h22222222; c = 32'h33333333; d = 32'h44444444;
        e = 32'h55555555; f = 32'h66666666; g = 32'h77777777; h = 32'h88888888;

        // Giá trị hash ban đầu (H^(i-1)) là H0...H7
        H0_in = 32'h6a09e667; H1_in = 32'hbb67ae85; H2_in = 32'h3c6ef372; H3_in = 32'ha54ff53a;
        H4_in = 32'h510e527f; H5_in = 32'h9b05688c; H6_in = 32'h1f83d9ab; H7_in = 32'h5be0cd19;

        #10;
        $display("H0_out = %h", H0_out);
        $display("H1_out = %h", H1_out);
        $display("H2_out = %h", H2_out);
        $display("H3_out = %h", H3_out);
        $display("H4_out = %h", H4_out);
        $display("H5_out = %h", H5_out);
        $display("H6_out = %h", H6_out);
        $display("H7_out = %h", H7_out);

        $finish;
    end

endmodule
