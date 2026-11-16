//========================================================================
// ProcFL-mmio-test
//========================================================================

`include "ece2300/ece2300-test.v"
`include "ece2300/ece2300-misc.v"
`include "lab4/test/ProcFL.v"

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

  logic [31:0] in0, in1, in2, in3;
  logic [31:0] out0, out1, out2, out3;

  logic        trace_val;
  logic [31:0] trace_pc;
  logic [31:0] trace_inst;
  logic        trace_wen;
  logic [4:0]  trace_wreg;
  logic [31:0] trace_wdata;

  ProcFL proc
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

      proc.step();

      #8;

      `ECE2300_CHECK_EQ_HEX( trace_val, 1'b1 );

      if ( t.n != 0 ) begin
        if ( trace_wen )
          $display( "%3d: %h %-s %02d %h", t.cycles,
                    trace_pc, tinyrv1.disasm( trace_pc, trace_inst ),
                    trace_wreg, trace_wdata );
        else
          $display( "%3d: %h %-s", t.cycles,
                    trace_pc, tinyrv1.disasm( trace_pc, trace_inst ));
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
    proc.M[addr[8:2]] = tinyrv1.asm( addr, str );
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
    proc.M[addr[8:2]] = data_;
    data_addr_unused = addr;
  endtask

  //----------------------------------------------------------------------
  // go
  //----------------------------------------------------------------------

  task go();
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
  // test cases
  //----------------------------------------------------------------------

  `include "lab4/test/Proc-mmio-test-cases.v"

endmodule
