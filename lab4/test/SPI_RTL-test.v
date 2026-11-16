//========================================================================
// SPI_RTL-test
//========================================================================

`include "ece2300/ece2300-test.v"
`include "lab4/SPI_RTL.v"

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

  logic        cs;
  logic        sclk;
  logic        mosi;
  logic        miso;

  logic        out_val;
  logic [47:0] out_msg;

  SPI_RTL dut
  (
    .clk        (clk),
    .rst        (rst),

    .cs         (cs),
    .sclk       (sclk),
    .mosi       (mosi),
    .miso       (miso),

    .out_val    (out_val),
    .out_msg    (out_msg)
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

  logic save_sclk;

  task check
  (
    input logic        cs_,
    input logic        sclk_,
    input logic        mosi_,

    input logic        out_val_,
    input logic [47:0] out_msg_
  );

    if ( !t.failed ) begin
      t.num_checks += 1;

      cs   = cs_;
      sclk = sclk_;
      mosi = mosi_;

      #8;

      if ( t.n != 0 ) begin
        if ( (sclk && !save_sclk) || cs ) begin

          $write( "%3d: %b ", t.cycles, cs );

          if ( !cs )
            $write( "%b %b %b", sclk, mosi, miso );
          else
            $write( "     " );

          if ( out_val )
            $write( " > %b %x\n", out_val, out_msg );
          else
            $write( " > \n" );
        end
      end

      `ECE2300_CHECK_EQ_HEX( miso,    0        );
      `ECE2300_CHECK_EQ_HEX( out_val, out_val_ );
      if ( out_val ) begin
        `ECE2300_CHECK_EQ_HEX( out_msg, out_msg_ );
      end

      #2;

      save_sclk = sclk_;

    end
  endtask

  //----------------------------------------------------------------------
  // check_spi
  //----------------------------------------------------------------------

  task check_spi
  (
    input logic [47:0] msg,
    input integer     half_period
  );
    if ( !t.failed ) begin
      //     ---- spi --- --- out ---
      //     cs sclk mosi val msg
      check( 1, 0,   0,   0,  48'hx );

      for ( int i = 0; i < 48; i = i + 1 ) begin
        for ( int k = 0; k < half_period; k = k + 1 ) begin
          check( 0, 0, msg[47-i], 0, 48'hx );
        end

        for ( int k = 0; k < half_period; k = k + 1 ) begin
          check( 0, 1, msg[47-i], 0, 48'hx );
        end
      end

      for ( int i = 0; i < half_period; i = i + 1 ) begin
        check( 0, 0, 0, 0, 48'hx );
      end

      //     ---- spi --- --- out ---
      //     cs sclk mosi val msg
      check( 1, 0,   0,   0,  48'hx );
      check( 1, 0,   0,   0,  48'hx );
      check( 1, 0,   0,   1,  msg );
      check( 1, 0,   0,   0,  48'hx );

    end
  endtask

  //----------------------------------------------------------------------
  // test_case_1_basic
  //----------------------------------------------------------------------

  task test_case_1_basic();
    t.test_case_begin( "test_case_1_basic" );

    // First three cycles the outputs are undefined because we
    // cannot reset the synchronizers

    //     --- spi ---- ---- out ----
    //     cs sclk mosi val   msg
    check( 1, 0,   0,   1'b?, 48'h? );
    check( 1, 0,   0,   1'b?, 48'h? );
    check( 1, 0,   0,   1'b?, 48'h? );

    //         msg                half_period
    check_spi( 48'h0000_0000_0001, 3 );
    check_spi( 48'h0000_0000_0002, 3 );
    check_spi( 48'h0000_0000_0003, 3 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_2_directed_period2
  //----------------------------------------------------------------------
  // This test will catch cases where CS, MOSI are synchronized but SCLK
  // is not synchronized.

  task test_case_2_directed_period2();
    t.test_case_begin( "test_case_2_directed_period2" );

    // First three cycles the outputs are undefined because we
    // cannot reset the synchronizers

    //     --- spi ---- ---- out ----
    //     cs sclk mosi val   msg
    check( 1, 0,   0,   1'b?, 48'h? );
    check( 1, 0,   0,   1'b?, 48'h? );
    check( 1, 0,   0,   1'b?, 48'h? );

    //         msg                half_period
    check_spi( 48'h0000_0000_0001, 1 );
    check_spi( 48'h0000_0000_0002, 1 );
    check_spi( 48'h0000_0000_0003, 1 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_3_directed_period4
  //----------------------------------------------------------------------
  // This test will catch cases where CS, SCLK are synchronized but MOSI
  // is not synchronized.

  task test_case_3_directed_period4();
    t.test_case_begin( "test_case_3_directed_period4" );

    // First three cycles the outputs are undefined because we
    // cannot reset the synchronizers

    //     --- spi ---- ---- out ----
    //     cs sclk mosi val   msg
    check( 1, 0,   0,   1'b?, 48'h? );
    check( 1, 0,   0,   1'b?, 48'h? );
    check( 1, 0,   0,   1'b?, 48'h? );

    //         msg                half_period
    check_spi( 48'h0000_0000_0001, 2 );
    check_spi( 48'h0000_0000_0002, 2 );
    check_spi( 48'h0000_0000_0003, 2 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_4_directed_extrema
  //----------------------------------------------------------------------

  task test_case_4_directed_extrema();
    t.test_case_begin( "test_case_4_directed_extrema" );

    // First three cycles the outputs are undefined because we
    // cannot reset the synchronizers

    //     --- spi ---- ---- out ----
    //     cs sclk mosi val   msg
    check( 1, 0,   0,   1'b?, 48'h? );
    check( 1, 0,   0,   1'b?, 48'h? );
    check( 1, 0,   0,   1'b?, 48'h? );

    //         msg                half_period
    check_spi( 48'hffff_ffff_ffff, 3 );
    check_spi( 48'h5555_5555_5555, 3 );
    check_spi( 48'haaaa_aaaa_aaaa, 3 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_5_directed_patterns
  //----------------------------------------------------------------------

  task test_case_5_directed_patterns();
    t.test_case_begin( "test_case_5_directed_patterns" );

    // First three cycles the outputs are undefined because we
    // cannot reset the synchronizers

    //     --- spi ---- ---- out ----
    //     cs sclk mosi val   msg
    check( 1, 0,   0,   1'b?, 48'h? );
    check( 1, 0,   0,   1'b?, 48'h? );
    check( 1, 0,   0,   1'b?, 48'h? );

    //         msg                half_period
    check_spi( 48'h0123_4567_89ab, 3 );
    check_spi( 48'hfedc_ba98_7654, 3 );
    check_spi( 48'h8000_0000_0000, 3 );
    check_spi( 48'h0000_0000_0001, 3 );
    check_spi( 48'h0102_0408_1020, 3 );

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_6_period6_random
  //----------------------------------------------------------------------

  logic [47:0] rand_msg;

  task test_case_6_period6_random();
    t.test_case_begin( "test_case_6_period6_random" );

    // First three cycles the outputs are undefined because we
    // cannot reset the synchronizers

    //     --- spi ---- ---- out ----
    //     cs sclk mosi val   msg
    check( 1, 0,   0,   1'b?, 48'h? );
    check( 1, 0,   0,   1'b?, 48'h? );
    check( 1, 0,   0,   1'b?, 48'h? );

    for (int i=0; i<15; i=i+1) begin

      // Generate a random 48-bit message

      rand_msg = { 16'($urandom(t.seed)), 32'($urandom(t.seed)) };

      // Send the message through the SPI

      check_spi( rand_msg, 3 );

    end

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_7_period8_random
  //----------------------------------------------------------------------

  task test_case_7_period8_random();
    t.test_case_begin( "test_case_7_period8_random" );

    // First three cycles the outputs are undefined because we
    // cannot reset the synchronizers

    //     --- spi ---- ---- out ----
    //     cs sclk mosi val   msg
    check( 1, 0,   0,   1'b?, 48'h? );
    check( 1, 0,   0,   1'b?, 48'h? );
    check( 1, 0,   0,   1'b?, 48'h? );

    for (int i=0; i<15; i=i+1) begin

      // Generate a random 48-bit message

      rand_msg = { 16'($urandom(t.seed)), 32'($urandom(t.seed)) };

      // Send the message through the SPI

      check_spi( rand_msg, 4 );

    end

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_8_period10_random
  //----------------------------------------------------------------------

  task test_case_8_period10_random();
    t.test_case_begin( "test_case_8_period10_random" );

    // First three cycles the outputs are undefined because we
    // cannot reset the synchronizers

    //     --- spi ---- ---- out ----
    //     cs sclk mosi val   msg
    check( 1, 0,   0,   1'b?, 48'h? );
    check( 1, 0,   0,   1'b?, 48'h? );
    check( 1, 0,   0,   1'b?, 48'h? );

    for (int i=0; i<15; i=i+1) begin

      // Generate a random 48-bit message

      rand_msg = { 16'($urandom(t.seed)), 32'($urandom(t.seed)) };

      // Send the message through the SPI

      check_spi( rand_msg, 5 );

    end

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // main
  //----------------------------------------------------------------------

  initial begin
    t.test_bench_begin();

    if ((t.n <= 0) || (t.n == 1)) test_case_1_basic();
    if ((t.n <= 0) || (t.n == 2)) test_case_2_directed_period2();
    if ((t.n <= 0) || (t.n == 3)) test_case_3_directed_period4();
    if ((t.n <= 0) || (t.n == 4)) test_case_4_directed_extrema();
    if ((t.n <= 0) || (t.n == 5)) test_case_5_directed_patterns();
    if ((t.n <= 0) || (t.n == 6)) test_case_6_period6_random();
    if ((t.n <= 0) || (t.n == 7)) test_case_7_period8_random();
    if ((t.n <= 0) || (t.n == 8)) test_case_8_period10_random();

    t.test_bench_end();
  end

endmodule
