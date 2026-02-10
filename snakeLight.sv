module snakeLight(clk, reset, direction, NL, NR, NT, NB, score, start, lightState, loss,lightOn);
input logic clk, reset, score;
input logic [1:0] start;
input logic [1:0] NL, NR, NT, NB;
input logic [3:0] direction;
logic [3:0] innerDirection; //4'b0001 = right, 4'b0010 = left, 4'b0100 = down, 4'b1000 = up
output logic [1:0] lightState; //[00=off, 01= body, 10 = head]
output logic lightOn, loss;

logic [1:0] ns, ps;

always_ff @(posedge clk) begin
	if(reset) begin
	 if(start != 2'b00 )
			innerDirection <= 4'b0010;
		else innerDirection <= 4'b0000;
	end
		else if(ps == 2'b00)
		innerDirection <= direction;
end

always_comb begin
case(ps)
	2'b00:
		if ((NL==2'b10 && (direction ==4'b0001)) | (NR==2'b10 && (direction ==4'b0010)) | (NT==2'b10 && (direction==4'b0100)) | (NB==2'b10 && (direction == 4'b1000)))begin 
			ns = 2'b10;
			loss = 0;
			end
		else begin 
		ns= 2'b00;
		loss = 0;
		end
	2'b01: if(!score & ((NR==2'b00 && (innerDirection == 4'b0010)) | (NL==2'b00 && (innerDirection==4'b0001)) | (NT==2'b00 && (innerDirection == 4'b0100)) | (NB==2'b00 && (innerDirection == 4'b1000))))begin
			ns = 2'b00; 
			loss = 0;	
		end else begin 
			ns = 2'b01;
			loss = 0;
		end
	2'b10: if((NL==2'b01 && direction == 4'b0010) | (NR == 2'b01 & direction == 4'b0001) | (NT == 2'b01 & direction == 4'b1000) | (NB == 2'b01 & direction == 4'b0100))begin 
		ns = 2'b00;
		loss = 1;
	end else begin 
	ns = 2'b01;
	loss = 0;
	end default:begin 
	ns = 2'b00;
	loss = 0;
	end
	endcase
end

always_ff @(posedge clk) begin
if(reset)begin
	ps <= start;
end else if(loss) ps<=2'b00; 
else begin
ps<=ns;
end
end


assign lightState = ps;
assign lightOn = (ps==2'b10 | ps == 2'b01);
endmodule


module snakeLight_testBench();
logic clk, reset, score,loss, lightOn;
logic [1:0] start;
logic [1:0] NL, NR, NT, NB, lightState; 
logic [3:0] direction;
logic [3:0] innerDirection;
snakeLight dut (clk, reset, direction, NL, NR, NT, NB, score, start, lightState, loss, lightOn);
// Set up a simulated clock.
parameter CLOCK_PERIOD=100;
initial begin
clk <= 0;
forever #(CLOCK_PERIOD/2) clk <= ~clk; // Forever toggle the clock
end
// Set up the inputs to the design. Each line is a clock cycle.
initial begin
reset<= 1; direction <= 4'b0010; NL <= 1;  NR <=0;  NT<=0; NB <= 0; start<=2'b10; @(posedge clk);
reset <= 0;repeat(1) @(posedge clk);
NL <= 0; score <= 1; @(posedge clk);
repeat(2) @(posedge clk);
NR <= 2'b10; score <= 0;repeat(2) @(posedge clk);
$stop; // End the simulation.
end
endmodule