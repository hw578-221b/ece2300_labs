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

  logic step;
  logic tui;
  logic tui_tall;

  int total_cycles = 0;
  int stat_cycles = 0;
  string vcd_filename;
  string bin_filename;

  logic hex;
  logic io;
  string io_filename;
  int io_file;
  int io_line = 0;
  int num_checks = 0;
  string io_command;

  int run_cycles = 0;
  string last_command;
  logic step_trace;
  logic step_prompt;
  int tui_rows;

  // Format data consistently without changing the eight-character fields.

  function automatic string format_value( input logic [31:0] value );
    if ( hex )
      return $sformatf( "%08x", value );
    else
      return $sformatf( "%8d", $signed(value) );
  endfunction

  function automatic string format_address( input logic [9:0] address );
    if ( hex )
      return $sformatf( "%03x", address );
    else
      return $sformatf( "%3d", address );
  endfunction

  //----------------------------------------------------------------------
  // check_output
  //----------------------------------------------------------------------

  task automatic check_output
  (
    input string port_name,
    input logic [31:0] actual,
    input logic [31:0] expected,
    input bit not_equal
  );

    num_checks = num_checks + 1;
    if ( $isunknown(actual) || $isunknown(expected) ||
         (not_equal ? actual === expected : actual !== expected) ) begin
      $display( "" );
      $display( "ERROR: Value on output port %s is incorrect on cycle %0d",
                port_name, total_cycles );
      $display( " - actual value   : %s", format_value(actual) );
      if ( not_equal )
        $display( " - must not equal : %s", format_value(expected) );
      else
        $display( " - expected value : %s", format_value(expected) );
      $display( "" );
      if ( io ) begin
        $write( `ECE2300_RED, "FAILED", `ECE2300_RESET );
        $display( " (%3d checks)", num_checks );
        $display( "" );
        $fclose( io_file );
        $finish;
      end
      $finish;
    end

  endtask

  //----------------------------------------------------------------------
  // process_command
  //----------------------------------------------------------------------

  task automatic process_command( input string command );

    int count;
    logic [31:0] value;

    // Skip the next N-1 prompts to execute N cycles before pausing.

    run_cycles = 0;

    if ( $sscanf( command, "/%d", count ) == 1 ) begin
      if ( count <= 0 ) begin
        if ( io ) begin
          $display( "ERROR: %s:%0d: Invalid cycle count %s", io_filename, io_line, command );
          $finish;
        end
        $display( "ERROR: Invalid cycle count %s", command );
        $finish;
      end
      run_cycles = count - 1;
    end
    else if ( $sscanf( command, "/in0 = 0x%x", value ) == 1 ) in0 = value;
    else if ( $sscanf( command, "/in0 = 0b%b", value ) == 1 ) in0 = value;
    else if ( $sscanf( command, "/in0 = %d",   value ) == 1 ) in0 = value;
    else if ( $sscanf( command, "/in1 = 0x%x", value ) == 1 ) in1 = value;
    else if ( $sscanf( command, "/in1 = 0b%b", value ) == 1 ) in1 = value;
    else if ( $sscanf( command, "/in1 = %d",   value ) == 1 ) in1 = value;
    else if ( $sscanf( command, "/in2 = 0x%x", value ) == 1 ) in2 = value;
    else if ( $sscanf( command, "/in2 = 0b%b", value ) == 1 ) in2 = value;
    else if ( $sscanf( command, "/in2 = %d",   value ) == 1 ) in2 = value;
    else if ( $sscanf( command, "/in3 = 0x%x", value ) == 1 ) in3 = value;
    else if ( $sscanf( command, "/in3 = 0b%b", value ) == 1 ) in3 = value;
    else if ( $sscanf( command, "/in3 = %d",   value ) == 1 ) in3 = value;
    else if ( $sscanf( command, "/check out0 == 0x%x", value ) == 1 )
      check_output( "out0", out0, value, 0 );
    else if ( $sscanf( command, "/check out0 == 0b%b", value ) == 1 )
      check_output( "out0", out0, value, 0 );
    else if ( $sscanf( command, "/check out0 == %d", value ) == 1 )
      check_output( "out0", out0, value, 0 );
    else if ( $sscanf( command, "/check out1 == 0x%x", value ) == 1 )
      check_output( "out1", out1, value, 0 );
    else if ( $sscanf( command, "/check out1 == 0b%b", value ) == 1 )
      check_output( "out1", out1, value, 0 );
    else if ( $sscanf( command, "/check out1 == %d", value ) == 1 )
      check_output( "out1", out1, value, 0 );
    else if ( $sscanf( command, "/check out2 == 0x%x", value ) == 1 )
      check_output( "out2", out2, value, 0 );
    else if ( $sscanf( command, "/check out2 == 0b%b", value ) == 1 )
      check_output( "out2", out2, value, 0 );
    else if ( $sscanf( command, "/check out2 == %d", value ) == 1 )
      check_output( "out2", out2, value, 0 );
    else if ( $sscanf( command, "/check out3 == 0x%x", value ) == 1 )
      check_output( "out3", out3, value, 0 );
    else if ( $sscanf( command, "/check out3 == 0b%b", value ) == 1 )
      check_output( "out3", out3, value, 0 );
    else if ( $sscanf( command, "/check out3 == %d", value ) == 1 )
      check_output( "out3", out3, value, 0 );
    else if ( $sscanf( command, "/check out0 != 0x%x", value ) == 1 )
      check_output( "out0", out0, value, 1 );
    else if ( $sscanf( command, "/check out0 != 0b%b", value ) == 1 )
      check_output( "out0", out0, value, 1 );
    else if ( $sscanf( command, "/check out0 != %d", value ) == 1 )
      check_output( "out0", out0, value, 1 );
    else if ( $sscanf( command, "/check out1 != 0x%x", value ) == 1 )
      check_output( "out1", out1, value, 1 );
    else if ( $sscanf( command, "/check out1 != 0b%b", value ) == 1 )
      check_output( "out1", out1, value, 1 );
    else if ( $sscanf( command, "/check out1 != %d", value ) == 1 )
      check_output( "out1", out1, value, 1 );
    else if ( $sscanf( command, "/check out2 != 0x%x", value ) == 1 )
      check_output( "out2", out2, value, 1 );
    else if ( $sscanf( command, "/check out2 != 0b%b", value ) == 1 )
      check_output( "out2", out2, value, 1 );
    else if ( $sscanf( command, "/check out2 != %d", value ) == 1 )
      check_output( "out2", out2, value, 1 );
    else if ( $sscanf( command, "/check out3 != 0x%x", value ) == 1 )
      check_output( "out3", out3, value, 1 );
    else if ( $sscanf( command, "/check out3 != 0b%b", value ) == 1 )
      check_output( "out3", out3, value, 1 );
    else if ( $sscanf( command, "/check out3 != %d", value ) == 1 )
      check_output( "out3", out3, value, 1 );
    else begin
      if ( io ) begin
        $display( "ERROR: %s:%0d: Invalid command %s", io_filename, io_line, command );
        $finish;
      end
      $display( "ERROR: Invalid command %s", command );
      $finish;
    end

  endtask

  //----------------------------------------------------------------------
  // read_command
  //----------------------------------------------------------------------

  task automatic read_command();

    int c;
    string cmd;

    last_command = "";
    c = $fgetc( 'h8000_0000 );
    if ( c == "q" )
      $finish;
    if ( c == "/" ) begin

      // Read through the newline so commands can contain whitespace.

      last_command = "/";
      c = $fgetc( 'h8000_0000 );
      while ( c != 10 && c != -1 ) begin
        last_command = $sformatf( "%s%c", last_command, c );
        c = $fgetc( 'h8000_0000 );
      end

      if ( $sscanf( last_command, "/%s", cmd ) != 1 ) begin
        $display( "ERROR: Cannot parse interactive command line" );
        $finish;
      end

      if ( cmd == "quit" )
        $finish;
      else if ( cmd == "run" ) begin
        step = 0;
        tui = 0;
        tui_tall = 0;
      end
      else
        process_command( last_command );
    end

  endtask

  //----------------------------------------------------------------------
  // read_io_command
  //----------------------------------------------------------------------

  task automatic read_io_command();

    int c;
    int first;
    int last;
    string line_text;

    io_command = "";
    while ( io_command == "" ) begin
      line_text = "";
      c = $fgetc( io_file );
      if ( c == -1 ) begin
        if ( !$feof( io_file ) ) begin
          $display( "ERROR: Could not read %s", io_filename );
          $finish;
        end
        $fclose( io_file );
        $display( "" );
        $write( `ECE2300_GREEN, "passed", `ECE2300_RESET );
        $display( " (%3d checks)", num_checks );
        $display( "" );
        $finish;
      end
      io_line = io_line + 1;
      while ( c != 10 && c != -1 ) begin
        line_text = $sformatf( "%s%c", line_text, c );
        c = $fgetc( io_file );
      end

      // Strip // comments, then leading/trailing spaces, tabs, and CR.

      last = line_text.len() - 1;
      for ( int j = 0; j+1 < line_text.len(); j++ ) begin
        if ( line_text[j] == "/" && line_text[j+1] == "/" && j <= last )
          last = j - 1;
      end
      first = 0;
      while ( first <= last && (line_text[first] == 32 ||
               line_text[first] == 9 || line_text[first] == 13) )
        first = first + 1;
      while ( last >= first && (line_text[last] == 32 ||
               line_text[last] == 9 || line_text[last] == 13) )
        last = last - 1;
      if ( first <= last )
        io_command = line_text.substr( first, last );
    end

  endtask

  //----------------------------------------------------------------------
  // display_tui
  //----------------------------------------------------------------------

  task automatic display_tui();

    int last_inst_row;
    int zero_reg_row;
    int enter_row;
    int quit_row;

    last_inst_row = tui_rows - 7;
    zero_reg_row = tui_rows - 3;
    enter_row = tui_tall ? 24 : 12;
    quit_row = tui_tall ? 27 : 14;

    for ( int i = 0; i < tui_rows; i++ ) begin

      // Column 1

      if ( i <= last_inst_row ) begin
        if ( proc.dpath.pc == i*4 )
          $write( ">" );
        else
          $write( " " );
        $write( "%-s ", tinyrv1.disasm( i*4, mem.m[i] ) );
      end
      else if ( i == last_inst_row+1 ) $write( "                        " );
      else if ( i == last_inst_row+2 ) $write( "    Prog Counter        " );
      else if ( i == last_inst_row+3 ) $write( "   .------------.       " );
      else if ( i == last_inst_row+4 ) $write( "   | %10s |       ", format_value(proc.dpath.pc) );
      else if ( i == last_inst_row+5 ) $write( "   '------------'       " );

      // Column 2

      if ( i == 0 )                    $write( "      Registers  " );
      else if ( i ==  1 )              $write( "    .----------. " );
      else if ( !tui_tall && i == 2 )  $write( "x31 | %s | ", format_value(proc.dpath.rf.m[31]) );
      else if ( !tui_tall && i == 3 )  $write( "... |   ....   | " );
      else if ( i <= zero_reg_row-10 ) $write( "x%-0d | %s | ", zero_reg_row-i, format_value(proc.dpath.rf.m[zero_reg_row-i]) );
      else if ( i < zero_reg_row )     $write( " x%-0d | %s | ", zero_reg_row-i, format_value(proc.dpath.rf.m[zero_reg_row-i]) );
      else if ( i == zero_reg_row )    $write( " x0 | %s | ", format_value(0) );
      else if ( i == zero_reg_row+1 )  $write( "    '----------' " );

      // Column 3

      if ( i == 0 )                    $write("       Memory    ");
      else if ( i == 1 )               $write("    .----------. ");
      else if ( i == 2 )               $write("%s | %s | ", format_address(10'(tui_tall ? 512 : 508)), format_value(mem.m[127]) );
      else if ( i == 3 )               $write("... |   ....   | ");
      else if ( i < last_inst_row )    $write("%s | %s | ", format_address(10'(256+((last_inst_row-1-i)*4))), format_value(mem.m[(256+((last_inst_row-1-i)*4))>>2]) );
      else if ( i == last_inst_row )   $write("... |   ....   | ");
      else if ( i <= zero_reg_row )    $write("%s | %08x | ", format_address(10'((zero_reg_row-i)*4)), mem.m[((zero_reg_row-i)*4)>>2] );
      else if ( i == zero_reg_row+1 )  $write("    '----------' ");

      // Column 4

      if ( i == 0 )                    $write("         MMIO    ");
      else if ( i == 1 )               $write("     .----------.");
      else if ( i == 2 )               $write("out3 | %s |", format_value(out3) );
      else if ( i == 3 )               $write("out2 | %s |", format_value(out2) );
      else if ( i == 4 )               $write("out1 | %s |", format_value(out1) );
      else if ( i == 5 )               $write("out0 | %s |", format_value(out0) );
      else if ( i == 6 )               $write(" in3 | %s |", format_value(in3) );
      else if ( i == 7 )               $write(" in2 | %s |", format_value(in2) );
      else if ( i == 8 )               $write(" in1 | %s |", format_value(in1) );
      else if ( i == 9 )               $write(" in0 | %s |", format_value(in0) );
      else if ( i == 10 )              $write("     '----------'");
      else if ( i == enter_row )       $write("enter to execute");
      else if ( i == enter_row+1 )     $write("current inst");
      else if ( i == quit_row )        $write("/quit : quit");
      else if ( i == quit_row+1 )      $write("/run : run");
      else if ( i == quit_row+2 )      $write("/N : sim N cycs");
      else if ( i == quit_row+3 )      $write("/inN=M : set in");
      else if ( i == quit_row+4 )      $write("/check outN==M");
      else if ( i == quit_row+5 )      $write("cycles = %-d",total_cycles);
      else if ( i == quit_row+6 )      $write("stats  = %-d",stat_cycles);

      $write("\n");

    end

  endtask

  //----------------------------------------------------------------------
  // main
  //----------------------------------------------------------------------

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

    hex = $test$plusargs( "hex" );

    step = 0;
    if ( $test$plusargs( "step" ) )
      step = 1;

    tui = 0;
    tui_tall = 0;
    if ( $test$plusargs( "tui-tall" ) )
      tui_tall = 1;
    else if ( $test$plusargs( "tui" ) )
      tui = 1;

    tui_rows = tui_tall ? 36 : 22;

    io = $value$plusargs( "io=%s", io_filename );
    if ( io ) begin
      if ( step || tui || tui_tall ) begin
        $display( "ERROR: +io cannot be combined with +step, +tui, or +tui-tall" );
        $finish;
      end
      io_file = $fopen( io_filename, "r" );
      if ( io_file == 0 ) begin
        $display( "ERROR: Could not open IO file %s", io_filename );
        $finish;
      end
      $display( "" );
    end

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
      $display("enter  : execute next instruction.");
      $display("/quit  : quit the simulation");
      $display("/run   : run program without stepping");
      $display("/N     : simulate N cycles");
      $display("/inN=M : set inN to value M");
      $display("/check outN==M : check output value");
      $display("");
      $display("cycle pc         inst                 wreg wdata      ");
      $display("------------------------------------------------------");
    end

    if ( tui || tui_tall ) begin
      $display("");
    end

    for ( int i = 0; i < 10000; i++ ) begin

      if ( tui || tui_tall )
        display_tui();

      if ( tui || tui_tall ) begin

        $display("                               ");
        $write("\x1b[A");
        $write("(tui) ");

        if ( run_cycles > 0 ) begin
          run_cycles = run_cycles - 1;

          for ( int i = 0; i < tui_rows; i++ )
            $write("\x1b[A");

          $write("\x1b[1G");

        end
        else begin
          read_command();

          if ( tui || tui_tall ) begin
            for ( int i = 0; i < tui_rows+1; i++ )
              $write("\x1b[A");
            $write("\x1b[1G");
          end

        end
      end

      // Prompt before execution, just like the TUI. Remember whether to
      // print this instruction even if /run disables subsequent stepping.

      step_trace = step;
      step_prompt = 0;
      if ( step ) begin
        if ( run_cycles > 0 )
          run_cycles = run_cycles - 1;
        else begin
          $write( "%4d: %10s %-s                ", total_cycles, format_value(proc.dpath.pc),
                  tinyrv1.disasm(proc.dpath.pc,mem.m[proc.dpath.pc>>2]) );
          $fflush();
          read_command();
          step_prompt = 1;
        end
      end

      if ( io ) begin
        if ( run_cycles > 0 )
          run_cycles = run_cycles - 1;
        else begin
          read_io_command();
          $display( "%4d: %s", total_cycles, io_command );
          process_command( io_command );
        end
      end

      #8;

      if ( step_trace ) begin

        // Enter moved the cursor to the next line. Replace the pending
        // instruction with its completed trace, preserving the command.

        if ( step_prompt )
          $write("\x1b[A\x1b[1G\x1b[2K");

        if ( trace_val ) begin
          $write( "%4d: %10s %-s ", total_cycles, format_value(trace_pc),
                  tinyrv1.disasm(trace_pc,mem.m[trace_pc>>2]) );

          if ( trace_wen )
            $write( "%d %10s  ", trace_wreg, format_value(trace_wdata) );
          else
            $write( "               " );

        end
        else
          $write( "%4d: ", total_cycles );

        if ( step_prompt )
          $write( "%s", last_command );
        $write("\n");
      end

      total_cycles = total_cycles + 1;
      if ( out3[0] )
        stat_cycles = stat_cycles + 1;

      #2;

    end

    // Allow EOF at exactly the cycle limit, but never silently pass an
    // unfinished script.

    if ( io ) begin
      if ( run_cycles == 0 )
        read_io_command();
      $display( "ERROR: %s:%0d: Cycle limit reached before IO playback completed",
                io_filename, io_line );
      $fclose( io_file );
      $finish;
    end

    // Finish

    $display( "" );
    $display( "in0  = %s", format_value(in0) );
    $display( "in1  = %s", format_value(in1) );
    $display( "in2  = %s", format_value(in2) );
    $display( "in3  = %s", format_value(in3) );

    $display( "" );
    $display( "out0 = %s", format_value(out0) );
    $display( "out1 = %s", format_value(out1) );
    $display( "out2 = %s", format_value(out2) );
    $display( "out3 = %s", format_value(out3) );

    $display( "" );
    $display( "total_cycles = %-0d", total_cycles );
    $display( "stat_cycles  = %-0d", stat_cycles );

    $display( "" );
    $finish;

  end

endmodule
