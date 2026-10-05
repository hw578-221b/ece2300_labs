//========================================================================
// Register_16b_RTL
//========================================================================

`ifndef REGISTER_16B_RTL_V
`define REGISTER_16B_RTL_V

`include "ece2300/ece2300-misc.v"

module Register_16b_RTL
(
  (* keep=1 *) input  logic        clk,
  (* keep=1 *) input  logic        rst,
  (* keep=1 *) input  logic        en,
  (* keep=1 *) input  logic [15:0] d,
  (* keep=1 *) output logic [15:0] q
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement a 16-bit register using RTL
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // You _must_ use a single always_ff block for you RTL modeling. You
  // cannot use any explicit gate-level modeling.

  // remove these lines before starting your implementation
  `ECE2300_UNUSED( clk );
  `ECE2300_UNUSED( rst );
  `ECE2300_UNUSED( en );
  `ECE2300_UNUSED( d );
  `ECE2300_FLOATING( q );

endmodule

`endif /* REGISTER_16B_RTL_V */

