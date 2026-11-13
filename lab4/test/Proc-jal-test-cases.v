//========================================================================
// Proc-jal-test-cases
//========================================================================

//------------------------------------------------------------------------
// test_case_1_basic
//------------------------------------------------------------------------

task test_case_1_basic();
  t.test_case_begin( "test_case_1_basic" );

  // Write assembly program into memory

  asm( 'h000, "addi x1, x0, 1" );
  asm( 'h004, "jal  x2, 0x00c" );
  asm( 'h008, "addi x1, x0, 2" );
  asm( 'h00c, "addi x1, x0, 3" );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'h000, 1, 5'd1, 32'h0000_0001 ); // addi x1, x0, 1
  check_trace( 'h004, 1, 5'd2, 32'h0000_0008 ); // jal  x2, 0x00c
  check_trace( 'h00c, 1, 5'd1, 32'h0000_0003 ); // addi x1, x0, 3

  t.test_case_end();
endtask


//------------------------------------------------------------------------
// test_case_2_directed_forward
//------------------------------------------------------------------------

task test_case_2_directed_forward();
  t.test_case_begin( "test_case_2_directed_forward" );

  // Write assembly program into memory

  asm( 'd000, "addi x1, x0, 7" );
  asm( 'd004, "jal x5, 24" );
  asm( 'd008, "addi x2, x0, 99" );
  asm( 'd012, "addi x2, x0, 99" );
  asm( 'd016, "addi x2, x0, 99" );
  asm( 'd020, "addi x2, x0, 99" );
  asm( 'd024, "addi x6, x5, 3" );
  asm( 'd028, "addi x7, x1, 1" );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'd000, 1, 5'd1, 32'd7 );
  check_trace( 'd004, 1, 5'd5, 32'd8 );
  check_trace( 'd024, 1, 5'd6, 32'd11 );
  check_trace( 'd028, 1, 5'd7, 32'd8 );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_3_directed_reg0
//------------------------------------------------------------------------

task test_case_3_directed_reg0();
  t.test_case_begin( "test_case_3_directed_reg0" );

  // Write assembly program into memory

  asm( 'd000, "addi x1, x0, 5" );
  asm( 'd004, "jal x0, 16" );
  asm( 'd008, "addi x1, x0, 99" );
  asm( 'd012, "addi x1, x0, 99" );
  asm( 'd016, "addi x2, x0, 3" );
  asm( 'd020, "addi x3, x0, 0" );
  asm( 'd024, "addi x4, x1, 1" );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'd000, 1, 5'd1, 32'd5 );
  check_trace( 'd004, 1, 5'd0, 32'hxxxx_xxxx );
  check_trace( 'd016, 1, 5'd2, 32'd3 );
  check_trace( 'd020, 1, 5'd3, 32'd0 );
  check_trace( 'd024, 1, 5'd4, 32'd6 );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_4_directed_backward
//------------------------------------------------------------------------

task test_case_4_directed_backward();
  t.test_case_begin( "test_case_4_directed_backward" );

  // Write assembly program into memory

  asm( 'd000, "jal x1, 12" );
  asm( 'd004, "addi x2, x0, 7" );
  asm( 'd008, "jal x3, 20" );
  asm( 'd012, "jal x4, 4" );
  asm( 'd016, "addi x9, x0, 99" );
  asm( 'd020, "addi x5, x1, 1" );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'd000, 1, 5'd1, 32'd4 );
  check_trace( 'd012, 1, 5'd4, 32'd16 );
  check_trace( 'd004, 1, 5'd2, 32'd7 );
  check_trace( 'd008, 1, 5'd3, 32'd12 );
  check_trace( 'd020, 1, 5'd5, 32'd5 );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_5_directed_chained
//------------------------------------------------------------------------

task test_case_5_directed_chained();
  t.test_case_begin( "test_case_5_directed_chained" );

  // Write assembly program into memory

  asm( 'd000, "jal x1, 8" );
  asm( 'd004, "addi x10, x0, 99" );
  asm( 'd008, "jal x2, 20" );
  asm( 'd012, "addi x11, x0, 99" );
  asm( 'd016, "addi x12, x0, 99" );
  asm( 'd020, "jal x3, 32" );
  asm( 'd024, "addi x13, x0, 99" );
  asm( 'd028, "addi x14, x0, 99" );
  asm( 'd032, "addi x4, x1, 1" );
  asm( 'd036, "addi x5, x2, 2" );
  asm( 'd040, "addi x6, x3, 3" );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'd000, 1, 5'd1, 32'd4 );
  check_trace( 'd008, 1, 5'd2, 32'd12 );
  check_trace( 'd020, 1, 5'd3, 32'd24 );
  check_trace( 'd032, 1, 5'd4, 32'd5 );
  check_trace( 'd036, 1, 5'd5, 32'd14 );
  check_trace( 'd040, 1, 5'd6, 32'd27 );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_6_directed_upper_regs
//------------------------------------------------------------------------

task test_case_6_directed_upper_regs();
  t.test_case_begin( "test_case_6_directed_upper_regs" );

  // Write assembly program into memory

  asm( 'd000, "jal x31, 12" );
  asm( 'd004, "addi x1, x0, 99" );
  asm( 'd008, "addi x1, x0, 99" );
  asm( 'd012, "jal x16, 24" );
  asm( 'd016, "addi x2, x0, 99" );
  asm( 'd020, "addi x2, x0, 99" );
  asm( 'd024, "addi x17, x31, 1" );
  asm( 'd028, "addi x18, x16, 1" );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'd000, 1, 5'd31, 32'd4 );
  check_trace( 'd012, 1, 5'd16, 32'd16 );
  check_trace( 'd024, 1, 5'd17, 32'd5 );
  check_trace( 'd028, 1, 5'd18, 32'd17 );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_7_directed_self_loop
//------------------------------------------------------------------------

task test_case_7_directed_self_loop();
  t.test_case_begin( "test_case_7_directed_self_loop" );

  // Write assembly program into memory

  asm( 'd000, "jal x5, 0" );

  // Tell processor to start executing program

  go();

  // Check repeated execution of the same instruction
  //           pc     en reg   data
  check_trace( 'd000, 1, 5'd5, 32'd4 );
  check_trace( 'd000, 1, 5'd5, 32'd4 );
  check_trace( 'd000, 1, 5'd5, 32'd4 );
  check_trace( 'd000, 1, 5'd5, 32'd4 );

  t.test_case_end();
endtask


//------------------------------------------------------------------------
// main
//------------------------------------------------------------------------

initial begin
  t.test_bench_begin();

  if ((t.n <= 0) || (t.n == 1)) test_case_1_basic();
  if ((t.n <= 0) || (t.n == 2)) test_case_2_directed_forward();
  if ((t.n <= 0) || (t.n == 3)) test_case_3_directed_reg0();
  if ((t.n <= 0) || (t.n == 4)) test_case_4_directed_backward();
  if ((t.n <= 0) || (t.n == 5)) test_case_5_directed_chained();
  if ((t.n <= 0) || (t.n == 6)) test_case_6_directed_upper_regs();
  if ((t.n <= 0) || (t.n == 7)) test_case_7_directed_self_loop();

  t.test_bench_end();
end
