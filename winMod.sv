module winMod(rst, appleSignal, snakeSignal, out);
input logic rst, appleSignal, snakeSignal;
output logic out;

always_comb begin
if(rst)
out = 0;
else
out = appleSignal & snakeSignal;
end

endmodule


	// takes in signals from both leds @ every point, and outputs their and
