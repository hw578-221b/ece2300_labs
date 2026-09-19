//========================================================================
// Calculator_GL
//========================================================================

`ifndef CALCULATOR_GL
`define CALCULATOR_GL

`include "ece2300/ece2300-misc.v"

//''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''''
// Include any GL modules you need to implement your multiplier
//''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

module Calculator_GL
(
  (* keep=1 *) input  wire [15:0] in0,
  (* keep=1 *) input  wire [15:0] in1,
  (* keep=1 *) input  wire        op,
  (* keep=1 *) output wire [15:0] result
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement the calculator
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

  // remove these lines before starting your implementation
  `ECE2300_UNUSED( in0 );
  `ECE2300_UNUSED( in1 );
  `ECE2300_UNUSED( op );
  `ECE2300_FLOATING( result );

endmodule

`endif /* CALCULATOR_GL */

