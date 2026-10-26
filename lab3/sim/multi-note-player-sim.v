//========================================================================
// multi-note-player-sim +switches=000
//========================================================================
// Author : Christopher Batten (Cornell)
// Date   : September 7, 2024
//
// Here is the mapping from switch inputs to notes:
//
//              period period    freq
// sw  hex  dec (cycs)   (ms)    (Hz) note
// 000                                rest
// 001 0xf6 246    250   5.12  195.31 G3
// 010 0xda 218    222   4.55  219.95 A3
// 011 0xc2 194    198   4.06  246.61 B3
// 100 0xb6 182    186   3.81  262.52 C4
// 101 0xa2 162    166   3.40  294.15 D4
// 110 0x90 144    148   3.03  329.92 E4
// 111 0x88 136    140   2.87  348.77 F4
//
// On the FPGA, we use a 50MHz clock (i.e., 20ns clock period). We use a
// clock divider to slow down the clock by a factor of 1024 resulting in
// an effective clock frequency of 48.848kHz (i.e., 20,480ns = 20.480us =
// 0.02048ms clock period).
//
// We need our interactive simulator to have the same clock period, so we
// use a time scale of 10ns (i.e., #1 delay is 10ns). So we need the
// clock period to be #2048 = 2048 * 10ns = 20480ns.

`timescale 10ns/1ns
`define CYCLE_TIME 2048

`include "ece2300/ece2300-misc.v"
`include "ece2300/SevenSegFL.v"
`include "lab1/DisplayOpt_GL.v"
`include "lab3/MultiNotePlayer_RTL.v"

module Top();

  //----------------------------------------------------------------------
  // Clock/Reset
  //----------------------------------------------------------------------

  // verilator lint_off BLKSEQ
  logic clk;
  initial clk = 1'b1;
  always #(`CYCLE_TIME/2) clk = ~clk;
  // verilator lint_on BLKSEQ

  logic rst;

  //----------------------------------------------------------------------
  // Instantiate modules
  //----------------------------------------------------------------------

  logic       play_note_val;
  logic       play_note_rdy;
  logic [2:0] play_note_num;
  logic [2:0] note_sel;
  logic       note;

  MultiNotePlayer_RTL player
  (
    .clk           (clk),
    .rst           (rst),

    .note1_period  (8'd246),
    .note2_period  (8'd218),
    .note3_period  (8'd194),
    .note4_period  (8'd182),
    .note5_period  (8'd162),
    .note6_period  (8'd144),
    .note7_period  (8'd136),

    .play_note_val (play_note_val),
    .play_note_rdy (play_note_rdy),
    .play_note_num (play_note_num),
    .play_note_dur (16'd1000),

    .note_sel      (note_sel),
    .note          (note)
  );

  `ECE2300_UNUSED( play_note_rdy );
  `ECE2300_UNUSED( note );

  // Play Note Display

  logic [6:0] play_note_seg_tens;
  logic [6:0] play_note_seg_ones;

  DisplayOpt_GL play_note_display
  (
    .in       ({2'b0,play_note_num}),
    .seg_tens (play_note_seg_tens),
    .seg_ones (play_note_seg_ones)
  );

  // Note Sel Display

  logic [6:0] note_sel_seg_tens;
  logic [6:0] note_sel_seg_ones;

  DisplayOpt_GL note_sel_display
  (
    .in       ({2'b0,note_sel}),
    .seg_tens (note_sel_seg_tens),
    .seg_ones (note_sel_seg_ones)
  );

  //----------------------------------------------------------------------
  // Instantiate seven-segment display FL models
  //----------------------------------------------------------------------

  SevenSegFL play_note_seg_tens_fl
  (
    .in (play_note_seg_tens)
  );

  SevenSegFL play_note_seg_ones_fl
  (
    .in (play_note_seg_ones)
  );

  SevenSegFL note_sel_seg_tens_fl
  (
    .in (note_sel_seg_tens)
  );

  SevenSegFL note_sel_seg_ones_fl
  (
    .in (note_sel_seg_ones)
  );

  //----------------------------------------------------------------------
  // Perform the simulation
  //----------------------------------------------------------------------

  initial begin

    $dumpfile("multi-note-player-sim.vcd");
    $dumpvars();

    // Process command line arguments

    if ( $test$plusargs( "help" ) ) begin
      $display("");
      $display(" multi-note-player-sim +switches=000");
      $display("");
      $finish;
    end

    if ( !$value$plusargs( "switches=%b", play_note_num ) )
      play_note_num = 0;

    #100;

    // Make sure valid signal is not X

    play_note_val = 0;

    // Reset sequence

    rst = 1;
    #(3*`CYCLE_TIME);
    rst = 0;
    #`CYCLE_TIME;

    // Load note

    play_note_val = 1;
    #`CYCLE_TIME;
    play_note_val = 0;

    // Display selected note

    $write( "\n" );
    for ( int i = 0; i < 7; i++ ) begin

      $write( "    " );
      play_note_seg_tens_fl.write_row( i );
      $write( "  " );
      play_note_seg_ones_fl.write_row( i );

      $write( "    " );
      note_sel_seg_tens_fl.write_row( i );
      $write( "  " );
      note_sel_seg_ones_fl.write_row( i );

      $write( "\n" );
    end
    $write( "\n" );

    // Simulate 1000 cycles

    #(`CYCLE_TIME*1000)

    // Finish

    $display( "" );
    $display( "Open multi-note-player-sim.vcd to see note waveform!" );
    $display( "" );
    $finish;

  end

endmodule

