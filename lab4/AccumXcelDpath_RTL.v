//========================================================================
// AccumXcelDpath
//========================================================================

`ifndef ACCUM_XCEL_DPATH_RTL_V
`define ACCUM_XCEL_DPATH_RTL_V

`include "ece2300/ece2300-misc.v"
`include "lab4/Adder_32b_GL.v"
`include "lab4/Mux2_32b_RTL.v"
`include "lab4/Register_32b_RTL.v"
`include "lab4/EqComparator_32b_RTL.v"

module AccumXcelDpath_RTL
(
  input  logic        clk,
  input  logic        rst,
  
  input  logic [2:0]  in_size,

  output logic [31:0] mem_addr,
  input  logic [31:0] mem_rdata,

  output logic [31:0] result,
  
  // control signals
  input  logic        start,
  input  logic        reg_en,
  output logic        done
);

  logic [31:0] addr_adder_out, addr_reg_in;

  Mux2_32b_RTL addr_mux
  (
    .in0(addr_adder_out),
    .in1(32'h100),
    .sel(start),
    .out(addr_reg_in) 
  );

  Register_32b_RTL addr_reg
  (
    .clk(clk),
    .rst(rst),
    .en(reg_en),
    .d(addr_reg_in),
    .q(mem_addr)
  );
  
  Adder_32b_GL addr_adder
  (
    .in0(mem_addr),
    .in1(32'd4),
    .sum(addr_adder_out)
  );

  logic [31:0] data_adder_out, data_reg_in;

  Mux2_32b_RTL data_mux
  (
    .in0(data_adder_out),
    .in1(32'd0),
    .sel(start),
    .out(data_reg_in) 
  );

  Register_32b_RTL data_reg
  (
    .clk(clk),
    .rst(rst),
    .en(reg_en),
    .d(data_reg_in),
    .q(result)
  );
  
  Adder_32b_GL data_adder
  (
    .in0(result),
    .in1(mem_rdata),
    .sum(data_adder_out)
  );

  logic [31:0] size_adder_out, size_reg_in, size_reg_out;

  Mux2_32b_RTL size_mux
  (
    .in0(size_adder_out),
    .in1(32'd0),
    .sel(start),
    .out(size_reg_in) 
  );

  Register_32b_RTL size_reg
  (
    .clk(clk),
    .rst(rst),
    .en(reg_en),
    .d(size_reg_in),
    .q(size_reg_out)
  );
  
  Adder_32b_GL size_adder
  (
    .in0(size_reg_out),
    .in1(32'd1),
    .sum(size_adder_out)
  );

  logic [31:0] size;

  Register_32b_RTL in_reg
  (
    .clk(clk),
    .rst(rst),
    .en(start),
    .d({29'b0, in_size}),
    .q(size)
  );

  EqComparator_32b_RTL cmp
  (
    .in0(size_reg_out),
    .in1(size),
    .eq(done) 
  );


endmodule

`endif /* ACCUM_XCEL_DPATH_RTL_V */
