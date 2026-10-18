//========================================================================
// MultiNotePlayer_RTL
//========================================================================

`ifndef MULTI_NOTE_PLAYER_RTL_V
`define MULTI_NOTE_PLAYER_RTL_V

`include "ece2300/ece2300-misc.v"

//''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''''
// Include any RTL modules you need to implement your counter
//''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

module MultiNotePlayer_RTL
(
  // Clock/Reset

  (* keep=1 *) input  logic        clk,
  (* keep=1 *) input  logic        rst,

  // Note Parameters

  (* keep=1 *) input  logic  [7:0] note1_period,
  (* keep=1 *) input  logic  [7:0] note2_period,
  (* keep=1 *) input  logic  [7:0] note3_period,
  (* keep=1 *) input  logic  [7:0] note4_period,
  (* keep=1 *) input  logic  [7:0] note5_period,
  (* keep=1 *) input  logic  [7:0] note6_period,
  (* keep=1 *) input  logic  [7:0] note7_period,

  // Play Note Interface

  (* keep=1 *) input  logic        play_note_val,
  (* keep=1 *) output logic        play_note_rdy,
  (* keep=1 *) input  logic  [2:0] play_note_num,
  (* keep=1 *) input  logic [15:0] play_note_dur,

  // Note Interface

  (* keep=1 *) output logic  [2:0] note_sel,
  (* keep=1 *) output logic        note
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement a MultiNotePlayer
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // You will need to instantiate a counter to keep track of the
  // duration, a mux and register to keep track of the current note
  // selection, seven note players, and a multiplexor to select which
  // note player is used to for the note output signal.
  //'''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

  // remove these lines before starting your implementation
  `ECE2300_UNUSED( clk );
  `ECE2300_UNUSED( rst );
  `ECE2300_UNUSED( note1_period );
  `ECE2300_UNUSED( note2_period );
  `ECE2300_UNUSED( note3_period );
  `ECE2300_UNUSED( note4_period );
  `ECE2300_UNUSED( note5_period );
  `ECE2300_UNUSED( note6_period );
  `ECE2300_UNUSED( note7_period );
  `ECE2300_UNUSED( play_note_val );
  `ECE2300_FLOATING( play_note_rdy );
  `ECE2300_UNUSED( play_note_num );
  `ECE2300_UNUSED( play_note_dur );
  `ECE2300_FLOATING( note_sel );
  `ECE2300_FLOATING( note );

endmodule

`endif /* MULTI_NOTE_PLAYER_RTL_V */
