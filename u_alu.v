module u_alu(
	input [1:0] a, b,
	input alu_sel,
	output reg [1:0] alu_out
);

	always @(*)
	begin
		if(alu_sel == 1'b0) alu_out = a + b;
		else alu_out = a - b;
	end
endmodule 
