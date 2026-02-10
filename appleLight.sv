module appleLight(clk, reset, row, col, rowSel, colSel, score, start, appleOn);
	input logic clk, reset,score ,start;
	input [3:0] row, col, rowSel, colSel;
	output logic appleOn;
	enum{off=0, on=1} ns, ps;
	
	
always_comb begin
	 case(ps)
		off: if(score && row==rowSel && col==colSel)begin 
		ns = on;
		end else ns = off;
		on: if(score) 
		ns = off;
		else ns = on;
	endcase
end


always_ff @(posedge clk)begin
	if(reset & start) ps <= on;
	else if(reset) ps <= off;
	else ps <= ns;
end

assign appleOn = (ps == on);

endmodule


module appleLight_testBench();
	logic clk, reset, score, start, appleOn;
	logic [3:0] row, col, rowSel, colSel;
	appleLight dut (clk, reset, row, col, rowSel, colSel, score, start, appleOn);
	// Set up a simulated clock.
	parameter CLOCK_PERIOD=100;
	initial begin
	clk <= 0;
	forever #(CLOCK_PERIOD/2) clk <= ~clk; // Forever toggle the clock
	end
	// Set up the inputs to the design. Each line is a clock cycle.
	initial begin
	@(posedge clk);
	reset <= 1; row<= 4'b1100; col<= 4'b0001; @(posedge clk); // Always reset FSMs at start
	reset <= 0; score <= 1; rowSel <= 4'b1100; colSel <= 4'b0001; repeat(5) @(posedge clk);
	$stop; // End the simulation.
	end
endmodule