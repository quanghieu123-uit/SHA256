`timescale 1ns/1ps
module tb_TOP_SHA256_RedBlockBlue;
    reg clk;
    reg reset;
    reg start;
    reg [63:0] length;
    reg [447:0] message_in;

    wire [255:0] hash_out;
    wire done;

    // === Instantiate SHA256 Top Module ===
    TOP_SHA256 uut (
        .clk(clk),
        .reset(reset),
        .start(start),
        .msg_length(length),
        .message_in(message_in),
        .hash_out(hash_out),
        .done(done)
    );

    // === Clock generation ===
    initial clk = 0;
    always #5 clk = ~clk; // 10ns clock period

    // === Test process ===
    initial begin
        $display("=== tb_TOP_SHA256_RedBlockBlue - compute SHA256('RedBlockBlue') ===");
        reset = 1;
        start = 0;
        length = 64'd0;
        message_in = 448'd0;
        #20;
        reset = 0;

        // Chuỗi: "RedBlockBlue"
        // ASCII hex: 52 65 64 42 6C 6F 63 6B 42 6C 75 65
        // 12 ký tự × 8 = 96 bit
        message_in = {
            8'h52, 8'h65, 8'h64, 8'h42, 8'h6C, 8'h6F,
            8'h63, 8'h6B, 8'h42, 8'h6C, 8'h75, 8'h65,
            {352{1'b0}} // pad còn lại tới 448 bits
        };
        length = 64'd96; // 12 ký tự = 96 bits

        #10;
        start = 1;
        #10;
        start = 0;

        // Đợi hash hoàn tất
        wait(done == 1);
        #20;
        $display("SHA-256('RedBlockBlue') computed (hex): %h", hash_out);
        $display("Expected (Python hashlib): f8f05f79fe0c0f876d26368bd12c08ef31617039ae3104c34f22db9c0afd3bd9");

        $finish;
    end
endmodule

