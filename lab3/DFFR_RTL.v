//========================================================================
// DFFR_RTL
//========================================================================

`ifndef DFFR_RTL_V
`define DFFR_RTL_V

`include "ece2300/ece2300-misc.v"

module DFFR_RTL
(
  (* keep=1 *) input  logic clk,
  (* keep=1 *) input  logic rst,
  (* keep=1 *) input  logic d,
  (* keep=1 *) output logic q
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement D flip-flop with reset using RTL
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // You _must_ use a single always_ff block for you RTL modeling. You
  // cannot use any explicit gate-level modeling.

  // remove these lines before starting your implementation
  `ECE2300_UNUSED( clk );
  `ECE2300_UNUSED( rst );
  `ECE2300_UNUSED( d );
  `ECE2300_FLOATING( q );

endmodule

`endif /* DFFR_RTL_V */

