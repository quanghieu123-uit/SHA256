`timescale 1ns/1ps
module tb_preprocess;

    parameter MAX_LEN = 448;

    reg clk;
    reg reset;
    reg start_counter;
    reg start_pre;
    reg [MAX_LEN-1:0] message_in;

    wire [63:0] length_bits;
    wire done_counter;
    wire [511:0] padded_block;
    wire done_pre;

    // instantiate counter & preprocess
    counter #(.MAX_LEN(MAX_LEN)) u_counter (
        .clk(clk),
        .reset(reset),
        .start(start_counter),
        .message_in(message_in),
        .length_bits(length_bits),
        .done(done_counter)
    );

    preprocess #(.MAX_LEN(MAX_LEN)) u_pre (
        .clk(clk),
        .reset(reset),
        .start(start_pre),
        .length(length_bits),
        .message_in(message_in),
        .padded_block(padded_block),
        .done(done_pre)
    );

    // clock
    always #5 clk = ~clk;

    initial begin
        $dumpfile("tb_preprocess.vcd");
        $dumpvars(0, tb_preprocess);

        clk = 0;
        reset = 1;
        start_counter = 0;
        start_pre = 0;
        message_in = {MAX_LEN{1'b0}};
        #20;
        reset = 0;

        // ---- tạo "hello" ở phần MSB của message_in (giữ cùng mapping như module)
        // 5 bytes: 'h' 'e' 'l' 'l' 'o'
        message_in[MAX_LEN-1 -: 8] = 8'h68; // 'h'
        message_in[MAX_LEN-1- 8 -: 8] = 8'h65; // 'e'
        message_in[MAX_LEN-1-16 -: 8] = 8'h6C; // 'l'
        message_in[MAX_LEN-1-24 -: 8] = 8'h6C; // 'l'
        message_in[MAX_LEN-1-32 -: 8] = 8'h6F; // 'o'

        // pulse start_counter 1 cycle
        #10;
        start_counter = 1;
        #10;
        start_counter = 0;

        // đợi counter hoàn tất
        wait(done_counter);
        #10;

        // chạy preprocess (pulse 1 cycle)
        start_pre = 1;
        #10;
        start_pre = 0;

        wait(done_pre);
        #10;

        // In KẾT QUẢ Ở DẠNG NHỊ PHÂN như bạn yêu cầu
        $display("\n=== RESULT (binary) ===");
        $display("message_in (%0d bits) = %b", MAX_LEN, message_in);
        $display("length_bits (dec) = %0d", length_bits);
        $display("length_bits (bin 64) = %064b", length_bits);
        $display("padded_block (512-bit) = %b", padded_block);

        // Thêm kiểm tra nhanh dưới dạng hex (để so sánh nhanh)
        $display("\n(quick hex check) padded_block (hex) = %h", padded_block);

        #20;
        $finish;
    end

endmodule
