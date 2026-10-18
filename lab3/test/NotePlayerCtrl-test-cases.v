//========================================================================
// NotePlayerCtrl-test-cases
//========================================================================
// This file is meant to be included in a test bench.

//------------------------------------------------------------------------
// check
//------------------------------------------------------------------------
// The ECE 2300 test framework adds a 1 tau delay with respect to the
// rising clock edge at the very beginning of the test bench. So if we
// immediately set the inputs this will take effect 1 tau after the clock
// edge. Then we wait 8 tau, check the outputs, and wait 2 tau which
// means the next check will again start 1 tau after the rising clock
// edge.

localparam LOAD_HIGH = 2'b00;
localparam WAIT_HIGH = 2'b01;
localparam LOAD_LOW  = 2'b10;
localparam WAIT_LOW  = 2'b11;

string state_str;

task check
(
  input logic       done_,
  input logic [1:0] state_,
  input logic       note_,
  input logic       load_
);
  if ( !t.failed ) begin
    t.num_checks += 1;

    done = done_;

    #8;

    if ( t.n != 0 ) begin

      case ( state )
        LOAD_HIGH: state_str = "LOAD_HIGH";
        WAIT_HIGH: state_str = "WAIT_HIGH";
        LOAD_LOW:  state_str = "LOAD_LOW ";
        WAIT_LOW:  state_str = "WAIT_LOW ";
        default:   state_str = "?        ";
      endcase

      $display( "%3d: %b > %b (%s) %b %b", t.cycles,
                done, state, state_str, note, load );

    end

    `ECE2300_CHECK_EQ( state, state_ );
    `ECE2300_CHECK_EQ( note,  note_  );
    `ECE2300_CHECK_EQ( load,  load_  );

    #2;

  end
endtask

//------------------------------------------------------------------------
// test_case_1_basic
//------------------------------------------------------------------------
// Test the basic sequence through all four states. Check that the note
// stays high or low while waiting and load is asserted only in LOAD
// states.

task test_case_1_basic();
  t.test_case_begin( "test_case_1_basic" );

  //     done state  note  load
  check( 0,   2'b00, 1,    1 ); // LOAD_HIGH
  check( 0,   2'b01, 1,    0 ); // WAIT_HIGH
  check( 0,   2'b01, 1,    0 );
  check( 1,   2'b01, 1,    0 );
  check( 1,   2'b10, 0,    1 ); // LOAD_LOW
  check( 0,   2'b11, 0,    0 ); // WAIT_LOW
  check( 0,   2'b11, 0,    0 );
  check( 0,   2'b11, 0,    0 );
  check( 1,   2'b11, 0,    0 );
  check( 0,   2'b00, 1,    1 ); // back to LOAD_HIGH

  t.test_case_end();
endtask

//''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''''
// Add directed test cases (no random, no xprop)
//''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

//------------------------------------------------------------------------
// main
//------------------------------------------------------------------------

initial begin
  t.test_bench_begin();

  if ((t.n <= 0) || (t.n == 1)) test_case_1_basic();

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Add calls to new directed test cases here
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

  t.test_bench_end();
end
