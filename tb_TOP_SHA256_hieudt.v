`timescale 1ns/1ps
module tb_TOP_SHA256_HIEU;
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
        $display("=== tb_TOP_SHA256_HIEU - compute SHA256('hieu dep trai') ===");
        reset = 1;
        start = 0;
        length = 64'd0;
        message_in = 448'd0;
        #20;
        reset = 0;

        // Chuỗi "hieu dep trai"
        // Hex: 68 69 65 75 20 64 65 70 20 74 72 61 69
        message_in = {
            8'h68, 8'h69, 8'h65, 8'h75, 8'h20,
            8'h64, 8'h65, 8'h70, 8'h20,
            8'h74, 8'h72, 8'h61, 8'h69,
            {344{1'b0}}  // padding phần còn lại cho đủ 448 bits
        };
        length = 64'd104; // 13 ký tự × 8 bit = 104 bits

        #10;
        start = 1;
        #10;
        start = 0;

        // Đợi hash hoàn tất
        wait(done == 1);
        #20;
        $display("SHA-256('hieu dep trai') computed (hex): %h", hash_out);
        $display("Expected (Python hashlib): 1b8a603bc7deeed59b98ccbe95cb7577ba0465ff3b180d9e8a4f015b885087be");

        $finish;
    end
endmodule

