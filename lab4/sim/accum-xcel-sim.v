//========================================================================
// accum-xcel-sim +switches=000
//========================================================================
// Author : Christopher Batten (Cornell)
// Date   : September 7, 2024

`define CYCLE_TIME 10

`include "ece2300/SevenSegFL.v"
`include "lab1/DisplayOpt_GL.v"
`include "lab4/AccumXcel_RTL.v"
`include "ece2300/TestMemory_512B.v"

module Top();

  //----------------------------------------------------------------------
  // Clock/Reset
  //----------------------------------------------------------------------

  // verilator lint_off BLKSEQ
  logic clk;
  initial clk = 1'b1;
  always #(`CYCLE_TIME/2) clk = ~clk;
  // verilator lint_on BLKSEQ

  logic rst;

  //----------------------------------------------------------------------
  // Instantiate accelerator, test memory, displays
  //----------------------------------------------------------------------

  logic        mem_val;
  logic [31:0] mem_addr;
  logic [31:0] mem_rdata;

  logic        in_val;
  logic        in_rdy;
  logic  [2:0] in_size;

  logic [31:0] result;

  AccumXcel_RTL dut
  (
    .*
  );

  logic [31:0] mem0_rdata;

  TestMemory mem
  (
    .clk        (clk),
    .rst        (rst),

    .mem0_val   ('0),
    .mem0_type  ('x),
    .mem0_addr  ('x),
    .mem0_wdata ('x),
    .mem0_rdata (mem0_rdata),

    .mem1_val   (mem_val),
    .mem1_type  (1'b0),
    .mem1_addr  (mem_addr),
    .mem1_wdata ('x),
    .mem1_rdata (mem_rdata)
  );

  `ECE2300_UNUSED( mem0_rdata );

  logic [6:0] size_seg_tens;
  logic [6:0] size_seg_ones;

  DisplayOpt_GL display_size
  (
    .in       ({ 2'b0, in_size }),
    .seg_tens (size_seg_tens),
    .seg_ones (size_seg_ones)
  );

  logic [6:0] result_seg_tens;
  logic [6:0] result_seg_ones;

  DisplayOpt_GL display_result
  (
    .in       (result[4:0]),
    .seg_tens (result_seg_tens),
    .seg_ones (result_seg_ones)
  );

  //----------------------------------------------------------------------
  // Instantiate seven-segment FL models
  //----------------------------------------------------------------------

  SevenSegFL size_seg_tens_fl
  (
    .in (size_seg_tens)
  );

  SevenSegFL size_seg_ones_fl
  (
    .in (size_seg_ones)
  );

  SevenSegFL result_seg_tens_fl
  (
    .in (result_seg_tens)
  );

  SevenSegFL result_seg_ones_fl
  (
    .in (result_seg_ones)
  );

  //----------------------------------------------------------------------
  // Simulate one cycle
  //----------------------------------------------------------------------

  int total_cycles = 0;
  int stat_cycles = 0;

  task tick();

    #8;

    $write( "%3d: ", total_cycles );

    if      (  in_val &&  in_rdy ) $write( "%d", in_size );
    else if (  in_val && !in_rdy ) $write( "#" );
    else if ( !in_val &&  in_rdy ) $write( " " );
    else if ( !in_val && !in_rdy ) $write( "." );
    else                           $write( "x" );

    $write( " (" );
    $write( ") " );

    if ( in_rdy )
      $write( "%x", result );
    else
      $write( "        " );

    $write( " | " );

    if ( mem_val )
      $write( "rd:%x:%x", mem_addr, mem_rdata );

    $write( "\n" );

    total_cycles = total_cycles + 1;

    if ( !in_rdy )
      stat_cycles = stat_cycles + 1;

    #2;

  endtask

  //----------------------------------------------------------------------
  // Perform the simulation
  //----------------------------------------------------------------------

  logic [2:0] switches;
  string vcd_filename;

  initial begin

    // Process command line arguments

    if ( $test$plusargs( "help" ) ) begin
      $display("");
      $display(" accum-xcel-sim +switches=000");
      $display("");
      $finish;
    end

    if ( !$value$plusargs( "switches=%b", switches ) )
      switches = 3'b000;

    if ( $value$plusargs( "dump-vcd=%s", vcd_filename ) ) begin
      $dumpfile(vcd_filename);
      $dumpvars();
    end

    // Initialize memory

    mem.write( 'h100, 4 ); // accumulate result = 4
    mem.write( 'h104, 1 ); // accumulate result = 5
    mem.write( 'h108, 6 ); // accumulate result = 11
    mem.write( 'h10c, 2 ); // accumulate result = 13
    mem.write( 'h110, 5 ); // accumulate result = 18
    mem.write( 'h114, 0 ); // accumulate result = 18
    mem.write( 'h118, 3 ); // accumulate result = 21
    mem.write( 'h11c, 8 ); // extra element

    // Initial values

    total_cycles = 0;
    stat_cycles  = 0;
    in_val  = 0;
    in_size = switches;

    // Advance time

    #1;

    // Reset sequence

    $display("");

    rst = 1;
    tick();
    tick();
    tick();
    rst = 0;

    // Send input message

    in_val = 1;
    tick();
    in_val = 0;

    // Simulate 1000 cycles or until done

    while ( (in_rdy !== 1'b1) && (total_cycles < 1000) )
      tick();

    if ( in_rdy !== 1'b1 )
      $fatal( 1, "accum-xcel-sim: timed out waiting for accelerator after %0d cycles",
              total_cycles );

    // Simulate a few more cycles

    for ( int i = 0; i < 5; i++ )
      tick();

    // Display output

    $write( "\n" );
    for ( int i = 0; i < 7; i++ ) begin

      $write( "  " );
      size_seg_tens_fl.write_row( i );
      $write( "  " );
      size_seg_ones_fl.write_row( i );

      $write( "    " );
      result_seg_tens_fl.write_row( i );
      $write( "  " );
      result_seg_ones_fl.write_row( i );

      $write( "\n" );
    end
    $write( "\n" );

    $display( "" );
    $display( "total_cycles = %-0d", total_cycles );
    $display( "stat_cycles  = %-0d", stat_cycles );

    $display( "" );

    $finish;
  end

endmodule

