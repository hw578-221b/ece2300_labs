//========================================================================
// note-player-sim +switches=0000_0000
//========================================================================
// Author : Christopher Batten (Cornell)
// Date   : September 7, 2024
//
// Switches set the period of the note.
//
// To be more specific, there are four additional cycles due to the note
// player FSM. So if the switches are set to the value p, then actual
// note period is p+4.
//
// We are using a 50MHz clock (20ns clock period) divided by 2^10 which
// means the effective clock period is 20ns * 2^10 = 20480ns. So for
// example, if the switches are set to 0000_0110 (6) then the actual note
// period would be 6+4 = 10 cycles * 20480ns/cycle = 204800ns or
// 204.8us which is 1/0.0002048 = 4.8KHz which is a very high frequency
// tone.
//
// Here is the mapping from switch inputs to notes:
//
//                    period period    freq
// switches  hex  dec (cycs)   (ms)    (Hz) note
// 1111_0110 0xf6 246    250   5.12  195.31 G3
// 1101_1010 0xda 218    222   4.55  219.95 A3
// 1100_0010 0xc2 194    198   4.06  246.61 B3
// 1011_0110 0xb6 182    186   3.81  262.52 C4
// 1010_0010 0xa2 162    166   3.40  294.15 D4
// 1001_0000 0x90 144    148   3.03  329.92 E4
// 1000_1000 0x88 136    140   2.87  348.77 F4
//

// We use a timescale of 10s so that means the cycle time in Verilog
// timeunit is 20480/10 = 2048

`timescale 10ns/1ns
`define CYCLE_TIME 2048

`include "lab3/NotePlayer_RTL.v"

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

  // verilator lint_off UNUSED
  logic [7:0] player_period;
  logic [1:0] player_state;
  logic       note;
  // verilator lint_on UNUSED

  NotePlayer_RTL player
  (
    .clk    (clk),
    .rst    (rst),
    .period (player_period),
    .state  (player_state),
    .note   (note)
  );

  //----------------------------------------------------------------------
  // Perform the simulation
  //----------------------------------------------------------------------

  initial begin

    $dumpfile("note-player-sim.vcd");
    $dumpvars();

    // Process command line arguments

    if ( $test$plusargs( "help" ) ) begin
      $display("");
      $display(" note-player-sim +switches=0000_0000");
      $display("");
      $finish;
    end

    if ( !$value$plusargs( "switches=%b", player_period ) )
      player_period = 0;

    #1;

    // Reset sequence

    rst = 1;
    #(3*`CYCLE_TIME);
    rst = 0;
    #`CYCLE_TIME;

    // Simulate 1000 cycles

    #(`CYCLE_TIME*1000)

    // Finish

    $display( "" );
    $display( "Open note-player-sim.vcd to see note waveform!" );
    $display( "" );
    $finish;

  end

endmodule

