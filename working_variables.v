module working_variables (
    input clk,
    input reset,
    input start,                   // tín hiệu bắt đầu
    output reg [31:0] a, b, c, d, e, f, g, h
);

always @(posedge clk or posedge reset) begin
    if (reset) begin
        a <= 32'd0;
        b <= 32'd0;
        c <= 32'd0;
        d <= 32'd0;
        e <= 32'd0;
        f <= 32'd0;
        g <= 32'd0;
        h <= 32'd0;
    end else if (start) begin
        // Các giá trị H0..H7 chuẩn SHA-256
        a <= 32'h6a09e667;
        b <= 32'hbb67ae85;
        c <= 32'h3c6ef372;
        d <= 32'ha54ff53a;
        e <= 32'h510e527f;
        f <= 32'h9b05688c;
        g <= 32'h1f83d9ab;
        h <= 32'h5be0cd19;
    end
end

endmodule

