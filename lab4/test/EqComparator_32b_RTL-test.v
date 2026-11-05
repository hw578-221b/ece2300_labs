//========================================================================
// EqComparator_32b_RTL-test
//========================================================================

`include "ece2300/ece2300-test.v"
`include "lab4/EqComparator_32b_RTL.v"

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
  logic        eq;

  EqComparator_32b_RTL dut
  (
    .in0 (in0),
    .in1 (in1),
    .eq  (eq)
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

    //     in0    in1    eq
    check( 32'd0, 32'd0, 1 );
    check( 32'd0, 32'd1, 0 );
    check( 32'd1, 32'd0, 0 );
    check( 32'd1, 32'd1, 1 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_2_directed_extremes
  //----------------------------------------------------------------------

  task test_case_2_directed_extremes();
    t.test_case_begin( "test_case_2_directed_extremes" );

    //     in0           in1           eq
    check( 32'h00000000, 32'hffffffff, 0 );
    check( 32'hffffffff, 32'hffffffff, 1 );
    check( 32'h12345678, 32'h12345679, 0 );
    check( 32'hedcba987, 32'hedcba987, 1 );
    check( 32'h80000000, 32'h00000000, 0 );
    check( 32'h7fffffff, 32'h7fffffff, 1 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_3_directed_upper_half
  //----------------------------------------------------------------------

  task test_case_3_directed_upper_half();
    t.test_case_begin( "test_case_3_directed_upper_half" );

    //     in0           in1           eq
    check( 32'h00011234, 32'h00021234, 0 );
    check( 32'h12340000, 32'h12350000, 0 );
    check( 32'hffff0000, 32'h00000000, 0 );
    check( 32'habcd1234, 32'habcd1234, 1 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_4_directed_lower_half
  //----------------------------------------------------------------------

  task test_case_4_directed_lower_half();
    t.test_case_begin( "test_case_4_directed_lower_half" );

    //     in0           in1           eq
    check( 32'h12340000, 32'h12340001, 0 );
    check( 32'hffff0000, 32'hffff0001, 0 );
    check( 32'habcd1234, 32'habcd5678, 0 );
    check( 32'h0000ffff, 32'h0000ffff, 1 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_5_directed_bit_patterns
  //----------------------------------------------------------------------

  task test_case_5_directed_bit_patterns();
    t.test_case_begin( "test_case_5_directed_bit_patterns" );

    //     in0           in1           eq
    check( 32'haaaaaaaa, 32'h55555555, 0 );
    check( 32'haaaaaaaa, 32'haaaaaaaa, 1 );
    check( 32'h55555555, 32'h55555555, 1 );
    check( 32'h80000000, 32'h80000001, 0 );
    check( 32'h00000001, 32'h80000001, 0 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_6_random
  //----------------------------------------------------------------------

  task test_case_6_random();
    integer i;
    logic [31:0] in0, in1;
    logic eq;

    t.test_case_begin( "test_case_6_random" );

    for (i=0; i<50; i=i+1) begin
      in0 = 32'($urandom(t.seed));
      in1 = 32'($urandom(t.seed));

      // Force equal inputs periodically
      if (i % 4 == 0)
        in1 = in0;

      if (in0 == in1)
        eq = 1;
      else
        eq = 0;

      check( in0, in1, eq );
    end

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_7_xprop
  //----------------------------------------------------------------------

  task test_case_7_xprop();
    t.test_case_begin( "test_case_7_xprop" );

    //     in0           in1           eq
    check( 32'bx,        32'bx,        1'bx );
    check( 32'h0000000x, 32'h00000000, 1'bx );
    check( 32'h00000000, 32'h0000000x, 1'bx );
    check( 32'h8000000x, 32'h00000000, 1'b0 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // main
  //----------------------------------------------------------------------

  initial begin
    t.test_bench_begin();

    if ((t.n <= 0) || (t.n == 1)) test_case_1_basic();
    if ((t.n <= 0) || (t.n == 2)) test_case_2_directed_extremes();
    if ((t.n <= 0) || (t.n == 3)) test_case_3_directed_upper_half();
    if ((t.n <= 0) || (t.n == 4)) test_case_4_directed_lower_half();
    if ((t.n <= 0) || (t.n == 5)) test_case_5_directed_bit_patterns();
    if ((t.n <= 0) || (t.n == 6)) test_case_6_random();
    if ((t.n <= 0) || (t.n == 7)) test_case_7_xprop();

    t.test_bench_end();
  end

endmodule

