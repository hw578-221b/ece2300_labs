//========================================================================
// Multiplier_32x32b_RTL-test
//========================================================================

`include "ece2300/ece2300-test.v"
`include "lab4/Multiplier_32x32b_RTL.v"

module Top();

  //----------------------------------------------------------------------
  // Setup
  //----------------------------------------------------------------------

  TestUtils t();

  //----------------------------------------------------------------------
  // Instantiate design under test
  //----------------------------------------------------------------------

  logic [31:0] in0;
  logic [31:0] in1;
  logic [31:0] prod;

  Multiplier_32x32b_RTL dut
  (
    .in0  (in0),
    .in1  (in1),
    .prod (prod)
  );

  //----------------------------------------------------------------------
  // check
  //----------------------------------------------------------------------
  // We wait 1 tau, set the inputs, wait 8 tau, check the outputs, wait 1
  // tau. Each check will take a total of 10 tau.

  task check
  (
    input logic [31:0] in0_,
    input logic [31:0] in1_,
    input logic [31:0] prod_
  );
    if ( !t.failed ) begin
      t.num_checks += 1;

      #1;

      in0 = in0_;
      in1 = in1_;

      #8;

      if ( t.n != 0 ) begin
        $display( "%3d: %h * %h (%10d * %10d) > %h (%10d)", t.cycles,
                  in0, in1, in0, in1, prod, prod );
      end

      `ECE2300_CHECK_EQ( prod, prod_ );

      #1;

    end
  endtask

  //----------------------------------------------------------------------
  // test_case_1_basic
  //----------------------------------------------------------------------

  task test_case_1_basic();
    t.test_case_begin( "test_case_1_basic" );

    //     in0    in1    prod
    check( 32'd0, 32'd0, 32'd0 ); // 0 * 0 = 0
    check( 32'd1, 32'd0, 32'd0 ); // 1 * 0 = 0
    check( 32'd1, 32'd1, 32'd1 ); // 1 * 1 = 1
    check( 32'd1, 32'd2, 32'd2 ); // 1 * 2 = 2
    check( 32'd1, 32'd3, 32'd3 ); // 1 * 3 = 3

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_2_directed_zero
  //----------------------------------------------------------------------

  task test_case_2_directed_zero();
    t.test_case_begin( "test_case_2_directed_zero" );

    //     in0             in1             prod
    check( 32'd1234,       32'd0,          32'd0 );
    check( 32'd0,          32'd1234,       32'd0 );
    check( 32'd65535,      32'd0,          32'd0 );
    check( 32'd0,          32'd65535,      32'd0 );
    check( 32'd4294967295, 32'd0,          32'd0 );
    check( 32'd0,          32'd4294967295, 32'd0 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_3_directed_identity
  //----------------------------------------------------------------------

  task test_case_3_directed_identity();
    t.test_case_begin( "test_case_3_directed_identity" );

    //     in0             in1             prod
    check( 32'd1234,       32'd1,          32'd1234 );
    check( 32'd1,          32'd1234,       32'd1234 );
    check( 32'd65535,      32'd1,          32'd65535 );
    check( 32'd1,          32'd65535,      32'd65535 );
    check( 32'd4294967295, 32'd1,          32'd4294967295 );
    check( 32'd1,          32'd4294967295, 32'd4294967295 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_4_directed_small
  //----------------------------------------------------------------------

  task test_case_4_directed_small();
    t.test_case_begin( "test_case_4_directed_small" );

    //     in0       in1       prod
    check( 32'd1,    32'd2,    32'd2 );
    check( 32'd2,    32'd1,    32'd2 );
    check( 32'd1234, 32'd2,    32'd2468 );
    check( 32'd1,    32'd3,    32'd3 );
    check( 32'd1222, 32'd3,    32'd3666 );
    check( 32'd1234, 32'd3,    32'd3702 );
    check( 32'd3,    32'd1234, 32'd3702 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_5_directed_upper_bits
  //----------------------------------------------------------------------

  task test_case_5_directed_upper_bits();
    t.test_case_begin( "test_case_5_directed_upper_bits" );

    //     in0             in1       prod
    check( 32'd65535,      32'd2,    32'd131070 );
    check( 32'd65535,      32'd3,    32'd196605 );
    check( 32'd65536,      32'd1,    32'd65536 );
    check( 32'd65536,      32'd2,    32'd131072 );
    check( 32'd1048576,    32'd4,    32'd4194304 );
    check( 32'd2147483648, 32'd1,    32'd2147483648 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_6_directed_overflow
  //----------------------------------------------------------------------

  task test_case_6_directed_overflow();
    t.test_case_begin( "test_case_6_directed_overflow" );

    //     in0             in1             prod
    check( 32'd4294967295, 32'd2,          32'd4294967294 );
    check( 32'd4294967295, 32'd3,          32'd4294967293 );
    check( 32'd4294967295, 32'd4294967295, 32'd1 );
    check( 32'd2147483648, 32'd2,          32'd0 );
    check( 32'd65536,      32'd65536,      32'd0 );
    check( 32'd4294967294, 32'd2,          32'd4294967292 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_7_directed_cross_products
  //----------------------------------------------------------------------

  task test_case_7_directed_cross_products();
    t.test_case_begin( "test_case_7_directed_cross_products" );

    //     in0        in1        prod
    check( 32'd65535, 32'd65535, 32'd4294836225 );
    check( 32'd65536, 32'd65535, 32'd4294901760 );
    check( 32'd65535, 32'd65536, 32'd4294901760 );
    check( 32'd65537, 32'd65537, 32'd131073 );
    check( 32'd65535, 32'd65537, 32'd4294967295 );
    check( 32'd65537, 32'd65535, 32'd4294967295 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_8_random
  //----------------------------------------------------------------------

  task test_case_8_random();
    logic [31:0] rand_in0, rand_in1, rand_prod;

    t.test_case_begin( "test_case_8_random" );

    for(int i=0; i<100; i++) begin
      rand_in0 = 32'($urandom(t.seed));
      rand_in1 = 32'($urandom(t.seed));
      rand_prod = rand_in0 * rand_in1;

      check( rand_in0, rand_in1, rand_prod );
    end

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_9_xprop
  //----------------------------------------------------------------------

  task test_case_9_xprop();
    t.test_case_begin( "test_case_9_xprop" );

    //     in0    in1    prod
    check( 32'bx, 32'bx, 32'bx );

    t.test_case_end();
  endtask

  //------------------------------------------------------------------------
  // main
  //------------------------------------------------------------------------

  initial begin
    t.test_bench_begin();

    if ((t.n <= 0) || (t.n == 1)) test_case_1_basic();
    if ((t.n <= 0) || (t.n == 2)) test_case_2_directed_zero();
    if ((t.n <= 0) || (t.n == 3)) test_case_3_directed_identity();
    if ((t.n <= 0) || (t.n == 4)) test_case_4_directed_small();
    if ((t.n <= 0) || (t.n == 5)) test_case_5_directed_upper_bits();
    if ((t.n <= 0) || (t.n == 6)) test_case_6_directed_overflow();
    if ((t.n <= 0) || (t.n == 7)) test_case_7_directed_cross_products();
    if ((t.n <= 0) || (t.n == 8)) test_case_8_random();
    if ((t.n <= 0) || (t.n == 9)) test_case_9_xprop();

    t.test_bench_end();
  end

endmodule
