//========================================================================
// Register_16b_GL
//========================================================================

`ifndef REGISTER_16B_GL_V
`define REGISTER_16B_GL_V

`include "ece2300/ece2300-misc.v"
`include "lab3/DFFRE_GL.v"

module Register_16b_GL
(
  (* keep=1 *) input  wire        clk,
  (* keep=1 *) input  wire        rst,
  (* keep=1 *) input  wire        en,
  (* keep=1 *) input  wire [15:0] d,
  (* keep=1 *) output wire [15:0] q
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement a 16-bit register using 16 DFFREs
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

  // remove these lines before starting your implementation
  `ECE2300_UNUSED( clk );
  `ECE2300_UNUSED( rst );
  `ECE2300_UNUSED( en );
  `ECE2300_UNUSED( d );
  `ECE2300_FLOATING( q );

endmodule

`endif /* REGISTER_16B_GL_V */

