//========================================================================
// AdderRippleCarry_16b_GL
//========================================================================

`ifndef ADDER_RIPPLE_CARRY_16B_GL
`define ADDER_RIPPLE_CARRY_16B_GL

`include "ece2300/ece2300-misc.v"
`include "lab2/AdderRippleCarry_8b_GL.v"

module AdderRippleCarry_16b_GL
(
  (* keep=1 *) input  wire [15:0] in0,
  (* keep=1 *) input  wire [15:0] in1,
  (* keep=1 *) input  wire        cin,
  (* keep=1 *) output wire        cout,
  (* keep=1 *) output wire [15:0] sum
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement 16-bit ripple-carry adder using two AdderRippleCarry_8b_GL
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

  // remove these lines before starting your implementation
  `ECE2300_UNUSED( in0 );
  `ECE2300_UNUSED( in1 );
  `ECE2300_UNUSED( cin );
  `ECE2300_FLOATING( cout );
  `ECE2300_FLOATING( sum );

endmodule

`endif /* ADDER_RIPPLE_CARRY_16B_GL */

