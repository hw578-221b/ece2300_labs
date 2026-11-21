//========================================================================
// AccumXcelCtrl_RTL
//========================================================================

`ifndef ACCUM_XCEL_CTRL_RTL_V
`define ACCUM_XCEL_CTRL_RTL_V

`include "ece2300/ece2300-misc.v"
`include "lab3/DFFR_RTL.v"

module AccumXcelCtrl_RTL
(
  input  logic        clk,
  input  logic        rst,

  input  logic        in_val,
  output logic        in_rdy,

  output logic        mem_val,

  // control signals
  output logic        start,
  output logic        reg_en,
  input  logic        done
);
  
  // note that done is 1 both after reset and when idle
  assign in_rdy = done;

  assign mem_val = !done && !rst;

  assign start = in_val && in_rdy && !rst;

  // enable register when accepting a request or when accumulation not done
  // equivalent condition: assign reg_en = start || (!start && !done);
  assign reg_en = start || !done;

  `ECE2300_UNUSED(clk);

endmodule

`endif /* ACCUM_XCEL_CTRL_RTL_V */
