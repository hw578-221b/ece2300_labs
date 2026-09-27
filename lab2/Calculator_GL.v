//========================================================================
// Calculator_GL
//========================================================================

`ifndef CALCULATOR_GL
`define CALCULATOR_GL

`include "ece2300/ece2300-misc.v"
`include "lab2/AdderCarrySelect_16b_GL.v"
`include "lab2/Multiplier_2x16b_GL.v"
`include "lab2/Mux2_16b_GL.v"

module Calculator_GL
(
  (* keep=1 *) input  wire [15:0] in0,
  (* keep=1 *) input  wire [15:0] in1,
  (* keep=1 *) input  wire        op,
  (* keep=1 *) output wire [15:0] result
);

  // wires
  wire [15:0] sum, product;
  wire unused;

  // modules
  AdderCarrySelect_16b_GL adder
  (
    .in0  (in0[15:0]),
    .in1  (in1[15:0]),
    .cin  (1'b0),
    .cout (unused),
    .sum  (sum)
  );

  Multiplier_2x16b_GL multiplier
  (
    .in0  (in0[15:0]),
    .in1  (in1[1:0]),
    .prod (product)
  );

  Mux2_16b_GL mux
  (
    .in0 (sum),
    .in1 (product),
    .sel (op),
    .out (result)
  );

endmodule

`endif  /* CALCULATOR_GL */

