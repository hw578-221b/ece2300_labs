//========================================================================
// MemoryBus-test
//========================================================================

`include "ece2300/ece2300-test.v"
`include "ece2300/TestMemory_512B.v"
`include "lab4/MemoryBus_RTL.v"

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

  logic        hmem_val;
  logic [31:0] hmem_addr;
  logic [31:0] hmem_wdata;

  logic        imem_val;
  logic [31:0] imem_addr;
  logic [31:0] imem_rdata;

  logic        dmem_val;
  logic        dmem_type;
  logic [31:0] dmem_addr;
  logic [31:0] dmem_wdata;
  logic [31:0] dmem_rdata;

  logic        mem0_val;
  logic        mem0_type;
  logic [31:0] mem0_addr;
  logic [31:0] mem0_wdata;
  logic [31:0] mem0_rdata;

  logic        mem1_val;
  logic        mem1_type;
  logic [31:0] mem1_addr;
  logic [31:0] mem1_wdata;
  logic [31:0] mem1_rdata;

  logic [31:0] in0, in1, in2, in3;
  logic [31:0] out0, out1, out2, out3;

  MemoryBus_RTL dut
  (
    .*
  );

  TestMemory mem
  (
    .*
  );

  //----------------------------------------------------------------------
  // hmem
  //----------------------------------------------------------------------

  task hmem
  (
    input logic        hmem_val_,
    input logic [31:0] hmem_addr_,
    input logic [31:0] hmem_wdata_
  );
    if ( !t.failed ) begin
      hmem_val   = hmem_val_;
      hmem_addr  = hmem_addr_;
      hmem_wdata = hmem_wdata_;
    end
  endtask

  //----------------------------------------------------------------------
  // imem
  //----------------------------------------------------------------------

  logic [31:0] imem_rdata_expected;

  task imem
  (
    input logic        imem_val_,
    input logic [31:0] imem_addr_,
    input logic [31:0] imem_rdata_
  );
    if ( !t.failed ) begin
      imem_val  = imem_val_;
      imem_addr = imem_addr_;

      imem_rdata_expected = imem_rdata_;
    end
  endtask

  //----------------------------------------------------------------------
  // dmem
  //----------------------------------------------------------------------

  logic [31:0] dmem_rdata_expected;

  task dmem
  (
    input logic        dmem_val_,
    input logic        dmem_type_,
    input logic [31:0] dmem_addr_,
    input logic [31:0] dmem_wdata_,
    input logic [31:0] dmem_rdata_
  );
    if ( !t.failed ) begin
      dmem_val   = dmem_val_;
      dmem_type  = dmem_type_;
      dmem_addr  = dmem_addr_;
      dmem_wdata = dmem_wdata_;

      dmem_rdata_expected = dmem_rdata_;
    end
  endtask

  //----------------------------------------------------------------------
  // io
  //----------------------------------------------------------------------

  logic [31:0] out0_expected;
  logic [31:0] out1_expected;
  logic [31:0] out2_expected;
  logic [31:0] out3_expected;

  task io
  (
    input logic [31:0] in0_,
    input logic [31:0] in1_,
    input logic [31:0] in2_,
    input logic [31:0] in3_,

    input logic [31:0] out0_,
    input logic [31:0] out1_,
    input logic [31:0] out2_,
    input logic [31:0] out3_
  );
    if ( !t.failed ) begin
      in0 = in0_;
      in1 = in1_;
      in2 = in2_;
      in3 = in3_;

      out0_expected = out0_;
      out1_expected = out1_;
      out2_expected = out2_;
      out3_expected = out3_;
    end
  endtask

  //----------------------------------------------------------------------
  // defaults
  //----------------------------------------------------------------------
  // Set hmem, imem, dmem, and io to default values

  task defaults();

    //     val type addr     wdata          rdata
    hmem ( 0,       32'h000, 32'h0000_0000                );
    imem ( 0,       32'h000,                32'h?         );
    dmem ( 0,  0,   32'h000, 32'h0000_0000, 32'h?         );
    //     in0 in1 in2 in3 out0 out1 out2 out3
    io   ( 0,  0,  0,  0,  0,   0,   0,   0   );

  endtask

  //----------------------------------------------------------------------
  // check
  //----------------------------------------------------------------------

  task check();

    if ( !t.failed ) begin
      t.num_checks += 1;

      #8;

      if ( t.n != 0 ) begin
        $write( "%3d: ", t.cycles );

        if ( hmem_val )
          $write( "wr:%h", 12'(hmem_addr) );
        else
          $write( "      " );

        $write( "|" );

        if ( imem_val )
          $write( "rd:%h", 12'(imem_addr) );
        else
          $write( "      " );

        $write( "|" );

        if ( dmem_val ) begin
          if ( dmem_type == 0 )
            $write( "rd:%h", 12'(dmem_addr) );
          else
            $write( "wr:%h", 12'(dmem_addr) );
        end
        else
          $write( "      " );

        $write( " > " );

        if ( mem0_val ) begin
          if ( mem0_type == 0 )
            $write( "rd:%h", 12'(mem0_addr) );
          else
            $write( "wr:%h", 12'(mem0_addr) );
        end
        else
          $write( "      " );

        $write( "|" );

        if ( mem1_val ) begin
          if ( mem1_type == 0 )
            $write( "rd:%h", 12'(mem1_addr) );
          else
            $write( "wr:%h", 12'(mem1_addr) );
        end
        else
          $write( "      " );

        $write(" [%h|%h|%h|%h]", 8'(in0), 8'(in1), 8'(in2), 8'(in3) );
        $write(" [%h|%h|%h|%h]", 8'(out0), 8'(out1), 8'(out2), 8'(out3) );
        $write( "\n" );

      end

      `ECE2300_CHECK_EQ_HEX( imem_rdata, imem_rdata_expected );
      `ECE2300_CHECK_EQ_HEX( dmem_rdata, dmem_rdata_expected );

      `ECE2300_CHECK_EQ_HEX( out0, out0_expected );
      `ECE2300_CHECK_EQ_HEX( out1, out1_expected );
      `ECE2300_CHECK_EQ_HEX( out2, out2_expected );
      `ECE2300_CHECK_EQ_HEX( out3, out3_expected );

      if ( hmem_val ) begin
        `ECE2300_CHECK_EQ_HEX( mem0_val,   1'b1       );
        `ECE2300_CHECK_EQ_HEX( mem0_type,  1'b1       );
        `ECE2300_CHECK_EQ_HEX( mem0_addr,  hmem_addr  );
        `ECE2300_CHECK_EQ_HEX( mem0_wdata, hmem_wdata );
      end
      else if ( imem_val ) begin
        `ECE2300_CHECK_EQ_HEX( mem0_val,   1'b1       );
        `ECE2300_CHECK_EQ_HEX( mem0_type,  1'b0       );
        `ECE2300_CHECK_EQ_HEX( mem0_addr,  imem_addr  );
        `ECE2300_CHECK_EQ_HEX( mem0_rdata, imem_rdata );
      end
      else begin
        `ECE2300_CHECK_EQ_HEX( mem0_val,   1'b0       );
      end

      if ( dmem_val ) begin
        if ( dmem_addr < 32'h200 ) begin
          `ECE2300_CHECK_EQ_HEX( mem1_val,   1'b1       );
          `ECE2300_CHECK_EQ_HEX( mem1_type,  dmem_type  );
          `ECE2300_CHECK_EQ_HEX( mem1_addr,  dmem_addr  );
          `ECE2300_CHECK_EQ_HEX( mem1_wdata, dmem_wdata );
          `ECE2300_CHECK_EQ_HEX( mem1_rdata, dmem_rdata );
        end
      end
      else begin
        `ECE2300_CHECK_EQ_HEX( mem1_val,   1'b0       );
      end

      #2;

      // Set hmem, imem, dmem, and io to default values after every check

      defaults();

    end

  endtask

  //----------------------------------------------------------------------
  // test_case_1_basic
  //----------------------------------------------------------------------

  task test_case_1_basic();
    t.test_case_begin( "test_case_1_basic" );

    defaults();

    //     val type addr     wdata          rdata
    hmem ( 0,       'x,      'x                           ); check();
    hmem ( 1,       32'h000, 32'h0000_0000                ); check();
    hmem ( 0,       'x,      'x                           ); check();

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_2_hmem
  //----------------------------------------------------------------------

  task test_case_2_hmem();
    t.test_case_begin( "test_case_2_hmem" );

    defaults();

    //     val type addr     wdata          rdata
    hmem ( 0,       'x,      'x                           ); check();
    hmem ( 1,       32'h000, 32'h0a0a_0a0a                ); check();
    hmem ( 1,       32'h004, 32'h0b0b_0b0b                ); check();
    hmem ( 1,       32'h008, 32'h0c0c_0c0c                ); check();
    hmem ( 1,       32'h00c, 32'h0d0d_0d0d                ); check();
    hmem ( 0,       'x,      'x                           ); check();

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_3_imem
  //----------------------------------------------------------------------

  task test_case_3_imem();
    t.test_case_begin( "test_case_3_imem" );

    defaults();

    //     val type addr     wdata          rdata
    hmem ( 0,       'x,      'x                           ); check();
    hmem ( 1,       32'h010, 32'h0a0a_0a0a                ); check();
    hmem ( 1,       32'h014, 32'h0b0b_0b0b                ); check();
    hmem ( 1,       32'h018, 32'h0c0c_0c0c                ); check();
    hmem ( 1,       32'h01c, 32'h0d0d_0d0d                ); check();
    hmem ( 0,       'x,      'x                           ); check();
    imem ( 1,       32'h010,                32'h0a0a_0a0a ); check();
    imem ( 1,       32'h014,                32'h0b0b_0b0b ); check();
    imem ( 1,       32'h018,                32'h0c0c_0c0c ); check();
    imem ( 1,       32'h01c,                32'h0d0d_0d0d ); check();
    imem ( 0,       'x,                     32'h?         ); check();

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_4_dmem_rd
  //----------------------------------------------------------------------

  task test_case_4_dmem_rd();
    t.test_case_begin( "test_case_4_dmem_rd" );

    defaults();

    //     val type addr     wdata          rdata
    hmem ( 0,       'x,      'x                           ); check();
    hmem ( 1,       32'h020, 32'h0a0a_0a0a                ); check();
    hmem ( 1,       32'h024, 32'h0b0b_0b0b                ); check();
    hmem ( 1,       32'h028, 32'h0c0c_0c0c                ); check();
    hmem ( 1,       32'h02c, 32'h0d0d_0d0d                ); check();
    hmem ( 0,       'x,      'x                           ); check();
    dmem ( 1,  0,   32'h020, 'x,            32'h0a0a_0a0a ); check();
    dmem ( 1,  0,   32'h024, 'x,            32'h0b0b_0b0b ); check();
    dmem ( 1,  0,   32'h028, 'x,            32'h0c0c_0c0c ); check();
    dmem ( 1,  0,   32'h02c, 'x,            32'h0d0d_0d0d ); check();
    dmem ( 0,  'x,  'x,      'x,            32'h?         ); check();

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_5_dmem_wr
  //----------------------------------------------------------------------

  task test_case_5_dmem_wr();
    t.test_case_begin( "test_case_5_dmem_wr" );

    defaults();

    //     val type addr     wdata          rdata
    dmem ( 0,  'x,  'x,      'x,            32'h?         ); check();
    dmem ( 1,  1,   32'h030, 32'h0a0a_0a0a, 32'h?         ); check();
    dmem ( 1,  1,   32'h034, 32'h0b0b_0b0b, 32'h?         ); check();
    dmem ( 1,  1,   32'h038, 32'h0c0c_0c0c, 32'h?         ); check();
    dmem ( 1,  1,   32'h03c, 32'h0d0d_0d0d, 32'h?         ); check();
    dmem ( 0,  'x,  'x,      'x,            32'h?         ); check();
    dmem ( 1,  0,   32'h030, 'x,            32'h0a0a_0a0a ); check();
    dmem ( 1,  0,   32'h034, 'x,            32'h0b0b_0b0b ); check();
    dmem ( 1,  0,   32'h038, 'x,            32'h0c0c_0c0c ); check();
    dmem ( 1,  0,   32'h03c, 'x,            32'h0d0d_0d0d ); check();
    dmem ( 0,  'x,  'x,      'x,            32'h?         ); check();

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_6_imem_dmem_rd
  //----------------------------------------------------------------------

  task test_case_6_imem_dmem_rd();
    t.test_case_begin( "test_case_6_imem_dmem_rd" );

    defaults();

    //     val type addr     wdata          rdata
    hmem ( 0,       'x,      'x                           ); check();
    hmem ( 1,       32'h040, 32'h0a0a_0a0a                ); check();
    hmem ( 1,       32'h044, 32'h0b0b_0b0b                ); check();
    hmem ( 1,       32'h048, 32'h0c0c_0c0c                ); check();
    hmem ( 1,       32'h04c, 32'h0d0d_0d0d                ); check();
    hmem ( 0,       'x,      'x                           ); check();

    imem ( 1,       32'h040,                32'h0a0a_0a0a );
    dmem ( 1,  0,   32'h040, 'x,            32'h0a0a_0a0a ); check();
    imem ( 1,       32'h044,                32'h0b0b_0b0b );
    dmem ( 1,  0,   32'h044, 'x,            32'h0b0b_0b0b ); check();
    imem ( 1,       32'h048,                32'h0c0c_0c0c );
    dmem ( 1,  0,   32'h048, 'x,            32'h0c0c_0c0c ); check();
    imem ( 1,       32'h04c,                32'h0d0d_0d0d );
    dmem ( 1,  0,   32'h04c, 'x,            32'h0d0d_0d0d ); check();

    imem ( 1,       32'h04c,                32'h0d0d_0d0d );
    dmem ( 1,  0,   32'h040, 'x,            32'h0a0a_0a0a ); check();
    imem ( 1,       32'h048,                32'h0c0c_0c0c );
    dmem ( 1,  0,   32'h044, 'x,            32'h0b0b_0b0b ); check();
    imem ( 1,       32'h044,                32'h0b0b_0b0b );
    dmem ( 1,  0,   32'h048, 'x,            32'h0c0c_0c0c ); check();
    imem ( 1,       32'h040,                32'h0a0a_0a0a );
    dmem ( 1,  0,   32'h04c, 'x,            32'h0d0d_0d0d ); check();

    dmem ( 0,  'x,  'x,      'x,            32'h?         ); check();

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_7_imem_dmem_wr
  //----------------------------------------------------------------------

  task test_case_7_imem_dmem_wr();
    t.test_case_begin( "test_case_7_imem_dmem_wr" );

    defaults();

    //     val type addr     wdata          rdata
    hmem ( 0,       'x,      'x                           ); check();
    hmem ( 1,       32'h050, 32'h0a0a_0a0a                ); check();
    hmem ( 1,       32'h054, 32'h0b0b_0b0b                ); check();
    hmem ( 1,       32'h058, 32'h0c0c_0c0c                ); check();
    hmem ( 1,       32'h05c, 32'h0d0d_0d0d                ); check();
    hmem ( 0,       'x,      'x                           ); check();

    imem ( 1,       32'h050,                32'h0a0a_0a0a );
    dmem ( 1,  1,   32'h060, 32'h0101_0101, 32'h?         ); check();
    imem ( 1,       32'h054,                32'h0b0b_0b0b );
    dmem ( 1,  1,   32'h064, 32'h0202_0202, 32'h?         ); check();
    imem ( 1,       32'h058,                32'h0c0c_0c0c );
    dmem ( 1,  1,   32'h068, 32'h0303_0303, 32'h?         ); check();
    imem ( 1,       32'h05c,                32'h0d0d_0d0d );
    dmem ( 1,  1,   32'h06c, 32'h0404_0404, 32'h?         ); check();

    imem ( 1,       32'h060,                32'h0101_0101 );
    dmem ( 1,  1,   32'h050, 32'h0505_0505, 32'h?         ); check();
    imem ( 1,       32'h064,                32'h0202_0202 );
    dmem ( 1,  1,   32'h054, 32'h0606_0606, 32'h?         ); check();
    imem ( 1,       32'h068,                32'h0303_0303 );
    dmem ( 1,  1,   32'h058, 32'h0707_0707, 32'h?         ); check();
    imem ( 1,       32'h06c,                32'h0404_0404 );
    dmem ( 1,  1,   32'h05c, 32'h0808_0808, 32'h?         ); check();

    dmem ( 0,  'x,  'x,      'x,            32'h?         ); check();

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_8_imem_dmem_stream
  //----------------------------------------------------------------------

  task test_case_8_imem_dmem_stream();
    t.test_case_begin( "test_case_8_imem_dmem_stream" );

    defaults();

    //     val type addr     wdata          rdata
    imem ( 0,       32'h000,                32'h?         );
    dmem ( 1,  1,   32'h070, 32'h0101_0101, 32'h?         ); check();
    imem ( 1,       32'h070,                32'h0101_0101 );
    dmem ( 1,  1,   32'h074, 32'h0202_0202, 32'h?         ); check();
    imem ( 1,       32'h074,                32'h0202_0202 );
    dmem ( 1,  1,   32'h070, 32'h0303_0303, 32'h?         ); check();
    imem ( 1,       32'h070,                32'h0303_0303 );
    dmem ( 1,  1,   32'h074, 32'h0404_0404, 32'h?         ); check();
    imem ( 1,       32'h074,                32'h0404_0404 );
    dmem ( 1,  1,   32'h070, 32'h0505_0505, 32'h?         ); check();
    imem ( 1,       32'h070,                32'h0505_0505 );

    dmem ( 0,  'x,  'x,      'x,            32'h?         ); check();

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_9_dmem_in
  //----------------------------------------------------------------------

  task test_case_9_dmem_in();
    t.test_case_begin( "test_case_9_dmem_in" );

    defaults();

    //     val type addr     wdata          rdata                --- in ---- --- out ---
    dmem ( 0,  'x,  'x,      'x,            32'h?         ); io( 0, 0, 0, 0, 0, 0, 0, 0 ); check();
    dmem ( 1,  0,   32'h200, 'x,            32'h0000_0001 ); io( 1, 0, 0, 0, 0, 0, 0, 0 ); check();
    dmem ( 1,  0,   32'h204, 'x,            32'h0000_0002 ); io( 0, 2, 0, 0, 0, 0, 0, 0 ); check();
    dmem ( 1,  0,   32'h208, 'x,            32'h0000_0003 ); io( 0, 0, 3, 0, 0, 0, 0, 0 ); check();
    dmem ( 1,  0,   32'h20c, 'x,            32'h0000_0004 ); io( 0, 0, 0, 4, 0, 0, 0, 0 ); check();
    dmem ( 0,  'x,  'x,      'x,            32'h?         ); io( 0, 0, 0, 0, 0, 0, 0, 0 ); check();
    dmem ( 1,  0,   32'h200, 'x,            32'h0000_0005 ); io( 5, 0, 0, 0, 0, 0, 0, 0 ); check();
    dmem ( 1,  0,   32'h204, 'x,            32'h0000_0006 ); io( 0, 6, 0, 0, 0, 0, 0, 0 ); check();
    dmem ( 1,  0,   32'h208, 'x,            32'h0000_0007 ); io( 0, 0, 7, 0, 0, 0, 0, 0 ); check();
    dmem ( 1,  0,   32'h20c, 'x,            32'h0000_0008 ); io( 0, 0, 0, 8, 0, 0, 0, 0 ); check();
    dmem ( 0,  'x,  'x,      'x,            32'h?         ); io( 0, 0, 0, 0, 0, 0, 0, 0 ); check();

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_10_dmem_out
  //----------------------------------------------------------------------

  task test_case_10_dmem_out();
    t.test_case_begin( "test_case_10_dmem_out" );

    defaults();

    //     val type addr     wdata          rdata                --- in ---- --- out ---
    dmem ( 0,  'x,  'x,      'x,            32'h?         ); io( 0, 0, 0, 0, 0, 0, 0, 0 ); check();
    dmem ( 1,  1,   32'h210, 32'h0000_0001, 32'h?         ); io( 0, 0, 0, 0, 0, 0, 0, 0 ); check();
    dmem ( 1,  1,   32'h214, 32'h0000_0002, 32'h?         ); io( 0, 0, 0, 0, 1, 0, 0, 0 ); check();
    dmem ( 1,  1,   32'h218, 32'h0000_0003, 32'h?         ); io( 0, 0, 0, 0, 1, 2, 0, 0 ); check();
    dmem ( 1,  1,   32'h21c, 32'h0000_0004, 32'h?         ); io( 0, 0, 0, 0, 1, 2, 3, 0 ); check();
    dmem ( 0,  'x,  'x,      'x,            32'h?         ); io( 0, 0, 0, 0, 1, 2, 3, 4 ); check();
    dmem ( 1,  1,   32'h210, 32'h0000_0005, 32'h?         ); io( 0, 0, 0, 0, 1, 2, 3, 4 ); check();
    dmem ( 1,  1,   32'h214, 32'h0000_0006, 32'h?         ); io( 0, 0, 0, 0, 5, 2, 3, 4 ); check();
    dmem ( 1,  1,   32'h218, 32'h0000_0007, 32'h?         ); io( 0, 0, 0, 0, 5, 6, 3, 4 ); check();
    dmem ( 1,  1,   32'h21c, 32'h0000_0008, 32'h?         ); io( 0, 0, 0, 0, 5, 6, 7, 4 ); check();
    dmem ( 0,  'x,  'x,      'x,            32'h?         ); io( 0, 0, 0, 0, 5, 6, 7, 8 ); check();

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // test_case_11_random
  //----------------------------------------------------------------------

  localparam MEM_SIZE = 2**7;

  logic [31:0] rand_mem [MEM_SIZE];

  logic        rand_imem_val;
  logic [31:0] rand_imem_addr;
  logic [31:0] rand_imem_rdata;

  logic        rand_dmem_val;
  logic        rand_dmem_type;
  logic [31:0] rand_dmem_addr;
  logic [31:0] rand_dmem_wdata;
  logic [31:0] rand_dmem_rdata;

  logic        rand_hmem_val;
  logic [31:0] rand_hmem_addr;
  logic [31:0] rand_hmem_wdata;

  logic [31:0] rand_in0;
  logic [31:0] rand_in1;
  logic [31:0] rand_in2;
  logic [31:0] rand_in3;

  logic [31:0] rand_out0;
  logic [31:0] rand_out1;
  logic [31:0] rand_out2;
  logic [31:0] rand_out3;

  logic [31:0] rand_out_regs [4];

  task test_case_11_random();
    t.test_case_begin( "test_case_11_random" );

    defaults();

    // initialize memories with random data

    for ( int i = 0; i < MEM_SIZE; i = i+1 ) begin
      rand_mem[i] = 32'($urandom(t.seed));
      mem.write( 32'(i << 2), rand_mem[i] );
    end

    // zero initialize external output registers

    rand_out_regs[0] = 32'b0;
    rand_out_regs[1] = 32'b0;
    rand_out_regs[2] = 32'b0;
    rand_out_regs[3] = 32'b0;

    // random test loop

    for ( int i = 0; i < 999; i = i+1 ) begin

      // Generate random values for all inputs

      rand_imem_val   = 1'($urandom(t.seed));
      rand_imem_addr  = { 23'b0, 7'($urandom(t.seed)), 2'b0 };

      rand_hmem_val   = !rand_imem_val;
      rand_hmem_addr  = { 23'b0, 7'($urandom(t.seed)), 2'b0 };
      rand_hmem_wdata = 32'($urandom(t.seed));

      rand_dmem_val   = 1'($urandom(t.seed));
      rand_dmem_addr  = { 23'b0, 7'($urandom(t.seed)), 2'b0 };
      rand_dmem_type  = 1'($urandom(t.seed));
      rand_dmem_wdata = 32'($urandom(t.seed));

      rand_in0 = 32'($urandom(t.seed));
      rand_in1 = 32'($urandom(t.seed));
      rand_in2 = 32'($urandom(t.seed));
      rand_in3 = 32'($urandom(t.seed));

      // Randomly access io

      if ( 3'($urandom(t.seed)) == 0 ) begin
        case ( 3'($urandom(t.seed)) )
          0 : begin rand_dmem_type = 0; rand_dmem_addr = 32'h200; end
          1 : begin rand_dmem_type = 0; rand_dmem_addr = 32'h204; end
          2 : begin rand_dmem_type = 0; rand_dmem_addr = 32'h208; end
          3 : begin rand_dmem_type = 0; rand_dmem_addr = 32'h20c; end
          4 : begin rand_dmem_type = 1; rand_dmem_addr = 32'h210; end
          5 : begin rand_dmem_type = 1; rand_dmem_addr = 32'h214; end
          6 : begin rand_dmem_type = 1; rand_dmem_addr = 32'h218; end
          7 : begin rand_dmem_type = 1; rand_dmem_addr = 32'h21c; end
          default: rand_dmem_addr = 'x;
        endcase
      end

      // Need to make sure never accessing the same address

      if ( rand_hmem_val && rand_dmem_val ) begin
        if ( rand_hmem_addr == rand_dmem_addr )
          rand_dmem_val = 0;
      end

      if ( rand_imem_val && rand_dmem_val ) begin
        if ( rand_imem_addr == rand_dmem_addr )
          rand_dmem_val = 0;
      end

      // Determine correct answer

      rand_out0 = rand_out_regs[0];
      rand_out1 = rand_out_regs[1];
      rand_out2 = rand_out_regs[2];
      rand_out3 = rand_out_regs[3];

      if ( rand_imem_val )
        rand_imem_rdata = rand_mem[rand_imem_addr[$clog2(MEM_SIZE)+1:2]];
      else
        rand_imem_rdata = 32'h?;

      if ( rand_dmem_val && (rand_dmem_type == 0) ) begin
        if ( rand_dmem_addr < 32'h200 )
          rand_dmem_rdata = rand_mem[rand_dmem_addr[$clog2(MEM_SIZE)+1:2]];
        else if ( rand_dmem_addr == 32'h200 )
          rand_dmem_rdata = rand_in0;
        else if ( rand_dmem_addr == 32'h204 )
          rand_dmem_rdata = rand_in1;
        else if ( rand_dmem_addr == 32'h208 )
          rand_dmem_rdata = rand_in2;
        else if ( rand_dmem_addr == 32'h20c )
          rand_dmem_rdata = rand_in3;
      end
      else
        rand_dmem_rdata = 32'h?;

      // Check DUT output matches correct answer

      hmem ( rand_hmem_val, rand_hmem_addr, rand_hmem_wdata );
      imem ( rand_imem_val, rand_imem_addr, rand_imem_rdata );
      dmem ( rand_dmem_val, rand_dmem_type, rand_dmem_addr, rand_dmem_wdata, rand_dmem_rdata);
      io   ( rand_in0, rand_in1, rand_in2, rand_in3, rand_out0, rand_out1, rand_out2, rand_out3 );
      check();

      // Update memory and output registers

      if ( rand_hmem_val )
        rand_mem[rand_hmem_addr[$clog2(MEM_SIZE)+1:2]] = rand_hmem_wdata;

      if ( rand_dmem_val && (rand_dmem_type == 1) ) begin
        if ( rand_dmem_addr < 32'h200 )
          rand_mem[rand_dmem_addr[$clog2(MEM_SIZE)+1:2]] = rand_dmem_wdata;
        else if ( rand_dmem_addr == 32'h210 )
          rand_out_regs[0] = rand_dmem_wdata;
        else if ( rand_dmem_addr == 32'h214 )
          rand_out_regs[1] = rand_dmem_wdata;
        else if ( rand_dmem_addr == 32'h218 )
          rand_out_regs[2] = rand_dmem_wdata;
        else if ( rand_dmem_addr == 32'h21c )
          rand_out_regs[3] = rand_dmem_wdata;
      end

    end

    t.test_case_end();
  endtask

  //----------------------------------------------------------------------
  // main
  //----------------------------------------------------------------------

  initial begin
    t.test_bench_begin();

    if ((t.n <= 0) || (t.n == 1))  test_case_1_basic();
    if ((t.n <= 0) || (t.n == 2))  test_case_2_hmem();
    if ((t.n <= 0) || (t.n == 3))  test_case_3_imem();
    if ((t.n <= 0) || (t.n == 4))  test_case_4_dmem_rd();
    if ((t.n <= 0) || (t.n == 5))  test_case_5_dmem_wr();
    if ((t.n <= 0) || (t.n == 6))  test_case_6_imem_dmem_rd();
    if ((t.n <= 0) || (t.n == 7))  test_case_7_imem_dmem_wr();
    if ((t.n <= 0) || (t.n == 8))  test_case_8_imem_dmem_stream();
    if ((t.n <= 0) || (t.n == 9))  test_case_9_dmem_in();
    if ((t.n <= 0) || (t.n == 10)) test_case_10_dmem_out();
    if ((t.n <= 0) || (t.n == 11)) test_case_11_random();

    t.test_bench_end();
  end

endmodule
