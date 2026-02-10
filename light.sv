module light #(parameter X=0, parameter Y=0)
(clk, reset, on);
input logic clk, reset;
output logic [1:0] on;
enum{off=0, red=1, green=2, orange=3} ps, ns;

always_comb begin
case(ps)
off: ns = red;
red: ns = green;
green: ns = orange;
orange: ns = off;
endcase
end

always_ff @(posedge clk) begin
if(reset)
ps <= off;
else
ps <= ns;
end

assign on = ps;

endmodule


module light_testBench();
logic clk, reset, on;
light dut (clk, reset, on);
// Set up a simulated clock.
parameter CLOCK_PERIOD=100;
initial begin
clk <= 0;
forever #(CLOCK_PERIOD/2) clk <= ~clk; // Forever toggle the clock
end
// Set up the inputs to the design. Each line is a clock cycle.
initial begin
@(posedge clk);
reset <= 1;@(posedge clk); // Always reset FSMs at start
reset <= 0; @(posedge clk);
repeat(15); @(posedge clk);
$stop; // End the simulation.
end
endmodule
