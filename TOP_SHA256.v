`timescale 1ns/1ps
module TOP_SHA256 (
    input  wire        clk,
    input  wire        reset,         // active high
    input  wire        start,         // pulse để bắt đầu xử lý
    input  wire [63:0] msg_length,    // độ dài message (bit)
    input  wire [447:0] message_in,   // message 448 bit (đặt ở MSB)
    output reg  [255:0] hash_out,
    output reg          done
);

    // ============================================================
    // Wires & Internal signals
    // ============================================================
    wire [511:0] padded_block;
    wire [511:0] M_bus;
    wire [32*64-1:0] W_bus;
    wire [255:0] H_init_bus;
    wire [31:0]  K_value;
    wire [31:0]  Wt;

    // ============================================================
    // Registers
    // ============================================================
    reg [31:0] a, b, c, d, e, f, g, h;
    reg [31:0] H_prev [0:7];
    reg [31:0] H_new  [0:7];
    reg [5:0]  idx; // chỉ khai báo 1 lần ở đây!

    wire [31:0] a_next, b_next, c_next, d_next, e_next, f_next, g_next, h_next;

    // ============================================================
    // Submodules
    // ============================================================
    initial_hash init_h (
        .H_out(H_init_bus)
    );

    preprocess #(.MAX_LEN(448)) pre (
        .clk(clk),
        .reset(reset),
        .start(start),
        .length(msg_length),
        .message_in(message_in),
        .padded_block(padded_block),
        .done()
    );

    parsing par (
        .padded_block(padded_block),
        .M_out(M_bus)
    );

    message_schedule ms (
        .M_in(M_bus),
        .W_out(W_bus)
    );

    sha256_constants Krom (
        .index(idx),
        .K_value(K_value)
    );

    compression_round round_unit (
        .a_in(a), .b_in(b), .c_in(c), .d_in(d),
        .e_in(e), .f_in(f), .g_in(g), .h_in(h),
        .Kt(K_value),
        .Wt(Wt),
        .a_out(a_next), .b_out(b_next), .c_out(c_next), .d_out(d_next),
        .e_out(e_next), .f_out(f_next), .g_out(g_next), .h_out(h_next)
    );

    assign Wt = W_bus[32*(64 - idx) - 1 -: 32];

    // ============================================================
    // FSM States
    // ============================================================
    localparam [1:0]
        S_IDLE  = 2'd0,
        S_LOAD  = 2'd1,
        S_ROUND = 2'd2,
        S_FIN   = 2'd3;

    reg [1:0] state, next_state;

    // ============================================================
    // State update
    // ============================================================
    always @(posedge clk or posedge reset) begin
        if (reset)
            state <= S_IDLE;
        else
            state <= next_state;
    end

    // ============================================================
    // Next state logic
    // ============================================================
    always @(*) begin
        next_state = state;
        case (state)
            S_IDLE:  if (start) next_state = S_LOAD;
            S_LOAD:  next_state = S_ROUND;
            S_ROUND: if (idx == 6'd63) next_state = S_FIN;
            S_FIN:   next_state = S_IDLE;
        endcase
    end

    // ============================================================
    // Datapath
    // ============================================================
    integer i;
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            done <= 1'b0;
            idx  <= 6'd0;
            hash_out <= 256'd0;
            for (i=0; i<8; i=i+1) begin
                H_prev[i] <= 32'd0;
                H_new[i]  <= 32'd0;
            end
            a <= 0; b <= 0; c <= 0; d <= 0;
            e <= 0; f <= 0; g <= 0; h <= 0;
        end else begin
            case (state)
                S_IDLE: begin
                    done <= 1'b0;
                    idx  <= 6'd0;
                end
                S_LOAD: begin
                    H_prev[0] <= H_init_bus[255:224];
                    H_prev[1] <= H_init_bus[223:192];
                    H_prev[2] <= H_init_bus[191:160];
                    H_prev[3] <= H_init_bus[159:128];
                    H_prev[4] <= H_init_bus[127:96];
                    H_prev[5] <= H_init_bus[95:64];
                    H_prev[6] <= H_init_bus[63:32];
                    H_prev[7] <= H_init_bus[31:0];

                    a <= H_init_bus[255:224];
                    b <= H_init_bus[223:192];
                    c <= H_init_bus[191:160];
                    d <= H_init_bus[159:128];
                    e <= H_init_bus[127:96];
                    f <= H_init_bus[95:64];
                    g <= H_init_bus[63:32];
                    h <= H_init_bus[31:0];

                    idx <= 6'd0;
                end
                S_ROUND: begin
                    a <= a_next;
                    b <= b_next;
                    c <= c_next;
                    d <= d_next;
                    e <= e_next;
                    f <= f_next;
                    g <= g_next;
                    h <= h_next;
                    if (idx < 6'd63)
                        idx <= idx + 1'b1;
                end
                S_FIN: begin
                    H_new[0] <= H_prev[0] + a;
                    H_new[1] <= H_prev[1] + b;
                    H_new[2] <= H_prev[2] + c;
                    H_new[3] <= H_prev[3] + d;
                    H_new[4] <= H_prev[4] + e;
                    H_new[5] <= H_prev[5] + f;
                    H_new[6] <= H_prev[6] + g;
                    H_new[7] <= H_prev[7] + h;

                    hash_out <= {
                        H_prev[0] + a,
                        H_prev[1] + b,
                        H_prev[2] + c,
                        H_prev[3] + d,
                        H_prev[4] + e,
                        H_prev[5] + f,
                        H_prev[6] + g,
                        H_prev[7] + h
                    };
                    done <= 1'b1;
                end
            endcase
        end
    end
endmodule
