//========================================================================
// Mux2_32b_RTL
//========================================================================

`ifndef MUX2_32B_RTL_V
`define MUX2_32B_RTL_V

`include "ece2300/ece2300-misc.v"

module Mux2_32b_RTL
(
  (* keep=1 *) input  logic [31:0] in0,
  (* keep=1 *) input  logic [31:0] in1,
  (* keep=1 *) input  logic        sel,
  (* keep=1 *) output logic [31:0] out
);

  assign out = sel ? in1 : in0;

endmodule

`endif  /* MUX2_32B_RTL_V */

