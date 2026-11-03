//========================================================================
// Synchronizer_RTL-test
//========================================================================

`include "ece2300/ece2300-misc.v"
`include "ece2300/ece2300-test.v"
`include "lab4/Synchronizer_RTL.v"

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

  `ECE2300_UNUSED( rst );

  //----------------------------------------------------------------------
  // Instantiate design under test
  //----------------------------------------------------------------------

  logic d;
  logic q;

  Synchronizer_RTL dut
  (
    .clk (clk),
    .d   (d),
    .q   (q)
  );

  //----------------------------------------------------------------------
  // check
  //----------------------------------------------------------------------
  // The ECE 2300 test framework adds a 1 tau delay with respect to the
  // rising clock edge at the very beginning of the test bench. So if we
  // immediately set the inputs this will take effect 1 tau after the
  // clock edge. Then we wait 8 tau, check the outputs, and wait 2 tau
  // which means the next check will again start 1 tau after the rising
  // clock edge.

  task check
  (
    input logic d_,
    input logic q_
  );
    if ( !t.failed ) begin
      t.num_checks += 1;

      d = d_;

      #8;

      if ( t.n != 0 )
        $display( "%3d: %b > > %b", t.cycles, d, q );

      `ECE2300_CHECK_EQ( q, q_ );

      #2;

    end
  endtask

  //----------------------------------------------------------------------
  // test_case_1_basic
  //----------------------------------------------------------------------

  task test_case_1_basic();
    t.test_case_begin( "test_case_1_basic" );

    //     d  q
    check( 0, 1'b? ); // output undefined
    check( 0, 1'b? ); // output undefined
    check( 0, 0 );
    check( 0, 0 );

    t.test_case_end();
  endtask

  task test_case_2_slow_change();
    t.test_case_begin( "test_case_2_slow_change" );

    //     d  q
    check( 0, 1'b? ); // output undefined
    check( 0, 1'b? ); // output undefined
    check( 1, 0 );
    check( 1, 1'b0 );
    check( 1, 1'b1 );
    check( 1, 1'b1 );
    check( 0, 1'b1 );
    check( 0, 1'b1 );
    check( 0, 1'b0 );

    t.test_case_end();
  endtask

  task test_case_3_fast_change();
    t.test_case_begin( "test_case_3_fast_change" );

    //     d  q
    check( 0, 1'b? ); // output undefined
    check( 0, 1'b? ); // output undefined
    check( 1, 1'b0 );
    check( 0, 1'b0 );
    check( 0, 1'b1 );

    check( 1, 1'b0 );
    check( 0, 1'b0 );
    check( 0, 1'b1 );
    check( 0, 1'b0 );
    check( 0, 1'b0 );

    t.test_case_end();
  endtask

  task test_case_4_random();
    logic curr_value, prev_value, prev_prev_value;
    int i;

    t.test_case_begin( "test_case_4_random" );

    //     d  q
    check( 0, 1'b? ); // output undefined
    check( 0, 1'b? ); // output undefined

    prev_prev_value = 0;
    prev_value = 0;
    
    for(i=0; i<50; i=i+1) begin
      curr_value = 1'($urandom(t.seed));
      check( curr_value, prev_prev_value);
      prev_prev_value = prev_value;
      prev_value = curr_value;
    end

    t.test_case_end();
  endtask

  task test_case_5_xprop();
    t.test_case_begin( "test_case_5_xprop" );

    //     d  q
    check( 'x, 1'b? ); // output undefined
    check( 'x, 1'b? ); // output undefined
    check( 'x, 'x );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // main
  //----------------------------------------------------------------------

  initial begin
    t.test_bench_begin();

    if ((t.n <= 0) || (t.n == 1)) test_case_1_basic();
    if ((t.n <= 0) || (t.n == 2)) test_case_2_slow_change();
    if ((t.n <= 0) || (t.n == 3)) test_case_3_fast_change();
    if ((t.n <= 0) || (t.n == 4)) test_case_4_random();
    if ((t.n <= 0) || (t.n == 5)) test_case_5_xprop();

    t.test_bench_end();
  end

endmodule
