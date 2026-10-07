//========================================================================
// DFF_GL
//========================================================================

`ifndef DFF_GL_V
`define DFF_GL_V

`include "ece2300/ece2300-misc.v"
`include "lab3/DLatch_GL.v"

module DFF_GL
(
  (* keep=1 *) input  wire clk,
  (* keep=1 *) input  wire d,
  (* keep=1 *) output wire q
);

  wire interm;

  wire not_clk;

  not (not_clk, clk);

  DLatch_GL latch0
  (
    .clk (not_clk),
    .d   (d),
    .q   (interm)
  );

  DLatch_GL latch1
  (
    .clk (clk),
    .d   (interm),
    .q   (q)
  );

endmodule

`endif  /* DFF_GL_V */
