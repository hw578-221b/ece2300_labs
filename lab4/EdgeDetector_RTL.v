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

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement an positive edge detector using DFF_RTL and Boolean logic
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

  // remove these lines before starting your implementation
  `ECE2300_UNUSED( clk );
  `ECE2300_UNUSED( d );
  `ECE2300_FLOATING( pos_edge );

endmodule

`endif /* EDGE_DETECTOR_RTL_V */
