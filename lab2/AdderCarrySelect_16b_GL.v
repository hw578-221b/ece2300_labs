//========================================================================
// AdderCarrySelect_16b_GL
//========================================================================

`ifndef ADDER_CARRY_SELECT_16B_GL
`define ADDER_CARRY_SELECT_16B_GL

`include "ece2300/ece2300-misc.v"
`include "lab2/AdderRippleCarry_8b_GL.v"
`include "lab2/Mux2_1b_GL.v"
`include "lab2/Mux2_16b_GL.v"

module AdderCarrySelect_16b_GL
(
  (* keep=1 *) input  wire [15:0] in0,
  (* keep=1 *) input  wire [15:0] in1,
  (* keep=1 *) input  wire        cin,
  (* keep=1 *) output wire        cout,
  (* keep=1 *) output wire [15:0] sum
);

  wire [7:0] sum0, sum1;
  wire cout_lower, cout_upper0, cout_upper1;

  AdderRippleCarry_8b_GL adder_lower
  (
    .in0  (in0[7:0]),
    .in1  (in1[7:0]),
    .cin  (cin),
    .cout (cout_lower),
    .sum  (sum[7:0])
  );

  AdderRippleCarry_8b_GL adder_upper0
  (
    .in0  (in0[15:8]),
    .in1  (in1[15:8]),
    .cin  (1'b0),
    .cout (cout_upper0),
    .sum  (sum0)
  );

  AdderRippleCarry_8b_GL adder_upper1
  (
    .in0  (in0[15:8]),
    .in1  (in1[15:8]),
    .cin  (1'b1),
    .cout (cout_upper1),
    .sum  (sum1)
  );

  Mux2_1b_GL cout_sel
  (
    .in0 (cout_upper0),
    .in1 (cout_upper1),
    .sel (cout_lower),
    .out (cout)
  );

  Mux2_8b_GL sum_sel
  (
    .in0 (sum0),
    .in1 (sum1),
    .sel (cout_lower),
    .out (sum[15:8])
  );

endmodule

`endif  /* ADDER_CARRY_SELECT_16B_GL */

