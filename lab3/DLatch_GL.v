//========================================================================
// DLatch_GL
//========================================================================

`ifndef DLATCH_GL_V
`define DLATCH_GL_V

`include "ece2300/ece2300-misc.v"

// verilator lint_off UNOPTFLAT

module DLatch_GL
(
  (* keep=1 *) input  wire clk,
  (* keep=1 *) input  wire d,
  (* keep=1 *) output wire q
);

  wire not_d, s, r, w;

  not (not_d, d);

  and (s, d, clk);
  and (r, not_d, clk);

  nor (w, q, s);
  nor (q, w, r);

endmodule

// verilator lint_on UNOPTFLAT

`endif  /* DLATCH_GL_V */
