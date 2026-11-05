//========================================================================
// Mux2_32b_RTL-test
//========================================================================

`include "ece2300/ece2300-test.v"
`include "lab4/Mux2_32b_RTL.v"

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
  logic        sel;
  logic [31:0] out;

  Mux2_32b_RTL dut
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
    input logic [31:0] in0_,
    input logic [31:0] in1_,
    input logic        sel_,
    input logic [31:0] out_
  );
    if ( !t.failed ) begin
      t.num_checks += 1;

      #1;

      in0 = in0_;
      in1 = in1_;
      sel = sel_;

      #8;

      if ( t.n != 0 )
        $display( "%3d: %h %h %b > %h", t.cycles, in0, in1, sel, out );

      `ECE2300_CHECK_EQ( out, out_ );

      #1;

    end
  endtask

  //----------------------------------------------------------------------
  // test_case_1_basic
  //----------------------------------------------------------------------

  task test_case_1_basic();
    t.test_case_begin( "test_case_1_basic" );

    //     in0            in1            sel   out
    check( 32'h0000_0000, 32'h0000_0000, 1'b0, 32'h0000_0000 );
    check( 32'h0000_0000, 32'h0000_0000, 1'b1, 32'h0000_0000 );

    t.test_case_end();
  endtask
  
  //----------------------------------------------------------------------
  // test_case_2_directed_extremes
  //----------------------------------------------------------------------

  task test_case_2_directed_extremes();
    t.test_case_begin( "test_case_2_directed_extremes" );

    //     in0           in1           sel   out
    check( 32'hffffffff, 32'h00000000, 1'b0, 32'hffffffff );
    check( 32'hffffffff, 32'h00000000, 1'b1, 32'h00000000 );
    check( 32'h00000000, 32'hffffffff, 1'b0, 32'h00000000 );
    check( 32'h00000000, 32'hffffffff, 1'b1, 32'hffffffff );
    check( 32'hffffffff, 32'hffffffff, 1'b0, 32'hffffffff );
    check( 32'hffffffff, 32'hffffffff, 1'b1, 32'hffffffff );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_3_directed_upper_bits
  //----------------------------------------------------------------------

  task test_case_3_directed_upper_bits();
    t.test_case_begin( "test_case_3_directed_upper_bits" );

    //     in0           in1           sel   out
    check( 32'h00001234, 32'hffff1234, 1'b0, 32'h00001234 );
    check( 32'h00001234, 32'hffff1234, 1'b1, 32'hffff1234 );
    check( 32'h12345678, 32'h56785678, 1'b0, 32'h12345678 );
    check( 32'h12345678, 32'h56785678, 1'b1, 32'h56785678 );
    check( 32'h80000000, 32'h00000000, 1'b0, 32'h80000000 );
    check( 32'h80000000, 32'h00000000, 1'b1, 32'h00000000 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_4_directed_patterns
  //----------------------------------------------------------------------

  task test_case_4_directed_patterns();
    t.test_case_begin( "test_case_4_directed_patterns" );

    //     in0           in1           sel   out
    check( 32'h12345678, 32'h87654321, 1'b0, 32'h12345678 );
    check( 32'h12345678, 32'h87654321, 1'b1, 32'h87654321 );
    check( 32'haaaaaaaa, 32'h55555555, 1'b0, 32'haaaaaaaa );
    check( 32'haaaaaaaa, 32'h55555555, 1'b1, 32'h55555555 );
    check( 32'h0000ffff, 32'hffff0000, 1'b0, 32'h0000ffff );
    check( 32'h0000ffff, 32'hffff0000, 1'b1, 32'hffff0000 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_5_random
  //----------------------------------------------------------------------

  task test_case_5_random();
    integer i;
    logic [31:0] in [1:0];
    logic sel;

    t.test_case_begin( "test_case_5_random" );

    for(i=0; i<50; i=i+1) begin
      in[0] = 32'($urandom(t.seed));
      in[1] = 32'($urandom(t.seed));
      sel = 1'($urandom(t.seed));
      check(in[0], in[1], sel, in[sel]);
    end

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_6_xprop
  //----------------------------------------------------------------------

  task test_case_6_xprop();
    t.test_case_begin( "test_case_6_xprop" );

    //     in0     in1    sel   out
    check( 32'bx,  32'bx, 1'bx, 32'bx );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // main
  //----------------------------------------------------------------------

  initial begin
    t.test_bench_begin();

    if ((t.n <= 0) || (t.n == 1)) test_case_1_basic();
    if ((t.n <= 0) || (t.n == 2)) test_case_2_directed_extremes();
    if ((t.n <= 0) || (t.n == 3)) test_case_3_directed_upper_bits();
    if ((t.n <= 0) || (t.n == 4)) test_case_4_directed_patterns();
    if ((t.n <= 0) || (t.n == 5)) test_case_5_random();
    if ((t.n <= 0) || (t.n == 6)) test_case_6_xprop();

    t.test_bench_end();
  end

endmodule
