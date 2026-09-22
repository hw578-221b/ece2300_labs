//========================================================================
// BinaryToSevenSegOpt_GL
//========================================================================

`ifndef BINARY_TO_SEVEN_SEG_OPT_GL_V
`define BINARY_TO_SEVEN_SEG_OPT_GL_V

`include "ece2300/ece2300-misc.v"

module BinaryToSevenSegOpt_GL
(
  input  wire [3:0] in,
  output wire [6:0] seg
);

  // NOTS

  wire n0, n1, n2, n3;
  not (n0, in[0]);
  not (n1, in[1]);
  not (n2, in[2]);
  not (n3, in[3]);

  // EACH BOOLEAN EQN INTO AND'S AND OR'S
  wire six0, six1;
  and (six0, n3, n2, n1);
  and (six1, n3, in[2], in[1], in[0]);
  or (seg[6], six0, six1);

  wire five0, five1, five2;
  and (five0, n3, n2, in[0]);
  and (five1, n3, n2, in[1]);
  and (five2, n3, in[1], in[0]);
  or (seg[5], five0, five1, five2);

  wire four0, four1, four2;
  and (four0, n3, in[0]);
  and (four1, n3, in[2], n1);
  and (four2, n2, n1, in[0]);
  or (seg[4], four0, four1, four2);

  wire three0, three1, three2;
  and (three0, n2, n1, in[0]);
  and (three1, n3, in[2], n1, n0);
  and (three2, n3, in[2], in[1], in[0]);
  or (seg[3], three0, three1, three2);

  and (seg[2], n3, n2, in[1], n0);

  wire one0, one1;
  and (one0, n3, in[2], n1, in[0]);
  and (one1, n3, in[2], in[1], n0);
  or (seg[1], one0, one1);

  wire zero0, zero1;
  and (zero0, n3, n2, n1, in[0]);
  and (zero1, n3, in[2], n1, n0);
  or (seg[0], zero0, zero1);

endmodule

`endif  /* BINARY_TO_SEVEN_SEG_OPT_GL_V */

