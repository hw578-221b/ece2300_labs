//========================================================================
// ShiftRegister_8b_RTL-test
//========================================================================

`include "ece2300/ece2300-test.v"
`include "lab4/ShiftRegister_8b_RTL.v"

module Top();

  //----------------------------------------------------------------------
  // Setup
  //----------------------------------------------------------------------

  logic clk;
  logic rst_implicit;

  TestUtilsClkRst t
  (
    .clk (clk),
    .rst (rst_implicit)
  );

  //----------------------------------------------------------------------
  // Instantiate design under test
  //----------------------------------------------------------------------

  logic       rst;
  logic       en;
  logic       sin;
  logic       sout;
  logic [7:0] pout;

  ShiftRegister_8b_RTL dut
  (
    .clk  (clk),
    .rst  (rst),
    .en   (en),
    .sin  (sin),
    .sout (sout),
    .pout (pout)
  );

  // We have two ways to reset the design under test: (1) the ECE 2300
  // testing framework will automatically reset the design under test
  // before each test case using the rst_implicit signal; and (2) our
  // test cases can also explicitly reset the design under test to enable
  // directed test cases for reset using the rst_explicit signal. So the
  // actual reset used for the design under test is just the OR of these
  // two signals.

  logic rst_explicit;
  assign rst = rst_implicit | rst_explicit;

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
    input logic       rst_,
    input logic       en_,
    input logic       sin_,
    input logic       sout_,
    input logic [7:0] pout_
  );
    if ( !t.failed ) begin
      t.num_checks += 1;

      rst_explicit = rst_;
      en  = en_;
      sin = sin_;

      #8;

      if ( t.n != 0 )
        $display( "%3d: %b %b %b > %b %b", t.cycles, rst, en, sin, sout, pout );

      `ECE2300_CHECK_EQ( sout, sout_ );
      `ECE2300_CHECK_EQ( pout, pout_ );

      #2;

    end
  endtask

  //----------------------------------------------------------------------
  // test_case_1_basic
  //----------------------------------------------------------------------

  task test_case_1_basic();
    t.test_case_begin( "test_case_1_basic" );

    //     rst en sin sout pout
    check( 0,  0, 0,  0,   8'b0000_0000 );
    check( 0,  1, 1,  0,   8'b0000_0000 );
    check( 0,  0, 1,  0,   8'b0000_0001 );
    check( 0,  1, 0,  0,   8'b0000_0001 );
    check( 0,  1, 1,  0,   8'b0000_0010 );
    check( 0,  1, 0,  0,   8'b0000_0101 );
    check( 0,  1, 0,  0,   8'b0000_1010 );
    check( 0,  1, 1,  0,   8'b0001_0100 );
    check( 0,  1, 1,  0,   8'b0010_1001 );
    check( 0,  0, 0,  0,   8'b0101_0011 );

    t.test_case_end();
  endtask

  task test_case_2_no_enable();
    t.test_case_begin( "test_case_2_no_enable" );

    //     rst en sin sout pout
    check( 0,  0, 0,  0,   8'b0000_0000 );
    check( 0,  0, 1,  0,   8'b0000_0000 );
    check( 0,  0, 1,  0,   8'b0000_0000 );
    check( 0,  0, 0,  0,   8'b0000_0000 );
    check( 0,  0, 1,  0,   8'b0000_0000 );
    check( 0,  0, 0,  0,   8'b0000_0000 );
    check( 0,  0, 0,  0,   8'b0000_0000 );
    check( 0,  0, 1,  0,   8'b0000_0000 );
    check( 0,  0, 1,  0,   8'b0000_0000 );
    check( 0,  0, 0,  0,   8'b0000_0000 );

    t.test_case_end();
  endtask

  task test_case_3_half_enable();
    t.test_case_begin( "test_case_3_half_enable" );

    //     rst en sin sout pout
    check( 0,  0, 0,  0,   8'b0000_0000 );
    check( 0,  0, 1,  0,   8'b0000_0000 );
    check( 0,  0, 1,  0,   8'b0000_0000 );
    check( 0,  0, 0,  0,   8'b0000_0000 );
    check( 0,  0, 1,  0,   8'b0000_0000 );
    check( 0,  1, 1,  0,   8'b0000_0000 );
    check( 0,  1, 1,  0,   8'b0000_0001 );
    check( 0,  1, 0,  0,   8'b0000_0011 );
    check( 0,  1, 0,  0,   8'b0000_0110 );
    check( 0,  1, 1,  0,   8'b0000_1100 );
    check( 0,  0, 0,  0,   8'b0001_1001 );

    t.test_case_end();
  endtask

  task test_case_4_alt_enable();
    t.test_case_begin( "test_case_4_alt_enable" );

    //     rst en sin sout pout
    check( 0,  0, 0,  0,   8'b0000_0000 );
    check( 0,  1, 1,  0,   8'b0000_0000 );
    check( 0,  0, 1,  0,   8'b0000_0001 );
    check( 0,  1, 0,  0,   8'b0000_0001 );
    check( 0,  0, 1,  0,   8'b0000_0010 );
    check( 0,  1, 1,  0,   8'b0000_0010 );
    check( 0,  0, 1,  0,   8'b0000_0101 );
    check( 0,  1, 0,  0,   8'b0000_0101 );
    check( 0,  0, 0,  0,   8'b0000_1010 );
    check( 0,  1, 1,  0,   8'b0000_1010 );
    check( 0,  0, 0,  0,   8'b0001_0101 );

    t.test_case_end();
  endtask

  task test_case_5_random();
    logic [7:0] pout, pout_next;
    logic enable, sin;
    int i;

    t.test_case_begin( "test_case_5_random" );
    pout = 8'b0;
    pout_next = 8'b0;

    for (i=0; i<50; i=i+1) begin
      pout = pout_next;
      enable = 1'($urandom(t.seed));
      sin = 1'($urandom(t.seed));
      if(enable == 1'b1)
        pout_next = {pout[6:0], sin};
      else
        pout_next = pout;
      //     rst en      sin  sout     pout
      check( 0,  enable, sin, pout[7], pout);
    end

    t.test_case_end();
  endtask

  task test_case_6_xprop();
    t.test_case_begin( "test_case_6_xprop" );

    //     rst  en sin  sout pout
    check( 'x, 'x, 'x,   0,  8'b0 );
    check( 'x, 'x, 'x,  'x,  'x );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // main
  //----------------------------------------------------------------------

  initial begin
    t.test_bench_begin();

    if ((t.n <= 0) || (t.n == 1)) test_case_1_basic();
    if ((t.n <= 0) || (t.n == 2)) test_case_2_no_enable();
    if ((t.n <= 0) || (t.n == 3)) test_case_3_half_enable();
    if ((t.n <= 0) || (t.n == 4)) test_case_4_alt_enable();
    if ((t.n <= 0) || (t.n == 5)) test_case_5_random();
    if ((t.n <= 0) || (t.n == 6)) test_case_6_xprop();

    t.test_bench_end();
  end

endmodule
