`timescale 1ns/1ps

module tb_rgb_to_gray;

    // -------------------------------
    // Image parameters
    // -------------------------------
parameter WIDTH  = 2048;
parameter HEIGHT = 1365;
parameter SIZE   = WIDTH * HEIGHT;

    // -------------------------------
    // File paths
    // -------------------------------
    parameter INPUT_PATH  = "D:/HDL/rgb_input.txt";
    parameter OUTPUT_PATH = "D:/HDL/gray_output.txt";

    // -------------------------------
    // Signals
    // -------------------------------
    reg         clk;
    reg         rst_n;

    reg  [7:0]  r, g, b;
    wire [7:0]  gray;

    reg  [23:0] rgb_mem [0:SIZE-1];

    integer file_out;
    integer i;

    // -------------------------------
    // DUT
    // -------------------------------
    rgb_to_gray #(
        .BRIGHTNESS(8'd0)   // chỉnh sáng tại đây
    ) dut (
        .clk (clk),
        .rst_n (rst_n),
        .r (r),
        .g (g),
        .b (b),
        .gray (gray)
    );

    // -------------------------------
    // Clock: 10ns period
    // -------------------------------
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // -------------------------------
    // Main test process
    // -------------------------------
    initial begin
        // Load RGB data
        $readmemh(INPUT_PATH, rgb_mem);

        // Open output file
        file_out = $fopen(OUTPUT_PATH, "w");
        if (file_out == 0) begin
            $display("❌ Cannot open output file");
            $finish;
        end

        // Reset
        rst_n = 0;
        r = 0; g = 0; b = 0;
        #20;
        rst_n = 1;

        // Feed pixels
        for (i = 0; i < SIZE; i = i + 1) begin

            // Split RGB
            r = rgb_mem[i][23:16];
            g = rgb_mem[i][15:8];
            b = rgb_mem[i][7:0];

            // Wait for processing (1-cycle latency)
            @(posedge clk);
            #1;

            // Write grayscale output
            $fwrite(file_out, "%2h\n", gray);
        end

        $fclose(file_out);
        $display("✅ RGB → Grayscale DONE");
        $finish;
    end

endmodule

