module wallMod(clk, rst, switch, grn ,red);
input logic clk, rst, switch;
output logic [15:0][15:0] grn, red;

	integer x;
	always_ff@(posedge clk) begin
	if(switch) begin
		for(x = 0; x < 16; x++) begin
			grn[15][x] = 1;
			grn[0][x] = 1;
			end
			end
		end
endmodule
