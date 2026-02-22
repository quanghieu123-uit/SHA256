module line_buffer #(
    parameter WIDTH = 256
)(
    input         clk,
    input         rst,
    input         we,
    input  [7:0]  din,
    output [7:0]  dout
);
    reg [7:0] mem [0:WIDTH-1];
    reg [$clog2(WIDTH)-1:0] addr;
    reg [7:0] dout_r;
    integer i;

    assign dout = dout_r;

    always @(posedge clk) begin
        if (rst) begin
            addr   <= 0;
            dout_r <= 8'd0;
            for (i=0; i<WIDTH; i=i+1)
                mem[i] <= 8'd0;
        end else if (we) begin
            dout_r <= mem[addr];
            mem[addr] <= din;
            addr <= (addr == WIDTH-1) ? 0 : addr + 1;
        end
    end
endmodule
