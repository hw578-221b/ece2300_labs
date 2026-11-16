//========================================================================
// ProcScycle-bus-spi-test.v
//========================================================================

`include "ece2300/ece2300-test.v"
`include "ece2300/ece2300-misc.v"
`include "ece2300/TestMemory_512B.v"
`include "lab4/ProcScycle.v"
`include "lab4/MemoryBus_RTL.v"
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

  // Processor signals

  logic        imem_val;
  logic        imem_wait;
  logic [31:0] imem_addr;
  logic [31:0] imem_rdata;

  logic        dmem_val;
  logic        dmem_wait;
  logic        dmem_type;
  logic [31:0] dmem_addr;
  logic [31:0] dmem_wdata;
  logic [31:0] dmem_rdata;

  logic        trace_val;
  logic [31:0] trace_pc;
  logic        trace_wen;
  logic [4:0]  trace_wreg;
  logic [31:0] trace_wdata;

  // Test memory signals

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

  // I/O signals

  logic [31:0] in0;
  logic [31:0] in1;
  logic [31:0] in2;
  logic [31:0] in3;

  logic [31:0] out0;
  logic [31:0] out1;
  logic [31:0] out2;
  logic [31:0] out3;

  assign in0 = 32'b0;
  assign in1 = 32'b0;
  assign in2 = 32'b0;
  assign in3 = 32'b0;

  `ECE2300_UNUSED(out0);
  `ECE2300_UNUSED(out1);
  `ECE2300_UNUSED(out2);
  `ECE2300_UNUSED(out3);

  // SPI signals

  logic        cs;
  logic        sclk;
  logic        mosi;
  logic        miso;
  `ECE2300_UNUSED(miso);

  logic        out_val;
  logic [47:0] out_msg;

  // Host signals

  logic        hmem_val;
  logic [31:0] hmem_addr;
  logic [31:0] hmem_wdata;

  assign hmem_val   = out_val;
  assign hmem_addr  = { 16'b0, out_msg[47:32] };
  assign hmem_wdata = out_msg[31:0];

  // Go signal

  logic        go_;
  logic        go_req;

  assign imem_wait = ~go_;
  assign dmem_wait = ~go_;

  // Instantiate modules

  ProcScycle proc
  (
    .*
  );

  TestMemory mem
  (
    .*
  );

  MemoryBus_RTL bus
  (
    .*
  );

  SPI_RTL spi
  (
    .*
  );

  //----------------------------------------------------------------------
  // check
  //----------------------------------------------------------------------

  TinyRV1 tinyrv1();

  task check_trace
  (
    input logic [31:0] pc,
    input logic        wen,
    input logic  [4:0] wreg,
    input logic [31:0] wdata
  );
    if ( !t.failed ) begin
      t.num_checks += 1;

      #8;

      while ( !trace_val ) begin
        if ( t.n != 0 )
          $display( "%3d: %x #", t.cycles, trace_pc );
        #10;
      end

      if ( t.n != 0 ) begin
        if ( trace_wen )
          $display( "%3d: %h %-s %02d %h", t.cycles,
                    trace_pc, tinyrv1.disasm( imem_addr, imem_rdata ),
                    trace_wreg, trace_wdata );
        else
          $display( "%3d: %x %-s ", t.cycles,
                    trace_pc, tinyrv1.disasm( imem_addr, imem_rdata ));
      end

      `ECE2300_CHECK_EQ_HEX( trace_pc, pc );
      `ECE2300_CHECK_EQ_HEX( trace_wen, wen  );
      if ( wen )
        `ECE2300_CHECK_EQ_HEX( trace_wreg, wreg );
      if ( wen && (wreg > 0) )
        `ECE2300_CHECK_EQ_HEX( trace_wdata, wdata );

      #2;

    end
  endtask

  //----------------------------------------------------------------------
  // asm
  //----------------------------------------------------------------------

  logic [15:0] spi_addr_unused;
  `ECE2300_UNUSED(spi_addr_unused);

  task asm
  (
    input logic [31:0] addr,
    input string str
  );
    if ( !t.failed ) begin
      logic [47:0] msg;

      spi_addr_unused = addr[31:16];
      msg = { addr[15:0], tinyrv1.asm( addr, str ) };

      cs = 1'b0;
      #20;

      for ( int i = 47; i >= 0; i = i - 1 ) begin
        mosi = msg[i];
        #20;
        sclk = 1'b1;
        #20;
        sclk = 1'b0;
      end

      cs = 1'b1;
      #20;
      `ECE2300_CHECK_EQ_HEX( imem_addr, 32'h0 );
      `ECE2300_CHECK_EQ( trace_val, 1'b0 );
      #20;
    end
  endtask

  //----------------------------------------------------------------------
  // data
  //----------------------------------------------------------------------

  task data
  (
    input logic [31:0] addr,
    input logic [31:0] data_
  );
    if ( !t.failed ) begin
      logic [47:0] msg;

      spi_addr_unused = addr[31:16];
      msg = { addr[15:0], data_ };

      cs = 1'b0;
      #20;

      for ( int i = 47; i >= 0; i = i - 1 ) begin
        mosi = msg[i];
        #20;
        sclk = 1'b1;
        #20;
        sclk = 1'b0;
      end

      cs = 1'b1;
      #20;
      `ECE2300_CHECK_EQ_HEX( imem_addr, 32'h0 );
      `ECE2300_CHECK_EQ( trace_val, 1'b0 );
      #20;
    end
  endtask

  //----------------------------------------------------------------------
  // go
  //----------------------------------------------------------------------

  always_ff @(posedge clk) begin
    if ( rst ) begin
      go_ <= 1'b0;
    end
    else if ( go_req ) begin
      go_ <= 1'b1;
    end
  end

  task go();
    go_req = 1'b1;
    #10;
    go_req = 1'b0;
  endtask

  //----------------------------------------------------------------------
  // init
  //----------------------------------------------------------------------

  initial begin
    cs   = 1'b1;
    sclk = 1'b0;
    mosi = 1'b0;
  end

  //----------------------------------------------------------------------
  // test cases
  //----------------------------------------------------------------------

  `include "lab4/test/Proc-mix-test-cases.v"

endmodule
