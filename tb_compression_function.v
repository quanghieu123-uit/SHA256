module tb_compression_round;
    reg [31:0] a, b, c, d, e, f, g, h;
    reg [31:0] Kt, Wt;
    wire [31:0] a_out, b_out, c_out, d_out, e_out, f_out, g_out, h_out;

    compression_round uut (
        .a_in(a), .b_in(b), .c_in(c), .d_in(d),
        .e_in(e), .f_in(f), .g_in(g), .h_in(h),
        .Kt(Kt), .Wt(Wt),
        .a_out(a_out), .b_out(b_out), .c_out(c_out), .d_out(d_out),
        .e_out(e_out), .f_out(f_out), .g_out(g_out), .h_out(h_out)
    );

    initial begin
        //  Initial hash values (SHA-256)
        a = 32'h6a09e667;
        b = 32'hbb67ae85;
        c = 32'h3c6ef372;
        d = 32'ha54ff53a;
        e = 32'h510e527f;
        f = 32'h9b05688c;
        g = 32'h1f83d9ab;
        h = 32'h5be0cd19;

        // Test 1: vòng đầu tiên
        Kt = 32'h428a2f98;  // K[0]
        Wt = 32'h61626380;  // Ví dụ message "abc" padding

        #10;
        $display("After Round 0:");
        $display("a = %h", a_out);
        $display("b = %h", b_out);
        $display("c = %h", c_out);
        $display("d = %h", d_out);
        $display("e = %h", e_out);
        $display("f = %h", f_out);
        $display("g = %h", g_out);
        $display("h = %h", h_out);

        $finish;
    end
endmodule
