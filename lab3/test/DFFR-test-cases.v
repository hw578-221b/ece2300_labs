//========================================================================
// DFFR-test-cases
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
  input logic rst_,
  input logic d_,
  input logic q_
);
  if ( !t.failed ) begin
    t.num_checks += 1;

    clk = clk_;

    #1;

    rst = rst_;
    d   = d_;

    #8;

    if ( t.n != 0 )
      $display( "%3d: %b %b %b > %b", t.cycles, clk, rst, d, q );

    `ECE2300_CHECK_EQ( q, q_ );

    #1;

  end
endtask

//------------------------------------------------------------------------
// test_case_1_basic
//------------------------------------------------------------------------

task test_case_1_basic();
  t.test_case_begin( "test_case_1_basic" );

  //    clk rs d  q
  check( 0, 1, 0, 1'b? ); // output undefined
  check( 1, 1, 0, 0 );
  check( 0, 0, 0, 0 );
  check( 1, 0, 0, 0 );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_2_directed_reset
//------------------------------------------------------------------------

task test_case_2_directed_reset();
  t.test_case_begin( "test_case_2_directed_reset" );

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Add checks for reset
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // We provide you the following template, simply replace 'x with
  // the correct value for q for every check

  //    clk rs d  q
  check( 0, 1, 0, 1'b? ); // output undefined

  // ---- rising clock edge here ----

  //    clk rs d  q
  check( 1, 1, 0, 'x );
  check( 1, 1, 1, 'x );
  check( 0, 1, 0, 'x );
  check( 0, 1, 1, 'x );

  // ---- rising clock edge here ----

  //    clk rs d  q
  check( 1, 0, 0, 'x );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_3_directed
//------------------------------------------------------------------------

task test_case_3_directed();
  t.test_case_begin( "test_case_3_directed" );

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Add checks for directed test
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // We provide you the following template, simply replace 'x with
  // the correct value for q for every check

  //    clk rs d  q
  check( 0, 1, 0, 1'b? ); // output undefined

  // ---- rising clock edge here ----

  //    clk rs d  q
  check( 1, 0, 0, 'x );
  check( 1, 0, 1, 'x );
  check( 0, 0, 0, 'x );
  check( 0, 0, 1, 'x );

  // ---- rising clock edge here ----

  //    clk rs d  q
  check( 1, 0, 0, 'x );
  check( 1, 0, 1, 'x );
  check( 0, 0, 0, 'x );
  check( 0, 0, 1, 'x );
  check( 0, 0, 0, 'x );

  // ---- rising clock edge here ----

  check( 1, 0, 0, 'x ); // return to original state

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_4_xprop
//------------------------------------------------------------------------
// Sequential xprop testing can assume clock is never X. Note that using
// 1'b? as the output is not the same as using 'x. Using 1'b? means the
// output is undefined: the check will pass if the output is 0, 1, or X.
// Using 'x means the output _must_ be 'x.

task test_case_4_xprop();
  t.test_case_begin( "test_case_4_xprop" );

  //    clk rst  d   q
  check( 0, 'x, 'x, 1'b? ); // output undefined
  check( 1, 'x, 'x, 'x );
  check( 0, 'x, 'x, 'x );
  check( 1, 'x, 'x, 'x );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// main
//------------------------------------------------------------------------

initial begin
  t.test_bench_begin();

  if ((t.n <= 0) || (t.n == 1)) test_case_1_basic();
  if ((t.n <= 0) || (t.n == 2)) test_case_2_directed_reset();
  if ((t.n <= 0) || (t.n == 3)) test_case_3_directed();
  if ((t.n <= 0) || (t.n == 4)) test_case_4_xprop();

  t.test_bench_end();
end
