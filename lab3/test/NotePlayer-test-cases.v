//========================================================================
// NotePlayer-test-cases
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
  input logic [7:0] period_,
  input logic [1:0] state_,
  input logic       note_
);
  if ( !t.failed ) begin
    t.num_checks += 1;

    period = period_;

    #8;

    if ( t.n != 0 ) begin

      case ( state )
        LOAD_HIGH: state_str = "LOAD_HIGH";
        WAIT_HIGH: state_str = "WAIT_HIGH";
        LOAD_LOW:  state_str = "LOAD_LOW ";
        WAIT_LOW:  state_str = "WAIT_LOW ";
        default:   state_str = "?        ";
      endcase

      $display( "%3d: %b %b > %b (%s) %b", t.cycles,
                rst, period, state, state_str, note );

    end

    `ECE2300_CHECK_EQ( state, state_ );
    `ECE2300_CHECK_EQ( note,  note_  );

    #2;

  end
endtask

//------------------------------------------------------------------------
// test_case_1_basic
//------------------------------------------------------------------------
// Test period of 2 which results in the note being high for three cycles
// and then being low for three cycles before returning to LOAD_HIGH.

task test_case_1_basic();
  t.test_case_begin( "test_case_1_basic" );

  //     period state  note
  check( 8'd2, 2'b00, 1 ); // LOAD_HIGH
  check( 8'd2, 2'b01, 1 ); // WAIT_HIGH (0)
  check( 8'd2, 2'b01, 1 ); // WAIT_HIGH (1)

  check( 8'd2, 2'b10, 0 ); // LOAD_LOW
  check( 8'd2, 2'b11, 0 ); // WAIT_LOW (0)
  check( 8'd2, 2'b11, 0 ); // WAIT_LOW (1)

  check( 8'd2, 2'b00, 1 ); // LOAD_HIGH again
  check( 8'd2, 2'b01, 1 ); // WAIT_HIGH (0)
  check( 8'd2, 2'b01, 1 ); // WAIT_HIGH (1)

  check( 8'd2, 2'b10, 0 ); // LOAD_LOW
  check( 8'd2, 2'b11, 0 ); // WAIT_LOW (0)
  check( 8'd2, 2'b11, 0 ); // WAIT_LOW (1)

  check( 8'd2, 2'b00, 1 ); // LOAD_HIGH again
  check( 8'd2, 2'b01, 1 ); // WAIT_HIGH (0)
  check( 8'd2, 2'b01, 1 ); // WAIT_HIGH (1)

  check( 8'd2, 2'b10, 0 ); // LOAD_LOW
  check( 8'd2, 2'b11, 0 ); // WAIT_LOW (0)
  check( 8'd2, 2'b11, 0 ); // WAIT_LOW (1)

  t.test_case_end();
endtask

//''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''''
// Add directed and random test cases (no xprop)
//''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

//------------------------------------------------------------------------
// main
//------------------------------------------------------------------------

initial begin
  t.test_bench_begin();

  if ((t.n <= 0) || (t.n == 1)) test_case_1_basic();

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Add calls to new directed and random test cases
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

  t.test_bench_end();
end

