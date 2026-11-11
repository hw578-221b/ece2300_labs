//========================================================================
// ProcScycleCtrl
//========================================================================

`ifndef PROC_SCYCLE_CTRL_V
`define PROC_SCYCLE_CTRL_V

`include "lab4/tinyrv1.v"

module ProcScycleCtrl
(
  (* keep=1 *) input  logic        rst,

  // Memory Interface

  (* keep=1 *) output logic        imem_val,
  (* keep=1 *) input  logic        imem_wait,

  (* keep=1 *) output logic        dmem_val,
  (* keep=1 *) input  logic        dmem_wait,
  (* keep=1 *) output logic        dmem_type,

  // Trace Interface

  (* keep=1 *) output logic        trace_val,
  (* keep=1 *) output logic        trace_wen,

  // Control Signals (Control Unit -> Datapath)

  (* keep=1 *) output logic        op2_sel,
  (* keep=1 *) output logic [1:0]  wb_sel,
  (* keep=1 *) output logic [1:0]  pc_sel,
  (* keep=1 *) output logic [1:0]  imm_type,
  (* keep=1 *) output logic        alu_func,
  (* keep=1 *) output logic        rf_wen,
  (* keep=1 *) output logic        pc_en,

  // Status Signals (Datapath -> Control Unit)

  (* keep=1 *) input  logic [31:0] inst,
  (* keep=1 *) input  logic        eq

);

  logic rf_wen_pre;
  logic dmem_val_pre;

  // Task for setting control signals

  task automatic cs
  (
    input logic [1:0] pc_sel_,
    input logic [1:0] imm_type_,
    input logic       op2_sel_,
    input logic       alu_func_,
    input logic [1:0] wb_sel_,
    input logic       rf_wen_pre_,
    input logic       dmem_val_pre_,
    input logic       dmem_type_
  );
    pc_sel       = pc_sel_;
    imm_type     = imm_type_;
    op2_sel      = op2_sel_;
    alu_func     = alu_func_;
    wb_sel       = wb_sel_;
    rf_wen_pre   = rf_wen_pre_;
    dmem_val_pre = dmem_val_pre_;
    dmem_type    = dmem_type_;
  endtask

  // Control signal table

  always_comb begin
    casez ( inst )
                          //  pc          imm  op2  alu   wb   rf   dmem dmem
                          //  sel         type sel  func  sel  wen  val  type
      `TINYRV1_INST_ADDI: cs( 0,           0,   1,   0,    1,   1,   0,   'x  );
      `TINYRV1_INST_ADD:  cs( 0,          'x,   0,   0,    1,   1,   0,   'x  );
      `TINYRV1_INST_MUL:  cs( 0,          'x,  'x,  'x,    0,   1,   0,   'x  );
      `TINYRV1_INST_LW:   cs( 0,           0,   1,   0,    3,   1,   1,    0  );
      `TINYRV1_INST_SW:   cs( 0,           1,   1,   0,   'x,   0,   1,    1  );
      `TINYRV1_INST_JAL:  cs( 1,           2,  'x,  'x,    2,   1,   0,   'x  );
      `TINYRV1_INST_JR:   cs( 2,          'x,  'x,  'x,   'x,   0,   0,   'x  );
      `TINYRV1_INST_BNE:  cs( eq ? 0 : 1,  3,   0,   1,   'x,   0,   0,   'x  );
      default:            cs('x,          'x,  'x,  'x,   'x,  'x,  'x,   'x  );
    endcase
  end

  // Additional combinational logic
  // (only use assign statements, no always_comb blocks!)

  assign imem_val  = ~rst;
  assign dmem_val  = ~rst & ~imem_wait & dmem_val_pre;

  assign trace_val = ~rst & ~imem_wait & ~dmem_wait;
  assign trace_wen = rf_wen;

  assign rf_wen = ~rst & ~imem_wait & ~dmem_wait & rf_wen_pre;

  assign pc_en = ~rst & ~imem_wait & ~dmem_wait;



endmodule

`endif /* PROC_SCYCLE_CTRL_V */
