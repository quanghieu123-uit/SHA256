module rgb_to_gray #
(
    parameter BRIGHTNESS = 8'd0   // chỉnh độ sáng (+/-)
)
(
    input  wire        clk,
    input  wire        rst_n,
    input  wire [7:0]  r,
    input  wire [7:0]  g,
    input  wire [7:0]  b,
    output reg  [7:0]  gray
);

    // Fixed-point multiply
    wire [15:0] r_mul = r * 8'd77;   // 0.299
    wire [15:0] g_mul = g * 8'd150;  // 0.587
    wire [15:0] b_mul = b * 8'd29;   // 0.114

    wire [17:0] sum = r_mul + g_mul + b_mul;
    wire [7:0]  gray_raw = sum[17:8]; // divide by 256

    // Brightness adjustment + saturation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            gray <= 8'd0;
        else begin
            if (gray_raw + BRIGHTNESS > 8'd255)
                gray <= 8'd255;
            else
                gray <= gray_raw + BRIGHTNESS;
        end
    end

endmodule
