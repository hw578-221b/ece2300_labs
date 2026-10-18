//========================================================================
// MusicPlayerDpath_RTL
//========================================================================

`ifndef MUSIC_PLAYER_DPATH_RTL_V
`define MUSIC_PLAYER_DPATH_RTL_V

//''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''''
// Include any RTL modules you need to implement your counter
//''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

module MusicPlayerDpath_RTL
(
  // Clock and Reset

  (* keep=1 *) input  logic        clk,
  (* keep=1 *) input  logic        rst,

  // Note Playback Parameters

  (* keep=1 *) input  logic [15:0] note_duration,

  (* keep=1 *) input  logic  [7:0] note1_period,
  (* keep=1 *) input  logic  [7:0] note2_period,
  (* keep=1 *) input  logic  [7:0] note3_period,
  (* keep=1 *) input  logic  [7:0] note4_period,
  (* keep=1 *) input  logic  [7:0] note5_period,
  (* keep=1 *) input  logic  [7:0] note6_period,
  (* keep=1 *) input  logic  [7:0] note7_period,

  // Play Song Interface

  (* keep=1 *) input  logic  [1:0] play_song_num,

  // Memory Interface

  (* keep=1 *) output logic [31:0] mem_addr,
  (* keep=1 *) input  logic [31:0] mem_rdata,

  // Note Interface

  (* keep=1 *) output logic  [2:0] note_sel,
  (* keep=1 *) output logic        note,

  // Control Signals (ctrl -> dpath)

  (* keep=1 *) input  logic        addr_counter_en,
  (* keep=1 *) input  logic        addr_counter_load,
  (* keep=1 *) input  logic        note_num_reg_en,
  (* keep=1 *) input  logic        play_note_val,

  // Status Signals (dpath -> ctrl)

  (* keep=1 *) output logic        play_note_rdy,
  (* keep=1 *) output logic        end_song
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement the datapath for the MusicPlayer
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

endmodule

`endif /* MUSIC_PLAYER_DPATH_RTL_V */
