//========================================================================
// Adder_32b_GL-test
//========================================================================

`include "ece2300/ece2300-test.v"
`include "lab4/Adder_32b_GL.v"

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
  logic [31:0] sum;

  Adder_32b_GL dut
  (
    .in0 (in0),
    .in1 (in1),
    .sum (sum)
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
    input logic [31:0] sum_
  );
    if ( !t.failed ) begin
      t.num_checks += 1;

      #1;

      in0 = in0_;
      in1 = in1_;

      #8;

      if ( t.n != 0 )
        $display( "%3d: %h + %h (%10d + %10d) > %h (%10d)", t.cycles,
                  in0, in1, in0, in1, sum, sum );

      `ECE2300_CHECK_EQ( sum, sum_ );

      #1;

    end
  endtask

  //----------------------------------------------------------------------
  // test_case_1_basic
  //----------------------------------------------------------------------

  task test_case_1_basic();
    t.test_case_begin( "test_case_1_basic" );

    //     in0    in1    sum
    check( 32'd0, 32'd0, 32'd0 );
    check( 32'd0, 32'd1, 32'd1 );
    check( 32'd1, 32'd0, 32'd1 );
    check( 32'd1, 32'd1, 32'd2 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_2_directed_all_ones
  //----------------------------------------------------------------------

  task test_case_2_directed_all_ones();
    t.test_case_begin( "test_case_2_directed_all_ones" );

    //     in0                                   in1    
    check( 32'b11111111111111111111111111111111, 32'b0,
      32'b11111111111111111111111111111111);
    check( 32'b0,                                32'b11111111111111111111111111111111,
      32'b11111111111111111111111111111111);
    check( 32'b11111111111111111111111111111111, 32'b11111111111111111111111111111111,
      32'b11111111111111111111111111111110);

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_3_directed_16b_carry
  //----------------------------------------------------------------------

  task test_case_3_directed_16b_carry();
    t.test_case_begin( "test_case_3_directed_16b_carry" );

    //     in0        in1        sum
    check( 32'd65535, 32'd1,     32'd65536);
    check( 32'd65534, 32'd2,     32'd65536);
    check( 32'd65534, 32'd1,     32'd65535);
    check( 32'd65535, 32'd65535, 32'd131070);

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_4_random
  //----------------------------------------------------------------------

  task test_case_4_random();

    logic [31:0] random_in0, random_in1, random_sum;

    t.test_case_begin("test_case_4_random");

    for (int i=0; i<50; i=i+1) begin
      random_in0 = 32'($urandom(t.seed));
      random_in1 = 32'($urandom(t.seed));
      random_sum = random_in0 + random_in1;

      check (random_in0, random_in1, random_sum);
    end

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_5_xprop
  //----------------------------------------------------------------------

  task test_case_5_xprop();
    t.test_case_begin( "test_case_5_xprop" );

    //     in0    in1    sum
    check( 32'dx, 32'dx, 32'dx);

    t.test_case_end();
  endtask

  initial begin
    t.test_bench_begin();

    if ((t.n <= 0) || (t.n == 1)) test_case_1_basic();
    if ((t.n <= 0) || (t.n == 2)) test_case_2_directed_all_ones();
    if ((t.n <= 0) || (t.n == 3)) test_case_3_directed_16b_carry();
    if ((t.n <= 0) || (t.n == 4)) test_case_4_random();
    if ((t.n <= 0) || (t.n == 5)) test_case_5_xprop();

    t.test_bench_end();
  end

endmodule

