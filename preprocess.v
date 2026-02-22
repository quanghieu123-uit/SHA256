// preprocess.v
module preprocess #(
    parameter MAX_LEN = 448
)(
    input  wire           clk,
    input  wire           reset,
    input  wire           start,
    input  wire [63:0]    length,         // số bit thực tế
    input  wire [MAX_LEN-1:0] message_in, // dữ liệu gốc, đặt ở MSB của vùng 448
    output reg  [511:0]   padded_block,
    output reg            done
);
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            padded_block <= 512'd0;
            done <= 1'b0;
        end else if (start) begin
            padded_block <= 512'd0;

            // copy vùng dữ liệu (448 bits) vào phần cao của block
            padded_block[511:512-MAX_LEN] <= message_in;

            // đặt bit '1' ngay sau phần dữ liệu thực tế:
            // vị trí = 511 - length (nếu length = 0 -> đặt ở 511)
            if (length <= MAX_LEN) begin
                padded_block[511 - length] <= 1'b1;
            end else begin
                // Nếu length >= MAX_LEN (trường hợp cần mở rộng lên block tiếp),
                // đây là bản đơn giản — bạn có thể mở rộng lên nhiều block nếu cần.
                padded_block[511 - MAX_LEN] <= 1'b1;
            end

            // đặt 64-bit length ở cuối (big-endian as a 64-bit integer)
            padded_block[63:0] <= length;

            done <= 1'b1;
        end else begin
            done <= 1'b0;
        end
    end

endmodule
