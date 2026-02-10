module bodyLight(clk, reset, row, col, len, on, start)
input logic clk, reset, row, col, start;
input logic [15:0] len;
output logic on;

enum{off=0, on=1} ns, ps;

always_comb begin
case(ps)
off:
on:
endcase
end