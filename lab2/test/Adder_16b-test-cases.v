//========================================================================
// Adder_16b-test-cases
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
  input logic [15:0] in1_,
  input logic        cin_,
  input logic        cout_,
  input logic [15:0] sum_
);
  if ( !t.failed ) begin
    t.num_checks += 1;

    #1;

    in0 = in0_;
    in1 = in1_;
    cin = cin_;

    #8;

    if ( t.n != 0 )
      $display( "%3d: %b + %b + %b (%5d + %5d + %b) > %b %b (%5d)", t.cycles,
                in0, in1, cin, in0, in1, cin, cout, sum, sum );

    `ECE2300_CHECK_EQ( cout, cout_ );
    `ECE2300_CHECK_EQ( sum,  sum_  );

    #1;

  end
endtask

//------------------------------------------------------------------------
// test_case_1_basic
//------------------------------------------------------------------------

task test_case_1_basic();
  t.test_case_begin("test_case_1_basic");

  //       in0    in1 cin cout sum
  check(     0,     0, 0, 0,     0 );
  check(     1,     1, 0, 0,     2 );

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
  // Add calls to new test cases here
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

  t.test_bench_end();
end

