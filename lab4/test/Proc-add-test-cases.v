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
// main
//------------------------------------------------------------------------

initial begin
  t.test_bench_begin();

  if ((t.n <= 0) || (t.n == 1)) test_case_1_basic();
  if ((t.n <= 0) || (t.n == 2)) test_case_2_directed_same_reg();

  t.test_bench_end();
end
