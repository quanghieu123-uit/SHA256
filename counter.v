// counter.v
module counter #(
    parameter MAX_LEN = 448
)(
    input  wire                 clk,
    input  wire                 reset,
    input  wire                 start,
    input  wire [MAX_LEN-1:0]   message_in,
    output reg  [63:0]          length_bits,
    output reg                  done
);
    localparam BYTE_CNT = MAX_LEN/8;
    integer i;
    integer last_nonzero; // index of highest non-zero byte (0 = MSB byte)

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            length_bits <= 64'd0;
            done <= 1'b0;
        end else if (start) begin
            // tìm byte cao nhất khác 0 (giả định dữ liệu được đặt từ MSB xuống)
            last_nonzero = -1;
            for (i = 0; i < BYTE_CNT; i = i + 1) begin
                // byte i counted from MSB: bits [MAX_LEN-1 - 8*i -: 8]
                if (message_in[MAX_LEN-1 - 8*i -: 8] != 8'd0) begin
                    last_nonzero = i;
                end
            end

            if (last_nonzero < 0) begin
                length_bits <= 64'd0;
            end else begin
                // số bit = số byte dùng * 8
                length_bits <= (last_nonzero + 1) * 8;
            end

            done <= 1'b1;
        end else begin
            done <= 1'b0;
        end
    end

endmodule
