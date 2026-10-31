//========================================================================
// ShiftRegister_48b_RTL
//========================================================================

`ifndef SHIFT_REGISTER_48B_RTL_V
`define SHIFT_REGISTER_48B_RTL_V

`include "ece2300/ece2300-misc.v"
`include "lab4/ShiftRegister_8b_RTL.v"

module ShiftRegister_48b_RTL
(
  (* keep=1 *) input  logic        clk,
  (* keep=1 *) input  logic        rst,
  (* keep=1 *) input  logic        en,
  (* keep=1 *) input  logic        sin,
  (* keep=1 *) output logic [47:0] pout
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement a 48-bit shift register using six 8-bit shift registers
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

  // remove these lines before starting your implementation
  `ECE2300_UNUSED( clk );
  `ECE2300_UNUSED( rst );
  `ECE2300_UNUSED( en );
  `ECE2300_UNUSED( sin );
  `ECE2300_FLOATING( pout );

endmodule

`endif /* SHIFT_REGISTER_48B_RTL_V */

