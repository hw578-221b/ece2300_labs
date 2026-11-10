//========================================================================
// MemoryBusReadDataMux_RTL
//========================================================================

`ifndef MEMORY_BUS_READ_DATA_MUX_V
`define MEMORY_BUS_READ_DATA_MUX_V

`include "ece2300/ece2300-misc.v"

module MemoryBusReadDataMux_RTL
(
  (* keep=1 *) input  logic [31:0] mem,
  (* keep=1 *) input  logic [31:0] in0,
  (* keep=1 *) input  logic [31:0] in1,
  (* keep=1 *) input  logic [31:0] in2,
  (* keep=1 *) input  logic [31:0] in3,
  (* keep=1 *) input  logic        sel_mem,
  (* keep=1 *) input  logic        sel_in0,
  (* keep=1 *) input  logic        sel_in1,
  (* keep=1 *) input  logic        sel_in2,
  (* keep=1 *) input  logic        sel_in3,
  (* keep=1 *) output logic [31:0] out
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement the memory bus read data mux
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // You should use an always block with a case statement.

  // remove these lines before starting your implementation
  `ECE2300_UNUSED( mem );
  `ECE2300_UNUSED( in0 );
  `ECE2300_UNUSED( in1 );
  `ECE2300_UNUSED( in2 );
  `ECE2300_UNUSED( in3 );
  `ECE2300_UNUSED( sel_mem );
  `ECE2300_UNUSED( sel_in0 );
  `ECE2300_UNUSED( sel_in1 );
  `ECE2300_UNUSED( sel_in2 );
  `ECE2300_UNUSED( sel_in3 );
  `ECE2300_FLOATING( out );

endmodule

`endif /* MEMORY_BUS_READ_DATA_MUX_V */
