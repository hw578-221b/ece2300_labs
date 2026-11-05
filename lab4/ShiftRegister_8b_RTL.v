//========================================================================
// ShiftRegister_8b_RTL
//========================================================================

`ifndef SHIFT_REGISTER_8B_RTL_V
`define SHIFT_REGISTER_8B_RTL_V

`include "lab3/DFFRE_RTL.v"

module ShiftRegister_8b_RTL
(
  (* keep=1 *) input  logic       clk,
  (* keep=1 *) input  logic       rst,
  (* keep=1 *) input  logic       en,
  (* keep=1 *) input  logic       sin,
  (* keep=1 *) output logic       sout,
  (* keep=1 *) output logic [7:0] pout
);

  DFFRE_RTL ff0
  (
    .clk (clk),
    .rst (rst),
    .en  (en),
    .d   (sin),
    .q   (pout[0])
  );

  DFFRE_RTL ff1
  (
    .clk (clk),
    .rst (rst),
    .en  (en),
    .d   (pout[0]),
    .q   (pout[1])
  );

  DFFRE_RTL ff2
  (
    .clk (clk),
    .rst (rst),
    .en  (en),
    .d   (pout[1]),
    .q   (pout[2])
  );

  DFFRE_RTL ff3
  (
    .clk (clk),
    .rst (rst),
    .en  (en),
    .d   (pout[2]),
    .q   (pout[3])
  );

  DFFRE_RTL ff4
  (
    .clk (clk),
    .rst (rst),
    .en  (en),
    .d   (pout[3]),
    .q   (pout[4])
  );

  DFFRE_RTL ff5
  (
    .clk (clk),
    .rst (rst),
    .en  (en),
    .d   (pout[4]),
    .q   (pout[5])
  );

  DFFRE_RTL ff6
  (
    .clk (clk),
    .rst (rst),
    .en  (en),
    .d   (pout[5]),
    .q   (pout[6])
  );

  DFFRE_RTL ff7
  (
    .clk (clk),
    .rst (rst),
    .en  (en),
    .d   (pout[6]),
    .q   (pout[7])
  );

  assign sout = pout[7];

endmodule

`endif  /* SHIFT_REGISTER_8B_RTL_V */

