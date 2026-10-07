//========================================================================
// Mux2_16b_RTL-test
//========================================================================

`include "ece2300/ece2300-test.v"
`include "lab3/Mux2_16b_RTL.v"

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
  logic        sel;
  logic [15:0] out;

  Mux2_16b_RTL dut
  (
    .in0 (in0),
    .in1 (in1),
    .sel (sel),
    .out (out)
  );

  //----------------------------------------------------------------------
  // check
  //----------------------------------------------------------------------
  // We wait 1 tau, set the inputs, wait 8 tau, check the outputs, wait 1
  // tau. Each check will take a total of 10 tau.

  task check
  (
    input logic [15:0] in0_,
    input logic [15:0] in1_,
    input logic        sel_,
    input logic [15:0] out_
  );
    if ( !t.failed ) begin
      t.num_checks += 1;

      #1;

      in0 = in0_;
      in1 = in1_;
      sel = sel_;

      #8;

      if ( t.n != 0 )
        $display( "%3d: %b %b %b > %b", t.cycles, in0, in1, sel, out );

      `ECE2300_CHECK_EQ( out, out_ );

      #1;

    end
  endtask

  //----------------------------------------------------------------------
  // test_case_1_basic
  //----------------------------------------------------------------------

  task test_case_1_basic();
    t.test_case_begin( "test_case_1_basic" );

    //     in0                      in1                      sel   out
    check( 16'b0000_0000_0000_0000, 16'b0000_0000_0000_0000, 1'b0, 16'b0000_0000_0000_0000 );
    check( 16'b0000_0000_0000_0000, 16'b0000_0000_0000_0000, 1'b1, 16'b0000_0000_0000_0000 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_2_directed
  //----------------------------------------------------------------------

  task test_case_2_directed();
    t.test_case_begin( "test_case_2_directed" );
    
    check( 16'hffff, 16'h0, 1'b0, 16'hffff );
    check( 16'hffff, 16'h0, 1'b1, 16'h0 );
    check( 16'h0, 16'hffff, 1'b0, 16'h0 );
    check( 16'h0, 16'hffff, 1'b1, 16'hffff );
    check( 16'h1234, 16'h5678, 1'b0, 16'h1234 );
    check( 16'h1234, 16'h5678, 1'b1, 16'h5678 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_3_random
  //----------------------------------------------------------------------

  task test_case_3_random();
    integer i;
    logic [15:0] in [1:0];
    logic sel;

    t.test_case_begin( "test_case_3_random" );
      for(i=0; i<60; i=i+1) begin
        in[0] = 16'($urandom(t.seed));
        in[1] = 16'($urandom(t.seed));
        sel = 1'($urandom(t.seed));
        check(in[0], in[1], sel, in[sel]);
      end
    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_4_xprop
  //----------------------------------------------------------------------

  task test_case_4_xprop();
    t.test_case_begin( "test_case_4_xprop" );

    check( 16'bx, 16'bx, 1'bx, 16'bx );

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

