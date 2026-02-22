//====================================
// Module: parsing
// Chức năng: Tách 512-bit padded_block thành 16 từ 32-bit
//====================================
module parsing(
    input  wire [511:0] padded_block,  // block 512-bit sau khi padding
    output wire [511:0] M_out          // 16 từ 32-bit gộp vào 1 bus
);

    assign M_out[511:480] = padded_block[511:480];
    assign M_out[479:448] = padded_block[479:448];
    assign M_out[447:416] = padded_block[447:416];
    assign M_out[415:384] = padded_block[415:384];
    assign M_out[383:352] = padded_block[383:352];
    assign M_out[351:320] = padded_block[351:320];
    assign M_out[319:288] = padded_block[319:288];
    assign M_out[287:256] = padded_block[287:256];
    assign M_out[255:224] = padded_block[255:224];
    assign M_out[223:192] = padded_block[223:192];
    assign M_out[191:160] = padded_block[191:160];
    assign M_out[159:128] = padded_block[159:128];
    assign M_out[127:96]  = padded_block[127:96];
    assign M_out[95:64]   = padded_block[95:64];
    assign M_out[63:32]   = padded_block[63:32];
    assign M_out[31:0]    = padded_block[31:0];

endmodule
