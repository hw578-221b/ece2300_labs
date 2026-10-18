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

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement the control FSM for a MusicPlayer using gate-level modeling
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // Your implementation must be divided into three sections shown below.
  // You must use the following binary state encodings.
  //
  //   LOAD_HIGH = 2'b00;
  //   WAIT_HIGH = 2'b01;
  //   LOAD_LOW  = 2'b10;
  //   WAIT_LOW  = 2'b11;
  //

  // remove these lines before starting your implementation
  `ECE2300_UNUSED( clk );
  `ECE2300_UNUSED( rst );
  `ECE2300_UNUSED( done );
  `ECE2300_FLOATING( load );
  `ECE2300_FLOATING( state );
  `ECE2300_FLOATING( note );

  //''' SECTION 1 ''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // Sequential Logic
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // Instantiate two DFFR_GL flip-flops to hold current state


  //''' SECTION 2 ''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // Next-State Combinational Logic
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

  //''' SECTION 3 ''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // Output Combinational Logic
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

endmodule

`endif /* NOTE_PLAYER_CTRL_GL_V */
