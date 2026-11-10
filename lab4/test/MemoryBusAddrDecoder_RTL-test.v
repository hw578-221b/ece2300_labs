//========================================================================
// MemoryBusAddrDecoder_RTL-test
//========================================================================

`include "ece2300/ece2300-test.v"
`include "lab4/MemoryBusAddrDecoder_RTL.v"

module Top();

  //----------------------------------------------------------------------
  // Setup
  //----------------------------------------------------------------------

  TestUtils t();

  //----------------------------------------------------------------------
  // Instantiate design under test
  //----------------------------------------------------------------------

  logic [31:0] addr;
  logic        sel_mem;
  logic        sel_in0;
  logic        sel_in1;
  logic        sel_in2;
  logic        sel_in3;
  logic        sel_out0;
  logic        sel_out1;
  logic        sel_out2;
  logic        sel_out3;

  MemoryBusAddrDecoder_RTL dut
  (
    .addr     (addr),
    .sel_mem  (sel_mem),
    .sel_in0  (sel_in0),
    .sel_in1  (sel_in1),
    .sel_in2  (sel_in2),
    .sel_in3  (sel_in3),
    .sel_out0 (sel_out0),
    .sel_out1 (sel_out1),
    .sel_out2 (sel_out2),
    .sel_out3 (sel_out3)
  );

  //----------------------------------------------------------------------
  // check
  //----------------------------------------------------------------------
  // We wait 1 tau, set the inputs, wait 8 tau, check the outputs, wait 1
  // tau. Each check will take a total of 10 tau.

  task check
  (
    input logic [31:0] addr_,
    input logic        sel_mem_,
    input logic        sel_in0_,
    input logic        sel_in1_,
    input logic        sel_in2_,
    input logic        sel_in3_,
    input logic        sel_out0_,
    input logic        sel_out1_,
    input logic        sel_out2_,
    input logic        sel_out3_
  );
    if ( !t.failed ) begin
      t.num_checks += 1;

      #1;

      addr = addr_;

      #8;

      if ( t.n != 0 )
        $display( "%3d: %3d > %b | %b %b %b %b | %b %b %b %b", t.cycles, addr,
                  sel_mem, sel_in0, sel_in1, sel_in2, sel_in3,
                  sel_out0, sel_out1, sel_out2, sel_out3 );

      `ECE2300_CHECK_EQ( sel_mem,  sel_mem_ );
      `ECE2300_CHECK_EQ( sel_in0,  sel_in0_ );
      `ECE2300_CHECK_EQ( sel_in1,  sel_in1_ );
      `ECE2300_CHECK_EQ( sel_in2,  sel_in2_ );
      `ECE2300_CHECK_EQ( sel_in3,  sel_in3_ );
      `ECE2300_CHECK_EQ( sel_out0, sel_out0_ );
      `ECE2300_CHECK_EQ( sel_out1, sel_out1_ );
      `ECE2300_CHECK_EQ( sel_out2, sel_out2_ );
      `ECE2300_CHECK_EQ( sel_out3, sel_out3_ );

      #1;

    end
  endtask

  //----------------------------------------------------------------------
  // test_case_1_basic
  //----------------------------------------------------------------------

  task test_case_1_basic();
    t.test_case_begin( "test_case_1_basic" );

    //     addr  mem  i0 i1 i2 i3  o0 o1 o2 o3
    check(    0,   1,  0, 0, 0, 0,  0, 0, 0, 0 );
    check(    0,   1,  0, 0, 0, 0,  0, 0, 0, 0 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_2_directed_mem
  //----------------------------------------------------------------------

  task test_case_2_directed_mem();
    t.test_case_begin( "test_case_2_directed_mem" );

    //     addr  mem  i0 i1 i2 i3  o0 o1 o2 o3
    check(    0,   1,  0, 0, 0, 0,  0, 0, 0, 0 );
    check(    4,   1,  0, 0, 0, 0,  0, 0, 0, 0 );
    check(    8,   1,  0, 0, 0, 0,  0, 0, 0, 0 );
    check(   12,   1,  0, 0, 0, 0,  0, 0, 0, 0 );

    check(  256,   1,  0, 0, 0, 0,  0, 0, 0, 0 );
    check(  260,   1,  0, 0, 0, 0,  0, 0, 0, 0 );
    check(  264,   1,  0, 0, 0, 0,  0, 0, 0, 0 );
    check(  264,   1,  0, 0, 0, 0,  0, 0, 0, 0 );

    check(  496,   1,  0, 0, 0, 0,  0, 0, 0, 0 );
    check(  500,   1,  0, 0, 0, 0,  0, 0, 0, 0 );
    check(  504,   1,  0, 0, 0, 0,  0, 0, 0, 0 );
    check(  508,   1,  0, 0, 0, 0,  0, 0, 0, 0 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_3_directed_in
  //----------------------------------------------------------------------

  task test_case_3_directed_in();
    t.test_case_begin( "test_case_3_directed_in" );

    //     addr  mem  i0 i1 i2 i3  o0 o1 o2 o3
    check(    0,   1,  0, 0, 0, 0,  0, 0, 0, 0 );
    check(  512,   0,  1, 0, 0, 0,  0, 0, 0, 0 );
    check(  516,   0,  0, 1, 0, 0,  0, 0, 0, 0 );
    check(  520,   0,  0, 0, 1, 0,  0, 0, 0, 0 );
    check(  524,   0,  0, 0, 0, 1,  0, 0, 0, 0 );
    check(    0,   1,  0, 0, 0, 0,  0, 0, 0, 0 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_4_directed_out
  //----------------------------------------------------------------------

  task test_case_4_directed_out();
    t.test_case_begin( "test_case_4_directed_out" );

    //     addr  mem  i0 i1 i2 i3  o0 o1 o2 o3
    check(    0,   1,  0, 0, 0, 0,  0, 0, 0, 0 );
    check(  528,   0,  0, 0, 0, 0,  1, 0, 0, 0 );
    check(  532,   0,  0, 0, 0, 0,  0, 1, 0, 0 );
    check(  536,   0,  0, 0, 0, 0,  0, 0, 1, 0 );
    check(  540,   0,  0, 0, 0, 0,  0, 0, 0, 1 );
    check(    0,   1,  0, 0, 0, 0,  0, 0, 0, 0 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_5_random
  //----------------------------------------------------------------------

  logic [31:0] rand_addr;
  logic        rand_sel_mem;
  logic        rand_sel_in0;
  logic        rand_sel_in1;
  logic        rand_sel_in2;
  logic        rand_sel_in3;
  logic        rand_sel_out0;
  logic        rand_sel_out1;
  logic        rand_sel_out2;
  logic        rand_sel_out3;

  task test_case_5_random();
    t.test_case_begin( "test_case_5_random" );

    for ( int i = 0; i < 50; i = i+1 ) begin

      // Generate random values for addr

      if ( 1'($urandom(t.seed)) )
        rand_addr = 512 + (3'($urandom(t.seed)) * 4);
      else
        rand_addr = 5'($urandom(t.seed)) * 4;

      // Determine correct answer

      rand_sel_mem  = 1'b0;
      rand_sel_in0  = 1'b0;
      rand_sel_in1  = 1'b0;
      rand_sel_in2  = 1'b0;
      rand_sel_in3  = 1'b0;
      rand_sel_out0 = 1'b0;
      rand_sel_out1 = 1'b0;
      rand_sel_out2 = 1'b0;
      rand_sel_out3 = 1'b0;

      if      ( rand_addr < 512  ) rand_sel_mem  = 1'b1;
      else if ( rand_addr == 512 ) rand_sel_in0  = 1'b1;
      else if ( rand_addr == 516 ) rand_sel_in1  = 1'b1;
      else if ( rand_addr == 520 ) rand_sel_in2  = 1'b1;
      else if ( rand_addr == 524 ) rand_sel_in3  = 1'b1;
      else if ( rand_addr == 528 ) rand_sel_out0 = 1'b1;
      else if ( rand_addr == 532 ) rand_sel_out1 = 1'b1;
      else if ( rand_addr == 536 ) rand_sel_out2 = 1'b1;
      else if ( rand_addr == 540 ) rand_sel_out3 = 1'b1;

      // Check DUT output matches correct answer

      check( rand_addr, rand_sel_mem,
             rand_sel_in0,  rand_sel_in1,  rand_sel_in2,  rand_sel_in3,
             rand_sel_out0, rand_sel_out1, rand_sel_out2, rand_sel_out3 );

    end

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_6_xprop
  //----------------------------------------------------------------------

  task test_case_6_xprop();
    t.test_case_begin( "test_case_6_xprop" );

    //     addr  mem  i0 i1 i2 i3  o0 o1 o2 o3
    check(   'x,  'x, 'x,'x,'x,'x, 'x,'x,'x,'x );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // main
  //----------------------------------------------------------------------

  initial begin
    t.test_bench_begin();

    if ((t.n <= 0) || (t.n == 1)) test_case_1_basic();
    if ((t.n <= 0) || (t.n == 2)) test_case_2_directed_mem();
    if ((t.n <= 0) || (t.n == 3)) test_case_3_directed_in();
    if ((t.n <= 0) || (t.n == 4)) test_case_4_directed_out();
    if ((t.n <= 0) || (t.n == 5)) test_case_5_random();
    if ((t.n <= 0) || (t.n == 6)) test_case_6_xprop();

    t.test_bench_end();
  end

endmodule
