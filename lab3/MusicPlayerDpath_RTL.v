//========================================================================
// MusicPlayerDpath_RTL
//========================================================================

`ifndef MUSIC_PLAYER_DPATH_RTL_V
`define MUSIC_PLAYER_DPATH_RTL_V

`include "lab3/MultiNotePlayer_RTL.v"
`include "lab3/Register_16b_RTL.v"
`include "lab3/Counter_16b_struct_RTL.v"
`include "lab3/EqComparator_16b_RTL.v"

module MusicPlayerDpath_RTL
(
  // Clock and Reset

  (* keep=1 *) input logic clk,
  (* keep=1 *) input logic rst,

  // Note Playback Parameters

  (* keep=1 *) input logic [15:0] note_duration,

  (* keep=1 *) input logic [7:0] note1_period,
  (* keep=1 *) input logic [7:0] note2_period,
  (* keep=1 *) input logic [7:0] note3_period,
  (* keep=1 *) input logic [7:0] note4_period,
  (* keep=1 *) input logic [7:0] note5_period,
  (* keep=1 *) input logic [7:0] note6_period,
  (* keep=1 *) input logic [7:0] note7_period,

  // Play Song Interface

  (* keep=1 *) input logic [1:0] play_song_num,

  // Memory Interface

  (* keep=1 *) output logic [31:0] mem_addr,
  (* keep=1 *) input  logic [31:0] mem_rdata,

  // Note Interface

  (* keep=1 *) output logic [2:0] note_sel,
  (* keep=1 *) output logic       note,

  // Control Signals (ctrl -> dpath)

  (* keep=1 *) input logic addr_counter_en,
  (* keep=1 *) input logic addr_counter_load,
  (* keep=1 *) input logic note_num_reg_en,
  (* keep=1 *) input logic play_note_val,

  // Status Signals (dpath -> ctrl)

  (* keep=1 *) output logic play_note_rdy,
  (* keep=1 *) output logic end_song
);

  // intermediary wires

  wire [ 2:0] play_note_num;
  wire [15:0] addr_count;
  wire        unused_done;
  wire [12:0] unused_reg;
  wire [15:0] unused_mem_rdata;

  // multi note player block

  MultiNotePlayer_RTL player
  (
    .clk           (clk),
    .rst           (rst),
    .play_note_val (play_note_val),
    .play_note_num (play_note_num),
    .play_note_rdy (play_note_rdy),
    .play_note_dur (note_duration),
    .note1_period  (note1_period),
    .note2_period  (note2_period),
    .note3_period  (note3_period),
    .note4_period  (note4_period),
    .note5_period  (note5_period),
    .note6_period  (note6_period),
    .note7_period  (note7_period),
    .note_sel      (note_sel),
    .note          (note)
  );

  // the register

  Register_16b_RTL music_reg
  (
    .clk (clk),
    .rst (rst),
    .en  (note_num_reg_en),
    .d   (mem_rdata[15:0]),
    .q   ({unused_reg, play_note_num})
  );

  // counter to traverse rom

  Counter_16b_struct_RTL counter
  (
    .clk    (clk),
    .rst    (rst),
    .en     (addr_counter_en),
    .load   (addr_counter_load),
    .start  ({5'b0, play_song_num, 9'b0}),
    .incr   (16'd4),
    .finish (16'hFFFF),
    .count  (addr_count),
    .done   (unused_done)
  );

  // song ending equality comparator

  EqComparator_16b_RTL eq_comp
  (
    .in0 (mem_rdata[15:0]),
    .in1 (16'hFFFF),
    .eq  (end_song)
  );

  // final assignment statements for output

  assign mem_addr         = {16'b0, addr_count};
  assign unused_mem_rdata = mem_rdata[31:16];

endmodule

`endif  /* MUSIC_PLAYER_DPATH_RTL_V */
