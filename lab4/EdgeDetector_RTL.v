//========================================================================
// EdgeDetector_RTL
//========================================================================

`ifndef EDGE_DETECTOR_RTL_V
`define EDGE_DETECTOR_RTL_V

`include "ece2300/ece2300-misc.v"
`include "lab3/DFF_RTL.v"

module EdgeDetector_RTL
(
  (* keep=1 *) input  logic clk,
  (* keep=1 *) input  logic d,
  (* keep=1 *) output logic pos_edge
);

  logic prev_value;

  DFF_RTL ff
  (
    .clk (clk),
    .d   (d),
    .q   (prev_value)
  );

  assign pos_edge = !prev_value && d;

endmodule

`endif  /* EDGE_DETECTOR_RTL_V */
