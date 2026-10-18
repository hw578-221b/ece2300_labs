//========================================================================
// NotePlayer_RTL
//========================================================================

`ifndef NOTE_PLAYER_RTL_V
`define NOTE_PLAYER_RTL_V

`include "ece2300/ece2300-misc.v"
`include "lab3/NotePlayerCtrl_RTL.v"
`include "lab3/Counter_16b_flat_RTL.v"

module NotePlayer_RTL
(
  (* keep=1 *) input  logic       clk,
  (* keep=1 *) input  logic       rst,
  (* keep=1 *) input  logic [7:0] period,
  (* keep=1 *) output logic [1:0] state,
  (* keep=1 *) output logic       note
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement NotePlayer by instantating the counter and control unit
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

  // remove these lines before starting your implementation
  `ECE2300_UNUSED( clk );
  `ECE2300_UNUSED( rst );
  `ECE2300_UNUSED( period );
  `ECE2300_FLOATING( state );
  `ECE2300_FLOATING( note );

endmodule

`endif /* NOTE_PLAYER_RTL_V */

