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

module ProcScycleDpath
(
  (* keep=1 *) input  logic        clk,
  (* keep=1 *) input  logic        rst,

  // Memory Interface

  (* keep=1 *) output logic [31:0] imem_addr,
  (* keep=1 *) input  logic [31:0] imem_rdata,

  (* keep=1 *) output logic [31:0] dmem_addr,
  (* keep=1 *) output logic [31:0] dmem_wdata,
  (* keep=1 *) input  logic [31:0] dmem_rdata,

  // Trace Interface

  (* keep=1 *) output logic [31:0] trace_pc,
  (* keep=1 *) output logic [4:0]  trace_wreg,
  (* keep=1 *) output logic [31:0] trace_wdata,

  // Control Signals (Control Unit -> Datapath)

  (* keep=1 *) input  logic        op2_sel,

  // Status Signals (Datapath -> Control Unit)

  (* keep=1 *) output logic [31:0] inst
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement the datapath for the single-cycle processor
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // We have provided you with a datapth that can execute only ADDI and
  // ADD instructions. You will need to modify this control unit to
  // support the rest of the TinyRV1 instruction set. Adding each
  // instruction should involve the following seven steps:
  //
  //  - Step 1: Modify the datapath
  //  - Step 2: Add ports to the dpath and ctrl for new control
  //             or status signals
  //  - Step 3: Add new signals in `ProcScycle` to connect dpath & ctrl
  //  - Step 4: Add a column in the control signal table for each
  //             new control signal
  //  - Step 5: Add a new row in the control signal table for the
  //             new instruction
  //  - Step 6: Fill in all empty entries in the control signal table
  //  - Step 7: Thoroughly test the instruction
  //

  // PC Register

  logic [31:0] pc, pc_next;

  Register_32b_RTL pc_reg
  (
    .clk (clk),
    .rst (rst),
    .en  (1'b1),
    .d   (pc_next),
    .q   (pc)
  );

  assign imem_addr = pc;

  // PC+4 Adder

  Adder_32b_GL pc_adder
  (
    .in0 (pc),
    .in1 (32'd4),
    .sum (pc_next)
  );

  // Extract instruction fields

  assign inst = imem_rdata;

  logic [4:0] rs1;
  logic [4:0] rs2;
  logic [4:0]  rd;

  assign rs1 = inst[19:15];
  assign rs2 = inst[24:20];
  assign rd  = inst[11:7];

  // Register File

  logic [31:0] rf_wdata;
  logic [31:0] rf_rdata0;
  logic [31:0] rf_rdata1;

  RegfileZ2r1w_32x32b_RTL rf
  (
    .clk    (clk),

    .wen    (1'b1),
    .waddr  (rd),
    .wdata  (rf_wdata),

    .raddr0 (rs1),
    .rdata0 (rf_rdata0),

    .raddr1 (rs2),
    .rdata1 (rf_rdata1)
  );

  `ECE2300_UNUSED( rf_rdata1 );

  // Immediate Generation

  logic [31:0] immgen_imm;

  ImmGen_RTL immgen
  (
    .inst     (inst),
    .imm_type (2'd0),
    .imm      (immgen_imm)
   );

  // Op2 Mux

  logic [31:0] op2_data;

  Mux2_32b_RTL op2_mux
  (
    .in0 (rf_rdata1),
    .in1 (immgen_imm),
    .sel (op2_sel),
    .out (op2_data)
  );

  // ALU

  logic [31:0] alu_out;

  ALU_32b alu
  (
    .in0 (rf_rdata0),
    .in1 (op2_data),
    .op  (1'b0),
    .out (alu_out)
  );

  assign rf_wdata = alu_out;

  // Data Memory (not connected yet!)

  assign dmem_addr  = 'x;
  assign dmem_wdata = 'x;

  `ECE2300_UNUSED( dmem_rdata );

  // Trace Output

  assign trace_pc    = pc;
  assign trace_wreg  = rd;
  assign trace_wdata = rf_wdata;

endmodule

`endif /* PROC_SCYCLE_DPATH_V */
