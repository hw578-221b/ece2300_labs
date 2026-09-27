//========================================================================
// Multiplier_2x16b_GL
//========================================================================

`ifndef MULTIPLIER_2x16B_GL
`define MULTIPLIER_2x16B_GL

`include "ece2300/ece2300-misc.v"
`include "lab2/Multiplier_1x16b_GL.v"
`include "lab2/AdderRippleCarry_16b_GL.v"

//''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''''
// Include any GL modules you need to implement your multiplier
//''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

module Multiplier_2x16b_GL
(
  (* keep=1 *) input  wire [15:0] in0,
  (* keep=1 *) input  wire [ 1:0] in1,
  (* keep=1 *) output wire [15:0] prod
);

  wire [14:0] result0;
  wire [15:0] result1;
  wire tmp, cout;

  `ECE2300_UNUSED(tmp);
  `ECE2300_UNUSED(cout);

  Multiplier_1x16b_GL mul0
  (
    .in0  (in0),
    .in1  (in1[0]),
    .prod ({result0, prod[0]})
  );

  Multiplier_1x16b_GL mul1
  (
    .in0  (in0),
    .in1  (in1[1]),
    .prod (result1)
  );

  AdderRippleCarry_16b_GL adder
  (
    .in0  ({1'b0, result0}),
    .in1  (result1),
    .cin  (1'b0),
    .cout (cout),
    .sum  ({tmp, prod[15:1]})
  );

endmodule

`endif  /* MULTIPLIER_2x16B_GL */

