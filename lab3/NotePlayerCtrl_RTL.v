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

  // verilator lint_off UNUSEDPARAM
  localparam LOAD_HIGH = 2'b00;
  localparam WAIT_HIGH = 2'b01;
  localparam LOAD_LOW = 2'b10;
  localparam WAIT_LOW = 2'b11;
  // verilator lint_on UNUSEDPARAM

  //''' SECTION 1 ''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // Sequential Logic
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

  logic [1:0] state_next;

  DFFR_RTL s1_ff
  (
    .clk (clk),
    .rst (rst),
    .d   (state_next[1]),
    .q   (state[1])
  );

  DFFR_RTL s0_ff
  (
    .clk (clk),
    .rst (rst),
    .d   (state_next[0]),
    .q   (state[0])
  );

  //''' SECTION 2 ''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // Next-State Combinational Logic
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement the next-state combinational logic using a single
  // always_comb block with a single casez or case statement. You can use
  // either of the two modeling approaches shown in lecture: (1) using
  // directly mapping the next-state truth table into a casez; or (2)
  // using a case and ternary statements. Do not use any additional
  // assign statements. Do not include any logic that sets the outputs.

  always_comb begin
    case (state)
      LOAD_HIGH: state_next = WAIT_HIGH;
      WAIT_HIGH: state_next = done ? LOAD_LOW : WAIT_HIGH;
      LOAD_LOW:  state_next = WAIT_LOW;
      WAIT_LOW:  state_next = done ? LOAD_HIGH : WAIT_LOW;
      default:   state_next = 'x;
    endcase
  end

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

  always_comb begin
    case (state)
      LOAD_HIGH: set_outputs(1, 1);
      WAIT_HIGH: set_outputs(0, 1);
      LOAD_LOW:  set_outputs(1, 0);
      WAIT_LOW:  set_outputs(0, 0);
      default:   set_outputs('x, 'x);
    endcase
  end

endmodule

`endif  /* NOTE_PLAYER_CTRL_RTL_V */
