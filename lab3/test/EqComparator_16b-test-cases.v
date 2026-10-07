//========================================================================
// EqComparator_16b-test-cases
//========================================================================
// This file is meant to be included in a test bench.

//----------------------------------------------------------------------
// check
//----------------------------------------------------------------------
// We wait 1 tau, set the inputs, wait 8 tau, check the outputs, wait 1
// tau. Each check will take a total of 10 tau.

task check
(
  input logic [15:0] in0_,
  input logic [15:0] in1_,
  input logic        eq_
);
  if ( !t.failed ) begin
    t.num_checks += 1;

    #1;

    in0 = in0_;
    in1 = in1_;

    #8;

    if ( t.n != 0 )
      $display( "%3d: %h == %h (%10d == %10d) > %b", t.cycles,
                in0, in1, in0, in1, eq );

    `ECE2300_CHECK_EQ( eq, eq_ );

    #1;

  end
endtask

//----------------------------------------------------------------------
// test_case_1_basic
//----------------------------------------------------------------------

task test_case_1_basic();
  t.test_case_begin( "test_case_1_basic" );

  //     in0       in1        eq
  check( 16'd0,    16'd0,     1 );
  check( 16'd0,    16'd1,     0 );
  check( 16'd1,    16'd0,     0 );
  check( 16'd1,    16'd1,     1 );

  t.test_case_end();
endtask

//----------------------------------------------------------------------
// test_case_2_directed
//----------------------------------------------------------------------

task test_case_2_directed();
  t.test_case_begin( "test_case_2_directed" );

  check( 16'h0, 16'hffff, 0 );
  check( 16'hffff, 16'hffff, 1 );
  check( 16'h1234, 16'h1235, 0 );
  check( 16'hedca, 16'hedca, 1 );

  t.test_case_end();
endtask

//----------------------------------------------------------------------
// test_case_3_random
//----------------------------------------------------------------------

task test_case_3_random();
  integer i;
  logic [15:0] in0, in1;
  logic eq;

  t.test_case_begin( "test_case_3_random" );
  
  for (i=0; i<50; i=i+1) begin
    in0 = 16'($urandom(t.seed));
    in1 = 16'($urandom(t.seed));

    if(in0 == in1)
      eq = 1;
    else
      eq = 0;
      
    check( in0, in1, eq );
  end

  t.test_case_end();
endtask

//----------------------------------------------------------------------
// test_case_4_xprop
//----------------------------------------------------------------------

task test_case_4_xprop();
  t.test_case_begin( "test_case_4_xprop" );

  check( 16'bx, 16'bx, 1'bx );

  t.test_case_end();
endtask


//----------------------------------------------------------------------
// main
//----------------------------------------------------------------------

initial begin
  t.test_bench_begin();

  if ((t.n <= 0) || (t.n == 1)) test_case_1_basic();
  if ((t.n <= 0) || (t.n == 2)) test_case_2_directed();
  if ((t.n <= 0) || (t.n == 3)) test_case_3_random();
  if ((t.n <= 0) || (t.n == 4)) test_case_4_xprop();

  t.test_bench_end();
end

