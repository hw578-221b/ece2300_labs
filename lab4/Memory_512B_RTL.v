//========================================================================
// Memory_512B_RTL
//========================================================================

`ifndef MEMORY_512B_RTL_V
`define MEMORY_512B_RTL_V

`include "lab4/tinyrv1.v"

module Memory_512B_RTL
(
  (* keep=1 *) input logic         clk,
  (* keep=1 *) input logic         rst,

  (* keep=1 *) input logic         mem0_val,
  (* keep=1 *) input logic         mem0_type,
  (* keep=1 *) input logic [31:0]  mem0_addr,
  (* keep=1 *) input logic [31:0]  mem0_wdata,
  (* keep=1 *) output logic [31:0] mem0_rdata,

  (* keep=1 *) input logic         mem1_val,
  (* keep=1 *) input logic         mem1_type,
  (* keep=1 *) input logic [31:0]  mem1_addr,
  (* keep=1 *) input logic [31:0]  mem1_wdata,
  (* keep=1 *) output logic [31:0] mem1_rdata,

  (* keep=1 *) output logic        error
);

  //----------------------------------------------------------------------
  // Memory Index
  //----------------------------------------------------------------------

  logic [6:0] mem0_addr_idx;
  assign mem0_addr_idx = mem0_addr[8:2];

  logic [6:0] mem1_addr_idx;
  assign mem1_addr_idx = mem1_addr[8:2];

  //----------------------------------------------------------------------
  // Memory Array
  //----------------------------------------------------------------------
  // We are organizing the memory as 128 rows with 4B per row

  logic [31:0] mem [128];

  //----------------------------------------------------------------------
  // Write Ports
  //----------------------------------------------------------------------

  always_ff @( posedge clk ) begin

    if ( rst ) begin

      mem[0] <= 32'h00200093;  //  0 addi x1, x0, 2
      mem[1] <= 32'h00208113;  //  4 addi x2, x1, 2
      mem[2] <= 32'h20202823;  //  8 sw   x2, 0x210(x0)
      mem[3] <= 32'h0000006F;  // 12 jal  x0, 12

    end
    else begin

      if ( mem0_val && (mem0_type == 1) && (mem0_addr[31:9] == 0) )
        mem[mem0_addr_idx] <= mem0_wdata;

      if ( mem1_val && (mem1_type == 1) && (mem1_addr[31:9] == 0) )
        mem[mem1_addr_idx] <= mem1_wdata;

    end
  end

  //----------------------------------------------------------------------
  // Read Ports
  //----------------------------------------------------------------------

  always_comb begin

    if ( mem0_val && (mem0_type == 0) )
      mem0_rdata = mem[mem0_addr_idx];
    else
      mem0_rdata = 'x;

    if ( mem1_val && (mem1_type == 0) )
      mem1_rdata = mem[mem1_addr_idx];
    else
      mem1_rdata = 'x;

  end

  //----------------------------------------------------------------------
  // Error Checking
  //----------------------------------------------------------------------
  // We check for several errors and report them by setting an error
  // output to one until reset.

  logic found_error;

  always_ff @( posedge clk ) begin
    if ( rst )
      error <= 1'b0;
    else if ( !rst && found_error )
      error <= 1'b1;
    else if ( !rst && !found_error )
      error <= error;
    else
      error <= 'x;
  end

  always_comb begin

    // Default is no error

    found_error = 1'b0;

    // Unaligned Address Check

    if ( mem0_val && (mem0_addr[1:0] != 2'b00) )
      found_error = 1'b1;

    if ( mem1_val && (mem1_addr[1:0] != 2'b00) )
      found_error = 1'b1;

    // Out-of-Range Address Check

    if ( mem0_val && (mem0_addr >= 32'h200) )
      found_error = 1'b1;

    if ( mem1_val && (mem1_addr >= 32'h220) )
      found_error = 1'b1;

    // Mem0 Address Check

    if ( mem0_val && (mem0_type == 0) && (mem0_addr >= 32'h100) )
      found_error = 1'b1;

    // Mem0 Valid Instruction Check

    if ( mem0_val && (mem0_type == 0) ) begin
      casez ( mem0_rdata )
        `TINYRV1_INST_ADD,
        `TINYRV1_INST_ADDI,
        `TINYRV1_INST_MUL,
        `TINYRV1_INST_LW,
        `TINYRV1_INST_SW,
        `TINYRV1_INST_JAL,
        `TINYRV1_INST_JR,
        `TINYRV1_INST_BNE: ; // Legal instruction
        default: found_error = 1'b1;
      endcase
    end

    // Mem1 Address Check

    if ( mem1_val && (mem1_addr < 32'h100) )
      found_error = 1'b1;

    // MMIO input registers are read-only

    if ( mem1_val && (mem1_addr >= 32'h200) && (mem1_addr < 32'h210)
                  && (mem1_type == 1) )
      found_error = 1'b1;

    // MMIO output registers are write-only

    if ( mem1_val && (mem1_addr >= 32'h210) && (mem1_addr < 32'h220)
                  && (mem1_type == 0) )
      found_error = 1'b1;

  end

endmodule

`endif /* MEMORY_512B_RTL_V */

