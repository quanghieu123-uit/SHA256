module mssv_23520470 (
    input  wire       clk,
    input  wire       rst_n,
    input  wire       load,          // lệnh nhập
    input  wire [3:0] digit_in,      // số nhập (0–9)
    output reg  [3:0] digit_out,     // số MSSV đang chạy
    output reg        valid,          // báo output hợp lệ
    output reg        done            // chạy xong MSSV
);

    // ==============================
    // MSSV ROM
    // ==============================
    reg [3:0] mssv [0:7];
    initial begin
        mssv[0] = 4'd2;
        mssv[1] = 4'd3;
        mssv[2] = 4'd5;
        mssv[3] = 4'd2;
        mssv[4] = 4'd0;
        mssv[5] = 4'd4;
        mssv[6] = 4'd7;
        mssv[7] = 4'd0;
    end

    // ==============================
    // FSM states
    // ==============================
    localparam IDLE = 1'b0;
    localparam RUN  = 1'b1;

    reg state;
    reg [2:0] index;       // chạy từ 0 → 7
    reg found;              // có tìm thấy digit_in không
    integer i;

    // ==============================
    // FSM
    // ==============================
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state     <= IDLE;
            index     <= 0;
            digit_out <= 0;
            valid     <= 0;
            done      <= 0;
        end else begin
            case (state)

            // --------------------------
            // IDLE: chờ load
            // --------------------------
            IDLE: begin
                valid <= 0;
                done  <= 0;

                if (load) begin
                    found = 0;
                    index = 0;

                    // tìm vị trí xuất hiện đầu tiên
                    for (i = 0; i < 8; i = i + 1) begin
                        if (!found && mssv[i] == digit_in) begin
                            index = i[2:0];
                            found = 1;
                        end
                    end

                    // nếu không tìm thấy → index = 0
                    state <= RUN;
                end
            end

            // --------------------------
            // RUN: phát MSSV
            // --------------------------
            RUN: begin
                digit_out <= mssv[index];
                valid     <= 1;

                if (index == 7) begin
                    state <= IDLE;
                    valid <= 0;
                    done  <= 1;
                end else begin
                    index <= index + 1;
                end
            end

            endcase
        end
    end

endmodule

