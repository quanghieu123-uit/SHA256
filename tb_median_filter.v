`timescale 1ns/1ps

module tb_median_filter_style2;

    // ---------------- PARAMETERS ----------------
    parameter WIDTH  = 430;
    parameter HEIGHT = 554;
    parameter SIZE   = WIDTH * HEIGHT;

    parameter INPUT_PATH  = "D:/HDL/pic_input.txt";
    parameter OUTPUT_PATH = "D:/HDL/pic_output.txt";

    // ---------------- SIGNALS ----------------
    reg  clk;
    reg  rst_n;

    reg  [7:0] img_mem [0:SIZE-1];
    reg  [7:0] p1, p2, p3, p4, p5, p6, p7, p8, p9;
    wire [7:0] median_out;

    integer x, y;
    integer fout;

    // ---------------- DUT ----------------
    median_filter dut (
        .clk(clk),
        .rst_n(rst_n),
        .p1(p1), .p2(p2), .p3(p3),
        .p4(p4), .p5(p5), .p6(p6),
        .p7(p7), .p8(p8), .p9(p9),
        .median_out(median_out)
    );

    // ---------------- CLOCK ----------------
    initial clk = 0;
    always #5 clk = ~clk;

    // ---------------- FUNCTION: INDEX ----------------
    function integer idx;
        input integer row, col;
        begin
            idx = row * WIDTH + col;
        end
    endfunction

    // ---------------- TASK: LOAD 3x3 WINDOW ----------------
    task load_window;
        input integer row, col;
        begin
            p1 = img_mem[idx(row-1, col-1)];
            p2 = img_mem[idx(row-1, col  )];
            p3 = img_mem[idx(row-1, col+1)];
            p4 = img_mem[idx(row  , col-1)];
            p5 = img_mem[idx(row  , col  )];
            p6 = img_mem[idx(row  , col+1)];
            p7 = img_mem[idx(row+1, col-1)];
            p8 = img_mem[idx(row+1, col  )];
            p9 = img_mem[idx(row+1, col+1)];
        end
    endtask

    // ---------------- TASK: PROCESS ONE PIXEL ----------------
    task process_pixel;
        input integer row, col;
        begin
            // Border → copy
            if (row == 0 || row == HEIGHT-1 || col == 0 || col == WIDTH-1) begin
                $fwrite(fout, "%2h\n", img_mem[idx(row,col)]);
            end
            // Active pixel → median filter
            else begin
                load_window(row, col);

                @(posedge clk);        // push into pipeline
                repeat(3) @(posedge clk); // wait pipeline depth

                #1;
                $fwrite(fout, "%2h\n", median_out);
            end
        end
    endtask

    // ---------------- MAIN ----------------
    initial begin
        // Init
        p1=0; p2=0; p3=0; p4=0; p5=0; p6=0; p7=0; p8=0; p9=0;

        // Load image
        $readmemh(INPUT_PATH, img_mem);

        // Open output
        fout = $fopen(OUTPUT_PATH, "w");
        if (fout == 0) begin
            $display("ERROR: Cannot open output file");
            $finish;
        end

        // Reset
        rst_n = 0;
        #20 rst_n = 1;

        // Scan image
        for (y = 0; y < HEIGHT; y = y + 1)
            for (x = 0; x < WIDTH; x = x + 1)
                process_pixel(y, x);

        $fclose(fout);
        $display("DONE: Image processed successfully");
        $finish;
    end

endmodule
