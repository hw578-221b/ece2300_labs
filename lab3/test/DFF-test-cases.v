//========================================================================
// DFF-test-cases
//========================================================================
// This file is meant to be included in a test bench.

//------------------------------------------------------------------------
// check
//------------------------------------------------------------------------
// We set the clock, wait 1 tau, set inputs, wait 8 tau, check the
// outputs, wait 1 tau. Each check will take a total of 10 tau. The
// reason we have to set the clock first, then wait, then set the inputs
// is because in for an RTL implementation we need to avoid a race
// between writing the clock and the data.

task check
(
  input logic clk_,
  input logic d_,
  input logic q_
);
  if ( !t.failed ) begin
    t.num_checks += 1;

    clk = clk_;

    #1;

    d = d_;

    #8;

    if ( t.n != 0 )
      $display( "%3d: %b %b > %b", t.cycles, clk, d, q );

    `ECE2300_CHECK_EQ( q, q_ );

    #1;

  end
endtask

//------------------------------------------------------------------------
// test_case_1_basic
//------------------------------------------------------------------------

task test_case_1_basic();
  t.test_case_begin( "test_case_1_basic" );

  //    clk d  q
  check( 0, 0, 1'b? ); // output undefined
  check( 1, 0, 0 );
  check( 0, 0, 0 );
  check( 1, 0, 0 );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_2_exhaustive
//------------------------------------------------------------------------

task test_case_2_exhaustive();
  t.test_case_begin( "test_case_2_exhaustive" );

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Add checks for exhaustive testing
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // Check all possible inputs and states. Exhaustive testing for
  // sequential logic is more complicated than for combinational logic.
  // We need to treat the clock as another input, so we need four
  // checks to try all possible values of d when clk is high and when
  // clk is low. We need to do these four checks twice, first when the
  // DFF is storing a zero and again when the DFF is storing a one.
  // Then we need to final checks to make sure we can return to the
  // original state.
  //
  // The following template will exhaustively test the DFF. You just
  // need to replace every 'x with what the expected output is for that
  // check.

  //    clk d  q
  check( 0, 0, 1'b? ); // output undefined

  // ---- rising clock edge here ----

  //    clk d  q
  check( 1, 0, 'x );
  check( 1, 1, 'x );
  check( 0, 0, 'x );
  check( 0, 1, 'x );

  // ---- rising clock edge here ----

  //    clk d  q
  check( 1, 0, 'x );
  check( 1, 1, 'x );
  check( 0, 0, 'x );
  check( 0, 1, 'x );
  check( 0, 0, 'x );

  // ---- rising clock edge here ----

  //    clk d  q
  check( 1, 0, 'x );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_3_xprop
//------------------------------------------------------------------------
// Sequential xprop testing can assume clock is never X. Note that using
// 1'b? as the output is not the same as using 'x. Using 1'b? means the
// output is undefined: the check will pass if the output is 0, 1, or X.
// Using 'x means the output _must_ be 'x.

task test_case_3_xprop();
  t.test_case_begin( "test_case_3_xprop" );

  //    clk  d   q
  check( 0, 'x, 1'b? ); // output undefined
  check( 1, 'x, 'x );
  check( 0, 'x, 'x );
  check( 1, 'x, 'x );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// main
//------------------------------------------------------------------------

initial begin
  t.test_bench_begin();

  if ((t.n <= 0) || (t.n == 1)) test_case_1_basic();
  if ((t.n <= 0) || (t.n == 2)) test_case_2_exhaustive();
  if ((t.n <= 0) || (t.n == 3)) test_case_3_xprop();

  t.test_bench_end();
end
