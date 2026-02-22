`timescale 1ns/1ps
module tb_TOP_SHA256_DA1;
    reg clk;
    reg reset;
    reg start;
    reg [63:0] length;
    reg [447:0] message_in;

    wire [255:0] hash_out;
    wire done;

    TOP_SHA256 uut (
        .clk(clk),
        .reset(reset),
        .start(start),
        .msg_length(length),
        .message_in(message_in),
        .hash_out(hash_out),
        .done(done)
    );

    // clock
    initial clk = 0;
    always #5 clk = ~clk; // 10ns period

    initial begin
        $display("=== tb_TOP_SHA256 - compute SHA256('do an 1@') ===");
        reset = 1;
        start = 0;
        length = 64'd0;
        message_in = 448'd0;
        #20;
        reset = 0;

        // Build "hello" at MSB side and pad zeros
        message_in = { 8'h64,8'h6F,8'h20,8'h61,8'h6E, 8'h20,8'h31,8'h40, {384{1'b0}} };
        length = 64'd64; // 5 bytes = 40 bits

        #10;
        start = 1;
        #10;
        start = 0;

        // wait for completion
        wait(done == 1);
        #20;
        $display("SHA-256('do an 1@') computed (hex): %h", hash_out);
        $display("Expected      : 9620bf985dc7f7c94e1198237934a9be46fd4711e39f9bc34b80c2b3834d6970");

        $finish;
    end
endmodule

