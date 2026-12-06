`include "header.rl"
`include "header.rl"
// oops, accidentally included it twice
// sure hope an include guard will save me from duplicate definition

module top() {
	wire clk, clk_new;
	reg rst_n = 1;

	clk_shifter#(10000,1000) cs1{
		.clk(clk),
		.rst_n(rst_n),
		.clk_new(clk_new)
	};
}

