//========================================================================
// MultiNotePlayer_RTL
//========================================================================

`ifndef MULTI_NOTE_PLAYER_RTL_V
`define MULTI_NOTE_PLAYER_RTL_V

`include "ece2300/ece2300-misc.v"
`include "lab3/Counter_16b_struct_RTL.v"
`include "lab3/Mux2_16b_RTL.v"
`include "lab3/Mux8_1b_RTL.v"
`include "lab3/Register_16b_RTL.v"
`include "lab3/NotePlayer_RTL.v"

module MultiNotePlayer_RTL
(
  // Clock/Reset

  (* keep=1 *) input logic clk,
  (* keep=1 *) input logic rst,

  // Note Parameters

  (* keep=1 *) input logic [7:0] note1_period,
  (* keep=1 *) input logic [7:0] note2_period,
  (* keep=1 *) input logic [7:0] note3_period,
  (* keep=1 *) input logic [7:0] note4_period,
  (* keep=1 *) input logic [7:0] note5_period,
  (* keep=1 *) input logic [7:0] note6_period,
  (* keep=1 *) input logic [7:0] note7_period,

  // Play Note Interface

  (* keep=1 *) input  logic        play_note_val,
  (* keep=1 *) output logic        play_note_rdy,
  (* keep=1 *) input  logic [ 2:0] play_note_num,
  (* keep=1 *) input  logic [15:0] play_note_dur,

  // Note Interface

  (* keep=1 *) output logic [2:0] note_sel,
  (* keep=1 *) output logic       note
);

  // wire declarations

  wire cnt_ld, cnt_done;  // counter wires
  wire np1, np2, np3, np4, np5, np6, np7;  // note player wires
  wire [15:0] note_d, note_q;  // register wires
  wire [42:0] unused;  // note player state output

  and (cnt_ld, play_note_val, cnt_done);

  // structural modules

  // counter that decides how long a note should be played

  Counter_16b_struct_RTL counter
  (
    .clk    (clk),
    .rst    (rst),
    .en     (1'b1),
    .load   (cnt_ld),
    .start  (16'b0),
    .incr   (16'b1),
    .count  (unused[15:0]),
    .finish (play_note_dur),
    .done   (cnt_done)
  );

  // mux to decide to play note or not

  Mux2_16b_RTL play_mux
  (
    .in0 (16'b0),
    .in1 ({13'b0, play_note_num}),
    .out (note_d),
    .sel (play_note_val)
  );

  // register to store which note to play on the next cycle

  Register_16b_RTL note_reg
  (
    .clk (clk),
    .rst (rst),
    .en  (cnt_done),
    .d   (note_d),
    .q   (note_q)
  );

  // the seven note players

  NotePlayer_RTL player1
  (
    .clk    (clk),
    .rst    (rst),
    .period (note1_period),
    .state  (unused[17:16]),
    .note   (np1)
  );

  NotePlayer_RTL player2
  (
    .clk    (clk),
    .rst    (rst),
    .period (note2_period),
    .state  (unused[19:18]),
    .note   (np2)
  );

  NotePlayer_RTL player3
  (
    .clk    (clk),
    .rst    (rst),
    .period (note3_period),
    .state  (unused[21:20]),
    .note   (np3)
  );

  NotePlayer_RTL player4
  (
    .clk    (clk),
    .rst    (rst),
    .period (note4_period),
    .state  (unused[23:22]),
    .note   (np4)
  );

  NotePlayer_RTL player5
  (
    .clk    (clk),
    .rst    (rst),
    .period (note5_period),
    .state  (unused[25:24]),
    .note   (np5)
  );

  NotePlayer_RTL player6
  (
    .clk    (clk),
    .rst    (rst),
    .period (note6_period),
    .state  (unused[27:26]),
    .note   (np6)
  );

  NotePlayer_RTL player7
  (
    .clk    (clk),
    .rst    (rst),
    .period (note7_period),
    .state  (unused[29:28]),
    .note   (np7)
  );

  // mux to select which note to play

  Mux8_1b_RTL note_mux
  (
    .sel (note_q[2:0]),
    .in0 (1'b0),
    .in1 (np1),
    .in2 (np2),
    .in3 (np3),
    .in4 (np4),
    .in5 (np5),
    .in6 (np6),
    .in7 (np7),
    .out (note)
  );

  // assign statements to connect wires to outputs

  assign note_sel      = note_q[2:0];
  assign unused[42:30] = note_q[15:3];
  assign play_note_rdy = cnt_done;

endmodule

`endif  /* MULTI_NOTE_PLAYER_RTL_V */
