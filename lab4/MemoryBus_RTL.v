//========================================================================
// MemoryBus_RTL
//========================================================================

`ifndef MEMORY_BUS_RTL_V
`define MEMORY_BUS_RTL_V

`include "lab4/Mux2_32b_RTL.v"
`include "lab4/Register_32b_RTL.v"
`include "lab4/MemoryBusAddrDecoder_RTL.v"
`include "lab4/MemoryBusReadDataMux_RTL.v"

module MemoryBus_RTL
(
  (* keep=1 *) input  logic        clk,
  (* keep=1 *) input  logic        rst,

  // Host Interface

  (* keep=1 *) input  logic        hmem_val,
  (* keep=1 *) input  logic [31:0] hmem_addr,
  (* keep=1 *) input  logic [31:0] hmem_wdata,

  // Processor Interface

  (* keep=1 *) input  logic        imem_val,
  (* keep=1 *) input  logic [31:0] imem_addr,
  (* keep=1 *) output logic [31:0] imem_rdata,

  (* keep=1 *) input  logic        dmem_val,
  (* keep=1 *) input  logic        dmem_type,
  (* keep=1 *) input  logic [31:0] dmem_addr,
  (* keep=1 *) input  logic [31:0] dmem_wdata,
  (* keep=1 *) output logic [31:0] dmem_rdata,

  // Memory Interface

  (* keep=1 *) output logic        mem0_val,
  (* keep=1 *) output logic        mem0_type,
  (* keep=1 *) output logic [31:0] mem0_addr,
  (* keep=1 *) output logic [31:0] mem0_wdata,
  (* keep=1 *) input  logic [31:0] mem0_rdata,

  (* keep=1 *) output logic        mem1_val,
  (* keep=1 *) output logic        mem1_type,
  (* keep=1 *) output logic [31:0] mem1_addr,
  (* keep=1 *) output logic [31:0] mem1_wdata,
  (* keep=1 *) input  logic [31:0] mem1_rdata,

  // Memory Mapped I/O Interface

  (* keep=1 *) input  logic [31:0] in0,
  (* keep=1 *) input  logic [31:0] in1,
  (* keep=1 *) input  logic [31:0] in2,
  (* keep=1 *) input  logic [31:0] in3,

  (* keep=1 *) output logic [31:0] out0,
  (* keep=1 *) output logic [31:0] out1,
  (* keep=1 *) output logic [31:0] out2,
  (* keep=1 *) output logic [31:0] out3
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement the memory bus
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // You should instantiate a Mux2_32b_RTL, MemoryBusAddrDecoder_RTL,
  // four Register_32b_RTL (for the output registers), and a
  // MemoryBusReadDataMux_RTL. You can also use assign statements with
  // simple Boolean operators (~ | & ^). You cannot use more complex
  // operators nor always blocks.

  // remove these lines before starting your implementation
  `ECE2300_UNUSED( clk );
  `ECE2300_UNUSED( rst );
  `ECE2300_UNUSED( hmem_val );
  `ECE2300_UNUSED( hmem_addr );
  `ECE2300_UNUSED( hmem_wdata );
  `ECE2300_UNUSED( imem_val );
  `ECE2300_UNUSED( imem_addr );
  `ECE2300_FLOATING( imem_rdata );
  `ECE2300_UNUSED( dmem_val );
  `ECE2300_UNUSED( dmem_type );
  `ECE2300_UNUSED( dmem_addr );
  `ECE2300_UNUSED( dmem_wdata );
  `ECE2300_FLOATING( dmem_rdata );
  `ECE2300_FLOATING( mem0_val );
  `ECE2300_FLOATING( mem0_type );
  `ECE2300_FLOATING( mem0_addr );
  `ECE2300_FLOATING( mem0_wdata );
  `ECE2300_UNUSED( mem0_rdata );
  `ECE2300_FLOATING( mem1_val );
  `ECE2300_FLOATING( mem1_type );
  `ECE2300_FLOATING( mem1_addr );
  `ECE2300_FLOATING( mem1_wdata );
  `ECE2300_UNUSED( mem1_rdata );
  `ECE2300_UNUSED( in0 );
  `ECE2300_UNUSED( in1 );
  `ECE2300_UNUSED( in2 );
  `ECE2300_UNUSED( in3 );
  `ECE2300_FLOATING( out0 );
  `ECE2300_FLOATING( out1 );
  `ECE2300_FLOATING( out2 );
  `ECE2300_FLOATING( out3 );

endmodule

`endif /* MEMORY_BUS_V */
