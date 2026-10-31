//========================================================================
// Adder_32b_GL
//========================================================================

`ifndef ADDER_32B_GL_V
`define ADDER_32B_GL_V

`include "ece2300/ece2300-misc.v"
`include "lab2/AdderCarrySelect_16b_GL.v"

module Adder_32b_GL
(
  (* keep=1 *) input  wire [31:0] in0,
  (* keep=1 *) input  wire [31:0] in1,
  (* keep=1 *) output wire [31:0] sum
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement 32-bit adder using two 16-bit GL carry select adders
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

  // remove these lines before starting your implementation
  `ECE2300_UNUSED( in0 );
  `ECE2300_UNUSED( in1 );
  `ECE2300_FLOATING( sum );

endmodule

`endif /* ADDER_32B_GL_V */

