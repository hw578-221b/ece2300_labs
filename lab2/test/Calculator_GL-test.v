//========================================================================
// Calculator_GL-test
//========================================================================

`include "ece2300/ece2300-test.v"
`include "lab2/Calculator_GL.v"

module Top();

  //----------------------------------------------------------------------
  // Setup
  //----------------------------------------------------------------------

  TestUtils t();

  //----------------------------------------------------------------------
  // Instantiate design under test
  //----------------------------------------------------------------------

  logic [15:0] in0;
  logic [15:0] in1;
  logic        op;
  logic [15:0] result;

  Calculator_GL dut
  (
    .in0    (in0),
    .in1    (in1),
    .op     (op),
    .result (result)
  );

  //----------------------------------------------------------------------
  // check
  //----------------------------------------------------------------------
  // We set the inputs, wait 8 tau, check the outputs, wait 2 tau. Each
  // check will take a total of 10 tau.

  task check
  (
    input logic [15:0] in0_,
    input logic [15:0] in1_,
    input logic        op_,
    input logic [15:0] result_
  );
    if ( !t.failed ) begin
      t.num_checks += 1;

      #1;

      in0 = in0_;
      in1 = in1_;
      op  = op_;

      #8;

      if ( t.n != 0 ) begin
        if ( op == 0 )
          $display( "%3d: %b + %b (%3d + %3d) > %b (%3d)", t.cycles,
                    in0, in1, in0, in1, result, result );
        else
          $display( "%3d: %b * %b (%3d * %3d) > %b (%3d)", t.cycles,
                    in0, in1, in0, in1, result, result );
      end

      `ECE2300_CHECK_EQ( result, result_ );

      #1;

    end
  endtask

  //----------------------------------------------------------------------
  // test_case_1_basic
  //----------------------------------------------------------------------

  task test_case_1_basic();
    t.test_case_begin( "test_case_1_basic" );

    //     in0 in1  op res
    check(   0,  0,  0,  0 );
    check(   1,  1,  0,  2 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_2_directed_in0_always_0
  //----------------------------------------------------------------------

  task test_case_2_directed_in0_always_0();
    t.test_case_begin( "test_case_2_directed_in0_always_0" );

    //     in0 in1 op res
    check( 0,  0,  0, 0 );
    check( 0,  1,  0, 1 );
    check( 0,  0,  1, 0 );
    check( 0,  1,  1, 0 );

    t.test_case_end;
  endtask

  //----------------------------------------------------------------------
  // test_case_3_directed_in1_always_0
  //----------------------------------------------------------------------

  task test_case_3_directed_in1_always_0();
    t.test_case_begin( "test_case_3_directed_in1_always_0" );

    //     in0 in1 op res
    check( 0,  1,  0, 1 );
    check( 0,  1,  1, 0 );
    check( 1,  1,  0, 2 );
    check( 1,  1,  1, 1 );

    t.test_case_end;
  endtask

  //----------------------------------------------------------------------
  // test_case_4_directed_overflow
  //----------------------------------------------------------------------

  task test_case_4_directed_overflow();
    t.test_case_begin( "test_case_4_directed_overflow" );

    //     in0                       in1                       op res
    check( 16'b1111_1111_1111_1111,  16'b1111_1111_1111_1111,  0, 16'b1111_1111_1111_1110 );
    check( 16'b1111_1111_1111_1111,  16'b0000_0000_0000_0011,  1, 16'b1111_1111_1111_1101 );

    t.test_case_end;
  endtask

  //----------------------------------------------------------------------
  // test_case_5_random
  //----------------------------------------------------------------------

  task test_case_5_random();
    logic [15:0] random_in0, random_in1, random_out;
    logic random_op;

    t.test_case_begin( "test_case_5_random" );

    for (int i=0; i<50; i=i+1) begin
      random_in0 = 16'($urandom(t.seed));
      random_in1 = 16'($urandom(t.seed));
      random_op = 1'($urandom(t.seed));
      random_out = random_op ? (random_in0 * random_in1[1:0]) 
        : (random_in0 + random_in1);
      
      check( random_in0, random_in1, random_op, random_out );
    end

    t.test_case_end;
  endtask

  //----------------------------------------------------------------------
  // test_case_6_xprop
  //----------------------------------------------------------------------

  task test_case_6_xprop();
    t.test_case_begin ("test_case_6_xprop");

    //     in0    in1    op    res
    check( 16'bx, 16'bx, 1'bx, 16'bx );

    t.test_case_end();
  endtask

  initial begin
    t.test_bench_begin();

    if ((t.n <= 0) || (t.n == 1)) test_case_1_basic();
    if ((t.n <= 0) || (t.n == 2)) test_case_2_directed_in0_always_0();
    if ((t.n <= 0) || (t.n == 3)) test_case_3_directed_in1_always_0();
    if ((t.n <= 0) || (t.n == 4)) test_case_4_directed_overflow();
    if ((t.n <= 0) || (t.n == 5)) test_case_5_random();
    if ((t.n <= 0) || (t.n == 6)) test_case_6_xprop();

    t.test_bench_end();
  end

endmodule

