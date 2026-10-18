//========================================================================
// MusicPlayer_RTL
//========================================================================

`ifndef MUSIC_PLAYER_RTL_V
`define MUSIC_PLAYER_RTL_V

`include "ece2300/ece2300-misc.v"
`include "lab3/MusicPlayerCtrl_RTL.v"
`include "lab3/MusicPlayerDpath_RTL.v"

module MusicPlayer_RTL
(
  // Clock/Reset

  (* keep=1 *) input  logic        clk,
  (* keep=1 *) input  logic        rst,

  // Note Parameters

  (* keep=1 *) input  logic [15:0] note_duration,
  (* keep=1 *) input  logic  [7:0] note1_period,
  (* keep=1 *) input  logic  [7:0] note2_period,
  (* keep=1 *) input  logic  [7:0] note3_period,
  (* keep=1 *) input  logic  [7:0] note4_period,
  (* keep=1 *) input  logic  [7:0] note5_period,
  (* keep=1 *) input  logic  [7:0] note6_period,
  (* keep=1 *) input  logic  [7:0] note7_period,

  // Play Song Interface

  (* keep=1 *) input  logic        play_song_val,
  (* keep=1 *) output logic        play_song_rdy,
  (* keep=1 *) input  logic  [1:0] play_song_num,

  // Memory Interface

  (* keep=1 *) output logic        mem_val,
  (* keep=1 *) output logic [31:0] mem_addr,
  (* keep=1 *) input  logic [31:0] mem_rdata,

  // Note Interface

  (* keep=1 *) output logic  [2:0] note_sel,
  (* keep=1 *) output logic        note,

  // Testing Interface

  (* keep=1 *) output logic  [1:0] state
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Instantiate the control unit and datapath as separate modules
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

  // remove these lines before starting your implementation
  `ECE2300_UNUSED( clk );
  `ECE2300_UNUSED( rst );
  `ECE2300_UNUSED( note_duration );
  `ECE2300_UNUSED( note1_period );
  `ECE2300_UNUSED( note2_period );
  `ECE2300_UNUSED( note3_period );
  `ECE2300_UNUSED( note4_period );
  `ECE2300_UNUSED( note5_period );
  `ECE2300_UNUSED( note6_period );
  `ECE2300_UNUSED( note7_period );
  `ECE2300_UNUSED( play_song_val );
  `ECE2300_FLOATING( play_song_rdy );
  `ECE2300_UNUSED( play_song_num );
  `ECE2300_FLOATING( mem_val );
  `ECE2300_FLOATING( mem_addr );
  `ECE2300_UNUSED( mem_rdata );
  `ECE2300_FLOATING( note_sel );
  `ECE2300_FLOATING( note );
  `ECE2300_FLOATING( state );

endmodule

`endif /* MUSIC_PLAYER_RTL_V */
