/* Copyright (c) 2026 Blah Blah Blah, Inc.
 * License identifier and stuff
 */

`ifndef INCLUDE_GUARD
`define INCLUDE_GUARD

module clk_shifter#(
	F_CLK = 5000,
	F_CLK_NEW = 1000
)(
	input clk,
	input rst_n,
	output reg clk_new = 0
) {
	reg [31:0] count = 0;

	@rise clk, @fall rst_n {
		count <= rst_n ? count == F_CLK/F_CLK_NEW/2 ? 0 : count + 1 : 0;
		clk_new <= rst_n ? count == F_CLK/F_CLK_NEW/2 ? ~clk_new : clk_new : 0;
	}
}

`endif

