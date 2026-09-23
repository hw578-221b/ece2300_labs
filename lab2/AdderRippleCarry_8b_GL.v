//========================================================================
// AdderRippleCarry_8b_GL
//========================================================================

`ifndef ADDER_RIPPLE_CARRY_8B_GL
`define ADDER_RIPPLE_CARRY_8B_GL

`include "ece2300/ece2300-misc.v"
`include "lab2/FullAdder_GL.v"

module AdderRippleCarry_8b_GL
(
  (* keep=1 *) input  wire [7:0] in0,
  (* keep=1 *) input  wire [7:0] in1,
  (* keep=1 *) input  wire       cin,
  (* keep=1 *) output wire       cout,
  (* keep=1 *) output wire [7:0] sum
);

  // Intermediate carry wires
  wire carry0, carry1, carry2, carry3, carry4, carry5, carry6;

  // Adders
  FullAdder_GL fa0
  (
    .cin  (cin),
    .in0  (in0[0]),
    .in1  (in1[0]),
    .sum  (sum[0]),
    .cout (carry0)
  );

  FullAdder_GL fa1
  (
    .cin  (carry0),
    .in0  (in0[1]),
    .in1  (in1[1]),
    .sum  (sum[1]),
    .cout (carry1)
  );

  FullAdder_GL fa2
  (
    .cin  (carry1),
    .in0  (in0[2]),
    .in1  (in1[2]),
    .sum  (sum[2]),
    .cout (carry2)
  );

  FullAdder_GL fa3
  (
    .cin  (carry2),
    .in0  (in0[3]),
    .in1  (in1[3]),
    .sum  (sum[3]),
    .cout (carry3)
  );

  FullAdder_GL fa4
  (
    .cin  (carry3),
    .in0  (in0[4]),
    .in1  (in1[4]),
    .sum  (sum[4]),
    .cout (carry4)
  );

  FullAdder_GL fa5
  (
    .cin  (carry4),
    .in0  (in0[5]),
    .in1  (in1[5]),
    .sum  (sum[5]),
    .cout (carry5)
  );

  FullAdder_GL fa6
  (
    .cin  (carry5),
    .in0  (in0[6]),
    .in1  (in1[6]),
    .sum  (sum[6]),
    .cout (carry6)
  );

  FullAdder_GL fa7
  (
    .cin  (carry6),
    .in0  (in0[7]),
    .in1  (in1[7]),
    .sum  (sum[7]),
    .cout (cout)
  );

endmodule

`endif  /* ADDER_RIPPLE_CARRY_8B_GL */

