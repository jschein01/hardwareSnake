module DE1_SoC (HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, KEY, SW, LEDR, GPIO_1, CLOCK_50);
    output logic [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
	 output logic [9:0]  LEDR;
    input  logic [3:0]  KEY;
    input  logic [9:0]  SW;
    output logic [35:0] GPIO_1;
    input logic CLOCK_50;

	 // Turn off HEX displays
    assign HEX0 = '1;
    assign HEX1 = '1;
    assign HEX2 = '1;
    assign HEX3 = '1;
    assign HEX4 = '1;
    assign HEX5 = '1;
	 
	 logic left, right, up, down;
	 assign left = ~KEY[3];
	 assign right = ~KEY[2];
	 assign up = ~KEY[1];
	 assign down = ~KEY[0];
	 logic[3:0] direction;
	 //module userControl(clk, left, right, up, down, out);

	 
	 
	 
	 /* Set up system base clock to 1526 Hz (50 MHz / 2**(14+1))
	    ===========================================================*/
	 logic [31:0] clk;
	 logic SYSTEM_CLOCK;
	 
	 clock_divider divider (.clock(CLOCK_50), .divided_clocks(clk));
	 
	 assign SYSTEM_CLOCK = clk[15];// 1526 Hz clock signal	 //clk[15]

	 /* If you notice flickering, set SYSTEM_CLOCK faster.
	    However, this may reduce the brightness of the LED board. */
	
	 
	 /* Set up LED board driver
	    ================================================================== */
	 logic [15:0][15:0]RedPixels; // 16 x 16 array representing red LEDs
    logic [15:0][15:0]GrnPixels; // 16 x 16 array representing green LEDs
	 logic RST;	 // reset - toggle this on startup
	 logic score;
	 logic [7:0]snakeTime;	 
	 logic [4:0] wins;
	 assign RST = SW[9];
	 
	 /* Standard LED Driver instantiation - set once and 'forget it'. 
	    See LEDDriver.sv for more info. Do not modify unless you know what you are doing! */
	 LEDDriver Driver (.CLK(SYSTEM_CLOCK), .RST, .EnableCount(1'b1), .RedPixels, .GrnPixels, .GPIO_1);
	//module controller2D(clk, rst, direction, score, leds);
	//module appleControl(clk, rst, score, leds);
	//module userControl(clk, left, right, up, down, out);
	
		
		always_ff@(posedge SYSTEM_CLOCK)begin
		if(RST)
		snakeTime <= 6'b111100;
		else if(score & snakeTime == 6'b000100)
		snakeTime <= snakeTime - 6'b000001;
		end

	 logic snakeClock;
	 downCounter #(.WIDTH(7)) 
	 snakeClk (.clk(SYSTEM_CLOCK), .reset(RST), .incr(1), .start(snakeTime), .outNum(num), .out(snakeClock));
	 
//	 wallMod walls(clk, RST, SW[8],GrnPixels, RedPixels);
	 userControl controls(.clk(SYSTEM_CLOCK),.rst(RST), .left, .right, .up, .down, .out(direction)); 
	 controller2D snakeControl(.clk(snakeClock), .rst(RST), .direction, .score, .leds(GrnPixels));
	 appleControl apples(.clk(snakeClock), .rst(RST), .score, .leds(RedPixels));
	 winCon win(.clk(snakeClock), .rst(RST), .grn(GrnPixels), .red(RedPixels), .score, .wins);
	 


	 
endmodule

module DE1_SoC_testBench();
     logic [6:0]  HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;
	  logic [9:0]  LEDR;
     logic [3:0]  KEY;
     logic [9:0]  SW;
     logic [35:0] GPIO_1;
     logic clk;
DE1_SoC dut (HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, KEY, SW, LEDR, GPIO_1, clk);
// Set up a simulated clock.
parameter CLOCK_PERIOD=100;
initial begin
clk <= 0;
forever #(CLOCK_PERIOD/2) clk <= ~clk; // Forever toggle the clock
end
// Set up the inputs to the design. Each line is a clock cycle.
initial begin
SW[9] <= 1; KEY[3] <= 0; KEY[2] <= 1; KEY[1] <= 1; KEY[0] <= 1; repeat(2) @(posedge clk);
SW[9] <= 0;  KEY[3] <= 0; repeat(25) @(posedge clk);
KEY[3] <= 1; KEY[2] <= 1; KEY[1] <= 0; KEY[0] <= 1; repeat(25) @(posedge clk);

$stop; // End the simulation.
end
endmodule