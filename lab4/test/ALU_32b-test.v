//========================================================================
// ALU_32b-test
//========================================================================

`include "ece2300/ece2300-test.v"
`include "lab4/ALU_32b.v"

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
  logic        op;
  logic [31:0] out;

  ALU_32b dut
  (
    .in0 (in0),
    .in1 (in1),
    .op  (op),
    .out (out)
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
    input logic        op_,
    input logic [31:0] out_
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
          $display( "%3d: %h +  %h (%10d +  %10d) > %h (%10d)", t.cycles,
                    in0, in1, in0, in1, out, out );
        else
          $display( "%3d: %h == %h (%10d == %10d) > %h (%10d)", t.cycles,
                    in0, in1, in0, in1, out, out );
      end

      `ECE2300_CHECK_EQ( out, out_ );

      #1;

    end
  endtask

  //----------------------------------------------------------------------
  // test_case_1_basic
  //----------------------------------------------------------------------

  task test_case_1_basic();
    t.test_case_begin( "test_case_1_basic" );

    //     in0    in1    op out
    check( 32'd0, 32'd0, 0, 32'd0 );
    check( 32'd0, 32'd1, 0, 32'd1 );
    check( 32'd1, 32'd0, 0, 32'd1 );
    check( 32'd1, 32'd1, 0, 32'd2 );

    check( 32'd0, 32'd0, 1, 32'd1 );
    check( 32'd0, 32'd1, 1, 32'd0 );
    check( 32'd1, 32'd0, 1, 32'd0 );
    check( 32'd1, 32'd1, 1, 32'd1 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_2_directed_carry
  //----------------------------------------------------------------------

  task test_case_2_directed_carry();
    t.test_case_begin( "test_case_2_directed_carry" );

    //     in0         in1        op  out
    check( 32'd65535,  32'd1,     0,  32'd65536 );
    check( 32'd65534,  32'd2,     0,  32'd65536 );
    check( 32'd65534,  32'd1,     0,  32'd65535 );
    check( 32'd65535,  32'd65535, 0,  32'd131070 );
    check( 32'd131071, 32'd1,     0,  32'd131072 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_3_directed_overflow
  //----------------------------------------------------------------------

  task test_case_3_directed_overflow();
    t.test_case_begin( "test_case_3_directed_overflow" );

    //     in0             in1             op  out
    check( 32'd4294967295, 32'd1,          0,  32'd0 );
    check( 32'd4294967295, 32'd4294967295, 0,  32'd4294967294 );
    check( 32'd2147483647, 32'd1,          0,  32'd2147483648 );
    check( 32'd2147483648, 32'd2147483648, 0,  32'd0 );
    check( 32'd4294967294, 32'd3,          0,  32'd1 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_4_directed_equality
  //----------------------------------------------------------------------

  task test_case_4_directed_equality();
    t.test_case_begin( "test_case_4_directed_equality" );

    //     in0             in1              op  out
    check( 32'd65536,      32'd0,           1,  32'd0 );
    check( 32'd65536,      32'd65536,       1,  32'd1 );
    check( 32'd65536,      32'd65537,       1,  32'd0 );
    check( 32'd131072,     32'd65536,       1,  32'd0 );
    check( 32'd2147483648, 32'd0,           1,  32'd0 );
    check( 32'd4294967295, 32'd4294967295,  1,  32'd1 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_5_directed_op_selection
  //----------------------------------------------------------------------

  task test_case_5_directed_op_selection();
    t.test_case_begin( "test_case_5_directed_op_selection" );

    //     in0             in1             op  out
    check( 32'd12,         32'd12,         0,  32'd24 );
    check( 32'd12,         32'd12,         1,  32'd1 );
    check( 32'd12,         32'd13,         0,  32'd25 );
    check( 32'd12,         32'd13,         1,  32'd0 );
    check( 32'd4294967295, 32'd1,          0,  32'd0 );
    check( 32'd4294967295, 32'd1,          1,  32'd0 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_6_random
  //----------------------------------------------------------------------
  
  task test_case_6_random();
    logic [31:0] random_in0, random_in1, random_out;
    logic random_op;

    t.test_case_begin( "test_case_6_random" );

    for (int i=0; i<50; i=i+1) begin
      random_in0 = 32'($urandom(t.seed));
      random_in1 = 32'($urandom(t.seed));
      random_op = 1'($urandom(t.seed));
      random_out = random_op ? {31'b0, (random_in0 == random_in1)} 
        : (random_in0 + random_in1);
      
      check( random_in0, random_in1, random_op, random_out );
    end

    t.test_case_end;
  endtask

  //----------------------------------------------------------------------
  // test_case_7_xprop
  //----------------------------------------------------------------------

  task test_case_7_xprop();
    t.test_case_begin ("test_case_7_xprop");

    //     in0    in1    op    out
    check( 32'bx, 32'bx, 1'bx, 32'bx );

    t.test_case_end();
  endtask

  initial begin
    t.test_bench_begin();

    if ((t.n <= 0) || (t.n == 1)) test_case_1_basic();
    if ((t.n <= 0) || (t.n == 2)) test_case_2_directed_carry();
    if ((t.n <= 0) || (t.n == 3)) test_case_3_directed_overflow();
    if ((t.n <= 0) || (t.n == 4)) test_case_4_directed_equality();
    if ((t.n <= 0) || (t.n == 5)) test_case_5_directed_op_selection();
    if ((t.n <= 0) || (t.n == 6)) test_case_6_random();
    if ((t.n <= 0) || (t.n == 6)) test_case_7_xprop();

    t.test_bench_end();
  end

endmodule

