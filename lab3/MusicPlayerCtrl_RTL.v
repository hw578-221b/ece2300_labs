//========================================================================
// MusicPlayerCtrl_RTL
//========================================================================

`ifndef MUSIC_PLAYER_CTRL_RTL_V
`define MUSIC_PLAYER_CTRL_RTL_V

`include "lab3/Register_16b_RTL.v"
`include "lab3/DFFR_RTL.v"

module MusicPlayerCtrl_RTL
(
  // Clock and Reset

  (* keep=1 *) input  logic        clk,
  (* keep=1 *) input  logic        rst,

  // Play Song Interface

  (* keep=1 *) input  logic        play_song_val,
  (* keep=1 *) output logic        play_song_rdy,

  // Memory Interface

  (* keep=1 *) output logic        mem_val,

  // Control Signals (ctrl -> dpath)

  (* keep=1 *) output logic        addr_counter_en,
  (* keep=1 *) output logic        addr_counter_load,
  (* keep=1 *) output logic        note_num_reg_en,
  (* keep=1 *) output logic        play_note_val,

  // Status Signals (dpath -> ctrl)

  (* keep=1 *) input  logic        play_note_rdy,
  (* keep=1 *) input  logic        end_song,

  // Testing Interface

  (* keep=1 *) output logic  [1:0] state
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement the control FSM for the MusicPlayer
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // Your implementation must be divided into three sections shown below.
  // You must use the following binary state encodings.

  // verilator lint_off UNUSEDPARAM
  localparam IDLE      = 2'b00;
  localparam LOAD_NOTE = 2'b01;
  localparam PLAY_NOTE = 2'b10;
  localparam WAIT_NOTE = 2'b11;
  // verilator lint_on UNUSEDPARAM

  //''' SECTION 1 ''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // Sequential Logic
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // Do not use an always_ff block in this module. Instead, you must
  // instantiate a Register_16b_RTL or two DFFR_RTL flip-flops for your
  // sequential logic. You should not need to instantiate any other
  // modules.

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
    input logic play_song_rdy_,
    input logic mem_val_,
    input logic play_note_val_,
    input logic addr_counter_en_,
    input logic addr_counter_load_,
    input logic note_num_reg_en_
  );
    play_song_rdy     = play_song_rdy_;
    mem_val           = mem_val_;
    play_note_val     = play_note_val_;
    addr_counter_en   = addr_counter_en_;
    addr_counter_load = addr_counter_load_;
    note_num_reg_en   = note_num_reg_en_;
  endtask

endmodule

`endif /* MUSIC_PLAYER_CTRL_RTL_V */
