//========================================================================
// ShiftRegister_48b_RTL
//========================================================================

`ifndef SHIFT_REGISTER_48B_RTL_V
`define SHIFT_REGISTER_48B_RTL_V

`include "ece2300/ece2300-misc.v"
`include "lab4/ShiftRegister_8b_RTL.v"

module ShiftRegister_48b_RTL
(
  (* keep=1 *) input  logic        clk,
  (* keep=1 *) input  logic        rst,
  (* keep=1 *) input  logic        en,
  (* keep=1 *) input  logic        sin,
  (* keep=1 *) output logic [47:0] pout
);

  logic [5:0] tmp;

  ShiftRegister_8b_RTL shift_reg0
  (
    .clk  (clk),
    .rst  (rst),
    .en   (en),
    .sin  (sin),
    .sout (tmp[0]),
    .pout (pout[7:0])
  );

  ShiftRegister_8b_RTL shift_reg1
  (
    .clk  (clk),
    .rst  (rst),
    .en   (en),
    .sin  (tmp[0]),
    .sout (tmp[1]),
    .pout (pout[15:8])
  );

  ShiftRegister_8b_RTL shift_reg2
  (
    .clk  (clk),
    .rst  (rst),
    .en   (en),
    .sin  (tmp[1]),
    .sout (tmp[2]),
    .pout (pout[23:16])
  );

  ShiftRegister_8b_RTL shift_reg3
  (
    .clk  (clk),
    .rst  (rst),
    .en   (en),
    .sin  (tmp[2]),
    .sout (tmp[3]),
    .pout (pout[31:24])
  );

  ShiftRegister_8b_RTL shift_reg4
  (
    .clk  (clk),
    .rst  (rst),
    .en   (en),
    .sin  (tmp[3]),
    .sout (tmp[4]),
    .pout (pout[39:32])
  );

  ShiftRegister_8b_RTL shift_reg5
  (
    .clk  (clk),
    .rst  (rst),
    .en   (en),
    .sin  (tmp[4]),
    .sout (tmp[5]),
    .pout (pout[47:40])
  );

  `ECE2300_UNUSED(tmp[5]);

endmodule

`endif  /* SHIFT_REGISTER_48B_RTL_V */

