//========================================================================
// Proc-mul-test-cases
//========================================================================

//------------------------------------------------------------------------
// test_case_1_basic
//------------------------------------------------------------------------

task test_case_1_basic();
  t.test_case_begin( "test_case_1_basic" );

  // Write assembly program into memory

  asm( 'h000, "addi x1, x0, 2"  );
  asm( 'h004, "addi x2, x0, 3"  );
  asm( 'h008, "mul  x3, x1, x2" );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'h000, 1, 5'd1, 32'h0000_0002 ); // addi x1, x0, 2
  check_trace( 'h004, 1, 5'd2, 32'h0000_0003 ); // addi x2, x0, 3
  check_trace( 'h008, 1, 5'd3, 32'h0000_0006 ); // mul  x3, x1, x2

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_2_directed_same_reg
//------------------------------------------------------------------------

task test_case_2_directed_same_reg();
  t.test_case_begin( "test_case_2_directed_same_reg" );

  // Write assembly program into memory

  asm( 'h000, "addi x1, x0, 2 " );
  asm( 'h004, "mul  x1, x1, x1" );
  asm( 'h008, "mul  x1, x1, x1" );
  asm( 'd012, "mul  x1, x1, x1" );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'h000, 1, 5'd1, 32'd0000_0002 );
  check_trace( 'h004, 1, 5'd1, 32'd0000_0004 );
  check_trace( 'h008, 1, 5'd1, 32'd0000_0016 );
  check_trace( 'd012, 1, 5'd1, 32'd0000_0256 );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_3_directed_reg0
//------------------------------------------------------------------------

task test_case_3_directed_reg0();
  t.test_case_begin( "test_case_3_directed_reg0" );

  // Write assembly program into memory

  asm( 'd000, "addi x1, x0, 1"  );
  asm( 'd004, "addi x2, x0, 5"  );
  asm( 'd008, "mul  x0, x1, x2" );
  asm( 'd012, "mul  x0, x2, x2" );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'd000, 1, 5'd1, 32'd1 ); 
  check_trace( 'd004, 1, 5'd2, 32'd5 ); 
  check_trace( 'd008, 1, 5'd0, 32'd0 ); 
  check_trace( 'd012, 1, 5'd0, 32'd0 ); 

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_4_directed_dependencies
//------------------------------------------------------------------------

task test_case_4_directed_dependencies();
  t.test_case_begin( "test_case_4_directed_dependencies" );

  // Write assembly program into memory

  asm( 'd000, "addi x1, x0, 1 " );
  asm( 'd004, "addi x2, x0, 2 " );
  asm( 'd008, "mul  x3, x2, x1" );
  asm( 'd012, "mul  x4, x3, x2" );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'd000, 1, 5'd1, 32'h0000_0001 ); 
  check_trace( 'd004, 1, 5'd2, 32'h0000_0002 ); 
  check_trace( 'd008, 1, 5'd3, 32'h0000_0002 ); 
  check_trace( 'd012, 1, 5'd4, 32'd0000_0004 );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_5_directed_overflow1
//------------------------------------------------------------------------

task test_case_5_directed_overflow1();
  t.test_case_begin( "test_case_5_directed_overflow1" );

  // Write assembly program into memory

  asm( 'h000, "addi x1, x0, 0x100" );
  asm( 'h004, "addi x2, x0, 0x104" );
  asm( 'h008, "lw   x1, 0(x1)  "   );
  asm( 'h00c, "lw   x2, 0(x2)  "   );
  asm( 'h010, "mul  x3, x2, x1 "   );

  data( 'h100, 'hffff_ffff );
  data( 'h104, 'hffff_ffff );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'h000, 1, 5'd1, 32'h0000_0100 ); 
  check_trace( 'h004, 1, 5'd2, 32'h0000_0104 );
  check_trace( 'h008, 1, 5'd1, 32'hffff_ffff ); 
  check_trace( 'h00c, 1, 5'd2, 32'hffff_ffff );  
  check_trace( 'h010, 1, 5'd3, 32'h0000_0001 ); 

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_6_directed_overflow2
//------------------------------------------------------------------------

task test_case_6_directed_overflow2();
  t.test_case_begin( "test_case_6_directed_overflow2" );

  // Write assembly program into memory

  asm( 'h000, "addi x1, x0, 0x100" );
  asm( 'h004, "addi x2, x0, 0x104" );
  asm( 'h008, "lw   x1, 0(x1)  "   );
  asm( 'h00c, "lw   x2, 0(x2)  "   );
  asm( 'h010, "mul  x3, x2, x1 "   );

  data( 'h100, 'h000f_ffff );
  data( 'h104, 'h000f_ffff );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'h000, 1, 5'd1, 32'h0000_0100 ); 
  check_trace( 'h004, 1, 5'd2, 32'h0000_0104 );
  check_trace( 'h008, 1, 5'd1, 32'h000f_ffff ); 
  check_trace( 'h00c, 1, 5'd2, 32'h000f_ffff );  
  check_trace( 'h010, 1, 5'd3, 32'(32'h000f_ffff * 32'h000f_ffff) ); 

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_7_directed_negative
//------------------------------------------------------------------------

task test_case_7_directed_negative();
  t.test_case_begin( "test_case_7_directed_negative" );

  // Write assembly program into memory

  asm( 'd000, "addi x1, x0, -20 " );
  asm( 'd004, "addi x2, x0, -30 " );
  asm( 'd008, "mul  x3, x2, x1 "  );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'd000, 1, 5'd1, -32'sd20 ); 
  check_trace( 'd004, 1, 5'd2, -32'sd30 ); 
  check_trace( 'd008, 1, 5'd3,  32'd600 ); 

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
  if ((t.n <= 0) || (t.n == 5)) test_case_5_directed_overflow1();
  if ((t.n <= 0) || (t.n == 6)) test_case_6_directed_overflow2();
  if ((t.n <= 0) || (t.n == 7)) test_case_7_directed_negative();

  t.test_bench_end();
end
