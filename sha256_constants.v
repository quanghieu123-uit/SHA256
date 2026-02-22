`timescale 1ns / 1ps
//==========================================
// Module: sha256_constants
// Chức năng: Trả về hằng số K[index] (0..63)
// Mỗi K là 32-bit theo chuẩn SHA-256
//==========================================

module sha256_constants (
    input  wire [5:0] index,     // chỉ số 0..63
    output reg  [31:0] K_value   // giá trị hằng số tương ứng
);

    // ROM chứa 64 hằng số K
    reg [31:0] K_rom [0:63];

    initial begin
        K_rom[0]  = 32'h428a2f98; K_rom[1]  = 32'h71374491; K_rom[2]  = 32'hb5c0fbcf; K_rom[3]  = 32'he9b5dba5;
        K_rom[4]  = 32'h3956c25b; K_rom[5]  = 32'h59f111f1; K_rom[6]  = 32'h923f82a4; K_rom[7]  = 32'hab1c5ed5;
        K_rom[8]  = 32'hd807aa98; K_rom[9]  = 32'h12835b01; K_rom[10] = 32'h243185be; K_rom[11] = 32'h550c7dc3;
        K_rom[12] = 32'h72be5d74; K_rom[13] = 32'h80deb1fe; K_rom[14] = 32'h9bdc06a7; K_rom[15] = 32'hc19bf174;
        K_rom[16] = 32'he49b69c1; K_rom[17] = 32'hefbe4786; K_rom[18] = 32'h0fc19dc6; K_rom[19] = 32'h240ca1cc;
        K_rom[20] = 32'h2de92c6f; K_rom[21] = 32'h4a7484aa; K_rom[22] = 32'h5cb0a9dc; K_rom[23] = 32'h76f988da;
        K_rom[24] = 32'h983e5152; K_rom[25] = 32'ha831c66d; K_rom[26] = 32'hb00327c8; K_rom[27] = 32'hbf597fc7;
        K_rom[28] = 32'hc6e00bf3; K_rom[29] = 32'hd5a79147; K_rom[30] = 32'h06ca6351; K_rom[31] = 32'h14292967;
        K_rom[32] = 32'h27b70a85; K_rom[33] = 32'h2e1b2138; K_rom[34] = 32'h4d2c6dfc; K_rom[35] = 32'h53380d13;
        K_rom[36] = 32'h650a7354; K_rom[37] = 32'h766a0abb; K_rom[38] = 32'h81c2c92e; K_rom[39] = 32'h92722c85;
        K_rom[40] = 32'ha2bfe8a1; K_rom[41] = 32'ha81a664b; K_rom[42] = 32'hc24b8b70; K_rom[43] = 32'hc76c51a3;
        K_rom[44] = 32'hd192e819; K_rom[45] = 32'hd6990624; K_rom[46] = 32'hf40e3585; K_rom[47] = 32'h106aa070;
        K_rom[48] = 32'h19a4c116; K_rom[49] = 32'h1e376c08; K_rom[50] = 32'h2748774c; K_rom[51] = 32'h34b0bcb5;
        K_rom[52] = 32'h391c0cb3; K_rom[53] = 32'h4ed8aa4a; K_rom[54] = 32'h5b9cca4f; K_rom[55] = 32'h682e6ff3;
        K_rom[56] = 32'h748f82ee; K_rom[57] = 32'h78a5636f; K_rom[58] = 32'h84c87814; K_rom[59] = 32'h8cc70208;
        K_rom[60] = 32'h90befffa; K_rom[61] = 32'ha4506ceb; K_rom[62] = 32'hbef9a3f7; K_rom[63] = 32'hc67178f2;
    end

    // Xuất giá trị K tương ứng
    always @(*) begin
        K_value = K_rom[index];
    end

endmodule

