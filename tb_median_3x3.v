`timescale 1ns/1ps
module tb_median_3x3;

    parameter IMG_W = 430;
    parameter IMG_H = 554;

    reg clk;
    reg rst;
    reg in_valid;
    reg [7:0] pixel_in;

    wire out_valid;
    wire [7:0] pixel_out;

    median_filter_top #(
        .WIDTH (IMG_W),
        .HEIGHT(IMG_H)
    ) dut (
        .clk(clk),
        .rst(rst),
        .pixel_valid(in_valid),
        .pixel_in(pixel_in),
        .pixel_out(pixel_out),
        .pixel_out_valid(out_valid)
    );

    always #5 clk = ~clk;

    integer fin, fout;
    integer r;
    reg [7:0] gray;

    initial begin
        clk = 0; rst = 1;
        in_valid = 0; pixel_in = 0;

        fin  = $fopen("pic_input.txt","r");
        fout = $fopen("output_hex.txt","w");

        #50 rst = 0;

        while (!$feof(fin)) begin
            r = $fscanf(fin,"%h",gray);
            if (r==1) begin
                @(posedge clk);
                in_valid <= 1;
                pixel_in <= gray;
            end
        end

        @(posedge clk);
        in_valid <= 0;

        repeat (IMG_W*3) @(posedge clk);

        $fclose(fin);
        $fclose(fout);
        $stop;
    end

    always @(posedge clk)
        if (out_valid)
            $fwrite(fout,"%02x\n",pixel_out);

endmodule
