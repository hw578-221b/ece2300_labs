//========================================================================
// SPI_RTL
//========================================================================

`ifndef SPI_RTL_V
`define SPI_RTL_V

`include "ece2300/ece2300-misc.v"
`include "lab4/EdgeDetector_RTL.v"
`include "lab4/Synchronizer_RTL.v"
`include "lab4/ShiftRegister_48b_RTL.v"

module SPI_RTL
(
  (* keep=1 *) input  logic        clk,
  (* keep=1 *) input  logic        rst,

  // Serial Peripheral Interface

  (* keep=1 *) input  logic        cs,
  (* keep=1 *) input  logic        sclk,
  (* keep=1 *) input  logic        mosi,
  (* keep=1 *) output logic        miso,

  // On-chip Interface

  (* keep=1 *) output logic        out_val,
  (* keep=1 *) output logic [47:0] out_msg
);

  logic cs_sync, sclk_sync, mosi_sync, shift_en;

  Synchronizer_RTL sync_cs
  (
    .clk(clk),
    .d(cs),  
    .q(cs_sync)
  );

  Synchronizer_RTL sync_sclk
  (
    .clk(clk),
    .d(sclk),  
    .q(sclk_sync)
  );

  Synchronizer_RTL sync_mosi
  (
    .clk(clk),
    .d(mosi),  
    .q(mosi_sync)
  );

  EdgeDetector_RTL ED_cs
  (
    .clk(clk),    
    .d(cs_sync),      
    .pos_edge(out_val)
  );

  EdgeDetector_RTL ED_sclk
  (
    .clk(clk),    
    .d(sclk_sync),      
    .pos_edge(shift_en)
  );

  ShiftRegister_48b_RTL shift_reg_48b
  (
    .clk(clk),
    .rst(rst),
    .en(shift_en), 
    .sin(mosi_sync),
    .pout(out_msg)
  );

  assign miso = 1'b0;
  
endmodule

`endif /* SPI_RTL_V */
