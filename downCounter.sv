module downCounter #(parameter WIDTH=8)
(clk, reset, incr, start, outNum, out);

output logic [WIDTH-1:0] outNum;
output logic out;
input logic incr, reset, clk;
input logic [WIDTH-1:0] start;

always_ff @(posedge clk) begin
if(reset) outNum <= start;
else if (incr) outNum <= outNum - 1;
else if (outNum== 0) outNum <= start;
end

assign out = (reset | outNum == 0);
endmodule



module downCounter_testBench();
logic clk, reset, incr, out;
logic [8:0] outNum, start;
assign start = 9'b111111111;
downCounter #(4) 
dut (clk, reset, incr, start, outNum, out);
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
reset <= 0; incr <= 1; @(posedge clk);
@(posedge clk);
@(posedge clk);
@(posedge clk);
@(posedge clk);
@(posedge clk);
@(posedge clk);
@(posedge clk);
@(posedge clk);
repeat(25) @(posedge clk);
$stop; // End the simulation.
end
endmodule