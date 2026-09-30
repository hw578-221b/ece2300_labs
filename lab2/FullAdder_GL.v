//========================================================================
// FullAdder_GL
//========================================================================

`ifndef FULL_ADDER_GL_V
`define FULL_ADDER_GL_V

`include "ece2300/ece2300-misc.v"

module FullAdder_GL
(
  (* keep=1 *) input  wire in0,
  (* keep=1 *) input  wire in1,
  (* keep=1 *) input  wire cin,
  (* keep=1 *) output wire cout,
  (* keep=1 *) output wire sum
);

  // Not wires
  wire n_cin, n_in0, n_in1;
  not (n_cin, cin);
  not (n_in0, in0);
  not (n_in1, in1);

  // All the products
  wire r1, r2, r3, r4, r5, r6, r7;
  and (r1, n_cin, n_in0, in1);
  and (r2, n_cin, in0, n_in1);
  and (r3, n_cin, in0, in1);
  and (r4, cin, n_in0, n_in1);
  and (r5, cin, n_in0, in1);
  and (r6, cin, in0, n_in1);
  and (r7, cin, in0, in1);

  // Or all of the products
  or (cout, r3, r5, r6, r7);
  or (sum, r1, r2, r4, r7);

endmodule

`endif  /* FULL_ADDER_GL_V */

