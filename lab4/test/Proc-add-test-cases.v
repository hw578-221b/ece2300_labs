//========================================================================
// Proc-add-test-cases
//========================================================================

//------------------------------------------------------------------------
// test_case_1_basic
//------------------------------------------------------------------------

task test_case_1_basic();
  t.test_case_begin( "test_case_1_basic" );

  // Write assembly program into memory

  asm( 'h000, "addi x1, x0, 2"  );
  asm( 'h004, "addi x2, x0, 3"  );
  asm( 'h008, "add  x3, x1, x2" );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'h000, 1, 5'd1, 32'h0000_0002 ); // addi x1, x0, 2
  check_trace( 'h004, 1, 5'd2, 32'h0000_0003 ); // addi x2, x0, 3
  check_trace( 'h008, 1, 5'd3, 32'h0000_0005 ); // add  x3, x1, x2

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_2_directed_same_reg
//------------------------------------------------------------------------

task test_case_2_directed_same_reg();
  t.test_case_begin( "test_case_2_directed_same_reg" );

  // Write assembly program into memory

  asm( 'd000, "addi x1, x0, 1 " );
  asm( 'd004, "add  x1, x1, x1" );
  asm( 'd008, "add  x1, x1, x1" );
  asm( 'd012, "add  x1, x1, x1" );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'd000, 1, 5'd1, 32'h0000_0001 ); 
  check_trace( 'd004, 1, 5'd1, 32'h0000_0002 ); 
  check_trace( 'd008, 1, 5'd1, 32'h0000_0004 ); 
  check_trace( 'd012, 1, 5'd1, 32'd0000_0008 );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_3_directed_reg0
//------------------------------------------------------------------------

task test_case_3_directed_reg0();
  t.test_case_begin( "test_case_3_directed_reg0" );

  // Write assembly program into memory

  asm( 'd000, "addi x1, x0, 1 " );
  asm( 'd004, "add  x0, x1, x1" );
  asm( 'd008, "add  x1, x1, x0" );
  asm( 'd012, "add  x0, x1, x1" );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'd000, 1, 5'd1, 32'h0000_0001 ); 
  check_trace( 'd004, 1, 5'd0, 32'h? ); 
  check_trace( 'd008, 1, 5'd1, 32'h0000_0001 ); 
  check_trace( 'd012, 1, 5'd0, 32'h? );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_4_directed_dependencies
//------------------------------------------------------------------------

task test_case_4_directed_dependencies();
  t.test_case_begin( "test_case_4_directed_dependencies" );

  // Write assembly program into memory

  asm( 'd000, "addi x1, x0, 1 " );
  asm( 'd004, "add x2, x1, x0 " );
  asm( 'd008, "add x3, x2, x1 " );
  asm( 'd012, "add x4, x3, x0 " );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'd000, 1, 5'd1, 32'h0000_0001 ); 
  check_trace( 'd004, 1, 5'd2, 32'h0000_0001 ); 
  check_trace( 'd008, 1, 5'd3, 32'h0000_0002 ); 
  check_trace( 'd012, 1, 5'd4, 32'd0000_0002 );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_5_directed_overflow
//------------------------------------------------------------------------

task test_case_5_directed_overflow();
  t.test_case_begin( "test_case_5_directed_overflow" );

  // Write assembly program into memory

  asm( 'd000, "addi x1, x0, 4294967295 " );
  asm( 'd004, "addi x2, x0, 1 " );
  asm( 'd008, "add x3, x2, x1 " );
  asm( 'd012, "addi x4, x0, 4294967295 " );
  asm( 'd016, "add x5, x4, x1 " );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'd000, 1, 5'd1, 32'd4294967295 ); 
  check_trace( 'd004, 1, 5'd2, 32'h0000_0001 ); 
  check_trace( 'd008, 1, 5'd3, 32'h0000_0000 ); 
  check_trace( 'd012, 1, 5'd4, 32'd4294967295); 
  check_trace( 'd016, 1, 5'd5, 32'd4294967294 ); 

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_6_directed_negative
//------------------------------------------------------------------------

task test_case_6_directed_negative();
  t.test_case_begin( "test_case_6_directed_negative " );

  // Write assembly program into memory

  asm( 'd000, "addi x1, x0, -1 " );
  asm( 'd004, "addi x2, x0, 1 " );
  asm( 'd008, "add x3, x2, x1 " );
  asm( 'd012, "add x4, x1, x1 " );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'd000, 1, 5'd1, 32'd4294967295 ); 
  check_trace( 'd004, 1, 5'd2, 32'h0000_0001 ); 
  check_trace( 'd008, 1, 5'd3, 32'h0000_0000 ); 
  check_trace( 'd012, 1, 5'd4, 32'd4294967294 ); 

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// main
//------------------------------------------------------------------------

initial begin
  t.test_bench_begin();

  if ((t.n <= 0) || (t.n == 1)) test_case_1_basic();
  if ((t.n <= 0) || (t.n == 2)) test_case_2_directed_same_reg();
  if ((t.n <= 0) || (t.n == 3)) test_case_3_directed_reg0();
  if ((t.n <= 0) || (t.n == 4)) test_case_4_directed_dependencies();
  if ((t.n <= 0) || (t.n == 5)) test_case_5_directed_overflow();
  if ((t.n <= 0) || (t.n == 6)) test_case_6_directed_negative();

  t.test_bench_end();
end
