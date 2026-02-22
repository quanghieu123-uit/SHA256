`timescale 1ns/1ps
module tb_TOP_SHA256_Dh_cntt;

    // ======================
    // KHAI BAO TIN HIEU
    // ======================
    reg         clk;
    reg         reset;
    reg         start;
    reg [63:0]  length;
    reg [447:0] message_in;

    wire [255:0] hash_out;
    wire         done;

    // ======================
    // BIEN DEM CHU KY CLOCK
    // ======================
    integer cycle_cnt;
    reg     counting;

    // ======================
    // KET NOI DUT
    // ======================
    TOP_SHA256 uut (
        .clk        (clk),
        .reset      (reset),
        .start      (start),
        .msg_length (length),
        .message_in (message_in),
        .hash_out   (hash_out),
        .done       (done)
    );

    // ======================
    // TAO CLOCK: 10ns/chu ky
    // ======================
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // ======================
    // DEM SO CHU KY TU START -> DONE
    // ======================
    always @(posedge clk) begin
        if (reset) begin
            cycle_cnt <= 0;
            counting  <= 0;
        end
        else if (start) begin
            cycle_cnt <= 0;   // reset bo dem khi bat dau
            counting  <= 1;
        end
        else if (counting) begin
            cycle_cnt <= cycle_cnt + 1;
        end

        // Khi tinh xong SHA256
        if (done && counting) begin
            $display("========================================");
            $display("SHA256 DONE");
            $display("So chu ky clock (start -> done): %0d", cycle_cnt);
            $display("Thoi gian mo phong: %0t ns", $time);
            $display("========================================");
            counting <= 0;
        end
    end

    // ======================
    // CHUONG TRINH TEST
    // ======================
    initial begin
        $display("=== TB TOP_SHA256 - tinh SHA256('Dh cntt') ===");

        // Gia tri khoi tao
        reset      = 1;
        start      = 0;
        length     = 64'd0;
        message_in = 448'd0;
        cycle_cnt  = 0;
        counting   = 0;

        // Reset he thong
        #20;
        reset = 0;

        // --------------------------------------
        // Chuoi "Dh cntt" (UTF-8)
        // D  = C4 90
        // h  = 68
        // ' ' = 20
        // c  = 63
        // n  = 6E
        // t  = 74
        // t  = 74
        // --------------------------------------
        message_in = {
            8'hC4, 8'h90,  // Đ
            8'h68,        // h
            8'h20,        // space
            8'h63,        // c
            8'h6E,        // n
            8'h74,        // t
            8'h74,        // t
            {384{1'b0}}   // pad 0
        };

        length = 64'd64; // 8 bytes = 64 bits

        // Bat dau tinh SHA256
        #10;
        start = 1;
        #10;
        start = 0;

        // Cho den khi done = 1
        wait(done == 1);
        #20;

        // In ket qua hash
        $display("SHA-256('Dh cntt') = %h", hash_out);
        $display("Expected           = f05d1857051e2864ef4a2b755d099efc3a446a5cccab72114c6d9b17cf9a2028");

        $display("=== END OF SIMULATION ===");
        $finish;
    end

endmodule
