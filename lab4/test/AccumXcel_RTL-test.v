//========================================================================
// AccumXcel-test.v
//========================================================================

`include "ece2300/ece2300-test.v"
`include "ece2300/TestMemory_512B.v"
`include "lab4/AccumXcel_RTL.v"

module Top();

  //----------------------------------------------------------------------
  // Setup
  //----------------------------------------------------------------------

  logic clk;
  logic rst;

  TestUtilsClkRst t
  (
    .clk (clk),
    .rst (rst)
  );

  //----------------------------------------------------------------------
  // Instantiate design under test
  //----------------------------------------------------------------------

  logic        mem_val;
  logic [31:0] mem_addr;
  logic [31:0] mem_rdata;

  logic        in_val;
  logic  [2:0] in_size;
  logic        in_rdy;

  logic [31:0] result;

  AccumXcel_RTL dut
  (
    .*
  );

  logic [31:0] mem0_rdata;

  TestMemory mem
  (
    .clk        (clk),
    .rst        (rst),

    .mem0_val   ('0),
    .mem0_type  ('x),
    .mem0_addr  ('x),
    .mem0_wdata ('x),
    .mem0_rdata (mem0_rdata),

    .mem1_val   (mem_val),
    .mem1_type  (1'b0),
    .mem1_addr  (mem_addr),
    .mem1_wdata ('x),
    .mem1_rdata (mem_rdata)
  );

  `ECE2300_UNUSED( mem0_rdata );

  //----------------------------------------------------------------------
  // check
  //----------------------------------------------------------------------
  // The ECE 2300 test framework adds a 1 tau delay with respect to the
  // rising clock edge at the very beginning of the test bench. So if we
  // immediately set the inputs this will take effect 1 tau after the clock
  // edge. Then we wait 8 tau, check the outputs, and wait 2 tau which
  // means the next check will again start 1 tau after the rising clock
  // edge.

  task check
  (
    input logic        in_val_,
    input logic        in_rdy_,
    input logic  [2:0] in_size_,
    input logic [31:0] result_
  );
    if ( !t.failed ) begin
      t.num_checks += 1;

      in_val  = in_val_;
      in_size = in_size_;

      #8

      if ( t.n != 0 ) begin

        $write( "%3d: ", t.cycles );

        if      (  in_val &&  in_rdy ) $write( "%d", in_size );
        else if (  in_val && !in_rdy ) $write( "#" );
        else if ( !in_val &&  in_rdy ) $write( " " );
        else if ( !in_val && !in_rdy ) $write( "." );

        $write( " (" );

        $write( ") " );

        if ( in_rdy )
          $write( "%x", result );
        else
          $write( "        " );

        $write( " | " );

        if ( mem_val )
          $write( "rd:%x:%x", mem_addr, mem_rdata );

        $write( "\n" );

      end

      `ECE2300_CHECK_EQ( in_rdy, in_rdy_ );
      `ECE2300_CHECK_EQ( result, result_ );

      #2;

    end
  endtask

  //----------------------------------------------------------------------
  // data
  //----------------------------------------------------------------------

  logic [31:0] data_addr_unused;

  task data
  (
    input logic [31:0] addr,
    input logic [31:0] data_
  );
    mem.write( addr, data_ );
    data_addr_unused = addr;
  endtask

  //----------------------------------------------------------------------
  // wait_for_result
  //----------------------------------------------------------------------

  int timeout;
  task wait_for_result();
    timeout = 0 ;
    while ( !in_rdy && ( timeout < 1000 ) ) begin
      check( 0, 0, 3'bx, 32'h? );
      timeout = timeout + 1;
    end
  endtask

  //----------------------------------------------------------------------
  // test_case_1_basic
  //----------------------------------------------------------------------

  task test_case_1_basic();
    t.test_case_begin( "test_case_1_basic" );

    // Load test data into test memory

    data( 256, 1 ); // addr = 0x100
    data( 260, 2 ); // addr = 0x104
    data( 264, 3 ); // addr = 0x108
    data( 268, 4 ); // addr = 0x10c
    data( 272, 5 ); // addr = 0x110 ... should never read ...

    // Send message to accumulate 4 elements

    check( 1, 1, 4, 0 );

    // Simulate for 20 cycles

    for ( int i = 0; i < 20; i = i+1 )
      check( 0, 1'b?, 0, 32'h? );

    // Check result is correct

    check( 0, 1, 0, 10 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_2_directed_small
  //----------------------------------------------------------------------

  task test_case_2_directed_small();
    t.test_case_begin( "test_case_2_directed_small" );

    // Load test data into test memory

    data( 256,  9 ); // addr = 0x100
    data( 260,  0 ); // addr = 0x104
    data( 264,  3 ); // addr = 0x108
    data( 268, 15 ); // addr = 0x10c
    data( 272,  9 ); // addr = 0x110 ... should never read ...

    // Send message to accumulate 4 elements

    check( 1, 1, 4, 0 );

    // Wait until result is ready

    wait_for_result();

    // Check result is correct

    check( 0, 1, 3'bx, 27 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_3_directed_large
  //----------------------------------------------------------------------

  task test_case_3_directed_large();
    t.test_case_begin( "test_case_3_directed_large" );

    // Load test data into test memory

    data( 256, 19000 ); // addr = 0x100
    data( 260, 18500 ); // addr = 0x104
    data( 264, 19200 ); // addr = 0x108
    data( 268, 17800 ); // addr = 0x10c
    data( 272,     9 ); // addr = 0x110 ... should never read ...

    // Send message to accumulate 4 elements

    check( 1, 1, 4, 0 );

    // Wait until result is ready

    wait_for_result();

    // Check result is correct

    check( 0, 1, 3'bx, 74500 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_4_directed_overflow
  //----------------------------------------------------------------------

  task test_case_4_directed_overflow();
    t.test_case_begin( "test_case_4_directed_overflow" );

    // Load test data into test memory

    data( 256, 32'h8123_4567 ); // addr = 0x100
    data( 260, 32'h1020_3040 ); // addr = 0x104
    data( 264, 32'h7fff_ffff ); // addr = 0x108
    data( 268, 32'h0101_0101 ); // addr = 0x10c
    data( 272,             9 ); // addr = 0x110 ... should never read ...

    // Send message to accumulate 4 elements

    check( 1, 1, 4, 0 );

    // Wait until result is ready

    wait_for_result();

    // Check result is correct
    // The accumulator returns the low 32 bits of the sum.

    check( 0, 1, 3'bx, 32'h1244_76a7 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_5_directed_carry
  //----------------------------------------------------------------------

  task test_case_5_directed_carry();
    t.test_case_begin( "test_case_5_directed_carry" );

    // Load test data into test memory

    data( 256, 32'hffff_ffff ); // addr = 0x100
    data( 260,             0 ); // addr = 0x104
    data( 264,             0 ); // addr = 0x108
    data( 268,             1 ); // addr = 0x10c
    data( 272,             9 ); // addr = 0x110 ... should never read ...

    // Send message to accumulate 4 elements

    check( 1, 1, 4, 0 );

    // Wait until result is ready

    wait_for_result();

    // Check result is correct

    check( 0, 1, 3'bx, 0 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_6_directed_size1
  //----------------------------------------------------------------------

  task test_case_6_directed_size1();
    t.test_case_begin( "test_case_6_directed_size1" );

    // Load test data into test memory

    data( 256, 5 ); // addr = 0x100
    data( 260, 2 ); // addr = 0x104 ... should never read ...

    // Send message to accumulate 1 element

    check( 1, 1, 1, 0 );

    // Wait until result is ready

    wait_for_result();

    // Check result is correct

    check( 0, 1, 3'bx, 5 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_7_directed_size3
  //----------------------------------------------------------------------

  task test_case_7_directed_size3();
    t.test_case_begin( "test_case_7_directed_size3" );

    // Load test data into test memory

    data( 256, 1 ); // addr = 0x100
    data( 260, 2 ); // addr = 0x104
    data( 264, 3 ); // addr = 0x108
    data( 268, 4 ); // addr = 0x10c ... should never read ...

    // Send message to accumulate 3 elements

    check( 1, 1, 3, 0 );

    // Wait until result is ready

    wait_for_result();

    // Check result is correct

    check( 0, 1, 3'bx, 6 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_8_directed_size7
  //----------------------------------------------------------------------

  task test_case_8_directed_size7();
    t.test_case_begin( "test_case_8_directed_size7" );

    // Load test data into test memory

    data( 256, 1 ); // addr = 0x100
    data( 260, 2 ); // addr = 0x104
    data( 264, 3 ); // addr = 0x108
    data( 268, 4 ); // addr = 0x10c
    data( 272, 5 ); // addr = 0x110
    data( 276, 6 ); // addr = 0x114
    data( 280, 7 ); // addr = 0x118
    data( 284, 8 ); // addr = 0x11c ... should never read ...

    // Send message to accumulate 7 elements

    check( 1, 1, 7, 0 );

    // Wait until result is ready

    wait_for_result();

    // Check result is correct

    check( 0, 1, 3'bx, 28 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_9_directed_idle
  //----------------------------------------------------------------------

  task test_case_9_directed_idle();
    t.test_case_begin( "test_case_9_directed_idle" );

    // Load test data into test memory

    data( 256, 1 ); // addr = 0x100
    data( 260, 2 ); // addr = 0x104
    data( 264, 3 ); // addr = 0x108
    data( 268, 4 ); // addr = 0x10c
    data( 272, 9 ); // addr = 0x110 ... should never read ...

    // Wait three idle cycles before sending the first message

    check( 0, 1, 3'bx, 0 );
    check( 0, 1, 3'bx, 0 );
    check( 0, 1, 3'bx, 0 );

    // Send the first message and check that accelerator is not ready

    check( 1, 1, 4, 0 );
    check( 0, 0, 3'bx, 32'h? );
    wait_for_result();

    // Check that the result stays ready for three idle cycles

    check( 0, 1, 3'bx, 10 );
    check( 0, 1, 3'bx, 10 );
    check( 0, 1, 3'bx, 10 );

    // Send the second message

    check( 1, 1, 2, 10 );

    // Check that the second message starts and completes

    check( 0, 0, 3'bx, 32'h? );
    wait_for_result();
    check( 0, 1, 3'bx, 3 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_10_directed_back_to_back
  //----------------------------------------------------------------------

  task test_case_10_directed_back_to_back();
    t.test_case_begin( "test_case_10_directed_back_to_back" );

    // Load test data into test memory

    data( 256, 1 ); // addr = 0x100
    data( 260, 2 ); // addr = 0x104
    data( 264, 3 ); // addr = 0x108
    data( 268, 4 ); // addr = 0x10c
    data( 272, 9 ); // addr = 0x110 ... should never read ...

    // Send the first message and check that the accelerator goes busy

    check( 1, 1, 4, 0 );
    check( 0, 0, 3'bx, 32'h? );
    wait_for_result();

    // Send the second message on the first ready cycle

    check( 1, 1, 2, 10 );

    // Check that the second message starts and completes

    check( 0, 0, 3'bx, 32'h? );
    wait_for_result();
    check( 0, 1, 3'bx, 3 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_11_directed_held_valid
  //----------------------------------------------------------------------

  task test_case_11_directed_held_valid();
    t.test_case_begin( "test_case_11_directed_held_valid" );

    // Load test data into test memory

    data( 256, 1 ); // addr = 0x100
    data( 260, 2 ); // addr = 0x104
    data( 264, 3 ); // addr = 0x108
    data( 268, 4 ); // addr = 0x10c
    data( 272, 9 ); // addr = 0x110 ... should never read ...

    // Send the first message and keep the second message valid while busy

    check( 1, 1, 4, 0 );
    check( 1, 0, 2, 32'h? );

    timeout = 0;
    while ( !in_rdy && ( timeout < 1000 ) ) begin
      check( 1, 0, 2, 32'h? );
      timeout = timeout + 1;
    end

    // Accept the pending message on the first ready cycle

    check( 1, 1, 2, 10 );

    // Check that the second message starts and completes

    check( 0, 0, 3'bx, 32'h? );
    wait_for_result();
    check( 0, 1, 3'bx, 3 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_12_directed_valid_pulse
  //----------------------------------------------------------------------

  task test_case_12_directed_valid_pulse();
    t.test_case_begin( "test_case_12_directed_valid_pulse" );

    // Load test data into test memory

    data( 256, 1 ); // addr = 0x100
    data( 260, 2 ); // addr = 0x104
    data( 264, 3 ); // addr = 0x108
    data( 268, 4 ); // addr = 0x10c
    data( 272, 9 ); // addr = 0x110 ... should never read ...

    // Send the first message and check that the accelerator goes busy

    check( 1, 1, 4, 0 );
    check( 0, 0, 3'bx, 32'h? );

    // Pulse valid for one busy cycle and withdraw it before ready

    check( 1, 0, 2, 32'h? );
    check( 0, 0, 3'bx, 32'h? );
    wait_for_result();

    // Check that the accelerator stays idle with the first result

    check( 0, 1, 3'bx, 10 );
    check( 0, 1, 3'bx, 10 );
    check( 0, 1, 3'bx, 10 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // main
  //----------------------------------------------------------------------

  initial begin
    t.test_bench_begin();

    if ((t.n <= 0) || (t.n == 1))  test_case_1_basic();
    if ((t.n <= 0) || (t.n == 2))  test_case_2_directed_small();
    if ((t.n <= 0) || (t.n == 3))  test_case_3_directed_large();
    if ((t.n <= 0) || (t.n == 4))  test_case_4_directed_overflow();
    if ((t.n <= 0) || (t.n == 5))  test_case_5_directed_carry();
    if ((t.n <= 0) || (t.n == 6))  test_case_6_directed_size1();
    if ((t.n <= 0) || (t.n == 7))  test_case_7_directed_size3();
    if ((t.n <= 0) || (t.n == 8))  test_case_8_directed_size7();
    if ((t.n <= 0) || (t.n == 9))  test_case_9_directed_idle();
    if ((t.n <= 0) || (t.n == 10)) test_case_10_directed_back_to_back();
    if ((t.n <= 0) || (t.n == 11)) test_case_11_directed_held_valid();
    if ((t.n <= 0) || (t.n == 12)) test_case_12_directed_valid_pulse();

    t.test_bench_end();
  end

endmodule
