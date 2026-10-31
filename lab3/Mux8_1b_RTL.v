//========================================================================
// Mux8_1b_RTL
//========================================================================

`ifndef MUX8_1B_RTL_V
`define MUX8_1B_RTL_V

`include "ece2300/ece2300-misc.v"

module Mux8_1b_RTL
(
  (* keep=1 *) input  logic       in0,
  (* keep=1 *) input  logic       in1,
  (* keep=1 *) input  logic       in2,
  (* keep=1 *) input  logic       in3,
  (* keep=1 *) input  logic       in4,
  (* keep=1 *) input  logic       in5,
  (* keep=1 *) input  logic       in6,
  (* keep=1 *) input  logic       in7,
  (* keep=1 *) input  logic [2:0] sel,
  (* keep=1 *) output logic       out
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement 1-bit 8-to-1 mux using RTL modeling
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // You must use a single always_comb block with a case statement. Do
  // not use a ternary operator. You cannot use any explicit gate-level
  // modeling.

  // remove these lines before starting your implementation
  `ECE2300_UNUSED( in0 );
  `ECE2300_UNUSED( in1 );
  `ECE2300_UNUSED( in2 );
  `ECE2300_UNUSED( in3 );
  `ECE2300_UNUSED( in4 );
  `ECE2300_UNUSED( in5 );
  `ECE2300_UNUSED( in6 );
  `ECE2300_UNUSED( in7 );
  `ECE2300_UNUSED( sel );
  `ECE2300_FLOATING( out );

endmodule

`endif /* MUX8_1B_RTL_V */

