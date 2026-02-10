module twoToFourDecoder(in, out)
input logic [1:0] in;
output logic [3:0] out;

always_comb begin
case(in)
2'b00: out = 4'b0001; //off
2'b01: out = 4'b0010; //snake-Head
2'b10: out = 4'b0100; //snake-Body
2'b11: out = 4'b1000; //apple
endcase
end
endmodule
