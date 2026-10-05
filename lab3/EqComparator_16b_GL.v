//========================================================================
// EqComparator_16b_GL
//========================================================================

`ifndef EQCOMPARATOR_16B_GL_V
`define EQCOMPARATOR_16B_GL_V

`include "ece2300/ece2300-misc.v"

module EqComparator_16b_GL
(
  (* keep=1 *) input  wire [15:0] in0,
  (* keep=1 *) input  wire [15:0] in1,
  (* keep=1 *) output wire        eq
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement a 16-bit equality comparator using gate-level modeling
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

  // remove these lines before starting your implementation
  `ECE2300_UNUSED( in0 );
  `ECE2300_UNUSED( in1 );
  `ECE2300_FLOATING( eq );

endmodule

`endif /* EQCOMPARATOR_16B_GL_V */

