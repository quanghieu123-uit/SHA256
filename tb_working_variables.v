`timescale 1ns / 1ps

module tb_working_variables;

reg clk;
reg reset;
reg start;
wire [31:0] a, b, c, d, e, f, g, h;

working_variables uut (
    .clk(clk),
    .reset(reset),
    .start(start),
    .a(a), .b(b), .c(c), .d(d),
    .e(e), .f(f), .g(g), .h(h)
);

always #5 clk = ~clk; // clock 10 ns

initial begin
    $display("==== SHA-256 Working Variables Test ====");
    clk = 0;
    reset = 1;
    start = 0;

    #10 reset = 0;
    #10 start = 1;
    #10 start = 0;

    #20;
    $display("a = %h", a);
    $display("b = %h", b);
    $display("c = %h", c);
    $display("d = %h", d);
    $display("e = %h", e);
    $display("f = %h", f);
    $display("g = %h", g);
    $display("h = %h", h);

    #20 $finish;
end

endmodule

