//========================================================================
// AdderCarrySelect_16b_GL
//========================================================================

`ifndef ADDER_CARRY_SELECT_16B_GL
`define ADDER_CARRY_SELECT_16B_GL

`include "ece2300/ece2300-misc.v"

//''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''''
// Include any GL modules you need to implement your adder
//''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

module AdderCarrySelect_16b_GL
(
  (* keep=1 *) input  wire [15:0] in0,
  (* keep=1 *) input  wire [15:0] in1,
  (* keep=1 *) input  wire        cin,
  (* keep=1 *) output wire        cout,
  (* keep=1 *) output wire [15:0] sum
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement 16-bit carry-select adder by instantiating other modules
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

  // remove these lines before starting your implementation
  `ECE2300_UNUSED( in0 );
  `ECE2300_UNUSED( in1 );
  `ECE2300_UNUSED( cin );
  `ECE2300_FLOATING( cout );
  `ECE2300_FLOATING( sum );

endmodule

`endif /* ADDER_CARRY_SELECT_16B_GL */

