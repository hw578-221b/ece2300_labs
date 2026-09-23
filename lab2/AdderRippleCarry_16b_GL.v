//========================================================================
// AdderRippleCarry_16b_GL
//========================================================================

`ifndef ADDER_RIPPLE_CARRY_16B_GL
`define ADDER_RIPPLE_CARRY_16B_GL

`include "ece2300/ece2300-misc.v"
`include "lab2/AdderRippleCarry_8b_GL.v"

module AdderRippleCarry_16b_GL
(
  (* keep=1 *) input  wire [15:0] in0,
  (* keep=1 *) input  wire [15:0] in1,
  (* keep=1 *) input  wire        cin,
  (* keep=1 *) output wire        cout,
  (* keep=1 *) output wire [15:0] sum
);

  // Our internal wire
  wire carry;

  // Two 8 bit ripple carry adders
  AdderRippleCarry_8b_GL adder0
  (
    .cin  (cin),
    .in0  (in0[7:0]),
    .in1  (in1[7:0]),
    .cout (carry),
    .sum  (sum[7:0])
  );

  AdderRippleCarry_8b_GL adder1
  (
    .cin  (carry),
    .in0  (in0[15:8]),
    .in1  (in1[15:8]),
    .cout (cout),
    .sum  (sum[15:8])
  );

endmodule

`endif  /* ADDER_RIPPLE_CARRY_16B_GL */

