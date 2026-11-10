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

  // Status Signals (Datapath -> Control Unit)

  (* keep=1 *) input  logic [31:0] inst
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement the control unit for the single-cycle processor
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

  // Localparams for op2_sel control signal

  localparam rf  = 1'd0;
  localparam imm = 1'd1;

  // Task for setting control signals

  task automatic cs
  (
    input logic op2_sel_
  );
    op2_sel = op2_sel_;
  endtask

  // Control signal table

  always_comb begin
    casez ( inst )
                          //  op2
                          //  sel
      `TINYRV1_INST_ADDI: cs( imm );
      `TINYRV1_INST_ADD:  cs( rf  );
      default:            cs( 'x  );
    endcase
  end

  // Additional combinational logic
  // (only use assign statements, no always_comb blocks!)

  assign imem_val  = ~rst;
  assign dmem_val  = 1'b0;
  assign dmem_type = 'x;

  assign trace_val = ~rst & ~imem_wait & ~dmem_wait;
  assign trace_wen = 1'b1;

endmodule

`endif /* PROC_SCYCLE_CTRL_V */
