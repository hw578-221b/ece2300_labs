//========================================================================
// Multiplier_32x32b_RTL
//========================================================================

`ifndef MULTIPLIER_32x32B_RTL_V
`define MULTIPLIER_32x32B_RTL_V

`include "ece2300/ece2300-misc.v"

module Multiplier_32x32b_RTL
(
  (* keep=1 *) input  logic [31:0] in0,
  (* keep=1 *) input  logic [31:0] in1,
  (* keep=1 *) output logic [31:0] prod
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement 32-bit x 32-bit multiplier using an assign statement
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

  // remove these lines before starting your implementation
  `ECE2300_UNUSED( in0 );
  `ECE2300_UNUSED( in1 );
  `ECE2300_FLOATING( prod );

endmodule

`endif /* MULTIPLIER_32x32B_RTL_V */

