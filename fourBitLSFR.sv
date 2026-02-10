module fourBitLSFR(reset, clk, out);
input logic clk, reset;
output logic [3:0] out;
logic in;
logic [3:0] q;
assign in = q[3] ~^ q[0];

always_ff @(posedge clk) begin
if(reset)
q <= 0;
else begin
q[0] <= in;
q[3:1] <= q[2:0];
end
end

assign out = q;
endmodule

module fourBitLSFR_testbench();
logic reset, clk, in;
logic [3:0] out;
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