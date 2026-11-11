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

  // You should use an always block with a case statement.

  logic [4:0] state;
  assign state = {sel_mem, sel_in0, sel_in1, sel_in2, sel_in3};

  always_comb begin
    case(state)
      5'b10000: out = mem;
      5'b01000: out = in0;
      5'b00100: out = in1;
      5'b00010: out = in2;
      5'b00001: out = in3;

      default:  out = 32'b0;
    endcase
  end

endmodule

`endif  /* MEMORY_BUS_READ_DATA_MUX_V */
