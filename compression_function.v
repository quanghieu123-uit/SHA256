module compression_round (
    input  wire [31:0] a_in, b_in, c_in, d_in, e_in, f_in, g_in, h_in,
    input  wire [31:0] Kt,
    input  wire [31:0] Wt,
    output wire [31:0] a_out, b_out, c_out, d_out, e_out, f_out, g_out, h_out
);

    // --- ROTR function ---
    function [31:0] ROTR;
        input [31:0] x;
        input integer n;
        begin
            ROTR = (x >> n) | (x << (32 - n));
        end
    endfunction

    // --- Σ and functions ---
    wire [31:0] Sigma0 = ROTR(a_in, 2) ^ ROTR(a_in, 13) ^ ROTR(a_in, 22);
    wire [31:0] Sigma1 = ROTR(e_in, 6) ^ ROTR(e_in, 11) ^ ROTR(e_in, 25);
    wire [31:0] Ch     = (e_in & f_in) ^ (~e_in & g_in);
    wire [31:0] Maj    = (a_in & b_in) ^ (a_in & c_in) ^ (b_in & c_in);

    // --- T1 and T2 ---
    wire [31:0] T1 = h_in + Sigma1 + Ch + Kt + Wt;
    wire [31:0] T2 = Sigma0 + Maj;

    // --- Update registers ---
    assign a_out = T1 + T2;
    assign b_out = a_in;
    assign c_out = b_in;
    assign d_out = c_in;
    assign e_out = d_in + T1;
    assign f_out = e_in;
    assign g_out = f_in;
    assign h_out = g_in;

endmodule

