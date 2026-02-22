`timescale 1ns/1ps

module tb_parsing;

    // ============================
    //  Khai báo tín hiệu
    // ============================
    reg  [511:0] padded_block;   // đầu vào: block 512-bit sau padding
    wire [511:0] M_out;          // đầu ra: sau parsing

    // ============================
    // Gọi module parsing
    // ============================
    parsing uut (
        .padded_block(padded_block),
        .M_out(M_out)
    );

    // ============================
    //  Test với "hello"
    // ============================
    initial begin
        $display("===  TESTBENCH PARSING (DẠNG NHỊ PHÂN) ===");

        // "hello" = 01101000 01100101 01101100 01101100 01101111
        // - 40 bits data
        // - Thêm bit '1'
        // - Thêm '0' để đủ 448 bits
        // - Thêm 64-bit độ dài (40 bits = 00000000...00101000)

        padded_block = {
            8'b01101000, // h
            8'b01100101, // e
            8'b01101100, // l
            8'b01101100, // l
            8'b01101111, // o
            1'b1,        // bit '1' sau thông điệp
            {447-40{1'b0}}, // padding bằng 0
            64'b0000000000000000000000000000000000000000000000000000000000101000 // length = 40 bits
        };

        #10;

        // ============================
        //  In kết quả nhị phân
        // ============================
        $display("\n Padded Block (512-bit, binary):\n%b", padded_block);
        $display("\n M_out sau parsing (binary):\n%b", M_out);

        // In từng từ 32-bit để kiểm tra rõ hơn
        $display("\n Tung word 32-bit:");
        $display("M[0]  = %b", M_out[511:480]);
        $display("M[1]  = %b", M_out[479:448]);
        $display("M[2]  = %b", M_out[447:416]);
        $display("M[3]  = %b", M_out[415:384]);
        $display("M[4]  = %b", M_out[383:352]);
        $display("M[5]  = %b", M_out[351:320]);
        $display("M[6]  = %b", M_out[319:288]);
        $display("M[7]  = %b", M_out[287:256]);
        $display("M[8]  = %b", M_out[255:224]);
        $display("M[9]  = %b", M_out[223:192]);
        $display("M[10] = %b", M_out[191:160]);
        $display("M[11] = %b", M_out[159:128]);
        $display("M[12] = %b", M_out[127:96]);
        $display("M[13] = %b", M_out[95:64]);
        $display("M[14] = %b", M_out[63:32]);
        $display("M[15] = %b", M_out[31:0]);

        $display("\n Ket thuc mo phong!");
        #10 $finish;
    end

endmodule
