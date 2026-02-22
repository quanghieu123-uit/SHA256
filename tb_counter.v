`timescale 1ns/1ps

module tb_counter;

    parameter MAX_LEN = 448;

    reg                  clk;
    reg                  reset;
    reg                  start;
    reg  [MAX_LEN-1:0]   message_in;
    wire [63:0]          length_bits;
    wire                 done;

    // DUT
    counter #(.MAX_LEN(MAX_LEN)) dut (
        .clk(clk),
        .reset(reset),
        .start(start),
        .message_in(message_in),
        .length_bits(length_bits),
        .done(done)
    );

    // Clock
    always #5 clk = ~clk;

    // Task set byte theo big-endian
    task set_byte;
        input integer index;     // byte index 0 = MSB
        input [7:0] value;
        begin
            message_in[MAX_LEN-1 - 8*index -: 8] = value;
        end
    endtask

    // Clear toàn bộ message
    task clear_message;
        integer i;
        begin
            for (i = 0; i < MAX_LEN/8; i = i + 1)
                set_byte(i, 8'h00);
        end
    endtask

    // Start counter
    task run_counter;
    begin
        start = 1;
        #10;
        start = 0;
        #20;
    end
    endtask

    // ==== TESTBENCH ====
    initial begin
        $display("===== START TEST =====");

        clk = 0;
        reset = 1;
        start = 0;
        clear_message();
        #20 reset = 0;

        // -------------------------
        // Test 1: all zeros
        // -------------------------
        clear_message();
        run_counter();
        #10 $display("Test 1: expect 0 bits  -> length_bits = %0d", length_bits);


        // -------------------------
        // Test 2: byte 10 nonzero
        // -------------------------
        clear_message();
        set_byte(10, 8'hAA);
        run_counter();
        #10 $display("Test 2: expect 88 bits -> length_bits = %0d", length_bits);


        // -------------------------
        // Test 3: "hello"
        // -------------------------
        clear_message();
        set_byte(0, "h");
        set_byte(1, "e");
        set_byte(2, "l");
        set_byte(3, "l");
        set_byte(4, "o");
        run_counter();
        #10 $display("Test 3: expect 40 bits -> length_bits = %0d", length_bits);

        $display("===== END TEST =====");
        #20 $finish;
    end

endmodule
