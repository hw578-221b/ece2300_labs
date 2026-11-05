//========================================================================
// Mux4_32b_RTL-test
//========================================================================

`include "ece2300/ece2300-test.v"
`include "lab4/Mux4_32b_RTL.v"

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
  logic [31:0] in2;
  logic [31:0] in3;
  logic  [1:0] sel;
  logic [31:0] out;

  Mux4_32b_RTL dut
  (
    .in0 (in0),
    .in1 (in1),
    .in2 (in2),
    .in3 (in3),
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
    input logic [31:0] in2_,
    input logic [31:0] in3_,
    input logic  [1:0] sel_,
    input logic [31:0] out_
  );
    if ( !t.failed ) begin
      t.num_checks += 1;

      #1;

      in0 = in0_;
      in1 = in1_;
      in2 = in2_;
      in3 = in3_;
      sel = sel_;

      #8;

      if ( t.n != 0 )
        $display( "%3d: %h %h %h %h %b > %h", t.cycles,
                  in0, in1, in2, in3, sel, out );

      `ECE2300_CHECK_EQ( out, out_ );

      #1;

    end
  endtask

  //----------------------------------------------------------------------
  // test_case_1_basic
  //----------------------------------------------------------------------

  task test_case_1_basic();
    t.test_case_begin( "test_case_1_basic" );

    //     in0            in1            in2            in3            sel out
    check( 32'h0000_0000, 32'h0000_0000, 32'h0000_0000, 32'h0000_0000, 0,  32'h0000_0000 );
    check( 32'h0000_0000, 32'h0000_0000, 32'h0000_0000, 32'h0000_0000, 1,  32'h0000_0000 );
    check( 32'h0000_0000, 32'h0000_0000, 32'h0000_0000, 32'h0000_0000, 2,  32'h0000_0000 );
    check( 32'h0000_0000, 32'h0000_0000, 32'h0000_0000, 32'h0000_0000, 3,  32'h0000_0000 );

    t.test_case_end();
  endtask

  
  //----------------------------------------------------------------------
  // test_case_2_directed_selection
  //----------------------------------------------------------------------

  task test_case_2_directed_selection();
    t.test_case_begin( "test_case_2_directed_selection" );

    //     in0     in1     in2     in3     sel     out
    check( 32'd10, 32'd20, 32'd30, 32'd40, 2'd0,   32'd10 );
    check( 32'd10, 32'd20, 32'd30, 32'd40, 2'd1,   32'd20 );
    check( 32'd10, 32'd20, 32'd30, 32'd40, 2'd2,   32'd30 );
    check( 32'd10, 32'd20, 32'd30, 32'd40, 2'd3,   32'd40 );

    check( 32'd40, 32'd30, 32'd20, 32'd10, 2'd0,   32'd40 );
    check( 32'd40, 32'd30, 32'd20, 32'd10, 2'd1,   32'd30 );
    check( 32'd40, 32'd30, 32'd20, 32'd10, 2'd2,   32'd20 );
    check( 32'd40, 32'd30, 32'd20, 32'd10, 2'd3,   32'd10 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_3_directed_extremes
  //----------------------------------------------------------------------

  task test_case_3_directed_extremes();
    t.test_case_begin( "test_case_3_directed_extremes" );

    //     in0           in1           in2           in3           sel   out
    check( 32'hffffffff, 32'h00000000, 32'h12345678, 32'h87654321, 2'd0, 32'hffffffff );
    check( 32'hffffffff, 32'h00000000, 32'h12345678, 32'h87654321, 2'd1, 32'h00000000 );
    check( 32'hffffffff, 32'h00000000, 32'h12345678, 32'h87654321, 2'd2, 32'h12345678 );
    check( 32'hffffffff, 32'h00000000, 32'h12345678, 32'h87654321, 2'd3, 32'h87654321 );

    check( 32'h00000000, 32'hffffffff, 32'h80000000, 32'h7fffffff, 2'd0, 32'h00000000 );
    check( 32'h00000000, 32'hffffffff, 32'h80000000, 32'h7fffffff, 2'd1, 32'hffffffff );
    check( 32'h00000000, 32'hffffffff, 32'h80000000, 32'h7fffffff, 2'd2, 32'h80000000 );
    check( 32'h00000000, 32'hffffffff, 32'h80000000, 32'h7fffffff, 2'd3, 32'h7fffffff );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_4_directed_upper_bits
  //----------------------------------------------------------------------

  task test_case_4_directed_upper_bits();
    t.test_case_begin( "test_case_4_directed_upper_bits" );

    //     in0           in1           in2           in3           sel   out
    check( 32'h00011234, 32'h00021234, 32'h00031234, 32'h00041234, 2'd0, 32'h00011234 );
    check( 32'h00011234, 32'h00021234, 32'h00031234, 32'h00041234, 2'd1, 32'h00021234 );
    check( 32'h00011234, 32'h00021234, 32'h00031234, 32'h00041234, 2'd2, 32'h00031234 );
    check( 32'h00011234, 32'h00021234, 32'h00031234, 32'h00041234, 2'd3, 32'h00041234 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_5_random
  //----------------------------------------------------------------------

  task test_case_5_random();
    integer i;
    logic [31:0] in [3:0];
    logic [1:0] sel;

    t.test_case_begin( "test_case_5_random" );

    for(i=0; i<50; i=i+1) begin
      in[0] = 32'($urandom(t.seed));
      in[1] = 32'($urandom(t.seed));
      in[2] = 32'($urandom(t.seed));
      in[3] = 32'($urandom(t.seed));
      sel = 2'($urandom(t.seed));

      check( in[0], in[1], in[2], in[3], sel, in[sel] );
    end

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_6_xprop
  //----------------------------------------------------------------------

  task test_case_6_xprop();
    t.test_case_begin( "test_case_6_xprop" );

    //     in0       in1       in2       in3       sel     out
    check( 32'bx,    32'bx,    32'bx,    32'bx,    2'bxx, 32'bx );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // main
  //----------------------------------------------------------------------

  initial begin
    t.test_bench_begin();

    if ((t.n <= 0) || (t.n == 1)) test_case_1_basic();
    if ((t.n <= 0) || (t.n == 2)) test_case_2_directed_selection();
    if ((t.n <= 0) || (t.n == 3)) test_case_3_directed_extremes();
    if ((t.n <= 0) || (t.n == 4)) test_case_4_directed_upper_bits();
    if ((t.n <= 0) || (t.n == 5)) test_case_5_random();
    if ((t.n <= 0) || (t.n == 6)) test_case_6_xprop();

    t.test_bench_end();
  end

endmodule
