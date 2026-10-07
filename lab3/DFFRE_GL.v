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

  // enable logic (mux)
  wire mux_out;

  Mux2_1b_GL mux
  (
    .in0 (q),
    .in1 (d),
    .sel (en),
    .out (mux_out)
  );

  DFFR_GL ffr
  (
    .clk (clk),
    .rst (rst),
    .d   (mux_out),
    .q   (q)
  );

endmodule

// verilator lint_on UNOPTFLAT

`endif  /* DFFRE_GL_V */
