//========================================================================
// MusicPlayer_RTL-test
//========================================================================

`include "ece2300/ece2300-test.v"
`include "ece2300/TestROM_2KB.v"
`include "lab3/NotePlayer_RTL.v"
`include "lab3/MusicPlayer_RTL.v"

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

  logic        mem_val;
  logic [31:0] mem_addr;
  logic [31:0] mem_rdata;

  TestROM_2KB mem
  (
    .mem_val   (mem_val),
    .mem_addr  (mem_addr),
    .mem_rdata (mem_rdata)
  );

  //----------------------------------------------------------------------
  // Instantiate design under test
  //----------------------------------------------------------------------

  logic        play_song_val;
  logic        play_song_rdy;
  logic  [1:0] play_song_num;
  logic  [2:0] note_sel;
  logic        note;
  logic  [1:0] state;

  MusicPlayer_RTL music_player
  (
    .clk           (clk),
    .rst           (rst),

    .note_duration (16'd4),
    .note1_period  (8'd2),
    .note2_period  (8'd4),
    .note3_period  (8'd6),
    .note4_period  (8'd8),
    .note5_period  (8'd10),
    .note6_period  (8'd12),
    .note7_period  (8'd14),

    .play_song_val (play_song_val),
    .play_song_rdy (play_song_rdy),
    .play_song_num (play_song_num),

    .mem_val       (mem_val),
    .mem_addr      (mem_addr),
    .mem_rdata     (mem_rdata),

    .note_sel      (note_sel),
    .note          (note),

    .state         (state)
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
  string state_str;
  string mem_str;

  localparam IDLE      = 2'b00;
  localparam LOAD_NOTE = 2'b01;
  localparam PLAY_NOTE = 2'b10;
  localparam WAIT_NOTE = 2'b11;

  task check
  (
    input logic        play_song_val_,
    input logic        play_song_rdy_,
    input logic  [1:0] play_song_num_,
    input logic        mem_val_,
    input logic [31:0] mem_addr_,
    input logic  [2:0] note_sel_,
    input logic  [1:0] state_
  );
    if ( !t.failed ) begin
      t.num_checks += 1;

      play_song_val = play_song_val_;
      play_song_num = play_song_num_;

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

      if ( t.n != 0 ) begin

        case ( state )
          IDLE:      state_str = "IDLE     ";
          LOAD_NOTE: state_str = "LOAD_NOTE";
          PLAY_NOTE: state_str = "PLAY_NOTE";
          WAIT_NOTE: state_str = "WAIT_NOTE";
          default:   state_str = "?        ";
        endcase

        if ( mem_val )
          $sformat( mem_str, "rd:%x:%x", mem_addr, mem_rdata );
        else
          mem_str = "                ";

        $display( "%3d: %b %b %b > %d (%s) %b | %s", t.cycles,
                  play_song_val, play_song_rdy,
                  play_song_num,
                  note_sel, state_str, note, mem_str );

      end

      `ECE2300_CHECK_EQ( play_song_rdy, play_song_rdy_ );
      `ECE2300_CHECK_EQ( mem_val,       mem_val_ );
      `ECE2300_CHECK_EQ_HEX( mem_addr,  mem_addr_ );
      `ECE2300_CHECK_EQ( note_sel,      note_sel_ );
      `ECE2300_CHECK_EQ( note,          ref_note );
      `ECE2300_CHECK_EQ( state,         state_ );

      #2;

    end
  endtask

  //----------------------------------------------------------------------
  // check_note
  //----------------------------------------------------------------------
  // Check one note or rest.

  task check_note
  (
    input logic [31:0] addr_,
    input logic  [2:0] note_
  );
    //     -play_song- mem mem            note
    //     val rdy num val addr           sel   state
    check( 0,  0,  0,  1,  addr_,         0,  LOAD_NOTE );
    check( 0,  0,  0,  0,  32'b?,         0,  PLAY_NOTE );
    check( 0,  0,  0,  0,  32'b?,         note_, WAIT_NOTE );
    check( 0,  0,  0,  0,  32'b?,         note_, WAIT_NOTE );
    check( 0,  0,  0,  0,  32'b?,         note_, WAIT_NOTE );
    check( 0,  0,  0,  0,  32'b?,         note_, WAIT_NOTE );
    check( 0,  0,  0,  0,  32'b?,         note_, WAIT_NOTE );
  endtask

  //----------------------------------------------------------------------
  // test_case_1_basic
  //----------------------------------------------------------------------

  task test_case_1_basic();
    t.test_case_begin( "test_case_1_basic" );

    //        addr      data
    mem.init( 16'h0000, 32'h0000_0001 );
    mem.init( 16'h0004, 32'h0000_0002 );

    //     -play_song- mem mem            note
    //     val rdy num val addr           sel state
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 1,  1,  0,  0,  32'b?,         0,  IDLE      );

    check( 0,  0,  0,  1,  32'h0000_0000, 0,  LOAD_NOTE );
    check( 0,  0,  0,  0,  32'b?,         0,  PLAY_NOTE );
    check( 0,  0,  0,  0,  32'b?,         1,  WAIT_NOTE );
    check( 0,  0,  0,  0,  32'b?,         1,  WAIT_NOTE );
    check( 0,  0,  0,  0,  32'b?,         1,  WAIT_NOTE );
    check( 0,  0,  0,  0,  32'b?,         1,  WAIT_NOTE );
    check( 0,  0,  0,  0,  32'b?,         1,  WAIT_NOTE );

    check( 0,  0,  0,  1,  32'h0000_0004, 0,  LOAD_NOTE );
    check( 0,  0,  0,  0,  32'b?,         0,  PLAY_NOTE );
    check( 0,  0,  0,  0,  32'b?,         2,  WAIT_NOTE );
    check( 0,  0,  0,  0,  32'b?,         2,  WAIT_NOTE );
    check( 0,  0,  0,  0,  32'b?,         2,  WAIT_NOTE );
    check( 0,  0,  0,  0,  32'b?,         2,  WAIT_NOTE );
    check( 0,  0,  0,  0,  32'b?,         2,  WAIT_NOTE );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_2_song_end
  //----------------------------------------------------------------------
  // Test notes 1 and 2 followed by the end marker at address 8.
  // Check each memory read and full note duration. The end marker should
  // return the player to idle without entering PLAY_NOTE.
  // After the song finishes, ready stays high and the output is silent.

  task test_case_2_song_end();
    t.test_case_begin( "test_case_2_song_end" );

    //        addr      data
    mem.init( 16'h0000, 32'h0000_0001 );
    mem.init( 16'h0004, 32'h0000_0002 );
    mem.init( 16'h0008, 32'h0000_ffff );

    //     -play_song- mem mem            note
    //     val rdy num val addr           sel state
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 1,  1,  0,  0,  32'b?,         0,  IDLE      );

    //          addr         note
    check_note( 32'h0000_0000, 1 );
    check_note( 32'h0000_0004, 2 );

    check( 0,  0,  0,  1,  32'h0000_0008, 0,  LOAD_NOTE );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_3_empty_song
  //----------------------------------------------------------------------
  // Test an end marker at the first song address. Read the marker and
  // return directly to idle without entering PLAY_NOTE or WAIT_NOTE.
  // The output should remain silent and no further reads should occur.

  task test_case_3_empty_song();
    t.test_case_begin( "test_case_3_empty_song" );

    //        addr      data
    mem.init( 16'h0000, 32'h0000_ffff );

    //     -play_song- mem mem            note
    //     val rdy num val addr           sel state
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 1,  1,  0,  0,  32'b?,         0,  IDLE      );

    check( 0,  0,  0,  1,  32'h0000_0000, 0,  LOAD_NOTE );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_4_all_notes
  //----------------------------------------------------------------------
  // Test notes 1 through 7 in one song, followed by the end marker.
  // Check reads advance by four bytes and each note plays for its full
  // duration. Check the state sequence and return to idle and silence.

  task test_case_4_all_notes();
    t.test_case_begin( "test_case_4_all_notes" );

    //        addr      data
    mem.init( 16'h0000, 32'h0000_0001 );
    mem.init( 16'h0004, 32'h0000_0002 );
    mem.init( 16'h0008, 32'h0000_0003 );
    mem.init( 16'h000c, 32'h0000_0004 );
    mem.init( 16'h0010, 32'h0000_0005 );
    mem.init( 16'h0014, 32'h0000_0006 );
    mem.init( 16'h0018, 32'h0000_0007 );
    mem.init( 16'h001c, 32'h0000_ffff );

    //     -play_song- mem mem            note
    //     val rdy num val addr           sel state
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 1,  1,  0,  0,  32'b?,         0,  IDLE      );

    //          addr         note
    check_note( 32'h0000_0000, 1 );
    check_note( 32'h0000_0004, 2 );
    check_note( 32'h0000_0008, 3 );
    check_note( 32'h0000_000c, 4 );
    check_note( 32'h0000_0010, 5 );
    check_note( 32'h0000_0014, 6 );
    check_note( 32'h0000_0018, 7 );

    //     -play_song- mem mem            note
    //     val rdy num val addr           sel state
    check( 0,  0,  0,  1,  32'h0000_001c, 0,  LOAD_NOTE );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_5_rests
  //----------------------------------------------------------------------
  // Test leading, middle, and trailing rests around notes 1 and 2.
  // Each rest should remain silent for the full duration with ready low.
  // Check every read and state so rests cannot be skipped or end a song.

  task test_case_5_rests();
    t.test_case_begin( "test_case_5_rests" );

    //        addr      data
    mem.init( 16'h0000, 32'h0000_0000 ); // leading rest
    mem.init( 16'h0004, 32'h0000_0001 );
    mem.init( 16'h0008, 32'h0000_0000 ); // middle rest
    mem.init( 16'h000c, 32'h0000_0002 );
    mem.init( 16'h0010, 32'h0000_0000 ); // trailing rest
    mem.init( 16'h0014, 32'h0000_ffff );

    //     -play_song- mem mem            note
    //     val rdy num val addr           sel state
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 1,  1,  0,  0,  32'b?,         0,  IDLE      );

    //          addr         note
    check_note( 32'h0000_0000, 0 );
    check_note( 32'h0000_0004, 1 );
    check_note( 32'h0000_0008, 0 );
    check_note( 32'h0000_000c, 2 );
    check_note( 32'h0000_0010, 0 );

    //     -play_song- mem mem            note
    //     val rdy num val addr           sel state
    check( 0,  0,  0,  1,  32'h0000_0014, 0,  LOAD_NOTE );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_6_repeated_notes
  //----------------------------------------------------------------------
  // Test three consecutive note 1 entries followed by the end marker.
  // Check each entry gets a separate read and full duration even though
  // the note number is unchanged. Check silence between entries and the
  // return to idle after reading the end marker.

  task test_case_6_repeated_notes();
    t.test_case_begin( "test_case_6_repeated_notes" );

    //        addr      data
    mem.init( 16'h0000, 32'h0000_0001 );
    mem.init( 16'h0004, 32'h0000_0001 );
    mem.init( 16'h0008, 32'h0000_0001 );
    mem.init( 16'h000c, 32'h0000_ffff );

    //     -play_song- mem mem            note
    //     val rdy num val addr           sel state
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 1,  1,  0,  0,  32'b?,         0,  IDLE      );

    //          addr         note
    check_note( 32'h0000_0000, 1 );
    check_note( 32'h0000_0004, 1 );
    check_note( 32'h0000_0008, 1 );

    //     -play_song- mem mem            note
    //     val rdy num val addr           sel state
    check( 0,  0,  0,  1,  32'h0000_000c, 0,  LOAD_NOTE );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_7_val_when_not_rdy
  //----------------------------------------------------------------------
  // Test requests for another song while the player is busy. Assert val
  // in LOAD_NOTE, PLAY_NOTE, and WAIT_NOTE, changing the requested song.
  // The current song should keep its read sequence and full durations.
  // Drop val before ready returns and check that no request was queued.

  task test_case_7_val_when_not_rdy();
    t.test_case_begin( "test_case_7_val_when_not_rdy" );

    //        addr      data
    mem.init( 16'h0000, 32'h0000_0001 );
    mem.init( 16'h0004, 32'h0000_0002 );
    mem.init( 16'h0008, 32'h0000_ffff );
    mem.init( 16'h0200, 32'h0000_0007 );
    mem.init( 16'h0204, 32'h0000_ffff );

    //     -play_song- mem mem            note
    //     val rdy num val addr           sel state
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 1,  1,  0,  0,  32'b?,         0,  IDLE      );

    check( 1,  0,  1,  1,  32'h0000_0000, 0,  LOAD_NOTE );
    check( 1,  0,  1,  0,  32'b?,         0,  PLAY_NOTE );
    check( 0,  0,  0,  0,  32'b?,         1,  WAIT_NOTE );
    check( 1,  0,  1,  0,  32'b?,         1,  WAIT_NOTE );
    check( 1,  0,  1,  0,  32'b?,         1,  WAIT_NOTE );
    check( 0,  0,  0,  0,  32'b?,         1,  WAIT_NOTE );
    check( 1,  0,  1,  0,  32'b?,         1,  WAIT_NOTE );

    check( 1,  0,  1,  1,  32'h0000_0004, 0,  LOAD_NOTE );
    check( 1,  0,  1,  0,  32'b?,         0,  PLAY_NOTE );
    check( 1,  0,  1,  0,  32'b?,         2,  WAIT_NOTE );
    check( 0,  0,  0,  0,  32'b?,         2,  WAIT_NOTE );
    check( 1,  0,  1,  0,  32'b?,         2,  WAIT_NOTE );
    check( 0,  0,  0,  0,  32'b?,         2,  WAIT_NOTE );
    check( 1,  0,  1,  0,  32'b?,         2,  WAIT_NOTE );

    check( 1,  0,  1,  1,  32'h0000_0008, 0,  LOAD_NOTE );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_8_long_song_end
  //----------------------------------------------------------------------
  // Test 127 notes with the end marker in the last word of song slot 0.
  // Check every read address and full note duration to catch early wrap
  // or skipped entries. After the marker at 0x1fc, return to idle.
  // Check that no read occurs in the next song slot at 0x200.

  task test_case_8_long_song_end();
    t.test_case_begin( "test_case_8_long_song_end" );

    for ( int i = 0; i < 127; i = i+1 ) begin
      mem.init( 16'(i*4), 32'h0000_0001 );
    end
    mem.init( 16'h01fc, 32'h0000_ffff );

    //     -play_song- mem mem            note
    //     val rdy num val addr           sel state
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 1,  1,  0,  0,  32'b?,         0,  IDLE      );

    for ( int i = 0; i < 127; i = i+1 ) begin
      //          addr         note
      check_note( 32'(i*4), 1 );
    end

    //     -play_song- mem mem            note
    //     val rdy num val addr           sel state
    check( 0,  0,  0,  1,  32'h0000_01fc, 0,  LOAD_NOTE );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_9_replay_song
  //----------------------------------------------------------------------
  // Test playing the same two-note song twice without resetting.
  // Leave an idle gap between requests and check that each playback
  // reads addresses 0, 4, and 8, starting again at the first note.
  // Check full note durations and return to idle after both playbacks.

  task test_case_9_replay_song();
    t.test_case_begin( "test_case_9_replay_song" );

    //        addr      data
    mem.init( 16'h0000, 32'h0000_0001 );
    mem.init( 16'h0004, 32'h0000_0002 );
    mem.init( 16'h0008, 32'h0000_ffff );

    for ( int i = 0; i < 2; i = i+1 ) begin

      //     -play_song- mem mem            note
      //     val rdy num val addr           sel state
      check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
      check( 1,  1,  0,  0,  32'b?,         0,  IDLE      );

      //          addr         note
      check_note( 32'h0000_0000, 1 );
      check_note( 32'h0000_0004, 2 );

      //     -play_song- mem mem            note
      //     val rdy num val addr           sel state
      check( 0,  0,  0,  1,  32'h0000_0008, 0,  LOAD_NOTE );
      check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
      check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
      check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );

    end

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_10_all_songs
  //----------------------------------------------------------------------
  // Test four distinct two-note songs in order 3, 1, 0, 2 without reset.
  // Leave idle gaps and check each song base, read sequence, and notes.
  // This checks both song selection bits and replaces the prior address.

  task test_case_10_all_songs();
    t.test_case_begin( "test_case_10_all_songs" );

    //        addr      data
    mem.init( 16'h0000, 32'h0000_0001 ); // song 0
    mem.init( 16'h0004, 32'h0000_0002 );
    mem.init( 16'h0008, 32'h0000_ffff );
    mem.init( 16'h0200, 32'h0000_0003 ); // song 1
    mem.init( 16'h0204, 32'h0000_0004 );
    mem.init( 16'h0208, 32'h0000_ffff );
    mem.init( 16'h0400, 32'h0000_0005 ); // song 2
    mem.init( 16'h0404, 32'h0000_0006 );
    mem.init( 16'h0408, 32'h0000_ffff );
    mem.init( 16'h0600, 32'h0000_0007 ); // song 3
    mem.init( 16'h0604, 32'h0000_0001 );
    mem.init( 16'h0608, 32'h0000_ffff );

    // --- play song 3 ---------------------------------------------------

    //     -play_song- mem mem            note
    //     val rdy num val addr           sel state
    check( 0,  1,  3,  0,  32'b?,         0,  IDLE      );
    check( 1,  1,  3,  0,  32'b?,         0,  IDLE      );

    //          addr         note
    check_note( 32'h0000_0600, 7 );
    check_note( 32'h0000_0604, 1 );

    check( 0,  0,  0,  1,  32'h0000_0608, 0,  LOAD_NOTE );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );

    // --- play song 1 ---------------------------------------------------

    //     -play_song- mem mem            note
    //     val rdy num val addr           sel state
    check( 0,  1,  1,  0,  32'b?,         0,  IDLE      );
    check( 1,  1,  1,  0,  32'b?,         0,  IDLE      );

    //          addr         note
    check_note( 32'h0000_0200, 3 );
    check_note( 32'h0000_0204, 4 );

    check( 0,  0,  0,  1,  32'h0000_0208, 0,  LOAD_NOTE );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );

    // --- play song 0 ---------------------------------------------------

    //     -play_song- mem mem            note
    //     val rdy num val addr           sel state
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 1,  1,  0,  0,  32'b?,         0,  IDLE      );

    //          addr         note
    check_note( 32'h0000_0000, 1 );
    check_note( 32'h0000_0004, 2 );

    check( 0,  0,  0,  1,  32'h0000_0008, 0,  LOAD_NOTE );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );

    // --- play song 2 ---------------------------------------------------

    //     -play_song- mem mem            note
    //     val rdy num val addr           sel state
    check( 0,  1,  2,  0,  32'b?,         0,  IDLE      );
    check( 1,  1,  2,  0,  32'b?,         0,  IDLE      );

    //          addr         note
    check_note( 32'h0000_0400, 5 );
    check_note( 32'h0000_0404, 6 );

    check( 0,  0,  0,  1,  32'h0000_0408, 0,  LOAD_NOTE );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_11_back_to_back_songs
  //----------------------------------------------------------------------
  // Test song 0 followed by song 1 with no idle gap between requests.
  // Request song 1 on the first ready cycle after song 0 ends. Check
  // immediate acceptance, the new base address, and both complete songs.

  task test_case_11_back_to_back_songs();
    t.test_case_begin( "test_case_11_back_to_back_songs" );

    //        addr      data
    mem.init( 16'h0000, 32'h0000_0001 );
    mem.init( 16'h0004, 32'h0000_0002 );
    mem.init( 16'h0008, 32'h0000_ffff );
    mem.init( 16'h0200, 32'h0000_0003 );
    mem.init( 16'h0204, 32'h0000_0004 );
    mem.init( 16'h0208, 32'h0000_ffff );

    //     -play_song- mem mem            note
    //     val rdy num val addr           sel state
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 1,  1,  0,  0,  32'b?,         0,  IDLE      );

    //          addr         note
    check_note( 32'h0000_0000, 1 );
    check_note( 32'h0000_0004, 2 );

    check( 0,  0,  0,  1,  32'h0000_0008, 0,  LOAD_NOTE );

    // Accept song 1 as soon as song 0 finishes
    check( 1,  1,  1,  0,  32'b?,         0,  IDLE      );

    //          addr         note
    check_note( 32'h0000_0200, 3 );
    check_note( 32'h0000_0204, 4 );

    //     -play_song- mem mem            note
    //     val rdy num val addr           sel state
    check( 0,  0,  0,  1,  32'h0000_0208, 0,  LOAD_NOTE );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_12_val_held_high
  //----------------------------------------------------------------------
  // Test val held high through two playbacks of the same short song.
  // Busy cycles must not restart playback. When ready returns, accept
  // another request without a new val edge and read from the song base.
  // Drop val after the second end marker and check the return to idle.

  task test_case_12_val_held_high();
    t.test_case_begin( "test_case_12_val_held_high" );

    //        addr      data
    mem.init( 16'h0000, 32'h0000_0001 );
    mem.init( 16'h0004, 32'h0000_0002 );
    mem.init( 16'h0008, 32'h0000_ffff );

    //     -play_song- mem mem            note
    //     val rdy num val addr           sel state
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );

    for ( int i = 0; i < 2; i = i+1 ) begin

      //     -play_song- mem mem            note
      //     val rdy num val addr           sel state
      check( 1,  1,  0,  0,  32'b?,         0,  IDLE      );

      check( 1,  0,  0,  1,  32'h0000_0000, 0,  LOAD_NOTE );
      check( 1,  0,  0,  0,  32'b?,         0,  PLAY_NOTE );
      check( 1,  0,  0,  0,  32'b?,         1,  WAIT_NOTE );
      check( 1,  0,  0,  0,  32'b?,         1,  WAIT_NOTE );
      check( 1,  0,  0,  0,  32'b?,         1,  WAIT_NOTE );
      check( 1,  0,  0,  0,  32'b?,         1,  WAIT_NOTE );
      check( 1,  0,  0,  0,  32'b?,         1,  WAIT_NOTE );

      check( 1,  0,  0,  1,  32'h0000_0004, 0,  LOAD_NOTE );
      check( 1,  0,  0,  0,  32'b?,         0,  PLAY_NOTE );
      check( 1,  0,  0,  0,  32'b?,         2,  WAIT_NOTE );
      check( 1,  0,  0,  0,  32'b?,         2,  WAIT_NOTE );
      check( 1,  0,  0,  0,  32'b?,         2,  WAIT_NOTE );
      check( 1,  0,  0,  0,  32'b?,         2,  WAIT_NOTE );
      check( 1,  0,  0,  0,  32'b?,         2,  WAIT_NOTE );

      check( 1,  0,  0,  1,  32'h0000_0008, 0,  LOAD_NOTE );

    end

    //     -play_song- mem mem            note
    //     val rdy num val addr           sel state
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_13_idle
  //----------------------------------------------------------------------
  // Test all song numbers with val low before and after a short song.
  // Changing the song number alone must not start playback or a read.
  // Check ready stays high, state stays IDLE, and the output is silent.

  task test_case_13_idle();
    t.test_case_begin( "test_case_13_idle" );

    //        addr      data
    mem.init( 16'h0000, 32'h0000_0001 );
    mem.init( 16'h0004, 32'h0000_0002 );
    mem.init( 16'h0008, 32'h0000_ffff );

    // Check idle behavior before playback

    //     -play_song- mem mem            note
    //     val rdy num val addr           sel state
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  1,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  2,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  3,  0,  32'b?,         0,  IDLE      );

    //     -play_song- mem mem            note
    //     val rdy num val addr           sel state
    check( 1,  1,  0,  0,  32'b?,         0,  IDLE      );

    //          addr         note
    check_note( 32'h0000_0000, 1 );
    check_note( 32'h0000_0004, 2 );

    //     -play_song- mem mem            note
    //     val rdy num val addr           sel state
    check( 0,  0,  0,  1,  32'h0000_0008, 0,  LOAD_NOTE );

    // Check idle behavior after playback

    //     -play_song- mem mem            note
    //     val rdy num val addr           sel state
    check( 0,  1,  3,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  2,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  1,  0,  32'b?,         0,  IDLE      );
    check( 0,  1,  0,  0,  32'b?,         0,  IDLE      );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // main
  //----------------------------------------------------------------------

  initial begin
    t.test_bench_begin();

    if ((t.n <= 0) || (t.n == 1))  test_case_1_basic();
    if ((t.n <= 0) || (t.n == 2))  test_case_2_song_end();
    if ((t.n <= 0) || (t.n == 3))  test_case_3_empty_song();
    if ((t.n <= 0) || (t.n == 4))  test_case_4_all_notes();
    if ((t.n <= 0) || (t.n == 5))  test_case_5_rests();
    if ((t.n <= 0) || (t.n == 6))  test_case_6_repeated_notes();
    if ((t.n <= 0) || (t.n == 7))  test_case_7_val_when_not_rdy();
    if ((t.n <= 0) || (t.n == 8))  test_case_8_long_song_end();
    if ((t.n <= 0) || (t.n == 9))  test_case_9_replay_song();
    if ((t.n <= 0) || (t.n == 10)) test_case_10_all_songs();
    if ((t.n <= 0) || (t.n == 11)) test_case_11_back_to_back_songs();
    if ((t.n <= 0) || (t.n == 12)) test_case_12_val_held_high();
    if ((t.n <= 0) || (t.n == 13)) test_case_13_idle();

    t.test_bench_end();
  end

endmodule
