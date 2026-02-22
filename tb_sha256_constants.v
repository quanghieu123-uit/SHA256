`timescale 1ns/1ps

module tb_sha256_constants;

    reg  [5:0] idx;       
    wire [31:0] K_out;    

    // Gọi module cần test
    sha256_constants uut (
        .index(idx),
        .K_value(K_out)   //  đảm bảo tên trùng với module gốc
    );

    initial begin
        $display("===  SHA-256 Constants Testbench (HEX) ===\n");

        idx = 0;  #5;  $display("K0  = %h", K_out);
        idx = 1;  #5;  $display("K1  = %h", K_out);
        idx = 2;  #5;  $display("K2  = %h", K_out);
        idx = 3;  #5;  $display("K3  = %h", K_out);
        idx = 4;  #5;  $display("K4  = %h", K_out);
        idx = 5;  #5;  $display("K5  = %h", K_out);
        idx = 6;  #5;  $display("K6  = %h", K_out);
        idx = 7;  #5;  $display("K7  = %h", K_out);
        idx = 8;  #5;  $display("K8  = %h", K_out);
        idx = 9;  #5;  $display("K9  = %h", K_out);
        idx = 10; #5;  $display("K10 = %h", K_out);
        idx = 11; #5;  $display("K11 = %h", K_out);
        idx = 12; #5;  $display("K12 = %h", K_out);
        idx = 13; #5;  $display("K13 = %h", K_out);
        idx = 14; #5;  $display("K14 = %h", K_out);
        idx = 15; #5;  $display("K15 = %h", K_out);
        idx = 16; #5;  $display("K16 = %h", K_out);
        idx = 17; #5;  $display("K17 = %h", K_out);
        idx = 18; #5;  $display("K18 = %h", K_out);
        idx = 19; #5;  $display("K19 = %h", K_out);
        idx = 20; #5;  $display("K20 = %h", K_out);
        idx = 21; #5;  $display("K21 = %h", K_out);
        idx = 22; #5;  $display("K22 = %h", K_out);
        idx = 23; #5;  $display("K23 = %h", K_out);
        idx = 24; #5;  $display("K24 = %h", K_out);
        idx = 25; #5;  $display("K25 = %h", K_out);
        idx = 26; #5;  $display("K26 = %h", K_out);
        idx = 27; #5;  $display("K27 = %h", K_out);
        idx = 28; #5;  $display("K28 = %h", K_out);
        idx = 29; #5;  $display("K29 = %h", K_out);
        idx = 30; #5;  $display("K30 = %h", K_out);
        idx = 31; #5;  $display("K31 = %h", K_out);
        idx = 32; #5;  $display("K32 = %h", K_out);
        idx = 33; #5;  $display("K33 = %h", K_out);
        idx = 34; #5;  $display("K34 = %h", K_out);
        idx = 35; #5;  $display("K35 = %h", K_out);
        idx = 36; #5;  $display("K36 = %h", K_out);
        idx = 37; #5;  $display("K37 = %h", K_out);
        idx = 38; #5;  $display("K38 = %h", K_out);
        idx = 39; #5;  $display("K39 = %h", K_out);
        idx = 40; #5;  $display("K40 = %h", K_out);
        idx = 41; #5;  $display("K41 = %h", K_out);
        idx = 42; #5;  $display("K42 = %h", K_out);
        idx = 43; #5;  $display("K43 = %h", K_out);
        idx = 44; #5;  $display("K44 = %h", K_out);
        idx = 45; #5;  $display("K45 = %h", K_out);
        idx = 46; #5;  $display("K46 = %h", K_out);
        idx = 47; #5;  $display("K47 = %h", K_out);
        idx = 48; #5;  $display("K48 = %h", K_out);
        idx = 49; #5;  $display("K49 = %h", K_out);
        idx = 50; #5;  $display("K50 = %h", K_out);
        idx = 51; #5;  $display("K51 = %h", K_out);
        idx = 52; #5;  $display("K52 = %h", K_out);
        idx = 53; #5;  $display("K53 = %h", K_out);
        idx = 54; #5;  $display("K54 = %h", K_out);
        idx = 55; #5;  $display("K55 = %h", K_out);
        idx = 56; #5;  $display("K56 = %h", K_out);
        idx = 57; #5;  $display("K57 = %h", K_out);
        idx = 58; #5;  $display("K58 = %h", K_out);
        idx = 59; #5;  $display("K59 = %h", K_out);
        idx = 60; #5;  $display("K60 = %h", K_out);
        idx = 61; #5;  $display("K61 = %h", K_out);
        idx = 62; #5;  $display("K62 = %h", K_out);
        idx = 63; #5;  $display("K63 = %h", K_out);

        $display("\n Hoan thanh test tat ca 64 hang so SHA-256 (HEX)!");
        $finish;
    end

endmodule
