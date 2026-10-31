//========================================================================
// Mux4_32b_RTL
//========================================================================

`ifndef MUX4_32b_RTL
`define MUX4_32b_RTL

`include "ece2300/ece2300-misc.v"

module Mux4_32b_RTL
(
  (* keep=1 *) input  logic [31:0] in0,
  (* keep=1 *) input  logic [31:0] in1,
  (* keep=1 *) input  logic [31:0] in2,
  (* keep=1 *) input  logic [31:0] in3,
  (* keep=1 *) input  logic  [1:0] sel,
  (* keep=1 *) output logic [31:0] out
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement 32-bit 4-to-1 mux using if/else or case statement
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // You must use a single always_comb block with a case statement. Do
  // not use a ternary operator. You cannot use any explicit gate-level
  // modeling.

  // remove these lines before starting your implementation
  `ECE2300_UNUSED( in0 );
  `ECE2300_UNUSED( in1 );
  `ECE2300_UNUSED( in2 );
  `ECE2300_UNUSED( in3 );
  `ECE2300_UNUSED( sel );
  `ECE2300_FLOATING( out );

endmodule

`endif /* MUX4_32b_RTL */

