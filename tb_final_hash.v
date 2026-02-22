`timescale 1ns/1ps

module tb_final_hash;

    reg  [31:0] H0_out, H1_out, H2_out, H3_out;
    reg  [31:0] H4_out, H5_out, H6_out, H7_out;
    wire [255:0] hash_out;

    // Gọi module final_hash
    final_hash uut (
        .H0_out(H0_out), .H1_out(H1_out), .H2_out(H2_out), .H3_out(H3_out),
        .H4_out(H4_out), .H5_out(H5_out), .H6_out(H6_out), .H7_out(H7_out),
        .hash_out(hash_out)
    );

    initial begin
        // Gán giá trị mẫu
        H0_out = 32'h11111111;
        H1_out = 32'h22222222;
        H2_out = 32'h33333333;
        H3_out = 32'h44444444;
        H4_out = 32'h55555555;
        H5_out = 32'h66666666;
        H6_out = 32'h77777777;
        H7_out = 32'h88888888;

        #10;
        $display("Hash final (256-bit) = %h", hash_out);

        // Kết thúc mô phỏng
        #10 $finish;
    end

endmodule

