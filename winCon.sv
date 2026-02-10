module winCon(clk, rst, grn, red, score, wins);
	input logic clk, rst;
	input logic [15:0][15:0] grn, red;
	logic [15:0][15:0]eaten;
	output logic score;
	output logic [4:0] wins;
	logic ate;
	
	genvar x,y;
	generate
		for(x = 0; x < 16; x++) begin : eachRow
			for(y = 0; y < 16; y++) begin: eachCol
				winMod mod(rst, red[x][y], grn[x][y], eaten[x][y]);
			end
			end
endgenerate
assign ate = eaten > 0;

always_ff @(posedge clk) begin
if(rst) begin
	wins <= 5'b00000;
end else if(ate)
	wins <= wins + 5'b00001;
end

assign score = ate;
endmodule

module winCon_testBench();
logic clk, rst, score;
logic [15:0][15:0] grn, red;
logic [4:0] wins;
winCon dut (clk, rst, grn, red, score, wins);
// Set up a simulated clock.
parameter CLOCK_PERIOD=100;
initial begin
clk <= 0;
forever #(CLOCK_PERIOD/2) clk <= ~clk; // Forever toggle the clock
end
// Set up the inputs to the design. Each line is a clock cycle.
initial begin
rst <= 1; repeat(2) @(posedge clk);
rst <= 0; repeat(3)@(posedge clk);
grn[10][10] <= 1; red[10][10] <=1; repeat(2) @(posedge clk);



$stop; // End the simulation.
end
endmodule


