module headLight(clk, reset, left, right, up, down, row, col, leftLight, rightLight, upLight, downLight, head);
input logic clk, reset, left, right, up, down, row, col, leftLight, rightLight, upLight, downLight;
output logic head;
enum{off=0, on=1} ns, ps;


always_comb begin
case(ps)
off:
if((right && leftLight) ^ (left && rightLight) ^ (up && downLight) ^ (down && upLight)) ns = on;
else ns = off;
on:
ns = off;

always_ff begin
if(reset)
ps <= off;
else
ps <= ns;
end
endmodule


