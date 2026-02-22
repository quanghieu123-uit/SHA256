`timescale 1ns / 1ps

module tb_message_schedule;

    reg [511:0] M_in;
    wire [32*64-1:0] W_out;

    // Gọi module
    message_schedule uut (
        .M_in(M_in),
        .W_out(W_out)
    );

    integer i;

    initial begin
        $display("=== TEST MESSAGE SCHEDULE (SHA-256) ===");

        //  Ví dụ: chuỗi 'hello' sau padding (đơn giản để test)
        // 0x68656c6c6f (hello) + 1 bit + padding 0 + 64-bit length (40)
        M_in = {
            32'h68656c6c, 32'h6f800000,   // "hello" + 1
            32'h00000000, 32'h00000000,
            32'h00000000, 32'h00000000,
            32'h00000000, 32'h00000000,
            32'h00000000, 32'h00000000,
            32'h00000000, 32'h00000000,
            32'h00000000, 32'h00000000,
            32'h00000000, 32'h00000028    // message length = 40 bits
        };

        #10;

        //  In toàn bộ 64 từ W[i] dưới dạng HEX
        $display("\nMessage Schedule W[0..63]:");
        for (i = 0; i < 64; i = i + 1) begin
            $display("W[%0d] = %h", i, W_out[32*(64-i)-1 -: 32]);
        end

        $finish;
    end

endmodule
