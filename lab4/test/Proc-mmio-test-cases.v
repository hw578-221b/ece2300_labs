//========================================================================
// Proc-mmio-test-cases
//========================================================================

//------------------------------------------------------------------------
// test_case_1_basic
//------------------------------------------------------------------------
task test_case_1_basic();
  t.test_case_begin( "test_case_1_basic" );

  // Write assembly program into memory

  asm(  0, "addi x1, x0, 512" ); // MMIO in0
  asm(  4, "addi x2, x0, 528" ); // MMIO out0
  asm(  8, "lw   x3, 0(x1)"   ); // x2 = in0
  asm( 12, "sw   x3, 0(x2)"   ); // out0 = x2

  // Set MMIO inputs (takes one cycle to see these values in processor!)

  set_inputs( 1, 0, 0, 0 );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc  en reg data
  check_trace(  0, 1, 1,  512   ); // addi x1, x0, 512
  check_trace(  4, 1, 2,  528   ); // addi x5, x0, 528
  check_trace(  8, 1, 3,  1     ); // lw   x2, 0(x1) <- in0
  check_trace( 12, 0, 0,  32'h? ); // sw   x2, 0(x5) -> out0

  // Check MMIO outputs

  check_outputs( 1, 0, 0, 0 );

  t.test_case_end();
endtask


task test_case_2_dependent_io_access();
  t.test_case_begin( "test_case_2_dependent_io_access" );

  // Write assembly program into memory

  asm(  0, "addi x1, x0, 512" ); // MMIO in0
  asm(  4, "addi x2, x0, 11"  );
  asm(  8, "addi x3, x0, 516" ); // MMIO in1
  asm( 12, "addi x4, x0, 22"  );
  asm( 16, "addi x5, x0, 520" ); // MMIO in2
  asm( 20, "addi x6, x0, 33"  );

  asm( 24, "lw   x7, 0(x1)"   );
  asm( 28, "sw   x2, 0(x7)"   );
  asm( 32, "lw   x8, 0(x3)"   );
  asm( 36, "sw   x4, 0(x8)"   );
  asm( 40, "lw   x9, 0(x5)"   );
  asm( 44, "sw   x6, 0(x9)"   );

  // Set MMIO inputs (takes one cycle to see these values in processor!)

  set_inputs( 528, 532, 536, 0 );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc  en reg data
  check_trace(  0, 1, 1,  512   ); 
  check_trace(  4, 1, 2,  11    ); 
  check_trace(  8, 1, 3,  516   ); 
  check_trace( 12, 1, 4,  22    );
  check_trace( 16, 1, 5,  520   ); 
  check_trace( 20, 1, 6,  33    );

  check_trace( 24, 1, 7,  528   ); 
  check_trace( 28, 0, 0,  32'h? );
  check_trace( 32, 1, 8,  532   ); 
  check_trace( 36, 0, 0,  32'h? );
  check_trace( 40, 1, 9,  536   ); 
  check_trace( 44, 0, 0,  32'h? );

  // Check MMIO outputs

  check_outputs( 11, 22, 33, 0 );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// main
//------------------------------------------------------------------------

initial begin
  t.test_bench_begin();

  if ((t.n <= 0) || (t.n == 1)) test_case_1_basic();
  if ((t.n <= 0) || (t.n == 2)) test_case_2_dependent_io_access();

  t.test_bench_end();
end
