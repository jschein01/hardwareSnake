module LSFR(reset, clk, out);
input logic clk, reset;
output logic [8:0] out;
logic in;
logic [7:0] q;
assign in = q[6] ~^ q[5];

always_ff @(posedge clk) begin
if(reset)
q <= 0;
else begin
q[0] <= in;
q[7:1] <= q[6:0];
end
end

assign out = q;
endmodule

module LSFR_testbench();
logic reset, clk, in;
logic [8:0] out;
LSFR dut (reset,clk, out);
// Set up a simulated clock.
parameter CLOCK_PERIOD=100;
initial begin
clk <= 0;
forever #(CLOCK_PERIOD/2) clk <= ~clk; // Forever toggle the clock
end
// Set up the inputs to the design. Each line is a clock cycle.
initial begin
reset <= 1; repeat(2) @(posedge clk);
reset <=0; @(posedge clk);
repeat(100)@(posedge clk);
$stop; // End the simulation.
end
endmodule