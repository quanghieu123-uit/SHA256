`timescale 1ns / 1ps

module message_schedule(
    input  [511:0] M_in,          // 512-bit padded block (message block)
    output [32*64-1:0] W_out      // 64 words x 32 bits
);

    reg [31:0] W [0:63];
    integer i;

    // Hàm xoay phải
    function [31:0] ROTR;
        input [31:0] x;
        input [4:0] n;
        begin
            ROTR = (x >> n) | (x << (32 - n));
        end
    endfunction

    // σ0(x)
    function [31:0] sigma0;
        input [31:0] x;
        begin
            sigma0 = ROTR(x, 7) ^ ROTR(x, 18) ^ (x >> 3);
        end
    endfunction

    // σ1(x)
    function [31:0] sigma1;
        input [31:0] x;
        begin
            sigma1 = ROTR(x, 17) ^ ROTR(x, 19) ^ (x >> 10);
        end
    endfunction

    // Tạo message schedule
    always @(*) begin
        // Gán 16 từ đầu tiên từ block đầu vào
        for (i = 0; i < 16; i = i + 1) begin
            W[i] = M_in[511 - (32*i) -: 32];
        end

        // Tính các từ từ W16 đến W63
        for (i = 16; i < 64; i = i + 1) begin
            W[i] = sigma1(W[i-2]) + W[i-7] + sigma0(W[i-15]) + W[i-16];
        end
    end

    // Nối lại thành bus output
    generate
        genvar j;
        for (j = 0; j < 64; j = j + 1) begin : PACK
            assign W_out[32*(64-j)-1 -: 32] = W[j];
        end
    endgenerate

endmodule

