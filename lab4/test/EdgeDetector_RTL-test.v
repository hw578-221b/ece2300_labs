//========================================================================
// EdgeDetector_RTL-test
//========================================================================

`include "ece2300/ece2300-misc.v"
`include "ece2300/ece2300-test.v"
`include "lab4/EdgeDetector_RTL.v"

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
  logic pos_edge;

  EdgeDetector_RTL dut
  (
    .clk      (clk),
    .d        (d),
    .pos_edge (pos_edge)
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
    input logic pos_edge_
  );
    if ( !t.failed ) begin
      t.num_checks += 1;

      d = d_;

      #8;

      if ( t.n != 0 )
        $display( "%3d: %b | %b", t.cycles, d, pos_edge );

      `ECE2300_CHECK_EQ( pos_edge, pos_edge_ );

      #2;

    end
  endtask

  //----------------------------------------------------------------------
  // test_case_1_basic
  //----------------------------------------------------------------------

  task test_case_1_basic();
    t.test_case_begin( "test_case_1_basic" );

    //     d  pos_edge
    check( 0, 1'b? ); // output undefined
    check( 0, 0 );
    check( 0, 0 );

    t.test_case_end();
  endtask

  task test_case_2_directed();
    t.test_case_begin( "test_case_2_directed" );

    //     d  pos_edge
    check( 0, 1'b? ); // output undefined
    check( 0, 0 );
    check( 1, 1 );
    check( 1, 0 );
    check( 0, 0 );
    check( 0, 0 );
    check( 1, 1 );
    check( 1, 0 );
    check( 1, 0 );
    check( 1, 0 );
    check( 0, 0 );

    t.test_case_end();
  endtask

  task test_case_3_random();
    logic curr_value, prev_value;
    int i;

    t.test_case_begin( "test_case_3_random" );

    //     d  pos_edge
    check( 0, 1'b? ); // output undefined

    prev_value = 0;
    
    for(i=0; i<50; i++) begin
      curr_value = 1'($urandom(t.seed));
      if(!prev_value && curr_value)
        check( curr_value, 1'b1 );
      else
        check( curr_value, 1'b0 );
      prev_value = curr_value;
    end

    t.test_case_end();
  endtask

  task test_case_4_xprop();
    t.test_case_begin( "test_case_4_xprop" );

    //     d  pos_edge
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
    if ((t.n <= 0) || (t.n == 2)) test_case_2_directed();
    if ((t.n <= 0) || (t.n == 3)) test_case_3_random();
    if ((t.n <= 0) || (t.n == 4)) test_case_4_xprop();

    t.test_bench_end();
  end

endmodule
