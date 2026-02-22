`timescale 1ns/1ps

module tb_mssv_23520470;

    reg        clk;
    reg        rst_n;
    reg        load;
    reg [3:0]  digit_in;

    wire [3:0] digit_out;
    wire       valid;
    wire       done;

    // ==============================
    // DUT
    // ==============================
    mssv_23520470 dut (
        .clk(clk),
        .rst_n(rst_n),
        .load(load),
        .digit_in(digit_in),
        .digit_out(digit_out),
        .valid(valid),
        .done(done)
    );

    // ==============================
    // Clock 10ns
    // ==============================
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // ==============================
    // Task: send digit
    // ==============================
    task send_digit(input [3:0] d);
    begin
        @(posedge clk);
        digit_in = d;
        load     = 1;
        @(posedge clk);
        load     = 0;
    end
    endtask

    // ==============================
    // Monitor output
    // ==============================
    always @(posedge clk) begin
        if (valid)
            $display("TIME=%0t | OUTPUT = %0d", $time, digit_out);
        if (done)
            $display("---- DONE ----\n");
    end

    // ==============================
    // Test sequence
    // ==============================
    initial begin
        // Init
        rst_n    = 0;
        load    = 0;
        digit_in = 0;

        #20;
        rst_n = 1;

        // ------------------------------
        // CASE 1: input = 3
        // Expect: 3 5 2 0 4 7 0
        // ------------------------------
        $display("TEST CASE 1: digit = 3");
        send_digit(4'd3);
        wait(done);
        #20;

        // ------------------------------
        // CASE 2: input = 4
        // Expect: 4 7 0
        // ------------------------------
        $display("TEST CASE 2: digit = 4");
        send_digit(4'd4);
        wait(done);
        #20;

        // ------------------------------
        // CASE 3: input = 0
        // Expect: 0 4 7 0
        // ------------------------------
        $display("TEST CASE 3: digit = 0");
        send_digit(4'd0);
        wait(done);
        #20;

        // ------------------------------
        // CASE 4: input = 2
        // Expect: 2 3 5 2 0 4 7 0
        // ------------------------------
        $display("TEST CASE 4: digit = 2");
        send_digit(4'd2);
        wait(done);
        #20;

        // ------------------------------
        // CASE 5: input = 9 (not exist)
        // Expect: full MSSV
        // ------------------------------
        $display("TEST CASE 5: digit = 9");
        send_digit(4'd9);
        wait(done);
        #20;

        $display("✅ ALL TEST CASES FINISHED");
        $finish;
    end

endmodule

