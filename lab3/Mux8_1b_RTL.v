//========================================================================
// Mux8_1b_RTL
//========================================================================

`ifndef MUX8_1B_RTL_V
`define MUX8_1B_RTL_V

`include "ece2300/ece2300-misc.v"

module Mux8_1b_RTL
(
  (* keep=1 *) input  logic       in0,
  (* keep=1 *) input  logic       in1,
  (* keep=1 *) input  logic       in2,
  (* keep=1 *) input  logic       in3,
  (* keep=1 *) input  logic       in4,
  (* keep=1 *) input  logic       in5,
  (* keep=1 *) input  logic       in6,
  (* keep=1 *) input  logic       in7,
  (* keep=1 *) input  logic [2:0] sel,
  (* keep=1 *) output logic       out
);

  always_comb begin
    case (sel)
      3'd0: out = in0;
      3'd1: out = in1;
      3'd2: out = in2;
      3'd3: out = in3;
      3'd4: out = in4;
      3'd5: out = in5;
      3'd6: out = in6;
      3'd7: out = in7;
      default: out = 1'bx;
    endcase
  end

endmodule

`endif  /* MUX8_1B_RTL */

