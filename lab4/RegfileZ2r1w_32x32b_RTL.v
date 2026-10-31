//========================================================================
// RegfileZ2r1w_32x32b_RTL
//========================================================================
// Register file with 32 32-bit entries, two read ports, and one write
// port. Reading register zero should always return zero. If waddr ==
// raddr then rdata should be the old data.

`ifndef REGFILE_Z_2R1W_32X32B_RTL_V
`define REGFILE_Z_2R1W_32X32B_RTL_V

`include "ece2300/ece2300-misc.v"

module RegfileZ2r1w_32x32b_RTL
(
  (* keep=1 *) input  logic        clk,

  (* keep=1 *) input  logic        wen,
  (* keep=1 *) input  logic  [4:0] waddr,
  (* keep=1 *) input  logic [31:0] wdata,

  (* keep=1 *) input  logic  [4:0] raddr0,
  (* keep=1 *) output logic [31:0] rdata0,

  (* keep=1 *) input  logic  [4:0] raddr1,
  (* keep=1 *) output logic [31:0] rdata1
);

  //''' ACTIVITY '''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // Implement a 32-entry 32-bit regfile
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
  // Write ports are sequential and should be implemented in a single
  // always_ff block, while read ports are combinational and should be
  // implemented with assign statements.

  // You must name the actual memory array m as follows to ensure the
  // processor simulator TUI works.
  //
  //   logic [31:0] m [32];
  //

  // remove these lines before starting your implementation
  `ECE2300_UNUSED( clk );
  `ECE2300_UNUSED( wen );
  `ECE2300_UNUSED( waddr );
  `ECE2300_UNUSED( wdata );
  `ECE2300_UNUSED( raddr0 );
  `ECE2300_FLOATING( rdata0 );
  `ECE2300_UNUSED( raddr1 );
  `ECE2300_FLOATING( rdata1 );

endmodule

`endif /* REGFILE_Z_2R1W_32x32b_RTL_V */
