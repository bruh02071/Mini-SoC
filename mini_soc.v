module mini_soc(
	input clk, rst,
	input alu_sel, mux_sel,
	output [1:0] soc_out	
);
	wire [3:0] count;	
	wire [1:0] alu_out;

	u_counter u1(.clk(clk), .rst(rst), .count(count));
	u_alu u2(.alu_sel(alu_sel), .a(count[3:2]), .b(count[1:0]), .alu_out(alu_out));
	u_mux2to1 u3(.in0(count[3:2]), .in1(alu_out), .mux_sel(mux_sel), .mux_out(soc_out));
endmodule 
