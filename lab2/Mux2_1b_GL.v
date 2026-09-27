//========================================================================
// Mux2_1b_GL
//========================================================================

`ifndef MUX2_1B_GL
`define MUX2_1B_GL

`include "ece2300/ece2300-misc.v"

module Mux2_1b_GL
(
  (* keep=1 *) input  wire in0,
  (* keep=1 *) input  wire in1,
  (* keep=1 *) input  wire sel,
  (* keep=1 *) output wire out
);

  wire tmp     [1:0];
  wire not_sel;

  not (not_sel, sel);

  and (tmp[0], sel, in1);
  and (tmp[1], not_sel, in0);

  or (out, tmp[0], tmp[1]);

endmodule

`endif  /* MUX2_1B_GL */

