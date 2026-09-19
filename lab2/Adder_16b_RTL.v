//========================================================================
// Adder_16b_RTL
//========================================================================

`ifndef ADDER_16B_RTL
`define ADDER_16B_RTL

`include "ece2300/ece2300-misc.v"

module Adder_16b_RTL
(
  (* keep=1 *) input  logic [15:0] in0,
  (* keep=1 *) input  logic [15:0] in1,
  (* keep=1 *) input  logic        cin,
  (* keep=1 *) output logic        cout,
  (* keep=1 *) output logic [15:0] sum
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement 16-bit adder using register-transfer-level modeling
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

  // remove these lines before starting your implementation
  `ECE2300_UNUSED( in0 );
  `ECE2300_UNUSED( in1 );
  `ECE2300_UNUSED( cin );
  `ECE2300_FLOATING( cout );
  `ECE2300_FLOATING( sum );

endmodule

`endif /* ADDER_16B_RTL */

