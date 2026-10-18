//========================================================================
// ClockDiv_RTL-test
//========================================================================

`include "ece2300/ece2300-test.v"
`include "lab3/ClockDiv_RTL.v"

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

  //----------------------------------------------------------------------
  // Instantiate design under test
  //----------------------------------------------------------------------

  logic       init;
  logic       clk_out;
  logic [3:0] divide_sel;

  ClockDiv_RTL dut
  (
    .init       (init),
    .clk_in     (clk),
    .divide_sel (divide_sel),
    .clk_out    (clk_out)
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
    input logic       init_,
    input logic [3:0] divide_sel_,
    input logic       clk_out_
  );
    if ( !t.failed ) begin
      t.num_checks += 1;

      init       = init_;
      divide_sel = divide_sel_;

      #8;

      if ( t.n != 0 )
        $display( "%3d: %b %b > %b", t.cycles, init, rst, clk_out );

      `ECE2300_CHECK_EQ( clk_out, clk_out_ );

      #2;

    end
  endtask

  //----------------------------------------------------------------------
  // test_case_1_divide2
  //----------------------------------------------------------------------

  task test_case_1_divide2();
    t.test_case_begin( "test_case_1_divide2" );

    // initialize clock divider
    check( 1,  0,  1'b? );
    check( 1,  0,  1'b? );

    //     ini div clk_out
    check( 0,  0,  0 );
    check( 0,  0,  1 );
    check( 0,  0,  0 );
    check( 0,  0,  1 );
    check( 0,  0,  0 );
    check( 0,  0,  1 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_2_divide4
  //----------------------------------------------------------------------

  task test_case_2_divide4();
    t.test_case_begin( "test_case_2_divide4" );

    // initialize clock divider
    check( 1,  1,  1'b? );
    check( 1,  1,  1'b? );

    //     ini div clk_out
    check( 0,  1,  0 );
    check( 0,  1,  0 );
    check( 0,  1,  1 );
    check( 0,  1,  1 );
    check( 0,  1,  0 );
    check( 0,  1,  0 );
    check( 0,  1,  1 );
    check( 0,  1,  1 );
    check( 0,  1,  0 );
    check( 0,  1,  0 );
    check( 0,  1,  1 );
    check( 0,  1,  1 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_3_divide8
  //----------------------------------------------------------------------

  task test_case_3_divide8();
    t.test_case_begin( "test_case_3_divide8" );

    // initialize clock divider
    check( 1, 2, 1'b? );
    check( 1, 2, 1'b? );

    for ( int i = 0; i < 3; i = i + 1 ) begin
      for ( int i = 0; i < 4; i = i + 1 )
        check( 0, 2, 0 );
      for ( int i = 0; i < 4; i = i + 1 )
        check( 0, 2, 1 );
    end

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_4_divide16
  //----------------------------------------------------------------------

  task test_case_4_divide16();
    t.test_case_begin( "test_case_4_divide16" );

    // initialize clock divider
    check( 1, 3, 1'b? );
    check( 1, 3, 0 );

    for ( int period = 0; period < 2; period = period+1 ) begin
      for ( int i = 0; i < 8; i = i+1 ) begin
        check( 0, 3, 0 );
      end
      for ( int i = 0; i < 8; i = i+1 ) begin
        check( 0, 3, 1 );
      end
    end

    check( 0, 3, 0 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_5_divide1024
  //----------------------------------------------------------------------

  task test_case_5_divide1024();
    t.test_case_begin( "test_case_5_divide1024" );

    // initialize clock divider
    check( 1, 9, 1'b? );
    check( 1, 9, 1'b? );

    for ( int i = 0; i < 3; i = i + 1 ) begin
      for ( int i = 0; i < 512; i = i + 1 )
        check( 0, 9, 0 );
      for ( int i = 0; i < 512; i = i + 1 )
        check( 0, 9, 1 );
    end

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // main
  //----------------------------------------------------------------------

  initial begin
    t.test_bench_begin();

    if ((t.n <= 0) || (t.n == 1)) test_case_1_divide2();
    if ((t.n <= 0) || (t.n == 2)) test_case_2_divide4();
    if ((t.n <= 0) || (t.n == 3)) test_case_3_divide8();
    if ((t.n <= 0) || (t.n == 4)) test_case_4_divide16();
    if ((t.n <= 0) || (t.n == 5)) test_case_5_divide1024();

    t.test_bench_end();
  end

endmodule
