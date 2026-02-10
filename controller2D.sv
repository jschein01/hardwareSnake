module controller2D(clk, rst, direction, score, leds);
	input logic clk, rst, score;
	input logic[3:0] direction;
	output logic [15:0][15:0] leds;
	logic [15:0][15:0] [1:0] states;
	logic loss;
	genvar x,y;

//module snakeLight(clk, reset, direction, NL, NR, NT, NB, score, start, lightState, loss, lightOn);

	generate
		for(x = 0; x < 16; x++) begin : eachRow
			for(y = 0; y < 16; y++) begin: eachCol
				if(x==0 & y==0) snakeLight snakeMod(.clk(clk), .reset(rst), .direction(direction), .NL(states[x][y+1]), .NR(states[x][15]), .NT(states[15][y]), .NB(states[x+1][y]), .score(score), .start(2'b00), .lightState(states[x][y]),.loss,.lightOn(leds[x][y]));
				else if(y==0 & x!= 15) snakeLight snakeMod(.clk(clk), .reset(rst), .direction(direction), .NL(states[x][y+1]), .NR(states[x][15]), .NT(states[x-1][y]), .NB(states[x+1][y]), .score(score), .start(2'b00), .lightState(states[x][y]),.loss,.lightOn(leds[x][y]));
				else if(x==0 & y != 15) snakeLight snakeMod(.clk(clk), .reset(rst), .direction(direction), .NL(states[x][y+1]), .NR(states[x][y-1]), .NT(states[15][y]), .NB(states[x+1][y]), .score(score), .start(2'b00), .lightState(states[x][y]),.loss,.lightOn(leds[x][y]));
				else if (x==15 & y==15) snakeLight snakeMod(.clk(clk), .reset(rst), .direction(direction), .NL(states[x][0]), .NR(states[x][y-1]), .NT(states[x-1][y]), .NB(states[0][y]), .score(score), .start(2'b00), .lightState(states[x][y]),.loss,.lightOn(leds[x][y]));
				else if(y==15 & x!=0) snakeLight snakeMod(.clk(clk), .reset(rst), .direction(direction), .NL(states[x][0]), .NR(states[x][y-1]), .NT(states[x-1][y]), .NB(states[x+1][y]), .score(score), .start(2'b00), .lightState(states[x][y]),.loss,.lightOn(leds[x][y]));
				else if(x==15 & y!=0) snakeLight snakeMod(.clk(clk), .reset(rst), .direction(direction), .NL(states[x][y+1]), .NR(states[x][y-1]), .NT(states[x-1][y]), .NB(states[0][y]), .score(score), .start(2'b00), .lightState(states[x][y]),.loss,.lightOn(leds[x][y]));
				else if(x==15 & y==0) snakeLight snakeMod(.clk(clk), .reset(rst), .direction(direction), .NL(states[x][y+1]), .NR(states[x][15]), .NT(states[x-1][y]), .NB(states[0][y]), .score(score), .start(2'b00), .lightState(states[x][y]),.loss,.lightOn(leds[x][y]));
				else if(x==0 & y==15) snakeLight snakeMod(.clk(clk), .reset(rst), .direction(direction), .NL(states[x][0]), .NR(states[x][y-1]), .NT(states[15][y]), .NB(states[0][y]), .score(score), .start(2'b00), .lightState(states[x][y]),.loss,.lightOn(leds[x][y]));
				else if((x==8)) begin
						if(y==9) begin
						snakeLight startHead(.clk(clk), .reset(rst), .direction(direction), .NL(states[x][y+1]), .NR(states[x][y-1]), .NT(states[x-1][y]), .NB(states[x+1][y]), .score(score), .start(2'b10), .lightState(states[x][y]),.loss,.lightOn(leds[x][y]));
					end else if(y==7 | y== 8) begin
						snakeLight startBody(.clk(clk), .reset(rst), .direction(direction), .NL(states[x][y+1]), .NR(states[x][y-1]), .NT(states[x-1][y]), .NB(states[x+1][y]), .score(score), .start(2'b01),.lightState(states[x][y]), .loss,.lightOn(leds[x][y]));
				end else 
						snakeLight snakeMod(.clk(clk), .reset(rst), .direction(direction), .NL(states[x][y+1]), .NR(states[x][y-1]), .NT(states[x-1][y]), .NB(states[x+1][y]), .score(score), .start(2'b00),.lightState(states[x][y]),.loss, .lightOn(leds[x][y]));
				 end else if(x!= 0 & x!= 15 & y!= 15 & y!=0) begin
					snakeLight snakeMod(.clk(clk), .reset(rst), .direction(direction), .NL(states[x][y+1]), .NR(states[x][y-1]), .NT(states[x-1][y]), .NB(states[x+1][y]), .score(score), .start(2'b00),.lightState(states[x][y]), .loss,.lightOn(leds[x][y]));
				end
				end
			end
endgenerate
endmodule

module controller2D_testBench();
logic clk, rst, score;
logic [3:0] direction;
logic [15:0][15:0] leds;
controller2D dut (clk, rst, direction, score, leds);
// Set up a simulated clock.
parameter CLOCK_PERIOD=100;
initial begin
clk <= 0;
forever #(CLOCK_PERIOD/2) clk <= ~clk; // Forever toggle the clock
end
// Set up the inputs to the design. Each line is a clock cycle.
initial begin
rst <= 1; direction <= 4'b0010; repeat(2) @(posedge clk);
rst <= 0; repeat(3)@(posedge clk);
direction <= 4'b1000; repeat(2) @(posedge clk);
direction <=4'b0100; repeat(3) @(posedge clk);


$stop; // End the simulation.
end
endmodule