//========================================================================
// Synchronizer_RTL
//========================================================================

`ifndef SYNCHRONIZER_RTL_V
`define SYNCHRONIZER_RTL_V

`include "ece2300/ece2300-misc.v"
`include "lab3/DFF_RTL.v"

module Synchronizer_RTL
(
  (* keep=1 *) input  logic clk,
  (* keep=1 *) input  logic d,
  (* keep=1 *) output logic q
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement a synchronizer using two DFF_RTLs
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

  // remove these lines before starting your implementation
  `ECE2300_UNUSED( clk );
  `ECE2300_UNUSED( d );
  `ECE2300_FLOATING( q );

endmodule

`endif /* SYNCHRONIZER_RTL_V */
