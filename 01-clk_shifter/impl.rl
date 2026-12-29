/* Copyright (c) 2026 Blah Blah Blah, Inc.
 * License identifier and stuff
 */

`ifndef IMPL_INCLUDE_GUARD
`define IMPL_INCLUDE_GUARD

module clk_shifter#(
	F_CLK = 5000,
	F_CLK_NEW = 1000
)(
	in clk,
	in rst_n,
	out reg clk_new = 0
) {
	reg [31:0] count = 0;

	@p clk, @n rst_n {
		count <= rst_n ? count == F_CLK/F_CLK_NEW/2 ? 0 : count + 1 : 0;
		clk_new <= rst_n ? count == F_CLK/F_CLK_NEW/2 ? ~clk_new : clk_new : 0;
	}
}

`endif
