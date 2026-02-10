module apple(clk, rst, row_sel, col_sel, lightOn)
input logic clk, rst, row_sel, col_sel;
logic on;
output logic[1:0] lightOn;

enum{off, on} ps, ns;
