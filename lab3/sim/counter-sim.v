//========================================================================
// counter-sim +switches=00000
//========================================================================
// Author : Christopher Batten (Cornell)
// Date   : September 7, 2024

`include "ece2300/ece2300-misc.v"
`include "ece2300/SevenSegFL.v"
`include "lab1/DisplayOpt_GL.v"
`include "lab3/Counter_16b_flat_RTL.v"

module Top();

  //----------------------------------------------------------------------
  // Clock/Reset
  //----------------------------------------------------------------------

  // verilator lint_off BLKSEQ
  logic clk;
  initial clk = 1'b1;
  always #5 clk = ~clk;
  // verilator lint_on BLKSEQ

  logic rst;

  //----------------------------------------------------------------------
  // Instantiate counter and displays
  //----------------------------------------------------------------------

  logic        load;
  logic  [4:0] start;
  logic  [4:0] finish;
  logic [15:0] count;
  logic        done;

  Counter_16b_flat_RTL counter
  (
    .clk    (clk),
    .rst    (rst),
    .en     (1'b1),
    .load   (load),
    .start  ({11'b0,start}),
    .incr   (16'd1),
    .finish ({11'b0,finish}),
    .count  (count),
    .done   (done)
  );

  `ECE2300_UNUSED( count[15:5] );

  logic [6:0] start_seg_tens;
  logic [6:0] start_seg_ones;

  DisplayOpt_GL start_display
  (
    .in       (start),
    .seg_tens (start_seg_tens),
    .seg_ones (start_seg_ones)
  );

  logic [6:0] finish_seg_tens;
  logic [6:0] finish_seg_ones;

  DisplayOpt_GL finish_display
  (
    .in       (finish),
    .seg_tens (finish_seg_tens),
    .seg_ones (finish_seg_ones)
  );

  logic [6:0] count_seg_tens;
  logic [6:0] count_seg_ones;

  DisplayOpt_GL count_display
  (
    .in       (count[4:0]),
    .seg_tens (count_seg_tens),
    .seg_ones (count_seg_ones)
  );

  //----------------------------------------------------------------------
  // Instantiate seven-segment FL models
  //----------------------------------------------------------------------

  SevenSegFL start_seg_tens_fl
  (
    .in (start_seg_tens)
  );

  SevenSegFL start_seg_ones_fl
  (
    .in (start_seg_ones)
  );

  SevenSegFL finish_seg_tens_fl
  (
    .in (finish_seg_tens)
  );

  SevenSegFL finish_seg_ones_fl
  (
    .in (finish_seg_ones)
  );

  SevenSegFL count_seg_tens_fl
  (
    .in (count_seg_tens)
  );

  SevenSegFL count_seg_ones_fl
  (
    .in (count_seg_ones)
  );

  //----------------------------------------------------------------------
  // Perform the simulation
  //----------------------------------------------------------------------

  integer c;

  initial begin

    // Process command line arguments

    if ( $test$plusargs( "help" ) ) begin
      $display("");
      $display(" counter-sim +start-switches=00000 +finish-switches=00000");
      $display("");
      $finish;
    end

    if ( !$value$plusargs( "start-switches=%b", start ) )
      start = 0;

    if ( !$value$plusargs( "finish-switches=%b", finish ) )
      finish = 0;

    #1;

    // Reset sequence

    rst = 1;
    #10;
    rst = 0;

    // Load counter input

    load = 1;
    #10;
    load = 0;

    // Simulate up to 100 cycles

    for ( int cycles = 0; cycles < 100; cycles = cycles+1 ) begin

      // Display output

      $write( "\n" );
      for ( int i = 0; i < 7; i++ ) begin

        $write( "    " );
        start_seg_tens_fl.write_row( i );
        $write( "  " );
        start_seg_ones_fl.write_row( i );

        $write( "    " );
        finish_seg_tens_fl.write_row( i );
        $write( "  " );
        finish_seg_ones_fl.write_row( i );

        $write( "    " );
        count_seg_tens_fl.write_row( i );
        $write( "  " );
        count_seg_ones_fl.write_row( i );

        if ( i == 0 ) begin
          if ( done )
            $write( "    LED: ON " );
          else
            $write( "    LED: OFF" );
        end

        $write( "\n" );
      end
      $write( "\n" );

      // Simulation is finished

      if ( done )
        $finish;

      // Advance time

      #10;

      // Wait for key press

      $display( "Press enter for toggle the clock." );
      $display( "Enter q then press enter to quit." );

      c = $fgetc( 'h8000_0000 );
      if ( c == "q" )
        $finish;

      // Redraw the console

      for ( int i = 0; i < 12; i++ ) begin
        $write("\x1b[A");
      end

    end

    $finish;
  end

endmodule

