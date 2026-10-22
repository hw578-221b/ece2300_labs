//=======================================================================
// NotePlayerCtrl_GL
//=======================================================================

`ifndef NOTE_PLAYER_CTRL_GL_V
`define NOTE_PLAYER_CTRL_GL_V

`include "ece2300/ece2300-misc.v"
`include "lab3/DFFR_GL.v"

module NotePlayerCtrl_GL
(
  (* keep=1 *) input  wire       clk,
  (* keep=1 *) input  wire       rst,
  (* keep=1 *) input  wire       done,
  (* keep=1 *) output wire       load,
  (* keep=1 *) output wire [1:0] state,
  (* keep=1 *) output wire       note
);

  wire s1, s1_next, s0, s0_next;

  //''' SECTION 1 ''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // Sequential Logic
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // Instantiate two DFFR_GL flip-flops to hold current state
  DFFR_GL s1_ff
  (
    .clk (clk),
    .rst (rst),
    .d   (s1_next),
    .q   (s1)
  );

  DFFR_GL s0_ff
  (
    .clk (clk),
    .rst (rst),
    .d   (s0_next),
    .q   (s0)
  );

  //''' SECTION 2 ''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // Next-State Combinational Logic
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

  wire tmp[5:0], not_s1, not_s0, not_done;

  not (not_s0, s0);
  not (not_s1, s1);
  not (not_done, done);

  // for s1_next
  xor (tmp[0], s1, done);
  and (tmp[2], s0, tmp[0]);
  and (tmp[3], s1, not_s0);
  or (s1_next, tmp[2], tmp[3]);

  // for s0_next
  and (tmp[4], s0, not_done);
  or (s0_next, not_s0, tmp[4]);

  //''' SECTION 3 ''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // Output Combinational Logic
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

  assign load  = not_s0;

  assign note  = not_s1;

  assign state = {s1, s0};

endmodule

`endif  /* NOTE_PLAYER_CTRL_GL_V */
