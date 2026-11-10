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

//''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''''
// Add directed test cases
//''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

//------------------------------------------------------------------------
// main
//------------------------------------------------------------------------

initial begin
  t.test_bench_begin();

  if ((t.n <= 0) || (t.n == 1)) test_case_1_basic();

  //''' LAB ASSIGNMENT '''''''''''''''''''''''''''''''''''''''''''''''''''
  // Add calls to new test cases here
  //''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

  t.test_bench_end();
end
