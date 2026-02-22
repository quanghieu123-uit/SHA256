`timescale 1ns/1ps
module tb_TOP_SHA256;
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
        $display("=== tb_TOP_SHA256 - compute SHA256('hello') ===");
        reset = 1;
        start = 0;
        length = 64'd0;
        message_in = 448'd0;
        #20;
        reset = 0;

        // Build "hello" at MSB side and pad zeros
        message_in = { 8'h68,8'h65,8'h6C,8'h6C,8'h6F, {408{1'b0}} };
        length = 64'd40; // 5 bytes = 40 bits

        #10;
        start = 1;
        #10;
        start = 0;

        // wait for completion
        wait(done == 1);
        #20;
        $display("SHA-256('hello') computed (hex): %h", hash_out);
        $display("Expected      : 2cf24dba5fb0a30e26e83b2ac5b9e29e1b161e5c1fa7425e73043362938b9824");

        $finish;
    end
endmodule
