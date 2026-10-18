//========================================================================
// NotePlayer_RTL-test
//========================================================================

`include "ece2300/ece2300-test.v"
`include "lab3/NotePlayer_RTL.v"

module Top();

  //----------------------------------------------------------------------
  // Setup
  //----------------------------------------------------------------------

  logic clk;
  logic rst;

  TestUtilsClkRst t
  (
    .clk (clk),
    .rst (rst)
  );

  //----------------------------------------------------------------------
  // Instantiate design under test
  //----------------------------------------------------------------------

  logic [7:0] period;
  logic [1:0] state;
  logic       note;

  NotePlayer_RTL note_player
  (
    .clk    (clk),
    .rst    (rst),
    .period (period),
    .state  (state),
    .note   (note)
  );

  //----------------------------------------------------------------------
  // Include test cases
  //----------------------------------------------------------------------

  `include "lab3/test/NotePlayer-test-cases.v"

endmodule

