`include "header.rl"

`include "impl.rl"
`include "impl.rl"
// oops, accidentally included it twice
// sure hope an include guard will save me from duplicate definition

module top() {
	wire clk_top, clk_new_top;
	reg rst_n_top = 1;

	clk_shifter#(10000,1000) cs1{
		clk: clk_top,
		rst_n: rst_n_top,
		clk_new: clk_new_top
	};
}

