//========================================================================
// DFFRE_GL
//========================================================================

`ifndef DFFRE_GL_V
`define DFFRE_GL_V

`include "ece2300/ece2300-misc.v"
`include "lab2/Mux2_1b_GL.v"
`include "lab3/DFFR_GL.v"

// verilator lint_off UNOPTFLAT

module DFFRE_GL
(
  (* keep=1 *) input  wire clk,
  (* keep=1 *) input  wire rst,
  (* keep=1 *) input  wire en,
  (* keep=1 *) input  wire d,
  (* keep=1 *) output wire q
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement D flip-flop w/ reset and enable using DFFR_GL + Mux2_1b_GL
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

  // remove these lines before starting your implementation
  `ECE2300_UNUSED( clk );
  `ECE2300_UNUSED( rst );
  `ECE2300_UNUSED( en );
  `ECE2300_UNUSED( d );
  `ECE2300_FLOATING( q );

endmodule

// verilator lint_on UNOPTFLAT

`endif /* DFFRE_GL_V */
