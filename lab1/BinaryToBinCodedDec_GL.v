//========================================================================
// BinaryToBinCodedDec_GL
//========================================================================

`ifndef BINARY_TO_BIN_CODED_DEC_GL_V
`define BINARY_TO_BIN_CODED_DEC_GL_V

`include "ece2300/ece2300-misc.v"

module BinaryToBinCodedDec_GL
(
  input  wire [4:0] in,
  output wire [3:0] tens,
  output wire [3:0] ones
);

  // NOTS
  wire n0, n1, n2, n3, n4;
  not (n0, in[0]);
  not (n1, in[1]);
  not (n2, in[2]);
  not (n3, in[3]);
  not (n4, in[4]);

  // ROWS
  wire r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15,
    r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28,
    r29, r30, r31;
  and (r1, n4, n3, n2, n1, in[0]);
  and (r2, n4, n3, n2, in[1], n0);
  and (r3, n4, n3, n2, in[1], in[0]);
  and (r4, n4, n3, in[2], n1, n0);
  and (r5, n4, n3, in[2], n1, in[0]);
  and (r6, n4, n3, in[2], in[1], n0);
  and (r7, n4, n3, in[2], in[1], in[0]);
  and (r8, n4, in[3], n2, n1, n0);
  and (r9, n4, in[3], n2, n1, in[0]);
  and (r10, n4, in[3], n2, in[1], n0);
  and (r11, n4, in[3], n2, in[1], in[0]);
  and (r12, n4, in[3], in[2], n1, n0);
  and (r13, n4, in[3], in[2], n1, in[0]);
  and (r14, n4, in[3], in[2], in[1], n0);
  and (r15, n4, in[3], in[2], in[1], in[0]);
  and (r16, in[4], n3, n2, n1, n0);
  and (r17, in[4], n3, n2, n1, in[0]);
  and (r18, in[4], n3, n2, in[1], n0);
  and (r19, in[4], n3, n2, in[1], in[0]);
  and (r20, in[4], n3, in[2], n1, n0);
  and (r21, in[4], n3, in[2], n1, in[0]);
  and (r22, in[4], n3, in[2], in[1], n0);
  and (r23, in[4], n3, in[2], in[1], in[0]);
  and (r24, in[4], in[3], n2, n1, n0);
  and (r25, in[4], in[3], n2, n1, in[0]);
  and (r26, in[4], in[3], n2, in[1], n0);
  and (r27, in[4], in[3], n2, in[1], in[0]);
  and (r28, in[4], in[3], in[2], n1, n0);
  and (r29, in[4], in[3], in[2], n1, in[0]);
  and (r30, in[4], in[3], in[2], in[1], n0);
  and (r31, in[4], in[3], in[2], in[1], in[0]);

  // ZEROS
  assign tens[3] = 1'b0;
  assign tens[2] = 1'b0;

  // COLUMNS
  or (tens[1], r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30,
    r31);
  or (tens[0], r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r30,
    r31);
  or (ones[3], r8, r9, r18, r19, r28, r29);
  or (ones[2], r4, r5, r6, r7, r14, r15, r16, r17, r24, r25, r26, r27);
  or (ones[1], r2, r3, r6, r7, r12, r13, r16, r17, r22, r23, r26, r27);
  or (ones[0], r1, r3, r5, r7, r9, r11, r13, r15, r17, r19, r21, r23, r25,
    r27, r29, r31);

endmodule

`endif  /* BINARY_TO_BIN_CODED_DEC_GL_V */

