//========================================================================
// Proc-sw-test-cases
//========================================================================

//------------------------------------------------------------------------
// test_case_1_basic
//------------------------------------------------------------------------

task test_case_1_basic();
  t.test_case_begin( "test_case_1_basic" );

  // Write assembly program into memory

  asm( 'h000, "addi x1, x0, 0x100" );
  asm( 'h004, "addi x2, x0, 0x42"  );
  asm( 'h008, "sw   x2, 0(x1)"     );
  asm( 'h00c, "lw   x3, 0(x1)"     );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'h000, 1, 5'd1, 32'h0000_0100 ); // addi x1, x0, 0x100
  check_trace( 'h004, 1, 5'd2, 32'h0000_0042 ); // addi x2, x0, 0x42
  check_trace( 'h008, 0, 5'dx, 32'hxxxx_xxxx ); // sw   x2, 0(x1)
  check_trace( 'h00c, 1, 5'd3, 32'h0000_0042 ); // lw   x3, 0(x1)

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_2_directed_overwrite
//------------------------------------------------------------------------

task test_case_2_directed_overwrite();
  t.test_case_begin( "test_case_2_directed_overwrite" );

  // Write assembly program into memory

  asm( 'h000, "addi x1, x0, 260"     );
  asm( 'h004, "addi x2, x0, 8"     );
  asm( 'h008, "addi x3, x0, 12"    );
  asm( 'd012, "sw   x2, 0(x1)"     ); // store 8 into M[4]
  asm( 'd016, "lw   x4, 0(x1)"     ); // load M[4] into x4
  asm( 'd020, "sw   x3, 0(x1)"     ); // store 3 into M[4]
  asm( 'd024, "lw   x5, 0(x1)"     ); // load 3 into M[4]

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc     en reg   data
  check_trace( 'd000, 1, 5'd1, 32'd0000_0260 ); // addi
  check_trace( 'd004, 1, 5'd2, 32'd0000_0008 ); // addi
  check_trace( 'd008, 1, 5'd3, 32'd0000_0012 ); // addi
  check_trace( 'd012, 0, 5'dx, 32'hxxxx_xxxx ); // sw
  check_trace( 'd016, 1, 5'd4, 32'd0000_0008 );
  check_trace( 'd020, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd024, 1, 5'd5, 32'd0000_0012 );

  t.test_case_end();
endtask


//------------------------------------------------------------------------
// test_case_3_directed_positive_offset
//------------------------------------------------------------------------

task test_case_3_directed_positive_offset();
  t.test_case_begin( "test_case_3_directed_positive_offset" );

  // Write assembly program into memory

  asm( 'd000, "addi x1, x0, 256" );
  asm( 'd004, "addi x2, x0, 15"  );
  asm( 'd008, "addi x3, x0, 29"  );
  asm( 'd012, "sw x2, 4(x1)"     ); // M[260] = 15
  asm( 'd016, "sw x3, 12(x1)"    ); // M[268] = 29
  asm( 'd020, "lw x4, 4(x1)"     );
  asm( 'd024, "lw x5, 12(x1)"    );
  asm( 'd028, "lw x6, 0(x1)"     );

  data( 'd256, 32'd99 );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc    en reg   data
  check_trace( 'd000, 1, 5'd1, 32'd256 );
  check_trace( 'd004, 1, 5'd2, 32'd15 );
  check_trace( 'd008, 1, 5'd3, 32'd29 );
  check_trace( 'd012, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd016, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd020, 1, 5'd4, 32'd15 );
  check_trace( 'd024, 1, 5'd5, 32'd29 );
  check_trace( 'd028, 1, 5'd6, 32'd99 );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_4_directed_negative_offset
//------------------------------------------------------------------------

task test_case_4_directed_negative_offset();
  t.test_case_begin( "test_case_4_directed_negative_offset" );

  // Write assembly program into memory

  asm( 'd000, "addi x1, x0, 280" );
  asm( 'd004, "addi x2, x0, 77"  );
  asm( 'd008, "addi x3, x0, 88"  );
  asm( 'd012, "sw x2, -8(x1)"    ); // M[272] = 77
  asm( 'd016, "sw x3, -16(x1)"   ); // M[264] = 88
  asm( 'd020, "lw x4, -8(x1)"    );
  asm( 'd024, "lw x5, -16(x1)"   );
  asm( 'd028, "lw x6, 0(x1)"     );

  data( 'd280, 32'd13 );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc    en reg   data
  check_trace( 'd000, 1, 5'd1, 32'd280 );
  check_trace( 'd004, 1, 5'd2, 32'd77 );
  check_trace( 'd008, 1, 5'd3, 32'd88 );
  check_trace( 'd012, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd016, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd020, 1, 5'd4, 32'd77 );
  check_trace( 'd024, 1, 5'd5, 32'd88 );
  check_trace( 'd028, 1, 5'd6, 32'd13 );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_5_directed_same_reg_dependencies
//------------------------------------------------------------------------

task test_case_5_directed_same_reg_dependencies();
  t.test_case_begin( "test_case_5_directed_same_reg_dependencies" );

  // Write assembly program into memory

  asm( 'd000, "addi x1, x0, 320" );
  asm( 'd004, "sw x1, 0(x1)"     ); // M[320] = 320
  asm( 'd008, "lw x2, 0(x1)"     );
  asm( 'd012, "sw x2, 4(x1)"     ); // M[324] = 320
  asm( 'd016, "lw x3, 4(x1)"     );
  asm( 'd020, "sw x3, 8(x1)"     ); // M[328] = 320
  asm( 'd024, "lw x4, 8(x1)"     );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc    en reg   data
  check_trace( 'd000, 1, 5'd1, 32'd320 );
  check_trace( 'd004, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd008, 1, 5'd2, 32'd320 );
  check_trace( 'd012, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd016, 1, 5'd3, 32'd320 );
  check_trace( 'd020, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd024, 1, 5'd4, 32'd320 );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_6_directed_reg0_upper_regs
//------------------------------------------------------------------------

task test_case_6_directed_reg0_upper_regs();
  t.test_case_begin( "test_case_6_directed_reg0_upper_regs" );

  // Write assembly program into memory

  asm( 'd000, "addi x31, x0, 300" );
  asm( 'd004, "addi x16, x0, 53"  );
  asm( 'd008, "sw x16, 0(x31)"    ); // M[300] = 53
  asm( 'd012, "sw x0, 4(x31)"     ); // M[304] = 0
  asm( 'd016, "sw x16, 308(x0)"   ); // M[308] = 53
  asm( 'd020, "lw x17, 0(x31)"    );
  asm( 'd024, "lw x18, 4(x31)"    );
  asm( 'd028, "lw x19, 308(x0)"   );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc    en reg    data
  check_trace( 'd000, 1, 5'd31, 32'd300 );
  check_trace( 'd004, 1, 5'd16, 32'd53 );
  check_trace( 'd008, 0, 5'dx,  32'hxxxx_xxxx );
  check_trace( 'd012, 0, 5'dx,  32'hxxxx_xxxx );
  check_trace( 'd016, 0, 5'dx,  32'hxxxx_xxxx );
  check_trace( 'd020, 1, 5'd17, 32'd53 );
  check_trace( 'd024, 1, 5'd18, 32'd0 );
  check_trace( 'd028, 1, 5'd19, 32'd53 );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// test_case_7_directed_boundaries
//------------------------------------------------------------------------

task test_case_7_directed_boundaries();
  t.test_case_begin( "test_case_7_directed_boundaries" );

  // Write assembly program into memory

  asm( 'd000, "addi x1, x0, 256" );
  asm( 'd004, "addi x2, x0, -1"  );
  asm( 'd008, "addi x3, x0, 508" );
  asm( 'd012, "sw x2, 0(x1)"     ); // M[256] = -1
  asm( 'd016, "sw x2, 0(x3)"     ); // M[508] = -1
  asm( 'd020, "lw x4, 0(x1)"     );
  asm( 'd024, "lw x5, 0(x3)"     );

  // Tell processor to start executing program

  go();

  // Check each executed instruction
  //           pc    en reg   data
  check_trace( 'd000, 1, 5'd1, 32'd256 );
  check_trace( 'd004, 1, 5'd2, 32'd4294967295 );
  check_trace( 'd008, 1, 5'd3, 32'd508 );
  check_trace( 'd012, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd016, 0, 5'dx, 32'hxxxx_xxxx );
  check_trace( 'd020, 1, 5'd4, 32'd4294967295 );
  check_trace( 'd024, 1, 5'd5, 32'd4294967295 );

  t.test_case_end();
endtask

//------------------------------------------------------------------------
// main
//------------------------------------------------------------------------

initial begin
  t.test_bench_begin();

  if ((t.n <= 0) || (t.n == 1)) test_case_1_basic();
  if ((t.n <= 0) || (t.n == 2)) test_case_2_directed_overwrite();
  if ((t.n <= 0) || (t.n == 3)) test_case_3_directed_positive_offset();
  if ((t.n <= 0) || (t.n == 4)) test_case_4_directed_negative_offset();
  if ((t.n <= 0) || (t.n == 5)) test_case_5_directed_same_reg_dependencies();
  if ((t.n <= 0) || (t.n == 6)) test_case_6_directed_reg0_upper_regs();
  if ((t.n <= 0) || (t.n == 7)) test_case_7_directed_boundaries();

  t.test_bench_end();
end
