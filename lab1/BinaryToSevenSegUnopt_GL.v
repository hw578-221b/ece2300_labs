//========================================================================
// BinaryToSevenSegUnopt_GL
//========================================================================

`ifndef BINARY_TO_SEVEN_SEG_UNOPT_GL_V
`define BINARY_TO_SEVEN_SEG_UNOPT_GL_V

`include "ece2300/ece2300-misc.v"

module BinaryToSevenSegUnopt_GL
(
  input  wire [3:0] in,
  output wire [6:0] seg
);

  wire n0, n1, n2, n3;
  wire r0, r1, r2, r3, r4, r5, r6, r7, r9;

  // NOTS

  not (n0, in[0]);
  not (n1, in[1]);
  not (n2, in[2]);
  not (n3, in[3]);

  // EVERY ROW THATS NOT ALL 0's (0-9)

  and (r0, n3, n2, n1, n0);
  and (r1, n3, n2, n1, in[0]);
  and (r2, n3, n2, in[1], n0);
  and (r3, n3, n2, in[1], in[0]);
  and (r4, n3, in[2], n1, n0);
  and (r5, n3, in[2], n1, in[0]);
  and (r6, n3, in[2], in[1], n0);
  and (r7, n3, in[2], in[1], in[0]);
  and (r9, in[3], n2, n1, in[0]);

  // EVERY COMBINATION TO TURN ON EACH SEGMENT

  or (seg[6], r0, r1, r7);
  or (seg[5], r1, r2, r3, r7);
  or (seg[4], r1, r3, r4, r5, r7, r9);
  or (seg[3], r1, r4, r7, r9);
  or (seg[2], r2);
  or (seg[1], r5, r6);
  or (seg[0], r1, r4);

endmodule

`endif  /* BINARY_TO_SEVEN_SEG_UNOPT_GL_V */

