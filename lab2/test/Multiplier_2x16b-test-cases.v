//========================================================================
// Multiplier_2x16b-test-cases
//========================================================================
// This file is meant to be included in a test bench.

//------------------------------------------------------------------------
// check
//------------------------------------------------------------------------
// We set the inputs, wait 8 tau, check the outputs, wait 2 tau. Each
// check will take a total of 10 tau.

task check
(
  input logic [15:0] in0_,
  input logic  [1:0] in1_,
  input logic [15:0] prod_
);
  if ( !t.failed ) begin
      t.num_checks += 1;

    #1;

    in0 = in0_;
    in1 = in1_;

    #8;

    if ( t.n != 0 )
      $display( "%3d: %b * %b (%5d * %d) > %b (%5d)", t.cycles,
                in0, in1, in0, in1, prod, prod );

    `ECE2300_CHECK_EQ( prod, prod_ );

    #1;

  end
endtask

//------------------------------------------------------------------------
// test_case_1_basic
//------------------------------------------------------------------------

task test_case_1_basic();
  t.test_case_begin( "test_case_1_basic" );

    //     in0 in1 prod
    check(   0,  0,   0 );
    check(   0,  1,   0 );

  t.test_case_end();
endtask

//''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''''
// Add directed, random, xprop test cases
//''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

//------------------------------------------------------------------------
// main
//------------------------------------------------------------------------

initial begin
  t.test_bench_begin();

  if ((t.n <= 0) || (t.n == 1)) test_case_1_basic();

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Add calls to new directed and random test cases here
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

  t.test_bench_end();
end
