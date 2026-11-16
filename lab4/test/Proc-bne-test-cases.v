//========================================================================
// Proc-bne-test-cases
//========================================================================

//------------------------------------------------------------------------
// test_case_1_basic
//------------------------------------------------------------------------

task test_case_1_basic();
  t.test_case_begin( "test_case_1_basic" );

  // Write assembly program into memory

  asm( 'h000, "addi x1, x0, 1" );
  asm( 'h004, "bne  x1, x0, 0x00c" );
  asm( 'h008, "addi x1, x0, 2" );
  asm( 'h00c, "addi x1, x0, 3" );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'h000, 1, 5'd1, 32'h0000_0001 ); // addi x1, x0, 1
  check_trace( 'h004, 0, 5'dx, 32'hxxxx_xxxx ); // bne  x1, x0, 0x00c
  check_trace( 'h00c, 1, 5'd1, 32'h0000_0003 ); // addi x1, x0, 3

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_2_directed_forward
//------------------------------------------------------------------------

task test_case_2_directed_forward();
  t.test_case_begin( "test_case_2_directed_forward" );

  // Write assembly program into memory

  asm( 'd000, "addi x1, x0, 10" );
  asm( 'd004, "addi x2, x0, 11" );
  asm( 'd008, "bne x1, x2, 24" );
  asm( 'd012, "addi x3, x0, 90" ); // Skipped
  asm( 'd016, "addi x3, x0, 91" ); // Skipped
  asm( 'd020, "addi x3, x0, 92" ); // Skipped
  asm( 'd024, "addi x4, x0, 7" );
  asm( 'd028, "bne x0, x4, 36" );
  asm( 'd032, "addi x5, x0, 99" ); // Skipped
  asm( 'd036, "addi x5, x0, 8" );

  go();

  //           pc     en reg    data
  check_trace( 'd000, 1, 5'd1, 32'd10 );
  check_trace( 'd004, 1, 5'd2, 32'd11 );
  check_trace( 'd008, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd024, 1, 5'd4, 32'd7 );
  check_trace( 'd028, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd036, 1, 5'd5, 32'd8 );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_3_directed_same_reg
//------------------------------------------------------------------------

task test_case_3_directed_same_reg();
  t.test_case_begin( "test_case_3_directed_same_reg" );

  // Write assembly program into memory

  asm( 'd000, "addi x16, x0, 9" );
  asm( 'd004, "bne x16, x16, 20" ); // Not taken
  asm( 'd008, "addi x17, x16, 1" );
  asm( 'd012, "bne x0, x0, 24" );   // Not taken
  asm( 'd016, "addi x18, x17, 2" );
  asm( 'd020, "addi x19, x18, 3" );
  asm( 'd024, "addi x20, x19, 1" );

  go();

  //           pc     en reg    data
  check_trace( 'd000, 1, 5'd16, 32'd9 );
  check_trace( 'd004, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd008, 1, 5'd17, 32'd10 );
  check_trace( 'd012, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd016, 1, 5'd18, 32'd12 );
  check_trace( 'd020, 1, 5'd19, 32'd15 );
  check_trace( 'd024, 1, 5'd20, 32'd16 );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_4_directed_negative
//------------------------------------------------------------------------

task test_case_4_directed_negative();
  t.test_case_begin( "test_case_4_directed_negative" );

  // Write assembly program into memory

  asm( 'd000, "addi x1, x0, -1" );
  asm( 'd004, "addi x2, x0, 1" );
  asm( 'd008, "bne x1, x2, 20" ); // Taken
  asm( 'd012, "addi x3, x0, 99" ); // Skipped
  asm( 'd016, "addi x3, x0, 98" ); // Skipped
  asm( 'd020, "addi x4, x1, 1" );
  asm( 'd024, "addi x5, x0, -1" );
  asm( 'd028, "bne x1, x5, 40" ); // Not taken
  asm( 'd032, "addi x6, x0, 7" );
  asm( 'd036, "bne x0, x6, 44" ); // Taken
  asm( 'd040, "addi x7, x0, 99" ); // Skipped
  asm( 'd044, "addi x7, x6, 2" );

  go();

  //           pc     en reg    data
  check_trace( 'd000, 1, 5'd1, 32'd4294967295 );
  check_trace( 'd004, 1, 5'd2, 32'd1 );
  check_trace( 'd008, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd020, 1, 5'd4, 32'd0 );
  check_trace( 'd024, 1, 5'd5, 32'd4294967295 );
  check_trace( 'd028, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd032, 1, 5'd6, 32'd7 );
  check_trace( 'd036, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd044, 1, 5'd7, 32'd9 );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_5_directed_backward_loop
//------------------------------------------------------------------------

task test_case_5_directed_backward_loop();
  t.test_case_begin( "test_case_5_directed_backward_loop" );

  // Write assembly program into memory

  asm( 'd000, "addi x1, x0, 0" );
  asm( 'd004, "addi x2, x0, 3" );
  asm( 'd008, "addi x1, x1, 1" );
  asm( 'd012, "bne x1, x2, 8" );
  asm( 'd016, "addi x3, x1, 10" );

  go();

  //           pc     en reg    data
  check_trace( 'd000, 1, 5'd1, 32'd0 );
  check_trace( 'd004, 1, 5'd2, 32'd3 );

  check_trace( 'd008, 1, 5'd1, 32'd1 );
  check_trace( 'd012, 0, 5'dx, 32'hxxxx_xxxx );

  check_trace( 'd008, 1, 5'd1, 32'd2 );
  check_trace( 'd012, 0, 5'dx, 32'hxxxx_xxxx );

  check_trace( 'd008, 1, 5'd1, 32'd3 );
  check_trace( 'd012, 0, 5'dx, 32'hxxxx_xxxx );

  check_trace( 'd016, 1, 5'd3, 32'd13 );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_6_directed_dependencies
//------------------------------------------------------------------------

task test_case_6_directed_dependencies();
  t.test_case_begin( "test_case_6_directed_dependencies" );

  // Write assembly program into memory

  asm( 'd000, "addi x31, x0, 5" );
  asm( 'd004, "addi x16, x31, -5" );
  asm( 'd008, "bne x31, x16, 20" ); // Taken
  asm( 'd012, "addi x17, x0, 99" ); // Skipped
  asm( 'd016, "addi x17, x0, 98" ); // Skipped
  asm( 'd020, "addi x17, x16, 5" );
  asm( 'd024, "bne x17, x31, 36" ); // Not taken
  asm( 'd028, "addi x18, x17, 1" );
  asm( 'd032, "bne x18, x31, 44" ); // Taken
  asm( 'd036, "addi x19, x0, 90" ); // Skipped
  asm( 'd040, "addi x19, x0, 91" ); // Skipped
  asm( 'd044, "addi x19, x18, 2" );

  go();

  //           pc     en reg    data
  check_trace( 'd000, 1, 5'd31, 32'd5 );
  check_trace( 'd004, 1, 5'd16, 32'd0 );
  check_trace( 'd008, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd020, 1, 5'd17, 32'd5 );
  check_trace( 'd024, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd028, 1, 5'd18, 32'd6 );
  check_trace( 'd032, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd044, 1, 5'd19, 32'd8 );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_7_directed_not_taken
//------------------------------------------------------------------------

task test_case_7_directed_not_taken();
  t.test_case_begin( "test_case_7_directed_not_taken" );

  // Write assembly program into memory

  asm( 'd000, "addi x1, x0, 5"   );
  asm( 'd004, "addi x2, x0, 5"   );
  asm( 'd008, "bne x1, x2, 20"   ); // Not taken
  asm( 'd012, "addi x3, x0, 10"  );
  asm( 'd016, "addi x4, x0, 20"  );
  asm( 'd020, "addi x5, x0, 30"  );

  go();

  //           pc     en reg    data
  check_trace( 'd000, 1, 5'd1, 32'd5 );
  check_trace( 'd004, 1, 5'd2, 32'd5 );
  check_trace( 'd008, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd012, 1, 5'd3, 32'd10 );
  check_trace( 'd016, 1, 5'd4, 32'd20 );
  check_trace( 'd020, 1, 5'd5, 32'd30 );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// main
//------------------------------------------------------------------------

initial begin
  t.test_bench_begin();

  if ((t.n <= 0) || (t.n == 1)) test_case_1_basic();
  if ((t.n <= 0) || (t.n == 2)) test_case_2_directed_forward();
  if ((t.n <= 0) || (t.n == 3)) test_case_3_directed_same_reg();
  if ((t.n <= 0) || (t.n == 4)) test_case_4_directed_negative();
  if ((t.n <= 0) || (t.n == 5)) test_case_5_directed_backward_loop();
  if ((t.n <= 0) || (t.n == 6)) test_case_6_directed_dependencies();
  if ((t.n <= 0) || (t.n == 7)) test_case_7_directed_not_taken();

  t.test_bench_end();
end
