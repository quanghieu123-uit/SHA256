module median_filter_top #(
    parameter WIDTH  = 256,
    parameter HEIGHT = 256
)(
    input         clk,
    input         rst,
    input         pixel_valid,
    input  [7:0]  pixel_in,
    output [7:0]  pixel_out,
    output        pixel_out_valid
);

    /* pixel counters */
    reg [$clog2(WIDTH)-1:0]  x;
    reg [$clog2(HEIGHT)-1:0] y;

    always @(posedge clk) begin
        if (rst) begin
            x <= 0;
            y <= 0;
        end else if (pixel_valid) begin
            if (x == WIDTH-1) begin
                x <= 0;
                y <= y + 1;
            end else begin
                x <= x + 1;
            end
        end
    end

    /* line buffers */
    wire [7:0] row1, row2;

    line_buffer #(.WIDTH(WIDTH)) lb1 (
        .clk(clk), .rst(rst),
        .we(pixel_valid),
        .din(pixel_in),
        .dout(row1)
    );

    line_buffer #(.WIDTH(WIDTH)) lb2 (
        .clk(clk), .rst(rst),
        .we(pixel_valid),
        .din(row1),
        .dout(row2)
    );

    /* shift registers */
    reg [7:0] c0_r0,c1_r0,c2_r0;
    reg [7:0] c0_r1,c1_r1,c2_r1;
    reg [7:0] c0_r2,c1_r2,c2_r2;

    always @(posedge clk) begin
        if (rst) begin
            c0_r0<=0; c1_r0<=0; c2_r0<=0;
            c0_r1<=0; c1_r1<=0; c2_r1<=0;
            c0_r2<=0; c1_r2<=0; c2_r2<=0;
        end else if (pixel_valid) begin
            c0_r0 <= c1_r0;
            c1_r0 <= pixel_in;
            c2_r0 <= pixel_in;

            c0_r1 <= c1_r1;
            c1_r1 <= row1;
            c2_r1 <= row1;

            c0_r2 <= c1_r2;
            c1_r2 <= row2;
            c2_r2 <= row2;
        end
    end

    /* window */
    wire [7:0] p11 = c0_r2, p12 = c1_r2, p13 = c2_r2;
    wire [7:0] p21 = c0_r1, p22 = c1_r1, p23 = c2_r1;
    wire [7:0] p31 = c0_r0, p32 = c1_r0, p33 = c2_r0;

    wire [7:0] median_val;

    median_3x3_core u_median (
        p11,p12,p13,
        p21,p22,p23,
        p31,p32,p33,
        median_val
    );

    assign pixel_out_valid = pixel_valid && (x >= 2) && (y >= 2);
    assign pixel_out = pixel_out_valid ? median_val : 8'd0;

endmodule
