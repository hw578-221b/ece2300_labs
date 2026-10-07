//========================================================================
// DFFR_GL
//========================================================================

`ifndef DFFR_GL_V
`define DFFR_GL_V

`include "ece2300/ece2300-misc.v"
`include "lab3/DFF_GL.v"

module DFFR_GL
(
  (* keep=1 *) input  wire clk,
  (* keep=1 *) input  wire rst,
  (* keep=1 *) input  wire d,
  (* keep=1 *) output wire q
);

  wire in;

  wire not_rst;

  not (not_rst, rst);

  and (in, not_rst, d);

  DFF_GL ff0
  (
    .clk (clk),
    .d   (in),
    .q   (q)
  );

endmodule

`endif  /* DFFR_GL_V */
