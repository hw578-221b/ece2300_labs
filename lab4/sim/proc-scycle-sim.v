//========================================================================
// proc-scycle-sim
//========================================================================
// Author : Christopher Batten (Cornell)
// Date   : November 17, 2025

`define CYCLE_TIME 10

`include "ece2300/ece2300-misc.v"
`include "ece2300/TestMemory_512B.v"
`include "lab1/DisplayOpt_GL.v"
`include "lab4/tinyrv1.v"
`include "lab4/ProcScycle.v"
`include "lab4/MemoryBus_RTL.v"

module Top();

  TinyRV1 tinyrv1();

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
  // Instantiate modules
  //----------------------------------------------------------------------

  logic        imem_val;
  logic        imem_wait;
  logic [31:0] imem_addr;
  logic [31:0] imem_rdata;

  logic        dmem_val;
  logic        dmem_wait;
  logic        dmem_type;
  logic [31:0] dmem_addr;
  logic [31:0] dmem_wdata;
  logic [31:0] dmem_rdata;

  logic        trace_val;
  logic [31:0] trace_pc;
  logic        trace_wen;
  logic [4:0]  trace_wreg;
  logic [31:0] trace_wdata;

  assign imem_wait = 1'b0;
  assign dmem_wait = 1'b0;

  ProcScycle proc
  (
    .*
  );

  logic [31:0] in0, in1, in2, in3;
  logic [31:0] out0, out1, out2, out3;

  logic        mem0_val;
  logic        mem0_type;
  logic [31:0] mem0_addr;
  logic [31:0] mem0_rdata;
  logic [31:0] mem0_wdata;

  logic        mem1_val;
  logic        mem1_type;
  logic [31:0] mem1_addr;
  logic [31:0] mem1_rdata;
  logic [31:0] mem1_wdata;

  logic        hmem_val;
  logic [31:0] hmem_addr;
  logic [31:0] hmem_wdata;

  MemoryBus_RTL memory_bus
  (
    .*
  );

  TestMemory mem
  (
    .*
  );

  assign hmem_val   = 1'b0;
  assign hmem_addr  = '0;
  assign hmem_wdata = '0;

  //----------------------------------------------------------------------
  // Perform the simulation
  //----------------------------------------------------------------------

  // verilator lint_off UNUSED
  logic step;
  logic tui;
  logic tui_tall;

  int c;
  int total_cycles = 0;
  int stat_cycles = 0;
  string vcd_filename;
  string bin_filename;

  int run_cycles = 0;
  logic [31:0] cmd_value;
  string cmd;
  // verilator lint_on UNUSED

  initial begin

    // Default values for in0, in1, in2, in3

    in0 = 0;
    if ( !$value$plusargs( "in0=0x%x", in0 ) ) begin
      if ( !$value$plusargs( "in0=0b%b", in0 ) ) begin
        if ( !$value$plusargs( "in0=%d", in0 ) )
          in0 = 0;
      end
    end

    in1 = 0;
    if ( !$value$plusargs( "in1=0x%x", in1 ) ) begin
      if ( !$value$plusargs( "in1=0b%b", in1 ) ) begin
        if ( !$value$plusargs( "in1=%d", in1 ) )
          in1 = 0;
      end
    end

    in2 = 0;
    if ( !$value$plusargs( "in2=0x%x", in2 ) ) begin
      if ( !$value$plusargs( "in2=0b%b", in2 ) ) begin
        if ( !$value$plusargs( "in2=%d", in2 ) )
          in2 = 0;
      end
    end

    in3 = 0;
    if ( !$value$plusargs( "in3=0x%x", in3 ) ) begin
      if ( !$value$plusargs( "in3=0b%b", in3 ) ) begin
        if ( !$value$plusargs( "in3=%d", in3 ) )
          in3 = 0;
      end
    end

    // Process command line arguments

    step = 0;
    if ( $test$plusargs( "step" ) )
      step = 1;

    tui = 0;
    tui_tall = 0;
    if ( $test$plusargs( "tui-tall" ) )
      tui_tall = 1;
    else if ( $test$plusargs( "tui" ) )
      tui = 1;

    if ( $value$plusargs( "dump-vcd=%s", vcd_filename ) ) begin
      $dumpfile(vcd_filename);
      $dumpvars();
    end

    if ( !$value$plusargs( "bin=%s", bin_filename ) ) begin
      $display("");
      $display(" ERROR: Must specify binary file with +bin=filename");
      $display("");
      $finish;
    end

    $readmemb( bin_filename, mem.m );

    #1;

    // Reset sequence

    rst = 1;
    #(3*`CYCLE_TIME);
    rst = 0;

    // Simulate loop

    if ( step ) begin
      $display("");
      $display("Press enter to execute next instruction.");
      $display("Enter r then press enter to finish the program without stepping.");
      $display("Enter q then press enter to quit.\n");
      $display("cycle pc         inst                 wreg wdata      ");
      $display("------------------------------------------------------");
    end

    if ( tui || tui_tall ) begin
      $display("");
    end

    for ( int i = 0; i < 10000; i++ ) begin

      if ( tui ) begin

        for ( int i = 0; i < 22; i++ ) begin

          // Column 1

          if ( i <= 15 ) begin
            if ( proc.dpath.pc == i*4 )
              $write( ">" );
            else
              $write( " " );
            $write( "%-s ", tinyrv1.disasm( i*4, mem.m[i] ) );
          end
          else if ( i == 16 ) $write( "                        " );
          else if ( i == 17 ) $write( "    Prog Counter        " );
          else if ( i == 18 ) $write( "   .------------.       " );
          else if ( i == 19 ) $write( "   | %d |       ", proc.dpath.pc );
          else if ( i == 20 ) $write( "   '------------'       " );

          // Column 2

          if ( i == 0 )       $write( "      Registers  " );
          else if ( i ==  1 ) $write( "    .----------. " );
          else if ( i ==  2 ) $write( "x31 | %8d | ", proc.dpath.rf.m[31] );
          else if ( i ==  3 ) $write( "... |   ....   | " );
          else if ( i <=  9 ) $write( "x%-0d | %8d | ", 19-i, proc.dpath.rf.m[19-i] );
          else if ( i <= 18 ) $write( " x%-0d | %8d | ", 19-i, proc.dpath.rf.m[19-i] );
          else if ( i == 19 ) $write( " x0 | %8d | ", 0 );
          else if ( i == 20 ) $write( "    '----------' " );

          // Column 3

          if ( i == 0 )       $write("       Memory    ");
          else if ( i == 1 )  $write("    .----------. ");
          else if ( i == 2 )  $write("508 | %8d | ", mem.m[127] );
          else if ( i == 3 )  $write("... |   ....   | ");
          else if ( i <= 14 ) $write("%3d | %8d | ", 10'(256+((14-i)*4)), mem.m[(256+((14-i)*4))>>2] );
          else if ( i == 15 ) $write("... |   ....   | ");
          else if ( i <= 19 ) $write("%3d | %x | ", 10'((19-i)*4), mem.m[((19-i)*4)>>2] );
          else if ( i == 20 ) $write("    '----------' ");

          // Column 4

          if ( i == 0 )       $write("         MMIO    ");
          else if ( i == 1 )  $write("     .----------.");
          else if ( i == 2 )  $write("out3 | %8d |", out3 );
          else if ( i == 3 )  $write("out2 | %8d |", out2 );
          else if ( i == 4 )  $write("out1 | %8d |", out1 );
          else if ( i == 5 )  $write("out0 | %8d |", out0 );
          else if ( i == 6 )  $write(" in3 | %8d |", in3 );
          else if ( i == 7 )  $write(" in2 | %8d |", in2 );
          else if ( i == 8 )  $write(" in1 | %8d |", in1 );
          else if ( i == 9 )  $write(" in0 | %8d |", in0 );
          else if ( i == 10 ) $write("     '----------'");
          else if ( i == 12 ) $write("enter to execute");
          else if ( i == 13 ) $write("current inst");
          else if ( i == 14 ) $write("/quit : quit");
          else if ( i == 15 ) $write("/run : run");
          else if ( i == 16 ) $write("/N : sim N cycs");
          else if ( i == 17 ) $write("/inN=M : set in");
          else if ( i == 19 ) $write("cycles = %-d",total_cycles);
          else if ( i == 20 ) $write("stats  = %-d",stat_cycles);

          $write("\n");

        end

      end

      if ( tui_tall ) begin

        for ( int i = 0; i < 36; i++ ) begin

          // Column 1

          if ( i <= 29 ) begin
            if ( proc.dpath.pc == i*4 )
              $write( ">" );
            else
              $write( " " );
            $write( "%-s ", tinyrv1.disasm( i*4, mem.m[i] ) );
          end
          else if ( i == 30 ) $write( "                        " );
          else if ( i == 31 ) $write( "    Prog Counter        " );
          else if ( i == 32 ) $write( "   .------------.       " );
          else if ( i == 33 ) $write( "   | %d |       ", proc.dpath.pc );
          else if ( i == 34 ) $write( "   '------------'       " );

          // Column 2

          if ( i == 0 )       $write( "      Registers  " );
          else if ( i ==  1 ) $write( "    .----------. " );
          else if ( i <= 23 ) $write( "x%-0d | %8d | ", 33-i, proc.dpath.rf.m[33-i] );
          else if ( i <= 32 ) $write( " x%-0d | %8d | ", 33-i, proc.dpath.rf.m[33-i] );
          else if ( i == 33 ) $write( " x0 | %8d | ", 0 );
          else if ( i == 34 ) $write( "    '----------' " );

          // Column 3

          if ( i == 0 )       $write("       Memory    ");
          else if ( i == 1 )  $write("    .----------. ");
          else if ( i == 2 )  $write("512 | %8d | ", mem.m[127] );
          else if ( i == 3 )  $write("... |   ....   | ");
          else if ( i <= 28 ) $write("%3d | %8d | ", 10'(256+((28-i)*4)), mem.m[(256+((28-i)*4))>>2] );
          else if ( i == 29 ) $write("... |   ....   | ");
          else if ( i <= 33 ) $write("%3d | %x | ", 10'((33-i)*4), mem.m[((33-i)*4)>>2] );
          else if ( i == 34 ) $write("    '----------' ");

          // Column 4

          if ( i == 0 )       $write("         MMIO    ");
          else if ( i == 1 )  $write("     .----------.");
          else if ( i == 2 )  $write("out3 | %8d |", out3 );
          else if ( i == 3 )  $write("out2 | %8d |", out2 );
          else if ( i == 4 )  $write("out1 | %8d |", out1 );
          else if ( i == 5 )  $write("out0 | %8d |", out0 );
          else if ( i == 6 )  $write(" in3 | %8d |", in3 );
          else if ( i == 7 )  $write(" in2 | %8d |", in2 );
          else if ( i == 8 )  $write(" in1 | %8d |", in1 );
          else if ( i == 9 )  $write(" in0 | %8d |", in0 );
          else if ( i == 10 ) $write("     '----------'");
          else if ( i == 24 ) $write("enter to execute");
          else if ( i == 25 ) $write("current inst");
          else if ( i == 27 ) $write("/quit : quit");
          else if ( i == 28 ) $write("/run : run");
          else if ( i == 29 ) $write("/N : sim N cycs");
          else if ( i == 30 ) $write("/inN=M : set in");
          else if ( i == 32 ) $write("cycles = %-d",total_cycles);
          else if ( i == 33 ) $write("stats  = %-d",stat_cycles);

          $write("\n");

        end

      end

      // $fscanf( 'h8000_0000, "%s", cmd );
      // if ( cmd == "q" )
      //   $finish;

      if ( tui || tui_tall ) begin

        $display("                               ");
        $write("\x1b[A");
        $write("(tui) ");

        if ( run_cycles > 0 ) begin
          run_cycles = run_cycles - 1;

          if ( tui ) begin
            for ( int i = 0; i < 22; i++ )
              $write("\x1b[A");
          end
          else begin
            for ( int i = 0; i < 36; i++ )
              $write("\x1b[A");
          end

          $write("\x1b[1G");

        end
        else begin
          c = $fgetc( 'h8000_0000 );
          if ( c == "q" )
             $finish;
          if ( c == "/" ) begin

            if ( $fscanf( 'h8000_0000, "%s", cmd ) == -1 ) begin
              $display("ERROR with parsing tui command line");
              $finish;
            end

            if ( cmd == "quit" )
              $finish;
            else if ( cmd == "run" ) begin
              tui = 0;
              tui_tall = 0;
            end
            else if ( $sscanf( cmd, "%d", cmd_value ) == 1 )
              run_cycles = cmd_value - 1;
            else if ( $sscanf( cmd, "in0=0x%x", cmd_value ) == 1 )
              in0 = cmd_value;
            else if ( $sscanf( cmd, "in0=0b%b", cmd_value ) == 1 )
              in0 = cmd_value;
            else if ( $sscanf( cmd, "in0=%d", cmd_value ) == 1 )
              in0 = cmd_value;
            else if ( $sscanf( cmd, "in1=0x%x", cmd_value ) == 1 )
              in1 = cmd_value;
            else if ( $sscanf( cmd, "in1=0b%b", cmd_value ) == 1 )
              in1 = cmd_value;
            else if ( $sscanf( cmd, "in1=%d", cmd_value ) == 1 )
              in1 = cmd_value;
            else if ( $sscanf( cmd, "in2=0x%x", cmd_value ) == 1 )
              in2 = cmd_value;
            else if ( $sscanf( cmd, "in2=0b%b", cmd_value ) == 1 )
              in2 = cmd_value;
            else if ( $sscanf( cmd, "in2=%d", cmd_value ) == 1 )
              in2 = cmd_value;
            else if ( $sscanf( cmd, "in3=0x%x", cmd_value ) == 1 )
              in3 = cmd_value;
            else if ( $sscanf( cmd, "in3=0b%b", cmd_value ) == 1 )
              in3 = cmd_value;
            else if ( $sscanf( cmd, "in3=%d", cmd_value ) == 1 )
              in3 = cmd_value;

            // consume newline
            c = $fgetc( 'h8000_0000 );
          end

          if ( tui ) begin
            for ( int i = 0; i < 23; i++ )
              $write("\x1b[A");
            $write("\x1b[1G");
          end
          else if ( tui_tall )begin
            for ( int i = 0; i < 37; i++ )
              $write("\x1b[A");
            $write("\x1b[1G");
          end

        end
      end

      #8;

      if ( step ) begin
        if ( trace_val ) begin
          $write( "%4d: 0x%x %-s ", total_cycles, trace_pc,
                  tinyrv1.disasm(trace_pc,mem.m[trace_pc>>2]) );

          if ( trace_wen )
            $write( "%d 0x%x  ", trace_wreg, trace_wdata );
          else
            $write( "               " );

        end
        else begin
          $write( "%4d: ", total_cycles );
        end

        c = $fgetc( 'h8000_0000 );
        if ( c == "q" )
          $finish;
        if ( c == "r" )
          step = 0;
      end

      total_cycles = total_cycles + 1;
      if ( out3[0] )
        stat_cycles = stat_cycles + 1;

      #2;

    end

    // Finish

    $display( "" );
    $display( "in0  = %d (%x)", in0, in0 );
    $display( "in1  = %d (%x)", in1, in1 );
    $display( "in2  = %d (%x)", in2, in2 );
    $display( "in3  = %d (%x)", in3, in3 );

    $display( "" );
    $display( "out0 = %d (%x)", out0, out0 );
    $display( "out1 = %d (%x)", out1, out1 );
    $display( "out2 = %d (%x)", out2, out2 );
    $display( "out3 = %d (%x)", out3, out3 );

    $display( "" );
    $display( "total_cycles = %-0d", total_cycles );
    $display( "stat_cycles  = %-0d", stat_cycles );

    $display( "" );
    $finish;

  end

endmodule
