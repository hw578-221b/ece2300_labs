//========================================================================
// MemoryBus_RTL
//========================================================================

`ifndef MEMORY_BUS_RTL_V
`define MEMORY_BUS_RTL_V

`include "lab4/Mux2_32b_RTL.v"
`include "lab4/Register_32b_RTL.v"
`include "lab4/MemoryBusAddrDecoder_RTL.v"
`include "lab4/MemoryBusReadDataMux_RTL.v"

module MemoryBus_RTL
(
  (* keep=1 *) input logic clk,
  (* keep=1 *) input logic rst,

  // Host Interface

  (* keep=1 *) input logic        hmem_val,
  (* keep=1 *) input logic [31:0] hmem_addr,
  (* keep=1 *) input logic [31:0] hmem_wdata,

  // Processor Interface

  (* keep=1 *) input  logic        imem_val,
  (* keep=1 *) input  logic [31:0] imem_addr,
  (* keep=1 *) output logic [31:0] imem_rdata,

  (* keep=1 *) input  logic        dmem_val,
  (* keep=1 *) input  logic        dmem_type,
  (* keep=1 *) input  logic [31:0] dmem_addr,
  (* keep=1 *) input  logic [31:0] dmem_wdata,
  (* keep=1 *) output logic [31:0] dmem_rdata,

  // Memory Interface

  (* keep=1 *) output logic        mem0_val,
  (* keep=1 *) output logic        mem0_type,
  (* keep=1 *) output logic [31:0] mem0_addr,
  (* keep=1 *) output logic [31:0] mem0_wdata,
  (* keep=1 *) input  logic [31:0] mem0_rdata,

  (* keep=1 *) output logic        mem1_val,
  (* keep=1 *) output logic        mem1_type,
  (* keep=1 *) output logic [31:0] mem1_addr,
  (* keep=1 *) output logic [31:0] mem1_wdata,
  (* keep=1 *) input  logic [31:0] mem1_rdata,

  // Memory Mapped I/O Interface

  (* keep=1 *) input logic [31:0] in0,
  (* keep=1 *) input logic [31:0] in1,
  (* keep=1 *) input logic [31:0] in2,
  (* keep=1 *) input logic [31:0] in3,

  (* keep=1 *) output logic [31:0] out0,
  (* keep=1 *) output logic [31:0] out1,
  (* keep=1 *) output logic [31:0] out2,
  (* keep=1 *) output logic [31:0] out3
);

  // You should instantiate a Mux2_32b_RTL, MemoryBusAddrDecoder_RTL,
  // four Register_32b_RTL (for the output registers), and a
  // MemoryBusReadDataMux_RTL. You can also use assign statements with
  // simple Boolean operators (~ | & ^). You cannot use more complex
  // operators nor always blocks.

  assign mem0_val = hmem_val || imem_val;

  Mux2_32b_RTL mem0_addr_mux
  (
    .in0 (imem_addr),
    .in1 (hmem_addr),
    .sel (hmem_val),
    .out (mem0_addr)
  );

  assign mem0_type  = hmem_val;
  assign mem0_wdata = hmem_wdata;
  assign imem_rdata = mem0_rdata;

  logic sel_mem;
  logic sel_in0;
  logic sel_in1;
  logic sel_in2;
  logic sel_in3;

  logic sel_out0;
  logic sel_out1;
  logic sel_out2;
  logic sel_out3;

  MemoryBusAddrDecoder_RTL addr_decode
  (
    .addr     (dmem_addr),
    .sel_out0 (sel_out0),
    .sel_out1 (sel_out1),
    .sel_out2 (sel_out2),
    .sel_out3 (sel_out3),

    .*
  );

  MemoryBusReadDataMux_RTL rdata_mux
  (
    .mem (mem1_rdata),
    .in0 (in0),
    .in1 (in1),
    .in2 (in2),
    .in3 (in3),
    .out (dmem_rdata),

    .*
  );

  logic dmem_wr_req;
  assign dmem_wr_req = dmem_val && dmem_type;

  logic out0_reg_en, out1_reg_en, out2_reg_en, out3_reg_en;
  assign out0_reg_en = dmem_wr_req && sel_out0;
  assign out1_reg_en = dmem_wr_req && sel_out1;
  assign out2_reg_en = dmem_wr_req && sel_out2;
  assign out3_reg_en = dmem_wr_req && sel_out3;

  Register_32b_RTL out0_reg
  (
    .clk (clk),
    .rst (rst),
    .en  (out0_reg_en),
    .d   (dmem_wdata),
    .q   (out0)
  );

  Register_32b_RTL out1_reg
  (
    .clk (clk),
    .rst (rst),
    .en  (out1_reg_en),
    .d   (dmem_wdata),
    .q   (out1)
  );

  Register_32b_RTL out2_reg
  (
    .clk (clk),
    .rst (rst),
    .en  (out2_reg_en),
    .d   (dmem_wdata),
    .q   (out2)
  );

  Register_32b_RTL out3_reg
  (
    .clk (clk),
    .rst (rst),
    .en  (out3_reg_en),
    .d   (dmem_wdata),
    .q   (out3)
  );

  assign mem1_val   = dmem_val && sel_mem;
  assign mem1_type  = dmem_type;
  assign mem1_addr  = dmem_addr;
  assign mem1_wdata = dmem_wdata;

endmodule

`endif  /* MEMORY_BUS_V */
