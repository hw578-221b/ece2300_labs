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

    //     in0  in1  prod
    check( 0,   0,   0 );
    check( 0,   1,   0 );

  t.test_case_end();
endtask

//----------------------------------------------------------------------
// test_case_2_directed
//----------------------------------------------------------------------

task test_case_2_directed();
  t.test_case_begin( "test_case_2_directed" );

  //     in0       in1  prod
    check( 1,        0,   0  );
    check( 0,        1,   0  );
    check( 1234,     0,   0  );
    check( 1234,     1,   1234 );

    check( 1,        2,   2  );
    check( 0,        2,   0  );
    check( 1234,     2,   2468 );

    check( 1,        3,   3  );
    check( 0,        3,   0  );
    check( 1222,     3,   3666 );

    check( 16'hFFFF, 0,   0       );
    check( 16'hFFFF, 1,   16'hFFFF);
    check( 16'hFFFF, 2,   16'hFFFE);
    check( 16'hFFFF, 3,   16'hFFFD);

  t.test_case_end();
endtask

//----------------------------------------------------------------------
// test_case_3_random
//----------------------------------------------------------------------

task test_case_3_random();
  logic [15:0] rand_in0, rand_prod;
  logic [1:0] rand_in1;

  t.test_case_begin( "test_case_3_random" );

    for(int i=0; i<100; i++) begin
      rand_in0 = 16'($urandom(t.seed));
      rand_in1 = 2'($urandom(t.seed));
      rand_prod = rand_in0 * rand_in1;

      check( rand_in0, rand_in1, rand_prod ); 
    end

  t.test_case_end();
endtask

  //----------------------------------------------------------------------
  // test_case_4_xprop
  //----------------------------------------------------------------------

task test_case_4_xprop();
  t.test_case_begin( "test_case_4_xprop" );
    
    //     in0    in1   prod
    check( 16'bx, 2'bx, 16'bx  );

  t.test_case_end();
endtask


//------------------------------------------------------------------------
// main
//------------------------------------------------------------------------

initial begin
  t.test_bench_begin();

  if ((t.n <= 0) || (t.n == 1)) test_case_1_basic();
  if ((t.n <= 0) || (t.n == 2)) test_case_2_directed();
  if ((t.n <= 0) || (t.n == 3)) test_case_3_random();
  if ((t.n <= 0) || (t.n == 4)) test_case_4_xprop();

  t.test_bench_end();
end
