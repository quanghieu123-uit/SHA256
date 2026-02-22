module median_filter (
    input         clk,
    input         rst_n,
    input   [7:0] p1, p2, p3,
    input   [7:0] p4, p5, p6,
    input   [7:0] p7, p8, p9,
    output  reg [7:0] median_out
);

    // ---------------- STAGE 1 REG ----------------
    reg [7:0] r1_min, r1_med, r1_max;
    reg [7:0] r2_min, r2_med, r2_max;
    reg [7:0] r3_min, r3_med, r3_max;

    // ---------------- STAGE 2 REG ----------------
    reg [7:0] cand1, cand2, cand3;

    // temp wires
    reg [7:0] dummy_hi, dummy_lo;

    // ---------------- SORT 3 FUNCTION ----------------
    function [23:0] sort3_func;
        input [7:0] a, b, c;
        reg   [7:0] x, y, z, t;
        begin
            x = a; y = b; z = c;

            if (x > y) begin t = x; x = y; y = t; end
            if (y > z) begin t = y; y = z; z = t; end
            if (x > y) begin t = x; x = y; y = t; end

            sort3_func = {z, y, x}; // max, med, min
        end
    endfunction

    // ---------------- PIPELINE ----------------
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            r1_min <= 0; r1_med <= 0; r1_max <= 0;
            r2_min <= 0; r2_med <= 0; r2_max <= 0;
            r3_min <= 0; r3_med <= 0; r3_max <= 0;
            cand1  <= 0; cand2  <= 0; cand3  <= 0;
            median_out <= 0;
        end
        else begin
            // ================= STAGE 1 =================
            {r1_max, r1_med, r1_min} <= sort3_func(p1, p2, p3);
            {r2_max, r2_med, r2_min} <= sort3_func(p4, p5, p6);
            {r3_max, r3_med, r3_min} <= sort3_func(p7, p8, p9);

            // ================= STAGE 2 =================
            // Median of row medians
            {dummy_hi, cand1, dummy_lo} <= sort3_func(r1_med, r2_med, r3_med);

            // Max of row minimums
            cand2 <= (r1_min >= r2_min) ?
                        ((r1_min >= r3_min) ? r1_min : r3_min) :
                        ((r2_min >= r3_min) ? r2_min : r3_min);

            // Min of row maximums
            cand3 <= (r1_max <= r2_max) ?
                        ((r1_max <= r3_max) ? r1_max : r3_max) :
                        ((r2_max <= r3_max) ? r2_max : r3_max);

            // ================= STAGE 3 =================
            {dummy_hi, median_out, dummy_lo} <= sort3_func(cand1, cand2, cand3);
        end
    end

endmodule
