//========================================================================
// Multiplier_2x16b_GL
//========================================================================

`ifndef MULTIPLIER_2x16B_GL
`define MULTIPLIER_2x16B_GL

`include "ece2300/ece2300-misc.v"

//''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''''
// Include any GL modules you need to implement your multiplier
//''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

module Multiplier_2x16b_GL
(
  (* keep=1 *) input  wire [15:0] in0,
  (* keep=1 *) input  wire  [1:0] in1,
  (* keep=1 *) output wire [15:0] prod
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement 2-bit x 16-bit multiplier by instantiating other modules
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

  // remove these lines before starting your implementation
  `ECE2300_UNUSED( in0 );
  `ECE2300_UNUSED( in1 );
  `ECE2300_FLOATING( prod );

endmodule

`endif /* MULTIPLIER_2x16B_GL */

