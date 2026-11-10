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

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement the memory bus address decoder
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // You can only use assign statements. Do not use an always block.

  // remove these lines before starting your implementation
  `ECE2300_UNUSED( addr );
  `ECE2300_FLOATING( sel_mem );
  `ECE2300_FLOATING( sel_in0 );
  `ECE2300_FLOATING( sel_in1 );
  `ECE2300_FLOATING( sel_in2 );
  `ECE2300_FLOATING( sel_in3 );
  `ECE2300_FLOATING( sel_out0 );
  `ECE2300_FLOATING( sel_out1 );
  `ECE2300_FLOATING( sel_out2 );
  `ECE2300_FLOATING( sel_out3 );

endmodule

`endif /* MEMORY_BUS_ADDR_DECODER_V */

