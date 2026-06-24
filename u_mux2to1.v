module u_mux2to1(
	input [1:0] in0, in1,
	input mux_sel,
	output [1:0] mux_out
);

	assign mux_out = mux_sel ? in1 : in0;
endmodule 
