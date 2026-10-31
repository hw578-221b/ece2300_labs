//========================================================================
// SPI_RTL
//========================================================================

`ifndef SPI_RTL_V
`define SPI_RTL_V

`include "ece2300/ece2300-misc.v"
`include "lab4/EdgeDetector_RTL.v"
`include "lab4/Synchronizer_RTL.v"
`include "lab4/ShiftRegister_48b_RTL.v"

module SPI_RTL
(
  (* keep=1 *) input  logic        clk,
  (* keep=1 *) input  logic        rst,

  // Serial Peripheral Interface

  (* keep=1 *) input  logic        cs,
  (* keep=1 *) input  logic        sclk,
  (* keep=1 *) input  logic        mosi,
  (* keep=1 *) output logic        miso,

  // On-chip Interface

  (* keep=1 *) output logic        out_val,
  (* keep=1 *) output logic [47:0] out_msg
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement the SPI using synchronizers, edge detectors, shift regs
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // Do not use any always blocks. You should only instantiate modules
  // and use assign statements for wiring if needed.

  // remove these lines before starting your implementation
  `ECE2300_UNUSED(clk);
  `ECE2300_UNUSED(rst);

  `ECE2300_UNUSED(cs);
  `ECE2300_UNUSED(sclk);
  `ECE2300_UNUSED(mosi);
  `ECE2300_FLOATING(miso);

  `ECE2300_FLOATING(out_val);
  `ECE2300_FLOATING(out_msg);

endmodule

`endif /* SPI_RTL_V */
