//========================================================================
// ALU_32b
//========================================================================
// Simple ALU which supports both addition and equality comparision. For
// equality comparison the least-significant bit will be one if in0
// equals in1 and zero otherwise; the remaining 31 bits will always be
// zero.
//
//  - op == 0 : add
//  - op == 1 : equality comparison
//

`ifndef ALU_32B_V
`define ALU_32B_V

`include "ece2300/ece2300-misc.v"
`include "lab4/Mux2_32b_RTL.v"
`include "lab4/Adder_32b_GL.v"
`include "lab4/EqComparator_32b_RTL.v"

module ALU_32b
(
  (* keep=1 *) input  logic [31:0] in0,
  (* keep=1 *) input  logic [31:0] in1,
  (* keep=1 *) input  logic        op,
  (* keep=1 *) output logic [31:0] out
);

  wire [31:0] sum;
  wire        eq;

  Adder_32b_GL adder
  (
    .in0 (in0),
    .in1 (in1),
    .sum (sum)
  );

  EqComparator_32b_RTL equal
  (
    .in0 (in0),
    .in1 (in1),
    .eq  (eq)
  );

  Mux2_32b_RTL mux
  (
    .in0 (sum),
    .in1 ({31'b0, eq}),
    .sel (op),
    .out (out)
  );

endmodule

`endif  /* ALU_32B_V */

