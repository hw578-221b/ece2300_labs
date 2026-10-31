//========================================================================
// Mux2_32b_RTL
//========================================================================

`ifndef MUX2_32B_RTL_V
`define MUX2_32B_RTL_V

`include "ece2300/ece2300-misc.v"

module Mux2_32b_RTL
(
  (* keep=1 *) input  logic [31:0] in0,
  (* keep=1 *) input  logic [31:0] in1,
  (* keep=1 *) input  logic        sel,
  (* keep=1 *) output logic [31:0] out
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement 32-bit 2-to-1 mux using RTL modeling
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // You must use an assign statement with a ternary. Do not use a case
  // statement. You cannot use any explicit gate-level modeling.

  // remove these lines before starting your implementation
  `ECE2300_UNUSED( in0 );
  `ECE2300_UNUSED( in1 );
  `ECE2300_UNUSED( sel );
  `ECE2300_FLOATING( out );

endmodule

`endif /* MUX2_32B_RTL_V */

