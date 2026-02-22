`timescale 1ns/1ps

module tb_initial_hash;

    wire [255:0] H_out;

    // Gọi module khởi tạo giá trị H ban đầu
    initial_hash uut (
        .H_out(H_out)
    );

    initial begin
        $display("=== Initial Hash Values (SHA-256, HEX) ===\n");

        #5;
        $display("H0 = %h", H_out[255:224]);
        $display("H1 = %h", H_out[223:192]);
        $display("H2 = %h", H_out[191:160]);
        $display("H3 = %h", H_out[159:128]);
        $display("H4 = %h", H_out[127:96]);
        $display("H5 = %h", H_out[95:64]);
        $display("H6 = %h", H_out[63:32]);
        $display("H7 = %h", H_out[31:0]);

        $display("\n Hoan thanh kiem tra gia tri khoi tao SHA-256 (HEX).");
        $finish;
    end

endmodule
