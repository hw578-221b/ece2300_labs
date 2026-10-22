//========================================================================
// NotePlayer_GL
//========================================================================

`ifndef NOTE_PLAYER_GL_V
`define NOTE_PLAYER_GL_V

`include "ece2300/ece2300-misc.v"
`include "lab3/NotePlayerCtrl_GL.v"
`include "lab3/Counter_16b_GL.v"

module NotePlayer_GL
(
  (* keep=1 *) input  wire       clk,
  (* keep=1 *) input  wire       rst,
  (* keep=1 *) input  wire [7:0] period,
  (* keep=1 *) output wire [1:0] state,
  (* keep=1 *) output wire       note
);

  wire load, done;
  wire [15:0] count;

  NotePlayerCtrl_GL control
  (
    .clk   (clk),
    .rst   (rst),
    .done  (done),
    .load  (load),
    .state (state),
    .note  (note)
  );

  Counter_16b_GL counter
  (
    .clk    (clk),
    .rst    (rst),
    .en     (1'd1),
    .load   (load),
    .start  (16'd0),
    .incr   (16'd1),
    .finish ({9'b0, period[7:1]}),
    .count  (count),
    .done   (done)
  );

  `ECE2300_UNUSED(count);
  `ECE2300_UNUSED(period[0]);

endmodule

`endif  /* NOTE_PLAYER_GL_V */
