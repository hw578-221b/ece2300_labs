//========================================================================
// Mux2_16b_GL
//========================================================================

`ifndef MUX2_16B_GL
`define MUX2_16B_GL

`include "ece2300/ece2300-misc.v"
`include "lab2/Mux2_8b_GL.v"

module Mux2_16b_GL
(
  (* keep=1 *) input  wire [15:0] in0,
  (* keep=1 *) input  wire [15:0] in1,
  (* keep=1 *) input  wire        sel,
  (* keep=1 *) output wire [15:0] out
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement the 16-bit 2-to-1 mux using two Mux2_8b_GL
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

  // remove these lines before starting your implementation
  `ECE2300_UNUSED( in0 );
  `ECE2300_UNUSED( in1 );
  `ECE2300_UNUSED( sel );
  `ECE2300_FLOATING( out );

endmodule

`endif /* MUX2_16B_GL */

