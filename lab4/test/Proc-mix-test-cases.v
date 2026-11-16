//========================================================================
// Proc-mix-test-cases
//========================================================================

//------------------------------------------------------------------------
// test_case_1_basic
//------------------------------------------------------------------------
// Mix addi, add, mul instructions

task test_case_1_basic();
  t.test_case_begin( "test_case_1_basic" );

  // Write assembly program into memory

  asm( 'h000, "addi x3,  x0, 0"     );

  asm( 'h004, "addi x4,  x0, 1"     );
  asm( 'h008, "addi x5,  x0, 5"     );
  asm( 'h00c, "mul  x6,  x4, x5"    );
  asm( 'h010, "add  x3,  x3, x6"    );

  asm( 'h014, "addi x4,  x0, 2"     );
  asm( 'h018, "addi x5,  x0, 6"     );
  asm( 'h01c, "mul  x6,  x4, x5"    );
  asm( 'h020, "add  x3,  x3, x6"    );

  asm( 'h024, "addi x4,  x0, 3"     );
  asm( 'h028, "addi x5,  x0, 7"     );
  asm( 'h02c, "mul  x6,  x4, x5"    );
  asm( 'h030, "add  x3,  x3, x6"    );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'h000, 1, 5'd3, 0  ); // addi x3,  x0, 0

  check_trace( 'h004, 1, 5'd4, 1  ); // addi x4,  x0, 1
  check_trace( 'h008, 1, 5'd5, 5  ); // addi x5,  x0, 5
  check_trace( 'h00c, 1, 5'd6, 5  ); // mul  x6,  x4, x5
  check_trace( 'h010, 1, 5'd3, 5  ); // add  x3,  x3, x6

  check_trace( 'h014, 1, 5'd4, 2  ); // addi x4,  x0, 2
  check_trace( 'h018, 1, 5'd5, 6  ); // addi x5,  x0, 6
  check_trace( 'h01c, 1, 5'd6, 12 ); // mul  x6,  x4, x5
  check_trace( 'h020, 1, 5'd3, 17 ); // add  x3,  x3, x6

  check_trace( 'h024, 1, 5'd4, 3  ); // addi x4,  x0, 3
  check_trace( 'h028, 1, 5'd5, 7  ); // addi x5,  x0, 7
  check_trace( 'h02c, 1, 5'd6, 21 ); // mul  x6,  x4, x5
  check_trace( 'h030, 1, 5'd3, 38 ); // add  x3,  x3, x6

  t.test_case_end();
endtask


//========================================================================
// Proc-mix-test-cases
//========================================================================

//------------------------------------------------------------------------
// test_case_1_basic
//------------------------------------------------------------------------

task test_case_1_basic();
  t.test_case_begin( "test_case_1_basic" );

  // Write assembly program into memory

  asm( 'd000, "addi x1, x0, 256" );
  asm( 'd004, "addi x2, x0, 6" );
  asm( 'd008, "addi x3, x0, 7" );
  asm( 'd012, "add x4, x2, x3" );
  asm( 'd016, "mul x5, x2, x3" );
  asm( 'd020, "sw x5, 0(x1)" );
  asm( 'd024, "lw x6, 0(x1)" );
  asm( 'd028, "bne x6, x5, 40" ); // Not taken
  asm( 'd032, "addi x7, x6, 1" );
  asm( 'd036, "jal x8, 48" );
  asm( 'd040, "addi x7, x0, 99" ); // Skipped
  asm( 'd044, "addi x7, x0, 98" ); // Skipped
  asm( 'd048, "addi x9, x0, 60" );
  asm( 'd052, "jr x9" );
  asm( 'd056, "addi x7, x0, 97" ); // Skipped
  asm( 'd060, "add x10, x7, x8" );

  go();

  //           pc     en reg    data
  check_trace( 'd000, 1, 5'd1, 32'd256 );
  check_trace( 'd004, 1, 5'd2, 32'd6 );
  check_trace( 'd008, 1, 5'd3, 32'd7 );
  check_trace( 'd012, 1, 5'd4, 32'd13 );
  check_trace( 'd016, 1, 5'd5, 32'd42 );
  check_trace( 'd020, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd024, 1, 5'd6, 32'd42 );
  check_trace( 'd028, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd032, 1, 5'd7, 32'd43 );
  check_trace( 'd036, 1, 5'd8, 32'd40 );
  check_trace( 'd048, 1, 5'd9, 32'd60 );
  check_trace( 'd052, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd060, 1, 5'd10, 32'd83 );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_2_directed_memory_loop
//------------------------------------------------------------------------

task test_case_2_directed_memory_loop();
  t.test_case_begin( "test_case_2_directed_memory_loop" );

  // Write assembly program into memory

  asm( 'd000, "addi x1, x0, 300" );
  asm( 'd004, "addi x2, x0, 0" );
  asm( 'd008, "addi x3, x0, 3" );
  asm( 'd012, "addi x2, x2, 1" );
  asm( 'd016, "sw x2, 0(x1)" );
  asm( 'd020, "lw x4, 0(x1)" );
  asm( 'd024, "bne x4, x3, 12" );
  asm( 'd028, "mul x5, x4, x3" );
  asm( 'd032, "add x6, x5, x2" );

  go();

  //           pc     en reg    data
  check_trace( 'd000, 1, 5'd1, 32'd300 );
  check_trace( 'd004, 1, 5'd2, 32'd0 );
  check_trace( 'd008, 1, 5'd3, 32'd3 );

  check_trace( 'd012, 1, 5'd2, 32'd1 );
  check_trace( 'd016, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd020, 1, 5'd4, 32'd1 );
  check_trace( 'd024, 0, 5'dx, 32'hxxxx_xxxx );

  check_trace( 'd012, 1, 5'd2, 32'd2 );
  check_trace( 'd016, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd020, 1, 5'd4, 32'd2 );
  check_trace( 'd024, 0, 5'dx, 32'hxxxx_xxxx );

  check_trace( 'd012, 1, 5'd2, 32'd3 );
  check_trace( 'd016, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd020, 1, 5'd4, 32'd3 );
  check_trace( 'd024, 0, 5'dx, 32'hxxxx_xxxx );

  check_trace( 'd028, 1, 5'd5, 32'd9 );
  check_trace( 'd032, 1, 5'd6, 32'd12 );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_3_directed_control_flow
//------------------------------------------------------------------------

task test_case_3_directed_control_flow();
  t.test_case_begin( "test_case_3_directed_control_flow" );

  // Write assembly program into memory

  asm( 'd000, "addi x1, x0, 4" );
  asm( 'd004, "addi x2, x0, 4" );
  asm( 'd008, "bne x1, x2, 32" ); // Not taken
  asm( 'd012, "jal x10, 36" );
  asm( 'd016, "addi x3, x0, 9" );
  asm( 'd020, "bne x3, x1, 28" ); // Taken
  asm( 'd024, "addi x4, x0, 99" ); // Skipped
  asm( 'd028, "add x5, x3, x2" );
  asm( 'd032, "jal x0, 48" );
  asm( 'd036, "addi x6, x0, 200" );
  asm( 'd040, "jr x10" );
  asm( 'd044, "addi x7, x0, 99" ); // Skipped
  asm( 'd048, "add x7, x5, x6" );

  go();

  //           pc     en reg    data
  check_trace( 'd000, 1, 5'd1, 32'd4 );
  check_trace( 'd004, 1, 5'd2, 32'd4 );
  check_trace( 'd008, 0, 5'dx, 32'hxxxx_xxxx );

  check_trace( 'd012, 1, 5'd10, 32'd16 );
  check_trace( 'd036, 1, 5'd6, 32'd200 );

  check_trace( 'd040, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd016, 1, 5'd3, 32'd9 );
  check_trace( 'd020, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd028, 1, 5'd5, 32'd13 );

  check_trace( 'd032, 1, 5'd0, 32'hxxxx_xxxx );
  check_trace( 'd048, 1, 5'd7, 32'd213 );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_4_directed_signed_memory
//------------------------------------------------------------------------

task test_case_4_directed_signed_memory();
  t.test_case_begin( "test_case_4_directed_signed_memory" );

  // Write assembly program into memory

  asm( 'd000, "addi x1, x0, 280" );
  asm( 'd004, "addi x2, x0, -7" );
  asm( 'd008, "addi x3, x0, 3" );
  asm( 'd012, "mul x4, x2, x3" );
  asm( 'd016, "sw x4, -8(x1)" );
  asm( 'd020, "lw x5, -8(x1)" );
  asm( 'd024, "add x6, x5, x3" );
  asm( 'd028, "bne x6, x4, 40" ); // Taken
  asm( 'd032, "addi x7, x0, 99" ); // Skipped
  asm( 'd036, "addi x7, x0, 98" ); // Skipped
  asm( 'd040, "addi x7, x6, 18" );
  asm( 'd044, "bne x7, x0, 56" ); // Not taken
  asm( 'd048, "addi x8, x7, 1" );
  asm( 'd052, "jal x9, 60" );
  asm( 'd056, "addi x8, x0, 99" ); // Skipped
  asm( 'd060, "add x10, x8, x3" );

  go();

  //           pc     en reg    data
  check_trace( 'd000, 1, 5'd1, 32'd280 );
  check_trace( 'd004, 1, 5'd2, 32'd4294967289 );
  check_trace( 'd008, 1, 5'd3, 32'd3 );
  check_trace( 'd012, 1, 5'd4, 32'd4294967275 );
  check_trace( 'd016, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd020, 1, 5'd5, 32'd4294967275 );
  check_trace( 'd024, 1, 5'd6, 32'd4294967278 );
  check_trace( 'd028, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd040, 1, 5'd7, 32'd0 );
  check_trace( 'd044, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd048, 1, 5'd8, 32'd1 );
  check_trace( 'd052, 1, 5'd9, 32'd56 );
  check_trace( 'd060, 1, 5'd10, 32'd4 );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// main
//------------------------------------------------------------------------

initial begin
  t.test_bench_begin();

  if ((t.n <= 0) || (t.n == 1)) test_case_1_basic();
  if ((t.n <= 0) || (t.n == 2)) test_case_2_directed_memory_loop();
  if ((t.n <= 0) || (t.n == 3)) test_case_3_directed_control_flow();
  if ((t.n <= 0) || (t.n == 4)) test_case_4_directed_signed_memory();

  t.test_bench_end();
end
