//========================================================================
// AccumXcel_RTL
//========================================================================

`ifndef ACCUM_XCEL_RTL_V
`define ACCUM_XCEL_RTL_V

`include "ece2300/ece2300-misc.v"
`include "lab4/AccumXcelDpath_RTL.v"
`include "lab4/AccumXcelCtrl_RTL.v"

module AccumXcel_RTL
(
  (* keep=1 *) input  logic        clk,
  (* keep=1 *) input  logic        rst,

  // Input val/rdy interface

  (* keep=1 *) input  logic        in_val,
  (* keep=1 *) input  logic  [2:0] in_size,
  (* keep=1 *) output logic        in_rdy,

  // Result

  (* keep=1 *) output logic [31:0] result,

  // Memory interface

  (* keep=1 *) output logic        mem_val,
  (* keep=1 *) output logic [31:0] mem_addr,
  (* keep=1 *) input  logic [31:0] mem_rdata
);

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Add any signals as necessary
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

  // remove these lines before starting your implementation
  `ECE2300_UNUSED( clk );
  `ECE2300_UNUSED( rst );
  `ECE2300_UNUSED( in_val );
  `ECE2300_UNUSED( in_size );
  `ECE2300_FLOATING( in_rdy );
  `ECE2300_FLOATING( result );
  `ECE2300_FLOATING( mem_val );
  `ECE2300_FLOATING( mem_addr );
  `ECE2300_UNUSED( mem_rdata );

  // Instantiate/Connect Datapath and Control Unit

  AccumXcelCtrl_RTL ctrl
  (
    .*
  );

  AccumXcelDpath_RTL dpath
  (
    .*
  );

endmodule

`endif /* ACCUM_XCEL_RTL_V */
