module appleControl(clk, rst, score, leds);
	input logic clk, rst, score;
	output logic [15:0][15:0] leds;
	
	logic [3:0] rowOut, colOut;
	
	fourBitLSFR rowLSFR(rst, clk, rowOut);
	fourBitLSFR colLSFR(rst, clk, colOut);


//module appleLight(clk, reset, row, col, rowSel, colSel, score, start, appleOn);	
	genvar x,y;
	generate
		for(x = 0; x < 16; x++) begin : eachRow
			for(y = 0; y < 16; y++) begin: eachCol
			if(x==8 & y==12) begin 
				appleLight startApp(clk, rst, x, y, rowOut, colOut, score, 1, leds[x][y]);
			end else appleLight apple(clk, rst, x, y, rowOut, colOut, score, 0, leds[x][y]);
			end
			end
			
endgenerate
endmodule

module appleControl_testBench();
logic clk, rst, score;
logic [15:0][15:0] leds;
appleControl dut (clk, rst, score, leds);
// Set up a simulated clock.
parameter CLOCK_PERIOD=100;
initial begin
clk <= 0;
forever #(CLOCK_PERIOD/2) clk <= ~clk; // Forever toggle the clock
end
// Set up the inputs to the design. Each line is a clock cycle.
initial begin
rst <= 1; score <= 0; @(posedge clk);
rst <= 0; repeat(3)@(posedge clk);
repeat(2) @(posedge clk);
score<=1; repeat(2) @(posedge clk);
score <=0; repeat(3) @(posedge clk);
score <=1; repeat(3) @(posedge clk);

$stop; // End the simulation.
end
endmodule
