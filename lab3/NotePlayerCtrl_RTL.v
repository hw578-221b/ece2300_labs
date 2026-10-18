//=======================================================================
// NotePlayerCtrl_RTL
//=======================================================================

`ifndef NOTE_PLAYER_CTRL_RTL_V
`define NOTE_PLAYER_CTRL_RTL_V

`include "ece2300/ece2300-misc.v"
`include "lab3/DFFR_RTL.v"

module NotePlayerCtrl_RTL
(
  (* keep=1 *) input  logic       clk,
  (* keep=1 *) input  logic       rst,
  (* keep=1 *) input  logic       done,
  (* keep=1 *) output logic       load,
  (* keep=1 *) output logic [1:0] state,
  (* keep=1 *) output logic       note
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement the control FSM for a MusicPlayer using RTL modeling
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // Your implementation must be divided into three sections shown below.
  // You must use the following binary state encodings.

  // verilator lint_off UNUSEDPARAM
  localparam LOAD_HIGH = 2'b00;
  localparam WAIT_HIGH = 2'b01;
  localparam LOAD_LOW  = 2'b10;
  localparam WAIT_LOW  = 2'b11;
  // verilator lint_on UNUSEDPARAM

  // remove these lines before starting your implementation
  `ECE2300_UNUSED( clk );
  `ECE2300_UNUSED( rst );
  `ECE2300_UNUSED( done );
  `ECE2300_FLOATING( state );

  //''' SECTION 1 ''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // Sequential Logic
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // Do not use an always_ff block in this module. Instead, you must
  // instantiate two DFFR_RTL flip-flops for your sequential logic. You
  // should not need to instantiate any other modules.

  //''' SECTION 2 ''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // Next-State Combinational Logic
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement the next-state combinational logic using a single
  // always_comb block with a single casez or case statement. You can use
  // either of the two modeling approaches shown in lecture: (1) using
  // directly mapping the next-state truth table into a casez; or (2)
  // using a case and ternary statements. Do not use any additional
  // assign statements. Do not include any logic that sets the outputs.

  //''' SECTION 3 ''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // Output Combinational Logic
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement the output combinational logic using a single always_comb
  // block with a single case statement. You must use the provided
  // set_outputs task to set the outputs based on the current state. Do
  // not use any additional assign statements. Do not include any logic
  // that sets the next state.

  task automatic set_outputs
  (
    input logic load_,
    input logic note_
  );
    load = load_;
    note = note_;
  endtask

endmodule

`endif /* NOTE_PLAYER_CTRL_RTL_V */
