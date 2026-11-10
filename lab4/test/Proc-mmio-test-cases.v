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
