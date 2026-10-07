//========================================================================
// EqComparator_16b_GL
//========================================================================

`ifndef EQCOMPARATOR_16B_GL_V
`define EQCOMPARATOR_16B_GL_V

`include "ece2300/ece2300-misc.v"

module EqComparator_16b_GL
(
  (* keep=1 *) input  wire [15:0] in0,
  (* keep=1 *) input  wire [15:0] in1,
  (* keep=1 *) output wire        eq
);

  wire [15:0] cmp;

  // generate
  //   genvar i;
  //   for(i=0; i<16; i=i+1) begin
  //     xnor(cmp[i], in0[i], in1[i]);
  //   end
  // endgenerate

  xnor(cmp[0],  in0[0],  in1[0]);
  xnor(cmp[1],  in0[1],  in1[1]);
  xnor(cmp[2],  in0[2],  in1[2]);
  xnor(cmp[3],  in0[3],  in1[3]);
  xnor(cmp[4],  in0[4],  in1[4]);
  xnor(cmp[5],  in0[5],  in1[5]);
  xnor(cmp[6],  in0[6],  in1[6]);
  xnor(cmp[7],  in0[7],  in1[7]);
  xnor(cmp[8],  in0[8],  in1[8]);
  xnor(cmp[9],  in0[9],  in1[9]);
  xnor(cmp[10], in0[10], in1[10]);
  xnor(cmp[11], in0[11], in1[11]);
  xnor(cmp[12], in0[12], in1[12]);
  xnor(cmp[13], in0[13], in1[13]);
  xnor(cmp[14], in0[14], in1[14]);
  xnor(cmp[15], in0[15], in1[15]);

  and(eq, cmp[0], cmp[1], cmp[2], cmp[3], cmp[4], cmp[5], cmp[6], cmp[7],
   cmp[8], cmp[9], cmp[10], cmp[11], cmp[12], cmp[13], cmp[14], cmp[15]);

endmodule

`endif /* EQCOMPARATOR_16B_GL_V */

