//========================================================================
// TestMemory_512B
//========================================================================
// A non-synthesizable memory used for testing.

`ifndef TEST_MEMORY_512B_V
`define TEST_MEMORY_512B_V

`include "ece2300/ece2300-misc.v"
`include "ece2300/ece2300-test.v"

module TestMemory
(
  input  logic        clk,
  input  logic        rst,

  input  logic        mem0_val,
  input  logic        mem0_type,
  input  logic [31:0] mem0_addr,
  input  logic [31:0] mem0_wdata,
  output logic [31:0] mem0_rdata,

  input  logic        mem1_val,
  input  logic        mem1_type,
  input  logic [31:0] mem1_addr,
  input  logic [31:0] mem1_wdata,
  output logic [31:0] mem1_rdata
);

  //----------------------------------------------------------------------
  // Memory Index
  //----------------------------------------------------------------------

  logic [6:0] mem0_addr_idx;
  assign mem0_addr_idx = mem0_addr[8:2];

  `ECE2300_UNUSED( mem0_addr[31:9] );
  `ECE2300_UNUSED( mem0_addr[1:0] );

  logic [6:0] mem1_addr_idx;
  assign mem1_addr_idx = mem1_addr[8:2];

  `ECE2300_UNUSED( mem1_addr[31:9] );
  `ECE2300_UNUSED( mem1_addr[1:0] );

  //----------------------------------------------------------------------
  // Memory Array
  //----------------------------------------------------------------------
  // We are organizing the memory as 128 rows with 4B per row

  logic [31:0] m [128];

  //----------------------------------------------------------------------
  // Write Ports
  //----------------------------------------------------------------------

  always_ff @( posedge clk ) begin

    if ( mem0_val && (mem0_type == 1) && (mem0_addr[31:9] == 0) )
      m[mem0_addr_idx] <= mem0_wdata;

    if ( mem1_val && (mem1_type == 1) && (mem1_addr[31:9] == 0) )
      m[mem1_addr_idx] <= mem1_wdata;

  end

  //----------------------------------------------------------------------
  // Read Ports
  //----------------------------------------------------------------------

  always_comb begin

    if ( mem0_val && (mem0_type == 0) )
      mem0_rdata = m[mem0_addr_idx];
    else
      mem0_rdata = 'x;

    if ( mem1_val && (mem1_type == 0) )
      mem1_rdata = m[mem1_addr_idx];
    else
      mem1_rdata = 'x;

  end

  //----------------------------------------------------------------------
  // Reset Check
  //----------------------------------------------------------------------
  // mem0_val and mem1_val should never be 1 during reset

  always @( posedge clk ) begin
    if ( rst && mem0_val ) begin
      $display( `ECE2300_RED, "FAILED", `ECE2300_RESET,
                "\n\n Test Memory Error: mem0_val must be low while rst is high!\n" );
      $finish;
    end
  end

  always @( posedge clk ) begin
    if ( rst && mem1_val ) begin
      $display( `ECE2300_RED, "FAILED", `ECE2300_RESET,
                "\n\n Test Memory Error: mem1_val must be low while rst is high!\n" );
      $finish;
    end
  end

  //----------------------------------------------------------------------
  // Memory Valid Check
  //----------------------------------------------------------------------
  // mem0_val and mem1_val should never be x when not in reset

  always @( posedge clk ) begin
    if ( !rst && mem0_val === 'x) begin
      $display( `ECE2300_RED, "FAILED", `ECE2300_RESET,
                "\n\n Test Memory Error: mem0_val cannot be 'x outside of rst!\n" );
      $finish;
    end
  end

  always @( posedge clk ) begin
    if ( !rst && mem1_val === 'x) begin
      $display( `ECE2300_RED, "FAILED", `ECE2300_RESET,
                "\n\n Test Memory Error: mem1_val cannot be 'x outside of rst!\n" );
      $finish;
    end
  end

  //----------------------------------------------------------------------
  // Unaligned Address Check
  //----------------------------------------------------------------------
  // Bottom two bits of address must always be zero

  always @( posedge clk ) begin
    if ( mem0_val && (mem0_addr[1:0] != 2'b00) ) begin
      $display( `ECE2300_RED, "FAILED", `ECE2300_RESET,
                "\n\n Test Memory Error: mem0_addr 0x%0h is not word-aligned!\n", mem0_addr );
      $finish;
    end
  end

  always @( posedge clk ) begin
    if ( mem1_val && (mem1_addr[1:0] != 2'b00) ) begin
      $display( `ECE2300_RED, "FAILED", `ECE2300_RESET,
                "\n\n Test Memory Error: mem1_addr 0x%0h is not word-aligned!\n", mem1_addr );
      $finish;
    end
  end

  //----------------------------------------------------------------------
  // Out-of-Range Address Check
  //----------------------------------------------------------------------
  // Cannot access addresses >= 512

  always @( posedge clk ) begin
    if ( mem0_val && (mem0_addr >= 32'h200) ) begin
      $display( `ECE2300_RED, "FAILED", `ECE2300_RESET,
                "\n\n Test Memory Error: mem0_addr 0x%0h is out of range!\n", mem0_addr );
      $finish;
    end
  end

  always @( posedge clk ) begin
    if ( mem1_val && (mem1_addr >= 32'h200) ) begin
      $display( `ECE2300_RED, "FAILED", `ECE2300_RESET,
                "\n\n Test Memory Error: mem1_addr 0x%0h is out of range!\n", mem1_addr );
      $finish;
    end
  end

  //----------------------------------------------------------------------
  // Mem0 Address Check
  //----------------------------------------------------------------------
  // Cannot read addresses >= 256 using mem0 port

  always @( posedge clk ) begin
    if ( mem0_val && (mem0_type == 0) && (mem0_addr >= 256) ) begin
      $display( `ECE2300_RED, "FAILED", `ECE2300_RESET,
                "\n\n Test Memory Error: Cannot read from 0x%0h using mem0 port!\n", mem0_addr );
      $finish;
    end
  end

  //----------------------------------------------------------------------
  // Mem1 Address Check
  //----------------------------------------------------------------------
  // Cannot access addresses < 256 using mem1 port

  always @( posedge clk ) begin
    if ( mem1_val && (mem1_addr < 256) ) begin
      $display( `ECE2300_RED, "FAILED", `ECE2300_RESET,
                "\n\n Test Memory Error: Cannot access 0x%0h using mem1 port!\n", mem1_addr );
      $finish;
    end
  end

  //----------------------------------------------------------------------
  // Test Interface
  //----------------------------------------------------------------------

  logic [31:0] addr_unused;

  task write( input logic [31:0] addr, input logic [31:0] wdata );
    addr_unused = addr;
    m[addr[8:2]] = wdata;
  endtask

  function [31:0] read( input logic [31:0] addr );
    addr_unused = addr;
    return m[addr[8:2]];
  endfunction

endmodule

`endif /* TEST_MEMORY_512B_V */

