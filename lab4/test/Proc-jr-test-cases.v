//========================================================================
// Proc-jr-test-cases
//========================================================================

//------------------------------------------------------------------------
// test_case_1_basic
//------------------------------------------------------------------------

task test_case_1_basic();
  t.test_case_begin( "test_case_1_basic" );

  // Write assembly program into memory

  asm( 'h000, "addi x1, x0, 0x00c" );
  asm( 'h004, "jr   x1" );
  asm( 'h008, "addi x1, x0, 2" );
  asm( 'h00c, "addi x1, x0, 3" );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'h000, 1, 5'd1, 32'h0000_000c ); // addi x1, x0, 0x00c
  check_trace( 'h004, 0, 5'dx, 32'hxxxx_xxxx ); // jr   x1
  check_trace( 'h00c, 1, 5'd1, 32'h0000_0003 ); // addi x1, x0, 3

  t.test_case_end();
endtask


task test_case_2_multi_jump();
  t.test_case_begin( "test_case_2_multi_jump" );

  // Write assembly program into memory

  asm( 'h000, "addi x1, x0, 0x00c" );
  asm( 'h004, "jr   x1"            );
  asm( 'h008, "addi x10, x0, 1"    );
  asm( 'h00c, "addi x2,  x0, 0x018");
  asm( 'h010, "jr   x2"            );
  asm( 'h014, "addi x10, x0, 2"    );
  asm( 'h018, "addi x3,  x0, 0x024");
  asm( 'h01c, "jr   x3"            );
  asm( 'h020, "addi x4, x0, 3"     );
  asm( 'h024, "addi x4, x0, 4"     );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'h000, 1, 5'd1, 32'h0000_000c );
  check_trace( 'h004, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'h00c, 1, 5'd2, 32'h0000_0018 );
  check_trace( 'h010, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'h018, 1, 5'd3, 32'h0000_0024 );
  check_trace( 'h01c, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'h024, 1, 5'd4, 32'h0000_0004 );

  t.test_case_end();
endtask

task test_case_3_jump_back_branch_back();
  t.test_case_begin( "test_case_3_jump_back_branch_back" );

  // Write assembly program into memory

  asm( 'h000, "addi x1, x0, 0x00c" );
  asm( 'h004, "addi x2, x0, 0"     );
  asm( 'h008, "addi x3, x0, 1"     );

  asm( 'h00c, "addi x2, x2, 1"     );
  asm( 'h010, "addi x3, x3, -1"    );
  asm( 'h014, "bne  x3, x0, 0x01c" );
  asm( 'h018, "jr   x1"            );
  asm( 'h01c, "addi x2, x2, 1"     );
  
  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'h000, 1, 5'd1, 32'h0000_000c );
  check_trace( 'h004, 1, 5'd2, 32'd0         );
  check_trace( 'h008, 1, 5'd3, 32'd1         );
  check_trace( 'h00c, 1, 5'd2, 32'd1         );
  check_trace( 'h010, 1, 5'd3, 32'd0         );
  check_trace( 'h014, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'h018, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'h00c, 1, 5'd2, 32'd2         );
  check_trace( 'h010, 1, 5'd3, -32'sd1       );
  check_trace( 'h014, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'h01c, 1, 5'd2, 32'd3         );

  t.test_case_end();
endtask



//------------------------------------------------------------------------
// main
//------------------------------------------------------------------------

initial begin
  t.test_bench_begin();

  if ((t.n <= 0) || (t.n == 1)) test_case_1_basic();
  if ((t.n <= 0) || (t.n == 2)) test_case_2_multi_jump();
  if ((t.n <= 0) || (t.n == 3)) test_case_3_jump_back_branch_back();

  t.test_bench_end();
end
