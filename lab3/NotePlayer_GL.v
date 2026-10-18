//========================================================================
// NotePlayer_GL
//========================================================================

`ifndef NOTE_PLAYER_GL_V
`define NOTE_PLAYER_GL_V

`include "ece2300/ece2300-misc.v"
`include "lab3/NotePlayerCtrl_GL.v"
`include "lab3/Counter_16b_GL.v"

module NotePlayer_GL
(
  (* keep=1 *) input  wire       clk,
  (* keep=1 *) input  wire       rst,
  (* keep=1 *) input  wire [7:0] period,
  (* keep=1 *) output wire [1:0] state,
  (* keep=1 *) output wire       note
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

`endif /* NOTE_PLAYER_GL_V */
