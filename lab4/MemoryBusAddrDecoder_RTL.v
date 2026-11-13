//========================================================================
// MemoryBusAddrDecoder_RTL
//========================================================================

`ifndef MEMORY_BUS_ADDR_DECODER_V
`define MEMORY_BUS_ADDR_DECODER_V

`include "ece2300/ece2300-misc.v"

module MemoryBusAddrDecoder_RTL
(
  (* keep=1 *) input  logic [31:0] addr,
  (* keep=1 *) output logic        sel_mem,
  (* keep=1 *) output logic        sel_in0,
  (* keep=1 *) output logic        sel_in1,
  (* keep=1 *) output logic        sel_in2,
  (* keep=1 *) output logic        sel_in3,
  (* keep=1 *) output logic        sel_out0,
  (* keep=1 *) output logic        sel_out1,
  (* keep=1 *) output logic        sel_out2,
  (* keep=1 *) output logic        sel_out3
);

  // You can only use assign statements. Do not use an always block.

  assign sel_mem  = ~|(addr >> 9);

  assign sel_in0  = (addr == 32'd512);
  assign sel_in1  = (addr == 32'd516);
  assign sel_in2  = (addr == 32'd520);
  assign sel_in3  = (addr == 32'd524);

  assign sel_out0 = (addr == 32'd528);
  assign sel_out1 = (addr == 32'd532);
  assign sel_out2 = (addr == 32'd536);
  assign sel_out3 = (addr == 32'd540);

endmodule

`endif  /* MEMORY_BUS_ADDR_DECODER_V */

