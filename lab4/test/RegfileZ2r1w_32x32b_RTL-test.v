//========================================================================
// RegfileZ2r1w_32x32b_RTL-test
//========================================================================

`include "ece2300/ece2300-misc.v"
`include "ece2300/ece2300-test.v"
`include "lab4/RegfileZ2r1w_32x32b_RTL.v"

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

  `ECE2300_UNUSED( rst );

  //----------------------------------------------------------------------
  // Instantiate design under test
  //----------------------------------------------------------------------

  logic        wen;
  logic  [4:0] waddr;
  logic [31:0] wdata;
  logic  [4:0] raddr0;
  logic [31:0] rdata0;
  logic  [4:0] raddr1;
  logic [31:0] rdata1;

  RegfileZ2r1w_32x32b_RTL dut
  (
    .clk    (clk),
    .wen    (wen),
    .waddr  (waddr),
    .wdata  (wdata),
    .raddr0 (raddr0),
    .rdata0 (rdata0),
    .raddr1 (raddr1),
    .rdata1 (rdata1)
  );

  //----------------------------------------------------------------------
  // check
  //----------------------------------------------------------------------
  // The ECE 2300 test framework adds a 1 tau delay with respect to the
  // rising clock edge at the very beginning of the test bench. So if we
  // immediately set the inputs this will take effect 1 tau after the
  // clock edge. Then we wait 8 tau, check the outputs, and wait 2 tau
  // which means the next check will again start 1 tau after the rising
  // clock edge.

  task check
  (
    input logic        wen_,
    input logic  [4:0] waddr_,
    input logic [31:0] wdata_,
    input logic  [4:0] raddr0_,
    input logic [31:0] rdata0_,
    input logic  [4:0] raddr1_,
    input logic [31:0] rdata1_
  );
    if ( !t.failed ) begin
      t.num_checks += 1;

      wen    = wen_;
      waddr  = waddr_;
      wdata  = wdata_;
      raddr0 = raddr0_;
      raddr1 = raddr1_;

      #8;

      if ( t.n != 0 )
        $display( "%3d: %b %2d %h | %2d %2d > %h %h", t.cycles,
                  wen, waddr, wdata, raddr0, raddr1, rdata0, rdata1 );

      `ECE2300_CHECK_EQ( rdata0, rdata0_ );
      `ECE2300_CHECK_EQ( rdata1, rdata1_ );

      #2;

    end
  endtask

  //----------------------------------------------------------------------
  // test_case_1_basic
  //----------------------------------------------------------------------

  task test_case_1_basic();
    t.test_case_begin( "test_case_1_basic" );

    //    wen wa wdata  ra0 rdata0 ra1 rdata1
    check( 1, 1, 32'h0, 0,  32'h0, 0,  32'h0 );
    check( 1, 1, 32'h1, 1,  32'h0, 1,  32'h0 );
    check( 0, 1, 32'h0, 1,  32'h1, 1,  32'h1 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_2_directed_read_ports
  //----------------------------------------------------------------------

  task test_case_2_directed_read_ports();
    t.test_case_begin( "test_case_2_directed_read_ports" );

    //     wen wa  wdata    ra0 rdata0   ra1 rdata1
    check( 1,  5,  32'd100, 0,  32'd0,   0,  32'd0   );
    check( 1,  10, 32'd200, 5,  32'd100, 0,  32'd0   );
    check( 0,  0,  32'd0,   5,  32'd100, 10, 32'd200 );
    check( 0,  0,  32'd0,   10, 32'd200, 5,  32'd100 );
    check( 0,  0,  32'd0,   5,  32'd100, 5,  32'd100 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_3_directed_write_enable
  //----------------------------------------------------------------------

  task test_case_3_directed_write_enable();
    t.test_case_begin( "test_case_3_directed_write_enable" );

    //     wen wa wdata     ra0 rdata0    ra1 rdata1
    check( 1,  6, 32'd1234, 0,  32'd0,    0,  32'd0    );
    check( 0,  6, 32'd9999, 6,  32'd1234, 6,  32'd1234 );
    check( 0,  6, 32'd1,    6,  32'd1234, 0,  32'd0    );
    check( 1,  6, 32'd4321, 6,  32'd1234, 6,  32'd1234 );
    check( 0,  6, 32'd0,    6,  32'd4321, 6,  32'd4321 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_4_directed_register_zero
  //----------------------------------------------------------------------

  task test_case_4_directed_register_zero();
    t.test_case_begin( "test_case_4_directed_register_zero" );

    //     wen wa wdata         ra0 rdata0   ra1 rdata1
    check( 1,  3, 32'd77,       0,  32'd0,   0,  32'd0  );
    check( 1,  0, 32'd1234,     3,  32'd77,  0,  32'd0  );
    check( 0,  0, 32'd0,        0,  32'd0,   3,  32'd77 );
    check( 1,  0, 32'hffffffff, 0,  32'd0,   3,  32'd77 );
    check( 0,  0, 32'd0,        3,  32'd77,  0,  32'd0  );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_5_directed_read_during_write
  //----------------------------------------------------------------------

  task test_case_5_directed_read_during_write();
    t.test_case_begin( "test_case_5_directed_read_during_write" );

    //     wen wa wdata    ra0 rdata0   ra1 rdata1
    check( 1,  7, 32'd100, 0,  32'd0,   0,  32'd0   );
    check( 1,  7, 32'd200, 7,  32'd100, 7,  32'd100 );
    check( 1,  7, 32'd300, 7,  32'd200, 7,  32'd200 );
    check( 0,  7, 32'd999, 7,  32'd300, 7,  32'd300 );
    check( 0,  0, 32'd0,   7,  32'd300, 0,  32'd0   );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_6_directed_address_boundaries
  //----------------------------------------------------------------------

  task test_case_6_directed_address_boundaries();
    t.test_case_begin( "test_case_6_directed_address_boundaries" );

    //     wen wa  wdata          ra0 rdata0        ra1 rdata1
    check( 1,  31, 32'hffffffff,  0,  32'd0,        0,  32'd0        );
    check( 1,  16, 32'h80000000,  31, 32'hffffffff, 0,  32'd0        );
    check( 1,  1,  32'h12345678,  31, 32'hffffffff, 16, 32'h80000000 );
    check( 0,  0,  32'd0,         1,  32'h12345678, 31, 32'hffffffff );
    check( 0,  0,  32'd0,         16, 32'h80000000, 1,  32'h12345678 );

    t.test_case_end();
  endtask


  //----------------------------------------------------------------------
  // test_case_7_random
  //----------------------------------------------------------------------

  task test_case_7_random();
    integer i;

    logic [31:0] refr [0:31];

    logic        rand_wen;
    logic  [4:0] rand_waddr;
    logic  [31:0] rand_wdata;
    logic  [4:0] rand_raddr0;
    logic  [4:0] rand_raddr1;

    t.test_case_begin( "test_case_7_random" );

    refr[0] = 32'd0;

    for (i=1; i<32; i=i+1) begin
      refr[i] = 32'(i*100 + 7);
      check( 1'b1, 5'(i), refr[i],
             5'd0, 32'd0, 5'd0, 32'd0 );
    end

    for (i=0; i<50; i=i+1) begin

      rand_wen    = 1'($urandom(t.seed));
      rand_waddr  = 5'($urandom(t.seed));
      rand_wdata  = 32'($urandom(t.seed));
      rand_raddr0 = 5'($urandom(t.seed));
      rand_raddr1 = 5'($urandom(t.seed));

      if (i % 4 == 0)
        rand_raddr0 = rand_waddr;

      check( rand_wen, rand_waddr, rand_wdata,
             rand_raddr0, refr[rand_raddr0],
             rand_raddr1, refr[rand_raddr1] );

      if (rand_wen && (rand_waddr != 5'd0))
        refr[rand_waddr] = rand_wdata;

    end

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_8_xprop
  //----------------------------------------------------------------------

  task test_case_8_xprop();
    t.test_case_begin( "test_case_8_xprop" );

    //     wen   wa    wdata  ra0   rdata0 ra1   rdata1
    check( 1'bx, 5'bx, 32'bx, 5'bx, 32'bx, 5'bx, 32'bx );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // main
  //----------------------------------------------------------------------

  initial begin
    t.test_bench_begin();

    if ((t.n <= 0) || (t.n == 1)) test_case_1_basic();
    if ((t.n <= 0) || (t.n == 2)) test_case_2_directed_read_ports();
    if ((t.n <= 0) || (t.n == 3)) test_case_3_directed_write_enable();
    if ((t.n <= 0) || (t.n == 4)) test_case_4_directed_register_zero();
    if ((t.n <= 0) || (t.n == 5)) test_case_5_directed_read_during_write();
    if ((t.n <= 0) || (t.n == 6)) test_case_6_directed_address_boundaries();
    if ((t.n <= 0) || (t.n == 7)) test_case_7_random();
    if ((t.n <= 0) || (t.n == 8)) test_case_8_xprop();

    t.test_bench_end();
  end

endmodule

