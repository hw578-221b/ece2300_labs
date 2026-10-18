//========================================================================
// MultiNotePlayer_RTL-test
//========================================================================

`include "ece2300/ece2300-test.v"
`include "lab3/MultiNotePlayer_RTL.v"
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

  logic [15:0] play_note_dur;
  logic        play_note_val;
  logic        play_note_rdy;
  logic [2:0]  play_note_num;
  logic [2:0]  note_sel;
  logic        note;

  MultiNotePlayer_RTL dut
  (
    .clk           (clk),
    .rst           (rst),

    .note1_period  (8'd2),
    .note2_period  (8'd4),
    .note3_period  (8'd6),
    .note4_period  (8'd8),
    .note5_period  (8'd10),
    .note6_period  (8'd12),
    .note7_period  (8'd14),

    .play_note_val (play_note_val),
    .play_note_rdy (play_note_rdy),
    .play_note_num (play_note_num),
    .play_note_dur (play_note_dur),

    .note_sel      (note_sel),
    .note          (note)
  );

  //----------------------------------------------------------------------
  // Instantiate already tested NotePlayers for reference
  //----------------------------------------------------------------------

  // Note Player 1

  logic [1:0] ref_note1_state;
  logic       ref_note1;

  NotePlayer_RTL ref_note1_player
  (
    .clk    (clk),
    .rst    (rst),
    .period (8'd2),
    .state  (ref_note1_state),
    .note   (ref_note1)
  );

  `ECE2300_UNUSED( ref_note1_state );

  // Note Player 2

  logic [1:0] ref_note2_state;
  logic       ref_note2;

  NotePlayer_RTL ref_note2_player
  (
    .clk    (clk),
    .rst    (rst),
    .period (8'd4),
    .state  (ref_note2_state),
    .note   (ref_note2)
  );

  `ECE2300_UNUSED( ref_note2_state );

  // Note Player 3

  logic [1:0] ref_note3_state;
  logic       ref_note3;

  NotePlayer_RTL ref_note3_player
  (
    .clk    (clk),
    .rst    (rst),
    .period (8'd6),
    .state  (ref_note3_state),
    .note   (ref_note3)
  );

  `ECE2300_UNUSED( ref_note3_state );

  // Note Player 4

  logic [1:0] ref_note4_state;
  logic       ref_note4;

  NotePlayer_RTL ref_note4_player
  (
    .clk    (clk),
    .rst    (rst),
    .period (8'd8),
    .state  (ref_note4_state),
    .note   (ref_note4)
  );

  `ECE2300_UNUSED( ref_note4_state );

  // Note Player 5

  logic [1:0] ref_note5_state;
  logic       ref_note5;

  NotePlayer_RTL ref_note5_player
  (
    .clk    (clk),
    .rst    (rst),
    .period (8'd10),
    .state  (ref_note5_state),
    .note   (ref_note5)
  );

  `ECE2300_UNUSED( ref_note5_state );

  // Note Player 6

  logic [1:0] ref_note6_state;
  logic       ref_note6;

  NotePlayer_RTL ref_note6_player
  (
    .clk    (clk),
    .rst    (rst),
    .period (8'd12),
    .state  (ref_note6_state),
    .note   (ref_note6)
  );

  `ECE2300_UNUSED( ref_note6_state );

  // Note Player 7

  logic [1:0] ref_note7_state;
  logic       ref_note7;

  NotePlayer_RTL ref_note7_player
  (
    .clk    (clk),
    .rst    (rst),
    .period (8'd14),
    .state  (ref_note7_state),
    .note   (ref_note7)
  );

  `ECE2300_UNUSED( ref_note7_state );

  //----------------------------------------------------------------------
  // check
  //----------------------------------------------------------------------
  // The ECE 2300 test framework adds a 1 tau delay with respect to the
  // rising clock edge at the very beginning of the test bench. So if we
  // immediately set the inputs this will take effect 1 tau after the
  // clock edge. Then we wait 8 tau, check the outputs, and wait 2 tau
  // which means the next check will again start 1 tau after the rising
  // clock edge.

  logic ref_note;

  task check
  (
    input logic        play_note_val_,
    input logic        play_note_rdy_,
    input logic  [2:0] play_note_num_,
    input logic [15:0] play_note_dur_,
    input logic  [2:0] note_sel_
  );
    if ( !t.failed ) begin
      t.num_checks += 1;

      play_note_val      = play_note_val_;
      play_note_num      = play_note_num_;
      play_note_dur = play_note_dur_;

      case ( note_sel_ )
        3'd0 : ref_note = 1'b0;
        3'd1 : ref_note = ref_note1;
        3'd2 : ref_note = ref_note2;
        3'd3 : ref_note = ref_note3;
        3'd4 : ref_note = ref_note4;
        3'd5 : ref_note = ref_note5;
        3'd6 : ref_note = ref_note6;
        3'd7 : ref_note = ref_note7;
        default: ref_note = 'x;
      endcase

      #8;

      if ( t.n != 0 )
        $display( "%3d: %b, %b %b %d > %b %b", t.cycles,
                 play_note_val, play_note_rdy,
                 play_note_num, play_note_dur,
                 note_sel, note );

      `ECE2300_CHECK_EQ( play_note_rdy, play_note_rdy_ );
      `ECE2300_CHECK_EQ( note_sel, note_sel_ );
      `ECE2300_CHECK_EQ( note, ref_note );

      #2;

    end
  endtask

  //----------------------------------------------------------------------
  // test_case_1_basic
  //----------------------------------------------------------------------

  task test_case_1_basic();
    t.test_case_begin( "test_case_1_basic" );

    //     -----play_note----- note
    //     val rdy num     dur sel
    check( 1,  1,  3'b001, 4,  3'd0 );
    check( 0,  0,  3'b000, 4,  3'd1 );
    check( 0,  0,  3'b000, 4,  3'd1 );
    check( 0,  0,  3'b000, 4,  3'd1 );
    check( 0,  0,  3'b000, 4,  3'd1 );
    check( 0,  1,  3'b000, 4,  3'd1 );
    check( 0,  1,  3'b000, 4,  3'd0 );
    check( 0,  1,  3'b000, 4,  3'd0 );
    check( 0,  1,  3'b000, 4,  3'd0 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_2_note7
  //----------------------------------------------------------------------
  // Test idle cycles followed by a note 7 request. Check note selection,
  // ready signal, and return to silence.

  task test_case_2_note7();
    t.test_case_begin( "test_case_2_note7" );

    //     -----play_note----- note
    //     val rdy num     dur sel
    check( 0,  1,  3'b000, 4,  3'd0 );
    check( 0,  1,  3'b000, 4,  3'd0 );
    check( 0,  1,  3'b000, 4,  3'd0 );
    check( 1,  1,  3'b111, 4,  3'd0 );
    check( 0,  0,  3'b000, 4,  3'd7 );
    check( 0,  0,  3'b000, 4,  3'd7 );
    check( 0,  0,  3'b000, 4,  3'd7 );
    check( 0,  0,  3'b000, 4,  3'd7 );
    check( 0,  1,  3'b000, 4,  3'd7 );
    check( 0,  1,  3'b000, 4,  3'd0 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_3_val_when_not_rdy
  //----------------------------------------------------------------------
  // This test case checks for the val/rdy protocol violation by
  // asserting play_note_val while play_note_rdy is low. This should not
  // load the new note.

  task test_case_3_val_when_not_rdy();
    t.test_case_begin( "test_case_3_val_when_not_rdy" );

    //     -----play_note----- note
    //     val rdy num     dur sel
    check( 0,  1,  3'b000, 4,  3'd0 );

    check( 1,  1,  3'b011, 4,  3'd0 ); // valid transaction

    check( 0,  0,  3'b000, 4,  3'd3 );
    check( 1,  0,  3'b111, 4,  3'd3 ); // valid while not ready
    check( 1,  0,  3'b111, 4,  3'd3 );
    check( 0,  0,  3'b000, 4,  3'd3 );

    check( 1,  1,  3'b101, 4,  3'd3 );

    check( 0,  0,  3'b000, 4,  3'd5 );
    check( 0,  0,  3'b000, 4,  3'd5 );
    check( 0,  0,  3'b000, 4,  3'd5 );
    check( 0,  0,  3'b000, 4,  3'd5 );

    check( 0,  1,  3'b000, 4,  3'd5 ); // done and ready for new note

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_4_idle
  //----------------------------------------------------------------------
  // Test all note numbers with val low. The player should stay ready and
  // silent with note_sel zero. A note number alone is not a request.

  task test_case_4_idle();
    t.test_case_begin( "test_case_4_idle" );

    //     -----play_note----- note
    //     val rdy num     dur sel
    check( 0,  1,  3'b000, 4,  3'd0 );
    check( 0,  1,  3'b001, 4,  3'd0 );
    check( 0,  1,  3'b010, 4,  3'd0 );
    check( 0,  1,  3'b011, 4,  3'd0 );
    check( 0,  1,  3'b100, 4,  3'd0 );
    check( 0,  1,  3'b101, 4,  3'd0 );
    check( 0,  1,  3'b110, 4,  3'd0 );
    check( 0,  1,  3'b111, 4,  3'd0 );
    check( 0,  1,  3'b000, 4,  3'd0 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_5_all_notes
  //----------------------------------------------------------------------
  // Test notes 1 through 7 with idle gaps between requests. Check each
  // selection, full duration, ready signal, and the return to silence
  // before requesting the next note.

  task test_case_5_all_notes();
    t.test_case_begin( "test_case_5_all_notes" );

    for ( int n = 1; n <= 7; n = n+1 ) begin

      //     -----play_note----- note
      //     val rdy num    dur sel
      check( 1,  1,  3'(n), 4,  3'd0 );
      check( 0,  0,  3'd0,  4,  3'(n) );
      check( 0,  0,  3'd0,  4,  3'(n) );
      check( 0,  0,  3'd0,  4,  3'(n) );
      check( 0,  0,  3'd0,  4,  3'(n) );
      check( 0,  1,  3'd0,  4,  3'(n) );
      check( 0,  1,  3'd0,  4,  3'd0 );
      check( 0,  1,  3'd0,  4,  3'd0 );

    end

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_6_rest
  //----------------------------------------------------------------------
  // Test a requested rest between notes 1 and 7. Note 0 should be silent
  // but keep the player busy for the full duration, unlike idle silence.
  // Check ready timing and acceptance of the next audible note.

  task test_case_6_rest();
    t.test_case_begin( "test_case_6_rest" );

    //     ----play_note---- note
    //     val rdy num   dur sel
    check( 1,  1,  3'd1, 4,  3'd0 );
    check( 0,  0,  3'd0, 4,  3'd1 );
    check( 0,  0,  3'd0, 4,  3'd1 );
    check( 0,  0,  3'd0, 4,  3'd1 );
    check( 0,  0,  3'd0, 4,  3'd1 );
    check( 0,  1,  3'd0, 4,  3'd1 );
    check( 0,  1,  3'd0, 4,  3'd0 );
    check( 0,  1,  3'd0, 4,  3'd0 );

    // Request a rest and check that ready goes low despite silence
    check( 1,  1,  3'd0, 4,  3'd0 );
    check( 0,  0,  3'd0, 4,  3'd0 );
    check( 0,  0,  3'd0, 4,  3'd0 );
    check( 0,  0,  3'd0, 4,  3'd0 );
    check( 0,  0,  3'd0, 4,  3'd0 );
    check( 0,  1,  3'd0, 4,  3'd0 );
    check( 0,  1,  3'd0, 4,  3'd0 );
    check( 0,  1,  3'd0, 4,  3'd0 );

    check( 1,  1,  3'd7, 4,  3'd0 );
    check( 0,  0,  3'd0, 4,  3'd7 );
    check( 0,  0,  3'd0, 4,  3'd7 );
    check( 0,  0,  3'd0, 4,  3'd7 );
    check( 0,  0,  3'd0, 4,  3'd7 );
    check( 0,  1,  3'd0, 4,  3'd7 );
    check( 0,  1,  3'd0, 4,  3'd0 );
    check( 0,  1,  3'd0, 4,  3'd0 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_7_back_to_back
  //----------------------------------------------------------------------
  // Test notes 1, 4, and 7 with a new request as soon as ready returns.
  // The old note should remain selected during each request cycle, then
  // switch to the new note on the next cycle without idle silence.
  // Check that each new note receives its full duration.

  task test_case_7_back_to_back();
    t.test_case_begin( "test_case_7_back_to_back" );

    //     ----play_note---- note
    //     val rdy num   dur sel
    check( 1,  1,  3'd1, 4,  3'd0 ); // play note 1
    check( 0,  0,  3'd0, 4,  3'd1 );
    check( 0,  0,  3'd0, 4,  3'd1 );
    check( 0,  0,  3'd0, 4,  3'd1 );
    check( 0,  0,  3'd0, 4,  3'd1 );

    check( 1,  1,  3'd4, 4,  3'd1 ); // play note 4
    check( 0,  0,  3'd0, 4,  3'd4 );
    check( 0,  0,  3'd0, 4,  3'd4 );
    check( 0,  0,  3'd0, 4,  3'd4 );
    check( 0,  0,  3'd0, 4,  3'd4 );

    check( 1,  1,  3'd7, 4,  3'd4 ); // play note 7
    check( 0,  0,  3'd0, 4,  3'd7 );
    check( 0,  0,  3'd0, 4,  3'd7 );
    check( 0,  0,  3'd0, 4,  3'd7 );
    check( 0,  0,  3'd0, 4,  3'd7 );

    check( 0,  1,  3'd0, 4,  3'd7 );
    check( 0,  1,  3'd0, 4,  3'd0 );
    check( 0,  1,  3'd0, 4,  3'd0 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_8_repeat_note
  //----------------------------------------------------------------------
  // Test three consecutive requests for note 1 with val low while busy.
  // Each request should start a full duration even though note_sel stays
  // the same. Check that the waveform matches the reference player
  // without restarting, then returns to silence after the final request.

  task test_case_8_repeat_note();
    t.test_case_begin( "test_case_8_repeat_note" );

    //     ----play_note---- note
    //     val rdy num   dur sel
    check( 1,  1,  3'd1, 4,  3'd0 ); // play note 1
    check( 0,  0,  3'd0, 4,  3'd1 );
    check( 0,  0,  3'd0, 4,  3'd1 );
    check( 0,  0,  3'd0, 4,  3'd1 );
    check( 0,  0,  3'd0, 4,  3'd1 );

    check( 1,  1,  3'd1, 4,  3'd1 ); // repeat note 1
    check( 0,  0,  3'd0, 4,  3'd1 );
    check( 0,  0,  3'd0, 4,  3'd1 );
    check( 0,  0,  3'd0, 4,  3'd1 );
    check( 0,  0,  3'd0, 4,  3'd1 );

    check( 1,  1,  3'd1, 4,  3'd1 ); // repeat note 1
    check( 0,  0,  3'd0, 4,  3'd1 );
    check( 0,  0,  3'd0, 4,  3'd1 );
    check( 0,  0,  3'd0, 4,  3'd1 );
    check( 0,  0,  3'd0, 4,  3'd1 );

    check( 0,  1,  3'd0, 4,  3'd1 );
    check( 0,  1,  3'd0, 4,  3'd0 );
    check( 0,  1,  3'd0, 4,  3'd0 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_9_val_held_high
  //----------------------------------------------------------------------
  // Test val held high for three consecutive requests for note 1. Accept
  // a new request whenever ready is high, without requiring a val edge.
  // While busy, val must not restart the counter. After three requests,
  // drop val and check the return to silence.

  task test_case_9_val_held_high();
    t.test_case_begin( "test_case_9_val_held_high" );

    //     ----play_note---- note
    //     val rdy num   dur sel
    check( 1,  1,  3'd1, 4,  3'd0 ); // play note 1
    check( 1,  0,  3'd1, 4,  3'd1 );
    check( 1,  0,  3'd1, 4,  3'd1 );
    check( 1,  0,  3'd1, 4,  3'd1 );
    check( 1,  0,  3'd1, 4,  3'd1 );

    check( 1,  1,  3'd1, 4,  3'd1 ); // repeat note 1
    check( 1,  0,  3'd1, 4,  3'd1 );
    check( 1,  0,  3'd1, 4,  3'd1 );
    check( 1,  0,  3'd1, 4,  3'd1 );
    check( 1,  0,  3'd1, 4,  3'd1 );

    check( 1,  1,  3'd1, 4,  3'd1 ); // repeat note 1
    check( 1,  0,  3'd1, 4,  3'd1 );
    check( 1,  0,  3'd1, 4,  3'd1 );
    check( 1,  0,  3'd1, 4,  3'd1 );
    check( 1,  0,  3'd1, 4,  3'd1 );

    check( 0,  1,  3'd1, 4,  3'd1 );
    check( 0,  1,  3'd1, 4,  3'd0 );
    check( 0,  1,  3'd1, 4,  3'd0 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_10_all_notes_long
  //----------------------------------------------------------------------
  // Test notes 1 through 7 with duration 40 and idle gaps. Each note
  // plays for at least two waveform periods. Compare every cycle with
  // its reference to check high and low outputs, transitions, and phase.
  // Check ready timing and the return to silence after each note.

  task test_case_10_all_notes_long();
    t.test_case_begin( "test_case_10_all_notes_long" );

    for ( int n = 1; n <= 7; n = n+1 ) begin

      //     -----play_note---- note
      //     val rdy num    dur sel
      check( 1,  1,  3'(n), 40, 3'd0 );

      for ( int i = 0; i < 40; i = i+1 ) begin
        check( 0,  0,  3'd0, 40, 3'(n) );
      end

      check( 0,  1,  3'd0, 40, 3'(n) );
      check( 0,  1,  3'd0, 40, 3'd0 );
      check( 0,  1,  3'd0, 40, 3'd0 );

    end

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_11_duration1
  //----------------------------------------------------------------------
  // Test the minimum valid duration of 1 with consecutive requests.
  // Each request should produce one busy cycle before ready returns.
  // Check note selection and return to silence after the final note.

  task test_case_11_duration1();
    t.test_case_begin( "test_case_11_duration1" );

    //     ----play_note---- note
    //     val rdy num   dur sel
    check( 1,  1,  3'd1, 1,  3'd0 );
    check( 0,  0,  3'd0, 1,  3'd1 );

    check( 1,  1,  3'd4, 1,  3'd1 );
    check( 0,  0,  3'd0, 1,  3'd4 );

    check( 1,  1,  3'd7, 1,  3'd4 );
    check( 0,  0,  3'd0, 1,  3'd7 );

    check( 0,  1,  3'd0, 1,  3'd7 );
    check( 0,  1,  3'd0, 1,  3'd0 );
    check( 0,  1,  3'd0, 1,  3'd0 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_12_duration_change
  //----------------------------------------------------------------------
  // Test durations 4, 40, and 4 on consecutive requests without reset.
  // Change duration only when requesting a note while ready is high.
  // Check that each request loads its duration, for both increases and
  // decreases, then check the return to silence after the final note.

  task test_case_12_duration_change();
    t.test_case_begin( "test_case_12_duration_change" );

    //     ----play_note---- note
    //     val rdy num   dur sel
    check( 1,  1,  3'd1, 4,  3'd0 );
    check( 0,  0,  3'd0, 4,  3'd1 );
    check( 0,  0,  3'd0, 4,  3'd1 );
    check( 0,  0,  3'd0, 4,  3'd1 );
    check( 0,  0,  3'd0, 4,  3'd1 );

    check( 1,  1,  3'd7, 40, 3'd1 );

    for ( int i = 0; i < 40; i = i+1 ) begin
      check( 0,  0,  3'd0, 40, 3'd7 );
    end

    check( 1,  1,  3'd4, 4,  3'd7 );
    check( 0,  0,  3'd0, 4,  3'd4 );
    check( 0,  0,  3'd0, 4,  3'd4 );
    check( 0,  0,  3'd0, 4,  3'd4 );
    check( 0,  0,  3'd0, 4,  3'd4 );

    check( 0,  1,  3'd0, 4,  3'd4 );
    check( 0,  1,  3'd0, 4,  3'd0 );
    check( 0,  1,  3'd0, 4,  3'd0 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_13_xprop
  //----------------------------------------------------------------------

  task test_case_13_xprop();
    t.test_case_begin( "test_case_13_xprop" );

    //     ---play_note--- note
    //     val rdy num dur sel
    check( 'x, 1,  'x, 'x, 3'd0 );
    check( 'x, 'x, 'x, 'x, 'x );
    check( 'x, 'x, 'x, 'x, 'x );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // main
  //----------------------------------------------------------------------

  initial begin
    t.test_bench_begin();

    if ((t.n <= 0) || (t.n == 1))  test_case_1_basic();
    if ((t.n <= 0) || (t.n == 2))  test_case_2_note7();
    if ((t.n <= 0) || (t.n == 3))  test_case_3_val_when_not_rdy();
    if ((t.n <= 0) || (t.n == 4))  test_case_4_idle();
    if ((t.n <= 0) || (t.n == 5))  test_case_5_all_notes();
    if ((t.n <= 0) || (t.n == 6))  test_case_6_rest();
    if ((t.n <= 0) || (t.n == 7))  test_case_7_back_to_back();
    if ((t.n <= 0) || (t.n == 8))  test_case_8_repeat_note();
    if ((t.n <= 0) || (t.n == 9))  test_case_9_val_held_high();
    if ((t.n <= 0) || (t.n == 10)) test_case_10_all_notes_long();
    if ((t.n <= 0) || (t.n == 11)) test_case_11_duration1();
    if ((t.n <= 0) || (t.n == 12)) test_case_12_duration_change();
    if ((t.n <= 0) || (t.n == 13)) test_case_13_xprop();

    t.test_bench_end();
  end

endmodule
