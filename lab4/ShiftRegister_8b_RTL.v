//========================================================================
// ShiftRegister_8b_RTL
//========================================================================

`ifndef SHIFT_REGISTER_8B_RTL_V
`define SHIFT_REGISTER_8B_RTL_V

`include "lab3/DFFRE_RTL.v"

module ShiftRegister_8b_RTL
(
  (* keep=1 *) input  logic       clk,
  (* keep=1 *) input  logic       rst,
  (* keep=1 *) input  logic       en,
  (* keep=1 *) input  logic       sin,
  (* keep=1 *) output logic       sout,
  (* keep=1 *) output logic [7:0] pout
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement an 8-bit shift register using 8 DFFREs
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

  // remove these lines before starting your implementation
  `ECE2300_UNUSED( clk );
  `ECE2300_UNUSED( rst );
  `ECE2300_UNUSED( en );
  `ECE2300_UNUSED( sin );
  `ECE2300_FLOATING( sout );
  `ECE2300_FLOATING( pout );

endmodule

`endif /* SHIFT_REGISTER_8B_RTL_V */

