module userControl(clk, rst, left, right, up, down, out);
input logic clk, rst, left, right, up, down;
logic [3:0] interMed, in, leftVal, rightVal, upVal, downVal, ps;
output logic [3:0]out;


//4'b0001 = right, 4'b0010 = left, 4'b0100 = down, 4'b1000 = up

assign leftVal = 4'b0010; 
assign rightVal = 4'b0001;
assign upVal = 4'b1000;
assign downVal = 4'b0100;

always_ff @(posedge clk) begin
if(rst) begin
	in <= leftVal;
end else if(left)begin
	if(in != rightVal)
		in <= leftVal;
end else if (right) begin
	if(in != leftVal) 
		in <= rightVal;
end else if(up) begin
		if(in != downVal)
		in <= upVal;
end else if(down) begin
		if(in != upVal)
			in <= downVal;
end else
in <= in;
end


always_ff @(posedge clk) begin
if(rst)begin
	ps <= 4'b0010;
	interMed <= 4'b0010;
end
else begin
interMed <= in;
ps <= interMed;
end
end

assign out = ps;

endmodule

module userControl_testBench();
logic clk, rst, left, right, up, down;
logic [3:0] out;
userControl dut (clk, rst, left, right, up, down, out);
// Set up a simulated clock.
parameter CLOCK_PERIOD=100;
initial begin
clk <= 0;
forever #(CLOCK_PERIOD/2) clk <= ~clk; // Forever toggle the clock
end
// Set up the inputs to the design. Each line is a clock cycle.
initial begin
rst <= 1; left <= 1; right <= 0; up <= 0; down <= 0;@(posedge clk);
rst <= 0; left<=1; @(posedge clk);
left<=0; repeat(3) @(posedge clk);
right<=1; repeat(3)@(posedge clk);
$stop; // End the simulation.
end
endmodule
