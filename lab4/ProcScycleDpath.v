//========================================================================
// ProcScycleDpath
//========================================================================

`ifndef PROC_SCYCLE_DPATH_V
`define PROC_SCYCLE_DPATH_V

`include "lab4/tinyrv1.v"
`include "lab4/Adder_32b_GL.v"
`include "lab4/ALU_32b.v"
`include "lab4/ImmGen_RTL.v"
`include "lab4/Register_32b_RTL.v"
`include "lab4/RegfileZ2r1w_32x32b_RTL.v"
`include "lab4/Multiplier_32x32b_RTL.v"
`include "lab4/Mux4_32b_RTL.v"
`include "lab4/Mux2_32b_RTL.v"

module ProcScycleDpath
(
  (* keep=1 *) input logic clk,
  (* keep=1 *) input logic rst,

  // Memory Interface

  (* keep=1 *) output logic [31:0] imem_addr,
  (* keep=1 *) input  logic [31:0] imem_rdata,

  (* keep=1 *) output logic [31:0] dmem_addr,
  (* keep=1 *) output logic [31:0] dmem_wdata,
  (* keep=1 *) input  logic [31:0] dmem_rdata,

  // Trace Interface

  (* keep=1 *) output logic [31:0] trace_pc,
  (* keep=1 *) output logic [ 4:0] trace_wreg,
  (* keep=1 *) output logic [31:0] trace_wdata,

  // Control Signals (Control Unit -> Datapath)

  (* keep=1 *) input logic       op2_sel,
  (* keep=1 *) input logic [1:0] wb_sel,
  (* keep=1 *) input logic [1:0] pc_sel,
  (* keep=1 *) input logic [1:0] imm_type,
  (* keep=1 *) input logic       alu_func,
  (* keep=1 *) input logic       rf_wen,
  (* keep=1 *) input logic       pc_en,

  // Status Signals (Datapath -> Control Unit)

  (* keep=1 *) output logic [31:0] inst,
  (* keep=1 *) output logic        eq
);

  logic [31:0] pc_next;
  logic [31:0] pc;
  logic [31:0] pc_p4;

  logic [ 4:0] rs1;
  logic [ 4:0] rs2;

  logic [ 4:0] rd;

  logic [31:0] rf_wdata;
  logic [31:0] rf_rdata0;
  logic [31:0] rf_rdata1;

  logic [31:0] op2_data;

  logic [31:0] immgen_imm;

  logic [31:0] addr;

  logic [31:0] alu_out;

  logic [31:0] wb_out;

  // PC mux

  Mux4_32b_RTL pc_mux
  (
    .sel (pc_sel),
    .in0 (pc_p4),
    .in1 (addr),
    .in2 (rf_rdata0),
    .in3 ('x),
    .out (pc_next)
  );

  // PC Register

  Register_32b_RTL pc_reg
  (
    .clk (clk),
    .rst (rst),
    .en  (pc_en),
    .d   (pc_next),
    .q   (pc)
  );

  assign imem_addr = pc;

  // PC+4 Adder

  Adder_32b_GL pc_adder
  (
    .in0 (pc),
    .in1 (32'd4),
    .sum (pc_p4)
  );

  // Extract instruction fields

  assign inst = imem_rdata;

  assign rs1  = inst[19:15];
  assign rs2  = inst[24:20];
  assign rd   = inst[11:7];

  // Register File

  RegfileZ2r1w_32x32b_RTL rf
  (
    .clk (clk),

    .wen   (rf_wen),
    .waddr (rd),
    .wdata (rf_wdata),

    .raddr0 (rs1),
    .rdata0 (rf_rdata0),

    .raddr1 (rs2),
    .rdata1 (rf_rdata1)
  );

  // Immediate Generation

  ImmGen_RTL immgen
  (
    .inst     (imem_rdata),
    .imm_type (imm_type),
    .imm      (immgen_imm)
  );

  // Immediate adder

  Adder_32b_GL adder
  (
    .in0 (immgen_imm),
    .in1 (pc),
    .sum (addr)
  );

  // Op2 Mux

  Mux2_32b_RTL op2_mux
  (
    .in0 (rf_rdata1),
    .in1 (immgen_imm),
    .sel (op2_sel),
    .out (op2_data)
  );

  // ALU

  ALU_32b alu
  (
    .in0 (rf_rdata0),
    .in1 (op2_data),
    .op  (alu_func),
    .out (alu_out)
  );

  assign eq        = alu_out[0];
  assign dmem_addr = alu_out;

  // mul

  logic [31:0] mul_out;

  Multiplier_32x32b_RTL mul
  (
    .in0  (rf_rdata0),
    .in1  (rf_rdata1),
    .prod (mul_out)
  );

  assign dmem_wdata = rf_rdata1;

  // wb mux

  Mux4_32b_RTL wb_mux
  (
    .in0 (mul_out),
    .in1 (alu_out),
    .in2 (pc_p4),
    .in3 (dmem_rdata),
    .sel (wb_sel),
    .out (wb_out)
  );

  assign rf_wdata    = wb_out;

  // Trace Output

  assign trace_pc    = pc;
  assign trace_wreg  = rd;
  assign trace_wdata = wb_out;

endmodule

`endif  /* PROC_SCYCLE_DPATH_V */
