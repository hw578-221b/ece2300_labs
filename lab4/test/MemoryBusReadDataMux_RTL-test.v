//========================================================================
// MemoryBusReadDataMux_RTL-test
//========================================================================

`include "ece2300/ece2300-test.v"
`include "lab4/MemoryBusReadDataMux_RTL.v"

module Top();

  //----------------------------------------------------------------------
  // Setup
  //----------------------------------------------------------------------

  TestUtils t();

  //----------------------------------------------------------------------
  // Instantiate design under test
  //----------------------------------------------------------------------

  logic [31:0] mem;
  logic [31:0] in0;
  logic [31:0] in1;
  logic [31:0] in2;
  logic [31:0] in3;
  logic        sel_mem;
  logic        sel_in0;
  logic        sel_in1;
  logic        sel_in2;
  logic        sel_in3;
  logic [31:0] out;

  MemoryBusReadDataMux_RTL dut
  (
    .mem     (mem),
    .in0     (in0),
    .in1     (in1),
    .in2     (in2),
    .in3     (in3),
    .sel_mem (sel_mem),
    .sel_in0 (sel_in0),
    .sel_in1 (sel_in1),
    .sel_in2 (sel_in2),
    .sel_in3 (sel_in3),
    .out     (out)
  );

  //----------------------------------------------------------------------
  // check
  //----------------------------------------------------------------------
  // We wait 1 tau, set the inputs, wait 8 tau, check the outputs, wait 1
  // tau. Each check will take a total of 10 tau.

  task check
  (
    input logic [31:0] mem_,
    input logic [31:0] in0_,
    input logic [31:0] in1_,
    input logic [31:0] in2_,
    input logic [31:0] in3_,
    input logic        sel_mem_,
    input logic        sel_in0_,
    input logic        sel_in1_,
    input logic        sel_in2_,
    input logic        sel_in3_,
    input logic [31:0] out_
  );
    if ( !t.failed ) begin
      t.num_checks += 1;

      #1;

      mem     = mem_;
      in0     = in0_;
      in1     = in1_;
      in2     = in2_;
      in3     = in3_;
      sel_mem = sel_mem_;
      sel_in0 = sel_in0_;
      sel_in1 = sel_in1_;
      sel_in2 = sel_in2_;
      sel_in3 = sel_in3_;

      #8;

      if ( t.n != 0 )
        $display( "%3d: %4h | %4h %4h %4h %h | %b %b %b %b %b > %4h",
                 t.cycles, mem, in0, in1, in2, in3,
                 sel_mem, sel_in0, sel_in1, sel_in2, sel_in3, out );

      `ECE2300_CHECK_EQ( out, out_ );

      #1;

    end
  endtask

  //----------------------------------------------------------------------
  // test_case_1_basic
  //----------------------------------------------------------------------

  task test_case_1_basic();
    t.test_case_begin( "test_case_1_basic" );

    //     mem     in0     in1     in2     in3     m i0 i1 i2 i3  out
    check( 32'h00, 32'h00, 32'h00, 32'h00, 32'h00, 0, 0, 0, 0, 0, 32'hxx );
    check( 32'h00, 32'h00, 32'h00, 32'h00, 32'h00, 0, 0, 0, 0, 0, 32'hxx );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_2_directed
  //----------------------------------------------------------------------

  task test_case_2_directed();
    t.test_case_begin( "test_case_2_directed" );

    //     mem     in0     in1     in2     in3     m i0 i1 i2 i3  out
    check( 32'h00, 32'h00, 32'h00, 32'h00, 32'h00, 0, 0, 0, 0, 0, 32'hxx );
    check( 32'h01, 32'h02, 32'h03, 32'h04, 32'h05, 1, 0, 0, 0, 0, 32'h01 );
    check( 32'h01, 32'h02, 32'h03, 32'h04, 32'h05, 0, 1, 0, 0, 0, 32'h02 );
    check( 32'h01, 32'h02, 32'h03, 32'h04, 32'h05, 0, 0, 1, 0, 0, 32'h03 );
    check( 32'h01, 32'h02, 32'h03, 32'h04, 32'h05, 0, 0, 0, 1, 0, 32'h04 );
    check( 32'h01, 32'h02, 32'h03, 32'h04, 32'h05, 0, 0, 0, 0, 1, 32'h05 );
    check( 32'h00, 32'h00, 32'h00, 32'h00, 32'h00, 0, 0, 0, 0, 0, 32'hxx );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_3_random
  //----------------------------------------------------------------------

  logic [31:0] rand_mem;
  logic [31:0] rand_in0;
  logic [31:0] rand_in1;
  logic [31:0] rand_in2;
  logic [31:0] rand_in3;
  logic        rand_sel_mem;
  logic        rand_sel_in0;
  logic        rand_sel_in1;
  logic        rand_sel_in2;
  logic        rand_sel_in3;
  logic [31:0] rand_out;

  task test_case_3_random();
    t.test_case_begin( "test_case_3_random" );

    for ( int i = 0; i < 50; i = i+1 ) begin

      // Generate random values for inputs

      rand_mem = 32'($urandom(t.seed));
      rand_in0 = 32'($urandom(t.seed));
      rand_in1 = 32'($urandom(t.seed));
      rand_in2 = 32'($urandom(t.seed));
      rand_in3 = 32'($urandom(t.seed));

      // Determine correct answer

      rand_sel_mem = 1'b0;
      rand_sel_in0 = 1'b0;
      rand_sel_in1 = 1'b0;
      rand_sel_in2 = 1'b0;
      rand_sel_in3 = 1'b0;

      if ( 1'($urandom(t.seed)) ) begin
        rand_sel_mem = 1'b1;
        rand_out = rand_mem;
      end
      else begin
        case ( 2'($urandom(t.seed)) )
          0 : begin rand_sel_in0 = 1'b1; rand_out = rand_in0; end
          1 : begin rand_sel_in1 = 1'b1; rand_out = rand_in1; end
          2 : begin rand_sel_in2 = 1'b1; rand_out = rand_in2; end
          3 : begin rand_sel_in3 = 1'b1; rand_out = rand_in3; end
        endcase
      end

      // Check DUT output matches correct answer

      check( rand_mem, rand_in0, rand_in1, rand_in2, rand_in3, rand_sel_mem,
             rand_sel_in0, rand_sel_in1, rand_sel_in2, rand_sel_in3, rand_out );

    end

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_4_xprop
  //----------------------------------------------------------------------

  task test_case_4_xprop();
    t.test_case_begin( "test_case_4_xprop" );

    //     mem     in0     in1     in2     in3     m   i0  i1  i2  i3  out
    check( 32'h00, 32'h00, 32'h00, 32'h00, 32'h00, 'x, 'x, 'x, 'x, 'x, 32'hxx );
    check( 32'hxx, 32'hxx, 32'hxx, 32'hxx, 32'hxx, 1,  0,  0,  0,  0,  32'hxx );
    check( 32'hxx, 32'hxx, 32'hxx, 32'hxx, 32'hxx, 0,  1,  0,  0,  0,  32'hxx );
    check( 32'hxx, 32'hxx, 32'hxx, 32'hxx, 32'hxx, 0,  0,  1,  0,  0,  32'hxx );
    check( 32'hxx, 32'hxx, 32'hxx, 32'hxx, 32'hxx, 0,  0,  0,  1,  0,  32'hxx );
    check( 32'hxx, 32'hxx, 32'hxx, 32'hxx, 32'hxx, 0,  0,  0,  0,  1,  32'hxx );
    check( 32'h00, 32'h00, 32'h00, 32'h00, 32'h00, 'x, 'x, 'x, 'x, 'x, 32'hxx );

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
