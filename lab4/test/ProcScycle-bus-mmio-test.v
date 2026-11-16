//========================================================================
// ProcScycle-mmio-test.v
//========================================================================

`include "ece2300/ece2300-test.v"
`include "ece2300/ece2300-misc.v"
`include "ece2300/TestMemory_512B.v"
`include "lab4/ProcScycle.v"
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

  // Processors signals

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

  // Host signals

  logic        hmem_val;
  logic [31:0] hmem_addr;
  logic [31:0] hmem_wdata;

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

  task asm
  (
    input logic [31:0] addr,
    input string str
  );
    if ( !t.failed ) begin
      hmem_val   = 1'b1;
      hmem_addr  = addr;
      hmem_wdata = tinyrv1.asm( addr, str );
      #8;
      `ECE2300_CHECK_EQ_HEX( imem_addr, 32'h0 );
      `ECE2300_CHECK_EQ( trace_val, 1'b0 );
      #2;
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
      hmem_val   = 1'b1;
      hmem_addr  = addr;
      hmem_wdata = data_;
      #8;
      `ECE2300_CHECK_EQ_HEX( imem_addr, 32'h0 );
      `ECE2300_CHECK_EQ( trace_val, 1'b0 );
      #2;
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
    hmem_val   = 1'b0;
    hmem_addr  = 'x;
    hmem_wdata = 'x;
    go_req     = 1'b1;
    #10
    go_req = 1'b0;
  endtask

  //----------------------------------------------------------------------
  // mmio
  //----------------------------------------------------------------------

  task set_inputs
  (
    input logic [31:0] in0_,
    input logic [31:0] in1_,
    input logic [31:0] in2_,
    input logic [31:0] in3_
  );
    in0 = in0_;
    in1 = in1_;
    in2 = in2_;
    in3 = in3_;
  endtask

  task check_outputs
  (
    input logic [31:0] out0_,
    input logic [31:0] out1_,
    input logic [31:0] out2_,
    input logic [31:0] out3_
  );
    if ( !t.failed ) begin
      t.num_checks += 1;
      `ECE2300_CHECK_EQ_HEX( out0, out0_ );
      `ECE2300_CHECK_EQ_HEX( out1, out1_ );
      `ECE2300_CHECK_EQ_HEX( out2, out2_ );
      `ECE2300_CHECK_EQ_HEX( out3, out3_ );
    end
  endtask

  //----------------------------------------------------------------------
  // init
  //----------------------------------------------------------------------

  initial begin
    in0 = 32'b0;
    in1 = 32'b0;
    in2 = 32'b0;
    in3 = 32'b0;
  end

  //----------------------------------------------------------------------
  // test cases
  //----------------------------------------------------------------------

  `include "lab4/test/Proc-mmio-test-cases.v"

endmodule
