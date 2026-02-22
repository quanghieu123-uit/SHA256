// clamp x between lo and hi
module clamp3(
    input  [7:0] x,
    input  [7:0] lo,
    input  [7:0] hi,
    output [7:0] y
);
    assign y = (x < lo) ? lo :
               (x > hi) ? hi : x;
endmodule
